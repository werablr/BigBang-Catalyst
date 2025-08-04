-- SQL to insert initial definition entries for Phase 2 Infrastructure Tasks into audit_logs table
-- This script follows Genesis_Command.md §3.9 Infrastructure Tracking governance
-- All infrastructure tasks are assigned to Gate 2 as per governance requirements

DO $$
DECLARE
    project_uuid UUID;
    column_exists boolean;
BEGIN
    -- Check if status column exists in projects table
    SELECT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'projects' AND column_name = 'status'
    ) INTO column_exists;

    -- Find existing project or create Genesis project if none exists
    SELECT id INTO project_uuid FROM projects WHERE project_code = 'GENESIS-V1' LIMIT 1;

    IF project_uuid IS NULL THEN
        -- Create Genesis project if it doesn't exist
        IF column_exists THEN
            INSERT INTO projects (project_code, name, status) 
            VALUES ('GENESIS-V1', 'Project Genesis', 'in_progress') 
            RETURNING id INTO project_uuid;
        ELSE
            INSERT INTO projects (project_code, name) 
            VALUES ('GENESIS-V1', 'Project Genesis') 
            RETURNING id INTO project_uuid;
        END IF;
        
        RAISE NOTICE 'Created Genesis project with UUID: %', project_uuid;
    ELSE
        RAISE NOTICE 'Using existing Genesis project with UUID: %', project_uuid;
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

    RAISE NOTICE 'Successfully inserted % infrastructure task audit log entries', 14;
    
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Error inserting infrastructure task audit logs: %', SQLERRM;
END $$;