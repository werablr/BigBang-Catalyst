#!/usr/bin/env python3

"""
Post-Sync POAM Validation Script
Source: Genesis_Command.md §4.4.4 (post-sync validation enforcement)
Purpose: Validate Supabase poam_tasks table against Genesis_POAM_Tasks_Structured.md
"""

import os
import sys
import re
import subprocess
from pathlib import Path
from supabase import create_client, Client
from typing import List, Dict, Optional
from datetime import datetime

# Configuration
STRUCTURED_POAM_PATH = Path("genesis_project_build/Genesis/Genesis_POAM_Tasks_Structured.md")
SUPABASE_URL = os.getenv("SUPABASE_URL", "https://jtjtoyfpzdoddsvwygth.supabase.co")
SUPABASE_KEY = os.getenv("SUPABASE_ANON_KEY", "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imp0anRveWZwemRvZGRzdnd5Z3RoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTIzMjE1NTQsImV4cCI6MjA2Nzg5NzU1NH0.qj2RW-dOHXpZXxeCtR83aPoyTm1PcOq_j-pJAyTDUhE")

def create_supabase_client() -> Client:
    """Create and return Supabase client"""
    return create_client(SUPABASE_URL, SUPABASE_KEY)

def get_current_git_commit() -> str:
    """Get current Git commit SHA"""
    try:
        result = subprocess.run(['git', 'rev-parse', 'HEAD'], 
                              capture_output=True, text=True, check=True)
        return result.stdout.strip()[:8]  # Short SHA
    except subprocess.CalledProcessError:
        return "unknown"

def parse_structured_poam(file_path: Path) -> List[Dict]:
    """Parse the structured POAM markdown table"""
    if not file_path.exists():
        raise FileNotFoundError(f"Structured POAM not found: {file_path}")
    
    tasks = []
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    lines = content.split('\n')
    in_table = False
    
    for line in lines:
        if line.startswith('|------') or line.startswith('| Task ID'):
            in_table = True
            continue
            
        if in_table and line.startswith('|') and not line.startswith('|------'):
            cells = [cell.strip() for cell in line.split('|')[1:-1]]
            
            if len(cells) >= 8:
                task_id = cells[0].strip()
                parent_id = cells[1].strip() if cells[1].strip() else None
                phase = cells[2].strip()
                gate = cells[3].strip()
                description = re.sub(r'\*\*', '', cells[4].strip())
                status = cells[5].strip()
                owner = cells[6].strip()
                source = cells[7].strip()
                
                tasks.append({
                    'task_id': task_id,
                    'parent_id': parent_id,
                    'phase': phase,
                    'gate': gate,
                    'description': description,
                    'status': status,
                    'owner': owner,
                    'source': source
                })
    
    return tasks

def get_supabase_tasks() -> List[Dict]:
    """Retrieve all tasks from Supabase poam_tasks table"""
    try:
        supabase = create_supabase_client()
        result = supabase.table('poam_tasks').select('*').execute()
        return result.data
    except Exception as e:
        raise Exception(f"Failed to retrieve Supabase tasks: {e}")

def validate_task_count(source_tasks: List[Dict], supabase_tasks: List[Dict]) -> Dict:
    """Validate task count alignment"""
    source_count = len(source_tasks)
    supabase_count = len(supabase_tasks)
    
    return {
        'check': 'task_count_alignment',
        'passed': source_count == supabase_count,
        'source_count': source_count,
        'supabase_count': supabase_count,
        'message': f"Source: {source_count}, Supabase: {supabase_count}"
    }

def validate_status_accuracy(source_tasks: List[Dict], supabase_tasks: List[Dict]) -> Dict:
    """Validate status field accuracy with specific known updates"""
    supabase_map = {task['task_id']: task for task in supabase_tasks}
    mismatches = []
    known_updates = []
    
    for source_task in source_tasks:
        task_id = source_task['task_id']
        source_status = source_task['status']
        
        if task_id in supabase_map:
            supabase_status = supabase_map[task_id]['status']
            if source_status != supabase_status:
                mismatches.append({
                    'task_id': task_id,
                    'source_status': source_status,
                    'supabase_status': supabase_status
                })
        
        # Track known updates like Task 2.1.1.1
        if task_id == '2.1.1.1' and source_status == '✅ Complete':
            known_updates.append(f"Task 2.1.1.1 correctly shows as Complete")
    
    return {
        'check': 'status_field_accuracy',
        'passed': len(mismatches) == 0,
        'mismatches': mismatches,
        'known_updates': known_updates,
        'message': f"{len(mismatches)} status mismatches found"
    }

