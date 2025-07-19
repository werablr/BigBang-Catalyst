-- Populate Dashboard with Gate 4 Lifecycle Management Tasks
-- Based on Genesis_POAM.md v1.2 with comprehensive lifecycle transition
-- Tasks use: pending, in-progress, done
-- Subtasks use: not-started, in-progress, done

-- First, remove any existing Gate 4 tasks to avoid duplicates
DELETE FROM public.subtasks WHERE task_id IN (
    SELECT id FROM public.tasks 
    WHERE id IN (
        '44444444-4444-4444-4444-444444444441',
        '44444444-4444-4444-4444-444444444442', 
        '44444444-4444-4444-4444-444444444443',
        '44444444-4444-4444-4444-444444444444'
    )
);

DELETE FROM public.tasks WHERE id IN (
    '44444444-4444-4444-4444-444444444441',
    '44444444-4444-4444-4444-444444444442',
    '44444444-4444-4444-4444-444444444443',
    '44444444-4444-4444-4444-444444444444'
);

-- GATE 4 TASKS WITH LIFECYCLE MANAGEMENT
INSERT INTO public.tasks (id, description, status, phase_id, gate_id) VALUES 
('44444444-4444-4444-4444-444444444441', 'System Dry Run', 'pending', 4, '3a1fbf35-5383-4824-a972-9d506cd68399'),
('44444444-4444-4444-4444-444444444442', 'Catalyst Framework Finalization & Lifecycle Activation', 'pending', 4, '3a1fbf35-5383-4824-a972-9d506cd68399'),
('44444444-4444-4444-4444-444444444443', 'Genesis-to-Lifecycle Transition & Project Archival', 'pending', 4, '3a1fbf35-5383-4824-a972-9d506cd68399'),
('44444444-4444-4444-4444-444444444444', 'Post-Transition Validation & Project Closure', 'pending', 4, '3a1fbf35-5383-4824-a972-9d506cd68399');

-- Task 4.1: System Dry Run - Level B Subtasks
INSERT INTO public.subtasks (id, task_id, description, status, level_name) VALUES 
('44444444-4444-4444-4444-444444444451', '44444444-4444-4444-4444-444444444441', 'Full System Test Execution', 'not-started', 'B'),
('44444444-4444-4444-4444-444444444452', '44444444-4444-4444-4444-444444444441', 'Defect Resolution & Retest', 'not-started', 'B');

