# Project Template System v1

<!-- test trigger -->

This document outlines the full version 1 of the Project Template System, including folder structure, Supabase schema, gate checklist, PRD and FS templates, control document, agent handoff protocol, and the Git commit log section.

---

## 1. Folder Structure

```
/project-root
├── /docs
│   ├── PRD_Template.md
│   ├── FS_Template.md
│   ├── Control_Document.md
│   └── Agent_Handoff_Protocol.md
├── /supabase
│   └── schema.sql
├── /checklists
│   └── Gate_Checklist.md
├── /scripts
│   └── inject_git_log.sh
└── README.md
```

---

## 2. Supabase Schema

```sql
-- Supabase schema for project management

create table projects (
    id uuid primary key default uuid_generate_v4(),
    name text not null,
    description text,
    status text check (status in ('planning', 'in_progress', 'completed', 'on_hold')),
    created_at timestamp with time zone default now(),
    updated_at timestamp with time zone default now()
);

create table tasks (
    id uuid primary key default uuid_generate_v4(),
    project_id uuid references projects(id),
    title text not null,
    description text,
    status text check (status in ('todo', 'in_progress', 'done')),
    assigned_to text,
    due_date date,
    created_at timestamp with time zone default now(),
    updated_at timestamp with time zone default now()
);
```

---

## 3. Gate Checklist

### Gate Checklist for Project Phases

- [ ] PRD Approved
- [ ] Functional Specs Approved
- [ ] Design Complete
- [ ] Development Started
- [ ] QA Plan Created
- [ ] QA Completed
- [ ] Deployment Plan Ready
- [ ] Stakeholders Notified

---

## 4. PRD Template

```markdown
# Product Requirements Document (PRD)

## Overview

### Purpose
Describe the purpose of the project.

### Scope
Define the scope of the project.

## Requirements

| ID  | Requirement Description | Priority | Status |
|------|-------------------------|----------|--------|
| R1   |                         | High     | Open   |
| R2   |                         | Medium   | Open   |

## Acceptance Criteria

- List acceptance criteria here.

## Dependencies

- List dependencies here.
```

---

## 5. Functional Specification (FS) Template

```markdown
# Functional Specification Document

## Introduction

### Purpose
Explain the purpose of this document.

### Background
Provide background information.

## Functional Requirements

| ID  | Feature Description | Priority | Status |
|------|---------------------|----------|--------|
| F1   |                     | High     | Open   |
| F2   |                     | Medium   | Open   |

## User Stories

- Describe user stories here.

## Non-functional Requirements

- List non-functional requirements here.
```

---

## 6. Control Document

```markdown
# Control Document

## Change Log

| Date       | Changed By | Description          |
|------------|------------|----------------------|
| YYYY-MM-DD | Name       | Initial document     |

## Approval

| Role       | Name       | Signature | Date       |
|------------|------------|-----------|------------|
| Project Manager |          |           |            |
| QA Lead    |            |           |            |
| Product Owner |          |           |            |
```

---

## 7. Agent Handoff Protocol

```markdown
# Agent Handoff Protocol

## Purpose

Define the process for handing off tasks between agents.

## Steps

1. Document current status and context.
2. Notify receiving agent with relevant materials.
3. Confirm receipt and understanding.
4. Update tracking tools.
5. Follow up to resolve any questions.

## Communication Channels

- Email
- Project Management Tool Comments
- Direct Messaging
```

---

### 8. Git Commit Log (Auto-Injected)

<!-- DO NOT EDIT MANUALLY. This section is automatically populated by `inject_git_log.sh` -->

```text
[GIT_LOG_PLACEHOLDER]
```
