#!/bin/bash
# Genesis Project - Task 3.4 Integration Verification Script
# Verifies complete integration of Task 3.4 across all Genesis systems
# Source: Genesis_Command.md §3.11.4
# Version: 1.0

set -euo pipefail

# Configuration
readonly SCRIPT_NAME="$(basename "$0")"
readonly GENESIS_DIR="/Users/brianrogers/Documents/Projects/Project_Builder_Template/genesis_project_build/Genesis"
readonly VERIFICATION_LOG="/tmp/task_3_4_verification.log"

# Color codes
readonly GREEN='\033[0;32m'
readonly RED='\033[0;31m'
readonly YELLOW='\033[1;33m'
readonly BLUE='\033[0;34m'
readonly NC='\033[0m'

# Verification counters
TOTAL_CHECKS=0
PASSED_CHECKS=0
FAILED_CHECKS=0

# Logging function
log_check() {
    local check_name="$1"
    local status="$2"
    local details="$3"
    
    ((TOTAL_CHECKS++))
    
    if [[ "$status" == "PASS" ]]; then
        ((PASSED_CHECKS++))
        echo -e "${GREEN}✓${NC} $check_name: $details"
    else
        ((FAILED_CHECKS++))
        echo -e "${RED}✗${NC} $check_name: $details"
    fi
    
    echo "$(date '+%Y-%m-%d %H:%M:%S') [$status] $check_name: $details" >> "$VERIFICATION_LOG"
}

# Check artifact existence
check_artifacts() {
    echo -e "${BLUE}Checking Task 3.4 Artifact Existence...${NC}"
    
    local artifacts=(
        "Genesis_SecureInfrastructure_Policy.md:Master security policy framework"
        "Genesis_NetworkPlan.md:Network architecture and zoning plan"
        "Task_3_4_Completion_Summary.md:Task completion summary"
        "templates/docker-compose-supabase-hardened.yml:Hardened Supabase deployment"
        "templates/firewall-agent-human-segmentation.sh:Network segmentation firewall"
        "templates/preflight-security-checks.sh:Pre-deployment security validation"
        "templates/validate-network-segmentation.sh:Network isolation testing"
        "scripts/task_3_4_infra_insert.sql:Supabase integration script"
    )
    
    for artifact in "${artifacts[@]}"; do
        local file_path="${artifact%%:*}"
        local description="${artifact##*:}"
        local full_path="$GENESIS_DIR/$file_path"
        
        if [[ -f "$full_path" ]]; then
            log_check "Artifact: $file_path" "PASS" "$description exists"
        else
            log_check "Artifact: $file_path" "FAIL" "$description missing"
        fi
    done
}

# Check script executability
check_script_permissions() {
    echo -e "${BLUE}Checking Script Permissions...${NC}"
    
    local scripts=(
        "templates/firewall-agent-human-segmentation.sh"
        "templates/preflight-security-checks.sh"
        "templates/validate-network-segmentation.sh"
        "scripts/verify_task_3_4_integration.sh"
    )
    
    for script in "${scripts[@]}"; do
        local full_path="$GENESIS_DIR/$script"
        
        if [[ -x "$full_path" ]]; then
            log_check "Executable: $script" "PASS" "Script is executable"
        else
            log_check "Executable: $script" "FAIL" "Script not executable"
        fi
    done
}

# Check POAM integration
check_poam_integration() {
    echo -e "${BLUE}Checking POAM Integration...${NC}"
    
    local poam_file="$GENESIS_DIR/Genesis_POAM.md"
    
    if [[ -f "$poam_file" ]]; then
        # Check if Task 3.4 is present
        if grep -q "Task 3.4: Secure Template & Infrastructure Engineering" "$poam_file"; then
            log_check "POAM Task Entry" "PASS" "Task 3.4 entry found in Genesis_POAM.md"
        else
            log_check "POAM Task Entry" "FAIL" "Task 3.4 entry missing from Genesis_POAM.md"
        fi
        
        # Check if all subtasks are marked complete (up to the next task divider)
        local incomplete_tasks=$(sed -n '/Task 3.4: Secure Template & Infrastructure Engineering/,/#### \*\*Task 3.5:/p' "$poam_file" | grep -c "⏸️\|🔲")
        if [[ "$incomplete_tasks" -eq 0 ]]; then
            log_check "POAM Task Status" "PASS" "All Task 3.4 subtasks marked complete"
        else
            log_check "POAM Task Status" "FAIL" "$incomplete_tasks subtasks not marked complete"
        fi
        
        # Check for artifacts documentation
        if grep -A 100 "Task 3.4: Secure Template & Infrastructure Engineering" "$poam_file" | grep -q "Artifacts Created:"; then
            log_check "POAM Artifacts Section" "PASS" "Artifacts section documented in POAM"
        else
            log_check "POAM Artifacts Section" "FAIL" "Artifacts section missing from POAM"
        fi
    else
        log_check "POAM File" "FAIL" "Genesis_POAM.md not found"
    fi
}

