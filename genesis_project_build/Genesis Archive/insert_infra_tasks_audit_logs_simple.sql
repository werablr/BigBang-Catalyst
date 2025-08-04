-- Simplified SQL to insert Phase 2 Infrastructure Tasks into audit_logs table
-- Uses existing project or creates minimal project entry
-- Follows Genesis_Command.md §3.9 Infrastructure Tracking governance

DO $$
DECLARE
    project_uuid UUID;
BEGIN
    -- Try to find any existing project first
    SELECT id INTO project_uuid FROM projects LIMIT 1;

    -- If no projects exist, create minimal Genesis project
    IF project_uuid IS NULL THEN
        INSERT INTO projects (project_code, name) 
        VALUES ('GENESIS-V1', 'Project Genesis') 
        RETURNING id INTO project_uuid;
        
        RAISE NOTICE 'Created Genesis project with UUID: %', project_uuid;
    ELSE
        RAISE NOTICE 'Using existing project with UUID: %', project_uuid;
    END IF;

    -- Insert audit log entries for Phase 2 Infrastructure Tasks (2.1-2.14)
    -- All tasks assigned to Gate 2 per Genesis_Command.md §3.9
    INSERT INTO audit_logs (project_id, doc_id, action, agent_id, details) VALUES
    (project_uuid, '2.1', 'Infra Task Defined', 'Code Claude', '{"task_name": "Template Engineering & Creation Framework", "phase": 2, "gate": "Gate 2", "status": "Pending", "source": "Genesis_Command.md §3.9"}'),
    (project_uuid, '2.2', 'Infra Task Defined', 'Code Claude', '{"task_name": "Enhanced Infrastructure & Automation", "phase": 2, "gate": "Gate 2", "status": "Pending", "source": "Genesis_Command.md §3.9"}'),
    (project_uuid, '2.3', 'Infra Task Defined', 'Code Claude', '{"task_name": "Enhanced Dashboard Creation & Governance Integration", "phase": 2, "gate": "Gate 2", "status": "In Progress", "source": "Genesis_Command.md §3.9"}'),
    (project_uuid, '2.4', 'Infra Task Defined', 'Code Claude', '{"task_name": "Comprehensive Lifecycle Management Plan", "phase": 2, "gate": "Gate 2", "status": "Pending", "source": "Genesis_Command.md §3.9"}'),
    (project_uuid, '2.5', 'Infra Task Defined', 'Code Claude', '{"task_name": "Local Supabase Governance Integration", "phase": 2, "gate": "Gate 2", "status": "Pending", "source": "Genesis_Command.md §3.9"}'),
    (project_uuid, '2.6', 'Infra Task Defined', 'Code Claude', '{"task_name": "Add Infra Task Governance to SSoT", "phase": 2, "gate": "Gate 2", "status": "Complete", "source": "Genesis_Command.md §3.9"}'),
    (project_uuid, '2.7', 'Infra Task Defined', 'Code Claude', '{"task_name": "Add Infra Activity Log Entries", "phase": 2, "gate": "Gate 2", "status": "In Progress", "source": "Genesis_Command.md §3.9"}'),
    (project_uuid, '2.8', 'Infra Task Defined', 'Code Claude', '{"task_name": "Confirm Infra Task Visibility in Dashboard", "phase": 2, "gate": "Gate 2", "status": "Pending", "source": "Genesis_Command.md §3.9"}'),
    (project_uuid, '2.9', 'Infra Task Defined', 'Code Claude', '{"task_name": "Framework Adoption Guide & Training Materials", "phase": 2, "gate": "Gate 2", "status": "Pending", "source": "Genesis_Command.md §3.9"}'),
    (project_uuid, '2.10', 'Infra Task Defined', 'Code Claude', '{"task_name": "Governance Enforcement Hooks & Automation Protocols", "phase": 2, "gate": "Gate 2", "status": "Complete", "source": "Genesis_Command.md §3.9"}'),
    (project_uuid, '2.11', 'Infra Task Defined', 'Code Claude', '{"task_name": "Data Migration & Rollback Framework", "phase": 2, "gate": "Gate 2", "status": "Pending", "source": "Genesis_Command.md §3.9"}'),
    (project_uuid, '2.12', 'Infra Task Defined', 'Code Claude', '{"task_name": "Disaster Recovery & BCP Implementation", "phase": 2, "gate": "Gate 2", "status": "Pending", "source": "Genesis_Command.md §3.9"}'),
    (project_uuid, '2.13', 'Infra Task Defined', 'Code Claude', '{"task_name": "Security & Threat Management Framework", "phase": 2, "gate": "Gate 2", "status": "Pending", "source": "Genesis_Command.md §3.9"}'),
    (project_uuid, '2.14', 'Infra Task Defined', 'Code Claude', '{"task_name": "Testing Infrastructure & Automation Environment", "phase": 2, "gate": "Gate 2", "status": "Pending", "source": "Genesis_Command.md §3.9"}');

    RAISE NOTICE 'Successfully inserted 14 infrastructure task audit log entries';
    
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Error inserting infrastructure task audit logs: %', SQLERRM;
END $$;