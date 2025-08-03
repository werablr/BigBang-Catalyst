-- =============================================================================
-- CLEANUP LEGACY INFRA_TASKS RECORDS
-- =============================================================================
-- Purpose: Remove all legacy null records from 2025-07-31, keep proper records from 2025-08-03
-- Date: 2025-08-03
-- Author: Claude Code + Brian Rogers
-- =============================================================================

-- STEP 1: Backup query - show what will be deleted
SELECT 
    'RECORDS TO BE DELETED:' as action,
    id,
    phase,
    task_title,
    task_code,
    category,
    created_at
FROM infra_tasks 
WHERE task_title IS NULL 
AND created_at::date = '2025-07-31'
ORDER BY phase;

-- STEP 2: Delete legacy null records from 2025-07-31
DELETE FROM infra_tasks 
WHERE task_title IS NULL 
AND created_at::date = '2025-07-31';

-- STEP 3: Verification - show remaining Phase 3 records
SELECT 
    'REMAINING RECORDS:' as action,
    phase,
    task_code,
    task_title,
    status,
    category,
    gate,
    created_at
FROM infra_tasks 
WHERE phase LIKE '3.%'
ORDER BY phase;

-- =============================================================================
-- EXPECTED RESULT:
-- - Remove 8 legacy null records (phases 3.1-3.8 from 2025-07-31)
-- - Keep 3 proper records (phases 3.4, 3.5, 3.6 from 2025-08-03)
-- - Clean database ready for consistent phase numbering
-- =============================================================================