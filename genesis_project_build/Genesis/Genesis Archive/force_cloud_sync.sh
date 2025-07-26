#!/bin/bash

echo "🔄 Force sync cloud data to local..."

# Step 1: Get the current cloud connection details
echo "📋 Checking cloud connection..."
supabase projects list

# Step 2: Try to get database credentials
echo "🔐 Need to authenticate with cloud database..."
echo "Go to your Supabase dashboard → Settings → Database → Connection Parameters"
echo "Copy the connection string or individual parameters"

# Step 3: Manual dump approach using connection string
echo "🔄 Let's try direct pg_dump with connection string..."
echo "Format: postgresql://[user]:[password]@[host]:[port]/[database]"
echo ""
echo "Please run this command with your actual credentials:"
echo "pg_dump 'postgresql://postgres.[PROJECT_ID]:[PASSWORD]@aws-0-us-east-2.pooler.supabase.com:5432/postgres' --schema=public --data-only=false --no-owner > cloud_full_schema.sql"
echo ""
echo "Then apply to local:"
echo "psql postgresql://postgres:postgres@127.0.0.1:54322/postgres -f cloud_full_schema.sql"

# Step 4: Alternative - reset local and use supabase db reset
echo ""
echo "🔄 Alternative approach - reset and link:"
echo "1. supabase db reset"
echo "2. Get your cloud database password from dashboard"
echo "3. When prompted during reset, enter cloud DB password to pull schema"