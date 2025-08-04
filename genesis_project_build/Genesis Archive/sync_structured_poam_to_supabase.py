#!/usr/bin/env python3

"""
Sync Structured POAM to Supabase Runtime Table
Source: Genesis_Command.md §4.4.4, Task 2.1.1.3
Purpose: Automatically propagate Genesis_POAM_Tasks_Structured.md to Supabase poam_tasks table
"""

import os
import sys
import re
from pathlib import Path
from supabase import create_client, Client
from typing import List, Dict, Optional

# Configuration
STRUCTURED_POAM_PATH = Path("genesis_project_build/Genesis/Genesis_POAM_Tasks_Structured.md")
SUPABASE_URL = os.getenv("SUPABASE_URL", "https://jtjtoyfpzdoddsvwygth.supabase.co")
SUPABASE_KEY = os.getenv("SUPABASE_ANON_KEY", "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imp0anRveWZwemRvZGRzdnd5Z3RoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTIzMjE1NTQsImV4cCI6MjA2Nzg5NzU1NH0.qj2RW-dOHXpZXxeCtR83aPoyTm1PcOq_j-pJAyTDUhE")

def create_supabase_client() -> Client:
    """Create and return Supabase client"""
    return create_client(SUPABASE_URL, SUPABASE_KEY)

def parse_structured_poam(file_path: Path) -> List[Dict]:
    """Parse the structured POAM markdown table"""
    if not file_path.exists():
        raise FileNotFoundError(f"Structured POAM not found: {file_path}")
    
    tasks = []
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Find the table section
    lines = content.split('\n')
    in_table = False
    
    for line in lines:
        # Skip header and separator rows
        if line.startswith('|------') or line.startswith('| Task ID'):
            in_table = True
            continue
            
        if in_table and line.startswith('|') and not line.startswith('|------'):
            # Parse table row
            cells = [cell.strip() for cell in line.split('|')[1:-1]]  # Remove empty first/last
            
            if len(cells) >= 8:
                task_id = cells[0].strip()
                parent_id = cells[1].strip() if cells[1].strip() else None
                phase = cells[2].strip()
                gate = cells[3].strip()
                description = cells[4].strip()
                status = cells[5].strip()
                owner = cells[6].strip()
                source = cells[7].strip()
                
                # Clean up description (remove ** markdown)
                description = re.sub(r'\*\*', '', description)
                
                task_data = {
                    'task_id': task_id,
                    'parent_id': parent_id,
                    'phase': phase,
                    'gate': gate,
                    'description': description,
                    'status': status,
                    'owner': owner,
                    'source': source,
                    'last_synced': 'now()'  # Supabase timestamp
                }
                
                tasks.append(task_data)
    
    return tasks

def sync_to_supabase(tasks: List[Dict]) -> bool:
    """Sync tasks to Supabase poam_tasks table"""
    try:
        supabase = create_supabase_client()
        
        print(f"🔄 Syncing {len(tasks)} tasks to Supabase poam_tasks table...")
        
        # Check if table exists and create if needed
        try:
            # First, try to select from table to check if it exists
            result = supabase.table('poam_tasks').select('*').limit(1).execute()
        except Exception as e:
            if 'relation "public.poam_tasks" does not exist' in str(e):
                print("📋 Creating poam_tasks table...")
                create_table_sql = """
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
                
                -- Enable RLS
                ALTER TABLE poam_tasks ENABLE ROW LEVEL SECURITY;
                
                -- Create policy for anonymous read access
                CREATE POLICY "Allow anon access to poam_tasks" ON poam_tasks
                FOR SELECT TO anon
                USING (true);
                """
                
                # Note: This would require admin privileges, so we'll handle gracefully
                print("⚠️  poam_tasks table may need to be created manually with admin privileges")
                return False
        
        # Upsert tasks (insert or update)
        success_count = 0
        error_count = 0
        
        for task in tasks:
            try:
                # Use upsert to insert or update
                result = supabase.table('poam_tasks').upsert(
                    task,
                    on_conflict='task_id'
                ).execute()
                
                success_count += 1
                
            except Exception as e:
                print(f"❌ Error syncing task {task['task_id']}: {e}")
                error_count += 1
        
        print(f"✅ Sync complete: {success_count} successful, {error_count} errors")
        
        return error_count == 0
        
    except Exception as e:
        print(f"❌ Supabase sync failed: {e}")
        return False

def main():
    """Main execution function"""
    print("🏛️ Genesis POAM → Supabase Sync (Task 2.1.1.3)")
    print("=" * 50)
    
    try:
        # Parse structured POAM
        print("📋 Reading structured POAM...")
        tasks = parse_structured_poam(STRUCTURED_POAM_PATH)
        print(f"📊 Found {len(tasks)} tasks to sync")
        
        if not tasks:
            print("⚠️  No tasks found in structured POAM")
            return 1
        
        # Sync to Supabase
        if sync_to_supabase(tasks):
            print("🎯 POAM sync completed successfully")
            return 0
        else:
            print("❌ POAM sync failed")
            return 1
            
    except FileNotFoundError as e:
        print(f"❌ File not found: {e}")
        return 1
    except Exception as e:
        print(f"❌ Unexpected error: {e}")
        return 1

if __name__ == "__main__":
    sys.exit(main())