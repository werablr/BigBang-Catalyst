-- =============================================================================
-- TASK 3.7 INFRA_TASKS INSERT SCRIPT
-- =============================================================================
-- Purpose: Insert Task 3.7 AI Incident Monitoring & Real-Time Response Playbooks
-- Author: Claude Code + Brian Rogers
-- Date: 2025-08-03
-- Source: Genesis_POAM.md Task 3.7 - Genesis_Command.md §3.11.7
-- Gate: Gate 3 (Cybersecurity)
-- Schema: Uses validated infra_tasks table structure
-- =============================================================================

-- Task 3.7: AI Incident Monitoring & Real-Time Response Playbooks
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
    '3.7',
    'Define comprehensive monitoring strategy for AI agent behavior with real-time anomaly detection, incident response playbooks, and automated response triggers to ensure rapid containment and recovery from AI-related security incidents.',
    'Security',
    'Not Started',
    'not_started',
    'Brian Rogers',
    3,
    'Gate 3',
    '3.7',
    'AI Incident Monitoring & Real-Time Response Playbooks',
    'Genesis_Command.md §3.11.7',
    ARRAY[
        'Define a comprehensive monitoring strategy for AI agent behavior',
        'Mandate real-time anomaly detection for suspicious activity',
        'Establish a protocol for real-time response and recovery actions',
        'Define a formal process for creating and maintaining AI-specific incident playbooks',
        'Mandate rate limiting and resource throttling to prevent abuse'
    ],
    ARRAY[
        'Implement centralized logging for all agent interactions (input/output, tool use, etc.)',
        'Configure alerts for deviations from normal behavior (e.g., unusual resource consumption, failed prompts)',
        'Create an initial incident response playbook for prompt injection and data leakage',
        'Implement rate limiting on agent APIs and endpoints',
        'Add real-time response triggers (e.g., token revocation functions) to be called from the playbook'
    ],
    ARRAY[
        'Simulate an anomaly and confirm an alert is triggered in the monitoring system',
        'Conduct a tabletop exercise using the new AI incident playbook',
        'Validate that rate limiting effectively blocks a simulated brute-force or enumeration attack',
        'Confirm that real-time response functions work as expected when triggered',
        'Validate task completion artifacts in Genesis_POAM_Tasks_Structured.md'
    ]
);

-- =============================================================================
-- TASK 3.7 DETAILS:
-- - Focus: AI Incident Monitoring and Response Framework
-- - Scope: Comprehensive monitoring, anomaly detection, and automated response
-- - Owner: Brian Rogers (per POAM governance authority)
-- - Status: Not Started (ready for implementation)
-- - Category: Security (cybersecurity framework)
-- - Subtasks: 5 Level B + 5 Level C + 5 Level D = 15 total security controls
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
WHERE phase = '3.7' OR task_code = '3.7';