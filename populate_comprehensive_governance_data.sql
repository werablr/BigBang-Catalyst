-- Populate Dashboard with Comprehensive Governance Foundation Tasks
-- Based on expanded Genesis_POAM.md v1.1 with detailed Gate 1 governance tasks
-- Tasks use: pending, in-progress, done
-- Subtasks use: not-started, in-progress, done

-- Clear existing data first
DELETE FROM public.subtasks;
DELETE FROM public.tasks;

-- Update existing phase definitions to match POAM v1.1
UPDATE public.phases SET 
    name = 'Governance Foundation',
    description = 'Establish comprehensive governance framework, authority structure, and SSoT',
    status = 'complete'
WHERE id = 1;

UPDATE public.phases SET 
    name = 'Build & Configure',
    description = 'Templates, Infrastructure, Dashboard, Lifecycle Management',
    status = 'current'
WHERE id = 2;

UPDATE public.phases SET 
    name = 'Validation',
    description = 'Comprehensive validation framework and dry run preparation',
    status = 'pending'
WHERE id = 3;

-- Add Gate 4
INSERT INTO public.phases (id, name, description, status) VALUES 
(4, 'Release', 'System dry run, framework finalization, and project archival', 'pending')
ON CONFLICT (id) DO UPDATE SET
    name = EXCLUDED.name,
    description = EXCLUDED.description,
    status = EXCLUDED.status;

-- GATE 1 TASKS - COMPREHENSIVE GOVERNANCE FOUNDATION (ALL COMPLETE)
INSERT INTO public.tasks (id, description, status, phase_id, gate_id) VALUES 
('11111111-1111-1111-1111-111111111111', 'Authority Structure & Governance Framework', 'done', 1, '3a1fbf35-5383-4824-a972-9d506cd68399'),
('11111111-1111-1111-1111-111111111112', 'Change Management & Control Framework', 'done', 1, '3a1fbf35-5383-4824-a972-9d506cd68399'),
('11111111-1111-1111-1111-111111111113', 'Schema & Database Governance', 'done', 1, '3a1fbf35-5383-4824-a972-9d506cd68399'),
('11111111-1111-1111-1111-111111111114', 'Template Governance & Control System', 'done', 1, '3a1fbf35-5383-4824-a972-9d506cd68399'),
('11111111-1111-1111-1111-111111111115', 'Gate-Based Approval System', 'done', 1, '3a1fbf35-5383-4824-a972-9d506cd68399'),
('11111111-1111-1111-1111-111111111116', 'Anti-Conflation Controls & Emergency Protocols', 'done', 1, '3a1fbf35-5383-4824-a972-9d506cd68399');

-- Gate 1 Level B Subtasks
INSERT INTO public.subtasks (id, task_id, description, status, level_name) VALUES 
-- Task 1.1: Authority Structure & Governance Framework
('11111111-1111-1111-1111-111111111121', '11111111-1111-1111-1111-111111111111', 'Establish Brian Rogers as sole governance authority', 'done', 'B'),
('11111111-1111-1111-1111-111111111122', '11111111-1111-1111-1111-111111111111', 'Define AI Agent Advisory Roles', 'done', 'B'),
('11111111-1111-1111-1111-111111111123', '11111111-1111-1111-1111-111111111111', 'Create Delegation Framework', 'done', 'B'),

-- Task 1.2: Change Management & Control Framework
('11111111-1111-1111-1111-111111111131', '11111111-1111-1111-1111-111111111112', 'Implement 4-Phase Change Protocol', 'done', 'B'),
('11111111-1111-1111-1111-111111111132', '11111111-1111-1111-1111-111111111112', 'Establish Genesis_Command.md Update Priority', 'done', 'B'),
('11111111-1111-1111-1111-111111111133', '11111111-1111-1111-1111-111111111112', 'Create Change Request Template System', 'done', 'B'),

-- Task 1.3: Schema & Database Governance
('11111111-1111-1111-1111-111111111141', '11111111-1111-1111-1111-111111111113', 'Establish SupabaseSchema.sql Subordination', 'done', 'B'),
('11111111-1111-1111-1111-111111111142', '11111111-1111-1111-1111-111111111113', 'Create Schema Change Control Process', 'done', 'B'),
('11111111-1111-1111-1111-111111111143', '11111111-1111-1111-1111-111111111113', 'Implement Database Governance Controls', 'done', 'B'),