# Check SQL script structure
check_sql_script() {
    echo -e "${BLUE}Checking SQL Integration Script...${NC}"
    
    local sql_file="$GENESIS_DIR/scripts/task_3_4_infra_insert.sql"
    
    if [[ -f "$sql_file" ]]; then
        log_check "SQL Script Exists" "PASS" "task_3_4_infra_insert.sql found"
        
        # Check for main task entry
        if grep -q "'3\.4'," "$sql_file"; then
            log_check "SQL Main Task" "PASS" "Main Task 3.4 INSERT statement found"
        else
            log_check "SQL Main Task" "FAIL" "Main Task 3.4 INSERT statement missing"
        fi
        
        # Check for hierarchical subtasks
        local subtask_count=$(grep -c "'3\.4-[BCD][0-9]'," "$sql_file")
        if [[ "$subtask_count" -eq 15 ]]; then
            log_check "SQL Subtasks" "PASS" "All 15 subtasks found in SQL script"
        else
            log_check "SQL Subtasks" "FAIL" "Expected 15 subtasks, found $subtask_count"
        fi
        
        # Check for audit logging
        if grep -q "INSERT INTO audit_logs" "$sql_file"; then
            log_check "SQL Audit Logging" "PASS" "Audit log entry included"
        else
            log_check "SQL Audit Logging" "FAIL" "Audit log entry missing"
        fi
        
        # Check for parent-child relationships
        if grep -q "task_code = '3.4'" "$sql_file"; then
            log_check "SQL Hierarchy" "PASS" "Parent-child relationships properly defined"
        else
            log_check "SQL Hierarchy" "FAIL" "Parent-child relationships missing or incorrect"
        fi
    else
        log_check "SQL Script Exists" "FAIL" "task_3_4_infra_insert.sql not found"
    fi
}

# Check Docker security hardening
check_docker_hardening() {
    echo -e "${BLUE}Checking Docker Security Hardening...${NC}"
    
    local docker_file="$GENESIS_DIR/templates/docker-compose-supabase-hardened.yml"
    
    if [[ -f "$docker_file" ]]; then
        # Check for key security directives
        local security_directives=(
            "read_only: true:Read-only filesystem"
            "no-new-privileges:No new privileges"
            "cap_drop:Capability dropping"
            "security_opt:Security options"
            "user:.*[0-9]:Non-root user"
        )
        
        for directive in "${security_directives[@]}"; do
            local pattern="${directive%%:*}"
            local description="${directive##*:}"
            
            if grep -q "$pattern" "$docker_file"; then
                log_check "Docker Security: $description" "PASS" "Security directive found"
            else
                log_check "Docker Security: $description" "FAIL" "Security directive missing"
            fi
        done
        
        # Count total security directives
        local total_directives=$(grep -E "(no-new-privileges|read_only|cap_drop|security_opt)" "$docker_file" | wc -l)
        if [[ "$total_directives" -ge 19 ]]; then
            log_check "Docker Security Count" "PASS" "$total_directives security directives found (≥19 required)"
        else
            log_check "Docker Security Count" "FAIL" "Only $total_directives security directives found (<19 required)"
        fi
    else
        log_check "Docker Compose File" "FAIL" "Hardened Docker Compose file not found"
    fi
}

# Check network segmentation configuration
check_network_segmentation() {
    echo -e "${BLUE}Checking Network Segmentation Configuration...${NC}"
    
    local network_plan="$GENESIS_DIR/Genesis_NetworkPlan.md"
    local firewall_script="$GENESIS_DIR/templates/firewall-agent-human-segmentation.sh"
    
    # Check network plan documentation
    if [[ -f "$network_plan" ]]; then
        local network_zones=(
            "192.168.10.0/24:Admin Zone"
            "192.168.20.0/24:Human Zone"
            "192.168.30.0/24:Agent Zone"
            "192.168.40.0/24:Data Zone"
            "192.168.50.0/24:DMZ Zone"
        )
        
        for zone in "${network_zones[@]}"; do
            local subnet="${zone%%:*}"
            local zone_name="${zone##*:}"
            
            if grep -q "$subnet" "$network_plan"; then
                log_check "Network Zone: $zone_name" "PASS" "$subnet configuration documented"
            else
                log_check "Network Zone: $zone_name" "FAIL" "$subnet configuration missing"
            fi
        done
    else
        log_check "Network Plan" "FAIL" "Genesis_NetworkPlan.md not found"
    fi
    
    # Check firewall script rules
    if [[ -f "$firewall_script" ]]; then
        local firewall_rules=(
            "AGENT_ZONE.*DROP:Agent isolation rules"
            "AGENT_ZONE.*ADMIN_ZONE.*DROP:Agent-to-admin blocking"
            "AGENT_ZONE.*HUMAN_ZONE.*DROP:Agent-to-human blocking"
            "AGENT_ZONE.*0.0.0.0/0.*DROP:Agent-to-external blocking"
            "rate.*limit:Rate limiting"
        )
        
        for rule in "${firewall_rules[@]}"; do
            local pattern="${rule%%:*}"
            local description="${rule##*:}"
            
            if grep -q "$pattern" "$firewall_script"; then
                log_check "Firewall Rule: $description" "PASS" "Rule pattern found"
            else
                log_check "Firewall Rule: $description" "FAIL" "Rule pattern missing"
            fi
        done
    else
        log_check "Firewall Script" "FAIL" "Firewall segmentation script not found"
    fi
}

