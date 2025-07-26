

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;


CREATE SCHEMA IF NOT EXISTS "public";


ALTER SCHEMA "public" OWNER TO "pg_database_owner";


COMMENT ON SCHEMA "public" IS 'standard public schema';



CREATE OR REPLACE FUNCTION "public"."check_subtask_completion"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    AS $$
DECLARE
    parent_id UUID;
    all_complete BOOLEAN;
    is_validate_task BOOLEAN;
BEGIN
    -- Only proceed if status changed to 'done'
    IF NEW.status = 'done' AND OLD.status != 'done' THEN
        
        -- Check if this is a "validate" task
        is_validate_task := LOWER(NEW.description) LIKE '%validate%';
        
        -- If this has a parent subtask, check if all siblings are complete
        IF NEW.parent_subtask_id IS NOT NULL THEN
            -- Check if all sibling subtasks are complete
            SELECT NOT EXISTS (
                SELECT 1 FROM public.subtasks 
                WHERE parent_subtask_id = NEW.parent_subtask_id 
                AND id != NEW.id 
                AND status != 'done'
            ) INTO all_complete;
            
            -- If all siblings complete and this is validate, update parent
            IF all_complete AND is_validate_task THEN
                UPDATE public.subtasks 
                SET status = 'done'
                WHERE id = NEW.parent_subtask_id;
            END IF;
        END IF;
        
        -- Check if all subtasks for the main task are complete
        SELECT NOT EXISTS (
            SELECT 1 FROM public.subtasks 
            WHERE task_id = NEW.task_id 
            AND status != 'done'
        ) INTO all_complete;
        
        -- If all subtasks complete, update the main task
        IF all_complete THEN
            UPDATE public.tasks 
            SET status = 'done'
            WHERE id = NEW.task_id;
        END IF;
    END IF;
    
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."check_subtask_completion"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."update_sync_status"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    AS $$
BEGIN
    -- Update the sync status timestamp whenever tasks or subtasks change
    UPDATE public.dashboard_sync_status 
    SET last_synced_at = NOW(),
        status = 'in-sync'
    WHERE project_code = 'GENESIS';
    
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."update_sync_status"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."update_task_progress"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    AS $$
BEGIN
    -- When a subtask status changes, update the parent task to in-progress if it's not done
    IF NEW.status = 'in-progress' THEN
        UPDATE public.tasks 
        SET status = 'in-progress'
        WHERE id = NEW.task_id 
        AND status = 'pending';
    END IF;
    
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."update_task_progress"() OWNER TO "postgres";

SET default_tablespace = '';

SET default_table_access_method = "heap";


CREATE TABLE IF NOT EXISTS "public"."approvals" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "project_code" "text",
    "artifact" "text" NOT NULL,
    "status" "text" NOT NULL,
    "approver" "text",
    "override_flag" boolean DEFAULT false,
    "reason" "text",
    "approved_on" timestamp without time zone,
    CONSTRAINT "approvals_status_check" CHECK (("status" = ANY (ARRAY['pending'::"text", 'approved'::"text", 'rejected'::"text"])))
);


ALTER TABLE "public"."approvals" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."audit_logs" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "project_code" "text",
    "event" "text" NOT NULL,
    "timestamp" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "actor" "text"
);


ALTER TABLE "public"."audit_logs" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."dashboard_sync_status" (
    "project_code" "text" NOT NULL,
    "last_synced" timestamp without time zone,
    "valid_state" boolean DEFAULT false,
    "last_synced_at" timestamp with time zone,
    "status" "text"
);


ALTER TABLE "public"."dashboard_sync_status" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."gates" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "project_code" "text",
    "name" "text" NOT NULL,
    "status" "text" NOT NULL,
    "approved_by" "text",
    "approved_on" timestamp without time zone,
    CONSTRAINT "gates_status_check" CHECK (("status" = ANY (ARRAY['planned'::"text", 'in-progress'::"text", 'approved'::"text", 'rejected'::"text"])))
);


ALTER TABLE "public"."gates" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."governance_state_log" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "project_code" "text" NOT NULL,
    "previous_state" "text",
    "new_state" "text" NOT NULL,
    "changed_at" timestamp with time zone DEFAULT "now"(),
    "changed_by" "text"
);


ALTER TABLE "public"."governance_state_log" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."infra_tasks" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "phase" "text" NOT NULL,
    "task" "text" NOT NULL,
    "category" "text",
    "status" "text" DEFAULT 'Not Started'::"text",
    "owner" "text" DEFAULT 'Brian Rogers'::"text",
    "last_updated" "date" DEFAULT CURRENT_DATE,
    CONSTRAINT "infra_tasks_status_check" CHECK (("status" = ANY (ARRAY['Not Started'::"text", 'In Progress'::"text", 'Complete'::"text", 'Blocked'::"text"])))
);


