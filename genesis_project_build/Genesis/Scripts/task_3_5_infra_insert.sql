-- =============================================================================
-- TASK 3.5 INFRA_TASKS INSERT SCRIPT
-- =============================================================================
-- Purpose: Insert Task 3.5 AI Agent Security Framework: Input Validation, Role Isolation
-- Author: Claude Code + Brian Rogers
-- Date: 2025-08-03
-- Source: Genesis_POAM.md Task 3.5 - Genesis_Command.md §3.11.5
-- Gate: Gate 3 (Cybersecurity)
-- Schema: Uses validated infra_tasks table structure
-- =============================================================================

-- Task 3.5: AI Agent Security Framework: Input Validation, Role Isolation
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
    '3.5',
    'Define comprehensive framework for securing AI agent interactions through strict input validation, output sanitization, sandboxed execution, least privilege access, and human-in-the-loop protocols for high-privilege actions.',
    'Security',
    'Not Started',
    'not_started',
    'Brian Rogers',
    3,
    'Gate 3',
    '3.5',
    'AI Agent Security Framework: Input Validation, Role Isolation',
    'Genesis_Command.md §3.11.5',
    ARRAY[
        'Define a comprehensive framework for securing AI agent interactions',
        'Mandate strict input validation and output sanitization for all agent-facing APIs',
        'Define policy for sandboxed execution of AI agents',
        'Establish the "principle of least privilege" as the default for all agent access',
        'Define the protocol for agent-initiated high-privilege actions (human-in-the-loop)'
    ],
    ARRAY[
        'Create and implement input validation schemas for all agent prompts',
        'Build output sanitization functions to prevent data leakage from agent responses',
        'Configure sandboxed environments for each distinct AI agent type',
        'Implement Supabase RLS policies to enforce least privilege on agent data access',
        'Add preflight checks to high-privilege functions to require human confirmation'
    ],
    ARRAY[
        'Simulate prompt injection attacks and confirm validation schema blocks them',
        'Test output sanitization to verify sensitive data is redacted from responses',
        'Validate agent isolation by attempting lateral movement from one sandbox to another',
        'Confirm Supabase RLS policies deny unauthorized data access to agents',
        'Validate that high-privilege actions are logged and require a human approval artifact'
    ]
);

-- =============================================================================
-- TASK 3.5 DETAILS:
-- - Focus: AI Agent Security Framework with input/output validation
-- - Scope: Comprehensive agent interaction security controls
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
WHERE phase = '3.5' OR task_code = '3.5';