-- Populate Dashboard with Real POAM Data - Correct status values
-- Tasks use: pending, in-progress, done
-- Subtasks use: not-started, in-progress, done

-- First, clear out sample data
DELETE FROM public.subtasks WHERE task_id IN (
    SELECT id FROM public.tasks 
    WHERE description LIKE '%API Development%' 
    OR description LIKE '%Database Architecture%'
    OR description LIKE '%Frontend Development%'
);

DELETE FROM public.tasks WHERE description IN (
    'API Development',
    'Database Architecture Design', 
    'Frontend Development'
);

-- Update existing phase definitions
UPDATE public.phases SET 
    name = 'Governance Foundation',
    description = 'Establish SSoT, repository structure, and authority matrix',
    status = 'complete'
WHERE id = 1;

UPDATE public.phases SET 
    name = 'Build & Configure',
    description = 'Templates, Infrastructure, Dashboard, Lifecycle Management',
    status = 'current'
WHERE id = 2;

UPDATE public.phases SET 
    name = 'Validation',
    description = 'Validation framework and dry run preparation',
    status = 'pending'
WHERE id = 3;

-- Add Gate 4
INSERT INTO public.phases (id, name, description, status) VALUES 
(4, 'Release', 'System dry run, framework finalization, and archival', 'pending')
ON CONFLICT (id) DO UPDATE SET
    name = EXCLUDED.name,
    description = EXCLUDED.description,
    status = EXCLUDED.status;

-- GATE 1 TASKS (COMPLETE)
INSERT INTO public.tasks (id, description, status, phase_id, gate_id) VALUES 
('11111111-1111-1111-1111-111111111111', 'Governance Foundation', 'done', 1, '3a1fbf35-5383-4824-a972-9d506cd68399');

-- Gate 1 Subtasks
INSERT INTO public.subtasks (id, task_id, description, status, level_name) VALUES 
('11111111-1111-1111-1111-111111111112', '11111111-1111-1111-1111-111111111111', 'Establish Single Source of Truth', 'done', 'B'),
('11111111-1111-1111-1111-111111111113', '11111111-1111-1111-1111-111111111111', 'Lock Repository Structure', 'done', 'B'),
('11111111-1111-1111-1111-111111111114', '11111111-1111-1111-1111-111111111111', 'Archive Legacy Documents', 'done', 'B');

-- GATE 2 TASKS (IN PROGRESS) - using correct status values
INSERT INTO public.tasks (id, description, status, phase_id, gate_id) VALUES 
('22222222-2222-2222-2222-222222222221', 'Template Engineering', 'in-progress', 2, '3a1fbf35-5383-4824-a972-9d506cd68399'),
('22222222-2222-2222-2222-222222222222', 'Infrastructure & Automation', 'pending', 2, '3a1fbf35-5383-4824-a972-9d506cd68399'),
('22222222-2222-2222-2222-222222222223', 'Dashboard Creation & Integration', 'in-progress', 2, '3a1fbf35-5383-4824-a972-9d506cd68399'),
('22222222-2222-2222-2222-222222222224', 'Lifecycle Management Plan', 'pending', 2, '3a1fbf35-5383-4824-a972-9d506cd68399'),
('22222222-2222-2222-2222-222222222225', 'POAM Self-Documentation', 'in-progress', 2, '3a1fbf35-5383-4824-a972-9d506cd68399');

-- Gate 2 Level B subtasks
INSERT INTO public.subtasks (id, task_id, description, status, level_name) VALUES 
-- Template Engineering
('22222222-2222-2222-2222-222222222231', '22222222-2222-2222-2222-222222222221', 'Core Template Development', 'in-progress', 'B'),
('22222222-2222-2222-2222-222222222232', '22222222-2222-2222-2222-222222222221', 'Secondary Template Development', 'not-started', 'B'),
('22222222-2222-2222-2222-222222222233', '22222222-2222-2222-2222-222222222221', 'Template Integration & Cross-Validation', 'not-started', 'B'),
-- Dashboard  
('22222222-2222-2222-2222-222222222241', '22222222-2222-2222-2222-222222222223', 'Dashboard Requirements & Schema Mapping', 'in-progress', 'B'),
('22222222-2222-2222-2222-222222222242', '22222222-2222-2222-2222-222222222223', 'Real-time Data Integration', 'in-progress', 'B'),
('22222222-2222-2222-2222-222222222243', '22222222-2222-2222-2222-222222222223', 'Dashboard Governance & Audit Trail', 'not-started', 'B'),
-- POAM Self-Doc
('22222222-2222-2222-2222-222222222251', '22222222-2222-2222-2222-222222222225', 'POAM Creation Process Documentation', 'in-progress', 'B'),
('22222222-2222-2222-2222-222222222252', '22222222-2222-2222-2222-222222222225', 'POAM Approval & Version Control', 'not-started', 'B'),
('22222222-2222-2222-2222-222222222253', '22222222-2222-2222-2222-222222222225', 'Template Preparation for Future Projects', 'not-started', 'B');

