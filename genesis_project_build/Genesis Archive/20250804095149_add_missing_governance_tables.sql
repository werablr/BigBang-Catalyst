-- Add missing Genesis governance tables that don't exist yet
-- Only creates tables that are missing from current schema

-- projects table (core governance table)
CREATE TABLE IF NOT EXISTS public.projects (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_code text UNIQUE NOT NULL,
  name text NOT NULL,
  status text NOT NULL CHECK (status IN ('planning', 'in_progress', 'completed', 'on_hold')),
  created_at timestamp WITH time zone DEFAULT now(),
  updated_at timestamp WITH time zone DEFAULT now()
);

-- audit_logs table (required for infrastructure tracking per §3.9)
CREATE TABLE IF NOT EXISTS public.audit_logs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES public.projects(id),
  doc_id text,
  action text NOT NULL,
  agent_id text,
  timestamp timestamp WITH time zone DEFAULT now(),
  details jsonb
);

-- gates table (for gate-based approvals)
CREATE TABLE IF NOT EXISTS public.gates (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id uuid REFERENCES public.projects(id),
  gate_number int NOT NULL,
  status text NOT NULL CHECK (status IN ('open', 'approved', 'blocked')),
  approved_by text,
  approved_at timestamp WITH time zone
);

-- Enable RLS on new tables
ALTER TABLE public.projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.audit_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.gates ENABLE ROW LEVEL SECURITY;

-- Grant permissions to anon role
GRANT SELECT, INSERT ON public.projects TO anon;
GRANT SELECT, INSERT ON public.audit_logs TO anon;
GRANT SELECT ON public.gates TO anon;

-- Create RLS policies
CREATE POLICY IF NOT EXISTS "anon_can_select_projects" ON public.projects
FOR SELECT TO anon USING (true);

CREATE POLICY IF NOT EXISTS "anon_can_insert_projects" ON public.projects
FOR INSERT TO anon WITH CHECK (true);

CREATE POLICY IF NOT EXISTS "anon_can_select_audit_logs" ON public.audit_logs
FOR SELECT TO anon USING (true);

CREATE POLICY IF NOT EXISTS "anon_can_insert_audit_logs" ON public.audit_logs
FOR INSERT TO anon WITH CHECK (true);

CREATE POLICY IF NOT EXISTS "anon_can_select_gates" ON public.gates
FOR SELECT TO anon USING (true);