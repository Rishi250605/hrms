import ExcelJS from 'exceljs';
import request from 'supertest';
import { beforeEach, describe, expect, it } from 'vitest';
import { createApp } from '../../app.js';
import { env } from '../../config/env.js';
import { encryptField } from '../../lib/crypto.js';
import { toDbDate } from '../../lib/dates.js';
import { prisma } from '../../lib/prisma.js';
import type { RequestStatus } from '../../generated/prisma/enums.js';
import { createHierarchy, createOrgFixture, resetDb } from '../../../test/helpers.js';
import type { Hierarchy, Login, Org } from '../../../test/helpers.js';

const app = createApp();
const url = '/api/v1/allowances/bank-report';
const period = 'from=2026-12-01&to=2026-12-31';
let org: Org;
let h: Hierarchy;
let salary: string;
let advance: string;

async function allowance(employeeId: string, businessUnitId: string, typeId: string, requested: number, approved: number | null, date = '2026-12-07', status: RequestStatus = 'APPROVED') {
  await prisma.allowanceRequest.create({
    data: {
      batchId: crypto.randomUUID(),
      employeeId,
      raisedByEmployeeId: h.rm.employeeId,
      raisedById: h.rm.user.id,
      businessUnitId,
      allowanceTypeId: typeId,
      requestedAmountPaise: requested,
      approvedAmountPaise: approved,
      fromDate: toDbDate(date),
      toDate: toDbDate(date),
      comment: 'Weekly payment',
      status,
      approverEmployeeId: h.om.employeeId,
      approverRole: 'OPERATIONAL_MANAGER',
    },
  });
}
const bank = (id: string, account: string | null, ifsc: string | null) =>
  prisma.employee.update({ where: { id }, data: { bankAccountEncrypted: account && encryptField(account, env.DATA_ENCRYPTION_KEY), ifsc } });

beforeEach(async () => {
  await resetDb();
  org = await createOrgFixture();
  h = await createHierarchy(org);
  salary = (await prisma.allowanceType.create({ data: { code: 'WEEKLY_SALARY', name: 'Weekly Salary' } })).id;
  advance = (await prisma.allowanceType.create({ data: { code: 'ADHOC_ADVANCE', name: 'Adhoc Advance' } })).id;
  await bank(h.d1.id, '001234567890123', 'IOBA0001234');
  await bank(h.d2.id, '987654321098', 'SBIN0004321');
  await bank(h.d5.id, '555555555555', 'HDFC0000001');
  await allowance(h.d1.id, org.nls.id, salary, 500_000, 450_050);
  await allowance(h.d1.id, org.nls.id, advance, 100_000, 100_000, '2026-12-14');
  await allowance(h.d2.id, org.nls.id, salary, 300_000, 300_000);
  await allowance(h.l1.id, org.nls.id, salary, 200_000, 200_000); // no bank details
  await allowance(h.d5.id, org.mod.id, salary, 700_000, 700_000); // other BU
  // Not payable: pending, rejected, other month.
  await allowance(h.d2.id, org.nls.id, salary, 1, null, '2026-12-08', 'PENDING');
  await allowance(h.d2.id, org.nls.id, salary, 1, null, '2026-12-08', 'REJECTED');
  await allowance(h.d2.id, org.nls.id, salary, 1, 1, '2026-11-30');
});

async function sheet(who: Login, query: string) {
  const res = await request(app).get(`${url}/export?${period}&${query}`).set(who.headers);
  expect(res.status, JSON.stringify(res.body)).toBe(200);
  const u = new URL(res.body.url);
  const file = await request(app).get(u.pathname + u.search).responseType('blob');
  const wb = new ExcelJS.Workbook();
  await wb.xlsx.load(file.body as never);
  const ws = wb.worksheets[0]!;
  const rows: unknown[][] = [];
  ws.eachRow((r) => rows.push((r.values as unknown[]).slice(1)));
  return { fileName: res.body.fileName as string, name: ws.name, rows };
}

describe('allowance bank report (APW / APO)', () => {
  it('splits approved allowances by IFSC and warns about incomplete bank details', async () => {
    const res = await request(app).get(`${url}?${period}`).set(h.hr.headers);
    expect(res.status).toBe(200);
    expect(res.body.apw).toEqual({ requests: 2, totalPaise: 550_050 });
    expect(res.body.apo).toEqual({ requests: 1, totalPaise: 300_000 });
    expect(res.body.warnings).toEqual([
      expect.objectContaining({ employeeId: h.l1.id, issues: ['MISSING_ACCOUNT', 'MISSING_IFSC'], requests: 1, totalPaise: 200_000 }),
    ]);
    const byType = await request(app).get(`${url}?${period}&allowanceTypeId=${advance}`).set(h.hr.headers);
    expect(byType.body).toMatchObject({ apw: { requests: 1, totalPaise: 100_000 }, apo: { requests: 0 }, warnings: [] });
    expect((await request(app).get(`${url}?${period}`).set(h.director.headers)).body.apo).toEqual({ requests: 2, totalPaise: 1_000_000 });
  });

  it('APW: exact columns, approved amount, full account number as text', async () => {
    const s = await sheet(h.hr, `format=APW&businessUnitId=${org.nls.id}`);
    expect(s.fileName).toBe('APW-NLS-2026-12-01-to-2026-12-31.xlsx');
    expect(s.name).toBe('APW');
    expect(s.rows).toEqual([
      ['Amount', 'Credit Account of IOB', 'Beneficiary Name', 'INR', 'Remarks'],
      [4500.5, '001234567890123', 'Driver One', 'INR', 'Weekly Salary'],
      [1000, '001234567890123', 'Driver One', 'INR', 'Adhoc Advance'],
    ]);
  });

  it('APO: exact columns', async () => {
    const s = await sheet(h.hr, 'format=APO');
    expect(s.rows).toEqual([
      ['Amount', 'Credit Account of Other Bank', 'Beneficiary Name', 'INR', 'NFT', 'IFSC Code', 'Remarks'],
      [3000, '987654321098', 'Driver Two', 'INR', 'NFT', 'SBIN0004321', 'Weekly Salary'],
    ]);
    const log = await prisma.auditLog.findFirstOrThrow({ where: { action: 'report.allowanceBank.export' } });
    expect(log.after).toMatchObject({ format: 'APO', requests: 1, leftOut: 1 });
    expect(JSON.stringify(log.after)).not.toContain('987654321098');
  });

  it('access: HR of the BU and the director only; an empty selection is refused', async () => {
    for (const who of [h.rm, h.om]) {
      expect((await request(app).get(`${url}?${period}`).set(who.headers)).status).toBe(403);
      expect((await request(app).get(`${url}/export?${period}&format=APW`).set(who.headers)).status).toBe(403);
    }
    expect((await request(app).get(`${url}?${period}&businessUnitId=${org.mod.id}`).set(h.hr.headers)).status).toBe(403);
    expect((await request(app).get(`${url}/export?${period}&format=APW`).set(h.hrMod.headers)).body.error.code).toBe('NOTHING_TO_EXPORT');
    expect((await request(app).get(`${url}?from=2026-12-31&to=2026-12-01`).set(h.hr.headers)).status).toBe(400);
  });

  it('the type filter of the allowance list', async () => {
    const res = await request(app).get(`/api/v1/allowances?scope=all&allowanceTypeId=${advance}`).set(h.hr.headers);
    expect(res.body.items).toHaveLength(1);
  });
});
