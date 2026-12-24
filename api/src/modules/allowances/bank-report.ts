import { randomUUID } from 'node:crypto';
import ExcelJS from 'exceljs';
import type { z } from 'zod';
import { env } from '../../config/env.js';
import { decryptField } from '../../lib/crypto.js';
import { fromDbDate, todayIst, toDbDate } from '../../lib/dates.js';
import { AppError, Errors } from '../../lib/errors.js';
import { logger } from '../../lib/logger.js';
import { prisma } from '../../lib/prisma.js';
import type { AuthUser, RequestContext } from '../../lib/context.js';
import { getStorageService } from '../../lib/storage.js';
import { businessUnitsFor } from '../access/scope.js';
import { audit } from '../audit/service.js';
import { signedUrlFor } from '../employees/documents.service.js';
import { BANK_ACCOUNT_PATTERN, IFSC_PATTERN } from '../employees/constants.js';
import type { AllowanceBankReport, AllowanceBankReportQuery } from './schemas.js';

/**
 * Allowance payment files for the bank (HR / director): one row per APPROVED allowance, at the approved amount.
 *  - APW: beneficiary accounts at IOB (IFSC starts with "IOB");
 *  - APO: accounts at every other bank, sent as NFT.
 * People whose bank details are missing or invalid are left out of both files and listed as warnings.
 * An allowance belongs to the period of its `fromDate`, so consecutive periods never contain it twice.
 * TODO(business): the app does not record which allowances were paid; downloading a period twice lists it twice.
 */

export type BankFormat = 'APW' | 'APO';
export type BankIssue = z.infer<typeof AllowanceBankReport>['warnings'][number]['issues'][number];
type Query = z.infer<typeof AllowanceBankReportQuery>;

interface PaymentRow {
  amountPaise: number;
  account: string;
  name: string;
  ifsc: string;
  remarks: string;
}

/** Splits by IFSC; `issues` is non-empty when the bank would refuse the details. */
export function classifyBankDetails(account: string | null, ifscRaw: string | null): { format: BankFormat | null; ifsc: string; issues: BankIssue[] } {
  const ifsc = (ifscRaw ?? '').trim().toUpperCase();
  const issues: BankIssue[] = [];
  if (!account) issues.push('MISSING_ACCOUNT');
  else if (!BANK_ACCOUNT_PATTERN.test(account)) issues.push('INVALID_ACCOUNT');
  if (!ifsc) issues.push('MISSING_IFSC');
  else if (!IFSC_PATTERN.test(ifsc)) issues.push('INVALID_IFSC');
  return { format: issues.length ? null : ifsc.startsWith('IOB') ? 'APW' : 'APO', ifsc, issues };
}

/** An unreadable value becomes "invalid account" for that person instead of failing the whole report. */
function accountOf(e: { id: string; bankAccountEncrypted: string | null }): string | null {
  if (!e.bankAccountEncrypted) return null;
  try {
    return decryptField(e.bankAccountEncrypted, env.DATA_ENCRYPTION_KEY);
  } catch (err) {
    logger.error({ err, employeeId: e.id }, 'bank account cannot be decrypted');
    return 'unreadable';
  }
}

async function collect(user: AuthUser, q: Query) {
  if (q.to < q.from) throw Errors.validation([{ path: ['to'], message: 'To date is before from date' }]);
  const rows = await prisma.allowanceRequest.findMany({
    where: {
      businessUnitId: { in: businessUnitsFor(user, q.businessUnitId) },
      status: 'APPROVED',
      fromDate: { gte: toDbDate(q.from), lte: toDbDate(q.to) },
      ...(q.allowanceTypeId ? { allowanceTypeId: q.allowanceTypeId } : {}),
    },
    select: {
      requestedAmountPaise: true,
      approvedAmountPaise: true,
      fromDate: true,
      allowanceType: { select: { name: true } },
      employee: { select: { id: true, empCode: true, fullName: true, bankAccountEncrypted: true, ifsc: true } },
    },
  });
  rows.sort((a, b) => a.employee.empCode.localeCompare(b.employee.empCode, 'en', { numeric: true }) || fromDbDate(a.fromDate).localeCompare(fromDbDate(b.fromDate)));

  const files: Record<BankFormat, PaymentRow[]> = { APW: [], APO: [] };
  const warnings = new Map<string, z.infer<typeof AllowanceBankReport>['warnings'][number]>();
  for (const r of rows) {
    const e = r.employee;
    const amountPaise = r.approvedAmountPaise ?? r.requestedAmountPaise;
    const account = accountOf(e);
    const { format, ifsc, issues } = classifyBankDetails(account, e.ifsc);
    if (format && account) {
      files[format].push({ amountPaise, account, name: e.fullName, ifsc, remarks: r.allowanceType.name });
      continue;
    }
    const w = warnings.get(e.id) ?? { employeeId: e.id, empCode: e.empCode, name: e.fullName, issues, requests: 0, totalPaise: 0 };
    w.requests += 1;
    w.totalPaise += amountPaise;
    warnings.set(e.id, w);
  }
  return { files, warnings: [...warnings.values()] };
}

