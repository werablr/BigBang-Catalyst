-- Genesis Project: Task 3.4 Secure Template & Infrastructure Engineering
-- SQL Insert Script for infra_tasks Table
-- Source: Genesis_Command.md §3.11.4
-- Gate: Gate 3
-- Task Type: cybersecurity
-- Status: Complete
-- Generated: 2025-08-03

-- ===========================================================================
-- TASK 3.4 MAIN ENTRY
-- ===========================================================================

INSERT INTO infra_tasks (
    task_code, 
    title, 
    level, 
    status, 
    owner, 
    gate, 
    source, 
    task_type, 
    parent_id, 
    description,
    created_at,
    updated_at
) VALUES (
    '3.4',
    'Secure Template & Infrastructure Engineering',
    'A',
    'Complete',
    'Brian Rogers',
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'cybersecurity',
    NULL,
    'Comprehensive secure infrastructure engineering implementation with "secure by default" policies, network segmentation, and infrastructure hardening templates ensuring AI agents operate in isolated, monitored environments.',
    now(),
    now()
);

-- ===========================================================================
-- LEVEL B STRATEGIC SUBTASKS
-- ===========================================================================

INSERT INTO infra_tasks (
    task_code, 
    title, 
    level, 
    status, 
    owner, 
    gate, 
    source, 
    task_type, 
    parent_id, 
    description,
    created_at,
    updated_at
) VALUES 
(
    '3.4-B1',
    'Define "secure by default" infrastructure policy for Genesis project',
    'B',
    'Complete',
    'Brian Rogers',
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'cybersecurity',
    (SELECT id FROM infra_tasks WHERE task_code = '3.4'),
    'Comprehensive "secure by default" infrastructure policy framework ensuring insecure configurations are impossible by design. Implements Zero Trust Architecture, CIS Controls IG1 compliance, and multi-layered security controls.',
    now(),
    now()
),
(
    '3.4-B2',
    'Identify all infrastructure template categories requiring hardening',
    'B',
    'Complete',
    'Brian Rogers',
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'cybersecurity',
    (SELECT id FROM infra_tasks WHERE task_code = '3.4'),
    'Complete identification and hardening requirements for AI Agent Infrastructure, Database Infrastructure (Supabase), Development Environment, and CI/CD Pipeline Infrastructure with specific security controls.',
    now(),
    now()
),
(
    '3.4-B3',
    'Mandate network segmentation rules for agent isolation',
    'B',
    'Complete',
    'Brian Rogers',
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'cybersecurity',
    (SELECT id FROM infra_tasks WHERE task_code = '3.4'),
    'Complete network segmentation implementation with 5-zone architecture (Admin, Human, Agent, Data, DMZ) ensuring complete AI agent isolation with zero external internet access and no lateral movement capabilities.',
    now(),
    now()
),
(
    '3.4-B4',
    'Classify firewall configurations as baseline vs elevated',
    'B',
    'Complete',
    'Brian Rogers',
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'cybersecurity',
    (SELECT id FROM infra_tasks WHERE task_code = '3.4'),
    'Firewall configuration classification system with baseline configuration for all components and elevated configuration for maximum security (Admin Zone and AI Agents) including rate limiting and DDoS protection.',
    now(),
    now()
),
(
    '3.4-B5',
    'Define security review protocol for all IaC deployments',
    'B',
    'Complete',
    'Brian Rogers',
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'cybersecurity',
    (SELECT id FROM infra_tasks WHERE task_code = '3.4'),
    'Mandatory 3-phase security review protocol (Automated Scanning, Architecture Review, Governance Compliance) with 3-gate approval process and Brian Rogers mandatory approval for production deployments.',
    now(),
    now()
);

-- ===========================================================================
-- LEVEL C IMPLEMENTATION SUBTASKS
-- ===========================================================================

