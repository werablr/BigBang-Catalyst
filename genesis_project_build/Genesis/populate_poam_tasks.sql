-- Genesis POAM Tasks Population Script
-- Generated: 2025-07-28
-- Purpose: Populate Supabase tasks table with all POAM data
-- Source: Genesis_POAM.md via Genesis_POAM_Tasks_Structured.md

-- Clear existing tasks (optional - comment out if you want to preserve existing data)
-- DELETE FROM tasks WHERE source LIKE 'Genesis_Command.md%' OR source LIKE '%POAM%';

-- GATE 1: GOVERNANCE FOUNDATION - COMPLETE ✅
INSERT INTO tasks (id, description, status, phase_id, source, owner) VALUES
('1.1', 'Authority Structure & Governance Framework', 'done', 1, 'Genesis_Command.md §3.1, §3.7', 'Brian Rogers'),
('1.1.1', 'Establish Brian Rogers as sole governance authority', 'done', 1, 'Genesis_Command.md §3.1', 'Brian Rogers'),
('1.1.2', 'Define AI Agent Advisory Roles', 'done', 1, 'Genesis_Command.md §3.1', 'Brian Rogers'),
('1.1.3', 'Create Delegation Framework', 'done', 1, 'Genesis_Command.md §3.1', 'Brian Rogers'),

('1.2', 'Change Management & Control Framework', 'done', 1, 'Genesis_Command.md §3.2', 'Brian Rogers'),
('1.2.1', 'Implement 4-Phase Change Protocol', 'done', 1, 'Genesis_Command.md §3.2', 'Brian Rogers'),
('1.2.2', 'Establish Genesis_Command.md Update Priority', 'done', 1, 'Genesis_Command.md §3.2', 'Brian Rogers'),
('1.2.3', 'Create Change Request Template System', 'done', 1, 'Genesis_Command.md §3.2', 'Brian Rogers'),

('1.3', 'Schema & Database Governance', 'done', 1, 'Genesis_Command.md §3.3', 'Brian Rogers'),
('1.3.1', 'Establish SupabaseSchema.sql Subordination', 'done', 1, 'Genesis_Command.md §3.3', 'Brian Rogers'),
('1.3.2', 'Create Schema Change Control Process', 'done', 1, 'Genesis_Command.md §3.3', 'Brian Rogers'),
('1.3.3', 'Implement Database Governance Controls', 'done', 1, 'Genesis_Command.md §3.3', 'Brian Rogers'),

('1.4', 'Template Governance & Control System', 'done', 1, 'Genesis_Command.md §3.4', 'Brian Rogers'),
('1.4.1', 'Establish Template Enforcement Rules', 'done', 1, 'Genesis_Command.md §3.4', 'Brian Rogers'),
('1.4.2', 'Create Template Validation Framework', 'done', 1, 'Genesis_Command.md §3.4', 'Brian Rogers'),
('1.4.3', 'Implement Template Change Controls', 'done', 1, 'Genesis_Command.md §3.4', 'Brian Rogers'),

('1.5', 'Gate-Based Approval System', 'done', 1, 'Genesis_Command.md §3.5', 'Brian Rogers'),
('1.5.1', 'Define 4-Gate Structure', 'done', 1, 'Genesis_Command.md §3.5', 'Brian Rogers'),
('1.5.2', 'Establish Gate Approval Requirements', 'done', 1, 'Genesis_Command.md §3.5', 'Brian Rogers'),
('1.5.3', 'Create Gate Status Tracking System', 'done', 1, 'Genesis_Command.md §3.5', 'Brian Rogers'),

('1.6', 'Anti-Conflation Controls & Emergency Protocols', 'done', 1, 'Genesis_Command.md §6.1, §6.2', 'Brian Rogers'),
('1.6.1', 'Create Project/Product Separation Controls', 'done', 1, 'Genesis_Command.md §6.1', 'Brian Rogers'),
('1.6.2', 'Establish Emergency Separation Protocol', 'done', 1, 'Genesis_Command.md §6.2', 'Brian Rogers'),
('1.6.3', 'Implement Meta-Problem Solution Framework', 'done', 1, 'Genesis_Command.md §6.1', 'Brian Rogers');

