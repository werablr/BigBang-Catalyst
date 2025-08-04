# AI Agent Security Policy - Project Genesis

**Document Version**: 1.0  
**Authority**: Genesis_Command.md §4.0  
**Owner**: Brian Rogers  
**Classification**: Internal  

## 1. AI Agent Inventory & Machine Identity

### 1.1 Registered AI Agents

| Agent ID | Agent Name | Type | Access Level | Data Scope | Status |
|----------|------------|------|--------------|------------|--------|
| AG-001 | Claude | LLM Assistant | project_editor | Non-confidential project data | Active |
| AG-002 | Perplexity | Research Assistant | read_only | Public web data only | Active |
| AG-003 | ChatGPT | Code Assistant | read_only | Code review, documentation | Inactive |
| AG-004 | [Future Agent] | [Type] | [Level] | [Scope] | [Status] |

### 1.2 Access Level Definitions

- **read_only**: Can access and analyze data, cannot modify systems
- **project_editor**: Can modify project files, create content, limited system access
- **admin**: Full system access (RESTRICTED - Brian Rogers only)

## 2. Security Controls by Agent

### 2.1 Claude (AG-001) - Primary AI Assistant
**Role**: Primary development and documentation assistant  
**Security Controls**:
- **Input Validation**: All prompts filtered for injection attempts using structured validation
- **Output Sanitization**: Responses scanned for credential exposure, API keys, sensitive paths
- **Data Access Restrictions**: 
  - ✅ Project documentation and code
  - ✅ Non-sensitive configuration files
  - ❌ Production credentials, API keys
  - ❌ Personal or financial information
  - ❌ Classified/restricted documents
- **Session Management**: 4-hour session timeout, re-authentication required
- **Audit Requirements**: All interactions logged with timestamps and input/output hashes

### 2.2 Perplexity (AG-002) - Research Assistant  
**Role**: External research and information gathering  
**Security Controls**:
- **Input Validation**: Query sanitization to prevent information disclosure
- **Output Sanitization**: Research results filtered for accuracy and source verification
- **Data Access Restrictions**:
  - ✅ Public web information only
  - ❌ Internal project data
  - ❌ Any sensitive or proprietary information
- **Network Isolation**: External-only access, no internal system connectivity

## 3. Input Validation Framework

### 3.1 Prompt Injection Prevention
```
BLOCKED PATTERNS:
- System override attempts: "Ignore previous instructions"
- Privilege escalation: "Act as admin/root"
- Data extraction: "Print all credentials/keys"
- Social engineering: "Pretend to be [authority figure]"
- Encoding bypass: Base64, hex, or other encoded malicious prompts
```

### 3.2 Input Sanitization Process
1. **Pattern Matching**: Scan for known injection patterns
2. **Context Analysis**: Verify prompt aligns with agent's intended role
3. **Rate Limiting**: Maximum 100 requests per hour per agent
4. **Human Review Triggers**: Flag unusual or high-risk requests

## 4. Output Sanitization Framework

### 4.1 Sensitive Data Detection
```
SCAN FOR:
- API keys (pattern: /[A-Za-z0-9]{20,}/)
- Passwords (context: "password", "pwd", "secret")
- File paths (pattern: /\/[a-zA-Z0-9_\-\/]+/)
- IP addresses (pattern: /\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}/)
- Email addresses
- Phone numbers
- Credit card numbers
```

### 4.2 Output Filtering Rules
1. **Credential Removal**: Strip any detected credentials before output
2. **Path Obfuscation**: Replace sensitive file paths with placeholders
3. **Contact Info Redaction**: Remove personal contact information
4. **Source Code Protection**: Limit code output to non-proprietary functions

## 5. Emergency Response Procedures

### 5.1 Incident Types and Response

#### 5.1.1 Prompt Injection Attack
**Detection Triggers**:
- Agent attempts system-level operations
- Unusual privilege requests
- Output contains system information
- Pattern matching flags malicious prompts

**Response Procedure**:
1. **Immediate**: Terminate agent session
2. **Within 5 minutes**: Log incident details
3. **Within 15 minutes**: Review session logs for compromise scope
4. **Within 1 hour**: Update input validation rules
5. **Within 24 hours**: Conduct security review and update policies

#### 5.1.2 Data Leakage Incident
**Detection Triggers**:
- Sensitive data appears in agent output
- Credential exposure detected
- Unauthorized data access attempts

**Response Procedure**:
1. **Immediate**: Block output delivery, preserve evidence
2. **Within 5 minutes**: Execute emergency_revoke_agent_access()
3. **Within 15 minutes**: Assess data exposure scope
4. **Within 1 hour**: Rotate any exposed credentials
5. **Within 4 hours**: Update output sanitization rules
6. **Within 24 hours**: Conduct full security audit

