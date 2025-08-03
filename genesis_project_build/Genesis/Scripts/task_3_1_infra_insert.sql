-- =============================================================================
-- TASK 3.1 INFRA_TASKS INSERT SCRIPT
-- =============================================================================
-- Purpose: Insert Task 3.1 Army of One Model & CIS Baseline Adoption subtasks
-- Author: Claude Code + Brian Rogers
-- Date: 2025-07-31
-- Source: Genesis_POAM.md Task 3.1 - Genesis_Command.md §3.11.1
-- Gate: Gate 3 (Cybersecurity)
-- =============================================================================

-- Task 3.1: Army of One Model, Agent Role Separation & CIS Baseline Adoption
-- Level B Strategic Subtasks
INSERT INTO infra_tasks (id, task, status, phase, gate, source, owner, parent_id, task_type) VALUES
('31b1', 'Define the "Army of One" Solo-Operator + AI Agent threat model', 'not-started', 3, 'Gate 3', 'Genesis_Command.md §3.11.1', 'Brian Rogers', NULL, 'cybersecurity'),
('31b2', 'Adopt CIS Controls IG1 baseline across local + agent surfaces', 'not-started', 3, 'Gate 3', 'Genesis_Command.md §3.11.1', 'Brian Rogers', NULL, 'cybersecurity'),
('31b3', 'Document agent role separation policy and permissions', 'not-started', 3, 'Gate 3', 'Genesis_Command.md §3.11.1', 'Brian Rogers', NULL, 'cybersecurity'),
('31b4', 'Define fallback control workflows (human override, kill switch)', 'not-started', 3, 'Gate 3', 'Genesis_Command.md §3.11.1', 'Brian Rogers', NULL, 'cybersecurity'),
('31b5', 'Establish minimal viable security envelope for initial deployments', 'not-started', 3, 'Gate 3', 'Genesis_Command.md §3.11.1', 'Brian Rogers', NULL, 'cybersecurity');

-- Level C Implementation Subtasks
INSERT INTO infra_tasks (id, task, status, phase, gate, source, owner, parent_id, task_type) VALUES
('31c1', 'Create a written agent role matrix with access privileges', 'not-started', 3, 'Gate 3', 'Genesis_Command.md §3.11.1', 'Brian Rogers', '31b3', 'cybersecurity'),
('31c2', 'Draft security policy for agent-initiated API calls', 'not-started', 3, 'Gate 3', 'Genesis_Command.md §3.11.1', 'Brian Rogers', '31b3', 'cybersecurity'),
('31c3', 'Define home-lab/field deployment firewall rules (CIS-compliant)', 'not-started', 3, 'Gate 3', 'Genesis_Command.md §3.11.1', 'Brian Rogers', '31b2', 'cybersecurity'),
('31c4', 'Draft Solo Admin credential management SOP', 'not-started', 3, 'Gate 3', 'Genesis_Command.md §3.11.1', 'Brian Rogers', '31b1', 'cybersecurity'),
('31c5', 'Insert threat model summary into Genesis_RiskRegister.md', 'not-started', 3, 'Gate 3', 'Genesis_Command.md §3.11.1', 'Brian Rogers', '31b1', 'cybersecurity'),
('31c6', 'Enforce human-only access to lifecycle and governance functions', 'not-started', 3, 'Gate 3', 'Genesis_Command.md §3.11.1', 'Brian Rogers', '31b4', 'cybersecurity');

-- Level D Test & Validate Subtasks
INSERT INTO infra_tasks (id, task, status, phase, gate, source, owner, parent_id, task_type) VALUES
('31d1', 'Simulate privilege escalation by agent → block + log', 'not-started', 3, 'Gate 3', 'Genesis_Command.md §3.11.1', 'Brian Rogers', '31b3', 'cybersecurity-test'),
('31d2', 'Validate firewall config blocks all inbound except whitelisted ports', 'not-started', 3, 'Gate 3', 'Genesis_Command.md §3.11.1', 'Brian Rogers', '31c3', 'cybersecurity-test'),
('31d3', 'Verify agent role boundaries via attempted lateral movement tests', 'not-started', 3, 'Gate 3', 'Genesis_Command.md §3.11.1', 'Brian Rogers', '31c1', 'cybersecurity-test'),
('31d4', 'Confirm governance operations are denied to non-human agents', 'not-started', 3, 'Gate 3', 'Genesis_Command.md §3.11.1', 'Brian Rogers', '31c6', 'cybersecurity-test'),
('31d5', 'Validate all tasks log events into Supabase audit_logs', 'not-started', 3, 'Gate 3', 'Genesis_Command.md §3.11.1', 'Brian Rogers', NULL, 'cybersecurity-test');

-- =============================================================================
-- EXECUTION NOTES:
-- - All subtasks reference Genesis_Command.md §3.11.1 as source
-- - Phase 3, Gate 3 alignment per cybersecurity governance framework
-- - parent_id links Level C and D tasks to their Level B strategic parents
-- - task_type differentiates cybersecurity implementation from testing
-- - Status 'not-started' reflects current POAM status (🔲)
-- =============================================================================