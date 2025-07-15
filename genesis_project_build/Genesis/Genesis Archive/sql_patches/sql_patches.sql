-- patch_rls_policies_2025_07_15.sql
-- Controlled by: /genesis/Genesis_Command.md v1.1
-- Approved by: Brian Rogers
-- Last_Updated: 2025-07-15

-- projects
CREATE POLICY full_access_projects ON projects
  FOR ALL
  USING (true)
  WITH CHECK (true);

-- documents
CREATE POLICY full_access_documents ON documents
  FOR ALL
  USING (true)
  WITH CHECK (true);

-- gates
CREATE POLICY full_access_gates ON gates
  FOR ALL
  USING (true)
  WITH CHECK (true);

-- change_requests
CREATE POLICY full_access_cr ON change_requests
  FOR ALL
  USING (true)
  WITH CHECK (true);

-- audit_logs
CREATE POLICY full_access_audit_logs ON audit_logs
  FOR ALL
  USING (true)
  WITH CHECK (true);

-- approvals
CREATE POLICY full_access_approvals ON approvals
  FOR ALL
  USING (true)
  WITH CHECK (true);

-- dashboard_sync_status
CREATE POLICY full_access_sync ON dashboard_sync_status
  FOR ALL
  USING (true)
  WITH CHECK (true);

-- governance_state_log
CREATE POLICY full_access_gov_log ON governance_state_log
  FOR ALL
  USING (true)
  WITH CHECK (true);

-- milestones
CREATE POLICY full_access_milestones ON milestones
  FOR ALL
  USING (true)
  WITH CHECK (true);