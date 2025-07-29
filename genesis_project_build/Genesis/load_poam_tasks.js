// Load POAM tasks into Supabase via JavaScript
// Run this in browser console on your dashboard page

async function loadPOAMTasks() {
  // Clear existing POAM tasks (optional)
  // await supabase.from('tasks').delete().like('source', '%Genesis_Command.md%');
  
  const tasks = [
    // GATE 1: GOVERNANCE FOUNDATION - COMPLETE ✅
    { id: '1.1', description: 'Authority Structure & Governance Framework', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.1, §3.7', owner: 'Brian Rogers' },
    { id: '1.1.1', description: 'Establish Brian Rogers as sole governance authority', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.1', owner: 'Brian Rogers' },
    { id: '1.1.2', description: 'Define AI Agent Advisory Roles', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.1', owner: 'Brian Rogers' },
    { id: '1.1.3', description: 'Create Delegation Framework', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.1', owner: 'Brian Rogers' },

    { id: '1.2', description: 'Change Management & Control Framework', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.2', owner: 'Brian Rogers' },
    { id: '1.2.1', description: 'Implement 4-Phase Change Protocol', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.2', owner: 'Brian Rogers' },
    { id: '1.2.2', description: 'Establish Genesis_Command.md Update Priority', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.2', owner: 'Brian Rogers' },
    { id: '1.2.3', description: 'Create Change Request Template System', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.2', owner: 'Brian Rogers' },

    { id: '1.3', description: 'Schema & Database Governance', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.3', owner: 'Brian Rogers' },
    { id: '1.3.1', description: 'Establish SupabaseSchema.sql Subordination', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.3', owner: 'Brian Rogers' },
    { id: '1.3.2', description: 'Create Schema Change Control Process', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.3', owner: 'Brian Rogers' },
    { id: '1.3.3', description: 'Implement Database Governance Controls', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.3', owner: 'Brian Rogers' },

    { id: '1.4', description: 'Template Governance & Control System', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.4', owner: 'Brian Rogers' },
    { id: '1.4.1', description: 'Establish Template Enforcement Rules', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.4', owner: 'Brian Rogers' },
    { id: '1.4.2', description: 'Create Template Validation Framework', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.4', owner: 'Brian Rogers' },
    { id: '1.4.3', description: 'Implement Template Change Controls', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.4', owner: 'Brian Rogers' },

    { id: '1.5', description: 'Gate-Based Approval System', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.5', owner: 'Brian Rogers' },
    { id: '1.5.1', description: 'Define 4-Gate Structure', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.5', owner: 'Brian Rogers' },
    { id: '1.5.2', description: 'Establish Gate Approval Requirements', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.5', owner: 'Brian Rogers' },
    { id: '1.5.3', description: 'Create Gate Status Tracking System', status: 'done', phase_id: 1, source: 'Genesis_Command.md §3.5', owner: 'Brian Rogers' },

    { id: '1.6', description: 'Anti-Conflation Controls & Emergency Protocols', status: 'done', phase_id: 1, source: 'Genesis_Command.md §6.1, §6.2', owner: 'Brian Rogers' },
    { id: '1.6.1', description: 'Create Project/Product Separation Controls', status: 'done', phase_id: 1, source: 'Genesis_Command.md §6.1', owner: 'Brian Rogers' },
    { id: '1.6.2', description: 'Establish Emergency Separation Protocol', status: 'done', phase_id: 1, source: 'Genesis_Command.md §6.2', owner: 'Brian Rogers' },
    { id: '1.6.3', description: 'Implement Meta-Problem Solution Framework', status: 'done', phase_id: 1, source: 'Genesis_Command.md §6.1', owner: 'Brian Rogers' },

    // GATE 2: BUILD & CONFIGURE - IN PROGRESS 🟡
    { id: '2.1', description: 'Template Engineering & Creation Framework', status: 'in-progress', phase_id: 2, source: 'Genesis_Command.md §7.1', owner: 'AI Team' },
    { id: '2.1.1', description: 'AI ↔ Supabase Integration Bootstrap', status: 'done', phase_id: 2, source: 'Supabase AI Integration Plan', owner: 'Claude_Desktop' },
    { id: '2.1.1.1', description: 'Supabase CLI Setup and Docker Initialization', status: 'done', phase_id: 2, source: 'Supabase AI Integration Plan', owner: 'Claude_Desktop' },
    { id: '2.1.1.2', description: 'AI Schema Migration Created and Applied', status: 'done', phase_id: 2, source: 'Supabase AI Integration Plan', owner: 'Claude_Desktop' },
    { id: '2.1.1.3', description: 'Row Level Security Policies Applied', status: 'done', phase_id: 2, source: 'Supabase AI Integration Plan', owner: 'Claude_Desktop' },
    { id: '2.1.1.4', description: 'AI Client (ai-client.js) Created', status: 'done', phase_id: 2, source: 'Supabase AI Integration Plan', owner: 'Claude_Desktop' },

    { id: '2.2', description: 'Enhanced Infrastructure & Automation', status: 'pending', phase_id: 2, source: 'Genesis_Command.md §7.1', owner: 'Brian Rogers' },
    { id: '2.2.1', description: 'Supabase Schema Implementation with Enhanced Validation', status: 'pending', phase_id: 2, source: 'Genesis_Command.md §7.1', owner: 'Brian Rogers' },
    { id: '2.2.2', description: 'Enhanced Validation Script Development', status: 'pending', phase_id: 2, source: 'Genesis_Command.md §7.1', owner: 'Brian Rogers' },
    { id: '2.2.3', description: 'Automated Audit and Compliance Systems', status: 'pending', phase_id: 2, source: 'Genesis_Command.md §7.1', owner: 'Brian Rogers' },

    { id: '2.3', description: 'Enhanced Dashboard Creation & Governance Integration', status: 'in-progress', phase_id: 2, source: 'Genesis_Command.md §9.0', owner: 'AI Team' },
    { id: '2.3.1', description: 'Dashboard Requirements & Enhanced Schema Mapping', status: 'in-progress', phase_id: 2, source: 'Genesis_Command.md §9.0', owner: 'AI Team' },
    { id: '2.3.2', description: 'Real-time Data Integration with Enhanced Features', status: 'in-progress', phase_id: 2, source: 'Genesis_Command.md §9.0', owner: 'AI Team' },
    { id: '2.3.3', description: 'Enhanced Dashboard Governance & Comprehensive Audit Trail', status: 'pending', phase_id: 2, source: 'Genesis_Command.md §9.0', owner: 'AI Team' },

    // Add key template tasks
    { id: 'T2.1.1', description: 'Define Dashboard.md Template Structure', status: 'pending', phase_id: 2, source: 'Dashboard Template Priority', owner: 'AI Team' },
    { id: 'T2.1.2', description: 'Populate Dashboard.md with Governance Logic', status: 'pending', phase_id: 2, source: 'Dashboard Template Priority', owner: 'AI Team' },
    { id: 'T2.1.3', description: 'Validate Dashboard.md Template', status: 'pending', phase_id: 2, source: 'Dashboard Template Priority', owner: 'AI Team' },

    { id: 'T2.2.1', description: 'Define ProjectControl.md Template Structure', status: 'pending', phase_id: 2, source: 'ProjectControl Template', owner: 'AI Team' },
    { id: 'T2.2.2', description: 'Populate ProjectControl.md with C.1.1 Governance', status: 'pending', phase_id: 2, source: 'ProjectControl Template', owner: 'AI Team' },
    { id: 'T2.2.3', description: 'Validate ProjectControl.md', status: 'pending', phase_id: 2, source: 'ProjectControl Template', owner: 'AI Team' },

    // Infrastructure tasks
    { id: 'I3.1', description: 'Create template_tasks table', status: 'done', phase_id: 3, source: 'Phase 3 Infrastructure', owner: 'Brian Rogers' },
    { id: 'I3.2', description: 'Insert POAM seed data into template_tasks', status: 'done', phase_id: 3, source: 'Phase 3 Infrastructure', owner: 'Brian Rogers' },
    { id: 'I3.3', description: 'Update Genesis Dashboard HTML', status: 'done', phase_id: 3, source: 'Phase 3 Infrastructure', owner: 'Brian Rogers' },
    { id: 'I3.4', description: 'Create infra_tasks table in Supabase', status: 'pending', phase_id: 3, source: 'Phase 3 Infrastructure', owner: 'Brian Rogers' },

    // GATE 3 & 4 key tasks
    { id: '3.1', description: 'Comprehensive Validation Framework', status: 'pending', phase_id: 3, source: 'Genesis_Command.md §7.1', owner: 'AI Team' },
    { id: '4.1', description: 'Comprehensive System Dry Run', status: 'pending', phase_id: 4, source: 'Genesis_Command.md §7.1', owner: 'Brian Rogers' },
    { id: '4.2', description: 'Enhanced Catalyst Framework Finalization & Lifecycle Activation', status: 'pending', phase_id: 4, source: 'Genesis_Command.md §7.1, §9.17', owner: 'Brian Rogers' }
  ];

  console.log('Loading', tasks.length, 'tasks into Supabase...');
  
  // Insert tasks in batches
  const batchSize = 10;
  let inserted = 0;
  
  for (let i = 0; i < tasks.length; i += batchSize) {
    const batch = tasks.slice(i, i + batchSize);
    
    try {
      const { data, error } = await supabase
        .from('tasks')
        .upsert(batch, { onConflict: 'id' });
      
      if (error) {
        console.error('Error inserting batch:', error);
      } else {
        inserted += batch.length;
        console.log(`Inserted batch: ${inserted}/${tasks.length} tasks`);
      }
    } catch (err) {
      console.error('Batch error:', err);
    }
    
    // Small delay between batches
    await new Promise(resolve => setTimeout(resolve, 100));
  }
  
  console.log('✅ Finished loading POAM tasks!');
  console.log('Refreshing dashboard...');
  
  // Refresh the dashboard
  await fetchAllData();
  renderDashboard();
}

// Run the function
loadPOAMTasks();