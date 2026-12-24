-- 1.5P and 2P attendance (own migration: a new enum value cannot be used in the transaction that adds it).
ALTER TYPE "AttendanceStatus" ADD VALUE IF NOT EXISTS 'ONE_AND_HALF_SHIFT' BEFORE 'ABSENT';
ALTER TYPE "AttendanceStatus" ADD VALUE IF NOT EXISTS 'DOUBLE_SHIFT' BEFORE 'ABSENT';