ALTER TABLE "public"."infra_tasks" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."milestones" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "project_code" "text",
    "name" "text" NOT NULL,
    "description" "text",
    "status" "text" NOT NULL,
    "due_date" "date",
    "gate" "text",
    CONSTRAINT "milestones_status_check" CHECK (("status" = ANY (ARRAY['pending'::"text", 'in-progress'::"text", 'complete'::"text"])))
);


ALTER TABLE "public"."milestones" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."phases" (
    "id" integer NOT NULL,
    "name" "text" NOT NULL,
    "description" "text",
    "status" "text" DEFAULT 'pending'::"text" NOT NULL,
    "start_date" "date",
    "end_date" "date",
    "created_at" timestamp with time zone DEFAULT "now"(),
    CONSTRAINT "phases_status_check" CHECK (("status" = ANY (ARRAY['pending'::"text", 'current'::"text", 'complete'::"text"])))
);


ALTER TABLE "public"."phases" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."projects" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "project_code" "text" NOT NULL,
    "name" "text" NOT NULL,
    "dashboard_url" "text",
    "governance_state" "text" DEFAULT '''pending'''::"text"
);


ALTER TABLE "public"."projects" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."subtasks" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "task_id" "uuid",
    "description" "text" NOT NULL,
    "status" "text" DEFAULT 'not-started'::"text" NOT NULL,
    "parent_subtask_id" "uuid",
    "level_name" "text" DEFAULT 'B'::"text",
    CONSTRAINT "subtasks_status_check" CHECK (("status" = ANY (ARRAY['done'::"text", 'in-progress'::"text", 'not-started'::"text"])))
);


ALTER TABLE "public"."subtasks" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."tasks" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "milestone_id" "uuid",
    "description" "text" NOT NULL,
    "status" "text" NOT NULL,
    "gate_id" "uuid",
    "phase_id" integer DEFAULT 2,
    "start_date" "date",
    "end_date" "date",
    "dependencies" "text"[],
    "linked_documents" "text"[],
    CONSTRAINT "tasks_status_check" CHECK (("status" = ANY (ARRAY['pending'::"text", 'in-progress'::"text", 'done'::"text"])))
);


ALTER TABLE "public"."tasks" OWNER TO "postgres";


ALTER TABLE ONLY "public"."approvals"
    ADD CONSTRAINT "approvals_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."audit_logs"
    ADD CONSTRAINT "audit_logs_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."dashboard_sync_status"
    ADD CONSTRAINT "dashboard_sync_status_pkey" PRIMARY KEY ("project_code");



ALTER TABLE ONLY "public"."gates"
    ADD CONSTRAINT "gates_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."governance_state_log"
    ADD CONSTRAINT "governance_state_log_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."infra_tasks"
    ADD CONSTRAINT "infra_tasks_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."milestones"
    ADD CONSTRAINT "milestones_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."phases"
    ADD CONSTRAINT "phases_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."projects"
    ADD CONSTRAINT "projects_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."projects"
    ADD CONSTRAINT "projects_project_code_key" UNIQUE ("project_code");



ALTER TABLE ONLY "public"."subtasks"
    ADD CONSTRAINT "subtasks_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."tasks"
    ADD CONSTRAINT "tasks_pkey" PRIMARY KEY ("id");



CREATE INDEX "idx_infra_tasks_phase" ON "public"."infra_tasks" USING "btree" ("phase");



CREATE INDEX "idx_infra_tasks_status" ON "public"."infra_tasks" USING "btree" ("status");



CREATE INDEX "idx_subtasks_parent_subtask_id" ON "public"."subtasks" USING "btree" ("parent_subtask_id");



CREATE OR REPLACE TRIGGER "gates_sync_update" AFTER INSERT OR DELETE OR UPDATE ON "public"."gates" FOR EACH STATEMENT EXECUTE FUNCTION "public"."update_sync_status"();



CREATE OR REPLACE TRIGGER "phases_sync_update" AFTER INSERT OR DELETE OR UPDATE ON "public"."phases" FOR EACH STATEMENT EXECUTE FUNCTION "public"."update_sync_status"();



CREATE OR REPLACE TRIGGER "subtask_status_propagation" AFTER UPDATE OF "status" ON "public"."subtasks" FOR EACH ROW EXECUTE FUNCTION "public"."check_subtask_completion"();



CREATE OR REPLACE TRIGGER "subtasks_sync_update" AFTER INSERT OR DELETE OR UPDATE ON "public"."subtasks" FOR EACH STATEMENT EXECUTE FUNCTION "public"."update_sync_status"();



