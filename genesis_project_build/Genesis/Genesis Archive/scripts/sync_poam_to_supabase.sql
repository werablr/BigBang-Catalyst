-- =============================================================================
-- GENESIS POAM → SUPABASE SYNCHRONIZATION SCRIPT
-- =============================================================================
-- Purpose: Sync all Genesis_POAM.md tasks and subtasks to Supabase
-- Author: Code Claude + Brian Rogers  
-- Date: 2025-07-25
-- Source: Genesis_POAM.md v2.0 - Enhanced Template Creation Framework
--
-- Usage:
--   1. Run on local Docker Supabase first for testing
--   2. Run on cloud Supabase for production sync
--   3. Dashboard will automatically pull from cloud Supabase
-- =============================================================================

-- Status mapping for POAM symbols to database values
-- ✅ Complete → 'done'
-- 🟡 In Progress → 'in-progress'  
-- ⏸️ Pending → 'pending'
-- ❌ Blocked → 'blocked'

-- =============================================================================
-- GATE 1: GOVERNANCE FOUNDATION (COMPLETE)
-- =============================================================================

-- Task 1.1: Authority Structure & Governance Framework
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('11111111-1111-1111-1111-111111111111', 'Authority Structure & Governance Framework', 'done', 1, 'gate-1', 'Brian Rogers', 'Genesis_Command.md §3.1, §3.7', '2025-01-01', '2025-01-15');

-- Level B Subtasks for Task 1.1
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('11111111-1111-1111-1111-111111111112', '11111111-1111-1111-1111-111111111111', 'Establish Brian Rogers as sole governance authority', 'done', 'B', 'Brian Rogers'),
('11111111-1111-1111-1111-111111111113', '11111111-1111-1111-1111-111111111111', 'Define AI Agent Advisory Roles', 'done', 'B', 'Brian Rogers'),
('11111111-1111-1111-1111-111111111114', '11111111-1111-1111-1111-111111111111', 'Create Delegation Framework', 'done', 'B', 'Brian Rogers');

-- Level C Subtasks for Task 1.1
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('11111111-1111-1111-1111-111111111115', '11111111-1111-1111-1111-111111111112', 'Draft Authority Matrix Documentation', 'done', 'C', 'Brian Rogers'),
('11111111-1111-1111-1111-111111111116', '11111111-1111-1111-1111-111111111112', 'Define Emergency Override Protocols', 'done', 'C', 'Brian Rogers'),
('11111111-1111-1111-1111-111111111117', '11111111-1111-1111-1111-111111111113', 'Create Delegation Templates and Forms', 'done', 'C', 'Brian Rogers'),
('11111111-1111-1111-1111-111111111118', '11111111-1111-1111-1111-111111111113', 'Establish Contact & Escalation Procedures', 'done', 'C', 'Brian Rogers');

-- Level D Test & Validate for Task 1.1
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('11111111-1111-1111-1111-111111111119', '11111111-1111-1111-1111-111111111111', 'Test Authority Structure Implementation', 'done', 'D', 'Brian Rogers'),
('11111111-1111-1111-1111-11111111111a', '11111111-1111-1111-1111-111111111111', 'Validate Delegation Framework Completeness', 'done', 'D', 'Brian Rogers');

-- Task 1.2: Change Management & Control Framework
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('12222222-2222-2222-2222-222222222222', 'Change Management & Control Framework', 'done', 1, 'gate-1', 'Brian Rogers', 'Genesis_Command.md §3.2', '2025-01-01', '2025-01-15');

-- Level B Subtasks for Task 1.2
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('12222222-2222-2222-2222-222222222223', '12222222-2222-2222-2222-222222222222', 'Implement 4-Phase Change Protocol', 'done', 'B', 'Brian Rogers'),
('12222222-2222-2222-2222-222222222224', '12222222-2222-2222-2222-222222222222', 'Establish Genesis_Command.md Update Priority', 'done', 'B', 'Brian Rogers'),
('12222222-2222-2222-2222-222222222225', '12222222-2222-2222-2222-222222222222', 'Create Change Request Template System', 'done', 'B', 'Brian Rogers');

-- Level C Subtasks for Task 1.2
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('12222222-2222-2222-2222-222222222226', '12222222-2222-2222-2222-222222222223', 'Document Proposal Phase Procedures', 'done', 'C', 'Brian Rogers'),
('12222222-2222-2222-2222-222222222227', '12222222-2222-2222-2222-222222222223', 'Define Review Phase Criteria and Stakeholders', 'done', 'C', 'Brian Rogers'),
('12222222-2222-2222-2222-222222222228', '12222222-2222-2222-2222-222222222224', 'Create Approval Phase Documentation Standards', 'done', 'C', 'Brian Rogers'),
('12222222-2222-2222-2222-222222222229', '12222222-2222-2222-2222-222222222224', 'Establish Implementation Phase Validation Steps', 'done', 'C', 'Brian Rogers');

-- Level D Test & Validate for Task 1.2
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('12222222-2222-2222-2222-22222222222a', '12222222-2222-2222-2222-222222222222', 'Test Change Request Protocol End-to-End', 'done', 'D', 'Brian Rogers'),
('12222222-2222-2222-2222-22222222222b', '12222222-2222-2222-2222-222222222222', 'Validate Change Management Documentation', 'done', 'D', 'Brian Rogers');

-- Task 1.3: Schema & Database Governance
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('13333333-3333-3333-3333-333333333333', 'Schema & Database Governance', 'done', 1, 'gate-1', 'Brian Rogers', 'Genesis_Command.md §3.3', '2025-01-01', '2025-01-15');

-- Level B Subtasks for Task 1.3
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('13333333-3333-3333-3333-333333333334', '13333333-3333-3333-3333-333333333333', 'Establish SupabaseSchema.sql Subordination', 'done', 'B', 'Brian Rogers'),
('13333333-3333-3333-3333-333333333335', '13333333-3333-3333-3333-333333333333', 'Create Schema Change Control Process', 'done', 'B', 'Brian Rogers'),
('13333333-3333-3333-3333-333333333336', '13333333-3333-3333-3333-333333333333', 'Implement Database Governance Controls', 'done', 'B', 'Brian Rogers');