-- Task 1.4: Template Governance & Control System
('11111111-1111-1111-1111-111111111151', '11111111-1111-1111-1111-111111111114', 'Establish Template Enforcement Rules', 'done', 'B'),
('11111111-1111-1111-1111-111111111152', '11111111-1111-1111-1111-111111111114', 'Create Template Validation Framework', 'done', 'B'),
('11111111-1111-1111-1111-111111111153', '11111111-1111-1111-1111-111111111114', 'Implement Template Change Controls', 'done', 'B'),

-- Task 1.5: Gate-Based Approval System
('11111111-1111-1111-1111-111111111161', '11111111-1111-1111-1111-111111111115', 'Define 4-Gate Structure', 'done', 'B'),
('11111111-1111-1111-1111-111111111162', '11111111-1111-1111-1111-111111111115', 'Establish Gate Approval Requirements', 'done', 'B'),
('11111111-1111-1111-1111-111111111163', '11111111-1111-1111-1111-111111111115', 'Create Gate Status Tracking System', 'done', 'B'),

-- Task 1.6: Anti-Conflation Controls & Emergency Protocols
('11111111-1111-1111-1111-111111111171', '11111111-1111-1111-1111-111111111116', 'Create Project/Product Separation Controls', 'done', 'B'),
('11111111-1111-1111-1111-111111111172', '11111111-1111-1111-1111-111111111116', 'Establish Emergency Separation Protocol', 'done', 'B'),
('11111111-1111-1111-1111-111111111173', '11111111-1111-1111-1111-111111111116', 'Implement Meta-Problem Solution Framework', 'done', 'B');

-- Gate 1 Level C Subtasks (detailed breakdown)
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
-- Task 1.1 Level C
('11111111-1111-1111-1111-111111111211', '11111111-1111-1111-1111-111111111111', '11111111-1111-1111-1111-111111111121', 'Draft Authority Matrix Documentation', 'done', 'C'),
('11111111-1111-1111-1111-111111111212', '11111111-1111-1111-1111-111111111111', '11111111-1111-1111-1111-111111111122', 'Define Emergency Override Protocols', 'done', 'C'),
('11111111-1111-1111-1111-111111111213', '11111111-1111-1111-1111-111111111111', '11111111-1111-1111-1111-111111111123', 'Create Delegation Templates and Forms', 'done', 'C'),
('11111111-1111-1111-1111-111111111214', '11111111-1111-1111-1111-111111111111', '11111111-1111-1111-1111-111111111123', 'Establish Contact & Escalation Procedures', 'done', 'C'),

-- Task 1.2 Level C
('11111111-1111-1111-1111-111111111221', '11111111-1111-1111-1111-111111111112', '11111111-1111-1111-1111-111111111131', 'Document Proposal Phase Procedures', 'done', 'C'),
('11111111-1111-1111-1111-111111111222', '11111111-1111-1111-1111-111111111112', '11111111-1111-1111-1111-111111111131', 'Define Review Phase Criteria and Stakeholders', 'done', 'C'),
('11111111-1111-1111-1111-111111111223', '11111111-1111-1111-1111-111111111112', '11111111-1111-1111-1111-111111111132', 'Create Approval Phase Documentation Standards', 'done', 'C'),
('11111111-1111-1111-1111-111111111224', '11111111-1111-1111-1111-111111111112', '11111111-1111-1111-1111-111111111133', 'Establish Implementation Phase Validation Steps', 'done', 'C'),

-- Task 1.3 Level C  
('11111111-1111-1111-1111-111111111231', '11111111-1111-1111-1111-111111111113', '11111111-1111-1111-1111-111111111141', 'Draft Schema Change Control Documentation', 'done', 'C'),
('11111111-1111-1111-1111-111111111232', '11111111-1111-1111-1111-111111111113', '11111111-1111-1111-1111-111111111142', 'Create Database Governance Policy', 'done', 'C'),
('11111111-1111-1111-1111-111111111233', '11111111-1111-1111-1111-111111111113', '11111111-1111-1111-1111-111111111142', 'Establish Version Control Integration', 'done', 'C'),
('11111111-1111-1111-1111-111111111234', '11111111-1111-1111-1111-111111111113', '11111111-1111-1111-1111-111111111143', 'Design Schema Validation Procedures', 'done', 'C'),