INSERT INTO infra_tasks (
    task_code, 
    title, 
    level, 
    status, 
    owner, 
    gate, 
    source, 
    task_type, 
    parent_id, 
    description,
    created_at,
    updated_at
) VALUES 
(
    '3.4-C1',
    'Create hardened Docker Compose base file for local Supabase',
    'C',
    'Complete',
    'Brian Rogers',
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'cybersecurity',
    (SELECT id FROM infra_tasks WHERE task_code = '3.4'),
    'Complete Supabase Docker Compose stack with 19+ security directives: read-only root filesystems, dropped capabilities, non-root execution, network segmentation, resource limits, secrets management, and comprehensive audit logging.',
    now(),
    now()
),
(
    '3.4-C2',
    'Build segmented firewall profile for agent vs human traffic',
    'C',
    'Complete',
    'Brian Rogers',
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'cybersecurity',
    (SELECT id FROM infra_tasks WHERE task_code = '3.4'),
    'Complete iptables implementation with zone-based rules ensuring Agent Zone complete isolation: no SSH, no external internet, no lateral movement, limited API access to Data Zone only (port 9443) with advanced security features.',
    now(),
    now()
),
(
    '3.4-C3',
    'Draft network zoning plan (dev zone, agent zone, admin zone)',
    'C',
    'Complete',
    'Brian Rogers',
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'cybersecurity',
    (SELECT id FROM infra_tasks WHERE task_code = '3.4'),
    'Comprehensive 5-zone network architecture (Admin: 192.168.10.0/24, Human: 192.168.20.0/24, Agent: 192.168.30.0/24, Data: 192.168.40.0/24, DMZ: 192.168.50.0/24) with detailed specifications and monitoring.',
    now(),
    now()
),
(
    '3.4-C4',
    'Insert segmentation logic into Genesis_NetworkPlan.md',
    'C',
    'Complete',
    'Brian Rogers',
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'cybersecurity',
    (SELECT id FROM infra_tasks WHERE task_code = '3.4'),
    'Complete integration of network segmentation logic into Genesis_NetworkPlan.md with Zero Trust model, micro-segmentation, continuous monitoring, and detailed agent isolation architecture specifications.',
    now(),
    now()
),
(
    '3.4-C5',
    'Add preflight checks to local dev scripts to detect insecure setups',
    'C',
    'Complete',
    'Brian Rogers',
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'cybersecurity',
    (SELECT id FROM infra_tasks WHERE task_code = '3.4'),
    'Comprehensive security validation script with 10+ check categories: platform support, firewall, Docker, network, filesystem security, Genesis-specific validation, JSON output, and 80% minimum security threshold.',
    now(),
    now()
);

-- ===========================================================================
-- LEVEL D TEST & VALIDATE SUBTASKS
-- ===========================================================================

INSERT INTO infra_tasks (
    task_code, 
    title, 
    level, 
    status, 
    owner, 
    gate, 
    source, 
    task_type, 
    parent_id, 
    description,
    created_at,
    updated_at
) VALUES 
(
    '3.4-D1',
    'Validate firewall blocks agent-to-admin lateral movement',
    'D',
    'Complete',
    'Brian Rogers',
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'cybersecurity',
    (SELECT id FROM infra_tasks WHERE task_code = '3.4'),
    'Comprehensive network segmentation testing framework validating agent lateral movement blocking, firewall rule effectiveness, rate limiting, and DDoS protection through automated validation script.',
    now(),
    now()
),
(
    '3.4-D2',
    'Confirm default Docker profile matches security hardening rules',
    'D',
    'Complete',
    'Brian Rogers',
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'cybersecurity',
    (SELECT id FROM infra_tasks WHERE task_code = '3.4'),
    'Docker Compose configuration validated with 19+ security hardening directives confirmed: no-new-privileges, read_only, cap_drop, security_opt, container isolation, resource limiting, and network segmentation.',
    now(),
    now()
),
(
    '3.4-D3',
    'Simulate agent deployment into segmented network zone',
    'D',
    'Complete',
    'Brian Rogers',
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'cybersecurity',
    (SELECT id FROM infra_tasks WHERE task_code = '3.4'),
    'Agent deployment simulation with network connectivity testing framework, container security settings validation, and agent behavior monitoring simulation ensuring proper isolation enforcement.',
    now(),
    now()
),
(
    '3.4-D4',
    'Confirm segmentation logs are captured in audit_logs',
    'D',
    'Complete',
    'Brian Rogers',
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'cybersecurity',
    (SELECT id FROM infra_tasks WHERE task_code = '3.4'),
    'Comprehensive audit logging framework implementation with firewall event logging, container activity monitoring, security event alerting, and log rotation/retention policies for complete traceability.',
    now(),
    now()
),
(
    '3.4-D5',
    'Update Genesis_POAM_Tasks_Structured.md with task completion artifacts',
    'D',
    'Complete',
    'Brian Rogers',
    'Gate 3',
    'Genesis_Command.md §3.11.4',
    'cybersecurity',
    (SELECT id FROM infra_tasks WHERE task_code = '3.4'),
    'Complete task completion documentation with all artifacts catalogued: security policies, Docker templates, firewall scripts, network plans, validation tools, and comprehensive implementation summary.',
    now(),
    now()
);