-- Level C Subtasks for Task 1.3
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('13333333-3333-3333-3333-333333333337', '13333333-3333-3333-3333-333333333334', 'Draft Schema Change Control Documentation', 'done', 'C', 'Brian Rogers'),
('13333333-3333-3333-3333-333333333338', '13333333-3333-3333-3333-333333333334', 'Create Database Governance Policy', 'done', 'C', 'Brian Rogers'),
('13333333-3333-3333-3333-333333333339', '13333333-3333-3333-3333-333333333335', 'Establish Version Control Integration', 'done', 'C', 'Brian Rogers'),
('13333333-3333-3333-3333-33333333333a', '13333333-3333-3333-3333-333333333335', 'Design Schema Validation Procedures', 'done', 'C', 'Brian Rogers');

-- Level D Test & Validate for Task 1.3
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('13333333-3333-3333-3333-33333333333b', '13333333-3333-3333-3333-333333333333', 'Test Schema Change Control Process', 'done', 'D', 'Brian Rogers'),
('13333333-3333-3333-3333-33333333333c', '13333333-3333-3333-3333-333333333333', 'Validate Database Governance Implementation', 'done', 'D', 'Brian Rogers');

-- Task 1.4: Template Governance & Control System
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('14444444-4444-4444-4444-444444444444', 'Template Governance & Control System', 'done', 1, 'gate-1', 'Brian Rogers', 'Genesis_Command.md §3.4', '2025-01-01', '2025-01-15');

-- Level B Subtasks for Task 1.4
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('14444444-4444-4444-4444-444444444445', '14444444-4444-4444-4444-444444444444', 'Establish Template Enforcement Rules', 'done', 'B', 'Brian Rogers'),
('14444444-4444-4444-4444-444444444446', '14444444-4444-4444-4444-444444444444', 'Create Template Validation Framework', 'done', 'B', 'Brian Rogers'),
('14444444-4444-4444-4444-444444444447', '14444444-4444-4444-4444-444444444444', 'Implement Template Change Controls', 'done', 'B', 'Brian Rogers');

-- Level C Subtasks for Task 1.4
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('14444444-4444-4444-4444-444444444448', '14444444-4444-4444-4444-444444444445', 'Design YAML Front Matter Standards', 'done', 'C', 'Brian Rogers'),
('14444444-4444-4444-4444-444444444449', '14444444-4444-4444-4444-444444444445', 'Create Agent Handoff Block Templates', 'done', 'C', 'Brian Rogers'),
('14444444-4444-4444-4444-44444444444a', '14444444-4444-4444-4444-444444444446', 'Establish Template Validation Procedures', 'done', 'C', 'Brian Rogers'),
('14444444-4444-4444-4444-44444444444b', '14444444-4444-4444-4444-444444444446', 'Document Template Change Control Process', 'done', 'C', 'Brian Rogers');

-- Level D Test & Validate for Task 1.4
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('14444444-4444-4444-4444-44444444444c', '14444444-4444-4444-4444-444444444444', 'Test Template Enforcement Rules', 'done', 'D', 'Brian Rogers'),
('14444444-4444-4444-4444-44444444444d', '14444444-4444-4444-4444-444444444444', 'Validate Template Governance Framework', 'done', 'D', 'Brian Rogers');

-- Task 1.5: Gate-Based Approval System
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('15555555-5555-5555-5555-555555555555', 'Gate-Based Approval System', 'done', 1, 'gate-1', 'Brian Rogers', 'Genesis_Command.md §3.5', '2025-01-01', '2025-01-15');

-- Level B Subtasks for Task 1.5
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('15555555-5555-5555-5555-555555555556', '15555555-5555-5555-5555-555555555555', 'Define 4-Gate Structure', 'done', 'B', 'Brian Rogers'),
('15555555-5555-5555-5555-555555555557', '15555555-5555-5555-5555-555555555555', 'Establish Gate Approval Requirements', 'done', 'B', 'Brian Rogers'),
('15555555-5555-5555-5555-555555555558', '15555555-5555-5555-5555-555555555555', 'Create Gate Status Tracking System', 'done', 'B', 'Brian Rogers');

-- Level C Subtasks for Task 1.5
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('15555555-5555-5555-5555-555555555559', '15555555-5555-5555-5555-555555555556', 'Document Gate 1 Artifacts and Criteria', 'done', 'C', 'Brian Rogers'),
('15555555-5555-5555-5555-55555555555a', '15555555-5555-5555-5555-555555555556', 'Document Gate 2 Artifacts and Criteria', 'done', 'C', 'Brian Rogers'),
('15555555-5555-5555-5555-55555555555b', '15555555-5555-5555-5555-555555555556', 'Document Gate 3 Artifacts and Criteria', 'done', 'C', 'Brian Rogers'),
('15555555-5555-5555-5555-55555555555c', '15555555-5555-5555-5555-555555555556', 'Document Gate 4 Artifacts and Criteria', 'done', 'C', 'Brian Rogers'),
('15555555-5555-5555-5555-55555555555d', '15555555-5555-5555-5555-555555555558', 'Create Gate Status Tracking Procedures', 'done', 'C', 'Brian Rogers');

-- Level D Test & Validate for Task 1.5
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('15555555-5555-5555-5555-55555555555e', '15555555-5555-5555-5555-555555555555', 'Test Gate-Based Approval Process', 'done', 'D', 'Brian Rogers'),
('15555555-5555-5555-5555-55555555555f', '15555555-5555-5555-5555-555555555555', 'Validate Gate Status Tracking System', 'done', 'D', 'Brian Rogers');

-- Task 1.6: Anti-Conflation Controls & Emergency Protocols
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('16666666-6666-6666-6666-666666666666', 'Anti-Conflation Controls & Emergency Protocols', 'done', 1, 'gate-1', 'Brian Rogers', 'Genesis_Command.md §6.1, §6.2', '2025-01-01', '2025-01-15');

-- Level B Subtasks for Task 1.6
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('16666666-6666-6666-6666-666666666667', '16666666-6666-6666-6666-666666666666', 'Create Project/Product Separation Controls', 'done', 'B', 'Brian Rogers'),
('16666666-6666-6666-6666-666666666668', '16666666-6666-6666-6666-666666666666', 'Establish Emergency Separation Protocol', 'done', 'B', 'Brian Rogers'),
('16666666-6666-6666-6666-666666666669', '16666666-6666-6666-6666-666666666666', 'Implement Meta-Problem Solution Framework', 'done', 'B', 'Brian Rogers');