CREATE OR REPLACE TRIGGER "task_progress_update" AFTER INSERT OR UPDATE OF "status" ON "public"."subtasks" FOR EACH ROW EXECUTE FUNCTION "public"."update_task_progress"();



CREATE OR REPLACE TRIGGER "tasks_sync_update" AFTER INSERT OR DELETE OR UPDATE ON "public"."tasks" FOR EACH STATEMENT EXECUTE FUNCTION "public"."update_sync_status"();



ALTER TABLE ONLY "public"."approvals"
    ADD CONSTRAINT "approvals_project_code_fkey" FOREIGN KEY ("project_code") REFERENCES "public"."projects"("project_code");



ALTER TABLE ONLY "public"."audit_logs"
    ADD CONSTRAINT "audit_logs_project_code_fkey" FOREIGN KEY ("project_code") REFERENCES "public"."projects"("project_code");



ALTER TABLE ONLY "public"."dashboard_sync_status"
    ADD CONSTRAINT "dashboard_sync_status_project_code_fkey" FOREIGN KEY ("project_code") REFERENCES "public"."projects"("project_code");



ALTER TABLE ONLY "public"."tasks"
    ADD CONSTRAINT "fk_tasks_gate_id" FOREIGN KEY ("gate_id") REFERENCES "public"."gates"("id");



ALTER TABLE ONLY "public"."gates"
    ADD CONSTRAINT "gates_project_code_fkey" FOREIGN KEY ("project_code") REFERENCES "public"."projects"("project_code");



ALTER TABLE ONLY "public"."milestones"
    ADD CONSTRAINT "milestones_project_code_fkey" FOREIGN KEY ("project_code") REFERENCES "public"."projects"("project_code");



ALTER TABLE ONLY "public"."subtasks"
    ADD CONSTRAINT "subtasks_parent_subtask_id_fkey" FOREIGN KEY ("parent_subtask_id") REFERENCES "public"."subtasks"("id");



ALTER TABLE ONLY "public"."subtasks"
    ADD CONSTRAINT "subtasks_task_id_fkey" FOREIGN KEY ("task_id") REFERENCES "public"."tasks"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."tasks"
    ADD CONSTRAINT "tasks_milestone_id_fkey" FOREIGN KEY ("milestone_id") REFERENCES "public"."milestones"("id");



CREATE POLICY "Allow anon read: approvals" ON "public"."approvals" FOR SELECT USING (true);



CREATE POLICY "Allow anon read: audit_logs" ON "public"."audit_logs" FOR SELECT USING (true);



CREATE POLICY "Allow anon read: dashboard_sync_status" ON "public"."dashboard_sync_status" FOR SELECT USING (true);



CREATE POLICY "Allow anon read: gates" ON "public"."gates" FOR SELECT USING (true);



CREATE POLICY "Allow anon read: milestones" ON "public"."milestones" FOR SELECT USING (true);



CREATE POLICY "Allow anon read: projects" ON "public"."projects" FOR SELECT USING (true);



CREATE POLICY "Allow anon read: tasks" ON "public"."tasks" FOR SELECT USING (true);



CREATE POLICY "Allow anon select on audit_logs" ON "public"."audit_logs" FOR SELECT TO "anon" USING (true);



CREATE POLICY "Allow anonymous read access to phases" ON "public"."phases" FOR SELECT TO "anon" USING (true);



CREATE POLICY "Allow anonymous read access to sync status" ON "public"."dashboard_sync_status" FOR SELECT TO "anon" USING (true);



CREATE POLICY "Allow inserts from service role only" ON "public"."governance_state_log" FOR INSERT TO "service_role" WITH CHECK (true);



CREATE POLICY "Allow public read of tasks" ON "public"."tasks" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "Allow read access for dashboard client" ON "public"."dashboard_sync_status" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "Allow read access to audit log" ON "public"."governance_state_log" FOR SELECT TO "anon" USING (true);



CREATE POLICY "Anon read access to task status" ON "public"."tasks" FOR SELECT TO "anon" USING (("status" IS NOT NULL));



CREATE POLICY "Authenticated read" ON "public"."gates" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "Insert approvals - service role only" ON "public"."approvals" FOR INSERT TO "service_role" WITH CHECK (true);



CREATE POLICY "Insert audit logs - service role only" ON "public"."audit_logs" FOR INSERT TO "service_role" WITH CHECK (true);



CREATE POLICY "Insert governance state log - service role only" ON "public"."governance_state_log" FOR INSERT TO "service_role" WITH CHECK (true);



CREATE POLICY "No writes allowed" ON "public"."projects" USING (false) WITH CHECK (false);



