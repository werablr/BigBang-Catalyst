Here it is, Brian. The definitive, "bomb-proof," and "industrial-grade" Genesis_Command.md document, incorporating all our discussions, analyses, and refinements. This is the Single Source of Truth that will guide Project Genesis.

You can copy and paste the content below directly into your Genesis_Command.md file in VS Code.

Markdown
# 🏛️ Genesis_Command.md — Single Source of Truth (SSoT) for Project Genesis

**Version:** 1.2
**Status:** Active
**Updated:** 2025-07-19
**Project Code:** GENESIS-V1
**Project Owner:** Brian Rogers
**Authority:** Sole Approval by Brian Rogers
**Purpose:** This file is the **only authoritative source** for all project governance, architecture, validation, and history related to Project Genesis, which produces the Catalyst Framework. [cite_start]Every decision, rule, and artifact must trace back to this document[cite: 1709, 1710].

---

## ⚠️ CRITICAL AUTHORITY STATEMENT

**Genesis_Command.md is the ONLY source of truth.**
[cite_start]No other document or agent—human or artificial—may override, bypass, or supersede the policies and logic captured herein[cite: 1711]. [cite_start]Any changes must be approved by **Brian Rogers**, updated here first, then propagated outward[cite: 1712].

---

## 1. Strategic Mandate

### 1.1 Problem Statement
Initial development conflated the **project** (temporary build effort) with the **product** (reusable framework), resulting in:
* Authority confusion [cite: 1550]
* [cite_start]Artifact contamination [cite: 1550]
* [cite_start]Scalability limitations [cite: 1550]
* Lack of traceable validation [cite: 1550]

### 1.2 Lifecycle Model: A.1.1 → B.1.1 → C.1.1 → A.1.2
The following lifecycle is adopted as the foundational rule for how the Catalyst Framework is created, used, and evolved[cite: 1031, 1551].

| Phase     | Code    | Description                                   |
|-----------|---------|-----------------------------------------------|
| Genesis   | A.1.1   | Temporary project to create Catalyst v1.0 [cite: 1551] |
| Catalyst  | B.1.1   | Reusable product cloned by future projects [cite: 1553] |
| Project   | C.1.1   | Future effort using Catalyst, governed independently [cite: 1554] |
| Upgrade   | A.1.2   | New Genesis project to build Catalyst v2.0 [cite: 1555] |