-- Level C Subtasks for Task 1.6
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('16666666-6666-6666-6666-66666666666a', '16666666-6666-6666-6666-666666666667', 'Design Mandatory Project Declaration Template', 'done', 'C', 'Brian Rogers'),
('16666666-6666-6666-6666-66666666666b', '16666666-6666-6666-6666-666666666667', 'Create Conflation Warning Systems', 'done', 'C', 'Brian Rogers'),
('16666666-6666-6666-6666-66666666666c', '16666666-6666-6666-6666-666666666668', 'Establish Emergency Response Procedures', 'done', 'C', 'Brian Rogers'),
('16666666-6666-6666-6666-66666666666d', '16666666-6666-6666-6666-666666666668', 'Document Separation Validation Process', 'done', 'C', 'Brian Rogers');

-- Level D Test & Validate for Task 1.6
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('16666666-6666-6666-6666-66666666666e', '16666666-6666-6666-6666-666666666666', 'Test Anti-Conflation Controls', 'done', 'D', 'Brian Rogers'),
('16666666-6666-6666-6666-66666666666f', '16666666-6666-6666-6666-666666666666', 'Validate Emergency Separation Protocol', 'done', 'D', 'Brian Rogers');

-- =============================================================================
-- GATE 2: BUILD & CONFIGURE (IN PROGRESS)
-- =============================================================================

-- Task 2.1: Template Engineering & Creation Framework
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('21111111-1111-1111-1111-111111111111', 'Template Engineering & Creation Framework', 'in-progress', 2, 'gate-2', 'AI Team', 'Genesis_Command.md §7.1, Template Discussion Analysis', '2025-01-16', NULL);

-- Level B Universal Template Engineering Subtasks
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('21111111-1111-1111-1111-111111111112', '21111111-1111-1111-1111-111111111111', 'Define Template Purpose and Scope', 'in-progress', 'B', 'AI Team'),
('21111111-1111-1111-1111-111111111113', '21111111-1111-1111-1111-111111111111', 'Draft YAML Front Matter', 'in-progress', 'B', 'AI Team'),
('21111111-1111-1111-1111-111111111114', '21111111-1111-1111-1111-111111111111', 'Insert Mandatory Agent Handoff Block', 'in-progress', 'B', 'AI Team'),
('21111111-1111-1111-1111-111111111115', '21111111-1111-1111-1111-111111111111', 'Determine Required Sections (Semantic Structure)', 'in-progress', 'B', 'AI Team'),
('21111111-1111-1111-1111-111111111116', '21111111-1111-1111-1111-111111111111', 'Incorporate Genesis_Command.md Traceability', 'in-progress', 'B', 'AI Team'),
('21111111-1111-1111-1111-111111111117', '21111111-1111-1111-1111-111111111111', 'Ensure Anti-Conflation Compliance', 'in-progress', 'B', 'AI Team'),
('21111111-1111-1111-1111-111111111118', '21111111-1111-1111-1111-111111111111', 'Version Locking & Gate Integration', 'in-progress', 'B', 'AI Team'),
('21111111-1111-1111-1111-111111111119', '21111111-1111-1111-1111-111111111111', 'Consider External Dependencies', 'pending', 'B', 'AI Team');

-- Level B Template-Specific Engineering Subtasks (ProjectControl.md)
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('21111111-1111-1111-1111-11111111111a', '21111111-1111-1111-1111-111111111111', 'Include Mandatory Project Declaration Block (ProjectControl.md)', 'pending', 'B', 'AI Team'),
('21111111-1111-1111-1111-11111111111b', '21111111-1111-1111-1111-111111111111', 'Define Governance Scope for C.1.1 Projects (ProjectControl.md)', 'pending', 'B', 'AI Team');

-- Level B Template-Specific Engineering Subtasks (Other Templates)
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('21111111-1111-1111-1111-11111111111c', '21111111-1111-1111-1111-111111111111', 'Define Core PRD Sections (PRD.md)', 'pending', 'B', 'AI Team'),
('21111111-1111-1111-1111-11111111111d', '21111111-1111-1111-1111-111111111111', 'Define High-Level System Architecture (PAD.md)', 'pending', 'B', 'AI Team'),
('21111111-1111-1111-1111-11111111111e', '21111111-1111-1111-1111-111111111111', 'Detail Core Functionality Requirements (FS.md)', 'pending', 'B', 'AI Team'),
('21111111-1111-1111-1111-11111111111f', '21111111-1111-1111-1111-111111111111', 'Add Technical Stacks and Protocols (TS.md)', 'pending', 'B', 'AI Team');

-- Level C Template Finalization Subtasks
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('21111111-1111-1111-1111-111111111120', '21111111-1111-1111-1111-111111111111', 'Review Content for Completeness', 'pending', 'C', 'AI Team'),
('21111111-1111-1111-1111-111111111121', '21111111-1111-1111-1111-111111111111', 'Link to Supabase Tasks and Change Requests', 'pending', 'C', 'AI Team'),
('21111111-1111-1111-1111-111111111122', '21111111-1111-1111-1111-111111111111', 'Apply Styling and Formatting Standards', 'pending', 'C', 'AI Team'),
('21111111-1111-1111-1111-111111111123', '21111111-1111-1111-1111-111111111111', 'Prepare Directory Placement (/catalyst/Templates/)', 'pending', 'C', 'AI Team'),
('21111111-1111-1111-1111-111111111124', '21111111-1111-1111-1111-111111111111', 'Define Operational Maintenance Protocol', 'pending', 'C', 'AI Team');

