# Genesis POAM → Supabase Synchronization Strategy

## **Architecture Overview**

```
Genesis_POAM.md (Structure Source)
       ↓
   SQL Script (sync_poam_to_supabase.sql)
       ↓
Local Docker Supabase (Testing) → Cloud Supabase (Production/Status Source of Truth)
       ↓
GENESIS_DASHBOARD.html (Visual Display)
```

## **Phase 1: Local Testing with Docker Supabase**

### **Prerequisites**
- Docker Desktop running
- Local Supabase instance running with Docker
- Access to your local Supabase dashboard

### **Step 1: Run SQL Script Locally**
```bash
# 1. Connect to your local Docker Supabase
# 2. Open SQL Editor in local Supabase dashboard
# 3. Copy/paste contents of sync_poam_to_supabase.sql
# 4. Execute the script

# OR via command line:
psql "postgresql://postgres:[local-password]@localhost:54322/postgres" -f sync_poam_to_supabase.sql
```

### **Step 2: Verify Local Data**
```sql
-- Check task counts
SELECT 
    phase_id,
    COUNT(*) as task_count,
    COUNT(CASE WHEN status = 'done' THEN 1 END) as completed_tasks,
    COUNT(CASE WHEN status = 'in-progress' THEN 1 END) as in_progress_tasks,
    COUNT(CASE WHEN status = 'pending' THEN 1 END) as pending_tasks
FROM tasks 
GROUP BY phase_id 
ORDER BY phase_id;

-- Check subtask hierarchy
SELECT 
    t.description as task_name,
    COUNT(s.id) as subtask_count,
    string_agg(DISTINCT s.level, ', ') as levels
FROM tasks t
LEFT JOIN subtasks s ON t.id = s.parent_id
GROUP BY t.id, t.description
ORDER BY t.phase_id;
```

### **Step 3: Test Local Dashboard**
```bash
# Update dashboard temporarily to point to local Supabase
# Change in GENESIS_DASHBOARD.html:
# const supabaseUrl = 'http://localhost:54321';
# const supabaseKey = '[your-local-anon-key]';

# Open dashboard and verify:
# 1. All tasks display correctly
# 2. Subtasks expand properly
# 3. Status counts are accurate
# 4. Phase filtering works
```

## **Phase 2: Cloud Supabase Production Sync**

### **Step 1: Prepare Cloud Supabase**
```bash
# 1. Log into your cloud Supabase project: https://jtjtoyfpzdoddsvwygth.supabase.co
# 2. Go to SQL Editor
# 3. Ensure your tables exist (tasks, subtasks, dashboard_sync_status)
# 4. If tables don't exist, create them first:
```

### **Table Creation Script (if needed)**
```sql
-- Create tasks table if it doesn't exist
CREATE TABLE IF NOT EXISTS tasks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    milestone_id UUID,
    description TEXT NOT NULL,
    status TEXT CHECK (status IN ('pending', 'in-progress', 'done', 'blocked')) DEFAULT 'pending',
    gate_id TEXT,
    phase_id INTEGER,
    owner TEXT,
    source TEXT,
    start_date DATE,
    end_date DATE,
    dependencies TEXT,
    linked_documents TEXT,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Create subtasks table if it doesn't exist
CREATE TABLE IF NOT EXISTS subtasks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    parent_id UUID REFERENCES tasks(id) ON DELETE CASCADE,
    description TEXT NOT NULL,
    status TEXT CHECK (status IN ('pending', 'in-progress', 'done', 'blocked')) DEFAULT 'pending',
    level TEXT CHECK (level IN ('B', 'C', 'D')),
    owner TEXT,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Create dashboard sync status table if it doesn't exist
CREATE TABLE IF NOT EXISTS dashboard_sync_status (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    project_code TEXT UNIQUE NOT NULL,
    last_synced_at TIMESTAMP DEFAULT NOW(),
    status TEXT DEFAULT 'success',
    sync_source TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Create indexes for performance
CREATE INDEX IF NOT EXISTS idx_tasks_phase_id ON tasks(phase_id);
CREATE INDEX IF NOT EXISTS idx_tasks_status ON tasks(status);
CREATE INDEX IF NOT EXISTS idx_subtasks_parent_id ON subtasks(parent_id);
CREATE INDEX IF NOT EXISTS idx_subtasks_level ON subtasks(level);
```

### **Step 2: Execute Production Sync**
```sql
-- 1. Clear existing data (BE CAREFUL - this deletes all current data)
DELETE FROM subtasks;
DELETE FROM tasks;
DELETE FROM dashboard_sync_status WHERE project_code = 'GENESIS';

-- 2. Copy/paste the entire sync_poam_to_supabase.sql script
-- 3. Execute it
-- 4. Verify results with the same queries from Phase 1
```

### **Step 3: Update Dashboard Configuration**
```bash
# The dashboard is already configured to use cloud Supabase:
# const supabaseUrl = 'https://jtjtoyfpzdoddsvwygth.supabase.co';
# const supabaseKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...';
# 
# No changes needed - dashboard will automatically pull from cloud!
```

