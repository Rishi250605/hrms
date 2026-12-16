import type { Request } from 'express';
import { ModuleRouter } from '../../lib/route.js';
import type { RouteInput } from '../../lib/route.js';
import { authUser } from '../employees/controller.js';
import { CelebrationsQuery, CelebrationsToday } from './schemas.js';
import * as s from './service.js';

export const celebrationsRouter = new ModuleRouter('/celebrations', 'Celebrations').route({
  method: 'get',
  path: '/today',
  operationId: 'getCelebrationsToday',
  summary: "Today's birthdays and work anniversaries: my own, and those of the people I see",
  access: { roles: 'any' },
  query: CelebrationsQuery,
  response: { status: 200, description: 'Today', schema: CelebrationsToday },
  handler: (i: RouteInput<undefined, typeof CelebrationsQuery, undefined>, req: Request) => s.getToday(authUser(req), i.query.businessUnitId),
});