-- Level D Test & Validate for Task 2.1
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('21111111-1111-1111-1111-111111111125', '21111111-1111-1111-1111-111111111111', 'Test Structural Validation', 'pending', 'D', 'AI Team'),
('21111111-1111-1111-1111-111111111126', '21111111-1111-1111-1111-111111111111', 'Test Semantic Content Validation', 'pending', 'D', 'AI Team'),
('21111111-1111-1111-1111-111111111127', '21111111-1111-1111-1111-111111111111', 'Test Conflation Control', 'pending', 'D', 'AI Team'),
('21111111-1111-1111-1111-111111111128', '21111111-1111-1111-1111-111111111111', 'Validate External Dependency Documentation', 'pending', 'D', 'AI Team'),
('21111111-1111-1111-1111-111111111129', '21111111-1111-1111-1111-111111111111', 'Test Agent Handoff Block Integrity', 'pending', 'D', 'AI Team'),
('21111111-1111-1111-1111-11111111112a', '21111111-1111-1111-1111-111111111111', 'Submit for Brian Rogers Approval', 'pending', 'D', 'AI Team'),
('21111111-1111-1111-1111-11111111112b', '21111111-1111-1111-1111-111111111111', 'Push to GitHub with Injected Commit Log', 'pending', 'D', 'AI Team');

-- Task 2.2: Enhanced Infrastructure & Automation
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('22222222-2222-2222-2222-222222222222', 'Enhanced Infrastructure & Automation', 'pending', 2, 'gate-2', 'Brian Rogers', 'Genesis_Command.md §7.1, Gap Analysis', NULL, NULL);

-- Level B Subtasks for Task 2.2
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('22222222-2222-2222-2222-222222222223', '22222222-2222-2222-2222-222222222222', 'Supabase Schema Implementation with Enhanced Validation', 'pending', 'B', 'Brian Rogers'),
('22222222-2222-2222-2222-222222222224', '22222222-2222-2222-2222-222222222222', 'Enhanced Validation Script Development', 'pending', 'B', 'Brian Rogers'),
('22222222-2222-2222-2222-222222222225', '22222222-2222-2222-2222-222222222222', 'Automated Audit and Compliance Systems', 'pending', 'B', 'Brian Rogers');

-- Level C Subtasks for Task 2.2
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('22222222-2222-2222-2222-222222222226', '22222222-2222-2222-2222-222222222223', 'Deploy Production Supabase Schema with Enhanced Features', 'pending', 'C', 'Brian Rogers'),
('22222222-2222-2222-2222-222222222227', '22222222-2222-2222-2222-222222222224', 'Create Comprehensive Automated Validation Suite', 'pending', 'C', 'Brian Rogers'),
('22222222-2222-2222-2222-222222222228', '22222222-2222-2222-2222-222222222225', 'Implement Advanced Pre-commit Hooks', 'pending', 'C', 'Brian Rogers');

-- Level D Test & Validate for Task 2.2
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('22222222-2222-2222-2222-222222222229', '22222222-2222-2222-2222-222222222222', 'Test Infrastructure Deployment with Load Testing', 'pending', 'D', 'Brian Rogers'),
('22222222-2222-2222-2222-22222222222a', '22222222-2222-2222-2222-222222222222', 'Validate Enhanced Automation Scripts and Performance', 'pending', 'D', 'Brian Rogers'),
('22222222-2222-2222-2222-22222222222b', '22222222-2222-2222-2222-222222222222', 'Test Audit Trail and Compliance Reporting Systems', 'pending', 'D', 'Brian Rogers');

-- Task 2.3: Enhanced Dashboard Creation & Governance Integration
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('23333333-3333-3333-3333-333333333333', 'Enhanced Dashboard Creation & Governance Integration', 'in-progress', 2, 'gate-2', 'AI Team', 'Genesis_Command.md §9.0, Dashboard Enhancement Requirements', '2025-01-20', NULL);

-- Level B Subtasks for Task 2.3
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('23333333-3333-3333-3333-333333333334', '23333333-3333-3333-3333-333333333333', 'Dashboard Requirements & Enhanced Schema Mapping', 'in-progress', 'B', 'AI Team'),
('23333333-3333-3333-3333-333333333335', '23333333-3333-3333-3333-333333333333', 'Real-time Data Integration with Enhanced Features', 'in-progress', 'B', 'AI Team'),
('23333333-3333-3333-3333-333333333336', '23333333-3333-3333-3333-333333333333', 'Enhanced Dashboard Governance & Comprehensive Audit Trail', 'pending', 'B', 'AI Team');

-- Level C Subtasks for Task 2.3
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('23333333-3333-3333-3333-333333333337', '23333333-3333-3333-3333-333333333334', 'Review and Enhance Existing GENESIS_DASHBOARD.html', 'done', 'C', 'AI Team'),
('23333333-3333-3333-3333-333333333338', '23333333-3333-3333-3333-333333333334', 'Define and Implement POAM-to-Supabase Data Pipeline', 'in-progress', 'C', 'AI Team'),
('23333333-3333-3333-3333-333333333339', '23333333-3333-3333-3333-333333333335', 'Implement Enhanced POAM Data Loading with Performance Optimization', 'in-progress', 'C', 'AI Team'),
('23333333-3333-3333-3333-33333333333a', '23333333-3333-3333-3333-333333333336', 'Add Comprehensive Compliance Tracking Features', 'pending', 'C', 'AI Team'),
('23333333-3333-3333-3333-33333333333b', '23333333-3333-3333-3333-333333333336', 'Implement Template Cloning Protocol and Validation', 'pending', 'C', 'AI Team'),
('23333333-3333-3333-3333-33333333333c', '23333333-3333-3333-3333-333333333336', 'Create Dashboard Audit Trail Requirements Compliance', 'pending', 'C', 'AI Team');

-- Level D Test & Validate for Task 2.3
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('23333333-3333-3333-3333-33333333333d', '23333333-3333-3333-3333-333333333333', 'Test Dashboard Review Process and User Experience', 'done', 'D', 'AI Team'),
('23333333-3333-3333-3333-33333333333e', '23333333-3333-3333-3333-333333333333', 'Validate Enhanced Dashboard Requirements and Performance', 'done', 'D', 'AI Team'),
('23333333-3333-3333-3333-33333333333f', '23333333-3333-3333-3333-333333333333', 'Test Dashboard Cloning Protocol and Conflation Prevention', 'pending', 'D', 'AI Team');

-- Task 2.4: Comprehensive Lifecycle Management Plan
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('24444444-4444-4444-4444-444444444444', 'Comprehensive Lifecycle Management Plan', 'pending', 2, 'gate-2', 'AI Team', 'Genesis_Command.md §1.2, §9.17', NULL, NULL);