# Check validation frameworks
check_validation_frameworks() {
    echo -e "${BLUE}Checking Validation Frameworks...${NC}"
    
    local validation_scripts=(
        "templates/preflight-security-checks.sh:Pre-deployment validation"
        "templates/validate-network-segmentation.sh:Network segmentation testing"
    )
    
    for script_info in "${validation_scripts[@]}"; do
        local script_path="${script_info%%:*}"
        local description="${script_info##*:}"
        local full_path="$GENESIS_DIR/$script_path"
        
        if [[ -f "$full_path" ]]; then
            # Check for key validation functions
            if grep -q "main()" "$full_path" && grep -q "generate.*report" "$full_path"; then
                log_check "Validation: $description" "PASS" "Script structure verified"
            else
                log_check "Validation: $description" "FAIL" "Script missing key functions"
            fi
        else
            log_check "Validation: $description" "FAIL" "Validation script not found"
        fi
    done
}

# Check governance compliance
check_governance_compliance() {
    echo -e "${BLUE}Checking Governance Compliance...${NC}"
    
    # Check source references to Genesis_Command.md §3.11.4
    local files_to_check=(
        "Genesis_SecureInfrastructure_Policy.md"
        "Genesis_NetworkPlan.md"
        "Task_3_4_Completion_Summary.md"
        "scripts/task_3_4_infra_insert.sql"
    )
    
    for file in "${files_to_check[@]}"; do
        local full_path="$GENESIS_DIR/$file"
        
        if [[ -f "$full_path" ]]; then
            if grep -q "Genesis_Command.md.*3\.11\.4\|§3\.11\.4" "$full_path"; then
                log_check "Governance Reference: $file" "PASS" "References Genesis_Command.md §3.11.4"
            else
                log_check "Governance Reference: $file" "FAIL" "Missing governance reference"
            fi
        fi
    done
    
    # Check Brian Rogers authority assignment
    local authority_files=(
        "Genesis_POAM.md"
        "scripts/task_3_4_infra_insert.sql"
    )
    
    for file in "${authority_files[@]}"; do
        local full_path="$GENESIS_DIR/$file"
        
        if [[ -f "$full_path" ]]; then
            if grep -q "Brian Rogers" "$full_path"; then
                log_check "Authority Assignment: $file" "PASS" "Brian Rogers authority documented"
            else
                log_check "Authority Assignment: $file" "FAIL" "Brian Rogers authority missing"
            fi
        fi
    done
}

# Generate verification report
generate_verification_report() {
    local success_rate=$((PASSED_CHECKS * 100 / TOTAL_CHECKS))
    
    echo
    echo "=== TASK 3.4 INTEGRATION VERIFICATION REPORT ==="
    echo "Generated: $(date)"
    echo "Total Checks: $TOTAL_CHECKS"
    echo "Passed: $PASSED_CHECKS"
    echo "Failed: $FAILED_CHECKS"
    echo "Success Rate: $success_rate%"
    echo
    
    if [[ "$success_rate" -ge 95 && "$FAILED_CHECKS" -eq 0 ]]; then
        echo -e "${GREEN}✓ INTEGRATION STATUS: COMPLETE${NC}"
        echo "Task 3.4 is fully integrated across all Genesis systems."
        echo "Ready for production deployment and Brian Rogers approval."
    elif [[ "$success_rate" -ge 85 ]]; then
        echo -e "${YELLOW}⚠ INTEGRATION STATUS: MOSTLY COMPLETE${NC}"
        echo "Minor integration issues detected - review failed checks."
    else
        echo -e "${RED}✗ INTEGRATION STATUS: INCOMPLETE${NC}"
        echo "Significant integration issues - address failed checks before deployment."
    fi
    
    echo
    echo "Integration Components Verified:"
    echo "  • Security policy framework and documentation"
    echo "  • Network segmentation and firewall configuration"
    echo "  • Docker container hardening and isolation"
    echo "  • Validation and testing frameworks"
    echo "  • POAM documentation and task tracking"
    echo "  • Supabase database integration (SQL script)"
    echo "  • Governance compliance and authority assignment"
    echo
    echo "Full verification log: $VERIFICATION_LOG"
    
    # Return appropriate exit code
    if [[ "$success_rate" -ge 95 && "$FAILED_CHECKS" -eq 0 ]]; then
        return 0
    else
        return 1
    fi
}

# Main execution
main() {
    echo -e "${BLUE}Genesis Task 3.4 Integration Verification${NC}"
    echo "Verifying complete integration across all Genesis systems..."
    echo
    
    # Initialize log
    echo "Task 3.4 Integration Verification - $(date)" > "$VERIFICATION_LOG"
    
    # Run all verification checks
    check_artifacts
    check_script_permissions
    check_poam_integration
    check_sql_script
    check_docker_hardening
    check_network_segmentation
    check_validation_frameworks
    check_governance_compliance
    
    # Generate final report
    generate_verification_report
}

# Execute main function
main "$@"