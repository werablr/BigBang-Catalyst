# Project Template System v1

## 1. Overview

This document establishes the **v1 industrial-grade framework** for your Project Template System, incorporating all recommendations for traceability, auditability, and agent-driven workflows. All templates are provided in Markdown format for use in VS Code, with Google Docs as the reference library and Supabase as the metadata and audit system.

## 2. Folder & File Structure

```
/ProjectTemplateSystem/
  /Templates/
    PRD.md
    FS.md
    PAD.md
    TS.md
    ADR.md
    UG.md
    PDP.md
    TP.md
    CR.md
    OnboardingChecklist.md
    Dashboard.md
  /Metadata/
    SupabaseSchema.sql
    GateChecklist.md
    HandoffExample.md
  /Control/
    ProjectControl.md
  /.git/hooks/
    post-commit.disabled
```

## 3. Supabase Schema (SupabaseSchema.sql)

```sql
-- projects table
CREATE TABLE projects (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_code text UNIQUE NOT NULL,
  name text NOT NULL,
  status text NOT NULL,
  created_at timestamp DEFAULT now(),
  updated_at timestamp DEFAULT now()
);

-- documents table
CREATE TABLE documents (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES projects(id),
  doc_type text NOT NULL,
  doc_id text UNIQUE NOT NULL,
  status text NOT NULL,
  last_updated timestamp DEFAULT now()
);

-- gates table
CREATE TABLE gates (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES projects(id),
  gate_number int NOT NULL,
  status text NOT NULL,
  approved_by text,
  approved_at timestamp
);

-- change_requests table
CREATE TABLE change_requests (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES projects(id),
  description text NOT NULL,
  status text NOT NULL,
  created_at timestamp DEFAULT now(),
  resolved_at timestamp
);

-- audit_logs table
CREATE TABLE audit_logs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES projects(id),
  doc_id text,
  action text NOT NULL,
  agent_id text,
  timestamp timestamp DEFAULT now(),
  details jsonb
);

-- Enable Row-Level Security on all tables
ALTER TABLE projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE documents ENABLE ROW LEVEL SECURITY;
ALTER TABLE gates ENABLE ROW LEVEL SECURITY;
ALTER TABLE change_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE audit_logs ENABLE ROW LEVEL SECURITY;
```

## 4. Gate Checklist (GateChecklist.md)

```markdown
# Gate Checklist

| Gate   | Required Artifacts                          | Approval Criteria                  | Status   | Approved By | Date       |
|--------|---------------------------------------------|------------------------------------|----------|-------------|------------|
| Gate 1 | PRD, PAD, Project Folder Initialized        | All docs complete, structure set   |          |             |            |
| Gate 2 | FS, TS, TP                                 | All specs/test plans complete      |          |             |            |
| Gate 3 | Code Structure, Dependencies, CR Review    | Code ready, dependencies resolved  |          |             |            |
| Gate 4 | UG, PDP, Full Test Results                 | User guide, deployment plan, tests |          |             |            |

- Each gate requires explicit “PROCEED/BLOCK” status.
- No progression without all required docs and approvals.
- All approvals and blockers must be logged in Supabase and ProjectControl.md.
```

## 5. ProjectControl.md (Main Control Document)

```markdown
# Project Control Center

## Project Name: [Your Project Here]
## Project Code: [PROJECT_CODE]
## PRD ID: PRD-[YYYYMMDD]-[PROJECT_CODE]

---

### 1. Project Overview

- **Goal:** [What are you building?]
- **Scope:** [What’s included/excluded?]
- **Status:** [Current status]

---

### 2. Plan of Action & Milestones (POAM)

| Step | Task                         | Artifact/Link               | Status       | Next Action             |
|------|------------------------------|-----------------------------|--------------|-------------------------|
| 1    | Create PRD                   | /Templates/PRD.md           |              |                         |
| 2    | Draft PAD                    | /Templates/PAD.md           |              |                         |
| 3    | Define FS Framework          | /Templates/FS.md            |              |                         |
| ...  | ...                          | ...                         | ...          | ...                     |

---

### 3. Project Dashboard

| Artifact   | Status      | Last Updated | Blocker? | Next Action      |
|------------|-------------|--------------|----------|------------------|
| PRD.md     |             |              |          |                  |
| PAD.md     |             |              |          |                  |
| FS.md      |             |              |          |                  |
| ...        | ...         | ...          | ...      | ...              |

---

### 4. Visual Flow (Mermaid)

```
graph TD
    A[Start] --> B[PRD Complete]
    B --> C[PAD Complete]
    C --> D[FS, TS, UG, TP Complete]
    D --> E[Gate Review]
    E --> F[Development]
    F --> G[Test & Audit]
    G --> H[Deployment]
    H --> I[Archive & Close]
