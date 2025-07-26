-- AI agents registry
CREATE TABLE ai_agents (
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
CREATE TABLE ai_operations (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  agent_id uuid REFERENCES ai_agents(id),
  operation_type text NOT NULL,
  table_name text,
  query_text text,
  success boolean,
  error_message text,
  execution_time_ms integer,
  created_at timestamptz DEFAULT now()
);
-- Governance rules
CREATE TABLE governance_rules (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  table_name text NOT NULL,
  operation_type text NOT NULL,
  requires_approval boolean DEFAULT false,
  priority_level text DEFAULT 'normal',
  active boolean DEFAULT true,
  created_at timestamptz DEFAULT now()
);
-- Human notifications
CREATE TABLE human_notifications (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  agent_id uuid REFERENCES ai_agents(id),
  notification_type text NOT NULL,
  title text NOT NULL,
  message text NOT NULL,
  priority text DEFAULT 'normal',
  status text DEFAULT 'pending',
  metadata jsonb DEFAULT '{}',
  created_at timestamptz DEFAULT now()
);
-- Enable RLS
ALTER TABLE ai_agents ENABLE ROW LEVEL SECURITY;
ALTER TABLE ai_operations ENABLE ROW LEVEL SECURITY;
ALTER TABLE governance_rules ENABLE ROW LEVEL SECURITY;
ALTER TABLE human_notifications ENABLE ROW LEVEL SECURITY;
-- Basic policies
CREATE POLICY ai_agent_isolation ON ai_operations
  FOR ALL USING (true);
-- Simplified for now

CREATE POLICY governance_rules_read ON governance_rules
  FOR SELECT USING (active = true);