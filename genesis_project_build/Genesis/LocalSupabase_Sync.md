# Local Supabase Development Protocol

## 📋 Overview

This document establishes the authoritative protocol for local Supabase development, synchronization with cloud production, and governance integration for the Genesis Project Template System.

**Referenced by:** Task 2.5 - Local Supabase Governance Integration  
**Authority Level:** Primary Protocol Document  
**Last Updated:** 2025-07-26

---

## 🎯 Local Development Protocol

### **Environment Setup**

#### **Local Development URLs**
- **Local Supabase Studio**: `http://127.0.0.1:54323`
- **Local Database**: `postgresql://postgres:postgres@127.0.0.1:54322/postgres`
- **Local API**: `http://127.0.0.1:54321`
- **Local Storage**: `http://127.0.0.1:54321/storage/v1/s3`

#### **Roles and Responsibilities**

**Local Environment Manager (Brian Rogers):**
- Maintain local Supabase Docker containers
- Execute schema synchronization procedures
- Validate data integrity during development
- Monitor local development environment health

**Developer Responsibilities:**
- Use local environment for all schema changes and testing
- Follow capture-and-apply workflow for changes
- Maintain migration file consistency
- Test locally before pushing to cloud

### **Data Integrity Guidelines**

1. **Always start with fresh sync from cloud**
2. **Use `supabase db reset` to ensure clean state**
3. **Validate schema changes against existing data**
4. **Test RLS policies in local environment**
5. **Backup local state before major changes**

---

## 🔄 Migration, Synchronization, and Rollback Workflow

### **Phase 1: Cloud to Local Sync (Initial Setup)**

```bash
# 1. Ensure local environment is running
supabase start

# 2. Link to cloud project (one-time setup)
supabase link --project-ref jtjtoyfpzdoddsvwygth --password [CLOUD_PASSWORD]

# 3. Pull complete cloud schema and data
supabase db dump --linked --schema=public --file=cloud_schema.sql
supabase db dump --linked --data-only --file=cloud_data.sql

# 4. Reset local and apply cloud state
supabase db reset
psql postgresql://postgres:postgres@127.0.0.1:54322/postgres -f cloud_schema.sql
psql postgresql://postgres:postgres@127.0.0.1:54322/postgres -c "SET session_replication_role = 'replica';" -f cloud_data.sql
```

### **Phase 2: Local Development Workflow**

#### **Scenario A: Schema Changes via SQL**
```bash
# 1. Create new migration file
supabase migration new feature_name

# 2. Edit migration file with SQL changes
# File: supabase/migrations/[timestamp]_feature_name.sql

# 3. Apply migration locally
supabase migration up

# 4. Test changes in local Studio: http://127.0.0.1:54323
```

#### **Scenario B: Schema Changes via Studio UI**
```bash
# 1. Make changes in local Studio (http://127.0.0.1:54323)

# 2. Capture changes as migration
supabase db diff -f capture_studio_changes

# 3. Review generated migration file
# File: supabase/migrations/[timestamp]_capture_studio_changes.sql

# 4. Reset to ensure consistency
supabase db reset
```

### **Phase 3: Local to Cloud Deployment**

```bash
# 1. Validate all local migrations
supabase db reset
supabase status

# 2. Push schema changes to cloud
supabase db push

# 3. Verify cloud deployment
# Check cloud Studio dashboard for changes

# 4. Update local environment to match cloud
supabase db pull
```

### **Phase 4: Conflict Resolution**

#### **Schema Drift Detection**
```bash
# Compare local vs cloud
supabase db diff --use-migra --schema=public

# Generate correction migration if needed
supabase db diff --use-migra migration_fix_drift
```

#### **Conflict Resolution Steps**
1. **Identify source of truth** (usually cloud production)
2. **Backup current local state**
3. **Pull fresh from cloud**
4. **Reapply local changes carefully**
5. **Test thoroughly before pushing**

---

## 🔍 Audit and Validation Controls

### **Sync Logging Integration**

All synchronization operations are logged using the `inject_git_log.sh` script:

```bash
# Log sync operation
./scripts/inject_git_log.sh "LOCAL_SUPABASE_SYNC" "$(date)" "Synced cloud schema to local development environment"

# Log schema changes
./scripts/inject_git_log.sh "SCHEMA_CHANGE" "$(date)" "Applied migration: [migration_name]"

# Log deployment
./scripts/inject_git_log.sh "CLOUD_DEPLOYMENT" "$(date)" "Pushed local changes to cloud Supabase"
```

### **Validation Scripts**

#### **Structure Validation**
```bash
# Validate local database structure
./scripts/validate_structure.sh

# Check for conflation issues
./scripts/check_dashboard_conflation.sh

# Verify POAM sync integrity
psql postgresql://postgres:postgres@127.0.0.1:54322/postgres -f scripts/sync_poam_to_supabase.sql
```

#### **Data Integrity Checks**
```sql
-- Check for orphaned records
SELECT s.id, s.description 
FROM subtasks s 
LEFT JOIN tasks t ON s.parent_id = t.id 
WHERE t.id IS NULL;

-- Validate POAM sync status
SELECT * FROM dashboard_sync_status WHERE project_code = 'GENESIS';

-- Check task completion integrity
SELECT phase_id, COUNT(*) as total_tasks, 
       COUNT(CASE WHEN status = 'done' THEN 1 END) as completed_tasks
FROM tasks GROUP BY phase_id ORDER BY phase_id;
```

