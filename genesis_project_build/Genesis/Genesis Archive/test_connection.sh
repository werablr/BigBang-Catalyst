#!/bin/bash

echo "Testing various connection methods..."

# Test 1: Standard port with SSL
echo "1. Testing port 5432 with SSL..."
PGPASSWORD="ProjectTemplate_Dev2025!" psql -h 18.220.54.43 -p 5432 -U postgres -d postgres --set=sslmode=require -c "\q"

# Test 2: Alternative port 6543 (common Supabase)
echo "2. Testing port 6543..."
PGPASSWORD="ProjectTemplate_Dev2025!" psql -h 18.220.54.43 -p 6543 -U postgres -d postgres --set=sslmode=require -c "\q"

# Test 3: Port 5432 without SSL
echo "3. Testing port 5432 without SSL..."
PGPASSWORD="ProjectTemplate_Dev2025!" psql -h 18.220.54.43 -p 5432 -U postgres -d postgres -c "\q"

# Test 4: Using connection pooling port
echo "4. Testing pooling connection..."
PGPASSWORD="ProjectTemplate_Dev2025!" psql -h 18.220.54.43 -p 5432 -U postgres -d postgres --set=sslmode=prefer -c "\q"