---

# 🌀 Shift Transition Protocol (SSoT-Integrated)

This section documents the formal procedures for shift handoff between human or AI agents. All entries here comply with `Genesis_Command.md §3.8` and are designed to maintain auditability, continuity, and governance integrity.

## 🔚 End-of-Shift Closure Protocol

Performed by the outgoing operator (human or AI):

1. ✅ **Snapshot Dashboard State**  
   Record key governance status: gates, approvals, project statuses.

2. ✅ **Log Summary Update**  
   Append current progress, issues, and shift context to `GenesisDashboardBuildLog.md`.

3. ✅ **Outstanding Task Register**  
   Identify incomplete tasks with:
   - Task ID
   - Responsible party
   - Next action required

4. ✅ **Final Git Commit**  
   Commit all changes with standardized message:  
   ```
   [SHIFT CLOSE YYYY-MM-DDTHH:MMZ] – State frozen, see GenesisDashboardBuildLog.md
   ```

5. ✅ **Optional Supabase Export**  
   Run `export_supabase_state.sh` if scheduled or required.

---

## 🔛 Beginning-of-Shift Opening Protocol

Performed by the incoming operator (human or AI):

1. ✅ **Load Project Artifacts**
   - `Genesis_Command.md`
   - `GENESIS_DASHBOARD.html`
   - `GenesisDashboardBuildLog.md`

2. ✅ **Review Prior Logs**
   - Confirm last shift closure timestamp
   - Reconcile pending tasks or blockers

3. ✅ **Confirm System Health**
   - Validate Supabase schema, RLS policies, and gate-task linkage

4. ✅ **Declare Operational Intent**
   - Update log with:
     - Operator ID
     - Planned actions
     - Expected output
     - Escalation criteria (if applicable)

---

## 📅 Change Log

- **2025-07-17** — Initial formalization of Shift Transition Protocol by ChatGPT based on user directive.
