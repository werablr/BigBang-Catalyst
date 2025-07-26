SET session_replication_role = replica;

--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.4

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: projects; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."projects" ("id", "project_code", "name", "dashboard_url", "governance_state") VALUES
	('cf0996ab-6064-4c04-9462-8b4ec3132281', 'GENESIS', 'Project Genesis - Catalyst Framework Development', 'https://placeholder.local/dashboard', '''pending''');


--
-- Data for Name: approvals; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."approvals" ("id", "project_code", "artifact", "status", "approver", "override_flag", "reason", "approved_on") VALUES
	('5c02a832-af53-4c8e-8b77-d869a3d4b196', 'GENESIS', 'Genesis_Command.md', 'pending', 'Brian Rogers', false, NULL, NULL);


--
-- Data for Name: audit_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."audit_logs" ("id", "project_code", "event", "timestamp", "actor") VALUES
	('23f1f90e-7584-4130-8929-388602d79e59', 'GENESIS', 'Schema created via manual SQL', '2025-07-15 18:42:11.346525', 'Brian Rogers');


--
-- Data for Name: dashboard_sync_status; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."dashboard_sync_status" ("project_code", "last_synced", "valid_state", "last_synced_at", "status") VALUES
	('GENESIS', '2025-07-15 18:42:11.346525', true, '2025-07-22 09:52:58.166904+00', 'in-sync');


--
-- Data for Name: gates; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."gates" ("id", "project_code", "name", "status", "approved_by", "approved_on") VALUES
	('3a1fbf35-5383-4824-a972-9d506cd68399', 'GENESIS', 'Gate 1: Governance Baseline', 'approved', 'Brian Rogers', '2025-07-15 18:42:11.346525');


--
-- Data for Name: governance_state_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."governance_state_log" ("id", "project_code", "previous_state", "new_state", "changed_at", "changed_by") VALUES
	('5a9543dd-4fb7-47c1-acdd-c8181044bbf7', 'GENESIS', 'draft', 'pending', '2025-07-15 21:23:58.961081+00', 'brian.rogers');


--
-- Data for Name: infra_tasks; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."infra_tasks" ("id", "phase", "task", "category", "status", "owner", "last_updated") VALUES
	('4147329d-11c8-4aae-89e7-de5d10b25eab', '3.1', 'Create `template_tasks` table', 'SQL', 'Complete', 'Brian Rogers', '2025-07-20'),
	('e582f8cf-06d4-4e97-8806-c6d0d9b339f5', '3.2', 'Insert POAM seed data into `template_tasks`', 'SQL', 'Complete', 'Brian Rogers', '2025-07-20'),
	('30d6e735-46c1-4686-a110-ac48ea48dea2', '3.3', 'Update Genesis Dashboard HTML', 'Frontend', 'Complete', 'Brian Rogers', '2025-07-20'),
	('57094b98-385b-485a-855c-fc3f025fe998', '3.4', 'Create `infra_tasks` table in Supabase', 'SQL', 'Not Started', 'Brian Rogers', NULL),
	('8f6ac065-e796-4898-9220-c90b2c9db80c', '3.5', 'Insert seed records into `infra_tasks`', 'SQL', 'Not Started', 'Brian Rogers', NULL),
	('59e6811d-50e1-4ebe-a6e5-410a604f2225', '3.6', 'Display infra tasks in dashboard', 'Frontend', 'Not Started', 'Brian Rogers', NULL),
	('57782567-bd0e-4140-8ade-9e4f3b15be55', '3.7', 'Add infra task governance to SSoT', 'Governance', 'Not Started', 'Brian Rogers', NULL),
	('775e1a25-aeda-45dd-b317-fd2782157a19', '3.8', 'Add infra activity log entries', 'Logging', 'Not Started', 'Brian Rogers', NULL);


--
-- Data for Name: milestones; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."milestones" ("id", "project_code", "name", "description", "status", "due_date", "gate") VALUES
	('b955197b-3961-46c5-bb7a-77dad5002a91', 'GENESIS', 'Phase 1: Schema Built', 'Tables and structure locked', 'complete', '2025-07-14', 'Gate 1: Governance Baseline'),
	('31fce50d-fa88-4b49-b253-49ae3878223a', 'GENESIS', 'Phase 2: RLS Applied', 'Row-Level Security enabled', 'in-progress', '2025-07-17', 'Gate 1: Governance Baseline');