-- Task 1.4 Level C
('11111111-1111-1111-1111-111111111241', '11111111-1111-1111-1111-111111111114', '11111111-1111-1111-1111-111111111151', 'Design YAML Front Matter Standards', 'done', 'C'),
('11111111-1111-1111-1111-111111111242', '11111111-1111-1111-1111-111111111114', '11111111-1111-1111-1111-111111111151', 'Create Agent Handoff Block Templates', 'done', 'C'),
('11111111-1111-1111-1111-111111111243', '11111111-1111-1111-1111-111111111114', '11111111-1111-1111-1111-111111111152', 'Establish Template Validation Procedures', 'done', 'C'),
('11111111-1111-1111-1111-111111111244', '11111111-1111-1111-1111-111111111114', '11111111-1111-1111-1111-111111111153', 'Document Template Change Control Process', 'done', 'C'),

-- Task 1.5 Level C
('11111111-1111-1111-1111-111111111251', '11111111-1111-1111-1111-111111111115', '11111111-1111-1111-1111-111111111161', 'Document Gate 1 Artifacts and Criteria', 'done', 'C'),
('11111111-1111-1111-1111-111111111252', '11111111-1111-1111-1111-111111111115', '11111111-1111-1111-1111-111111111161', 'Document Gate 2 Artifacts and Criteria', 'done', 'C'),
('11111111-1111-1111-1111-111111111253', '11111111-1111-1111-1111-111111111115', '11111111-1111-1111-1111-111111111161', 'Document Gate 3 Artifacts and Criteria', 'done', 'C'),
('11111111-1111-1111-1111-111111111254', '11111111-1111-1111-1111-111111111115', '11111111-1111-1111-1111-111111111161', 'Document Gate 4 Artifacts and Criteria', 'done', 'C'),
('11111111-1111-1111-1111-111111111255', '11111111-1111-1111-1111-111111111115', '11111111-1111-1111-1111-111111111163', 'Create Gate Status Tracking Procedures', 'done', 'C'),

-- Task 1.6 Level C
('11111111-1111-1111-1111-111111111261', '11111111-1111-1111-1111-111111111116', '11111111-1111-1111-1111-111111111171', 'Design Mandatory Project Declaration Template', 'done', 'C'),
('11111111-1111-1111-1111-111111111262', '11111111-1111-1111-1111-111111111116', '11111111-1111-1111-1111-111111111171', 'Create Conflation Warning Systems', 'done', 'C'),
('11111111-1111-1111-1111-111111111263', '11111111-1111-1111-1111-111111111116', '11111111-1111-1111-1111-111111111172', 'Establish Emergency Response Procedures', 'done', 'C'),
('11111111-1111-1111-1111-111111111264', '11111111-1111-1111-1111-111111111116', '11111111-1111-1111-1111-111111111172', 'Document Separation Validation Process', 'done', 'C');

-- Gate 1 Level D Test & Validate Items
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
-- Task 1.1 Test & Validate
('11111111-1111-1111-1111-111111111311', '11111111-1111-1111-1111-111111111111', '11111111-1111-1111-1111-111111111211', 'Test Authority Structure Implementation', 'done', 'D'),
('11111111-1111-1111-1111-111111111312', '11111111-1111-1111-1111-111111111111', '11111111-1111-1111-1111-111111111213', 'Validate Delegation Framework Completeness', 'done', 'D'),

-- Task 1.2 Test & Validate
('11111111-1111-1111-1111-111111111321', '11111111-1111-1111-1111-111111111112', '11111111-1111-1111-1111-111111111221', 'Test Change Request Protocol End-to-End', 'done', 'D'),
('11111111-1111-1111-1111-111111111322', '11111111-1111-1111-1111-111111111112', '11111111-1111-1111-1111-111111111224', 'Validate Change Management Documentation', 'done', 'D'),

-- Task 1.3 Test & Validate
('11111111-1111-1111-1111-111111111331', '11111111-1111-1111-1111-111111111113', '11111111-1111-1111-1111-111111111231', 'Test Schema Change Control Process', 'done', 'D'),
('11111111-1111-1111-1111-111111111332', '11111111-1111-1111-1111-111111111113', '11111111-1111-1111-1111-111111111234', 'Validate Database Governance Implementation', 'done', 'D'),

-- Task 1.4 Test & Validate
('11111111-1111-1111-1111-111111111341', '11111111-1111-1111-1111-111111111114', '11111111-1111-1111-1111-111111111241', 'Test Template Enforcement Rules', 'done', 'D'),
('11111111-1111-1111-1111-111111111342', '11111111-1111-1111-1111-111111111114', '11111111-1111-1111-1111-111111111243', 'Validate Template Governance Framework', 'done', 'D'),