const totals = (rows: PaymentRow[]) => ({ requests: rows.length, totalPaise: rows.reduce((s, r) => s + r.amountPaise, 0) });

export async function bankReport(user: AuthUser, q: Query): Promise<z.infer<typeof AllowanceBankReport>> {
  const { files, warnings } = await collect(user, q);
  return { from: q.from, to: q.to, apw: totals(files.APW), apo: totals(files.APO), warnings };
}

/** Column order is fixed by the bank upload: do not reorder or add title rows. */
const COLUMNS: Record<BankFormat, { header: string; width: number; value: (r: PaymentRow) => string | number }[]> = {
  APW: [
    { header: 'Amount', width: 14, value: (r) => r.amountPaise / 100 },
    { header: 'Credit Account of IOB', width: 26, value: (r) => r.account },
    { header: 'Beneficiary Name', width: 32, value: (r) => r.name },
    { header: 'INR', width: 8, value: () => 'INR' },
    { header: 'Remarks', width: 24, value: (r) => r.remarks },
  ],
  APO: [
    { header: 'Amount', width: 14, value: (r) => r.amountPaise / 100 },
    { header: 'Credit Account of Other Bank', width: 30, value: (r) => r.account },
    { header: 'Beneficiary Name', width: 32, value: (r) => r.name },
    { header: 'INR', width: 8, value: () => 'INR' },
    { header: 'NFT', width: 8, value: () => 'NFT' },
    { header: 'IFSC Code', width: 16, value: (r) => r.ifsc },
    { header: 'Remarks', width: 24, value: (r) => r.remarks },
  ],
};

async function toXlsx(format: BankFormat, rows: PaymentRow[]): Promise<Buffer> {
  const wb = new ExcelJS.Workbook();
  const sheet = wb.addWorksheet(format);
  const columns = COLUMNS[format];
  sheet.addRow(columns.map((c) => c.header)).font = { bold: true };
  for (const r of rows) sheet.addRow(columns.map((c) => c.value(r)));
  columns.forEach((c, i) => (sheet.getColumn(i + 1).width = c.width));
  sheet.getColumn(1).numFmt = '0.00';
  // Account numbers are text, so Excel keeps leading zeros and all digits.
  sheet.getColumn(2).numFmt = '@';
  return Buffer.from(await wb.xlsx.writeBuffer());
}

const XLSX = 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

export async function exportBankReport(user: AuthUser, q: Query & { format: BankFormat }, origin: string, ctx: RequestContext) {
  const { format, ...filters } = q;
  const { files, warnings } = await collect(user, filters);
  const rows = files[format];
  if (rows.length === 0) throw new AppError('NOTHING_TO_EXPORT', 422, `No approved allowances with valid ${format === 'APW' ? 'IOB' : 'other-bank'} details in this selection`);
  const buIds = businessUnitsFor(user, q.businessUnitId);
  const bu = buIds.length === 1 ? (await prisma.businessUnit.findUniqueOrThrow({ where: { id: buIds[0]! }, select: { code: true } })).code : 'ALL';
  const fileName = `${format}-${bu}-${q.from}-to-${q.to}.xlsx`;
  const key = `reports/${todayIst()}/${randomUUID()}.xlsx`;
  await getStorageService().putObject(key, await toXlsx(format, rows), XLSX);
  await audit.record(prisma, ctx, {
    action: 'report.allowanceBank.export',
    entityType: 'Report',
    entityId: key,
    after: { format, ...filters, ...totals(rows), leftOut: warnings.length },
  });
  return { ...(await signedUrlFor(key, origin)), fileName, contentType: XLSX };
}
