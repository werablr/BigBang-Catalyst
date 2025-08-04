# Governance_Automation_Protocols.md

**Purpose:**  
Codify automation-based governance rules for files subordinate to the SSoT (`Genesis_Command.md`) and POAM (`Genesis_POAM.md`).

**Status:** Active | **Owner:** Brian Rogers | **Gate:** 2 | **Source:** Genesis_Command.md §4.4

---

## 1. Enforcement Principles

- No derived file shall exist independently of its source.
- Manual edits are forbidden for any machine-generated artifact.
- All derived outputs must be created by deterministic automation tools (e.g., `extract_structured_poam.py`).
- Enforcement shall be tested and validated during Gate 3.

## 2. Trigger Mechanisms

| Trigger | Action |
|--------|--------|
| Commit includes `Genesis_POAM.md` | Run POAM extraction + validation |
| Commit includes `Genesis_Command.md` | Run downstream logic injection, schema sync, template enforcement |
| Commit includes `/catalyst/Templates/` | Validate YAML front matter, agent block, governance trace |
| Commit includes dashboard logic | Validate schema-to-dashboard task consistency |

## 3. Hook Reference Scripts

| Script | Purpose |
|--------|---------|
| `extract_structured_poam.py` | Regenerates flat POAM task table |
| `validate_structured_poam.sh` | Confirms sync between narrative and structured |
| `inject_git_log.sh` | Inserts Git commit into Markdown header |
| `validate_yaml_headers.sh` | Ensures templates are compliant with metadata rules |

## 4. Audit Requirements

- All regenerations must be logged in `governance_state_log` or equivalent audit ledger
- All structured task files must include `last_synced_sha`
- Audit failures must halt commits

## 5. Governance Integration

- Reference this document from `Genesis_Command.md §4.4`
- Treat this file as authoritative on automation logic