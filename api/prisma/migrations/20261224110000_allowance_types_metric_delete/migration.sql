-- Metrics are soft-deleted so past weekly values stay readable.
ALTER TABLE "performance_metrics" ADD COLUMN "deleted_at" TIMESTAMPTZ(3);

-- New allowance types (an existing type with the same code is kept as it is).
WITH added AS (
  INSERT INTO "allowance_types" ("id", "code", "name", "is_active", "updated_at")
  VALUES
    (gen_random_uuid(), 'WEEKLY_SALARY', 'Weekly Salary', true, now()),
    (gen_random_uuid(), 'ADHOC_ADVANCE', 'Adhoc Advance', true, now()),
    (gen_random_uuid(), 'WEEKLY_ADVANCE', 'Weekly Advance', true, now())
  ON CONFLICT ("code") DO NOTHING
  RETURNING "id", "code", "name"
)
INSERT INTO "audit_logs" ("id", "action", "entity_type", "entity_id", "after")
SELECT gen_random_uuid(), 'allowanceType.create', 'AllowanceType', "id"::text, jsonb_build_object('code', "code", 'name', "name", 'migration', '20261224110000') FROM added;

-- Batta is withdrawn: no longer selectable. Past requests keep pointing at it.
WITH retired AS (
  UPDATE "allowance_types" SET "is_active" = false, "updated_at" = now()
  WHERE ("code" = 'BATTA' OR lower("name") = 'batta') AND "is_active"
  RETURNING "id"
)
INSERT INTO "audit_logs" ("id", "action", "entity_type", "entity_id", "before", "after")
SELECT gen_random_uuid(), 'allowanceType.update', 'AllowanceType', "id"::text, '{"isActive": true}'::jsonb, '{"isActive": false, "migration": "20261224110000"}'::jsonb FROM retired;
