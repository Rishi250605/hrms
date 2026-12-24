import { EmployeeCategory } from '../../generated/prisma/enums.js';
import type { DocumentType } from '../../generated/prisma/enums.js';

export const EMPLOYEE_CATEGORIES = Object.values(EmployeeCategory);

/**
 * Initial document requirements seeded into DocumentRequirement (HR edits them in the app).
 * DRIVER follows CLAUDE.md §6 (DL, PSV badge, medical).
 * TODO(business): confirm requirements for conductors, helpers, mechanics and depot staff.
 */
export const DEFAULT_DOCUMENT_REQUIREMENTS: Partial<Record<EmployeeCategory, DocumentType[]>> = {
  DRIVER: ['DRIVING_LICENCE', 'PSV_BADGE', 'MEDICAL_FITNESS'],
};

/**
 * Employees an RM added that HR has not approved yet (or rejected). They are visible in the employee list
 * but cannot be marked, rostered, paid or given leave / allowances until approved.
 */
export const UNAPPROVED_STATUSES = ['PENDING_APPROVAL', 'REJECTED'] as const;
export const isUnapproved = (status: string) => (UNAPPROVED_STATUSES as readonly string[]).includes(status);

/** Shape of bank details, checked on entry and again before a bank payment file is written. */
export const IFSC_PATTERN = /^[A-Z]{4}0[A-Z0-9]{6}$/;
export const BANK_ACCOUNT_PATTERN = /^\d{9,18}$/;
