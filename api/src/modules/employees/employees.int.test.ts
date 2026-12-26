import request from 'supertest';
import { beforeEach, describe, expect, it } from 'vitest';
import { createApp } from '../../app.js';
import { addDays, todayIst, toDbDate } from '../../lib/dates.js';
import { prisma } from '../../lib/prisma.js';
import { createHierarchy, createOrgFixture, createStaff, resetDb, seedDriverRequirements, validDriverDocs } from '../../../test/helpers.js';
import type { Headers, Hierarchy, Org } from '../../../test/helpers.js';
import { getJobAsOf } from './service.js';

const app = createApp();
const api = '/api/v1';
let org: Org;
let h: Hierarchy;

beforeEach(async () => {
  await resetDb();
  org = await createOrgFixture();
  await seedDriverRequirements();
  h = await createHierarchy(org);
});

describe('onboarding of drivers / loadmen (HR)', () => {
  const body = (o: Record<string, unknown> = {}) => ({
    empCode: 'nls200',
    fullName: 'New Driver',
    phone: '98765 43210',
    joiningDate: '2026-01-01',
    category: 'DRIVER',
    employmentType: 'PERMANENT',
    businessUnitId: org.nls.id,
    pan: 'ABCDE1234F',
    aadhaarLast4: '9876',
    bankAccount: '123456789012',
    ifsc: 'SBIN0001234',
    job: { depotId: org.pune.id, designation: 'Driver', reportingToEmployeeId: h.rm.employeeId },
    ...o,
  });

  it('creates the employee with one BU, an open job row reporting to the RM, encrypted secrets', async () => {
    const res = await request(app).post(`${api}/employees`).set(h.hr.headers).send(body());
    expect(res.status).toBe(201);
    expect(res.body).toMatchObject({ empCode: 'NLS200', phone: '+919876543210', panMasked: 'XXXXXX234F', role: null, hasLogin: false, businessUnit: { code: 'NLS' } });
    expect(res.body.currentJob).toMatchObject({ effectiveFrom: '2026-01-01', effectiveTo: null, depot: { code: 'PUN' }, reportingTo: { employeeId: h.rm.employeeId } });
    const row = await prisma.employee.findUniqueOrThrow({ where: { id: res.body.id } });
    expect(row.panEncrypted).not.toContain('ABCDE');
    // The RM now sees them.
    expect((await request(app).get(`${api}/employees/${res.body.id}`).set(h.rm.headers)).status).toBe(200);
  });

  it('refuses OMs, other BUs, wrong reporting lines and depots of another BU', async () => {
    expect((await request(app).post(`${api}/employees`).set(h.om.headers).send(body())).status).toBe(403);
    expect((await request(app).post(`${api}/employees`).set(h.hr.headers).send(body({ businessUnitId: org.mod.id }))).status).toBe(403);
    const toOm = await request(app).post(`${api}/employees`).set(h.hr.headers).send(body({ job: { depotId: org.pune.id, designation: 'Driver', reportingToEmployeeId: h.om.employeeId } }));
    expect(toOm.body.error.code).toBe('INVALID_REPORTING_LINE');
    const otherDepot = await request(app).post(`${api}/employees`).set(h.hr.headers).send(body({ job: { depotId: org.mumbai.id, designation: 'Driver', reportingToEmployeeId: h.rm.employeeId } }));
    expect(otherDepot.status).toBe(400);
  });

  it('bank details are HR / director only, masked, and each read is audited', async () => {
    const id = (await request(app).post(`${api}/employees`).set(h.hr.headers).send(body())).body.id as string;
    expect((await request(app).get(`${api}/employees/${id}/bank-details`).set(h.rm.headers)).status).toBe(403);
    expect((await request(app).get(`${api}/employees/${id}/bank-details`).set(h.hr.headers)).body).toEqual({ accountMasked: 'XXXXXXXX9012', ifsc: 'SBIN0001234' });
    expect(await prisma.auditLog.count({ where: { action: 'employee.bankDetails.read', entityId: id } })).toBe(1);
    expect((await request(app).get(`${api}/employees/${id}`).set(h.rm.headers)).body.hasBankDetails).toBe(false);
  });

  it('HR and the director replace bank details; RMs and OMs cannot', async () => {
    const id = (await request(app).post(`${api}/employees`).set(h.hr.headers).send(body())).body.id as string;
    const put = (headers: Record<string, string>, bankAccount: string, ifsc: string) =>
      request(app).put(`${api}/employees/${id}/bank-details`).set(headers).send({ bankAccount, ifsc });
    expect((await put(h.rm.headers, '111122223333', 'IOBA0001234')).status).toBe(403);
    expect((await put(h.om.headers, '111122223333', 'IOBA0001234')).status).toBe(403);
    expect((await put(h.hr.headers, '111122223333', 'BAD')).status).toBe(400);
    expect((await put(h.hr.headers, '111122223333', 'ioba0001234')).body).toEqual({ accountMasked: 'XXXXXXXX3333', ifsc: 'IOBA0001234' });
    expect((await put(h.director.headers, '444455556666', 'HDFC0001234')).body).toEqual({ accountMasked: 'XXXXXXXX6666', ifsc: 'HDFC0001234' });
    const row = await prisma.employee.findUniqueOrThrow({ where: { id } });
    expect(row.bankAccountEncrypted).not.toContain('444455556666');
    expect(await prisma.auditLog.count({ where: { action: 'employee.bankDetails.update', entityId: id } })).toBe(2);
  });
});