--
-- Data for Name: phases; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."phases" ("id", "name", "description", "status", "start_date", "end_date", "created_at") VALUES
	(2, 'Infrastructure', 'Templates, Infrastructure, Dashboard, Lifecycle Management', 'current', NULL, NULL, '2025-07-18 14:12:53.239126+00'),
	(3, 'Build & Configure', 'Comprehensive validation framework and dry run preparation', 'pending', NULL, NULL, '2025-07-18 14:12:53.239126+00'),
	(1, 'Governance Approval', 'Establish comprehensive governance framework, authority structure, and SSoT', 'complete', NULL, NULL, '2025-07-18 14:12:53.239126+00'),
	(4, 'Release', 'System dry run, framework finalization, and project archival', 'pending', NULL, NULL, '2025-07-19 18:16:04.130471+00');


--
-- Data for Name: tasks; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."tasks" ("id", "milestone_id", "description", "status", "gate_id", "phase_id", "start_date", "end_date", "dependencies", "linked_documents") VALUES
	('a3100000-0000-0000-0000-000000000001', NULL, 'Create template_tasks table', 'done', NULL, 2, NULL, NULL, NULL, NULL),
	('a3100000-0000-0000-0000-000000000002', NULL, 'Insert POAM seed data into template_tasks', 'done', NULL, 2, NULL, NULL, NULL, NULL),
	('a3100000-0000-0000-0000-000000000003', NULL, 'Update Genesis Dashboard HTML', 'done', NULL, 2, NULL, NULL, NULL, NULL),
	('a3100000-0000-0000-0000-000000000004', NULL, 'Create infra_tasks table in Supabase', 'pending', NULL, 2, NULL, NULL, NULL, NULL),
	('a3100000-0000-0000-0000-000000000005', NULL, 'Insert seed records into infra_tasks', 'pending', NULL, 2, NULL, NULL, NULL, NULL),
	('a3100000-0000-0000-0000-000000000006', NULL, 'Display infra tasks in dashboard', 'pending', NULL, 2, NULL, NULL, NULL, NULL),
	('a3100000-0000-0000-0000-000000000007', NULL, 'Add infra task governance to SSoT', 'pending', NULL, 2, NULL, NULL, NULL, NULL),
	('a3100000-0000-0000-0000-000000000008', NULL, 'Add infra activity log entries', 'pending', NULL, 2, NULL, NULL, NULL, NULL),
	('a2100000-0000-0000-0000-000000000001', NULL, 'Dashboard.md Template Development', 'in-progress', NULL, 3, NULL, NULL, NULL, NULL),
	('44444444-4444-4444-4444-444444444441', NULL, 'System Dry Run', 'pending', '3a1fbf35-5383-4824-a972-9d506cd68399', 4, NULL, NULL, NULL, NULL),
	('44444444-4444-4444-4444-444444444442', NULL, 'Catalyst Framework Finalization & Lifecycle Activation', 'pending', '3a1fbf35-5383-4824-a972-9d506cd68399', 4, NULL, NULL, NULL, NULL),
	('44444444-4444-4444-4444-444444444443', NULL, 'Genesis-to-Lifecycle Transition & Project Archival', 'pending', '3a1fbf35-5383-4824-a972-9d506cd68399', 4, NULL, NULL, NULL, NULL),
	('44444444-4444-4444-4444-444444444444', NULL, 'Post-Transition Validation & Project Closure', 'pending', '3a1fbf35-5383-4824-a972-9d506cd68399', 4, NULL, NULL, NULL, NULL),
	('a2100000-0000-0000-0000-000000000002', NULL, 'ProjectControl.md Template Development', 'pending', NULL, 3, NULL, NULL, NULL, NULL),
	('a2100000-0000-0000-0000-000000000003', NULL, 'PRD.md Template Development', 'pending', NULL, 3, NULL, NULL, NULL, NULL),
	('a2100000-0000-0000-0000-000000000004', NULL, 'PAD.md Template Development', 'pending', NULL, 3, NULL, NULL, NULL, NULL),
	('a2100000-0000-0000-0000-000000000005', NULL, 'FS.md Template Development', 'pending', NULL, 3, NULL, NULL, NULL, NULL),
	('11111111-1111-1111-1111-111111111111', NULL, 'Authority Structure & Governance Framework', 'done', '3a1fbf35-5383-4824-a972-9d506cd68399', 1, NULL, NULL, NULL, NULL),
	('11111111-1111-1111-1111-111111111112', NULL, 'Change Management & Control Framework', 'done', '3a1fbf35-5383-4824-a972-9d506cd68399', 1, NULL, NULL, NULL, NULL),
	('11111111-1111-1111-1111-111111111113', NULL, 'Schema & Database Governance', 'done', '3a1fbf35-5383-4824-a972-9d506cd68399', 1, NULL, NULL, NULL, NULL),
	('11111111-1111-1111-1111-111111111114', NULL, 'Template Governance & Control System', 'done', '3a1fbf35-5383-4824-a972-9d506cd68399', 1, NULL, NULL, NULL, NULL),
	('11111111-1111-1111-1111-111111111115', NULL, 'Gate-Based Approval System', 'done', '3a1fbf35-5383-4824-a972-9d506cd68399', 1, NULL, NULL, NULL, NULL),
	('11111111-1111-1111-1111-111111111116', NULL, 'Anti-Conflation Controls & Emergency Protocols', 'done', '3a1fbf35-5383-4824-a972-9d506cd68399', 1, NULL, NULL, NULL, NULL);


