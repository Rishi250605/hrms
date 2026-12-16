import { registry, z } from '../../lib/openapi.js';
import { IsoDate } from '../../lib/schemas.js';
import { AttendanceEmployee } from '../attendance/schemas.js';
import { BusinessUnitRef } from '../employees/schemas.js';

export const CelebrationKindSchema = registry.register('CelebrationKind', z.enum(['BIRTHDAY', 'WORK_ANNIVERSARY']));

export const CelebrationItem = registry.register(
  'CelebrationItem',
  z.object({
    employee: AttendanceEmployee,
    businessUnit: BusinessUnitRef.nullable(),
    kind: CelebrationKindSchema,
    years: z.number().int().nullable().openapi({ description: 'Completed years of service (work anniversaries only; ages are never returned)' }),
  }),
);

export const CelebrationsToday = registry.register(
  'CelebrationsToday',
  z.object({
    date: IsoDate,
    mine: z.array(z.object({ kind: CelebrationKindSchema, years: z.number().int().nullable() })).openapi({ description: "The caller's own birthday / work anniversary today" }),
    people: z.array(CelebrationItem).openapi({ description: 'Birthdays and work anniversaries today of the people the caller sees (not the caller)' }),
  }),
);

export const CelebrationsQuery = z.object({ businessUnitId: z.uuid().optional() });