-- Task 4.1: System Dry Run - Level C Subtasks
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
('44444444-4444-4444-4444-444444444461', '44444444-4444-4444-4444-444444444441', '44444444-4444-4444-4444-444444444451', 'Execute End-to-End System Validation', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444462', '44444444-4444-4444-4444-444444444441', '44444444-4444-4444-4444-444444444452', 'Resolve Critical Issues and Retest', 'not-started', 'C');

-- Task 4.1: System Dry Run - Level D Test & Validate
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
('44444444-4444-4444-4444-444444444471', '44444444-4444-4444-4444-444444444441', '44444444-4444-4444-4444-444444444461', 'Test System Dry Run Process', 'not-started', 'D'),
('44444444-4444-4444-4444-444444444472', '44444444-4444-4444-4444-444444444441', '44444444-4444-4444-4444-444444444462', 'Validate System Readiness', 'not-started', 'D');

-- Task 4.2: Catalyst Framework Finalization & Lifecycle Activation - Level B Subtasks
INSERT INTO public.subtasks (id, task_id, description, status, level_name) VALUES 
('44444444-4444-4444-4444-444444444521', '44444444-4444-4444-4444-444444444442', 'Framework Documentation Completion', 'not-started', 'B'),
('44444444-4444-4444-4444-444444444522', '44444444-4444-4444-4444-444444444442', 'Lifecycle Plan Extraction & Approval', 'not-started', 'B'),
('44444444-4444-4444-4444-444444444523', '44444444-4444-4444-4444-444444444442', 'Operational Transition Preparation', 'not-started', 'B'),
('44444444-4444-4444-4444-444444444524', '44444444-4444-4444-4444-444444444442', 'Release Preparation', 'not-started', 'B');

-- Task 4.2: Level C Subtasks
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
-- Framework Documentation subtasks
('44444444-4444-4444-4444-444444444531', '44444444-4444-4444-4444-444444444442', '44444444-4444-4444-4444-444444444521', 'Finalize all framework documentation', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444532', '44444444-4444-4444-4444-444444444442', '44444444-4444-4444-4444-444444444521', 'Validate documentation completeness', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444533', '44444444-4444-4444-4444-444444444442', '44444444-4444-4444-4444-444444444521', 'Prepare user onboarding materials', 'not-started', 'C'),
-- Lifecycle Plan subtasks
('44444444-4444-4444-4444-444444444534', '44444444-4444-4444-4444-444444444442', '44444444-4444-4444-4444-444444444522', 'Extract Genesis_LifecycleManagement.md from POAM', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444535', '44444444-4444-4444-4444-444444444442', '44444444-4444-4444-4444-444444444522', 'Submit Lifecycle Plan for Brian Rogers Approval', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444536', '44444444-4444-4444-4444-444444444442', '44444444-4444-4444-4444-444444444522', 'Assign and Train Operational Owner', 'not-started', 'C'),
-- Operational Transition subtasks
('44444444-4444-4444-4444-444444444537', '44444444-4444-4444-4444-444444444442', '44444444-4444-4444-4444-444444444523', 'Deploy and Test Operational Dashboard', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444538', '44444444-4444-4444-4444-444444444442', '44444444-4444-4444-4444-444444444523', 'Configure Real-time Monitoring Systems', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444539', '44444444-4444-4444-4444-444444444442', '44444444-4444-4444-4444-444444444523', 'Establish operational procedures and contacts', 'not-started', 'C'),
-- Release Preparation subtasks
('44444444-4444-4444-4444-444444444540', '44444444-4444-4444-4444-444444444442', '44444444-4444-4444-4444-444444444524', 'Create Framework Release Package', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444541', '44444444-4444-4444-4444-444444444442', '44444444-4444-4444-4444-444444444524', 'Validate Framework Documentation Completeness', 'not-started', 'C');

-- Task 4.2: Level D Test & Validate
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
('44444444-4444-4444-4444-444444444551', '44444444-4444-4444-4444-444444444442', '44444444-4444-4444-4444-444444444534', 'Test Lifecycle Plan Completeness and Operational Readiness', 'not-started', 'D'),
('44444444-4444-4444-4444-444444444552', '44444444-4444-4444-4444-444444444442', '44444444-4444-4444-4444-444444444540', 'Validate Framework Release Package', 'not-started', 'D');

-- Task 4.3: Genesis-to-Lifecycle Transition & Project Archival - Level B Subtasks
INSERT INTO public.subtasks (id, task_id, description, status, level_name) VALUES 
('44444444-4444-4444-4444-444444444621', '44444444-4444-4444-4444-444444444443', 'Operational Transition Execution', 'not-started', 'B'),
('44444444-4444-4444-4444-444444444622', '44444444-4444-4444-4444-444444444443', 'POAM & Build Artifact Archival', 'not-started', 'B'),
('44444444-4444-4444-4444-444444444623', '44444444-4444-4444-4444-444444444443', 'Operational Authority Transfer', 'not-started', 'B');

-- Task 4.3: Level C Subtasks
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
-- Operational Transition Execution
('44444444-4444-4444-4444-444444444631', '44444444-4444-4444-4444-444444444443', '44444444-4444-4444-4444-444444444621', 'Activate Genesis_LifecycleManagement.md as operational SSoT', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444632', '44444444-4444-4444-4444-444444444443', '44444444-4444-4444-4444-444444444621', 'Transfer governance from POAM to lifecycle management', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444633', '44444444-4444-4444-4444-444444444443', '44444444-4444-4444-4444-444444444621', 'Execute operational readiness validation', 'not-started', 'C'),
-- POAM & Build Artifact Archival
('44444444-4444-4444-4444-444444444634', '44444444-4444-4444-4444-444444444443', '44444444-4444-4444-4444-444444444622', 'Archive Genesis_POAM.md with read-only status', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444635', '44444444-4444-4444-4444-444444444443', '44444444-4444-4444-4444-444444444622', 'Mark Genesis_Command.md as FINAL', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444636', '44444444-4444-4444-4444-444444444443', '44444444-4444-4444-4444-444444444622', 'Archive build dashboard and related tools', 'not-started', 'C'),
-- Operational Authority Transfer
('44444444-4444-4444-4444-444444444637', '44444444-4444-4444-4444-444444444443', '44444444-4444-4444-4444-444444444623', 'Confirm Operational Owner Authority Transfer', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444638', '44444444-4444-4444-4444-444444444443', '44444444-4444-4444-4444-444444444623', 'Validate Emergency Procedures and Contacts', 'not-started', 'C');

-- Additional Task 4.3 C-level subtasks
INSERT INTO public.subtasks (id, task_id, description, status, level_name) VALUES 
('44444444-4444-4444-4444-444444444639', '44444444-4444-4444-4444-444444444443', 'Activate Operational Lifecycle Dashboard', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444640', '44444444-4444-4444-4444-444444444443', 'Archive Genesis POAM Dashboard (Read-Only)', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444641', '44444444-4444-4444-4444-444444444443', 'Transfer Supabase Task Ownership to Lifecycle Tables', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444642', '44444444-4444-4444-4444-444444444443', 'Execute Operational Readiness Test Scenarios', 'not-started', 'C');

-- Task 4.3: Level D Test & Validate
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
('44444444-4444-4444-4444-444444444651', '44444444-4444-4444-4444-444444444443', '44444444-4444-4444-4444-444444444633', 'Test Complete Operational Transition', 'not-started', 'D'),
('44444444-4444-4444-4444-444444444652', '44444444-4444-4444-4444-444444444443', '44444444-4444-4444-4444-444444444636', 'Validate Archive Process and Access Controls', 'not-started', 'D');

-- Task 4.4: Post-Transition Validation & Project Closure - Level B Subtasks
INSERT INTO public.subtasks (id, task_id, description, status, level_name) VALUES 
('44444444-4444-4444-4444-444444444721', '44444444-4444-4444-4444-444444444444', 'Operational System Validation', 'not-started', 'B'),
('44444444-4444-4444-4444-444444444722', '44444444-4444-4444-4444-444444444444', 'Framework Independence Validation', 'not-started', 'B'),
('44444444-4444-4444-4444-444444444723', '44444444-4444-4444-4444-444444444444', 'Project Closure & Lessons Learned', 'not-started', 'B');

-- Task 4.4: Level C Subtasks
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
-- Operational System Validation
('44444444-4444-4444-4444-444444444731', '44444444-4444-4444-4444-444444444444', '44444444-4444-4444-4444-444444444721', 'Validate all operational systems functioning independently', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444732', '44444444-4444-4444-4444-444444444444', '44444444-4444-4444-4444-444444444721', 'Confirm operational dashboard accuracy and real-time updates', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444733', '44444444-4444-4444-4444-444444444444', '44444444-4444-4444-4444-444444444721', 'Test operational procedures and escalation paths', 'not-started', 'C'),
-- Framework Independence Validation
('44444444-4444-4444-4444-444444444734', '44444444-4444-4444-4444-444444444444', '44444444-4444-4444-4444-444444444722', 'Test Framework Independence with Mock Project', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444735', '44444444-4444-4444-4444-444444444444', '44444444-4444-4444-4444-444444444722', 'Test framework cloning and instantiation procedures', 'not-started', 'C'),
-- Project Closure
('44444444-4444-4444-4444-444444444736', '44444444-4444-4444-4444-444444444444', '44444444-4444-4444-4444-444444444723', 'Document Project Lessons Learned', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444737', '44444444-4444-4444-4444-444444444444', '44444444-4444-4444-4444-444444444723', 'Create Project Closure Report', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444738', '44444444-4444-4444-4444-444444444444', '44444444-4444-4444-4444-444444444723', 'Obtain Final Brian Rogers Sign-Off', 'not-started', 'C');

-- Additional standalone C-level subtasks for Task 4.4
INSERT INTO public.subtasks (id, task_id, description, status, level_name) VALUES 
('44444444-4444-4444-4444-444444444739', '44444444-4444-4444-4444-444444444444', 'Execute End-to-End Operational Validation Test', 'not-started', 'C'),
('44444444-4444-4444-4444-444444444740', '44444444-4444-4444-4444-444444444444', 'Validate Operational Dashboard Real-Time Data', 'not-started', 'C');

-- Task 4.4: Level D Test & Validate
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
('44444444-4444-4444-4444-444444444751', '44444444-4444-4444-4444-444444444444', '44444444-4444-4444-4444-444444444739', 'Test Complete System Independence', 'not-started', 'D'),
('44444444-4444-4444-4444-444444444752', '44444444-4444-4444-4444-444444444444', '44444444-4444-4444-4444-444444444738', 'Validate Project Closure Completeness', 'not-started', 'D');

-- Update sync status to reflect lifecycle data
UPDATE public.dashboard_sync_status 
SET last_synced_at = NOW(),
    status = 'in-sync'
WHERE project_code = 'GENESIS';

-- Verify the new Gate 4 lifecycle data
SELECT 
    t.description as task,
    COUNT(s.id) as subtask_count,
    COUNT(CASE WHEN s.level_name = 'B' THEN 1 END) as level_b,
    COUNT(CASE WHEN s.level_name = 'C' THEN 1 END) as level_c,
    COUNT(CASE WHEN s.level_name = 'D' THEN 1 END) as level_d
FROM public.tasks t
LEFT JOIN public.subtasks s ON t.id = s.task_id
WHERE t.phase_id = 4
GROUP BY t.id, t.description
ORDER BY t.id;

-- Summary of all gates with lifecycle updates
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