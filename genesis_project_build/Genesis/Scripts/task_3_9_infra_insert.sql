-- =============================================================================
-- TASK 3.9 INFRA_TASKS INSERT SCRIPT
-- =============================================================================
-- Purpose: Insert Task 3.9 Dashboard & Validation Tasks
-- Author: Claude Code + Brian Rogers
-- Date: 2025-08-03
-- Source: Genesis_POAM.md Task 3.9 - Genesis_Command.md §3.11.9
-- Gate: Gate 4 (Release & Lifecycle Transition)
-- Schema: Uses validated infra_tasks table structure
-- =============================================================================

-- Task 3.9: Dashboard & Validation Tasks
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
    '3.9',
    'Define comprehensive security metrics and KPI framework with real-time dashboarding, formal tabletop exercises, continuous vulnerability management, and validation protocols to ensure measurable security effectiveness and complete task artifact verification.',
    'Security',
    'Not Started',
    'not_started',
    'Brian Rogers',
    3,
    'Gate 4',
    '3.9',
    'Dashboard & Validation Tasks',
    'Genesis_Command.md §3.11.9',
    ARRAY[
        'Define key security metrics (KPIs) to measure the effectiveness of controls',
        'Mandate real-time dashboarding for security posture and alerts',
        'Establish a formal protocol for tabletop exercises and red teaming',
        'Define a process for continuous vulnerability scanning and management',
        'Mandate validation of all task completion artifacts'
    ],
    ARRAY[
        'Implement a centralized dashboard to display security metrics and alerts',
        'Configure alerts for key performance indicators (KPIs) and deviations from baseline',
        'Conduct a tabletop exercise to test the AI incident response playbooks',
        'Set up a recurring schedule for automated vulnerability scanning of all systems',
        'Create a validation script to verify task completion artifacts'
    ],
    ARRAY[
        'Confirm the dashboard accurately reflects the real-time security posture',
        'Simulate an alert condition and verify it appears on the dashboard',
        'Evaluate the effectiveness of the AI incident response playbook during the tabletop exercise',
        'Verify that the vulnerability scanner correctly identifies a known vulnerability',
        'Confirm that the validation script successfully verifies task completion artifacts'
    ]
);

-- =============================================================================
-- TASK 3.9 DETAILS:
-- - Focus: Security Dashboard and Validation Framework
-- - Scope: KPI metrics, real-time dashboarding, tabletop exercises, vulnerability management
-- - Owner: Brian Rogers (per POAM governance authority)
-- - Status: Not Started (ready for implementation)
-- - Category: Security (security operations and validation)
-- - Gate: Gate 4 (Release & Lifecycle Transition phase)
-- - Subtasks: 5 Level B + 5 Level C + 5 Level D = 15 total validation controls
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
WHERE phase = '3.9' OR task_code = '3.9';