-- GATE 2: BUILD & CONFIGURE - IN PROGRESS 🟡
INSERT INTO tasks (id, description, status, phase_id, source, owner) VALUES
('2.1', 'Template Engineering & Creation Framework', 'in-progress', 2, 'Genesis_Command.md §7.1', 'AI Team'),

('2.1.1', 'AI ↔ Supabase Integration Bootstrap', 'done', 2, 'Supabase AI Integration Plan', 'Claude_Desktop'),
('2.1.1.1', 'Supabase CLI Setup and Docker Initialization', 'done', 2, 'Supabase AI Integration Plan', 'Claude_Desktop'),
('2.1.1.2', 'AI Schema Migration Created and Applied', 'done', 2, 'Supabase AI Integration Plan', 'Claude_Desktop'),
('2.1.1.3', 'Row Level Security Policies Applied', 'done', 2, 'Supabase AI Integration Plan', 'Claude_Desktop'),
('2.1.1.4', 'AI Client (ai-client.js) Created', 'done', 2, 'Supabase AI Integration Plan', 'Claude_Desktop'),

('2.2', 'Enhanced Infrastructure & Automation', 'pending', 2, 'Genesis_Command.md §7.1', 'Brian Rogers'),
('2.2.1', 'Supabase Schema Implementation with Enhanced Validation', 'pending', 2, 'Genesis_Command.md §7.1', 'Brian Rogers'),
('2.2.2', 'Enhanced Validation Script Development', 'pending', 2, 'Genesis_Command.md §7.1', 'Brian Rogers'),
('2.2.3', 'Automated Audit and Compliance Systems', 'pending', 2, 'Genesis_Command.md §7.1', 'Brian Rogers'),

('2.3', 'Enhanced Dashboard Creation & Governance Integration', 'in-progress', 2, 'Genesis_Command.md §9.0', 'AI Team'),
('2.3.1', 'Dashboard Requirements & Enhanced Schema Mapping', 'in-progress', 2, 'Genesis_Command.md §9.0', 'AI Team'),
('2.3.2', 'Real-time Data Integration with Enhanced Features', 'in-progress', 2, 'Genesis_Command.md §9.0', 'AI Team'),
('2.3.3', 'Enhanced Dashboard Governance & Comprehensive Audit Trail', 'pending', 2, 'Genesis_Command.md §9.0', 'AI Team'),

('2.4', 'Comprehensive Lifecycle Management Plan', 'pending', 2, 'Genesis_Command.md §1.2, §9.17', 'AI Team'),
('2.4.1', 'Enhanced Lifecycle Framework Development', 'pending', 2, 'Genesis_Command.md §1.2', 'AI Team'),
('2.4.2', 'Integration with Enhanced POAM Framework', 'pending', 2, 'Genesis_Command.md §9.17', 'AI Team'),

('2.5', 'Local Supabase Governance Integration', 'pending', 2, 'Genesis_Command.md §3.3.1', 'Brian Rogers'),
('2.5.1', 'Define local development protocol for Supabase', 'pending', 2, 'LocalSupabase_Sync.md', 'Brian Rogers'),
('2.5.2', 'Document migration, synchronization, and rollback workflow', 'pending', 2, 'LocalSupabase_Sync.md', 'Brian Rogers'),
('2.5.3', 'Ensure audit and validation controls are referenced', 'pending', 2, 'LocalSupabase_Sync.md', 'Brian Rogers'),

('2.6', 'Add Infra Task Governance to SSoT', 'pending', 2, 'Genesis_Command.md §3.9', 'Brian Rogers'),
('2.6.1', 'Incorporate governance rules for infra tasks into Genesis_Command.md', 'pending', 2, 'Genesis_Command.md §3.9', 'Brian Rogers'),
('2.6.2', 'Define approval checkpoints and Supabase sync protocols', 'pending', 2, 'Genesis_Command.md §3.9', 'Brian Rogers'),