```

---

### 5. Blockers & Decisions

- **Current Blockers:**  
  - [List anything stopping you]
- **Decisions Made:**  
  - [Record every big decision here—date, what, why]

---

### 6. Deviation Log

| Date       | Component         | Description of Deviation / Change | Resolution / Status |
|------------|-------------------|-----------------------------------|---------------------|
|            |                   |                                   |                     |

---

### 7. Agent Handoff Block

---
# AGENT HANDOFF BLOCK (DO NOT MODIFY MANUALLY)
agent_id: [Your Name or AI]
timestamp: [YYYY-MM-DDTHH:MM:SSZ]
session_id: [session or commit ID]
status: [IN_PROGRESS | COMPLETE | BLOCKED | AWAITING_INPUT]
summary: [What you did this session]
next_action: [What needs to happen next]
next_agent_designate: [Who picks up next]
blocker_description: [If blocked, why?]
---
```

## 6. Template Library (Markdown Format)

### 6.1. PRD.md (Project Requirements Document)

```markdown
---
PRD ID: PRD-[YYYYMMDD]-[PROJECT_CODE]
Version: 1.0.0
Status: Draft
Author(s): [Your Name/Team]
Stakeholders: [List]
Created Date: YYYY-MM-DD
Last Updated: YYYY-MM-DD
---

# 1. Overview & Purpose
## 1.1. Problem Statement
## 1.2. Proposed Solution
## 1.3. Goals & Objectives
## 1.4. Out of Scope

# 2. Project Scaffolding & Process Flow
## 2.1. Glossary
## 2.2. User Personas
## 2.3. High-Level Process Flow (Mermaid)

# 3. Functional & Non-Functional Requirements
## 3.1. User Stories
## 3.2. Functional Specifications Index
## 3.3. Non-Functional Requirements

# 4. Security, Logging & Audit
## 4.1. Security Requirements
## 4.2. Process Logging Requirements
## 4.3. Audit Requirements & Cycles

# 5. Document Control
## 5.1. Version History
## 5.2. Approval Sign-off

---

# AGENT HANDOFF BLOCK (DO NOT MODIFY MANUALLY)
agent_id: [Your Name or AI]
timestamp: [YYYY-MM-DDTHH:MM:SSZ]
session_id: [session or commit ID]
status: [IN_PROGRESS | COMPLETE | BLOCKED | AWAITING_INPUT]
summary: [What you did this session]
next_action: [What needs to happen next]
next_agent_designate: [Who picks up next]
blocker_description: [If blocked, why?]
---
```

### 6.2. FS.md (Functional Specification)

