-- Create poam_tasks table for Genesis POAM synchronization
-- Source: Genesis_Command.md §4.4.4, Task 2.1.1.3
-- Purpose: Store structured POAM data for runtime dashboard consumption

CREATE TABLE IF NOT EXISTS poam_tasks (
    id SERIAL PRIMARY KEY,
    task_id TEXT UNIQUE NOT NULL,
    parent_id TEXT,
    phase TEXT,
    gate TEXT,
    description TEXT,
    status TEXT,
    owner TEXT,
    source TEXT,
    last_synced TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add indexes for performance
CREATE INDEX IF NOT EXISTS idx_poam_tasks_task_id ON poam_tasks(task_id);
CREATE INDEX IF NOT EXISTS idx_poam_tasks_parent_id ON poam_tasks(parent_id);
CREATE INDEX IF NOT EXISTS idx_poam_tasks_phase ON poam_tasks(phase);
CREATE INDEX IF NOT EXISTS idx_poam_tasks_gate ON poam_tasks(gate);
CREATE INDEX IF NOT EXISTS idx_poam_tasks_status ON poam_tasks(status);

-- Enable Row Level Security
ALTER TABLE poam_tasks ENABLE ROW LEVEL SECURITY;

-- Create policy for anonymous read access (dashboard consumption)
CREATE POLICY "Allow anon read access to poam_tasks" ON poam_tasks
FOR SELECT TO anon
USING (true);

-- Create policy for authenticated users to modify (for sync operations)
CREATE POLICY "Allow authenticated users to manage poam_tasks" ON poam_tasks
FOR ALL TO authenticated
USING (true);

-- Add comments for documentation
COMMENT ON TABLE poam_tasks IS 'Genesis POAM tasks synchronized from Genesis_POAM_Tasks_Structured.md';
COMMENT ON COLUMN poam_tasks.task_id IS 'Hierarchical task identifier (e.g., 2.1.1.3)';
COMMENT ON COLUMN poam_tasks.parent_id IS 'Parent task identifier for hierarchy';
COMMENT ON COLUMN poam_tasks.phase IS 'Project phase number';
COMMENT ON COLUMN poam_tasks.gate IS 'Associated governance gate';
COMMENT ON COLUMN poam_tasks.description IS 'Task description from POAM';
COMMENT ON COLUMN poam_tasks.status IS 'Current task status (✅ Complete, 🟡 In Progress, ⏸️ Pending)';
COMMENT ON COLUMN poam_tasks.owner IS 'Task owner/assignee';
COMMENT ON COLUMN poam_tasks.source IS 'Source document reference';
COMMENT ON COLUMN poam_tasks.last_synced IS 'Timestamp of last sync from structured POAM';