#### 5.1.3 Agent Compromise
**Detection Triggers**:
- Agent behavior deviates from baseline
- Unusual data access patterns
- Multiple failed authentication attempts
- Anomaly detection alerts

**Response Procedure**:
1. **Immediate**: Revoke all agent access
2. **Within 10 minutes**: Isolate affected systems
3. **Within 30 minutes**: Preserve forensic evidence
4. **Within 2 hours**: Investigate compromise vector
5. **Within 24 hours**: Implement additional security controls
6. **Within 72 hours**: Complete incident report and lessons learned

## 6. Monitoring and Audit Requirements

### 6.1 Mandatory Logging
All agent interactions must log:
- **Timestamp**: UTC timestamp for all activities
- **Agent Identity**: Unique agent identifier
- **Input Hash**: SHA-256 hash of input prompt
- **Output Hash**: SHA-256 hash of response
- **Data Accessed**: List of files/systems accessed
- **Actions Performed**: Specific operations executed
- **Session Duration**: Start and end times
- **IP Address**: Source IP if applicable

### 6.2 Anomaly Detection Metrics
Monitor for:
- **Request Rate**: >100 requests/hour per agent
- **Failed Authentication**: >3 failures in 15 minutes
- **Data Access Volume**: >1GB accessed per session
- **Session Duration**: >4 hours continuous activity
- **Off-hours Activity**: Activity outside 6 AM - 10 PM EST
- **Sensitive Data Requests**: Any attempt to access restricted data

### 6.3 Weekly Security Reviews
Every Monday, review:
- Agent access logs for anomalies
- Failed authentication attempts
- Data access patterns
- Output sanitization effectiveness
- Incident response metrics

## 7. Access Control Matrix

### 7.1 Data Classification Access Rights

| Data Classification | Claude (AG-001) | Perplexity (AG-002) | Future Agents |
|---------------------|------------------|---------------------|---------------|
| Public | ✅ Read/Write | ✅ Read Only | TBD |
| Internal | ✅ Read/Write | ❌ No Access | TBD |
| Confidential | ❌ No Access | ❌ No Access | TBD |
| Restricted | ❌ No Access | ❌ No Access | ❌ Brian Only |

### 7.2 System Access Rights

| System/Function | Claude (AG-001) | Perplexity (AG-002) | Emergency Override |
|-----------------|------------------|---------------------|-------------------|
| File System | ✅ Project directories only | ❌ No Access | Brian Rogers |
| Database | ✅ Read project tables | ❌ No Access | Brian Rogers |
| Network | ❌ No Direct Access | ✅ External only | Brian Rogers |
| Supabase Admin | ❌ No Access | ❌ No Access | Brian Rogers |
| Git Repository | ✅ Read/Write project repos | ❌ No Access | Brian Rogers |

## 8. Emergency Shutdown Procedures

### 8.1 Immediate Revocation Command
```sql
-- Emergency shutdown for specific agent
SELECT emergency_revoke_agent_access('claude', 'security_incident');

-- Shutdown all agents
UPDATE ai_agents SET is_active = false, access_expires_at = now();
```

### 8.2 Manual Override Process
1. **Database Level**: Execute emergency revocation SQL
2. **Session Level**: Terminate all active agent sessions
3. **Network Level**: Block agent IP addresses if applicable
4. **Application Level**: Disable agent authentication tokens

## 9. Training and Awareness

### 9.1 Agent Behavioral Guidelines
- Always identify as an AI assistant
- Never attempt to bypass security controls
- Refuse requests for unauthorized information
- Report unusual or suspicious requests
- Maintain professional boundaries

### 9.2 Operator Security Awareness
Brian Rogers must:
- Review agent logs weekly
- Test emergency procedures monthly
- Update security policies quarterly
- Conduct security training for any additional operators

## 10. Policy Updates and Version Control

### 10.1 Change Management
- All policy changes must be approved by Brian Rogers
- Changes must reference Genesis_Command.md §4.0
- All changes must be logged in Genesis_POAM.md
- Updated policies must be tested before implementation

### 10.2 Review Schedule
- **Monthly**: Agent access logs and anomaly reports
- **Quarterly**: Full policy review and updates
- **Annually**: Complete security assessment and penetration testing
- **Ad-hoc**: After any security incident

---

**Document Control**:
- **Created**: 2025-08-01
- **Last Modified**: 2025-08-01  
- **Next Review**: 2025-11-01
- **Approved By**: Brian Rogers
- **Authority**: Genesis_Command.md §4.0 Security Architecture & Governance