describe('drivers / loadmen added by an RM (HR approval)', () => {
  const body = (o: Record<string, unknown> = {}) => ({
    empCode: 'NLS300',
    fullName: 'Team Driver',
    phone: '98765 43211',
    joiningDate: '2026-01-01',
    category: 'DRIVER',
    employmentType: 'PERMANENT',
    businessUnitId: org.nls.id,
    job: { depotId: org.pune.id, designation: 'Driver' },
    ...o,
  });
  const add = async () => {
    const res = await request(app).post(`${api}/employees`).set(h.rm.headers).send(body());
    expect(res.status).toBe(201);
    return res.body.id as string;
  };

  it('the RM adds to their own team as PENDING_APPROVAL; HR is notified and approves', async () => {
    const id = await add();
    const e = (await request(app).get(`${api}/employees/${id}`).set(h.rm.headers)).body;
    expect(e).toMatchObject({ status: 'PENDING_APPROVAL', reportingTo: { employeeId: h.rm.employeeId } });
    expect(await prisma.notification.count({ where: { recipientUserId: h.hr.user.id, type: 'EMPLOYEE_SUBMITTED' } })).toBe(1);
    // Not markable until approved.
    const team = await request(app).get(`${api}/attendance/team?date=${todayIst()}`).set(h.rm.headers);
    expect(JSON.stringify(team.body)).not.toContain(id);
    // The RM cannot approve; HR's queue shows it.
    expect((await request(app).post(`${api}/employees/${id}/approve`).set(h.rm.headers)).status).toBe(403);
    expect((await request(app).get(`${api}/employees?status=PENDING_APPROVAL`).set(h.hr.headers)).body.items.map((i: { id: string }) => i.id)).toEqual([id]);
    const ok = await request(app).post(`${api}/employees/${id}/approve`).set(h.hr.headers);
    expect(ok.body).toMatchObject({ status: 'ACTIVE' });
    expect(ok.body.approvedAt).not.toBeNull();
    expect(await prisma.notification.count({ where: { recipientUserId: h.rm.user.id, type: 'EMPLOYEE_APPROVED' } })).toBe(1);
    expect((await request(app).post(`${api}/employees/${id}/approve`).set(h.hr.headers)).body.error.code).toBe('NOT_PENDING');
  });

  it('an RM cannot add to another RM’s team or a BU they are not in', async () => {
    expect((await request(app).post(`${api}/employees`).set(h.rm.headers).send(body({ job: { depotId: org.pune.id, designation: 'Driver', reportingToEmployeeId: h.rm2.employeeId } }))).status).toBe(403);
    expect((await request(app).post(`${api}/employees`).set(h.rm.headers).send(body({ businessUnitId: org.bms.id }))).status).toBe(403);
  });

  it('a rejected record is resubmitted when the RM fixes it', async () => {
    const id = await add();
    const rej = await request(app).post(`${api}/employees/${id}/reject`).set(h.hr.headers).send({ reason: 'Wrong phone' });
    expect(rej.body).toMatchObject({ status: 'REJECTED', rejectionReason: 'Wrong phone' });
    const fixed = await request(app).patch(`${api}/employees/${id}`).set(h.rm.headers).send({ phone: '98765 43299' });
    expect(fixed.body).toMatchObject({ status: 'PENDING_APPROVAL', rejectionReason: null, phone: '+919876543299' });
  });

  it('RM / HR / director delete a record added by mistake and the ID is freed; people with history are exited instead', async () => {
    const id = await add();
    expect((await request(app).delete(`${api}/employees/${id}`).set(h.rm2.headers)).status).toBe(404);
    expect((await request(app).delete(`${api}/employees/${id}`).set(h.om.headers)).status).toBe(403);
    expect((await request(app).delete(`${api}/employees/${id}`).set(h.rm.headers)).status).toBe(204);
    expect((await request(app).get(`${api}/employees/${id}`).set(h.hr.headers)).status).toBe(404);
    expect(await prisma.auditLog.count({ where: { action: 'employee.delete', entityId: id } })).toBe(1);
    expect((await request(app).post(`${api}/employees`).set(h.rm.headers).send(body())).status).toBe(201);

    await prisma.attendanceMark.create({
      data: { employeeId: h.d1.id, businessUnitId: org.nls.id, date: toDbDate(todayIst()), status: 'PRESENT', approvalState: 'APPROVED', source: 'MANAGER', markedById: h.rm.user.id, markedAt: new Date() },
    });
    expect((await request(app).delete(`${api}/employees/${h.d1.id}`).set(h.hr.headers)).body.error.code).toBe('EMPLOYEE_HAS_HISTORY');
    expect((await request(app).delete(`${api}/employees/${h.d2.id}`).set(h.director.headers)).status).toBe(204);
    expect((await request(app).delete(`${api}/employees/${h.rm2.employeeId}`).set(h.director.headers)).body.error.code).toBe('EMPLOYEE_HAS_LOGIN');
  });

  it('only the director changes an Employee ID (BU prefix, unique)', async () => {
    const id = h.d1.id;
    expect((await request(app).patch(`${api}/employees/${id}`).set(h.hr.headers).send({ empCode: 'NLS901' })).status).toBe(403);
    expect((await request(app).patch(`${api}/employees/${id}`).set(h.rm.headers).send({ empCode: 'NLS901' })).status).toBe(403);
    const bad = await request(app).patch(`${api}/employees/${id}`).set(h.director.headers).send({ empCode: 'BMS901' });
    expect(bad.body.error.code).toBe('INVALID_EMP_CODE');
    const d2 = await prisma.employee.findUniqueOrThrow({ where: { id: h.d2.id }, select: { empCode: true } });
    expect((await request(app).patch(`${api}/employees/${id}`).set(h.director.headers).send({ empCode: d2.empCode })).body.error.code).toBe('EMP_CODE_TAKEN');
    const ok = await request(app).patch(`${api}/employees/${id}`).set(h.director.headers).send({ empCode: 'nls901' });
    expect(ok.status).toBe(200);
    expect(ok.body.empCode).toBe('NLS901');
  });
});

