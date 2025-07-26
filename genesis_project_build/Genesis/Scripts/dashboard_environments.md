# Genesis Dashboard Environments

## **🏗️ Two-Dashboard Architecture**

You now have separate environments for development and production:

```
GENESIS_DASHBOARD_LOCAL.html  ←→  Local Docker Supabase  (Testing)
GENESIS_DASHBOARD.html        ←→  Cloud Supabase         (Production)
```

## **📊 Dashboard Files**

### **1. Production Dashboard** - `GENESIS_DASHBOARD.html`
- **Purpose:** Live project status and team visibility
- **Database:** Cloud Supabase (`https://jtjtoyfpzdoddsvwygth.supabase.co`)
- **Usage:** Daily project tracking, status meetings, stakeholder updates
- **Status:** Always reflects current project state
- **Access:** Team members, stakeholders, Brian Rogers

### **2. Local Test Dashboard** - `GENESIS_DASHBOARD_LOCAL.html`
- **Purpose:** Development, testing, SQL script validation
- **Database:** Local Docker Supabase (`http://localhost:54321`)  
- **Usage:** Testing changes before production deployment
- **Status:** Test data, experimental changes
- **Access:** Development team only
- **Visual Indicator:** Orange "LOCAL TEST ENVIRONMENT" banner at top

## **🔄 Development Workflow**

### **Step 1: Local Development & Testing**
```bash
# 1. Start local Supabase
supabase start

# 2. Run SQL script locally
psql "postgresql://postgres:[password]@localhost:54322/postgres" \
     -f scripts/sync_poam_to_supabase.sql

# 3. Open local test dashboard
open GENESIS_DASHBOARD_LOCAL.html

# 4. Verify all changes work correctly
# - Check task counts
# - Test subtask expansion  
# - Verify status updates
# - Test filtering and navigation
```

### **Step 2: Production Deployment**
```bash
# Only after local testing passes:

# 1. Go to cloud Supabase: https://jtjtoyfpzdoddsvwygth.supabase.co
# 2. Run SQL script in cloud SQL Editor
# 3. Verify production dashboard: GENESIS_DASHBOARD.html
# 4. Confirm team can access updated data
```

## **🎯 When to Use Each Dashboard**

### **Use LOCAL Dashboard for:**
- ✅ Testing new SQL scripts before production
- ✅ Experimenting with POAM structure changes
- ✅ Validating task hierarchy and relationships
- ✅ UI/UX testing and development
- ✅ Debugging dashboard functionality
- ✅ Training new team members

### **Use PRODUCTION Dashboard for:**
- ✅ Daily project status tracking
- ✅ Team stand-ups and status meetings
- ✅ Stakeholder demos and updates
- ✅ Real project milestone tracking
- ✅ Official project documentation
- ✅ Client/leadership visibility

## **🔒 Data Isolation**

### **Local Environment**
- **Database:** Completely separate Docker instance
- **Data:** Test data, can be reset/modified freely
- **Changes:** No impact on production
- **Purpose:** Safe experimentation

### **Production Environment**  
- **Database:** Cloud Supabase with backups
- **Data:** Official project status and history
- **Changes:** Permanent, affects team visibility
- **Purpose:** Single source of truth

## **🚨 Safety Protocols**

### **Never:**
- ❌ Test unverified SQL scripts on production
- ❌ Use production for experimentation
- ❌ Deploy local changes without testing
- ❌ Share local dashboard URLs with stakeholders

### **Always:**
- ✅ Test all changes locally first
- ✅ Verify data integrity before production deployment
- ✅ Backup production data before major changes
- ✅ Use local environment for training and demos

## **📝 Visual Differences**

### **Local Dashboard Indicators:**
- 🟠 **Orange banner:** "LOCAL TEST ENVIRONMENT" at top
- 📍 **Title:** "GENESIS Dashboard - LOCAL TEST"
- 🔧 **Subtitle:** "Development & Testing Environment"
- 🌐 **URL:** Points to `localhost:54321`

### **Production Dashboard Indicators:**
- 🔵 **Clean interface:** No test banners
- 📍 **Title:** "GENESIS Dashboard"  
- 📊 **Subtitle:** "Project Build & Configuration Tracker"
- ☁️ **URL:** Points to cloud Supabase

## **🔄 Sync Strategy**

### **Data Flow:**
```
Genesis_POAM.md → SQL Script → Local Test → Verify → Cloud Production
```

### **Typical Development Cycle:**
1. **Update POAM:** Modify Genesis_POAM.md with new tasks/status
2. **Generate SQL:** Update sync_poam_to_supabase.sql script
3. **Test Locally:** Run script on local Supabase, verify with local dashboard
4. **Deploy Production:** Run script on cloud Supabase
5. **Verify Live:** Check production dashboard reflects changes
6. **Team Communication:** Notify team of updates

## **🛠️ Maintenance Commands**

### **Local Environment Reset:**
```bash
# Reset local database completely
supabase db reset

# Re-run sync script
psql "postgresql://postgres:[password]@localhost:54322/postgres" \
     -f scripts/sync_poam_to_supabase.sql
```

### **Production Backup:**
```sql
-- Before major changes, backup production data:
COPY tasks TO '/backup/tasks_production.csv' DELIMITER ',' CSV HEADER;
COPY subtasks TO '/backup/subtasks_production.csv' DELIMITER ',' CSV HEADER;
```

## **✅ Quick Reference**

| Environment | Dashboard File | Database | Purpose | URL Access |
|-------------|----------------|----------|---------|------------|
| **Local** | `GENESIS_DASHBOARD_LOCAL.html` | Docker Supabase | Testing & Development | `file:///.../GENESIS_DASHBOARD_LOCAL.html` |
| **Production** | `GENESIS_DASHBOARD.html` | Cloud Supabase | Live Project Tracking | `file:///.../GENESIS_DASHBOARD.html` |

## **🚀 Ready to Use!**

You can now:
1. **Develop safely** with the local dashboard
2. **Deploy confidently** to production  
3. **Maintain separation** between test and live data
4. **Scale development** without affecting the team

**Next:** Run your SQL script locally using `GENESIS_DASHBOARD_LOCAL.html` to test everything works perfectly!