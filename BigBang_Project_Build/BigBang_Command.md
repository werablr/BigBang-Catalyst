Version: 1.0
Status: Active
Authority: Brian Rogers (Sole Authority)

Purpose: Create the Catalyst framework using a simplified, vertically structured, and automation-ready build process. This file is the only source of truth for all governance, structure, and validation.

1. Core Philosophy & Principles
Simple is Enforced: Simplicity is a mandate, not an accident.





Vertical Focus: The project will be methodical, avoiding lateral expansion and focusing on a vertical progression of tasks.





Solo Developer Manageable: The entire project and its output must be easy for a single developer to manage and understand.





Test & Validate: All build logic and tasks must terminate in "Test & Validate" to avoid gaps and prevent technical debt.





Separation of Concerns: Project "BigBang" (the temporary build) and Product "Catalyst" (the reusable framework) must be kept separate at all times.





Backend Conforms to Frontend: Backend systems (Supabase) will be structured to fit the needs of the frontend (the templates and dashboard).



2. Directory Structure
/bigbang/              # Project BigBang (build-only, temporary)
├── BigBang_Command.md # This SSoT file
├── BigBang_POAM.md    # The master POAM task tracker
└── /scripts/          # Minimal validation & enforcement hooks

/catalyst/             # Product Catalyst (reusable, permanent)
├── /templates/        # The core templates for projects
│   ├── ProjectControl.md
│   └── Dashboard.md
└── /metadata/         # Product-specific metadata
    └── BigBang_Schema.sql

/supabase/
└── /seed/             # Seed data and initial records
3. Project Lifecycle & Gates
BigBang progresses through a lean, three-gate structure. All gates require Brian Rogers' approval.





Phase	Tasks	Gate	Trigger for Approval
Foundation	BB-T1.x	A		
BigBang_Command.md approved 


Build	BB-T2.x	B	
Core templates validated 


Final	BB-T3.x	C	
Dry run of Catalyst is successful and independent 


4. Artifact Requirements & Standards
4.1. Core Templates

Only two templates are mandatory for the Catalyst MVP.



/catalyst/templates/ProjectControl.md

/catalyst/templates/Dashboard.md

4.2. Mandatory YAML Front Matter

All templates must contain this specific metadata for governance and automation.





YAML
---
ssot: "/bigbang/BigBang_Command.md"
template_version: "v1.0"
approved_by: "Brian Rogers"
gate_status: "Gate B - Approved"
---
4.3. Mandatory Agent Handoff Block

Each template must end with this block to support AI agent workflows.





YAML
# AGENT HANDOFF BLOCK
agent_id: [Agent Name]
timestamp: [YYYY-MM-DDTHH:MM:SSZ]
status: [IN_PROGRESS | COMPLETE | BLOCKED]
summary: [What was accomplished]
next_action: [Next step or agent]
4.4. Mandatory Project Declaration

To prevent conflation, every template must include a clear declaration block.



Markdown
## PROJECT DECLARATION
**Project:** BigBang
**Deliverable:** Catalyst
**Confirmation:** This template tracks the **project**, not the **product**.
**Signed:** [Name] — [Date]
5. Supabase Schema (MVP)
The schema will be limited to three core tables initially.





tasks: Tracks POAM items.

gates: Manages project-level approvals.

audit_logs: Records all changes and actions.

The schema is defined in 

/catalyst/metadata/BigBang_Schema.sql.





6. Automation & Validation
6.1. Enforcement Hooks

Two essential hooks will be implemented to prevent critical errors.





validate_yaml_headers.sh: Ensures all templates have the required YAML front matter.

check_conflation_paths.sh: Blocks any cross-contamination between /bigbang/ and /catalyst/.

6.2. The Test & Validate Protocol

Every task in the 

BigBang_POAM.md must end with a Test & Validate step. This protocol is defined globally and ensures rigor without redundancy.





7. Change Control & Final Directives
Change Control: All changes must be proposed, approved by Brian, updated in this file first, then implemented, tested, and validated.





Anti-Conflation: All Catalyst artifacts must be validated for independence from BigBang before release.




Success Criteria: BigBang is complete when all gates are approved and Catalyst is a standalone, validated, and manageable product with no dependencies on BigBang.
