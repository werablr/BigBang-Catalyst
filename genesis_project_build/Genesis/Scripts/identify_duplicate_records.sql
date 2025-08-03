-- =============================================================================
-- IDENTIFY DUPLICATE/LEGACY RECORDS FOR CLEANUP
-- =============================================================================
-- Purpose: Find all duplicate or legacy records that need cleanup
-- Date: 2025-08-03
-- =============================================================================

-- Find all records with null task_title (likely legacy/incomplete)
SELECT 
    id,
    phase,
    task_title,
    task_code,
    status,
    category,
    created_at,
    'NULL_TITLE' as cleanup_reason
FROM infra_tasks 
WHERE task_title IS NULL
ORDER BY phase;

-- Find duplicate phase records (same phase, different content)
SELECT 
    phase,
    COUNT(*) as record_count,
    STRING_AGG(COALESCE(task_title, 'NULL'), ' | ') as titles,
    STRING_AGG(category, ' | ') as categories
FROM infra_tasks 
GROUP BY phase 
HAVING COUNT(*) > 1
ORDER BY phase;

-- Find records that might need phase renumbering
SELECT 
    phase,
    task_code,
    task_title,
    category,
    created_at
FROM infra_tasks 
WHERE phase IN ('3.4', '3.5', '3.6', '3.7')
ORDER BY phase, created_at;

-- Summary of all Phase 3 tasks for overview
SELECT 
    phase,
    task_code,
    task_title,
    status,
    category,
    gate,
    created_at
FROM infra_tasks 
WHERE phase LIKE '3.%'
ORDER BY phase, created_at;