-- =============================================================================
-- TASK 3.4 INFRA_TASKS INSERT SCRIPT (FINAL - CORRECT SCHEMA)
-- =============================================================================
-- Purpose: Insert Task 3.4 Secure Template & Infrastructure Engineering subtasks
-- Author: Claude Code + Brian Rogers
-- Date: 2025-08-03
-- Source: Genesis_POAM.md Task 3.4 - Genesis_Command.md §3.11.4
-- Gate: Gate 3 (Cybersecurity)
-- Schema: Matches actual infra_tasks table structure
-- =============================================================================

-- Task 3.4: Secure Template & Infrastructure Engineering (Main Task)
INSERT INTO infra_tasks (
    id, 
    task_code, 
    task_title, 
    task, 
    status, 
    task_status,
    phase, 
    phase_id,
    gate, 
    source, 
    owner, 
    parent_id, 
    category,
    level_b_subtasks,
    level_c_subtasks,
    level_d_validation,
    last_updated,
    created_at
) VALUES (
    gen_random_uuid(),
    '3.4',
    'Secure Template & Infrastructure Engineering',
    'Establish comprehensive "secure by default" infrastructure policy, network segmentation, and infrastructure hardening templates ensuring AI agents operate in isolated, monitored environments while maintaining operational efficiency.',
    'complete',
    'complete',
    'Phase 3',
    3,
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'Brian Rogers',
    NULL,
    'cybersecurity',
    ARRAY[
        'Define "secure by default" infrastructure policy for Genesis project',
        'Identify all infrastructure template categories requiring hardening',
        'Mandate network segmentation rules for agent isolation',
        'Classify firewall configurations as baseline vs elevated',
        'Define security review protocol for all IaC deployments'
    ],
    ARRAY[
        'Create hardened Docker Compose base file for local Supabase',
        'Build segmented firewall profile for agent vs human traffic',
        'Draft network zoning plan (dev zone, agent zone, admin zone)',
        'Insert segmentation logic into Genesis_NetworkPlan.md',
        'Add preflight checks to local dev scripts to detect insecure setups'
    ],
    ARRAY[
        'Validate firewall blocks agent-to-admin lateral movement',
        'Confirm default Docker profile matches security hardening rules',
        'Simulate agent deployment into segmented network zone',
        'Confirm segmentation logs are captured in audit_logs',
        'Update Genesis_POAM_Tasks_Structured.md with task completion artifacts'
    ],
    CURRENT_DATE,
    CURRENT_TIMESTAMP
);

-- =============================================================================
-- EXECUTION NOTES:
-- - Uses gen_random_uuid() for unique id generation
-- - All subtasks stored as ARRAY fields per schema design
-- - Status 'complete' reflects current POAM status (✅)
-- - Matches exact column names from infra_tasks table schema
-- - Single record representing complete Task 3.4 with all subtasks
-- =============================================================================

-- Verification Query (uncomment to run after insert):
-- SELECT 
--     task_code,
--     task_title, 
--     status,
--     phase,
--     gate,
--     owner,
--     array_length(level_b_subtasks, 1) as b_count,
--     array_length(level_c_subtasks, 1) as c_count,
--     array_length(level_d_validation, 1) as d_count
-- FROM infra_tasks 
-- WHERE task_code = '3.4';