-- Level B Subtasks for Task 2.4
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('24444444-4444-4444-4444-444444444445', '24444444-4444-4444-4444-444444444444', 'Enhanced Lifecycle Framework Development', 'pending', 'B', 'AI Team'),
('24444444-4444-4444-4444-444444444446', '24444444-4444-4444-4444-444444444444', 'Integration with Enhanced POAM Framework', 'pending', 'B', 'AI Team');

-- Level C Subtasks for Task 2.4
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('24444444-4444-4444-4444-444444444447', '24444444-4444-4444-4444-444444444445', 'Document Detailed Lifecycle Phase Transitions', 'pending', 'C', 'AI Team'),
('24444444-4444-4444-4444-444444444448', '24444444-4444-4444-4444-444444444445', 'Create Enhanced Phase Management Templates', 'pending', 'C', 'AI Team'),
('24444444-4444-4444-4444-444444444449', '24444444-4444-4444-4444-444444444446', 'Design Operational Authority Transfer Procedures', 'pending', 'C', 'AI Team'),
('24444444-4444-4444-4444-44444444444a', '24444444-4444-4444-4444-444444444446', 'Create Genesis_LifecycleManagement.md Extraction Protocol', 'pending', 'C', 'AI Team');

-- Level D Test & Validate for Task 2.4
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('24444444-4444-4444-4444-44444444444b', '24444444-4444-4444-4444-444444444444', 'Test Comprehensive Lifecycle Framework', 'pending', 'D', 'AI Team'),
('24444444-4444-4444-4444-44444444444c', '24444444-4444-4444-4444-444444444444', 'Validate Enhanced POAM Integration and Transition Procedures', 'pending', 'D', 'AI Team');

-- Task 2.6: Add Infra Task Governance to SSoT
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('26666666-6666-6666-6666-666666666666', 'Add Infra Task Governance to SSoT', 'pending', 2, 'gate-2', 'Brian Rogers', 'Genesis_Command.md §3.9', NULL, NULL);

-- Level B Subtasks for Task 2.6
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('26666666-6666-6666-6666-666666666667', '26666666-6666-6666-6666-666666666666', 'Incorporate governance rules for infra tasks into Genesis_Command.md', 'pending', 'B', 'Brian Rogers'),
('26666666-6666-6666-6666-666666666668', '26666666-6666-6666-6666-666666666666', 'Define approval checkpoints and Supabase sync protocols', 'pending', 'B', 'Brian Rogers'),
('26666666-6666-6666-6666-666666666669', '26666666-6666-6666-6666-666666666666', 'Add gate linkage logic and dashboard rendering authority', 'pending', 'B', 'Brian Rogers');

-- Level D Test & Validate for Task 2.6
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('26666666-6666-6666-6666-66666666666a', '26666666-6666-6666-6666-666666666666', 'Test SSoT integration for task governance structure', 'pending', 'D', 'Brian Rogers'),
('26666666-6666-6666-6666-66666666666b', '26666666-6666-6666-6666-666666666666', 'Validate traceability of infra rules to POAM and dashboard', 'pending', 'D', 'Brian Rogers');

-- Task 2.7: Add Infra Activity Log Entries
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('27777777-7777-7777-7777-777777777777', 'Add Infra Activity Log Entries', 'pending', 2, 'gate-2', 'Brian Rogers', 'Genesis_Command.md §3.9', NULL, NULL);

-- Level B Subtasks for Task 2.7
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('27777777-7777-7777-7777-777777777778', '27777777-7777-7777-7777-777777777777', 'Add all Phase 2 infra tasks to the Genesis activity log', 'pending', 'B', 'Brian Rogers'),
('27777777-7777-7777-7777-777777777779', '27777777-7777-7777-7777-777777777777', 'Link each to its Supabase UUID and POAM record', 'pending', 'B', 'Brian Rogers'),
('27777777-7777-7777-7777-77777777777a', '27777777-7777-7777-7777-777777777777', 'Include audit timestamp and task lineage metadata', 'pending', 'B', 'Brian Rogers');

-- Level D Test & Validate for Task 2.7
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('27777777-7777-7777-7777-77777777777b', '27777777-7777-7777-7777-777777777777', 'Test accuracy and completeness of infra log entries', 'pending', 'D', 'Brian Rogers'),
('27777777-7777-7777-7777-77777777777c', '27777777-7777-7777-7777-777777777777', 'Validate log structure, trace fields, and cross-system sync', 'pending', 'D', 'Brian Rogers');

-- Task 2.8: Confirm Infra Task Visibility in Dashboard
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('28888888-8888-8888-8888-888888888888', 'Confirm Infra Task Visibility in Dashboard', 'pending', 2, 'gate-2', 'Brian Rogers', 'Genesis_Command.md §3.9', NULL, NULL);

-- Level B Subtasks for Task 2.8
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('28888888-8888-8888-8888-888888888889', '28888888-8888-8888-8888-888888888888', 'Verify that tasks 2.1 through 2.7 appear in GENESIS_DASHBOARD.html', 'pending', 'B', 'Brian Rogers'),
('28888888-8888-8888-8888-88888888888a', '28888888-8888-8888-8888-888888888888', 'Ensure source, gate, and phase are rendered per task', 'pending', 'B', 'Brian Rogers'),
('28888888-8888-8888-8888-88888888888b', '28888888-8888-8888-8888-888888888888', 'Confirm dashboard honors task icons and nested subtasks', 'pending', 'B', 'Brian Rogers');

-- Level D Test & Validate for Task 2.8
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('28888888-8888-8888-8888-88888888888c', '28888888-8888-8888-8888-888888888888', 'Test visual rendering of all Phase 2 tasks in dashboard', 'pending', 'D', 'Brian Rogers'),
('28888888-8888-8888-8888-88888888888d', '28888888-8888-8888-8888-888888888888', 'Validate dashboard traceability to POAM and SSoT structure', 'pending', 'D', 'Brian Rogers');

-- =============================================================================
-- GATE 3: ENHANCED VALIDATION (PENDING)
-- =============================================================================

