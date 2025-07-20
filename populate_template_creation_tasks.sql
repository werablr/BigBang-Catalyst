-- Populate Template Creation Tasks from TemplateDiscussion.txt
-- Phase 2 (Build & Configure) - Task 2.1: Template Engineering
-- Based on multi-AI collaborative analysis and strategic recommendations

-- First, let's check if we need to add more subtasks to existing Task 2.1
-- Task 2.1 should be: Template Engineering (already exists in Phase 2)

-- Get the Task 2.1 ID (Template Engineering)
-- We'll add detailed subtasks based on the TemplateDiscussion.txt analysis

-- PHASE 1 CORE TEMPLATES (Gate 1 & 2 Critical)
INSERT INTO public.subtasks (id, task_id, description, status, level_name) VALUES 
-- Level B: Primary template categories
('a2111111-1111-1111-1111-111111111111', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'Phase 1 Core Templates (Gate 1 & 2 Critical)', 'not-started', 'B'),
('a2111111-1111-1111-1111-111111111112', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'Template Structure Standards & Validation', 'not-started', 'B'),
('a2111111-1111-1111-1111-111111111113', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'Template Content Standards Definition', 'not-started', 'B');

-- Level C: Specific core templates
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
-- Phase 1 Core Templates
('a2111111-1111-1111-1111-111111111121', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111111', 'Create ProjectControl.md with mandatory project declaration', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111122', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111111', 'Create PRD.md (Product Requirements Document)', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111123', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111111', 'Create PAD.md (Project Architecture Document)', 'not-started', 'C'),

-- Template Structure Standards
('a2111111-1111-1111-1111-111111111124', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111112', 'Define YAML Front Matter standards for all templates', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111125', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111112', 'Create Agent Handoff Block standard format', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111126', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111112', 'Implement Genesis_Command.md traceability requirements', 'not-started', 'C'),

-- Template Content Standards  
('a2111111-1111-1111-1111-111111111127', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111113', 'Define mandatory sections for each template type', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111128', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111113', 'Create external dependency tracking requirements', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111129', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111113', 'Establish AI conflict resolution protocol for templates', 'not-started', 'C');

-- Level D: Test & Validate for core templates
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
('a2111111-1111-1111-1111-111111111141', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111121', 'Test ProjectControl.md mandatory project declaration enforcement', 'not-started', 'D'),
('a2111111-1111-1111-1111-111111111142', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111122', 'Validate PRD.md template structure and content requirements', 'not-started', 'D'),
('a2111111-1111-1111-1111-111111111143', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111123', 'Validate PAD.md template structure and content requirements', 'not-started', 'D');

-- PHASE 2 SECONDARY TEMPLATES (Gate 2.2+)
INSERT INTO public.subtasks (id, task_id, description, status, level_name) VALUES 
('a2111111-1111-1111-1111-111111111151', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'Phase 2 Secondary Templates (Gate 2.2+)', 'not-started', 'B');

-- Level C: Secondary templates
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
('a2111111-1111-1111-1111-111111111161', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111151', 'Create FS.md (Functional Specification)', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111162', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111151', 'Create TS.md (Technical Specification)', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111163', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111151', 'Create TP.md (Test Plan)', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111164', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111151', 'Create UG.md (User Guide)', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111165', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111151', 'Create PDP.md (Project Deployment Plan)', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111166', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111151', 'Create CR.md (Change Request)', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111167', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111151', 'Create ADR.md (Architecture Decision Record)', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111168', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111151', 'Create OnboardingChecklist.md (Team Ramp-Up)', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111169', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111151', 'Create Dashboard.md (Runtime dashboard governance)', 'not-started', 'C');

-- Level D: Test & Validate for secondary templates  
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
('a2111111-1111-1111-1111-111111111181', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111161', 'Test FS.md template functionality and Gate 2 compliance', 'not-started', 'D'),
('a2111111-1111-1111-1111-111111111182', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111162', 'Validate TS.md technical specification requirements', 'not-started', 'D'),
('a2111111-1111-1111-1111-111111111183', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111166', 'Validate CR.md change request protocol integration', 'not-started', 'D');

-- GAP RESOLUTION TASKS (Critical gaps identified in discussion)
INSERT INTO public.subtasks (id, task_id, description, status, level_name) VALUES 
('a2111111-1111-1111-1111-111111111191', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'Critical Gap Resolution & Best Practices', 'not-started', 'B');

-- Level C: Gap resolution specific tasks
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
('a2111111-1111-1111-1111-111111111201', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111191', 'Create operational template governance for post-Gate 4', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111202', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111191', 'Define roles/permissions matrix for future C.1.1 projects', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111203', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111191', 'Create Framework Adoption Guide for governance onboarding', 'not-started', 'C'),
('a2111111-1111-1111-1111-111111111204', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111191', 'Enhance automation to detect undocumented work', 'not-started', 'C');

-- Level D: Test & Validate gap resolution
INSERT INTO public.subtasks (id, task_id, parent_subtask_id, description, status, level_name) VALUES 
('a2111111-1111-1111-1111-111111111221', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111201', 'Test operational template update process', 'not-started', 'D'),
('a2111111-1111-1111-1111-111111111222', (SELECT id FROM public.tasks WHERE description LIKE '%Template Engineering%' AND phase_id = 2), 'a2111111-1111-1111-1111-111111111203', 'Validate Framework Adoption Guide effectiveness', 'not-started', 'D');

-- Update sync status
UPDATE public.dashboard_sync_status 
SET last_synced_at = NOW(),
    status = 'in-sync'
WHERE project_code = 'GENESIS';

-- Verify the new template creation subtasks
SELECT 
    t.description as task,
    COUNT(s.id) as subtask_count,
    COUNT(CASE WHEN s.level_name = 'B' THEN 1 END) as level_b,
    COUNT(CASE WHEN s.level_name = 'C' THEN 1 END) as level_c,
    COUNT(CASE WHEN s.level_name = 'D' THEN 1 END) as level_d
FROM public.tasks t
LEFT JOIN public.subtasks s ON t.id = s.task_id
WHERE t.description LIKE '%Template Engineering%'
GROUP BY t.id, t.description
ORDER BY t.id;

-- Summary showing updated task counts
SELECT 
    p.name as phase,
    COUNT(t.id) as task_count,
    COUNT(CASE WHEN t.status = 'done' THEN 1 END) as completed,
    COUNT(CASE WHEN t.status = 'in-progress' THEN 1 END) as in_progress,
    COUNT(CASE WHEN t.status = 'pending' THEN 1 END) as pending,
    COUNT(s.id) as total_subtasks
FROM public.phases p
LEFT JOIN public.tasks t ON p.id = t.phase_id
LEFT JOIN public.subtasks s ON t.id = s.task_id
GROUP BY p.id, p.name
ORDER BY p.id;