('2.7', 'Add Infra Activity Log Entries', 'pending', 2, 'Genesis_Command.md §3.9', 'Brian Rogers'),
('2.7.1', 'Add all Phase 2 infra tasks to the Genesis activity log', 'pending', 2, 'Genesis_Command.md §3.9', 'Brian Rogers'),
('2.7.2', 'Link each to its Supabase UUID and POAM record', 'pending', 2, 'Genesis_Command.md §3.9', 'Brian Rogers'),

('2.8', 'Confirm Infra Task Visibility in Dashboard', 'pending', 2, 'Genesis_Command.md §3.9', 'Brian Rogers'),
('2.8.1', 'Verify that tasks 2.1 through 2.7 appear in GENESIS_DASHBOARD.html', 'pending', 2, 'Genesis_Command.md §3.9', 'Brian Rogers'),
('2.8.2', 'Ensure source, gate, and phase are rendered per task', 'pending', 2, 'Genesis_Command.md §3.9', 'Brian Rogers'),

('2.9', 'Framework Adoption Guide & Training Materials', 'pending', 2, 'Template Discussion Analysis', 'AI Team'),
('2.9.1', 'Create Comprehensive Framework Adoption Guide', 'pending', 2, 'Template Discussion Analysis', 'AI Team'),
('2.9.2', 'Develop Training Curriculum and Materials', 'pending', 2, 'Template Discussion Analysis', 'AI Team'),
('2.9.3', 'Establish Framework Support and Documentation System', 'pending', 2, 'Template Discussion Analysis', 'AI Team');

-- GATE 3: ENHANCED VALIDATION - PENDING ⏸️
INSERT INTO tasks (id, description, status, phase_id, source, owner) VALUES
('3.1', 'Comprehensive Validation Framework', 'pending', 3, 'Genesis_Command.md §7.1', 'AI Team'),
('3.1.1', 'Enhanced Validation Procedure Development', 'pending', 3, 'Genesis_Command.md §7.1', 'AI Team'),
('3.1.2', 'Template Validation Framework Enhancement', 'pending', 3, 'Genesis_Command.md §7.1', 'AI Team'),
('3.1.3', 'Automated Compliance and Audit Validation', 'pending', 3, 'Genesis_Command.md §7.1', 'AI Team'),

('3.2', 'Enhanced Dry Run Preparation with Gap Closure', 'pending', 3, 'Genesis_Command.md §7.1', 'AI Team'),
('3.2.1', 'Create Enhanced Validation Scripts Requirements', 'pending', 3, 'Genesis_Command.md §7.1', 'AI Team'),
('3.2.2', 'Create Comprehensive DryRun Criteria', 'pending', 3, 'Genesis_Command.md §7.1', 'AI Team'),
('3.2.3', 'Develop Mock Project Testing Framework', 'pending', 3, 'Genesis_Command.md §7.1', 'AI Team');

-- GATE 4: RELEASE & LIFECYCLE TRANSITION - PENDING ⏸️
INSERT INTO tasks (id, description, status, phase_id, source, owner) VALUES
('4.1', 'Comprehensive System Dry Run', 'pending', 4, 'Genesis_Command.md §7.1', 'Brian Rogers'),
('4.1.1', 'Full System Test Execution with Enhanced Validation', 'pending', 4, 'Genesis_Command.md §7.1', 'Brian Rogers'),
('4.1.2', 'Defect Resolution & Comprehensive Retest', 'pending', 4, 'Genesis_Command.md §7.1', 'Brian Rogers'),

('4.2', 'Enhanced Catalyst Framework Finalization & Lifecycle Activation', 'pending', 4, 'Genesis_Command.md §7.1, §9.17', 'Brian Rogers'),
('4.2.1', 'Comprehensive Framework Documentation Completion', 'pending', 4, 'Genesis_Command.md §7.1', 'Brian Rogers'),
('4.2.2', 'Enhanced Lifecycle Plan Extraction & Approval', 'pending', 4, 'Genesis_Command.md §9.17', 'Brian Rogers'),
('4.2.3', 'Comprehensive Operational Transition Preparation', 'pending', 4, 'Genesis_Command.md §9.17', 'Brian Rogers'),
('4.2.4', 'Enhanced Release Preparation', 'pending', 4, 'Genesis_Command.md §7.1', 'Brian Rogers'),