-- Gate 2 Level C subtasks (detailed breakdown)
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
-- Core Template Development (Level C)
('22222222-2222-2222-2222-222222222311', '22222222-2222-2222-2222-222222222221', '22222222-2222-2222-2222-222222222231', 'Draft PRD Template', 'not-started', 'C'),
('22222222-2222-2222-2222-222222222312', '22222222-2222-2222-2222-222222222221', '22222222-2222-2222-2222-222222222231', 'Draft PAD Template', 'not-started', 'C'),
('22222222-2222-2222-2222-222222222313', '22222222-2222-2222-2222-222222222221', '22222222-2222-2222-2222-222222222231', 'Draft FS Template', 'not-started', 'C'),
-- Dashboard Requirements (Level C)
('22222222-2222-2222-2222-222222222411', '22222222-2222-2222-2222-222222222223', '22222222-2222-2222-2222-222222222241', 'Review Existing GENESIS_DASHBOARD.html', 'done', 'C'),
('22222222-2222-2222-2222-222222222412', '22222222-2222-2222-2222-222222222223', '22222222-2222-2222-2222-222222222241', 'Define POAM-to-Supabase Data Pipeline', 'in-progress', 'C'),
-- Real-time Data Integration (Level C)
('22222222-2222-2222-2222-222222222421', '22222222-2222-2222-2222-222222222223', '22222222-2222-2222-2222-222222222242', 'Implement POAM Data Loading', 'in-progress', 'C'),
('22222222-2222-2222-2222-222222222422', '22222222-2222-2222-2222-222222222223', '22222222-2222-2222-2222-222222222242', 'Add Compliance Tracking Features', 'not-started', 'C'),
-- POAM Documentation (Level C)
('22222222-2222-2222-2222-222222222511', '22222222-2222-2222-2222-222222222225', '22222222-2222-2222-2222-222222222251', 'Document Current POAM Creation', 'in-progress', 'C'),
('22222222-2222-2222-2222-222222222512', '22222222-2222-2222-2222-222222222225', '22222222-2222-2222-2222-222222222251', 'POAM-Dashboard Integration Documentation', 'in-progress', 'C');

-- Some Level D test/validate items for completed work
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
('22222222-2222-2222-2222-222222224111', '22222222-2222-2222-2222-222222222223', '22222222-2222-2222-2222-222222222411', 'Test Dashboard Review Process', 'done', 'D'),
('22222222-2222-2222-2222-222222224112', '22222222-2222-2222-2222-222222222223', '22222222-2222-2222-2222-222222222411', 'Validate Dashboard Requirements', 'done', 'D');

-- GATE 3 TASKS (PENDING)
INSERT INTO public.tasks (id, description, status, phase_id, gate_id) VALUES 
('33333333-3333-3333-3333-333333333331', 'Validation Framework', 'pending', 3, '3a1fbf35-5383-4824-a972-9d506cd68399'),
('33333333-3333-3333-3333-333333333332', 'Dry Run Preparation', 'pending', 3, '3a1fbf35-5383-4824-a972-9d506cd68399');

-- GATE 4 TASKS (PENDING)
INSERT INTO public.tasks (id, description, status, phase_id, gate_id) VALUES 
('44444444-4444-4444-4444-444444444441', 'System Dry Run', 'pending', 4, '3a1fbf35-5383-4824-a972-9d506cd68399'),
('44444444-4444-4444-4444-444444444442', 'Catalyst Framework Finalization', 'pending', 4, '3a1fbf35-5383-4824-a972-9d506cd68399'),
('44444444-4444-4444-4444-444444444443', 'Genesis Project Archival', 'pending', 4, '3a1fbf35-5383-4824-a972-9d506cd68399');

-- Update sync status to reflect new data
UPDATE public.dashboard_sync_status 
SET last_synced_at = NOW(),
    status = 'in-sync'
WHERE project_code = 'GENESIS';

-- Verify the data
SELECT 
    p.name as phase,
    COUNT(t.id) as task_count,
    COUNT(CASE WHEN t.status = 'done' THEN 1 END) as completed,
    COUNT(CASE WHEN t.status = 'in-progress' THEN 1 END) as in_progress,
    COUNT(CASE WHEN t.status = 'pending' THEN 1 END) as pending
FROM public.phases p
LEFT JOIN public.tasks t ON p.id = t.phase_id
GROUP BY p.id, p.name
ORDER BY p.id;