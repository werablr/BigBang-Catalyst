#!/bin/bash

# === CONFIG ===
CLOUD_HOST="18.220.54.43"
CLOUD_PORT=5432
CLOUD_USER="postgres"
CLOUD_DB="postgres"
CLOUD_PASS="ProjectTemplate_Dev2025!"
OUTPUT_FILE="cloud_full_dump.sql"
LOG_FILE="cloud_sync.log"

# === CHECK CONNECTION ===
echo "🔌 Testing cloud DB connection..." | tee -a "$LOG_FILE"
PGPASSWORD=$CLOUD_PASS psql -h $CLOUD_HOST -p $CLOUD_PORT -U $CLOUD_USER -d $CLOUD_DB --set=sslmode=require -c "\q"
if [ $? -ne 0 ]; then
  echo "❌ Connection failed. Check credentials or IPv4 setup." | tee -a "$LOG_FILE"
  exit 1
fi
echo "✅ Connected successfully." | tee -a "$LOG_FILE"

# === DUMP SCHEMA + DATA ===
echo "📦 Dumping schema + data from cloud..." | tee -a "$LOG_FILE"
PGPASSWORD=$CLOUD_PASS pg_dump \
  -h $CLOUD_HOST \
  -p $CLOUD_PORT \
  -U $CLOUD_USER \
  -d $CLOUD_DB \
  --schema=public \
  --no-owner \
  --format=plain \
  --set=sslmode=require \
  --file=$OUTPUT_FILE

if [ $? -eq 0 ]; then
  echo "✅ Dump complete: $OUTPUT_FILE" | tee -a "$LOG_FILE"
else
  echo "❌ Dump failed." | tee -a "$LOG_FILE"
fi
