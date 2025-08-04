-- =============================================================================
-- TASK 3.10 INFRA_TASKS INSERT SCRIPT
-- =============================================================================
-- Purpose: Insert Task 3.10 Release & Continuous Improvement Tasks
-- Author: Claude Code + Brian Rogers
-- Date: 2025-08-03
-- Source: Genesis_POAM.md Task 3.10 - Genesis_Command.md §3.11.10
-- Gate: Gate 4 (Release & Lifecycle Transition)
-- Schema: Uses validated infra_tasks table structure
-- =============================================================================

-- Task 3.10: Release & Continuous Improvement Tasks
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
    '3.10',
    'Define comprehensive deployment pipeline security integration, continuous incident response refinement, formal security posture review cadence, post-incident analysis processes, and adaptive security control evolution to ensure sustained security effectiveness and continuous improvement.',
    'Security',
    'Not Started',
    'not_started',
    'Brian Rogers',
    3,
    'Gate 4',
    '3.10',
    'Release & Continuous Improvement Tasks',
    'Genesis_Command.md §3.11.10',
    ARRAY[
        'Define a policy for integrating security into the deployment pipeline',
        'Mandate the continuous refinement of the AI-specific incident response plan',
        'Establish a formal cadence for reviewing the overall security posture and POAM',
        'Define a process for conducting post-incident analysis and lessons learned',
        'Mandate the continuous adaptation of security controls based on new threats'
    ],
    ARRAY[
        'Integrate automated security checks as mandatory gates in the CI/CD pipeline',
        'Develop and refine AI-specific incident response playbooks',
        'Establish a quarterly review cycle for the overall security posture and POAM',
        'Conduct a post-incident analysis after any security event or tabletop exercise',
        'Update security controls based on new threat intelligence or lessons learned'
    ],
    ARRAY[
        'Confirm that the CI/CD pipeline fails if security checks are not passed',
        'Validate that the incident response playbooks are effective and up-to-date',
        'Verify that the POAM is updated after each quarterly review',
        'Confirm that lessons learned from post-incident analyses are documented and addressed',
        'Validate task completion artifacts in Genesis_POAM_Tasks_Structured.md'
    ]
);

-- =============================================================================
-- TASK 3.10 DETAILS:
-- - Focus: Release Management and Continuous Security Improvement
-- - Scope: CI/CD security integration, incident response refinement, posture reviews
-- - Owner: Brian Rogers (per POAM governance authority)
-- - Status: Not Started (ready for implementation)
-- - Category: Security (continuous improvement and release management)
-- - Gate: Gate 4 (Release & Lifecycle Transition phase)
-- - Subtasks: 5 Level B + 5 Level C + 5 Level D = 15 total improvement controls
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
WHERE phase = '3.10' OR task_code = '3.10';