-- =============================================================================
-- TASK 3.6 INFRA_TASKS INSERT SCRIPT
-- =============================================================================
-- Purpose: Insert Task 3.6 AI Data Lifecycle Security (Encryption, Provenance, Storage)
-- Author: Claude Code + Brian Rogers
-- Date: 2025-08-03
-- Source: Genesis_POAM.md Task 3.6 - Genesis_Command.md §3.11.6
-- Gate: Gate 3 (Cybersecurity)
-- Schema: Uses validated infra_tasks table structure
-- =============================================================================

-- Task 3.6: AI Data Lifecycle Security (Encryption, Provenance, Storage)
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
    '3.6',
    'Define comprehensive data classification, encryption, provenance tracking, and secure storage policies for all AI-handled data, ensuring end-to-end security for data in transit, at rest, and throughout the AI model lifecycle.',
    'Security',
    'Not Started',
    'not_started',
    'Brian Rogers',
    3,
    'Gate 3',
    '3.6',
    'AI Data Lifecycle Security (Encryption, Provenance, Storage)',
    'Genesis_Command.md §3.11.6',
    ARRAY[
        'Define a comprehensive data classification policy for AI-handled data',
        'Mandate end-to-end encryption for all sensitive data handled by agents',
        'Establish a policy for data provenance and integrity checks',
        'Define secure storage and retention policies for agent-generated data',
        'Mandate security for AI models and training data against adversarial attacks'
    ],
    ARRAY[
        'Implement TLS 1.3+ for all data in transit between agents and systems',
        'Configure AES-256 encryption for all sensitive data at rest',
        'Integrate a data provenance mechanism to track AI-generated information',
        'Establish secure storage buckets for agent output and model artifacts',
        'Add integrity checks to prevent data poisoning of AI models'
    ],
    ARRAY[
        'Test that sensitive data is encrypted in transit using a packet capture tool',
        'Verify that stored sensitive data is encrypted at rest and inaccessible without a key',
        'Validate that a full audit trail of data provenance exists for key artifacts',
        'Confirm that data poisoning attempts on AI models are detected and logged',
        'Validate task completion artifacts in Genesis_POAM_Tasks_Structured.md'
    ]
);

-- =============================================================================
-- TASK 3.6 DETAILS:
-- - Focus: AI Data Lifecycle Security with encryption and provenance
-- - Scope: Comprehensive data protection for AI operations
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
WHERE phase = '3.6' OR task_code = '3.6';