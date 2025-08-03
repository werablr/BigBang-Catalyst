-- =============================================================================
-- TASK 3.8 INFRA_TASKS INSERT SCRIPT
-- =============================================================================
-- Purpose: Insert Task 3.8 Cryptographic Identity & Signed Agent Ops (MCP, Inter-Agent ACL)
-- Author: Claude Code + Brian Rogers
-- Date: 2025-08-03
-- Source: Genesis_POAM.md Task 3.8 - Genesis_Command.md §3.11.8
-- Gate: Gate 3 (Cybersecurity)
-- Schema: Uses validated infra_tasks table structure
-- =============================================================================

-- Task 3.8: Cryptographic Identity & Signed Agent Ops (MCP, Inter-Agent ACL)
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
    '3.8',
    'Define comprehensive cryptographic identity framework for AI agents with unique machine identities, signed operations, Model Context Protocol (MCP) standardization, and Inter-Agent Access Control Lists to ensure authenticated, authorized, and auditable agent interactions.',
    'Security',
    'Not Started',
    'not_started',
    'Brian Rogers',
    3,
    'Gate 3',
    '3.8',
    'Cryptographic Identity & Signed Agent Ops (MCP, Inter-Agent ACL)',
    'Genesis_Command.md §3.11.8',
    ARRAY[
        'Define a policy for assigning unique machine identities to each AI agent',
        'Mandate cryptographic validation of all inter-agent requests and system interactions',
        'Establish the Model Context Protocol (MCP) as the standard for structured interactions',
        'Define an Inter-Agent Access Control List (ACL) to govern permissions',
        'Mandate tamper-proof logging of all cryptographically-signed actions'
    ],
    ARRAY[
        'Assign and manage unique machine identities (e.g., JWTs, API keys) for each agent',
        'Implement a signing mechanism for agent requests to validate their authenticity',
        'Integrate a tool or library to parse and validate MCP-compliant requests',
        'Create and enforce an ACL to specify which agents can interact with others',
        'Build a tamper-proof audit trail for cryptographically-signed actions'
    ],
    ARRAY[
        'Validate that a request from an unsigned or unauthorized agent is rejected',
        'Simulate a forged agent request and confirm it fails cryptographic validation',
        'Test that the ACL correctly blocks a non-authorized agent from accessing a specific resource',
        'Confirm that all cryptographically-signed actions are logged with full provenance',
        'Validate task completion artifacts in Genesis_POAM_Tasks_Structured.md'
    ]
);

-- =============================================================================
-- TASK 3.8 DETAILS:
-- - Focus: Cryptographic Identity and Signed Agent Operations
-- - Scope: Machine identities, MCP protocol, Inter-Agent ACL, tamper-proof logging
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
WHERE phase = '3.8' OR task_code = '3.8';