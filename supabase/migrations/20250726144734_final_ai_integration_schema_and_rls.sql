-- Consolidating all AI schema and RLS into one migration for correct ordering.

-- AI agents registry
CREATE TABLE public.ai_agents (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  agent_name text UNIQUE NOT NULL,
  agent_type text NOT NULL,
  permissions jsonb NOT NULL DEFAULT '{}',
  api_key_hash text,
  status text DEFAULT 'active',
  created_at timestamptz DEFAULT now(),
  last_activity timestamptz
);

-- AI operations log
CREATE TABLE public.ai_operations (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  agent_id uuid REFERENCES public.ai_agents(id),
  operation_type text NOT NULL,
  table_name text,
  query_text text,
  success boolean,
  error_message text,
  execution_time_ms integer,
  created_at timestamptz DEFAULT now()
);

-- Governance rules
CREATE TABLE public.governance_rules (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  table_name text NOT NULL,
  operation_type text NOT NULL,
  requires_approval boolean DEFAULT false,
  priority_level text DEFAULT 'normal',
  active boolean DEFAULT true,
  created_at timestamptz DEFAULT now()
);

-- Human notifications
CREATE TABLE public.human_notifications (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  agent_id uuid REFERENCES public.ai_agents(id),
  notification_type text NOT NULL,
  title text NOT NULL,
  message text NOT NULL,
  priority text DEFAULT 'normal',
  status text DEFAULT 'pending',
  metadata jsonb DEFAULT '{}',
  created_at timestamptz DEFAULT now()
);

-- RLS setup for AI tables
-- Ensure anon has USAGE on the public schema
GRANT USAGE ON SCHEMA public TO anon;

-- Enable RLS on the tables
ALTER TABLE public.ai_agents ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ai_operations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.governance_rules ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.human_notifications ENABLE ROW LEVEL SECURITY;

-- Explicit RLS Policies for anon role (ensuring specific access based on needs)
-- Policy for ai_agents: Allow anon to insert (for initial registration)
CREATE POLICY "anon_can_insert_ai_agents" ON public.ai_agents
FOR INSERT TO anon WITH CHECK (true);
-- This policy ensures only the 'anon' role can insert, and allows any row.

-- Policy for ai_operations: Allow anon to insert (for logging)
CREATE POLICY "anon_can_insert_ai_operations" ON public.ai_operations
FOR INSERT TO anon WITH CHECK (true);

-- Policy for human_notifications: Allow anon to insert (for notifications)
CREATE POLICY "anon_can_insert_human_notifications" ON public.human_notifications
FOR INSERT TO anon WITH CHECK (true);

-- Policy for governance_rules: Allow anon to SELECT (AI client reads rules)
CREATE POLICY "anon_can_select_governance_rules" ON public.governance_rules
FOR SELECT TO anon USING (true);