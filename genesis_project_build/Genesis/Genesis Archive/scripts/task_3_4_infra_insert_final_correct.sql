-- =============================================================================
-- TASK 3.4 INFRA_TASKS INSERT SCRIPT (FINAL CORRECT VERSION)
-- =============================================================================
-- Purpose: Insert Task 3.4 Secure Template & Infrastructure Engineering
-- Author: Claude Code + Brian Rogers
-- Date: 2025-08-03
-- Source: Genesis_POAM.md Task 3.4 - Genesis_Command.md §3.11.4
-- Based on: Actual schema analysis and existing data patterns
-- =============================================================================

-- Task 3.4: Secure Template & Infrastructure Engineering
INSERT INTO infra_tasks (
    phase,
    task, 
    category,
    status,
    task_status,
    owner,
    phase_id,
    gate,
    task_code,
    task_title,
    source,
    level_b_subtasks,
    level_c_subtasks,
    level_d_validation
) VALUES (
    '3.4',
    'Establish comprehensive "secure by default" infrastructure policy, network segmentation, and infrastructure hardening templates ensuring AI agents operate in isolated, monitored environments while maintaining operational efficiency.',
    'Security',
    'Complete',
    'not_started',
    'Brian Rogers',
    3,
    'Gate 3',
    '3.4',
    'Secure Template & Infrastructure Engineering',
    'Genesis_Command.md §3.11.4',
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
    ]
);

-- =============================================================================
-- VALUES BASED ON ACTUAL DATA PATTERNS:
-- phase: '3.4' (used as primary identifier like existing '2.1.1' pattern)
-- status: 'Complete' (matches existing completed tasks)
-- task_status: 'not_started' (only value used in existing data)
-- category: 'Security' (follows existing 'AI/DB' pattern)
-- owner: 'Brian Rogers' (per POAM authority)
-- gate: 'Gate 3' (explicit gate reference)
-- =============================================================================

-- Verification Query:
SELECT 
    phase,
    task_title, 
    status,
    task_status,
    category,
    gate,
    owner,
    array_length(level_b_subtasks, 1) as b_subtasks_count,
    array_length(level_c_subtasks, 1) as c_subtasks_count,
    array_length(level_d_validation, 1) as d_validation_count,
    created_at
FROM infra_tasks 
WHERE phase = '3.4' OR task_code = '3.4';