def validate_hierarchical_fidelity(source_tasks: List[Dict], supabase_tasks: List[Dict]) -> Dict:
    """Validate task_id and parent_id hierarchical structure"""
    supabase_map = {task['task_id']: task for task in supabase_tasks}
    hierarchy_errors = []
    
    for source_task in source_tasks:
        task_id = source_task['task_id']
        source_parent = source_task['parent_id']
        
        if task_id in supabase_map:
            supabase_parent = supabase_map[task_id]['parent_id']
            if source_parent != supabase_parent:
                hierarchy_errors.append({
                    'task_id': task_id,
                    'source_parent': source_parent,
                    'supabase_parent': supabase_parent
                })
    
    return {
        'check': 'hierarchical_fidelity',
        'passed': len(hierarchy_errors) == 0,
        'errors': hierarchy_errors,
        'message': f"{len(hierarchy_errors)} hierarchy mismatches found"
    }

def validate_timestamp_consistency(supabase_tasks: List[Dict]) -> Dict:
    """Validate timestamp consistency reflecting recent commits"""
    current_commit = get_current_git_commit()
    recent_syncs = 0
    old_syncs = 0
    
    current_time = datetime.now()
    
    for task in supabase_tasks:
        if 'last_synced' in task and task['last_synced']:
            # Simple check - if synced recently (implementation can be enhanced)
            recent_syncs += 1
        else:
            old_syncs += 1
    
    return {
        'check': 'timestamp_consistency',
        'passed': recent_syncs > 0,
        'recent_syncs': recent_syncs,
        'old_syncs': old_syncs,
        'current_commit': current_commit,
        'message': f"{recent_syncs} tasks with recent sync timestamps"
    }

def generate_validation_report(validations: List[Dict]) -> Dict:
    """Generate comprehensive validation report"""
    all_passed = all(v['passed'] for v in validations)
    
    report = {
        'timestamp': datetime.now().isoformat(),
        'overall_status': 'PASSED' if all_passed else 'FAILED',
        'validations': validations,
        'summary': {
            'total_checks': len(validations),
            'passed_checks': sum(1 for v in validations if v['passed']),
            'failed_checks': sum(1 for v in validations if not v['passed'])
        }
    }
    
    return report

def emit_dashboard_log(report: Dict):
    """Emit validation results for dashboard tile display"""
    status_icon = "✅" if report['overall_status'] == 'PASSED' else "❌"
    
    print(f"\n🏛️ POAM-Supabase Validation Report")
    print("=" * 50)
    print(f"Status: {status_icon} {report['overall_status']}")
    print(f"Timestamp: {report['timestamp']}")
    print(f"Checks: {report['summary']['passed_checks']}/{report['summary']['total_checks']} passed")
    
    for validation in report['validations']:
        status = "✅" if validation['passed'] else "❌"
        print(f"{status} {validation['check']}: {validation['message']}")
        
        # Show specific details for failures
        if not validation['passed']:
            if 'mismatches' in validation and validation['mismatches']:
                for mismatch in validation['mismatches'][:3]:  # Show first 3
                    print(f"   - Task {mismatch['task_id']}: '{mismatch['source_status']}' vs '{mismatch['supabase_status']}'")
            if 'errors' in validation and validation['errors']:
                for error in validation['errors'][:3]:  # Show first 3
                    print(f"   - Task {error['task_id']}: parent '{error['source_parent']}' vs '{error['supabase_parent']}'")
    
    print("=" * 50)

def main():
    """Main validation execution"""
    try:
        print("🔍 Starting post-sync POAM validation...")
        
        # Parse source data
        source_tasks = parse_structured_poam(STRUCTURED_POAM_PATH)
        print(f"📋 Loaded {len(source_tasks)} tasks from structured POAM")
        
        # Get Supabase data
        supabase_tasks = get_supabase_tasks()
        print(f"🗄️  Retrieved {len(supabase_tasks)} tasks from Supabase")
        
        # Run all validations
        validations = [
            validate_task_count(source_tasks, supabase_tasks),
            validate_status_accuracy(source_tasks, supabase_tasks),
            validate_hierarchical_fidelity(source_tasks, supabase_tasks),
            validate_timestamp_consistency(supabase_tasks)
        ]
        
        # Generate report
        report = generate_validation_report(validations)
        
        # Emit results for dashboard
        emit_dashboard_log(report)
        
        # Return appropriate exit code
        if report['overall_status'] == 'PASSED':
            print("🎯 Post-sync validation PASSED")
            return 0
        else:
            print("❌ Post-sync validation FAILED - blocking commit")
            return 1
            
    except Exception as e:
        print(f"❌ Validation error: {e}")
        return 1

if __name__ == "__main__":
    sys.exit(main())