#### Lifecycle Visualization
```mermaid
graph TD
    subgraph "Project Genesis v1 (A.1.1)"
        A[Build Templates] --> B[Validate System]
    end
    subgraph "Catalyst Framework v1 (B.1.1)"
        C[Reusable Product]
    end
    subgraph "Future Project (C.1.1)"
        D[Clone Framework] --> E[Execute New Project]
    end
    B --> C
    C --> D
    C --> F[Initiate Genesis v2 (A.1.2)]
    F --> G[Build v2 Templates]
    G --> H[Validate v2 System]
    subgraph "Catalyst Framework v2 (B.1.2)"
        I[Reusable Product v2]
    end
    H --> I

#### 1.2.1 Operational Lifecycle Integration
Upon completion of Gate 4, Project Genesis transitions from build phase to operational lifecycle management:

| Phase | Code | Description | Governance Document |
|-------|------|-------------|-------------------|
| Genesis Build | A.1.1 | Temporary project to create Catalyst v1.0 | Genesis_Command.md + Genesis_POAM.md |
| **Catalyst Operations** | **B.1.1-OPS** | **Operational lifecycle management** | **Genesis_LifecycleManagement.md** |
| Future Projects | C.1.1 | Projects using Catalyst Framework | Project-specific governance |
| Genesis v2 | A.1.2 | Next generation framework development | New Genesis_Command.md |

The operational phase (B.1.1-OPS) is governed by the extracted lifecycle management plan and operates independently from the archived Genesis build artifacts.

### 1.3 Strategic Rationale

This bifurcation creates:

Separation of Concerns: Project logic and product artifacts must never mix.

Future-Proofing: Framework must resist drift, misuse, and conflation by future agents.

Agent Enablement: Templates and protocols must support autonomous collaboration and validation.

Clear Authority: One document governs the project; templates govern product usage.

Audit Clarity: Complete traceability of decisions and deliverables.

2. Repository Structure
/project-system/
├── /genesis/              # Project Genesis artifacts
│   ├── Genesis_Command.md # THIS FILE — master record
│   ├── CHANGELOG.md
│   ├── GENESIS_DASHBOARD.md # Build dashboard (project only)
│   └── /archive/          # Legacy sources, all read-only
│       ├── Control_Document.md
│       ├── Conflating_the_Project_and_the_Product.txt
│       ├── Project_Requirements_and_Functional_Specs_Setup_v1.txt
│       └── ProjectTemplateSystem_v1.md
│       └── /validation/       # Validation procedures, dry runs, emergencies
│           ├── DryRun_Criteria.md
│           ├── Validation_Scripts_Requirements.md
│           └── Emergency_Procedures.md
├── /catalyst/             # Reusable product
│   ├── Catalyst_Framework_v1.md
│   ├── /Templates/        # All controlled templates
│   │   ├── ProjectControl.md
│   │   ├── Dashboard.md
│   │   ├── PRD.md
│   │   ├── FS.md
│   │   ├── PAD.md
│   │   ├── TS.md
│   │   ├── ADR.md
│   │   ├── UG.md
│   │   ├── PDP.md
│   │   ├── TP.md
│   │   ├── CR.md
│   │   └── OnboardingChecklist.md
│   ├── /Metadata/         # SupabaseSchema.sql, GateChecklist.md
│   │   ├── SupabaseSchema.sql
│   │   ├── SupabaseDashboardSchema.sql
│   │   ├── GateChecklist.md
│   │   └── Integration_Specifications.md
│   └── /LifecyclePlans/   # Operational lifecycle management (post-Gate 4)
│       └── Genesis_LifecycleManagement.md
├── /scripts/              # Enforcement logic
│   ├── inject_git_log.sh
│   ├── validate_separation.sh
│   └── /requirements/
└── README.md
2.1 Authority & Ownership Table

Area

SSoT Document

Directory

Status

Authority

Genesis

Genesis_Command.md

/genesis/

Archived post-release

Brian Rogers 



Product

Catalyst_Framework_v1.md

/catalyst/

Active

Brian Rogers 



3. Governance & Change Management
3.1 Approval Authority Structure

### 3.7 Delegation of Authority

Brian Rogers is the sole governance authority for Genesis. He may delegate limited approval or operational responsibilities in writing, with specific scope and duration. All such delegations must be documented here and referenced in the approvals table.

Example:
- Delegate: Jane Doe
- Scope: Task approvals for Milestone "Template Library"
- Duration: 2025-07-16 to 2025-07-23

Brian Rogers:

Sole authority for all file changes to 

Genesis_Command.md and subordinate files.



Final approval on all governance decisions.

Emergency override authority.

Can delegate operational tasks but retains approval authority.

AI Agents (Advisory Only):

Provide recommendations and analysis.

Draft content and proposals.

Execute approved changes.

No independent authority to modify files.




### 3.10 Continuity & Authority Risk Acknowledgment

Brian Rogers is a non-delegable authority. In the event of unavailability, the project halts.

There is no alternate decision-maker. This limitation is acknowledged and accepted as a project safeguard.

Recovery relies on Brian's return or a re-initiation of governance by him. This risk is public, documented, and not mitigated by fallback delegation protocols.

### 3.11 Cybersecurity Governance Framework

To secure Project Genesis under the "Army of One + AI Agents" model, this section defines the cybersecurity governance framework mandated across build and operational phases. It establishes the structure for all cybersecurity-related tasks, templates, and validations—enforceable from Gate 3 onward and traceable through the POAM and Supabase `infra_tasks` and `template_tasks` tables.

This framework ensures that cybersecurity is not bolted on as an afterthought, but rather *baked into the project architecture from the outset*, consistent with foundational principles from CIS Controls IG1, lean security doctrine, and AI/ML risk models.

#### 3.11.1 Scope of Cybersecurity Governance

This framework governs all security-related:
- POAM tasks (Phase 3)
- Agent permissions, sandboxing, access logging
- Template security requirements and change control
- Infrastructure configuration hardening and firewalling
- AI-specific threat mitigation: prompt injection, data leakage, privilege escalation
- Cryptographic agent identity and inter-agent trust models

#### 3.11.2 Source Artifacts

Cybersecurity controls defined here are derived from and extend the following:
- `GnattsAssDetails_CyberSecurityPolicy.txt` — primary discovery document
- `Genesis_POAM.md` — Phase 3 task structure
- CIS Controls v8 Implementation Group 1 (IG1)
- AI-specific controls sourced from OpenAI, NIST AI RMF, OWASP LLM Top 10

#### 3.11.3 Governance Model

- **Brian Rogers** retains full authority over all cybersecurity governance decisions.
- All cybersecurity tasks must be reflected in `Genesis_POAM.md` under Phase 3 and synchronized to Supabase under `infra_tasks` or `template_tasks`.
- All tasks must be explicitly structured with:
  - Level B strategic objective
  - Level C actionable implementation steps
  - Level D validation (Test & Validate)
- All tasks must trace back to this section (`§3.11`) via a `source:` reference in metadata and SQL.
- **No security-relevant logic may be added to the project** unless governed by this section.

#### 3.11.4 Enforcement Rules

- All cybersecurity tasks must end with "Test" and "Validate" subtasks, executed and logged.
- All POAM entries governed by this section must appear in the dashboard under Gate 3 or 4.
- Automated scripts must reject commits that:
  - Introduce security logic not governed by §3.11
  - Skip validation or fail task traceability
- `Genesis_POAM_Tasks_Structured.md` and Supabase task tables must regenerate from this section on every commit.

---

This section forms the single authoritative cybersecurity governance source for Project Genesis and must be referenced explicitly in all derived work. No AI Agent, script, or operator may bypass this structure.

---

## 4.0 Security Architecture & Governance

### 4.1 Security Philosophy
Project Genesis operates under a **security-by-design** mandate where:
- All components implement zero-trust architecture principles
- AI agents operate under strict least-privilege controls
- Security is embedded in templates, not bolted on later
- Continuous validation and monitoring are mandatory

### 4.2 Army of One + AI Agent Security Model
**Threat Model**: Single human operator with privileged AI agents requires:
- Machine identity management for all AI agents
- Isolation and sandboxing of agent operations  
- Input validation and output sanitization for all agent interactions
- Emergency shutdown and access revocation capabilities

### 4.3 AI Agent Security Requirements
All AI agents must implement:
- **Input Validation**: Structured JSON inputs, control character filtering
- **Output Sanitization**: Schema validation, sensitive data scanning
- **Isolation**: Sandboxed execution environments
- **Audit Logging**: Complete input/output logging with agent attribution
- **Emergency Controls**: Immediate access revocation and isolation capabilities

### 4.4 Infrastructure Security Baselines
- CIS Controls IG1 compliance for all systems
- Network segmentation with dedicated AI agent zones
- Encrypted data handling (TLS 1.3+ transit, AES-256 at rest)
- Automated vulnerability scanning and patch management

### 4.5 Governance Authority
Brian Rogers retains sole authority over:
- All security policy modifications
- AI agent privilege assignments
- Emergency access revocation
- Security incident response decisions

---

3.2 Change Request Protocol

All changes must follow this process:

Proposal Phase:

AI agent or human proposes change.

Documents rationale and impact.

References affected files and dependencies.

Utilize the 

ChangeRequest.md template located in /catalyst/Templates/.

Review Phase:

Brian reviews proposal with AI agent input.

Considers impact on separation of concerns.

Evaluates risks and mitigation strategies.

Approval Phase:

Brian approves/rejects with documented rationale.

If approved: 

Genesis_Command.md updated first.

Dependent files updated only 

after SSoT change committed.

Implementation Phase:

Changes implemented in dependency order.

Validation scripts executed.

Results logged in 

CHANGELOG.md.

3.3 Supabase Schema Governance

SupabaseSchema.sql is SUBORDINATE to Genesis_Command.md. It must NOT be modified directly.

All schema changes require:

Approval logged in 

Genesis_Command.md.

Genesis_Command.md updated first.

Matching version noted in 

SupabaseSchema.sql comment header.

Schema change must reference Genesis_Command.md approval.

SQL
-- Controlled by: /genesis/Genesis_Command.md v1.1
-- Approved by: Brian Rogers
-- Last_Updated: YYYY-MM-DD

-- projects table
CREATE TABLE projects (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_code text UNIQUE NOT NULL,
  name text NOT NULL,
  status text NOT NULL CHECK (status IN ('planning', 'in_progress', 'completed', 'on_hold')),
  created_at timestamp WITH time zone DEFAULT now(),
  updated_at timestamp WITH time zone DEFAULT now()
);

-- documents table
CREATE TABLE documents (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES projects(id),
  doc_type text NOT NULL,
  doc_id text UNIQUE NOT NULL,
  status text NOT NULL CHECK (status IN ('draft', 'review', 'approved', 'published', 'archived')),
  last_updated timestamp WITH time zone DEFAULT now()
);

-- gates table
CREATE TABLE gates (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES projects(id),
  gate_number int NOT NULL,
  status text NOT NULL CHECK (status IN ('open', 'approved', 'blocked')),
  approved_by text,
  approved_at timestamp WITH time zone
);

-- change_requests table
CREATE TABLE change_requests (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES projects(id),
  description text NOT NULL,
  status text NOT NULL CHECK (status IN ('pending', 'approved', 'rejected', 'resolved')),
  created_at timestamp WITH time zone DEFAULT now(),
  resolved_at timestamp WITH time zone
);

-- audit_logs table
CREATE TABLE audit_logs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES projects(id),
  doc_id text,
  action text NOT NULL,
  agent_id text,
  timestamp timestamp WITH time zone DEFAULT now(),
  details jsonb
);

-- Enable Row-Level Security on all tables
ALTER TABLE projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE documents ENABLE ROW LEVEL SECURITY;
ALTER TABLE gates ENABLE ROW LEVEL SECURITY;
ALTER TABLE change_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE audit_logs ENABLE ROW LEVEL SECURITY;

-- approvals table
CREATE TABLE approvals (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES projects(id),
  gate_id uuid REFERENCES gates(id),
  status text NOT NULL CHECK (status IN ('pending', 'approved', 'rejected')),
  approved_by text,
  approved_at timestamp WITH time zone DEFAULT now(),
  change_summary text
);

-- dashboard_sync_status table
CREATE TABLE dashboard_sync_status (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES projects(id),
  last_synced_at timestamp WITH time zone DEFAULT now(),
  status text NOT NULL CHECK (status IN ('synced', 'error', 'pending')),
  message text
);

-- governance_state_log table
CREATE TABLE governance_state_log (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  event_type text NOT NULL,
  actor text NOT NULL,
  summary text NOT NULL,
  timestamp timestamp WITH time zone DEFAULT now()
);

-- milestones table
CREATE TABLE milestones (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES projects(id),
  name text NOT NULL,
  target_date date NOT NULL,
  status text NOT NULL CHECK (status IN ('not_started', 'in_progress', 'complete')),
  created_at timestamp WITH time zone DEFAULT now()
);

-- Enable Row-Level Security on all new tables
ALTER TABLE approvals ENABLE ROW LEVEL SECURITY;
ALTER TABLE dashboard_sync_status ENABLE ROW LEVEL SECURITY;
ALTER TABLE governance_state_log ENABLE ROW LEVEL SECURITY;
ALTER TABLE milestones ENABLE ROW LEVEL SECURITY;
3.4 Template Governance

All templates reside in 

/catalyst/Templates/ and are governed by this document.


Template Enforcement Rules:

Must include 

machine-readable YAML front matter.


Must include 

Agent Handoff Block.


May not be altered unless:

Genesis_Command.md is updated.

Gate review is passed.

Authority is logged.

No changes permitted unless approved and updated in Genesis_Command.md first.

Must reference Genesis_Command.md in YAML front matter.

Must be version-locked and pass gate review before use.

Required YAML Front Matter Example:

YAML
---
ssot: /genesis/Genesis_Command.md
template_version: 1.0.0
approval_required_by: Brian Rogers
gate_status: approved
last_updated: YYYY-MM-DD
---
Required Handoff Block (at end of every template):

YAML
# AGENT HANDOFF BLOCK (DO NOT MODIFY MANUALLY)
agent_id: [Agent Name]
timestamp: [YYYY-MM-DDTHH:MM:SSZ]
session_id: [Git SHA or Manual ID]
status: [IN_PROGRESS | COMPLETE | BLOCKED | NEEDS_APPROVAL]
summary: [What was accomplished]
next_action: [What needs to happen next]
next_agent: [Assigned agent name]
blockers: [None or description]
3.5 Gate-Based Approval System

Project progress occurs via 

Gate Reviews, with each gate requiring specific artifacts and explicit approval.


Gate

Artifacts

Criteria

Brian's Sign-off Required

Gate 1

PRD, PAD, Project Folder Initialized 

Structure complete, YAML validated 

Yes 

Gate 2

FS, TS, TP 

Requirements + tests finalized 

Yes 

Gate 3

UG, PDP, CR 

Documentation + deployment reviewed 

Yes 

Gate 4

Dry Run Report, Final Review 

Validation complete, no critical defects 

Yes 

GateChecklist.md must reflect real-time gate status.

No artifact may progress unless marked approved in both:

Supabase (gates table) 

GateChecklist.md 

### 3.8 Lifecycle Management Governance

#### 3.8.1 Lifecycle Plan Authority
The Genesis_LifecycleManagement.md document becomes the authoritative governance source for operational phase (B.1.1-OPS) upon Gate 4 completion. This document:
- Is extracted from the Genesis_POAM.md during Gate 4 transition
- Requires Brian Rogers approval before activation
- Operates independently from archived Genesis build documents
- Maintains reference to Genesis_Command.md for historical context

#### 3.8.2 Operational Change Control
Post-GoLive changes to the Catalyst Framework must follow operational change management:
- All changes require Change Request via ChangeRequest.md template
- Operational Owner performs impact assessment
- Brian Rogers retains final approval authority for all operational changes
- Changes tracked in operational dashboard, not build POAM

#### 3.8.3 Lifecycle-to-Build Separation
Strict separation maintained between:
- **Build Artifacts:** /genesis/ directory (archived post-Gate 4)
- **Operational Artifacts:** /catalyst/LifecyclePlans/ directory (active post-Gate 4)
- **Dashboard Governance:** Separate dashboards for build vs. operational phases

### 3.9 Infrastructure Tracking

All infrastructure tasks that support Genesis execution — such as dashboard HTML updates, Supabase schema creation, and task orchestration systems — shall be explicitly tracked under Gate 2 of the POAM (phases 2.1-2.14).

**Phase 2 Infrastructure Tasks:**
- 2.1: Template Engineering & Creation Framework
- 2.2: Enhanced Infrastructure & Automation  
- 2.3: Enhanced Dashboard Creation & Governance Integration
- 2.4: Comprehensive Lifecycle Management Plan
- 2.5: Local Supabase Governance Integration
- 2.6: Add Infra Task Governance to SSoT
- 2.7: Add Infra Activity Log Entries
- 2.8: Confirm Infra Task Visibility in Dashboard
- 2.9: Framework Adoption Guide & Training Materials
- 2.10: Governance Enforcement Hooks & Automation Protocols
- 2.11: Data Migration & Rollback Framework
- 2.12: Disaster Recovery & BCP Implementation
- 2.13: Security & Threat Management Framework
- 2.14: Testing Infrastructure & Automation Environment

These tasks are stored in the `infra_tasks` table in Supabase and visualized in the Genesis Dashboard under Gate 2 alongside core POAM tasks.

**Gate Linkage Rules for Infrastructure Tasks:**
All infrastructure changes must be:

1.  Assigned `phase_id: 2` and `gate: "Gate 2"`.
2.  Include `source` reference to this section (`Genesis_Command.md §3.9`).
3.  Scoped and defined with a clear phase and owner.
4.  Represented in the Genesis Dashboard under Gate 2.
5.  Logged in the Genesis Project Log upon execution.
6.  End with **Test** and **Validate** subtasks per governance requirements.
7.  Aligned with governance described in this `Genesis_Command.md` file.

This ensures infrastructure buildout is first-class and governed like any other deliverable.

4. Automation, Validation & Enforcement
4.1 Automated Controls

Located in /scripts/:

validate_structure.sh

check_conflation.sh

validate_yaml_headers.sh

inject_git_log.sh (Genesis only) 


Pre-commit hooks based on these scripts will:

Block edits to archived files and 

Genesis_Command.md (once FINAL).


Validate 

Genesis_Command.md structure.


Check for conflation (e.g., 

/genesis/ content in /catalyst/).


Prevent simultaneous edits to both project and product control docs.



4.2 Validation Scripts

validate_separation.sh: Audits for project/product cross-contamination.


Link checker: Ensures all Markdown links are functional.


Template validator: Confirms required front matter and handoff blocks.


No Undocumented Work: All work must be documented and tracked. Any deviation from process must be logged and resolved via Change Request.

4.3 Failure Response

Failure Type

Action Required

Schema Drift

Revert, isolate branch, require audit 

Template Tampering

Lock repo, require manual override 

Invalid Gate Skip

Block commit, escalate to audit protocol 

### 4.4 Governance Enforcement Hooks

All files subordinate to `Genesis_Command.md` (the Single Source of Truth) must be governed by automated enforcement mechanisms to maintain alignment, audit traceability, and semantic consistency across the project.

#### 4.4.1 Supporting File Regeneration

Any file that is derived from, reflects, or supports content in `Genesis_Command.md` or `Genesis_POAM.md` must be regenerated automatically at the time of Git commit using deterministic automation.

**Examples of governed files:**
- `Genesis_POAM_Tasks_Structured.md`
- Dashboard summary data sources
- Supabase insert scripts (e.g., `template_tasks`, `infra_tasks`)
- Precompiled audit exports
- Machine-readable derivative templates

Manual edits to these files are explicitly prohibited.

#### 4.4.2 Enforcement Mechanism

All commits modifying the SSoT or POAM must trigger:
- Automated regeneration of dependent artifacts
- Git auto-staging (`git add`) of changed files
- Structural and semantic validation scripts

The `.git/hooks/pre-commit` mechanism or CI/CD enforcement is required. A commit is blocked if:
- Regeneration fails
- Validation fails
- Derived files are stale or missing

#### 4.4.3 Compliance Requirements

Every derived file must:
- Be marked `DO NOT EDIT MANUALLY`
- Include the last synced Git SHA (if applicable)
- Be traceable to its source file in metadata
- Be tracked in the POAM as a governed artifact

Failure to comply constitutes a violation of §4.2 Validation Protocols and §6.1 Anti-Conflation Controls.

#### 4.4.4 Supabase Synchronization Enforcement

All derived artifacts intended for live runtime use (e.g., dashboards, agent orchestration) must synchronize automatically from governed structured source files. For the POAM, this includes mandatory propagation of Genesis_POAM_Tasks_Structured.md into the Supabase poam_tasks table via CI/CD pipeline or local governance hook.

As part of this enforcement, a post-sync validation check must be executed after each successful synchronization. This check compares Supabase contents against the structured POAM file to verify:

- Task count alignment
- Status field accuracy (e.g., known updates such as Task 2.1.1.1)
- Hierarchical fidelity via task_id and parent_id
- Timestamp consistency reflecting most recent commit

Any mismatch shall block the commit and trigger governance review. Validation script must run automatically post-sync and emit results to a log dashboard tile for visual confirmation.

### 4.5 Multi-Artifact Synchronization Enforcement

In addition to the POAM, all governed project artifacts must follow a unified synchronization and validation pipeline to ensure consistency, integrity, and runtime reliability. This section mandates the creation of structured derivatives, validation scripts, and Supabase synchronization tables for all declared governed files.

#### 4.5.1 Scope

Governed artifacts subject to this enforcement include, but are not limited to:
- Lifecycle Management Plan
- Project Activity Logs
- Template Registries
- Shift Change SOPs
- Governance Framework Indexes

#### 4.5.2 Structure and Derivation Rules

Each governed file must:
- Be authored in a tracked markdown format as part of the SSoT
- Generate a structured derivative (e.g., .md, .json, .csv) via an automated script
- Be marked "DO NOT EDIT MANUALLY" if derived

#### 4.5.3 Supabase Synchronization Requirements

Each structured derivative must sync to its own Supabase runtime table with:
- Required indexes
- Row Level Security (RLS) enforcement
- Anonymous read access (or stricter as defined per use case)
- Authenticated write access for automated sync

#### 4.5.4 Post-Sync Validation Protocol

Each artifact must implement a validation script that:
- Verifies data row alignment
- Confirms structural and referential integrity
- Logs results to a dashboard tile
- Blocks commits if critical validation fails

#### 4.5.5 Dashboard Integration

The Genesis Dashboard must display:
- Live sync/validation status for each governed file
- Visual indicators for errors or outdated status
- Timestamp of last validation

#### 4.5.6 Enforcement

All new artifacts introduced under Genesis governance must conform to this section. Violations block commits via pre-commit hooks and must be resolved prior to task approval.

5. Industrial-Grade Framework Specifications
5.1 Supabase Schema (Reference & Governance)

See 

/catalyst/Metadata/SupabaseSchema.sql for full SQL.

All changes must be approved in 

Genesis_Command.md first.
SupabaseDashboardSchema.sql contains the enhanced schema needed for dashboard governance, including triggers, RLS, and validation logic. All updates are subordinate to Genesis_Command.md §9.6 and must be version-locked.
5.2 Template Library

All templates in Markdown, with machine-readable YAML, agent handoff block, standard sections, version history, and cross-linking.

Templates reside in 

/catalyst/Templates/ and are subordinate to Genesis_Command.md.

5.3 Agent Handoff Protocol

The 

AGENT HANDOFF BLOCK YAML structure is mandatory at the end of all Markdown files in the Catalyst Framework for seamless AI workflow.


5.4 Automation & Git Log Injection

inject_git_log.sh is used for auto-injecting commit logs into Genesis build artifacts.

Not used in product templates.

6. Anti-Conflation Controls & Emergency Protocols
6.1 Meta-Problem Solution

The Catalyst Framework includes built-in controls to prevent future users from repeating the original conflation mistakes.


Mandatory Project Declaration (in all ProjectControl.md templates):

Markdown
## 0.0 PROJECT DECLARATION (MANDATORY - DO NOT SKIP)
*This section enforces separation of project from product and must be completed before any work begins.*

**This Project's Name (The Build Effort):** [e.g., Project Phoenix]
**This Project's Deliverable (The Product):** [e.g., Phoenix Mobile App v1.0]
**Confirmation:** I acknowledge that this ProjectControl.md tracks the PROJECT execution, not the PRODUCT features.
**Signed:** [Name] **Date:** [YYYY-MM-DD]
Template-Level Controls:

Every template includes conflation warnings.

Mandatory separation checklists.

References back to governance principles.

Validation prompts before proceeding.

Validation scripts audit for conflation in all new projects.


6.2 Emergency Separation Protocol

If contamination or version conflation is detected:


STOP all work immediately.

Run validation and audit scripts.

Separate concerns using 

Genesis_Command.md as reference.

Validate separation before resuming work.

Update anti-conflation controls and document lessons learned.

7. Plan of Action & Milestones (POAM)
7.1 Build Execution Plan

Governance Foundation ✅ COMPLETE

Establish SSoT structure and authority (

Genesis_Command.md).

Codify lifecycle and separation logic.

Archive legacy documents with clear warnings.

Core Template Development 🟡 IN PROGRESS

Create all template files in 

/catalyst/Templates/.

Populate with industrial-grade specifications.

Implement agent handoff protocols and metadata blocks.

Owner: AI Team with Brian's approval.

Metadata & Infrastructure 🟡 IN PROGRESS

Deploy Supabase schema with all required tables.

Create comprehensive validation procedures.

Set up automation script requirements.

Owner: Brian with AI support.

Validation Framework ⏸️ PENDING

Develop comprehensive testing procedures.

Create validation scripts and requirements.

Establish dry run criteria and procedures.

Owner: AI Team with Brian's approval.

System Validation ⏸️ PENDING

Execute full dry run using Catalyst Framework.

Validate all templates and processes.

Confirm anti-conflation controls effectiveness.

Owner: Brian with AI support.

Release & Archive ⏸️ PENDING

Final validation of all deliverables.

**Extract and approve Genesis_LifecycleManagement.md**

**Activate operational lifecycle dashboard**

**Transfer operational authority to designated owner**

Archive Project Genesis build folder.

Release Catalyst Framework v1.0.

Owner: Brian.

7.2 Milestone Status Tracker

| Milestone                   | Target Date | Status        | Owner  | Gate | Artifact             | Source | Blockers | Brian's Approval Status |
|----------------------------|-------------|--------------|--------|------|----------------------|--------|----------|------------------------|
| SSoT & Governance Complete | 2025-07-14  | ✅ Complete   | Brian  | 1    | Genesis_Command.md   | §3.2   | None     | ✅ Approved            |
| Template Library Complete  | TBD         | 🟡 In Progress| AI Team| 2    | /catalyst/Templates/ | §5.2   | Template creation | ⏸️ Pending      |
| Supabase Schema Deployed   | TBD         | ⏸️ Pending    | Brian  | 2    | SupabaseSchema.sql   | §3.3   | Template completion | ⏸️ Pending    |
| Validation Framework Ready | TBD         | ⏸️ Pending    | AI Team| 3    | Validation_Scripts_Requirements.md | §4.2 | Infrastructure | ⏸️ Pending |
| Dry Run Successful         | TBD         | ⏸️ Pending    | Brian  | 4    | DryRun_Criteria.md   | §6.2   | All components | ⏸️ Pending         |
| Framework Released v1.0    | TBD         | ⏸️ Pending    | Brian  | 4    | Catalyst_Framework_v1.md | §9.1 | Dry run success | ⏸️ Pending      |

### 7.3 Data Migration & Continuity Protocols

All Supabase schema changes must be accompanied by:

- Full data backup snapshot pre-migration
- Migration script with rollback database plan
- **validate_data_integrity.sh** to verify migration correctness
- Triggered rollback execution protocol if validation fails
- Change request approval (per §3.2) required for all migrations or rollbacks

### 7.4 Disaster Recovery & Business Continuity (DR/BCP)

Project Genesis must define and maintain:

- Full-system backup cadence (minimum: weekly)
- Emergency recovery path using local Supabase and offline repo cloning
- RTO (Recovery Time Objective): 24 hours
- Emergency communication steps (restore email/Supabase/Git)
- Action log template for DR events added to POAM

### 7.5 Security Incident & Threat Response Governance

In addition to Catalyst's product-level security:

- Genesis must maintain a project threat model
- Implement **penetration testing validation scripts**
- Enable Git commit monitoring for anomalous activity
- Define incident response SOP: detection, staging, rollback, log generation
- Encrypt `.env` and config-related Supabase secrets via CI pipeline

### 7.6 Testing Infrastructure & Validation Environment Requirements

"Test & Validate" is meaningless without infrastructure.

Project Genesis mandates:

- Defined semantic test environments (dev, staging, test)
- Automated test runners and test data generation queues
- Cleanup job after each test run
- `test_env_config.yaml` must define environment config
- Testing asset traceability implemented in POAM and Supabase

8. Risk Management & Continuous Improvement
8.1 Identified Risks & Mitigation

Risk

Mitigation

Drift

Change only via Genesis_Command.md approval 

Schema Conflict

All changes gated + version-locked 

Template Tampering

Pre-commit validation, agent alerts 

Agent Overreach

Authority matrix locked, YAML validated 

Future Conflation

Built-in controls in Catalyst Framework templates 

8.2 Continuous Improvement

Quarterly Review: Assess template/process effectiveness.

Lessons Learned: Log all insights in Genesis_Command.md.

Framework Evolution: New versions require a new Genesis project and SSoT.

9. Handoff & Archival Gate
9.1 Release Validation Checklist

Brian's Final Approval Required for Each Item:

Templates & Documentation:

[ ] All template files created and validated in 

/catalyst/Templates/.

[ ] Catalyst_Framework_v1.md complete and accurate.

[ ] All internal links verified and functional.

[ ] Documentation in 

/catalyst/ is Genesis-free.

[ ] Brian's approval: [ ] Granted [ ] Pending

Infrastructure & Automation:

[ ] Supabase schema deployed and tested.

[ ] GateChecklist.md finalized and operational.

[ ] All validation script requirements defined.

[ ] Anti-conflation controls tested and effective.

[ ] Brian's approval: [ ] Granted [ ] Pending

System Validation:

[ ] Complete dry run executed successfully.

[ ] All templates tested in real project scenario.

[ ] Framework can be used independently.

[ ] No dependencies on Genesis project files.

[ ] Brian's approval: [ ] Granted [ ] Pending

Archival Preparation:

[ ] Genesis_Command.md marked as FINAL.

[ ] All build artifacts consolidated in 

/genesis/.

[ ] Product folder clean of build-specific content.

[ ] Archive warnings implemented.

[ ] Brian's final sign-off: [ ] Granted [ ] Pending

9.2 Formal Handoff Process

Prerequisites:

All checklist items approved by Brian ✅.

Dry run successful with independent project ✅.

Product deployable without Genesis dependencies ✅.

Documentation complete and Brian-approved ✅.

Archival Actions (Brian's Authority Required):

Mark 

Genesis_Command.md as FINAL and READ-ONLY.

Archive entire 

/genesis/ directory.

Tag Git repository with v1.0 release.

Deliver 

/catalyst/ as standalone Catalyst Framework v1.0.

10. Historical Context & Archive References
10.1 Source Document Integration Summary

Content from the following original documents has been integrated and synthesized into this Genesis_Command.md:

Control_Document.md: Gate methodology, change control, Git integration, project structure.

Conflating_the_Project_and_the_Product.txt: Lifecycle model and separation theory.

Project_Requirements_and_Functional_Specs_Setup_v1.txt: Supabase specs, metadata rules.

ProjectTemplateSystem_v1.md: Template logic, directory structure.

10.2 Archived Documents Location

All original source documents are preserved in 

/genesis/archive/ for historical context only.

Control_Document.md → Historical project tracking.

Conflating_the_Project_and_the_Product.txt → Problem analysis and solution rationale.

Project_Requirements_and_Functional_Specs_Setup_v1.txt → Original comprehensive requirements.

ProjectTemplateSystem_v1.md → Historical overview and build log.

11. Appendix
11.1 Glossary

Term

Meaning

SSoT

Single Source of Truth 

PRD

Product Requirements Document 

FS

Functional Specification 

PAD

Project Architecture Document 

TS

Technical Specification 

UG

User Guide 

ADR

Architecture Decision Record 

PDP

Project Deployment Plan 

TP

Test Plan 

CR

Change Request 

POAM

Plan of Action & Milestones 

11.2 Contact & Escalation

Primary Authority: Brian Rogers
For Emergencies: Contact Brian immediately
For Clarifications: Submit via AI agent with clear escalation flag
For Approvals: All requests must go through Brian

### 9.10 Gate Validation Protocol

All milestones and tasks linked to a governance gate MUST pass the following conditions before being marked "complete":

- Gate must be marked `approved` in Supabase.gates table
- Artifact must be present and valid (minimum YAML, correct filename, content completeness)
- Approver must be `Brian Rogers` or an authorized delegate as defined in §3.7

Automated enforcement scripts will validate these conditions and block dashboard updates otherwise.

### 9.11 Approval Override Governance

Overrides are permitted only under emergency or exceptional conditions. The following process is mandatory:

- Initiated via Change Request (see §8.2.3)
- `approvals` table must log: override flag, reason, authorizing approver, timestamp
- Dashboard will show ⚠️ warning next to overridden item
- Genesis_Command.md §8.2.4 must be updated with override summary
- All overrides must be reviewed at the next governance gate review

### 9.12 Artifact Completion Standards

A document is considered “complete” only when:

- All required YAML frontmatter fields are populated
- Document passes structural validation (schema-specific)
- Final signature block is included (see §4.3.2)
- It is stored in the correct project directory (e.g., /genesis/ or /templates/)
- Its version is recorded in Supabase.approvals.change_summary

If any of these are missing, the status remains “in_progress”.

### 9.13 Dashboard Template Cloning Protocol

When instantiating a new Catalyst project:

- Clone the Dashboard Template (`/templates/Dashboard.html`)
- Perform the following validation checks:
  - All `Genesis` references removed (text, links, metadata)
  - Replace project code with `{{PROJECT_CODE}}` variable
  - Redirect Supabase connections to new instance
  - Run `check_dashboard_conflation.sh` — must return zero Genesis residues
- Governance must approve the cloned dashboard before activation

### 9.14 Dashboard Audit Trail Requirements

Each dashboard must expose a real-time view of the last 5 changes, sourced from Supabase.audit_logs.

Display must include:
- Timestamp
- Entity (gate, milestone, task)
- Change summary
- Actor (human/system)
- Validation status

A “View Full Log” link must connect to the full audit record for the project.

### 9.15 Task-Gate Linkage Requirements

Each task in the Supabase `tasks` table must contain a `gate_id` field referencing a valid `id` in the `gates` table.

This linkage:
- Ensures traceability between implementation work and approval gates.
- Enables validation logic to verify that no task proceeds without formal governance.
- Supports automated dashboard rendering and enforcement logic under §9.0.3.

This schema requirement is enforced by:
- A foreign key constraint in Supabase (see SupabaseSchema.sql).
- Validation scripts under /scripts/.
- Real-time validators embedded in GENESIS_DASHBOARD.html.

No task may be marked “done” or “complete” unless its corresponding gate has `status = 'approved'` in Supabase and has passed all criteria defined in §9.10.

### 9.16 Task Decomposition & Subtask Traceability

Some implementation tasks involve multiple distinct execution steps (e.g., front-end display logic, back-end policy enforcement, documentation updates). In these cases:

- Tasks must be decomposed into atomic subtasks, each representing a separate action unit.
- Subtasks may be stored in a dedicated `subtasks` table linked to `tasks.id`, or as structured JSON within a `details` field on the `tasks` table.
- The dashboard must support drill-down visibility to list and display subtask status under each parent task.
- A parent task may not be marked `done` unless all subtasks are marked `done`.
- Governance approval is invalid if any approved gate includes tasks marked `done` but containing incomplete subtasks.

This rule ensures accurate representation of partial implementation and enforces execution-level traceability within governance reviews.

### 9.17 Lifecycle Plan Extraction Protocol

At Gate 4, the following lifecycle transition procedures are mandatory:

#### 9.17.1 Pre-Activation Requirements
- [ ] Genesis_LifecycleManagement.md extracted from POAM and approved by Brian Rogers
- [ ] Operational Owner assigned and trained
- [ ] Lifecycle dashboard deployed and tested
- [ ] All monitoring systems operational
- [ ] Emergency procedures validated

#### 9.17.2 Transition Execution
- [ ] Archive Genesis_POAM.md and build dashboard (read-only status)
- [ ] Activate Genesis_LifecycleManagement.md as operational SSoT
- [ ] Deploy operational dashboard linked to lifecycle plan
- [ ] Transfer Supabase governance from genesis_* tables to lifecycle_* tables
- [ ] Execute operational readiness test scenarios

#### 9.17.3 Validation Criteria
- [ ] Operational dashboard displays real-time lifecycle status
- [ ] All operational procedures tested successfully
- [ ] Stakeholder communication channels established
- [ ] Brian Rogers confirms operational transition complete

### 9.18 Semantic Versioning & Compatibility Governance

All major governed artifacts (Catalyst templates, Genesis_Command.md, POAM) must:

- Use **semantic versioning** (major.minor.patch)
- Maintain backward compatibility documentation on each patch
- Explicitly document upgrade path from each minor version
- Validate all version.UPGRADE.md before release of any bump
- Reject gate approval if compatibility undefined

### 9.19 Integration Validation & API Contract Testing

All functional interfaces between Genesis components (AI ↔ Supabase, Scripts ↔ Dashboard) must be:

- Listed in Integration_Specifications.md
- Tested regularly via defined CI runner
- Bound by **validate_api_contracts.sh**
- Include failure fallback scenarios (e.g., if Supabase API fails, retry queue triggers)
- Logged to audit trail under `integration_failures`

### 9.20 Meta-Validation Framework

Every validation script (e.g., validate_structure.sh) is itself:

- Required to have a test runner verifying false positive/negative thresholds
- Tracked in `validation_script_log` (new Supabase table)
- Auto-validates on each update using `validate_validators.sh`
- Can be bypassed by Brian only via documented emergency override (Genesis_Command.md §9.11)

---

## Phase 2.5 Execution Plan - Integrated Recommendations

This execution phase integrates validated recommendations from dGemini and Perplexity into a cohesive, production-grade implementation plan for the GENESIS Dashboard. It ensures traceability, governance, and technical clarity.

### 🧩 Scope
Implement a modular, auditable dashboard framework connected to Supabase for live project tracking, approvals, and milestone validation.

---

### ✅ Confirmed Prior Work (Foundation Complete)
- GENESIS_DASHBOARD.html created and versioned
- Governance artifacts committed: Genesis_Command.md, POAM, Decision_Log
- Supabase schema and tables created (projects, tasks, approvals, gates, etc.)
- RLS enabled and tested
- Project is under GitHub source control with tag `v0.1.0-alpha`

---

### 🔧 Workstream 1: Supabase Integration

**Objective:** Read from live Supabase tables and display real-time dashboard status.

- [ ] Embed Supabase JS Client using secured anon key
- [ ] Implement `projects`, `tasks`, `approvals` fetch and render
- [ ] Gate status indicator from `gates` table logic
- [ ] Read-only version complete and tested in browser

---

### 🧠 Workstream 2: Componentization and Architecture (Perplexity)

**Objective:** Ensure dashboard is modular, extensible, and not hardcoded.

- [ ] Create `<supabase-connector.js>` to centralize DB logic
- [ ] Isolate rendering logic in `<dashboard-render.js>`
- [ ] Define interface contracts for `project`, `task`, `gate`, and `approval` rows
- [ ] Export versioned build to `public/` or `dist/` for deployment

---

### 🛡️ Workstream 3: Governance Reinforcement (dGemini)

**Objective:** Maintain traceable, auditable, and non-conflated project separation.

- [ ] Enforce that GENESIS dashboard components only reference `genesis_*` tables
- [ ] Create `dashboard_change_log` table in Supabase for config change audits
- [ ] Validate no Catalyst-linked schema is referenced in dashboard logic
- [ ] Run `check_dashboard_conflation.sh` pre-push

---

### 📊 Workstream 4: UX + Operator Log (Integrated)

**Objective:** Ensure operators (like Brian) can see what's happening and write logs.

- [ ] Make `GenesisDashBoardDiscussion.txt` live-editable from dashboard (Phase 3)
- [ ] Add section showing current user (anon) and role
- [ ] Display RLS result for current user scope (i.e. can they approve?)
- [ ] Summary banner: `[4 projects] [7 gates open] [3 approvals pending]`

---

### 🚦Exit Criteria for Phase 2.5
- Live data shown in browser from Supabase
- No Catalyst references in source
- Logs, project control, and schema match Genesis_Command.md
- Tag: `v0.2.0-beta`

---

END OF DOCUMENT

This Genesis_Command.md serves as the complete and authoritative record for Project Genesis. Upon project completion, this document will be archived as a read-only historical record. All authority rests with Brian Rogers.



Document Status: Active | Approval Required By: Brian Rogers | Last Updated: 2025-07-19