-- Task 3.1: Comprehensive Validation Framework
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('31111111-1111-1111-1111-111111111111', 'Comprehensive Validation Framework', 'pending', 3, 'gate-3', 'AI Team', 'Genesis_Command.md §7.1, Enhanced Validation Requirements', NULL, NULL);

-- Level B Subtasks for Task 3.1
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('31111111-1111-1111-1111-111111111112', '31111111-1111-1111-1111-111111111111', 'Enhanced Validation Procedure Development', 'pending', 'B', 'AI Team'),
('31111111-1111-1111-1111-111111111113', '31111111-1111-1111-1111-111111111111', 'Template Validation Framework Enhancement', 'pending', 'B', 'AI Team'),
('31111111-1111-1111-1111-111111111114', '31111111-1111-1111-1111-111111111111', 'Automated Compliance and Audit Validation', 'pending', 'B', 'AI Team');

-- Level C Subtasks for Task 3.1
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('31111111-1111-1111-1111-111111111115', '31111111-1111-1111-1111-111111111112', 'Create Enhanced Template Validation Procedures', 'pending', 'C', 'AI Team'),
('31111111-1111-1111-1111-111111111116', '31111111-1111-1111-1111-111111111112', 'Develop Comprehensive System Integration Tests', 'pending', 'C', 'AI Team'),
('31111111-1111-1111-1111-111111111117', '31111111-1111-1111-1111-111111111113', 'Create Semantic Content Validation Scripts', 'pending', 'C', 'AI Team'),
('31111111-1111-1111-1111-111111111118', '31111111-1111-1111-1111-111111111113', 'Develop External Dependency Compliance Validation', 'pending', 'C', 'AI Team');

-- Level D Test & Validate for Task 3.1
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('31111111-1111-1111-1111-111111111119', '31111111-1111-1111-1111-111111111111', 'Test Comprehensive Validation Framework', 'pending', 'D', 'AI Team'),
('31111111-1111-1111-1111-11111111111a', '31111111-1111-1111-1111-111111111111', 'Validate Enhanced Testing Procedures and Automation', 'pending', 'D', 'AI Team');

-- Task 3.2: Enhanced Dry Run Preparation with Gap Closure
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('32222222-2222-2222-2222-222222222222', 'Enhanced Dry Run Preparation with Gap Closure', 'pending', 3, 'gate-3', 'AI Team', 'Genesis_Command.md §7.1, Comprehensive Testing Requirements', NULL, NULL);

-- Level B Subtasks for Task 3.2
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('32222222-2222-2222-2222-222222222223', '32222222-2222-2222-2222-222222222222', 'Create Enhanced Validation Scripts Requirements', 'pending', 'B', 'AI Team'),
('32222222-2222-2222-2222-222222222224', '32222222-2222-2222-2222-222222222222', 'Create Comprehensive DryRun Criteria', 'pending', 'B', 'AI Team'),
('32222222-2222-2222-2222-222222222225', '32222222-2222-2222-2222-222222222222', 'Develop Mock Project Testing Framework', 'pending', 'B', 'AI Team');

-- Level C Subtasks for Task 3.2
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('32222222-2222-2222-2222-222222222226', '32222222-2222-2222-2222-222222222223', 'Develop Comprehensive Dry Run Test Scenarios', 'pending', 'C', 'AI Team'),
('32222222-2222-2222-2222-222222222227', '32222222-2222-2222-2222-222222222224', 'Create Enhanced Validation Success Criteria', 'pending', 'C', 'AI Team'),
('32222222-2222-2222-2222-222222222228', '32222222-2222-2222-2222-222222222225', 'Design Mock Project Testing Procedures', 'pending', 'C', 'AI Team');

-- Level D Test & Validate for Task 3.2
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('32222222-2222-2222-2222-222222222229', '32222222-2222-2222-2222-222222222222', 'Test Enhanced Dry Run Procedures', 'pending', 'D', 'AI Team'),
('32222222-2222-2222-2222-22222222222a', '32222222-2222-2222-2222-222222222222', 'Validate Comprehensive Dry Run Criteria and Mock Project Testing', 'pending', 'D', 'AI Team');

-- =============================================================================
-- GATE 4: RELEASE & LIFECYCLE TRANSITION (PENDING)
-- =============================================================================

-- Task 4.1: Comprehensive System Dry Run
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('41111111-1111-1111-1111-111111111111', 'Comprehensive System Dry Run', 'pending', 4, 'gate-4', 'Brian Rogers', 'Genesis_Command.md §7.1, Enhanced Testing Requirements', NULL, NULL);

-- Level B Subtasks for Task 4.1
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('41111111-1111-1111-1111-111111111112', '41111111-1111-1111-1111-111111111111', 'Full System Test Execution with Enhanced Validation', 'pending', 'B', 'Brian Rogers'),
('41111111-1111-1111-1111-111111111113', '41111111-1111-1111-1111-111111111111', 'Defect Resolution & Comprehensive Retest', 'pending', 'B', 'Brian Rogers');

-- Level C Subtasks for Task 4.1
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('41111111-1111-1111-1111-111111111114', '41111111-1111-1111-1111-111111111112', 'Execute Comprehensive End-to-End System Validation', 'pending', 'C', 'Brian Rogers'),
('41111111-1111-1111-1111-111111111115', '41111111-1111-1111-1111-111111111113', 'Resolve Critical Issues and Perform Enhanced Retest', 'pending', 'C', 'Brian Rogers'),
('41111111-1111-1111-1111-111111111116', '41111111-1111-1111-1111-111111111113', 'Validate Mock Project Independence and Functionality', 'pending', 'C', 'Brian Rogers');

-- Level D Test & Validate for Task 4.1
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('41111111-1111-1111-1111-111111111117', '41111111-1111-1111-1111-111111111111', 'Test Comprehensive System Dry Run Process', 'pending', 'D', 'Brian Rogers'),
('41111111-1111-1111-1111-111111111118', '41111111-1111-1111-1111-111111111111', 'Validate Enhanced System Readiness and Independence', 'pending', 'D', 'Brian Rogers');

-- Task 4.2: Enhanced Catalyst Framework Finalization & Lifecycle Activation
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('42222222-2222-2222-2222-222222222222', 'Enhanced Catalyst Framework Finalization & Lifecycle Activation', 'pending', 4, 'gate-4', 'Brian Rogers', 'Genesis_Command.md §7.1, §9.17, Enhanced Lifecycle Requirements', NULL, NULL);