('4.3', 'Comprehensive Genesis-to-Lifecycle Transition & Project Archival', 'pending', 4, 'Genesis_Command.md §9.17', 'Brian Rogers'),
('4.3.1', 'Comprehensive Operational Transition Execution', 'pending', 4, 'Genesis_Command.md §9.17', 'Brian Rogers'),
('4.3.2', 'Enhanced POAM & Build Artifact Archival', 'pending', 4, 'Genesis_Command.md §9.17', 'Brian Rogers'),
('4.3.3', 'Comprehensive Operational Authority Transfer', 'pending', 4, 'Genesis_Command.md §9.17', 'Brian Rogers'),

('4.4', 'Enhanced Post-Transition Validation & Project Closure', 'pending', 4, 'Genesis_Command.md §9.17', 'Brian Rogers'),
('4.4.1', 'Comprehensive Operational System Validation', 'pending', 4, 'Genesis_Command.md §9.17', 'Brian Rogers'),
('4.4.2', 'Enhanced Framework Independence Validation', 'pending', 4, 'Genesis_Command.md §9.17', 'Brian Rogers'),
('4.4.3', 'Comprehensive Project Closure & Lessons Learned', 'pending', 4, 'Genesis_Command.md §9.17', 'Brian Rogers');

-- INFRASTRUCTURE TASKS (From Phase 3 section)
INSERT INTO tasks (id, description, status, phase_id, source, owner) VALUES
('I3.1', 'Create template_tasks table', 'done', 3, 'Phase 3 Infrastructure', 'Brian Rogers'),
('I3.2', 'Insert POAM seed data into template_tasks', 'done', 3, 'Phase 3 Infrastructure', 'Brian Rogers'),
('I3.3', 'Update Genesis Dashboard HTML', 'done', 3, 'Phase 3 Infrastructure', 'Brian Rogers'),
('I3.4', 'Create infra_tasks table in Supabase', 'pending', 3, 'Phase 3 Infrastructure', 'Brian Rogers'),
('I3.5', 'Insert seed records into infra_tasks', 'pending', 3, 'Phase 3 Infrastructure', 'Brian Rogers'),
('I3.6', 'Display infra tasks in dashboard', 'pending', 3, 'Phase 3 Infrastructure', 'Brian Rogers'),
('I3.7', 'Add infra task governance to SSoT', 'pending', 3, 'Phase 3 Infrastructure', 'Brian Rogers'),
('I3.8', 'Add infra activity log entries', 'pending', 3, 'Phase 3 Infrastructure', 'Brian Rogers');

-- TEMPLATE CREATION TASKS (From simplified template section)
INSERT INTO tasks (id, description, status, phase_id, source, owner) VALUES
-- Dashboard Template (Top Priority)
('T2.1.1', 'Define Dashboard.md Template Structure', 'pending', 2, 'Dashboard Template Priority', 'AI Team'),
('T2.1.2', 'Populate Dashboard.md with Governance Logic', 'pending', 2, 'Dashboard Template Priority', 'AI Team'),
('T2.1.3', 'Validate Dashboard.md Template', 'pending', 2, 'Dashboard Template Priority', 'AI Team'),

-- ProjectControl Template
('T2.2.1', 'Define ProjectControl.md Template Structure', 'pending', 2, 'ProjectControl Template', 'AI Team'),
('T2.2.2', 'Populate ProjectControl.md with C.1.1 Governance', 'pending', 2, 'ProjectControl Template', 'AI Team'),
('T2.2.3', 'Validate ProjectControl.md', 'pending', 2, 'ProjectControl Template', 'AI Team'),

-- PRD Template
('T2.3.1', 'Define PRD.md Template Structure', 'pending', 2, 'PRD Template', 'AI Team'),
('T2.3.2', 'Populate PRD Content', 'pending', 2, 'PRD Template', 'AI Team'),
('T2.3.3', 'Validate PRD Template', 'pending', 2, 'PRD Template', 'AI Team'),