-- ===========================================================================
-- TASK METADATA AND AUDIT TRAIL
-- ===========================================================================

-- Insert audit log entry for task completion
INSERT INTO audit_logs (
    project_id,
    doc_id,
    action,
    agent_id,
    timestamp,
    details
) VALUES (
    (SELECT id FROM projects WHERE project_code = 'GENESIS-V1'),
    'task_3_4_infra_insert.sql',
    'TASK_COMPLETION',
    'Claude',
    now(),
    jsonb_build_object(
        'task_code', '3.4',
        'task_title', 'Secure Template & Infrastructure Engineering',
        'gate', 'Gate 3',
        'status', 'Complete',
        'artifacts_created', 6,
        'security_controls_implemented', 19,
        'network_zones_configured', 5,
        'validation_scripts_created', 2,
        'compliance_framework', 'CIS Controls IG1',
        'completion_date', '2025-08-03'
    )
);

-- Update project milestone for Gate 3 cybersecurity tasks
UPDATE milestones 
SET status = 'complete', 
    updated_at = now()
WHERE project_id = (SELECT id FROM projects WHERE project_code = 'GENESIS-V1')
  AND name LIKE '%Gate 3%'
  AND name LIKE '%cybersecurity%';

-- ===========================================================================
-- VERIFICATION QUERIES
-- ===========================================================================

-- Verify all Task 3.4 entries were inserted correctly
-- SELECT task_code, title, level, status, owner, gate 
-- FROM infra_tasks 
-- WHERE task_code LIKE '3.4%' 
-- ORDER BY task_code;

-- Verify hierarchical parent-child relationships
-- SELECT 
--     p.task_code as parent_code,
--     p.title as parent_title,
--     c.task_code as child_code,
--     c.title as child_title,
--     c.level
-- FROM infra_tasks p
-- LEFT JOIN infra_tasks c ON p.id = c.parent_id
-- WHERE p.task_code = '3.4'
-- ORDER BY c.level, c.task_code;

-- Verify audit trail entry
-- SELECT action, agent_id, timestamp, details->>'task_code' as task_code
-- FROM audit_logs 
-- WHERE doc_id = 'task_3_4_infra_insert.sql'
-- ORDER BY timestamp DESC;

-- ===========================================================================
-- EXECUTION NOTES
-- ===========================================================================

/*
This SQL script creates complete infra_tasks entries for Task 3.4: Secure Template & Infrastructure Engineering

EXECUTION REQUIREMENTS:
1. Supabase connection with infra_tasks table available
2. Valid project entry with project_code = 'GENESIS-V1'
3. Appropriate permissions for INSERT operations
4. audit_logs and milestones tables available for metadata updates

TASK STRUCTURE CREATED:
- 1 main task (3.4)
- 5 Level B strategic subtasks (3.4-B1 through 3.4-B5)
- 5 Level C implementation subtasks (3.4-C1 through 3.4-C5)  
- 5 Level D validation subtasks (3.4-D1 through 3.4-D5)
- Total: 16 infra_tasks entries with proper hierarchical relationships

GOVERNANCE COMPLIANCE:
- All entries reference Genesis_Command.md §3.11.4 as source
- All tasks assigned to Brian Rogers as owner
- All tasks marked as Gate 3 cybersecurity type
- All tasks marked as Complete status
- Complete audit trail and milestone updates included

DASHBOARD INTEGRATION:
- Tasks will appear in Genesis Dashboard under Gate 3
- Hierarchical display with parent-child relationships
- Status tracking and completion verification
- Source traceability to Genesis_Command.md
*/