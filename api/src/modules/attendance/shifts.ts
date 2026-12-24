import type { AttendanceStatus } from '../../generated/prisma/enums.js';

/**
 * How many shifts a day with this (approved) status is worth. Reports and the dashboard sum these; there is no
 * in-house payroll engine, so "Total shifts" in the attendance report is the figure salaries are worked out from.
 * TODO(business): confirm that an on-duty (OD) day counts as one shift.
 */
export const SHIFT_VALUE: Record<AttendanceStatus, number> = {
  PRESENT: 1,
  ONE_AND_HALF_SHIFT: 1.5,
  DOUBLE_SHIFT: 2,
  HALF_DAY: 0.5,
  ON_DUTY: 1,
  ABSENT: 0,
  ON_LEAVE: 0,
  WEEKLY_OFF: 0,
  HOLIDAY: 0,
};

const LABEL: Partial<Record<AttendanceStatus, string>> = {
  ONE_AND_HALF_SHIFT: '1.5 shifts (1.5P)',
  DOUBLE_SHIFT: '2 shifts (2P)',
};

/** Status as written in notification texts ("half day", "2 shifts (2P)"). */
export const statusText = (s: AttendanceStatus): string => LABEL[s] ?? s.replace(/_/g, ' ').toLowerCase();
