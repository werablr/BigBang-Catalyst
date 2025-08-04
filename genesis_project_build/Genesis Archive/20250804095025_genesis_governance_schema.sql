-- Genesis Governance Schema Migration
-- Implements the complete schema from Genesis_Command.md §3.3
-- Ensures database matches documented governance requirements

-- projects table
CREATE TABLE IF NOT EXISTS public.projects (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_code text UNIQUE NOT NULL,
  name text NOT NULL,
  status text NOT NULL CHECK (status IN ('planning', 'in_progress', 'completed', 'on_hold')),
  created_at timestamp WITH time zone DEFAULT now(),
  updated_at timestamp WITH time zone DEFAULT now()
);

-- documents table
CREATE TABLE IF NOT EXISTS public.documents (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES public.projects(id),
  doc_type text NOT NULL,
  doc_id text UNIQUE NOT NULL,
  status text NOT NULL CHECK (status IN ('draft', 'review', 'approved', 'published', 'archived')),
  last_updated timestamp WITH time zone DEFAULT now()
);

-- gates table
CREATE TABLE IF NOT EXISTS public.gates (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES public.projects(id),
  gate_number int NOT NULL,
  status text NOT NULL CHECK (status IN ('open', 'approved', 'blocked')),
  approved_by text,
  approved_at timestamp WITH time zone
);

-- change_requests table
CREATE TABLE IF NOT EXISTS public.change_requests (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES public.projects(id),
  description text NOT NULL,
  status text NOT NULL CHECK (status IN ('pending', 'approved', 'rejected', 'resolved')),
  created_at timestamp WITH time zone DEFAULT now(),
  resolved_at timestamp WITH time zone
);

-- audit_logs table
CREATE TABLE IF NOT EXISTS public.audit_logs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES public.projects(id),
  doc_id text,
  action text NOT NULL,
  agent_id text,
  timestamp timestamp WITH time zone DEFAULT now(),
  details jsonb
);

-- approvals table
CREATE TABLE IF NOT EXISTS public.approvals (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES public.projects(id),
  gate_id uuid REFERENCES public.gates(id),
  status text NOT NULL CHECK (status IN ('pending', 'approved', 'rejected')),
  approved_by text,
  approved_at timestamp WITH time zone DEFAULT now(),
  change_summary text
);

-- dashboard_sync_status table
CREATE TABLE IF NOT EXISTS public.dashboard_sync_status (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES public.projects(id),
  last_synced_at timestamp WITH time zone DEFAULT now(),
  status text NOT NULL CHECK (status IN ('synced', 'error', 'pending')),
  message text
);

-- governance_state_log table
CREATE TABLE IF NOT EXISTS public.governance_state_log (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  event_type text NOT NULL,
  actor text NOT NULL,
  summary text NOT NULL,
  timestamp timestamp WITH time zone DEFAULT now()
);

-- milestones table
CREATE TABLE IF NOT EXISTS public.milestones (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES public.projects(id),
  name text NOT NULL,
  target_date date NOT NULL,
  status text NOT NULL CHECK (status IN ('not_started', 'in_progress', 'complete')),
  created_at timestamp WITH time zone DEFAULT now()
);

-- Enable Row-Level Security on all tables per Genesis_Command.md requirements
ALTER TABLE public.projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.documents ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.gates ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.change_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.audit_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.approvals ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.dashboard_sync_status ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.governance_state_log ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.milestones ENABLE ROW LEVEL SECURITY;

-- Grant necessary permissions to anon role for dashboard access
GRANT SELECT ON public.projects TO anon;
GRANT SELECT ON public.documents TO anon;
GRANT SELECT ON public.gates TO anon;
GRANT SELECT ON public.change_requests TO anon;
GRANT SELECT ON public.audit_logs TO anon;
GRANT SELECT ON public.approvals TO anon;
GRANT SELECT ON public.dashboard_sync_status TO anon;
GRANT SELECT ON public.governance_state_log TO anon;
GRANT SELECT ON public.milestones TO anon;

-- Allow inserts for audit logging
GRANT INSERT ON public.audit_logs TO anon;
GRANT INSERT ON public.governance_state_log TO anon;
GRANT INSERT ON public.projects TO anon;

-- Create basic RLS policies for read access
CREATE POLICY IF NOT EXISTS "anon_can_select_projects" ON public.projects
FOR SELECT TO anon USING (true);

CREATE POLICY IF NOT EXISTS "anon_can_insert_projects" ON public.projects
FOR INSERT TO anon WITH CHECK (true);

CREATE POLICY IF NOT EXISTS "anon_can_select_documents" ON public.documents
FOR SELECT TO anon USING (true);

CREATE POLICY IF NOT EXISTS "anon_can_select_gates" ON public.gates
FOR SELECT TO anon USING (true);

CREATE POLICY IF NOT EXISTS "anon_can_select_change_requests" ON public.change_requests
FOR SELECT TO anon USING (true);

CREATE POLICY IF NOT EXISTS "anon_can_select_audit_logs" ON public.audit_logs
FOR SELECT TO anon USING (true);

CREATE POLICY IF NOT EXISTS "anon_can_insert_audit_logs" ON public.audit_logs
FOR INSERT TO anon WITH CHECK (true);

CREATE POLICY IF NOT EXISTS "anon_can_select_approvals" ON public.approvals
FOR SELECT TO anon USING (true);

CREATE POLICY IF NOT EXISTS "anon_can_select_dashboard_sync_status" ON public.dashboard_sync_status
FOR SELECT TO anon USING (true);

CREATE POLICY IF NOT EXISTS "anon_can_select_governance_state_log" ON public.governance_state_log
FOR SELECT TO anon USING (true);

CREATE POLICY IF NOT EXISTS "anon_can_insert_governance_state_log" ON public.governance_state_log
FOR INSERT TO anon WITH CHECK (true);

CREATE POLICY IF NOT EXISTS "anon_can_select_milestones" ON public.milestones
FOR SELECT TO anon USING (true);

-- Add comment headers per Genesis_Command.md requirements
COMMENT ON SCHEMA public IS 'Controlled by: /genesis/Genesis_Command.md v1.2';
COMMENT ON TABLE public.projects IS 'Approved by: Brian Rogers - Genesis governance schema';
COMMENT ON TABLE public.audit_logs IS 'Infrastructure task tracking per Genesis_Command.md §3.9';