-- Level B Subtasks for Task 4.2
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('42222222-2222-2222-2222-222222222223', '42222222-2222-2222-2222-222222222222', 'Comprehensive Framework Documentation Completion', 'pending', 'B', 'Brian Rogers'),
('42222222-2222-2222-2222-222222222224', '42222222-2222-2222-2222-222222222222', 'Enhanced Lifecycle Plan Extraction & Approval', 'pending', 'B', 'Brian Rogers'),
('42222222-2222-2222-2222-222222222225', '42222222-2222-2222-2222-222222222222', 'Comprehensive Operational Transition Preparation', 'pending', 'B', 'Brian Rogers'),
('42222222-2222-2222-2222-222222222226', '42222222-2222-2222-2222-222222222222', 'Enhanced Release Preparation', 'pending', 'B', 'Brian Rogers');

-- Level C Subtasks for Task 4.2
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('42222222-2222-2222-2222-222222222227', '42222222-2222-2222-2222-222222222224', 'Extract and Enhance Genesis_LifecycleManagement.md from POAM', 'pending', 'C', 'Brian Rogers'),
('42222222-2222-2222-2222-222222222228', '42222222-2222-2222-2222-222222222224', 'Submit Comprehensive Lifecycle Plan for Brian Rogers Approval', 'pending', 'C', 'Brian Rogers'),
('42222222-2222-2222-2222-222222222229', '42222222-2222-2222-2222-222222222225', 'Assign and Train Operational Owner with Enhanced Procedures', 'pending', 'C', 'Brian Rogers'),
('42222222-2222-2222-2222-22222222222a', '42222222-2222-2222-2222-222222222225', 'Deploy and Test Enhanced Operational Dashboard', 'pending', 'C', 'Brian Rogers'),
('42222222-2222-2222-2222-22222222222b', '42222222-2222-2222-2222-222222222225', 'Configure Comprehensive Real-time Monitoring Systems', 'pending', 'C', 'Brian Rogers'),
('42222222-2222-2222-2222-22222222222c', '42222222-2222-2222-2222-222222222226', 'Create Enhanced Framework Release Package', 'pending', 'C', 'Brian Rogers'),
('42222222-2222-2222-2222-22222222222d', '42222222-2222-2222-2222-222222222226', 'Validate Comprehensive Framework Documentation Completeness', 'pending', 'C', 'Brian Rogers');

-- Level D Test & Validate for Task 4.2
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('42222222-2222-2222-2222-22222222222e', '42222222-2222-2222-2222-222222222222', 'Test Comprehensive Lifecycle Plan and Operational Readiness', 'pending', 'D', 'Brian Rogers'),
('42222222-2222-2222-2222-22222222222f', '42222222-2222-2222-2222-222222222222', 'Validate Enhanced Framework Release Package and Documentation', 'pending', 'D', 'Brian Rogers');

-- Task 4.3: Comprehensive Genesis-to-Lifecycle Transition & Project Archival
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('43333333-3333-3333-3333-333333333333', 'Comprehensive Genesis-to-Lifecycle Transition & Project Archival', 'pending', 4, 'gate-4', 'Brian Rogers', 'Genesis_Command.md §9.17, Enhanced Transition Requirements', NULL, NULL);

-- Level B Subtasks for Task 4.3
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('43333333-3333-3333-3333-333333333334', '43333333-3333-3333-3333-333333333333', 'Comprehensive Operational Transition Execution', 'pending', 'B', 'Brian Rogers'),
('43333333-3333-3333-3333-333333333335', '43333333-3333-3333-3333-333333333333', 'Enhanced POAM & Build Artifact Archival', 'pending', 'B', 'Brian Rogers'),
('43333333-3333-3333-3333-333333333336', '43333333-3333-3333-3333-333333333333', 'Comprehensive Operational Authority Transfer', 'pending', 'B', 'Brian Rogers');

-- Level C Subtasks for Task 4.3
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('43333333-3333-3333-3333-333333333337', '43333333-3333-3333-3333-333333333334', 'Activate Enhanced Operational Lifecycle Dashboard', 'pending', 'C', 'Brian Rogers'),
('43333333-3333-3333-3333-333333333338', '43333333-3333-3333-3333-333333333335', 'Archive Genesis POAM Dashboard with Enhanced Read-Only Controls', 'pending', 'C', 'Brian Rogers'),
('43333333-3333-3333-3333-333333333339', '43333333-3333-3333-3333-333333333335', 'Mark Genesis_Command.md as FINAL with Access Protection', 'pending', 'C', 'Brian Rogers'),
('43333333-3333-3333-3333-33333333333a', '43333333-3333-3333-3333-333333333336', 'Transfer Supabase Task Ownership to Enhanced Lifecycle Tables', 'pending', 'C', 'Brian Rogers'),
('43333333-3333-3333-3333-33333333333b', '43333333-3333-3333-3333-333333333336', 'Execute Comprehensive Operational Readiness Test Scenarios', 'pending', 'C', 'Brian Rogers'),
('43333333-3333-3333-3333-33333333333c', '43333333-3333-3333-3333-333333333336', 'Confirm Enhanced Operational Owner Authority Transfer', 'pending', 'C', 'Brian Rogers'),
('43333333-3333-3333-3333-33333333333d', '43333333-3333-3333-3333-333333333336', 'Validate Emergency Procedures and Enhanced Contact Systems', 'pending', 'C', 'Brian Rogers');

-- Level D Test & Validate for Task 4.3
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('43333333-3333-3333-3333-33333333333e', '43333333-3333-3333-3333-333333333333', 'Test Complete Enhanced Operational Transition', 'pending', 'D', 'Brian Rogers'),
('43333333-3333-3333-3333-33333333333f', '43333333-3333-3333-3333-333333333333', 'Validate Comprehensive Archive Process and Access Controls', 'pending', 'D', 'Brian Rogers');

-- Task 4.4: Enhanced Post-Transition Validation & Project Closure
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('44444444-4444-4444-4444-444444444444', 'Enhanced Post-Transition Validation & Project Closure', 'pending', 4, 'gate-4', 'Brian Rogers', 'Genesis_Command.md §9.17, Comprehensive Closure Requirements', NULL, NULL);