---

## 🧪 Test & Validation Procedures

### **Test 1: Local Environment Setup**

**Objective:** Verify local Supabase environment is properly configured

```bash
#!/bin/bash
# Test script: test_local_setup.sh

echo "🔌 Testing local Supabase connection..."
psql postgresql://postgres:postgres@127.0.0.1:54322/postgres -c "SELECT version();"

echo "📊 Checking Studio accessibility..."
curl -f http://127.0.0.1:54323 > /dev/null && echo "✅ Studio accessible" || echo "❌ Studio failed"

echo "🗃️ Validating table structure..."
psql postgresql://postgres:postgres@127.0.0.1:54322/postgres -c "\dt public.*"

echo "📈 Checking data counts..."
psql postgresql://postgres:postgres@127.0.0.1:54322/postgres -c "
SELECT 'tasks' as table_name, COUNT(*) as count FROM tasks
UNION ALL
SELECT 'subtasks', COUNT(*) FROM subtasks
UNION ALL  
SELECT 'projects', COUNT(*) FROM projects;"
```

### **Test 2: Synchronization Validation**

**Objective:** Ensure cloud-to-local sync maintains data integrity

```bash
#!/bin/bash
# Test script: test_sync_integrity.sh

echo "📦 Testing cloud dump process..."
supabase db dump --linked --schema=public --file=test_cloud_dump.sql
echo "✅ Cloud dump completed"

echo "🔄 Testing local application..."
supabase db reset
psql postgresql://postgres:postgres@127.0.0.1:54322/postgres -f test_cloud_dump.sql
echo "✅ Local application completed"

echo "🧮 Comparing record counts..."
# Add validation queries here

echo "🧹 Cleanup..."
rm test_cloud_dump.sql
```

### **Test 3: Schema Change Workflow**

**Objective:** Validate local development and deployment process

```bash
#!/bin/bash
# Test script: test_schema_workflow.sh

echo "🆕 Creating test migration..."
supabase migration new test_workflow

echo "📝 Adding test table..."
cat > "supabase/migrations/$(ls supabase/migrations/ | tail -1)" << EOF
CREATE TABLE test_workflow_table (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    test_field TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);
EOF

echo "⬆️ Applying migration locally..."
supabase migration up

echo "✅ Testing table creation..."
psql postgresql://postgres:postgres@127.0.0.1:54322/postgres -c "\d test_workflow_table"

echo "🧹 Cleanup - removing test migration..."
# Remove test migration and reset
```

### **Test 4: Audit Logging Validation**

**Objective:** Ensure all sync operations are properly logged

```bash
#!/bin/bash
# Test script: test_audit_logging.sh

echo "📝 Testing sync logging..."
./scripts/inject_git_log.sh "TEST_SYNC" "$(date)" "Testing audit log integration"

echo "🔍 Verifying log entry..."
git log --oneline -n 5 | grep "TEST_SYNC"

echo "📊 Testing validation script integration..."
./scripts/validate_structure.sh
```

---

## 🚨 Troubleshooting Guide

### **Common Issues and Solutions**

#### **Connection Refused Errors**
```bash
# Check if containers are running
supabase status

# Restart if needed
supabase stop
supabase start
```

#### **Authentication Failures**
```bash
# Re-link with fresh credentials
supabase link --project-ref jtjtoyfpzdoddsvwygth --password [NEW_PASSWORD]
```

#### **Migration Conflicts**
```bash
# Reset to clean state
supabase db reset

# Pull latest from cloud
supabase db pull

# Reapply local changes
supabase migration up
```

#### **Data Sync Issues**
```bash
# Force complete re-sync
supabase db dump --linked --file=force_sync.sql
supabase db reset  
psql postgresql://postgres:postgres@127.0.0.1:54322/postgres -f force_sync.sql
```

---

## 📋 Protocol Compliance Checklist

### **Before Starting Development**
- [ ] Local Supabase environment is running
- [ ] Cloud sync completed successfully
- [ ] Project is properly linked
- [ ] Audit logging is functional

### **During Development**
- [ ] All changes made in local environment first
- [ ] Migration files generated for schema changes
- [ ] Local testing completed before cloud deployment
- [ ] Validation scripts run successfully

### **Before Cloud Deployment**
- [ ] Local environment reset and tested
- [ ] All migrations apply cleanly
- [ ] No schema drift detected
- [ ] Audit logs updated

### **After Cloud Deployment**
- [ ] Cloud deployment verified
- [ ] Local environment synced with cloud
- [ ] Dashboard reflects changes correctly
- [ ] Backup procedures completed

---

## 🔗 Cross-References

- **Primary Task**: Task 2.5 - Local Supabase Governance Integration
- **Related Scripts**: 
  - `inject_git_log.sh` - Audit logging
  - `validate_structure.sh` - Structure validation
  - `check_dashboard_conflation.sh` - Conflict detection
  - `sync_poam_to_supabase.sql` - POAM synchronization
- **Related Documents**:
  - `Genesis_POAM.md` - Project structure source
  - `supabase_sync_strategy.md` - Technical implementation details
  - `Genesis_Command.md` - Overall project governance

---

**Document Authority:** This protocol document serves as the single source of truth for local Supabase development procedures. All deviations must be documented and approved through the governance framework established in Genesis_Command.md §3.3.1.