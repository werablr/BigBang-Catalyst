# End-to-End POAM → Supabase → Dashboard Test Plan

## **Ready to Execute!** 

Your synchronization architecture is now complete:

```
✅ Genesis_POAM.md (Structure) → ✅ SQL Script → ✅ Cloud Supabase → ✅ Dashboard
```

## **Test Execution Steps**

### **Step 1: Execute SQL Sync Script**

1. **Open Cloud Supabase**
   - Go to: https://jtjtoyfpzdoddsvwygth.supabase.co
   - Navigate to SQL Editor

2. **Run the Sync Script**
   - Open: `genesis_project_build/Genesis/scripts/sync_poam_to_supabase.sql`
   - Copy entire contents
   - Paste into Supabase SQL Editor
   - Click "Run"

3. **Verify Data Load**
   ```sql
   -- Check task counts by phase
   SELECT phase_id, COUNT(*) as tasks, 
          COUNT(CASE WHEN status = 'done' THEN 1 END) as completed
   FROM tasks GROUP BY phase_id ORDER BY phase_id;
   
   -- Should show:
   -- Phase 1: 6 tasks (all done)
   -- Phase 2: 6 tasks (mixed status)  
   -- Phase 3: 2 tasks (mixed status)
   -- Phase 4: 4 tasks (all pending)
   -- Plus infrastructure tasks
   ```

### **Step 2: Test Dashboard Display**

1. **Open Dashboard**
   - File: `GENESIS_DASHBOARD.html`
   - Should automatically connect to cloud Supabase

2. **Verify Data Display**
   - ✅ All phases show in tabs (Gate 1-4)
   - ✅ Task counts match expected numbers
   - ✅ Status icons display correctly
   - ✅ Progress bar shows accurate percentage

3. **Test Phase Filtering**
   - ✅ Click "Gate 1: Governance" → shows 6 completed tasks
   - ✅ Click "Gate 2: Infrastructure" → shows current tasks
   - ✅ View toggles (All/Current/Completed) work

4. **Test Subtask Expansion**
   - ✅ Click expand arrows on tasks with subtasks
   - ✅ Subtasks display with proper indentation
   - ✅ Each subtask shows correct status icon
   - ✅ Level B, C, D hierarchy is visible

### **Step 3: Test Real-Time Status Updates**

1. **Update a Task Status in Supabase**
   ```sql
   -- Example: Mark a pending task as in-progress
   UPDATE tasks 
   SET status = 'in-progress', updated_at = NOW()
   WHERE description = 'Enhanced Infrastructure & Automation';
   ```

2. **Verify Dashboard Updates**
   - ✅ Refresh dashboard
   - ✅ Task status icon changes
   - ✅ Status summary counts update
   - ✅ Progress bar updates

3. **Update a Subtask Status**
   ```sql
   -- Example: Complete a subtask
   UPDATE subtasks 
   SET status = 'done', updated_at = NOW()
   WHERE description = 'Define Template Purpose and Scope';
   ```

4. **Verify Subtask Updates**
   - ✅ Expand parent task
   - ✅ Subtask shows completed status
   - ✅ Parent task summary reflects change

### **Step 4: Test Full Integration**

1. **Modify Genesis_POAM.md**
   - Add a new subtask to an existing task
   - Change a task status symbol (⏸️ → 🟡)

2. **Re-sync to Supabase**
   - Update the SQL script with changes
   - Re-run in Supabase

3. **Verify Dashboard Reflects Changes**
   - ✅ New subtask appears
   - ✅ Status change displays correctly
   - ✅ All data remains consistent

## **Expected Results**

### **Task Distribution**
- **Gate 1 (Governance):** 6 tasks, all ✅ complete
- **Gate 2 (Infrastructure):** 6 tasks, mixed status 🟡⏸️
- **Gate 3 (Validation):** 2 tasks, all ⏸️ pending  
- **Gate 4 (Release):** 4 tasks, all ⏸️ pending
- **Infrastructure Tasks:** 8 additional tasks

### **Subtask Counts**
- **Total Subtasks:** 200+ across all levels (B, C, D)
- **Test/Validate Items:** Every task ends with Level D validation
- **Hierarchical Display:** Proper parent-child relationships

### **Dashboard Features**
- **Phase Navigation:** Working tab system
- **Status Filtering:** All/Current/Completed views
- **Subtask Expansion:** Click-to-expand functionality  
- **Real-time Sync:** Status updates reflect immediately
- **Progress Tracking:** Accurate completion percentages

## **Troubleshooting**

### **If Dashboard Shows "Loading..."**
1. Check browser console for errors
2. Verify Supabase connection credentials
3. Ensure cloud Supabase has data

### **If Task Counts Don't Match**
1. Verify SQL script ran completely
2. Check for foreign key constraint errors
3. Review Supabase logs for import issues

### **If Subtasks Don't Expand**
1. Clear browser cache
2. Check for JavaScript errors
3. Verify parent-child relationships in database

## **Success Criteria**

✅ **200+ tasks/subtasks loaded into cloud Supabase**
✅ **Dashboard connects and displays all data**  
✅ **Subtask expansion works correctly**
✅ **Status updates sync in real-time**
✅ **Phase filtering functions properly**
✅ **POAM structure matches dashboard display**

## **Ready to Execute!**

You now have:
1. ✅ Complete SQL sync script (`sync_poam_to_supabase.sql`)
2. ✅ Detailed sync strategy (`supabase_sync_strategy.md`)  
3. ✅ Dashboard configured for cloud Supabase
4. ✅ End-to-end test plan (this document)

**Next:** Execute Step 1 by running the SQL script in your cloud Supabase!