--
-- Data for Name: subtasks; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."subtasks" ("id", "task_id", "description", "status", "parent_subtask_id", "level_name") VALUES
	('44444444-4444-4444-4444-444444444451', '44444444-4444-4444-4444-444444444441', 'Full System Test Execution', 'not-started', NULL, 'B'),
	('11111111-1111-1111-1111-111111111121', '11111111-1111-1111-1111-111111111111', 'Establish Brian Rogers as sole governance authority', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111122', '11111111-1111-1111-1111-111111111111', 'Define AI Agent Advisory Roles', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111123', '11111111-1111-1111-1111-111111111111', 'Create Delegation Framework', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111131', '11111111-1111-1111-1111-111111111112', 'Implement 4-Phase Change Protocol', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111132', '11111111-1111-1111-1111-111111111112', 'Establish Genesis_Command.md Update Priority', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111133', '11111111-1111-1111-1111-111111111112', 'Create Change Request Template System', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111141', '11111111-1111-1111-1111-111111111113', 'Establish SupabaseSchema.sql Subordination', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111142', '11111111-1111-1111-1111-111111111113', 'Create Schema Change Control Process', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111143', '11111111-1111-1111-1111-111111111113', 'Implement Database Governance Controls', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111151', '11111111-1111-1111-1111-111111111114', 'Establish Template Enforcement Rules', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111152', '11111111-1111-1111-1111-111111111114', 'Create Template Validation Framework', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111153', '11111111-1111-1111-1111-111111111114', 'Implement Template Change Controls', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111161', '11111111-1111-1111-1111-111111111115', 'Define 4-Gate Structure', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111162', '11111111-1111-1111-1111-111111111115', 'Establish Gate Approval Requirements', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111163', '11111111-1111-1111-1111-111111111115', 'Create Gate Status Tracking System', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111171', '11111111-1111-1111-1111-111111111116', 'Create Project/Product Separation Controls', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111172', '11111111-1111-1111-1111-111111111116', 'Establish Emergency Separation Protocol', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111173', '11111111-1111-1111-1111-111111111116', 'Implement Meta-Problem Solution Framework', 'done', NULL, 'B'),
	('11111111-1111-1111-1111-111111111211', '11111111-1111-1111-1111-111111111111', 'Draft Authority Matrix Documentation', 'done', '11111111-1111-1111-1111-111111111121', 'C'),
	('11111111-1111-1111-1111-111111111212', '11111111-1111-1111-1111-111111111111', 'Define Emergency Override Protocols', 'done', '11111111-1111-1111-1111-111111111122', 'C'),
	('11111111-1111-1111-1111-111111111213', '11111111-1111-1111-1111-111111111111', 'Create Delegation Templates and Forms', 'done', '11111111-1111-1111-1111-111111111123', 'C'),
	('11111111-1111-1111-1111-111111111214', '11111111-1111-1111-1111-111111111111', 'Establish Contact & Escalation Procedures', 'done', '11111111-1111-1111-1111-111111111123', 'C'),
	('11111111-1111-1111-1111-111111111221', '11111111-1111-1111-1111-111111111112', 'Document Proposal Phase Procedures', 'done', '11111111-1111-1111-1111-111111111131', 'C'),
	('11111111-1111-1111-1111-111111111222', '11111111-1111-1111-1111-111111111112', 'Define Review Phase Criteria and Stakeholders', 'done', '11111111-1111-1111-1111-111111111131', 'C'),
	('11111111-1111-1111-1111-111111111223', '11111111-1111-1111-1111-111111111112', 'Create Approval Phase Documentation Standards', 'done', '11111111-1111-1111-1111-111111111132', 'C'),
	('11111111-1111-1111-1111-111111111224', '11111111-1111-1111-1111-111111111112', 'Establish Implementation Phase Validation Steps', 'done', '11111111-1111-1111-1111-111111111133', 'C'),
	('11111111-1111-1111-1111-111111111231', '11111111-1111-1111-1111-111111111113', 'Draft Schema Change Control Documentation', 'done', '11111111-1111-1111-1111-111111111141', 'C'),
	('11111111-1111-1111-1111-111111111232', '11111111-1111-1111-1111-111111111113', 'Create Database Governance Policy', 'done', '11111111-1111-1111-1111-111111111142', 'C'),
	('11111111-1111-1111-1111-111111111233', '11111111-1111-1111-1111-111111111113', 'Establish Version Control Integration', 'done', '11111111-1111-1111-1111-111111111142', 'C'),
	('11111111-1111-1111-1111-111111111234', '11111111-1111-1111-1111-111111111113', 'Design Schema Validation Procedures', 'done', '11111111-1111-1111-1111-111111111143', 'C'),
	('11111111-1111-1111-1111-111111111241', '11111111-1111-1111-1111-111111111114', 'Design YAML Front Matter Standards', 'done', '11111111-1111-1111-1111-111111111151', 'C'),
	('11111111-1111-1111-1111-111111111242', '11111111-1111-1111-1111-111111111114', 'Create Agent Handoff Block Templates', 'done', '11111111-1111-1111-1111-111111111151', 'C'),
	('11111111-1111-1111-1111-111111111243', '11111111-1111-1111-1111-111111111114', 'Establish Template Validation Procedures', 'done', '11111111-1111-1111-1111-111111111152', 'C'),
	('11111111-1111-1111-1111-111111111244', '11111111-1111-1111-1111-111111111114', 'Document Template Change Control Process', 'done', '11111111-1111-1111-1111-111111111153', 'C'),
	('11111111-1111-1111-1111-111111111251', '11111111-1111-1111-1111-111111111115', 'Document Gate 1 Artifacts and Criteria', 'done', '11111111-1111-1111-1111-111111111161', 'C'),
	('11111111-1111-1111-1111-111111111252', '11111111-1111-1111-1111-111111111115', 'Document Gate 2 Artifacts and Criteria', 'done', '11111111-1111-1111-1111-111111111161', 'C'),
	('11111111-1111-1111-1111-111111111253', '11111111-1111-1111-1111-111111111115', 'Document Gate 3 Artifacts and Criteria', 'done', '11111111-1111-1111-1111-111111111161', 'C'),
	('11111111-1111-1111-1111-111111111254', '11111111-1111-1111-1111-111111111115', 'Document Gate 4 Artifacts and Criteria', 'done', '11111111-1111-1111-1111-111111111161', 'C'),
	('11111111-1111-1111-1111-111111111255', '11111111-1111-1111-1111-111111111115', 'Create Gate Status Tracking Procedures', 'done', '11111111-1111-1111-1111-111111111163', 'C'),
	('11111111-1111-1111-1111-111111111261', '11111111-1111-1111-1111-111111111116', 'Design Mandatory Project Declaration Template', 'done', '11111111-1111-1111-1111-111111111171', 'C'),
	('11111111-1111-1111-1111-111111111262', '11111111-1111-1111-1111-111111111116', 'Create Conflation Warning Systems', 'done', '11111111-1111-1111-1111-111111111171', 'C'),
	('11111111-1111-1111-1111-111111111263', '11111111-1111-1111-1111-111111111116', 'Establish Emergency Response Procedures', 'done', '11111111-1111-1111-1111-111111111172', 'C'),
	('11111111-1111-1111-1111-111111111264', '11111111-1111-1111-1111-111111111116', 'Document Separation Validation Process', 'done', '11111111-1111-1111-1111-111111111172', 'C'),
	('11111111-1111-1111-1111-111111111311', '11111111-1111-1111-1111-111111111111', 'Test Authority Structure Implementation', 'done', '11111111-1111-1111-1111-111111111211', 'D'),
	('11111111-1111-1111-1111-111111111312', '11111111-1111-1111-1111-111111111111', 'Validate Delegation Framework Completeness', 'done', '11111111-1111-1111-1111-111111111213', 'D'),
	('11111111-1111-1111-1111-111111111321', '11111111-1111-1111-1111-111111111112', 'Test Change Request Protocol End-to-End', 'done', '11111111-1111-1111-1111-111111111221', 'D'),
	('11111111-1111-1111-1111-111111111322', '11111111-1111-1111-1111-111111111112', 'Validate Change Management Documentation', 'done', '11111111-1111-1111-1111-111111111224', 'D'),
	('11111111-1111-1111-1111-111111111331', '11111111-1111-1111-1111-111111111113', 'Test Schema Change Control Process', 'done', '11111111-1111-1111-1111-111111111231', 'D'),
	('11111111-1111-1111-1111-111111111332', '11111111-1111-1111-1111-111111111113', 'Validate Database Governance Implementation', 'done', '11111111-1111-1111-1111-111111111234', 'D'),
	('11111111-1111-1111-1111-111111111341', '11111111-1111-1111-1111-111111111114', 'Test Template Enforcement Rules', 'done', '11111111-1111-1111-1111-111111111241', 'D'),
	('11111111-1111-1111-1111-111111111342', '11111111-1111-1111-1111-111111111114', 'Validate Template Governance Framework', 'done', '11111111-1111-1111-1111-111111111243', 'D'),
	('11111111-1111-1111-1111-111111111351', '11111111-1111-1111-1111-111111111115', 'Test Gate-Based Approval Process', 'done', '11111111-1111-1111-1111-111111111251', 'D'),
	('11111111-1111-1111-1111-111111111352', '11111111-1111-1111-1111-111111111115', 'Validate Gate Status Tracking System', 'done', '11111111-1111-1111-1111-111111111255', 'D'),
	('11111111-1111-1111-1111-111111111361', '11111111-1111-1111-1111-111111111116', 'Test Anti-Conflation Controls', 'done', '11111111-1111-1111-1111-111111111261', 'D'),
	('11111111-1111-1111-1111-111111111362', '11111111-1111-1111-1111-111111111116', 'Validate Emergency Separation Protocol', 'done', '11111111-1111-1111-1111-111111111263', 'D'),
	('44444444-4444-4444-4444-444444444452', '44444444-4444-4444-4444-444444444441', 'Defect Resolution & Retest', 'not-started', NULL, 'B'),
	('44444444-4444-4444-4444-444444444461', '44444444-4444-4444-4444-444444444441', 'Execute End-to-End System Validation', 'not-started', '44444444-4444-4444-4444-444444444451', 'C'),
	('44444444-4444-4444-4444-444444444462', '44444444-4444-4444-4444-444444444441', 'Resolve Critical Issues and Retest', 'not-started', '44444444-4444-4444-4444-444444444452', 'C'),
	('44444444-4444-4444-4444-444444444471', '44444444-4444-4444-4444-444444444441', 'Test System Dry Run Process', 'not-started', '44444444-4444-4444-4444-444444444461', 'D'),
	('44444444-4444-4444-4444-444444444472', '44444444-4444-4444-4444-444444444441', 'Validate System Readiness', 'not-started', '44444444-4444-4444-4444-444444444462', 'D'),
	('44444444-4444-4444-4444-444444444521', '44444444-4444-4444-4444-444444444442', 'Framework Documentation Completion', 'not-started', NULL, 'B'),
	('44444444-4444-4444-4444-444444444522', '44444444-4444-4444-4444-444444444442', 'Lifecycle Plan Extraction & Approval', 'not-started', NULL, 'B'),
	('44444444-4444-4444-4444-444444444523', '44444444-4444-4444-4444-444444444442', 'Operational Transition Preparation', 'not-started', NULL, 'B'),
	('44444444-4444-4444-4444-444444444524', '44444444-4444-4444-4444-444444444442', 'Release Preparation', 'not-started', NULL, 'B'),
	('44444444-4444-4444-4444-444444444531', '44444444-4444-4444-4444-444444444442', 'Finalize all framework documentation', 'not-started', '44444444-4444-4444-4444-444444444521', 'C'),
	('44444444-4444-4444-4444-444444444532', '44444444-4444-4444-4444-444444444442', 'Validate documentation completeness', 'not-started', '44444444-4444-4444-4444-444444444521', 'C'),
	('44444444-4444-4444-4444-444444444533', '44444444-4444-4444-4444-444444444442', 'Prepare user onboarding materials', 'not-started', '44444444-4444-4444-4444-444444444521', 'C'),
	('44444444-4444-4444-4444-444444444534', '44444444-4444-4444-4444-444444444442', 'Extract Genesis_LifecycleManagement.md from POAM', 'not-started', '44444444-4444-4444-4444-444444444522', 'C'),
	('44444444-4444-4444-4444-444444444535', '44444444-4444-4444-4444-444444444442', 'Submit Lifecycle Plan for Brian Rogers Approval', 'not-started', '44444444-4444-4444-4444-444444444522', 'C'),
	('44444444-4444-4444-4444-444444444536', '44444444-4444-4444-4444-444444444442', 'Assign and Train Operational Owner', 'not-started', '44444444-4444-4444-4444-444444444522', 'C'),
	('44444444-4444-4444-4444-444444444537', '44444444-4444-4444-4444-444444444442', 'Deploy and Test Operational Dashboard', 'not-started', '44444444-4444-4444-4444-444444444523', 'C'),
	('44444444-4444-4444-4444-444444444538', '44444444-4444-4444-4444-444444444442', 'Configure Real-time Monitoring Systems', 'not-started', '44444444-4444-4444-4444-444444444523', 'C'),
	('44444444-4444-4444-4444-444444444539', '44444444-4444-4444-4444-444444444442', 'Establish operational procedures and contacts', 'not-started', '44444444-4444-4444-4444-444444444523', 'C'),
	('44444444-4444-4444-4444-444444444540', '44444444-4444-4444-4444-444444444442', 'Create Framework Release Package', 'not-started', '44444444-4444-4444-4444-444444444524', 'C'),
	('44444444-4444-4444-4444-444444444541', '44444444-4444-4444-4444-444444444442', 'Validate Framework Documentation Completeness', 'not-started', '44444444-4444-4444-4444-444444444524', 'C'),
	('44444444-4444-4444-4444-444444444551', '44444444-4444-4444-4444-444444444442', 'Test Lifecycle Plan Completeness and Operational Readiness', 'not-started', '44444444-4444-4444-4444-444444444534', 'D'),
	('44444444-4444-4444-4444-444444444552', '44444444-4444-4444-4444-444444444442', 'Validate Framework Release Package', 'not-started', '44444444-4444-4444-4444-444444444540', 'D'),
	('44444444-4444-4444-4444-444444444621', '44444444-4444-4444-4444-444444444443', 'Operational Transition Execution', 'not-started', NULL, 'B'),
	('44444444-4444-4444-4444-444444444622', '44444444-4444-4444-4444-444444444443', 'POAM & Build Artifact Archival', 'not-started', NULL, 'B'),
	('44444444-4444-4444-4444-444444444623', '44444444-4444-4444-4444-444444444443', 'Operational Authority Transfer', 'not-started', NULL, 'B'),
	('44444444-4444-4444-4444-444444444631', '44444444-4444-4444-4444-444444444443', 'Activate Genesis_LifecycleManagement.md as operational SSoT', 'not-started', '44444444-4444-4444-4444-444444444621', 'C'),
	('44444444-4444-4444-4444-444444444632', '44444444-4444-4444-4444-444444444443', 'Transfer governance from POAM to lifecycle management', 'not-started', '44444444-4444-4444-4444-444444444621', 'C'),
	('44444444-4444-4444-4444-444444444633', '44444444-4444-4444-4444-444444444443', 'Execute operational readiness validation', 'not-started', '44444444-4444-4444-4444-444444444621', 'C'),
	('44444444-4444-4444-4444-444444444634', '44444444-4444-4444-4444-444444444443', 'Archive Genesis_POAM.md with read-only status', 'not-started', '44444444-4444-4444-4444-444444444622', 'C'),
	('44444444-4444-4444-4444-444444444635', '44444444-4444-4444-4444-444444444443', 'Mark Genesis_Command.md as FINAL', 'not-started', '44444444-4444-4444-4444-444444444622', 'C'),
	('44444444-4444-4444-4444-444444444636', '44444444-4444-4444-4444-444444444443', 'Archive build dashboard and related tools', 'not-started', '44444444-4444-4444-4444-444444444622', 'C'),
	('44444444-4444-4444-4444-444444444637', '44444444-4444-4444-4444-444444444443', 'Confirm Operational Owner Authority Transfer', 'not-started', '44444444-4444-4444-4444-444444444623', 'C'),
	('44444444-4444-4444-4444-444444444638', '44444444-4444-4444-4444-444444444443', 'Validate Emergency Procedures and Contacts', 'not-started', '44444444-4444-4444-4444-444444444623', 'C'),
	('44444444-4444-4444-4444-444444444639', '44444444-4444-4444-4444-444444444443', 'Activate Operational Lifecycle Dashboard', 'not-started', NULL, 'C'),
	('44444444-4444-4444-4444-444444444640', '44444444-4444-4444-4444-444444444443', 'Archive Genesis POAM Dashboard (Read-Only)', 'not-started', NULL, 'C'),
	('44444444-4444-4444-4444-444444444641', '44444444-4444-4444-4444-444444444443', 'Transfer Supabase Task Ownership to Lifecycle Tables', 'not-started', NULL, 'C'),
	('44444444-4444-4444-4444-444444444642', '44444444-4444-4444-4444-444444444443', 'Execute Operational Readiness Test Scenarios', 'not-started', NULL, 'C'),
	('44444444-4444-4444-4444-444444444651', '44444444-4444-4444-4444-444444444443', 'Test Complete Operational Transition', 'not-started', '44444444-4444-4444-4444-444444444633', 'D'),
	('44444444-4444-4444-4444-444444444652', '44444444-4444-4444-4444-444444444443', 'Validate Archive Process and Access Controls', 'not-started', '44444444-4444-4444-4444-444444444636', 'D'),
	('44444444-4444-4444-4444-444444444721', '44444444-4444-4444-4444-444444444444', 'Operational System Validation', 'not-started', NULL, 'B'),
	('44444444-4444-4444-4444-444444444722', '44444444-4444-4444-4444-444444444444', 'Framework Independence Validation', 'not-started', NULL, 'B'),
	('44444444-4444-4444-4444-444444444723', '44444444-4444-4444-4444-444444444444', 'Project Closure & Lessons Learned', 'not-started', NULL, 'B'),
	('44444444-4444-4444-4444-444444444731', '44444444-4444-4444-4444-444444444444', 'Validate all operational systems functioning independently', 'not-started', '44444444-4444-4444-4444-444444444721', 'C'),
	('44444444-4444-4444-4444-444444444732', '44444444-4444-4444-4444-444444444444', 'Confirm operational dashboard accuracy and real-time updates', 'not-started', '44444444-4444-4444-4444-444444444721', 'C'),
	('44444444-4444-4444-4444-444444444733', '44444444-4444-4444-4444-444444444444', 'Test operational procedures and escalation paths', 'not-started', '44444444-4444-4444-4444-444444444721', 'C'),
	('44444444-4444-4444-4444-444444444734', '44444444-4444-4444-4444-444444444444', 'Test Framework Independence with Mock Project', 'not-started', '44444444-4444-4444-4444-444444444722', 'C'),
	('44444444-4444-4444-4444-444444444735', '44444444-4444-4444-4444-444444444444', 'Test framework cloning and instantiation procedures', 'not-started', '44444444-4444-4444-4444-444444444722', 'C'),
	('44444444-4444-4444-4444-444444444736', '44444444-4444-4444-4444-444444444444', 'Document Project Lessons Learned', 'not-started', '44444444-4444-4444-4444-444444444723', 'C'),
	('44444444-4444-4444-4444-444444444737', '44444444-4444-4444-4444-444444444444', 'Create Project Closure Report', 'not-started', '44444444-4444-4444-4444-444444444723', 'C'),
	('44444444-4444-4444-4444-444444444738', '44444444-4444-4444-4444-444444444444', 'Obtain Final Brian Rogers Sign-Off', 'not-started', '44444444-4444-4444-4444-444444444723', 'C'),
	('44444444-4444-4444-4444-444444444739', '44444444-4444-4444-4444-444444444444', 'Execute End-to-End Operational Validation Test', 'not-started', NULL, 'C'),
	('44444444-4444-4444-4444-444444444740', '44444444-4444-4444-4444-444444444444', 'Validate Operational Dashboard Real-Time Data', 'not-started', NULL, 'C'),
	('44444444-4444-4444-4444-444444444751', '44444444-4444-4444-4444-444444444444', 'Test Complete System Independence', 'not-started', '44444444-4444-4444-4444-444444444739', 'D'),
	('44444444-4444-4444-4444-444444444752', '44444444-4444-4444-4444-444444444444', 'Validate Project Closure Completeness', 'not-started', '44444444-4444-4444-4444-444444444738', 'D'),
	('a2100000-0000-0000-0001-000000000001', 'a2100000-0000-0000-0000-000000000001', 'Define Template Structure', 'in-progress', NULL, 'C'),
	('a2100000-0000-0000-0001-000000000002', 'a2100000-0000-0000-0000-000000000001', 'Populate with Governance Logic', 'not-started', NULL, 'C'),
	('a2100000-0000-0000-0001-000000000003', 'a2100000-0000-0000-0000-000000000001', 'Validate Template', 'not-started', NULL, 'C'),
	('a2100000-0000-0000-0002-000000000001', 'a2100000-0000-0000-0000-000000000002', 'Define Template Structure', 'not-started', NULL, 'C'),
	('a2100000-0000-0000-0002-000000000002', 'a2100000-0000-0000-0000-000000000002', 'Populate with C.1.1 Governance', 'not-started', NULL, 'C'),
	('a2100000-0000-0000-0002-000000000003', 'a2100000-0000-0000-0000-000000000002', 'Validate Template', 'not-started', NULL, 'C'),
	('a2100000-0000-0000-0003-000000000001', 'a2100000-0000-0000-0000-000000000003', 'Define Template Structure', 'not-started', NULL, 'C'),
	('a2100000-0000-0000-0003-000000000002', 'a2100000-0000-0000-0000-000000000003', 'Populate PRD Content', 'not-started', NULL, 'C'),
	('a2100000-0000-0000-0003-000000000003', 'a2100000-0000-0000-0000-000000000003', 'Validate Template', 'not-started', NULL, 'C'),
	('a2100000-0000-0000-0004-000000000001', 'a2100000-0000-0000-0000-000000000004', 'Define Template Structure', 'not-started', NULL, 'C'),
	('a2100000-0000-0000-0004-000000000002', 'a2100000-0000-0000-0000-000000000004', 'Populate Content', 'not-started', NULL, 'C'),
	('a2100000-0000-0000-0004-000000000003', 'a2100000-0000-0000-0000-000000000004', 'Validate Template', 'not-started', NULL, 'C'),
	('a2100000-0000-0000-0005-000000000001', 'a2100000-0000-0000-0000-000000000005', 'Define Template Structure', 'not-started', NULL, 'C'),
	('a2100000-0000-0000-0005-000000000002', 'a2100000-0000-0000-0000-000000000005', 'Populate Content', 'not-started', NULL, 'C'),
	('a2100000-0000-0000-0005-000000000003', 'a2100000-0000-0000-0000-000000000005', 'Validate Template', 'not-started', NULL, 'C');


--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--



--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--



--
-- Data for Name: s3_multipart_uploads; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--



--
-- Data for Name: s3_multipart_uploads_parts; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--



--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: supabase_auth_admin
--

SELECT pg_catalog.setval('"auth"."refresh_tokens_id_seq"', 1, false);


--
-- PostgreSQL database dump complete
--

RESET ALL;