-- Remaining Templates (PAD, FS, TS, TP, UG, ADR, CR, PDP, OnboardingChecklist)
('T2.4.1', 'Define PAD.md Template Structure', 'pending', 2, 'PAD Template', 'AI Team'),
('T2.4.2', 'Populate PAD Content', 'pending', 2, 'PAD Template', 'AI Team'),
('T2.4.3', 'Validate PAD Template', 'pending', 2, 'PAD Template', 'AI Team'),

('T2.5.1', 'Define FS.md Template Structure', 'pending', 2, 'FS Template', 'AI Team'),
('T2.5.2', 'Populate FS Content', 'pending', 2, 'FS Template', 'AI Team'),
('T2.5.3', 'Validate FS Template', 'pending', 2, 'FS Template', 'AI Team'),

('T2.6.1', 'Define TS.md Template Structure', 'pending', 2, 'TS Template', 'AI Team'),
('T2.6.2', 'Populate TS Content', 'pending', 2, 'TS Template', 'AI Team'),
('T2.6.3', 'Validate TS Template', 'pending', 2, 'TS Template', 'AI Team'),

('T2.7.1', 'Define TP.md Template Structure', 'pending', 2, 'TP Template', 'AI Team'),
('T2.7.2', 'Populate TP Content', 'pending', 2, 'TP Template', 'AI Team'),
('T2.7.3', 'Validate TP Template', 'pending', 2, 'TP Template', 'AI Team'),

('T2.8.1', 'Define UG.md Template Structure', 'pending', 2, 'UG Template', 'AI Team'),
('T2.8.2', 'Populate UG Content', 'pending', 2, 'UG Template', 'AI Team'),
('T2.8.3', 'Validate UG Template', 'pending', 2, 'UG Template', 'AI Team'),

('T2.9.1', 'Define ADR.md Template Structure', 'pending', 2, 'ADR Template', 'AI Team'),
('T2.9.2', 'Populate ADR Content', 'pending', 2, 'ADR Template', 'AI Team'),
('T2.9.3', 'Validate ADR Template', 'pending', 2, 'ADR Template', 'AI Team'),

('T2.10.1', 'Define CR.md Template Structure', 'pending', 2, 'CR Template', 'AI Team'),
('T2.10.2', 'Populate CR Content', 'pending', 2, 'CR Template', 'AI Team'),
('T2.10.3', 'Validate CR Template', 'pending', 2, 'CR Template', 'AI Team'),

('T2.11.1', 'Define PDP.md Template Structure', 'pending', 2, 'PDP Template', 'AI Team'),
('T2.11.2', 'Populate PDP Content', 'pending', 2, 'PDP Template', 'AI Team'),
('T2.11.3', 'Validate PDP Template', 'pending', 2, 'PDP Template', 'AI Team'),

('T2.12.1', 'Define OnboardingChecklist.md Template Structure', 'pending', 2, 'OnboardingChecklist Template', 'AI Team'),
('T2.12.2', 'Populate OnboardingChecklist Content', 'pending', 2, 'OnboardingChecklist Template', 'AI Team'),
('T2.12.3', 'Validate OnboardingChecklist Template', 'pending', 2, 'OnboardingChecklist Template', 'AI Team');

-- Optional: Add subtasks table entries for detailed tracking
-- This would require a separate subtasks table with foreign key to tasks

-- Verify the data was inserted
SELECT 
    COUNT(*) as total_tasks,
    COUNT(CASE WHEN status = 'done' THEN 1 END) as completed_tasks,
    COUNT(CASE WHEN status = 'in-progress' THEN 1 END) as in_progress_tasks,
    COUNT(CASE WHEN status = 'pending' THEN 1 END) as pending_tasks
FROM tasks;

-- Show tasks by phase
SELECT 
    phase_id,
    COUNT(*) as task_count,
    COUNT(CASE WHEN status = 'done' THEN 1 END) as completed,
    COUNT(CASE WHEN status = 'in-progress' THEN 1 END) as in_progress,
    COUNT(CASE WHEN status = 'pending' THEN 1 END) as pending
FROM tasks 
GROUP BY phase_id 
ORDER BY phase_id;