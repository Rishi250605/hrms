import request from 'supertest';
import { beforeEach, describe, expect, it } from 'vitest';
import { createApp } from '../../app.js';
import { todayIst, toDbDate } from '../../lib/dates.js';
import { prisma } from '../../lib/prisma.js';
import { createHierarchy, createOrgFixture, resetDb } from '../../../test/helpers.js';
import type { Hierarchy, Org } from '../../../test/helpers.js';
import { runCelebrations } from './service.js';

const app = createApp();
const api = '/api/v1';
let org: Org;
let h: Hierarchy;
const today = todayIst();
const yearsAgo = (n: number) => `${Number(today.slice(0, 4)) - n}${today.slice(4)}`;

beforeEach(async () => {
  await resetDb();
  org = await createOrgFixture();
  h = await createHierarchy(org);
  // d1: birthday today; rm: 3-year work anniversary today.
  await prisma.employee.update({ where: { id: h.d1.id }, data: { dob: toDbDate(yearsAgo(30)) } });
  await prisma.employee.update({ where: { id: h.rm.employeeId }, data: { joiningDate: toDbDate(yearsAgo(3)) } });
});

describe('celebrations', () => {
  it('home widget: own occasions plus the people in scope', async () => {
    const rm = await request(app).get(`${api}/celebrations/today`).set(h.rm.headers);
    expect(rm.status).toBe(200);
    expect(rm.body.mine).toEqual([{ kind: 'WORK_ANNIVERSARY', years: 3 }]);
    expect(rm.body.people.map((p: { employee: { id: string }; kind: string }) => [p.employee.id, p.kind])).toEqual([[h.d1.id, 'BIRTHDAY']]);
    const hr = await request(app).get(`${api}/celebrations/today`).set(h.hr.headers);
    expect(hr.body.people).toHaveLength(2);
    const rm2 = await request(app).get(`${api}/celebrations/today`).set(h.rm2.headers);
    expect(rm2.body.people).toHaveLength(0);
    const hrMod = await request(app).get(`${api}/celebrations/today`).set(h.hrMod.headers);
    expect(hrMod.body.people).toHaveLength(0);
  });

  it('job notifies the reporting line, HR and the director, wishes the person, and is idempotent', async () => {
    await runCelebrations();
    const count = (userId: string, type: string) => prisma.notification.count({ where: { recipientUserId: userId, type } });
    expect(await count(h.rm.user.id, 'BIRTHDAY')).toBe(1);
    expect(await count(h.om.user.id, 'BIRTHDAY')).toBe(1);
    expect(await count(h.hr.user.id, 'BIRTHDAY')).toBe(1);
    expect(await count(h.director.user.id, 'BIRTHDAY')).toBe(1);
    expect(await count(h.hrMod.user.id, 'BIRTHDAY')).toBe(0);
    expect(await count(h.rm.user.id, 'WORK_ANNIVERSARY_WISH')).toBe(1);
    expect(await count(h.rm.user.id, 'WORK_ANNIVERSARY')).toBe(0);
    expect(await count(h.om.user.id, 'WORK_ANNIVERSARY')).toBe(1);
    await runCelebrations();
    expect(await count(h.director.user.id, 'BIRTHDAY')).toBe(1);
    expect(await count(h.rm.user.id, 'WORK_ANNIVERSARY_WISH')).toBe(1);
  });
});
