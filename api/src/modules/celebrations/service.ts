import { fromDbDate, todayIst, istInstant } from '../../lib/dates.js';
import { logger } from '../../lib/logger.js';
import { prisma } from '../../lib/prisma.js';
import type { Db } from '../../lib/prisma.js';
import type { AuthUser } from '../../lib/context.js';
import type { EmployeeCategory, Role } from '../../generated/prisma/enums.js';
import { reportingToOf } from '../access/hierarchy.js';
import { businessUnitsFor, visibleEmployeeIds } from '../access/scope.js';
import { directorsOf, hrOf, notify } from '../notifications/service.js';

/**
 * Birthdays (Employee.dob) and work anniversaries (Employee.joiningDate, 1 year and more) of active employees.
 * Feb 29 is celebrated on Feb 28 in years that have no Feb 29.
 */
export type CelebrationKind = 'BIRTHDAY' | 'WORK_ANNIVERSARY';

const isLeap = (y: number) => (y % 4 === 0 && y % 100 !== 0) || y % 400 === 0;

/** True when `anniversary` (YYYY-MM-DD) falls on the month / day of `date` (YYYY-MM-DD). */
export function fallsOn(anniversary: string, date: string): boolean {
  const md = anniversary.slice(5);
  const year = Number(date.slice(0, 4));
  const effective = md === '02-29' && !isLeap(year) ? '02-28' : md;
  return effective === date.slice(5);
}

export interface Celebrant {
  id: string;
  empCode: string;
  fullName: string;
  category: EmployeeCategory;
  role: Role | null;
  userId: string | null;
  primaryBusinessUnitId: string | null;
  businessUnitIds: string[];
  kind: CelebrationKind;
  years: number | null;
}

/** Everyone with a birthday or work anniversary on `date` (one entry per occasion). */
export async function celebrantsOn(db: Db, date: string): Promise<Celebrant[]> {
  const rows = await db.employee.findMany({
    where: { deletedAt: null, status: { in: ['ACTIVE', 'ON_NOTICE'] } },
    select: {
      id: true,
      empCode: true,
      fullName: true,
      category: true,
      dob: true,
      joiningDate: true,
      user: { select: { id: true, role: true, isActive: true } },
      businessUnits: { select: { businessUnitId: true, isPrimary: true } },
    },
    orderBy: { empCode: 'asc' },
  });
  const out: Celebrant[] = [];
  for (const e of rows) {
    const base = {
      id: e.id,
      empCode: e.empCode,
      fullName: e.fullName,
      category: e.category,
      role: e.user?.role ?? null,
      userId: e.user?.isActive ? e.user.id : null,
      primaryBusinessUnitId: e.businessUnits.find((b) => b.isPrimary)?.businessUnitId ?? e.businessUnits[0]?.businessUnitId ?? null,
      businessUnitIds: e.businessUnits.map((b) => b.businessUnitId),
    };
    if (e.dob && fallsOn(fromDbDate(e.dob), date)) out.push({ ...base, kind: 'BIRTHDAY', years: null });
    const joined = fromDbDate(e.joiningDate);
    const years = Number(date.slice(0, 4)) - Number(joined.slice(0, 4));
    if (years >= 1 && fallsOn(joined, date)) out.push({ ...base, kind: 'WORK_ANNIVERSARY', years });
  }
  return out;
}

/** Home widget: the caller's own occasions and those of the people they see (HR / director: their BUs; OM / RM: their reporting tree). */
export async function getToday(user: AuthUser, businessUnitId?: string) {
  const date = todayIst();
  const bus = businessUnitsFor(user, businessUnitId);
  const all = await celebrantsOn(prisma, date);
  const visible = await visibleEmployeeIds(prisma, user, 'employees', date);
  const visibleSet = visible ? new Set(visible) : null;
  const buRows = await prisma.businessUnit.findMany({ select: { id: true, code: true, name: true } });
  const buById = new Map(buRows.map((b) => [b.id, b]));
  const mine = all.filter((c) => c.id === user.employeeId).map((c) => ({ kind: c.kind, years: c.years }));
  const people = all
    .filter((c) => c.id !== user.employeeId && c.role !== 'DIRECTOR')
    .filter((c) => c.businessUnitIds.some((b) => bus.includes(b)))
    .filter((c) => !visibleSet || visibleSet.has(c.id))
    .map((c) => ({
      employee: { id: c.id, empCode: c.empCode, fullName: c.fullName, category: c.category, role: c.role },
      businessUnit: c.primaryBusinessUnitId ? (buById.get(c.primaryBusinessUnitId) ?? null) : null,
      kind: c.kind,
      years: c.years,
    }));
  return { date, mine, people };
}