describe('effective-dated job history', () => {
  it('a transfer to another RM / depot closes the open row and opens a new one', async () => {
    const effective = addDays(todayIst(), 10);
    const res = await request(app).post(`${api}/employees/${h.d1.id}/job-changes`).set(h.hr.headers).send({ effectiveFrom: effective, reportingToEmployeeId: h.rm2.employeeId, reason: 'Team change' });
    expect(res.status).toBe(201);
    expect(res.body.jobs[1]).toMatchObject({ effectiveTo: effective });
    expect((await getJobAsOf(h.d1.id, todayIst()))?.reportingToEmployeeId).toBe(h.rm.employeeId);
    expect((await getJobAsOf(h.d1.id, effective))?.reportingToEmployeeId).toBe(h.rm2.employeeId);
  });

  it('moving a driver to a depot of another BU moves their business unit too', async () => {
    const res = await request(app)
      .post(`${api}/employees/${h.d1.id}/job-changes`)
      .set(h.hr.headers)
      .send({ effectiveFrom: addDays(todayIst(), 1), depotId: org.mumbai.id, reportingToEmployeeId: h.rmBms.employeeId, reason: 'Transfer' });
    expect(res.status).toBe(201);
    expect(res.body.businessUnits.map((b: { code: string }) => b.code)).toEqual(['BMS']);
  });

  it('the database refuses overlapping job rows (exclusion constraint)', async () => {
    await expect(
      prisma.employeeJob.create({ data: { employeeId: h.d1.id, depotId: org.pune.id, designation: 'X', effectiveFrom: toDbDate('2025-03-01'), effectiveTo: toDbDate('2025-04-01') } }),
    ).rejects.toThrow();
    await expect(
      prisma.employeeJob.create({ data: { employeeId: h.d1.id, depotId: org.pune.id, designation: 'X', effectiveFrom: toDbDate('2024-01-02'), effectiveTo: toDbDate('2024-01-01') } }),
    ).rejects.toThrow();
  });

  it('an exit closes the job row; an exited manager can no longer sign in', async () => {
    const res = await request(app).post(`${api}/employees/${h.rm2.employeeId}/exit`).set(h.director.headers).send({ exitDate: '2025-12-31', reason: 'Resigned' });
    expect(res.status).toBe(200);
    expect(res.body.status).toBe('EXITED');
    expect((await prisma.user.findUniqueOrThrow({ where: { id: h.rm2.user.id } })).isActive).toBe(false);
    expect((await request(app).get(`${api}/me`).set(h.rm2.headers)).status).toBe(401);
  });
});

