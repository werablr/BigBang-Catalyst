-- =============================================================================
-- TASK 3.4 INFRA_TASKS INSERT SCRIPT (CORRECTED)
-- =============================================================================
-- Purpose: Insert Task 3.4 Secure Template & Infrastructure Engineering subtasks
-- Author: Claude Code + Brian Rogers
-- Date: 2025-08-03
-- Source: Genesis_POAM.md Task 3.4 - Genesis_Command.md §3.11.4
-- Gate: Gate 3 (Cybersecurity)
-- =============================================================================

-- Task 3.4: Secure Template & Infrastructure Engineering
-- Main Task Entry
INSERT INTO infra_tasks (id, task, status, phase, gate, source, owner, parent_id, task_type) VALUES
('3.4', 'Secure Template & Infrastructure Engineering', 'complete', 3, 'Gate 3', 'Genesis_Command.md §3.11.4', 'Brian Rogers', NULL, 'cybersecurity');

-- Level B Strategic Subtasks
INSERT INTO infra_tasks (id, task, status, phase, gate, source, owner, parent_id, task_type) VALUES
('3.4-B1', 'Define "secure by default" infrastructure policy for Genesis project', 'complete', 3, 'Gate 3', 'Genesis_Command.md §3.11.4', 'Brian Rogers', '3.4', 'cybersecurity'),
('3.4-B2', 'Identify all infrastructure template categories requiring hardening', 'complete', 3, 'Gate 3', 'Genesis_Command.md §3.11.4', 'Brian Rogers', '3.4', 'cybersecurity'),
('3.4-B3', 'Mandate network segmentation rules for agent isolation', 'complete', 3, 'Gate 3', 'Genesis_Command.md §3.11.4', 'Brian Rogers', '3.4', 'cybersecurity'),
('3.4-B4', 'Classify firewall configurations as baseline vs elevated', 'complete', 3, 'Gate 3', 'Genesis_Command.md §3.11.4', 'Brian Rogers', '3.4', 'cybersecurity'),
('3.4-B5', 'Define security review protocol for all IaC deployments', 'complete', 3, 'Gate 3', 'Genesis_Command.md §3.11.4', 'Brian Rogers', '3.4', 'cybersecurity');

-- Level C Implementation Subtasks
INSERT INTO infra_tasks (id, task, status, phase, gate, source, owner, parent_id, task_type) VALUES
('3.4-C1', 'Create hardened Docker Compose base file for local Supabase', 'complete', 3, 'Gate 3', 'Genesis_Command.md §3.11.4', 'Brian Rogers', '3.4', 'cybersecurity'),
('3.4-C2', 'Build segmented firewall profile for agent vs human traffic', 'complete', 3, 'Gate 3', 'Genesis_Command.md §3.11.4', 'Brian Rogers', '3.4', 'cybersecurity'),
('3.4-C3', 'Draft network zoning plan (dev zone, agent zone, admin zone)', 'complete', 3, 'Gate 3', 'Genesis_Command.md §3.11.4', 'Brian Rogers', '3.4', 'cybersecurity'),
('3.4-C4', 'Insert segmentation logic into Genesis_NetworkPlan.md', 'complete', 3, 'Gate 3', 'Genesis_Command.md §3.11.4', 'Brian Rogers', '3.4', 'cybersecurity'),
('3.4-C5', 'Add preflight checks to local dev scripts to detect insecure setups', 'complete', 3, 'Gate 3', 'Genesis_Command.md §3.11.4', 'Brian Rogers', '3.4', 'cybersecurity');

-- Level D Test & Validate Subtasks
INSERT INTO infra_tasks (id, task, status, phase, gate, source, owner, parent_id, task_type) VALUES
('3.4-D1', 'Validate firewall blocks agent-to-admin lateral movement', 'complete', 3, 'Gate 3', 'Genesis_Command.md §3.11.4', 'Brian Rogers', '3.4', 'cybersecurity-test'),
('3.4-D2', 'Confirm default Docker profile matches security hardening rules', 'complete', 3, 'Gate 3', 'Genesis_Command.md §3.11.4', 'Brian Rogers', '3.4', 'cybersecurity-test'),
('3.4-D3', 'Simulate agent deployment into segmented network zone', 'complete', 3, 'Gate 3', 'Genesis_Command.md §3.11.4', 'Brian Rogers', '3.4', 'cybersecurity-test'),
('3.4-D4', 'Confirm segmentation logs are captured in audit_logs', 'complete', 3, 'Gate 3', 'Genesis_Command.md §3.11.4', 'Brian Rogers', '3.4', 'cybersecurity-test'),
('3.4-D5', 'Update Genesis_POAM_Tasks_Structured.md with task completion artifacts', 'complete', 3, 'Gate 3', 'Genesis_Command.md §3.11.4', 'Brian Rogers', '3.4', 'cybersecurity-test');

-- =============================================================================
-- EXECUTION NOTES:
-- - All subtasks reference Genesis_Command.md §3.11.4 as source
-- - Phase 3, Gate 3 alignment per cybersecurity governance framework
-- - parent_id links all subtasks to main task '3.4'
-- - task_type differentiates cybersecurity implementation from testing
-- - Status 'complete' reflects current POAM status (✅)
-- - Total: 16 infra_tasks entries (1 main + 5 Level B + 5 Level C + 5 Level D)
-- =============================================================================

-- Verification Query (uncomment to run after insert):
-- SELECT id, task, status, parent_id, task_type 
-- FROM infra_tasks 
-- WHERE id LIKE '3.4%' 
-- ORDER BY id;