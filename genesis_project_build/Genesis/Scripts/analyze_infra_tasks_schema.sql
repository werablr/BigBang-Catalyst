-- =============================================================================
-- INFRA_TASKS TABLE COMPREHENSIVE ANALYSIS
-- =============================================================================
-- Purpose: Get complete schema information to create correct INSERT statements
-- =============================================================================

-- 1. Get all table constraints and their definitions
SELECT 
    conname as constraint_name,
    contype as constraint_type,
    pg_get_constraintdef(oid) as constraint_definition
FROM pg_constraint 
WHERE conrelid = 'infra_tasks'::regclass
ORDER BY conname;

-- 2. Get existing data samples to understand valid values
SELECT 
    task_code,
    task_title,
    status,
    task_status,
    phase,
    gate,
    category,
    owner
FROM infra_tasks 
LIMIT 5;

-- 3. Get unique values for key enum-like columns
SELECT 'status values:' as info, string_agg(DISTINCT status, ', ') as values FROM infra_tasks
UNION ALL
SELECT 'task_status values:', string_agg(DISTINCT task_status, ', ') FROM infra_tasks
UNION ALL  
SELECT 'phase values:', string_agg(DISTINCT phase, ', ') FROM infra_tasks
UNION ALL
SELECT 'gate values:', string_agg(DISTINCT gate, ', ') FROM infra_tasks
UNION ALL
SELECT 'category values:', string_agg(DISTINCT category, ', ') FROM infra_tasks;

-- 4. Get table structure with all details
SELECT 
    column_name,
    data_type,
    is_nullable,
    column_default,
    character_maximum_length
FROM information_schema.columns 
WHERE table_name = 'infra_tasks'
ORDER BY ordinal_position;

-- 5. Check for any triggers or rules
SELECT 
    trigger_name,
    event_manipulation,
    action_statement
FROM information_schema.triggers 
WHERE event_object_table = 'infra_tasks';