describe('documents', () => {
  async function upload(headers: Headers, employeeId: string) {
    const presign = await request(app).post(`${api}/uploads/presign`).set(headers).send({ employeeId, purpose: 'DOCUMENT', contentType: 'image/jpeg', sizeBytes: 3 });
    expect(presign.status).toBe(200);
    const url = new URL(presign.body.url as string);
    expect((await request(app).put(url.pathname + url.search).set('Content-Type', 'image/jpeg').send(Buffer.from([1, 2, 3]))).status).toBe(200);
    return presign.body.key as string;
  }

  it('RM captures → HR verifies → rosterable; other RMs cannot reach the file', async () => {
    const e = await createStaff({ businessUnitId: org.nls.id, depotId: org.pune.id, reportsTo: h.rm.employeeId, docs: validDriverDocs().slice(0, 2) });
    const key = await upload(h.rm.headers, e.id);
    const doc = await request(app).post(`${api}/employees/${e.id}/documents`).set(h.rm.headers).send({ type: 'MEDICAL_FITNESS', number: 'MED-1', expiryDate: '2099-01-01', fileKey: key });
    expect(doc.status).toBe(201);
    expect((await request(app).post(`${api}/documents/${doc.body.id}/verify`).set(h.rm.headers).send({})).status).toBe(403);
    expect((await request(app).post(`${api}/documents/${doc.body.id}/verify`).set(h.hr.headers).send({})).body.status).toBe('VERIFIED');
    expect((await request(app).get(`${api}/employees/${e.id}`).set(h.rm.headers)).body.compliance).toMatchObject({ overall: 'OK', rosterable: true });
    expect((await request(app).get(`${api}/documents/${doc.body.id}/file-url`).set(h.rm2.headers)).status).toBe(404);
    expect((await request(app).post(`${api}/uploads/presign`).set(h.rm2.headers).send({ employeeId: e.id, purpose: 'DOCUMENT', contentType: 'image/jpeg', sizeBytes: 3 })).status).toBe(404);
  });

  it('the HR verification queue is limited to HR’s business units', async () => {
    for (const e of [h.d1, h.d5]) {
      await prisma.document.create({ data: { employeeId: e.id, type: 'PSV_BADGE', number: 'X1', status: 'PENDING_VERIFICATION' } });
    }
    expect((await request(app).get(`${api}/documents?status=PENDING_VERIFICATION`).set(h.hr.headers)).body.items).toHaveLength(1);
    expect((await request(app).get(`${api}/documents?status=PENDING_VERIFICATION`).set(h.hrMod.headers)).body.items).toHaveLength(1);
    expect((await request(app).get(`${api}/documents?status=PENDING_VERIFICATION`).set(h.director.headers)).body.items).toHaveLength(2);
  });

  it('keeps only the last 4 Aadhaar digits and masks PAN', async () => {
    const a = await request(app).post(`${api}/employees/${h.d1.id}/documents`).set(h.hr.headers).send({ type: 'AADHAAR', number: '1234 5678 9012', fileKey: await upload(h.hr.headers, h.d1.id) });
    expect(a.body.number).toBe('9012');
    const p = await request(app).post(`${api}/employees/${h.d1.id}/documents`).set(h.hr.headers).send({ type: 'PAN', number: 'abcde1234f', fileKey: await upload(h.hr.headers, h.d1.id) });
    expect(p.body.number).toBe('XXXXXX234F');
  });
});