CREATE POLICY "Public read access (GENESIS only)" ON "public"."projects" FOR SELECT TO "anon" USING (("project_code" = 'GENESIS'::"text"));



CREATE POLICY "Read milestones - all roles" ON "public"."milestones" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "Read project metadata" ON "public"."projects" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "Service role can manage project records" ON "public"."projects" TO "service_role" USING (true) WITH CHECK (true);



CREATE POLICY "Service role full access" ON "public"."gates" TO "service_role" USING (true) WITH CHECK (true);



CREATE POLICY "Service role manages tasks" ON "public"."tasks" TO "service_role" USING (true) WITH CHECK (true);



CREATE POLICY "Service role write access" ON "public"."dashboard_sync_status" TO "service_role" USING (true) WITH CHECK (true);



CREATE POLICY "Write milestones - service role only" ON "public"."milestones" TO "service_role" USING (true) WITH CHECK (true);



ALTER TABLE "public"."approvals" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."audit_logs" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."dashboard_sync_status" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."gates" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."governance_state_log" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."milestones" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."phases" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."projects" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."tasks" ENABLE ROW LEVEL SECURITY;


GRANT USAGE ON SCHEMA "public" TO "postgres";
GRANT USAGE ON SCHEMA "public" TO "anon";
GRANT USAGE ON SCHEMA "public" TO "authenticated";
GRANT USAGE ON SCHEMA "public" TO "service_role";



GRANT ALL ON FUNCTION "public"."check_subtask_completion"() TO "anon";
GRANT ALL ON FUNCTION "public"."check_subtask_completion"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."check_subtask_completion"() TO "service_role";



GRANT ALL ON FUNCTION "public"."update_sync_status"() TO "anon";
GRANT ALL ON FUNCTION "public"."update_sync_status"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."update_sync_status"() TO "service_role";



GRANT ALL ON FUNCTION "public"."update_task_progress"() TO "anon";
GRANT ALL ON FUNCTION "public"."update_task_progress"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."update_task_progress"() TO "service_role";



GRANT ALL ON TABLE "public"."approvals" TO "anon";
GRANT ALL ON TABLE "public"."approvals" TO "authenticated";
GRANT ALL ON TABLE "public"."approvals" TO "service_role";



GRANT ALL ON TABLE "public"."audit_logs" TO "anon";
GRANT ALL ON TABLE "public"."audit_logs" TO "authenticated";
GRANT ALL ON TABLE "public"."audit_logs" TO "service_role";



GRANT ALL ON TABLE "public"."dashboard_sync_status" TO "anon";
GRANT ALL ON TABLE "public"."dashboard_sync_status" TO "authenticated";
GRANT ALL ON TABLE "public"."dashboard_sync_status" TO "service_role";



GRANT ALL ON TABLE "public"."gates" TO "anon";
GRANT ALL ON TABLE "public"."gates" TO "authenticated";
GRANT ALL ON TABLE "public"."gates" TO "service_role";



GRANT ALL ON TABLE "public"."governance_state_log" TO "anon";
GRANT ALL ON TABLE "public"."governance_state_log" TO "authenticated";
GRANT ALL ON TABLE "public"."governance_state_log" TO "service_role";



GRANT ALL ON TABLE "public"."infra_tasks" TO "anon";
GRANT ALL ON TABLE "public"."infra_tasks" TO "authenticated";
GRANT ALL ON TABLE "public"."infra_tasks" TO "service_role";



GRANT ALL ON TABLE "public"."milestones" TO "anon";
GRANT ALL ON TABLE "public"."milestones" TO "authenticated";
GRANT ALL ON TABLE "public"."milestones" TO "service_role";



GRANT ALL ON TABLE "public"."phases" TO "anon";
GRANT ALL ON TABLE "public"."phases" TO "authenticated";
GRANT ALL ON TABLE "public"."phases" TO "service_role";



GRANT ALL ON TABLE "public"."projects" TO "anon";
GRANT ALL ON TABLE "public"."projects" TO "authenticated";
GRANT ALL ON TABLE "public"."projects" TO "service_role";



GRANT ALL ON TABLE "public"."subtasks" TO "anon";
GRANT ALL ON TABLE "public"."subtasks" TO "authenticated";
GRANT ALL ON TABLE "public"."subtasks" TO "service_role";



GRANT ALL ON TABLE "public"."tasks" TO "anon";
GRANT ALL ON TABLE "public"."tasks" TO "authenticated";
GRANT ALL ON TABLE "public"."tasks" TO "service_role";



ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "postgres";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "anon";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "authenticated";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "service_role";






ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "postgres";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "anon";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "authenticated";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "service_role";






ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "postgres";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "anon";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "authenticated";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "service_role";






RESET ALL;
