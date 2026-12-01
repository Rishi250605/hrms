-- AlterEnum
ALTER TYPE "EmployeeStatus" ADD VALUE 'PENDING_APPROVAL';
ALTER TYPE "EmployeeStatus" ADD VALUE 'REJECTED';

-- AlterTable
ALTER TABLE "employees" ADD COLUMN     "approved_at" TIMESTAMPTZ(3),
ADD COLUMN     "approved_by_id" UUID,
ADD COLUMN     "rejection_reason" TEXT;