describe('logins stay in step with their employee record', () => {
  it('editing a manager’s name / phone updates the login shown in the app', async () => {
    const res = await request(app).patch(`${api}/employees/${h.rm.employeeId}`).set(h.director.headers).send({ fullName: 'Thiru', phone: '+918190041400' });
    expect(res.status).toBe(200);
    expect(await prisma.user.findUniqueOrThrow({ where: { id: h.rm.user.id } })).toMatchObject({ name: 'Thiru', phone: '+918190041400' });
    expect(await prisma.auditLog.count({ where: { action: 'user.update', entityId: h.rm.user.id } })).toBe(1);
  });
});

describe('joining date (director only)', () => {
  const patch = (who: { headers: Headers }, id: string, body: object) => request(app).patch(`${api}/employees/${id}`).set(who.headers).send(body);
  const history = (who: { headers: Headers }, id: string) => request(app).get(`${api}/employees/${id}/joining-date-history`).set(who.headers);

  it('the director changes it; the first job row follows and the history shows from / to / who / when', async () => {
    for (const who of [h.hr, h.rm]) expect((await patch(who, h.d1.id, { joiningDate: '2024-06-01' })).status).toBe(403);
    const res = await patch(h.director, h.d1.id, { joiningDate: '2024-06-01' });
    expect(res.status).toBe(200);
    expect(res.body.joiningDate).toBe('2024-06-01');
    expect(res.body.currentJob.effectiveFrom).toBe('2024-06-01');
    expect(await getJobAsOf(h.d1.id, '2024-06-01')).not.toBeNull();
    expect((await patch(h.director, h.d1.id, { joiningDate: '2025-03-01' })).status).toBe(200);
    // Saving the same date again is not a change.
    expect((await patch(h.director, h.d1.id, { joiningDate: '2025-03-01' })).status).toBe(200);
    const log = await history(h.director, h.d1.id);
    expect(log.body.items).toEqual([
      { from: '2024-06-01', to: '2025-03-01', changedByName: 'Director', changedAt: expect.any(String) },
      { from: '2025-01-01', to: '2024-06-01', changedByName: 'Director', changedAt: expect.any(String) },
    ]);
    expect((await history(h.hr, h.d1.id)).status).toBe(403);
    // A manager's record too.
    expect((await patch(h.director, h.rm.employeeId, { joiningDate: '2024-01-15' })).body.joiningDate).toBe('2024-01-15');
  });

  it('refuses impossible dates and dates after existing records', async () => {
    expect((await patch(h.director, h.d1.id, { joiningDate: '2025-02-30' })).status).toBe(400);
    expect((await patch(h.director, h.d1.id, { joiningDate: '1900-01-01' })).status).toBe(400);
    expect((await patch(h.director, h.d1.id, { dob: '1990-05-05', joiningDate: '1989-01-01' })).status).toBe(400);
    await prisma.employee.update({ where: { id: h.d2.id }, data: { exitDate: toDbDate('2025-12-31') } });
    expect((await patch(h.director, h.d2.id, { joiningDate: '2026-01-01' })).status).toBe(400);

    await prisma.attendanceMark.create({
      data: { employeeId: h.d1.id, businessUnitId: org.nls.id, date: toDbDate('2025-02-10'), status: 'PRESENT', approvalState: 'APPROVED', source: 'MANAGER', markedById: h.rm.user.id, markedAt: new Date() },
    });
    const late = await patch(h.director, h.d1.id, { joiningDate: '2025-02-11' });
    expect(late.status).toBe(409);
    expect(late.body.error).toMatchObject({ code: 'JOINING_DATE_AFTER_RECORDS', details: { earliest: '2025-02-10' } });
    expect((await patch(h.director, h.d1.id, { joiningDate: '2025-02-10' })).status).toBe(200);
  });
});