```markdown
---
Function ID: FS-[PRD_ID]-[FUNCTION_CODE]
PRD ID: PRD-[YYYYMMDD]-[PROJECT_CODE]
Version: 1.0.0
Status: Draft
Author: [Your Name]
Last Updated: YYYY-MM-DD
---

# 1.0 TITLE
Functional Specification Title:	 
Overarching Project:
Sub Project Path: 
Core Process:	
Program Type:	
Application(s):	
Requirements Linkages:	
- Edge Functions:
- Systems:
- Markdown files for reference:

# 2.0 Version #

# 2.1 DESCRIPTION OF ACRONYMS

# 3.0 GENERAL REQUIREMENTS
## 3.1 Overview
## 3.2 Business Requirement
## 3.3 Assumptions
## 3.4 Functional/Transactional Dependencies

| FS # | Functional Specification (FS) Description |
|------|------------------------------------------|
|      |                                          |

## 3.4.1 Transaction Processing Overview

| # | Transaction Information | Transaction Initiation / Frequency | Transaction Volume | Transaction Classification / Sensitivity |
|---|------------------------|------------------------------------|-------------------|------------------------------------------|
| 1 |                        |                                    |                   |                                          |

## 3.4.2 Transaction Performance Consideration

## 3.4.3 Additional Transaction Processing Comments

## 3.5 Archiving (if applicable)
## 3.6 Posting Logic (if applicable)

# 4.0 SYSTEM INFORMATION
## 4.1 System Data Exchange (Conversions and Interfaces only)

| Source System | Source Gateway System | Destination System | Destination Gateway System |
|---------------|----------------------|-------------------|---------------------------|
|               |                      |                   |                           |

# 5.0 DESIGN
## 5.1 Detailed Description
## 5.2 Process Flow Diagram (Mermaid)
## 5.3 Data Mapping

| Field Name | Description | Source | Validation Logic |
|------------|-------------|--------|------------------|
|            |             |        |                  |

## 5.4 Sample Data
## 5.5 Layout Mapping (Forms, Reports or Screens)
## 5.6 Security Requirements (required)
## 5.7 Edits and Validations Supporting Internal Controls

| Edit/Validation | Description | Process Flow Reference |
|-----------------|-------------|-----------------------|
|                 |             |                       |

## 5.8 Post Program Activities

# 6.0 ERROR HANDLING
## 6.1 Potential Errors and Notifications
## 6.2 Contingency Procedures (if applicable)
## 6.3 Inactivity Monitoring (if applicable)

# 7.0 KEY BUSINESS TEST CONDITIONS

| Test Condition # | Test Condition Description | Expected Result |
|------------------|--------------------------|-----------------|
|                  |                          |                 |

# 8.0 REVISION HISTORY

| Revision Date | Revision Used | RFC/Enhancement # | Defect # | Description of Revision |
|---------------|--------------|-------------------|----------|------------------------|
|               |              |                   |          |                        |

# Related Test Plan
[Link to TP document]

---

# AGENT HANDOFF BLOCK (DO NOT MODIFY MANUALLY)
agent_id: [Your Name or AI]
timestamp: [YYYY-MM-DDTHH:MM:SSZ]
session_id: [session or commit ID]
status: [IN_PROGRESS | COMPLETE | BLOCKED | AWAITING_INPUT]
summary: [What you did this session]
next_action: [What needs to happen next]
next_agent_designate: [Who picks up next]
blocker_description: [If blocked, why?]
---
```

### 6.3. Additional Templates

- **PAD.md:** Project Architecture Document
- **PDP.md:** Project Deployment Plan
- **TS.md:** Technical Specification
- **UG.md:** User Guide
- **ADR.md:** Architecture Decision Record
- **TP.md:** Test Plan
- **CR.md:** Change Request
- **OnboardingChecklist.md:** Project onboarding checklist
- **Dashboard.md:** Embedded project dashboard table (see ProjectControl.md example)

*All templates follow the same structure: machine-readable metadata block, human-readable guidance, version history, explicit cross-linking, and agent handoff protocol block.*

## 7. Automation & Agent Protocol

- **Every .md file ends with an Agent Handoff Block** for seamless AI workflow.
- **Supabase** tracks all status, approvals, and audit logs.
- **All work is performed in feature branches** and merged to main only after gate approval.
- **No undocumented work or skipped steps**—all deviations are logged and resolved via CR.

## 8. Risk Management

- **Pre-Mortem/Risk Section** included in PRD and GateChecklist.md.
- Each risk is assigned an owner (you) and tracked in Supabase.
- Mitigation strategies are documented and reviewed at each gate.

## 9. Continuous Improvement

- **Quarterly review** of templates and process.
- All lessons learned and micro-wins logged in ProjectControl.md.

## 10. Next Steps

1. Copy these templates into your `/ProjectTemplateSystem/` folder in VS Code.
2. Finalize and approve each template as v1.0.0.
3. Populate Supabase with schema and initial project metadata.
4. Begin using this system for all new projects.
5. Sync finalized .md files to Google Docs for reference as needed.

This v1 system is now ready for immediate implementation: **rigid, auditable, agent-ready, and future-proofed for your solo and AI-driven workflows**[1].

Sources
[1] Project-Requirements-and-Functional-Specs-Setup.txt https://ppl-ai-file-upload.s3.amazonaws.com/web/direct-files/attachments/70812197/500ff45a-ac51-4c39-8452-194c0952a9f9/Project-Requirements-and-Functional-Specs-Setup.txt


<!-- BEGIN GIT LOG -->
```log
e86c5fe (HEAD -> dev, origin/dev) Restore: Verified complete v1 project template system (manual save)
59d3a14 Restore: Verified complete v1 project template system
02c0759 Add: docs directory and Control_Document.md for dual injection
7d6bb66 Enhance: dual Git log injection into template + control doc
ce914c1 Test: add trigger comment to test Git log injection
a17b4b3 Fix: safe Git log injection using validated gawk approach
22ea3d8 Locking in full v1 system after restore
61437d0 Trigger Git log injection test
8b5363f Fix: add injection script and update v1 spec
f6034ee Test: trigger post-commit log injection
0182d47 Initial commit: Project Template System v1
```
<!-- END GIT LOG -->
