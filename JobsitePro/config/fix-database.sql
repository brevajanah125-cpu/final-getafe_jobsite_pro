-- STEP 1 FIX: Only run these index queries if archived_at column already exists
-- This skips the ALTER TABLE since the column is already there

-- Add performance indexes (safe to run - won't error if they exist)
CREATE INDEX IF NOT EXISTS idx_archived_at ON support_tickets(archived_at);
CREATE INDEX IF NOT EXISTS idx_status_archived ON support_tickets(status, archived_at);
CREATE INDEX IF NOT EXISTS idx_auto_archive ON support_tickets(status, updated_at, archived_at);

-- Verify the column exists
SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_NAME = 'support_tickets' AND COLUMN_NAME = 'archived_at';