-- Task 1.5 Test & Validate
('11111111-1111-1111-1111-111111111351', '11111111-1111-1111-1111-111111111115', '11111111-1111-1111-1111-111111111251', 'Test Gate-Based Approval Process', 'done', 'D'),
('11111111-1111-1111-1111-111111111352', '11111111-1111-1111-1111-111111111115', '11111111-1111-1111-1111-111111111255', 'Validate Gate Status Tracking System', 'done', 'D'),

-- Task 1.6 Test & Validate
('11111111-1111-1111-1111-111111111361', '11111111-1111-1111-1111-111111111116', '11111111-1111-1111-1111-111111111261', 'Test Anti-Conflation Controls', 'done', 'D'),
('11111111-1111-1111-1111-111111111362', '11111111-1111-1111-1111-111111111116', '11111111-1111-1111-1111-111111111263', 'Validate Emergency Separation Protocol', 'done', 'D');

-- GATE 2 TASKS (IN PROGRESS) - from previous population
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
('22222222-2222-2222-2222-222222222311', '22222222-2222-2222-2222-222222222221', '22222222-2222-2222-2222-222222222231', 'Draft PRD Template with YAML Front Matter', 'not-started', 'C'),
('22222222-2222-2222-2222-222222222312', '22222222-2222-2222-2222-222222222221', '22222222-2222-2222-2222-222222222231', 'Draft PAD Template with Agent Handoff Blocks', 'not-started', 'C'),
('22222222-2222-2222-2222-222222222313', '22222222-2222-2222-2222-222222222221', '22222222-2222-2222-2222-222222222231', 'Draft FS Template with Governance Controls', 'not-started', 'C'),
-- Dashboard Requirements (Level C)
('22222222-2222-2222-2222-222222222411', '22222222-2222-2222-2222-222222222223', '22222222-2222-2222-2222-222222222241', 'Review Existing GENESIS_DASHBOARD.html', 'done', 'C'),
('22222222-2222-2222-2222-222222222412', '22222222-2222-2222-2222-222222222223', '22222222-2222-2222-2222-222222222241', 'Define POAM-to-Supabase Data Pipeline', 'in-progress', 'C'),
-- Real-time Data Integration (Level C)
('22222222-2222-2222-2222-222222222421', '22222222-2222-2222-2222-222222222223', '22222222-2222-2222-2222-222222222242', 'Implement POAM Data Loading', 'in-progress', 'C'),
('22222222-2222-2222-2222-222222222422', '22222222-2222-2222-2222-222222222223', '22222222-2222-2222-2222-222222222242', 'Add Compliance Tracking Features', 'not-started', 'C'),
-- POAM Documentation (Level C)
('22222222-2222-2222-2222-222222222511', '22222222-2222-2222-2222-222222222225', '22222222-2222-2222-2222-222222222251', 'Document Current POAM Creation Process', 'in-progress', 'C'),
('22222222-2222-2222-2222-222222222512', '22222222-2222-2222-2222-222222222225', '22222222-2222-2222-2222-222222222251', 'Create POAM-Dashboard Integration Documentation', 'in-progress', 'C');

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

-- Update sync status to reflect new comprehensive governance data
UPDATE public.dashboard_sync_status 
SET last_synced_at = NOW(),
    status = 'in-sync'
WHERE project_code = 'GENESIS';

-- Verify the comprehensive governance data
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

-- Summary of governance foundation accomplishments
SELECT 'Gate 1 Summary' as summary,
    COUNT(*) as total_governance_tasks,
    COUNT(CASE WHEN t.description LIKE '%Authority%' THEN 1 END) as authority_tasks,
    COUNT(CASE WHEN t.description LIKE '%Change%' THEN 1 END) as change_mgmt_tasks,
    COUNT(CASE WHEN t.description LIKE '%Schema%' THEN 1 END) as schema_tasks,
    COUNT(CASE WHEN t.description LIKE '%Template%' THEN 1 END) as template_tasks,
    COUNT(CASE WHEN t.description LIKE '%Gate%' THEN 1 END) as gate_tasks,
    COUNT(CASE WHEN t.description LIKE '%Anti-Conflation%' THEN 1 END) as conflation_tasks
FROM public.tasks t
WHERE t.phase_id = 1;