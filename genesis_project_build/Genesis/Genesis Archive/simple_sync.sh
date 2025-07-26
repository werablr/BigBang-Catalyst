#!/bin/bash

echo "🔄 Simple sync approach..."

# Method 1: Try to pull remote schema directly
echo "1. Attempting to pull remote schema..."
supabase db pull --schema=public

if [ $? -eq 0 ]; then
    echo "✅ Schema pulled successfully"
    echo "📁 Check supabase/migrations/ for new migration files"
else
    echo "❌ Direct pull failed, trying alternative method..."
    
    # Method 2: Generate local migrations from cloud
    echo "2. Generating diff from cloud..."
    supabase db diff --use-migra --schema=public migration_from_cloud
    
    if [ $? -eq 0 ]; then
        echo "✅ Migration generated. Apply with: supabase migration up"
    else
        echo "❌ Both methods failed. Manual intervention needed."
        echo "📋 Next steps:"
        echo "  1. Check your Supabase project settings"
        echo "  2. Verify database password in dashboard"
        echo "  3. Try: supabase projects list"
        echo "  4. Ensure IPv4 add-on is properly enabled"
    fi
fi