## **Phase 3: Ongoing Sync Strategy**

### **When to Re-sync**
1. **After POAM updates** - When Genesis_POAM.md is modified
2. **Status changes** - When task/subtask status changes in Supabase
3. **New tasks added** - When new phases or tasks are added to POAM

### **Re-sync Process**
```bash
# 1. Update Genesis_POAM.md
# 2. Regenerate sync script (or manually add new tasks)
# 3. Test locally first
# 4. Deploy to cloud Supabase
# 5. Verify dashboard reflects changes
```

### **Status Update Workflow**
```sql
-- Example: Update a task status
UPDATE tasks 
SET status = 'in-progress', updated_at = NOW()
WHERE id = '21111111-1111-1111-1111-111111111111';

-- Example: Update a subtask status  
UPDATE subtasks
SET status = 'done', updated_at = NOW()
WHERE id = '21111111-1111-1111-1111-111111111112';

-- Dashboard automatically reflects these changes!
```

## **Phase 4: Maintenance & Monitoring**

### **Health Checks**
```sql
-- 1. Check sync status
SELECT * FROM dashboard_sync_status WHERE project_code = 'GENESIS';

-- 2. Check for orphaned subtasks
SELECT s.id, s.description 
FROM subtasks s 
LEFT JOIN tasks t ON s.parent_id = t.id 
WHERE t.id IS NULL;

-- 3. Check task completion by phase
SELECT 
    phase_id,
    ROUND(
        COUNT(CASE WHEN status = 'done' THEN 1 END) * 100.0 / COUNT(*), 
        1
    ) as completion_percentage
FROM tasks 
GROUP BY phase_id 
ORDER BY phase_id;
```

### **Backup Strategy**
```sql
-- Export current state for backup
COPY tasks TO '/backup/tasks_backup.csv' DELIMITER ',' CSV HEADER;
COPY subtasks TO '/backup/subtasks_backup.csv' DELIMITER ',' CSV HEADER;
```

## **Phase 5: Integration with Development Workflow**

### **Git Integration**
```bash
# 1. After updating Genesis_POAM.md
git add genesis_project_build/Genesis/Genesis_POAM.md
git commit -m "Update POAM with new tasks/status"

# 2. Regenerate and run sync script
./scripts/sync_poam_to_supabase.sql

# 3. Commit sync script changes
git add genesis_project_build/Genesis/scripts/sync_poam_to_supabase.sql
git commit -m "Sync POAM changes to Supabase"

# 4. Verify dashboard reflects changes
```

### **Automated Sync (Future Enhancement)**
```bash
# Could create a script that:
# 1. Parses Genesis_POAM.md automatically
# 2. Generates SQL INSERT/UPDATE statements
# 3. Applies changes to cloud Supabase
# 4. Verifies sync completed successfully
```

## **Troubleshooting**

### **Common Issues**

1. **UUID Conflicts**
   ```sql
   -- If you get UUID conflicts, check for duplicates:
   SELECT id, COUNT(*) FROM tasks GROUP BY id HAVING COUNT(*) > 1;
   ```

2. **Foreign Key Violations**
   ```sql
   -- Check for invalid parent_id references:
   SELECT s.id, s.parent_id 
   FROM subtasks s 
   LEFT JOIN tasks t ON s.parent_id = t.id 
   WHERE t.id IS NULL;
   ```

3. **Dashboard Not Loading Data**
   - Check browser console for JavaScript errors
   - Verify Supabase connection credentials
   - Check network tab for API call failures

4. **Status Mapping Issues**
   ```sql
   -- Check for invalid status values:
   SELECT DISTINCT status FROM tasks WHERE status NOT IN ('pending', 'in-progress', 'done', 'blocked');
   SELECT DISTINCT status FROM subtasks WHERE status NOT IN ('pending', 'in-progress', 'done', 'blocked');
   ```

## **Success Criteria**

✅ **Local Testing Complete**
- All 200+ tasks/subtasks loaded successfully
- Dashboard displays all data correctly
- Subtask expansion works properly
- Status filtering functions correctly

✅ **Cloud Production Sync Complete**  
- All data successfully transferred to cloud Supabase
- Dashboard connects to cloud and displays data
- Real-time status updates work
- Performance is acceptable

✅ **Workflow Integration Complete**
- POAM updates sync to cloud Supabase
- Dashboard reflects changes immediately  
- Status updates persist correctly
- Backup and monitoring procedures in place

## **Next Steps After Sync**

1. **Add new phases/tasks** by updating Genesis_POAM.md and re-running sync
2. **Update task statuses** directly in Supabase (dashboard reflects immediately)
3. **Monitor progress** using dashboard and SQL health checks
4. **Backup regularly** to preserve project state
5. **Consider automation** for frequent POAM → Supabase sync

---

**Ready to execute this strategy?** Start with Phase 1 (local testing), then proceed through each phase systematically.