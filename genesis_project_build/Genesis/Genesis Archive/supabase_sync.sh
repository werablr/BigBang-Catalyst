#!/bin/bash

# === Supabase Cloud to Local Sync Script ===
# Uses Supabase CLI instead of direct PostgreSQL connection

PROJECT_REF="jtjtoyfpzdoddsvwygth"
DUMP_FILE="cloud_schema_dump.sql"
LOG_FILE="supabase_sync.log"

echo "🚀 Starting Supabase sync process..." | tee -a "$LOG_FILE"

# === STEP 1: Dump cloud schema ===
echo "📦 Dumping cloud schema..." | tee -a "$LOG_FILE"
supabase db dump --linked --schema=public --file=$DUMP_FILE

if [ $? -eq 0 ]; then
    echo "✅ Schema dump completed: $DUMP_FILE" | tee -a "$LOG_FILE"
else
    echo "❌ Schema dump failed" | tee -a "$LOG_FILE"
    exit 1
fi

# === STEP 2: Start local Supabase (if not running) ===
echo "🐳 Ensuring local Supabase is running..." | tee -a "$LOG_FILE"
supabase start

# === STEP 3: Reset local database ===
echo "🔄 Resetting local database..." | tee -a "$LOG_FILE"
supabase db reset --linked=false

# === STEP 4: Apply cloud schema to local ===
echo "📥 Applying cloud schema to local..." | tee -a "$LOG_FILE"
psql postgresql://postgres:postgres@localhost:54322/postgres -f $DUMP_FILE

if [ $? -eq 0 ]; then
    echo "✅ Local database synced with cloud schema" | tee -a "$LOG_FILE"
    echo "🎯 Sync complete! Local dev environment ready." | tee -a "$LOG_FILE"
else
    echo "❌ Failed to apply schema to local database" | tee -a "$LOG_FILE"
    exit 1
fi

echo "📋 Next steps:"
echo "  - Make changes locally"
echo "  - Use 'supabase db diff' to see changes" 
echo "  - Use 'supabase db push' to push changes to cloud"