const ordinalYears = (n: number) => `${n} year${n === 1 ? '' : 's'}`;

/** Logins above the employee in the reporting line on `date` (RM, OM, HR, … up to 5 levels). */
async function managerUserIds(db: Db, employeeId: string, date: string): Promise<string[]> {
  const ids: string[] = [];
  let current = employeeId;
  for (let i = 0; i < 5; i++) {
    const up = (await reportingToOf(db, [current], date)).get(current);
    if (!up || ids.includes(up)) break;
    ids.push(up);
    current = up;
  }
  if (ids.length === 0) return [];
  const users = await db.user.findMany({ where: { employeeId: { in: ids }, isActive: true }, select: { id: true } });
  return users.map((u) => u.id);
}

/**
 * Daily job: notifies the reporting line, HR of the employee's primary BU and the directors of today's birthdays and
 * work anniversaries, and wishes the person themself when they have a login. Idempotent per day (a recipient who
 * already got today's notice for that occasion is skipped).
 */
export async function runCelebrations(now = new Date()): Promise<{ date: string; occasions: number; notified: number }> {
  const date = todayIst(now);
  const dayStart = istInstant(date, '00:00');
  const celebrants = await celebrantsOn(prisma, date);
  const directors = await directorsOf(prisma);
  let notified = 0;
  for (const c of celebrants) {
    if (!c.primaryBusinessUnitId && c.role !== 'DIRECTOR') continue;
    const bu = c.primaryBusinessUnitId ?? (await prisma.businessUnit.findFirst({ select: { id: true }, orderBy: { code: 'asc' } }))?.id;
    if (!bu) continue;
    const type = c.kind === 'BIRTHDAY' ? 'BIRTHDAY' : 'WORK_ANNIVERSARY';
    const already = new Set(
      (
        await prisma.notification.findMany({
          where: { type: { in: [type, `${type}_WISH`] }, entityId: c.id, createdAt: { gte: dayStart } },
          select: { recipientUserId: true },
        })
      ).map((n) => n.recipientUserId),
    );
    const managers = await managerUserIds(prisma, c.id, date);
    const hr = await hrOf(prisma, bu);
    const recipients = [...new Set([...managers, ...hr, ...directors])].filter((u) => u !== c.userId && !already.has(u));
    const who = `${c.fullName} (${c.empCode})`;
    if (recipients.length > 0) {
      await notify(recipients, {
        type,
        title: c.kind === 'BIRTHDAY' ? `🎂 Birthday today: ${c.fullName}` : `🎉 Work anniversary: ${c.fullName}`,
        body: c.kind === 'BIRTHDAY' ? `${who} has a birthday today. Wish them a happy birthday!` : `${who} completes ${ordinalYears(c.years!)} with us today. Congratulate them!`,
        entityType: 'EMPLOYEE',
        entityId: c.id,
        businessUnitId: bu,
      });
      notified += recipients.length;
    }
    if (c.userId && !already.has(c.userId)) {
      await notify([c.userId], {
        type: `${type}_WISH`,
        title: c.kind === 'BIRTHDAY' ? `🎂 Happy birthday, ${c.fullName}!` : `🎉 Happy work anniversary, ${c.fullName}!`,
        body:
          c.kind === 'BIRTHDAY'
            ? 'Wishing you a wonderful year ahead. Have a great day!'
            : `Thank you for ${ordinalYears(c.years!)} with us. Here's to many more!`,
        entityType: 'CELEBRATION',
        entityId: c.id,
        businessUnitId: bu,
      });
      notified += 1;
    }
  }
  const result = { date, occasions: celebrants.length, notified };
  logger.info(result, 'Celebrations notified');
  return result;
}
