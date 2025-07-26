-- Fix RLS policies for ai_agents to allow upsert operations
-- The upsert operation requires SELECT, INSERT, and UPDATE permissions

-- Add SELECT policy for ai_agents (needed for upsert)
CREATE POLICY "anon_can_select_ai_agents" ON public.ai_agents
FOR SELECT TO anon USING (true);

-- Add UPDATE policy for ai_agents (needed for upsert)  
CREATE POLICY "anon_can_update_ai_agents" ON public.ai_agents
FOR UPDATE TO anon USING (true) WITH CHECK (true);

-- Also add SELECT policies for other tables that AI client needs to read
CREATE POLICY "anon_can_select_ai_operations" ON public.ai_operations
FOR SELECT TO anon USING (true);

CREATE POLICY "anon_can_select_human_notifications" ON public.human_notifications
FOR SELECT TO anon USING (true);