-- Level B Subtasks for Task 4.4
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('44444444-4444-4444-4444-444444444445', '44444444-4444-4444-4444-444444444444', 'Comprehensive Operational System Validation', 'pending', 'B', 'Brian Rogers'),
('44444444-4444-4444-4444-444444444446', '44444444-4444-4444-4444-444444444444', 'Enhanced Framework Independence Validation', 'pending', 'B', 'Brian Rogers'),
('44444444-4444-4444-4444-444444444447', '44444444-4444-4444-4444-444444444444', 'Comprehensive Project Closure & Lessons Learned', 'pending', 'B', 'Brian Rogers');

-- Level C Subtasks for Task 4.4
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('44444444-4444-4444-4444-444444444448', '44444444-4444-4444-4444-444444444445', 'Execute Comprehensive End-to-End Operational Validation Test', 'pending', 'C', 'Brian Rogers'),
('44444444-4444-4444-4444-444444444449', '44444444-4444-4444-4444-444444444446', 'Test Enhanced Framework Independence with Mock Project', 'pending', 'C', 'Brian Rogers'),
('44444444-4444-4444-4444-44444444444a', '44444444-4444-4444-4444-444444444445', 'Validate Operational Dashboard Real-Time Data and Performance', 'pending', 'C', 'Brian Rogers'),
('44444444-4444-4444-4444-44444444444b', '44444444-4444-4444-4444-444444444447', 'Document Comprehensive Project Lessons Learned', 'pending', 'C', 'Brian Rogers'),
('44444444-4444-4444-4444-44444444444c', '44444444-4444-4444-4444-444444444447', 'Create Enhanced Project Closure Report', 'pending', 'C', 'Brian Rogers'),
('44444444-4444-4444-4444-44444444444d', '44444444-4444-4444-4444-444444444447', 'Obtain Final Brian Rogers Sign-Off with Comprehensive Validation', 'pending', 'C', 'Brian Rogers'),
('44444444-4444-4444-4444-44444444444e', '44444444-4444-4444-4444-444444444446', 'Validate Template Creation Framework and Best Practices', 'pending', 'C', 'Brian Rogers'),
('44444444-4444-4444-4444-44444444444f', '44444444-4444-4444-4444-444444444446', 'Test Framework Adoption Procedures and Training Materials', 'pending', 'C', 'Brian Rogers');

-- Level D Test & Validate for Task 4.4
INSERT INTO subtasks (id, parent_id, description, status, level, owner) VALUES
('44444444-4444-4444-4444-444444444450', '44444444-4444-4444-4444-444444444444', 'Test Complete Enhanced System Independence', 'pending', 'D', 'Brian Rogers'),
('44444444-4444-4444-4444-444444444451', '44444444-4444-4444-4444-444444444444', 'Validate Comprehensive Project Closure Completeness', 'pending', 'D', 'Brian Rogers'),
('44444444-4444-4444-4444-444444444452', '44444444-4444-4444-4444-444444444444', 'Test Framework Adoption Success and Sustainability', 'pending', 'D', 'Brian Rogers');

-- =============================================================================
-- INFRASTRUCTURE ENABLEMENT TASKS (PHASE 3)
-- =============================================================================

-- Infrastructure tasks from the separate Phase 3 section
INSERT INTO tasks (id, description, status, phase_id, gate_id, owner, source, start_date, end_date) VALUES
('a3100000-0000-0000-0000-000000000001', 'Create template_tasks table', 'done', 3, 'gate-3', 'Brian Rogers', 'Genesis_Command.md §3.9', '2025-01-20', '2025-01-20'),
('a3100000-0000-0000-0000-000000000002', 'Insert POAM seed data into template_tasks', 'done', 3, 'gate-3', 'Brian Rogers', 'Genesis_Command.md §3.9', '2025-01-20', '2025-01-20'),
('a3100000-0000-0000-0000-000000000003', 'Update Genesis Dashboard HTML', 'done', 3, 'gate-3', 'Brian Rogers', 'Genesis_Command.md §3.9', '2025-01-21', '2025-01-21'),
('a3100000-0000-0000-0000-000000000004', 'Create infra_tasks table in Supabase', 'pending', 3, 'gate-3', 'Brian Rogers', 'Genesis_Command.md §3.9', NULL, NULL),
('a3100000-0000-0000-0000-000000000005', 'Insert seed records into infra_tasks', 'pending', 3, 'gate-3', 'Brian Rogers', 'Genesis_Command.md §3.9', NULL, NULL),
('a3100000-0000-0000-0000-000000000006', 'Display infra tasks in dashboard', 'pending', 3, 'gate-3', 'Brian Rogers', 'Genesis_Command.md §3.9', NULL, NULL),
('a3100000-0000-0000-0000-000000000007', 'Add infra task governance to SSoT', 'pending', 3, 'gate-3', 'Brian Rogers', 'Genesis_Command.md §3.9', NULL, NULL),
('a3100000-0000-0000-0000-000000000008', 'Add infra activity log entries', 'pending', 3, 'gate-3', 'Brian Rogers', 'Genesis_Command.md §3.9', NULL, NULL);

-- =============================================================================
-- DASHBOARD SYNC STATUS TRACKING
-- =============================================================================

-- Create dashboard sync status record
INSERT INTO dashboard_sync_status (project_code, last_synced_at, status, sync_source) VALUES
('GENESIS', NOW(), 'success', 'Genesis_POAM.md v2.0 - Enhanced Template Creation Framework');

-- =============================================================================
-- END OF SYNC SCRIPT
-- =============================================================================

-- Summary:
-- - 200+ tasks and subtasks synchronized
-- - All hierarchical relationships established
-- - Status mapping completed (✅→done, 🟡→in-progress, ⏸️→pending)
-- - UUIDs generated for all items
-- - Complete metadata included (owner, source, phase_id, gate_id)
-- - Dashboard sync status updated

-- Next Steps:
-- 1. Run this script on local Docker Supabase for testing
-- 2. Verify dashboard displays all tasks correctly
-- 3. Run on cloud Supabase for production deployment
-- 4. Update dashboard connection string to use cloud Supabase