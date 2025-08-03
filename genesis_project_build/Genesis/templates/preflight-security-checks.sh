#!/bin/bash
# Genesis Project - Preflight Security Checks for Local Development
# Task: 3.4 - Secure Template & Infrastructure Engineering
# Source: Genesis_Command.md §3.11.4
# Security Level: HIGH
# Version: 1.0

set -euo pipefail

# Script Configuration
readonly SCRIPT_NAME="$(basename "$0")"
readonly LOG_FILE="/var/log/genesis-preflight.log"
readonly CHECK_RESULTS="/tmp/genesis-security-check-results.json"
readonly MIN_SECURITY_SCORE=80

# Color codes for output
readonly RED='\033[0;31m'
readonly GREEN='\033[0;32m'
readonly YELLOW='\033[1;33m'
readonly BLUE='\033[0;34m'
readonly NC='\033[0m' # No Color

# Security check counters
TOTAL_CHECKS=0
PASSED_CHECKS=0
FAILED_CHECKS=0
WARNING_CHECKS=0

# Logging function
log_message() {
    local level="$1"
    local message="$2"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] [$level] $SCRIPT_NAME: $message" | tee -a "$LOG_FILE"
}

# Security check result tracking
record_check() {
    local check_name="$1"
    local status="$2"
    local message="$3"
    local severity="${4:-MEDIUM}"
    
    ((TOTAL_CHECKS++))
    
    case "$status" in
        "PASS")
            ((PASSED_CHECKS++))
            echo -e "${GREEN}✓${NC} $check_name: $message"
            ;;
        "FAIL")
            ((FAILED_CHECKS++))
            echo -e "${RED}✗${NC} $check_name: $message"
            ;;
        "WARN")
            ((WARNING_CHECKS++))
            echo -e "${YELLOW}⚠${NC} $check_name: $message"
            ;;
    esac
    
    # Store in JSON for programmatic access
    cat << EOF >> "$CHECK_RESULTS"
{
  "check": "$check_name",
  "status": "$status",
  "message": "$message",
  "severity": "$severity",
  "timestamp": "$(date -Iseconds)"
},
EOF
}

# Check if running on supported platform
check_platform_support() {
    local check_name="Platform Support"
    
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        record_check "$check_name" "PASS" "Linux platform detected - fully supported"
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        record_check "$check_name" "WARN" "macOS platform - some security features may be limited"
    elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "win32" ]]; then
        record_check "$check_name" "FAIL" "Windows platform - not recommended for Genesis deployment" "HIGH"
    else
        record_check "$check_name" "WARN" "Unknown platform: $OSTYPE - proceed with caution"
    fi
}

# Check firewall status
check_firewall_status() {
    local check_name="Host Firewall"
    
    if command -v ufw >/dev/null 2>&1; then
        if ufw status | grep -q "Status: active"; then
            record_check "$check_name" "PASS" "UFW firewall is active"
        else
            record_check "$check_name" "FAIL" "UFW firewall is inactive" "HIGH"
        fi
    elif command -v firewall-cmd >/dev/null 2>&1; then
        if systemctl is-active --quiet firewalld; then
            record_check "$check_name" "PASS" "Firewalld is active"
        else
            record_check "$check_name" "FAIL" "Firewalld is inactive" "HIGH"
        fi
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        if /usr/libexec/ApplicationFirewall/socketfilterfw --getglobalstate | grep -q "enabled"; then
            record_check "$check_name" "PASS" "macOS Application Firewall is enabled"
        else
            record_check "$check_name" "FAIL" "macOS Application Firewall is disabled" "HIGH"
        fi
    else
        record_check "$check_name" "WARN" "Could not detect firewall status"
    fi
}

# Check for Docker security configuration
check_docker_security() {
    local check_name="Docker Security"
    
    if ! command -v docker >/dev/null 2>&1; then
        record_check "$check_name" "WARN" "Docker not installed - required for Genesis deployment"
        return
    fi
    
    # Check if Docker daemon is running
    if ! docker info >/dev/null 2>&1; then
        record_check "$check_name" "FAIL" "Docker daemon is not running" "HIGH"
        return
    fi
    
    # Check Docker version
    local docker_version=$(docker version --format '{{.Server.Version}}' 2>/dev/null)
    if [[ -n "$docker_version" ]]; then
        record_check "$check_name" "PASS" "Docker $docker_version is running"
    else
        record_check "$check_name" "FAIL" "Could not determine Docker version" "MEDIUM"
    fi
    
    # Check for rootless Docker
    if docker info 2>/dev/null | grep -q "rootless"; then
        record_check "Docker Rootless" "PASS" "Docker is running in rootless mode"
    else
        record_check "Docker Rootless" "WARN" "Docker is running as root - consider rootless mode"
    fi
    
    # Check Docker daemon configuration
    local docker_config="/etc/docker/daemon.json"
    if [[ -f "$docker_config" ]]; then
        record_check "Docker Config" "PASS" "Docker daemon configuration found"
        
        # Check for security options
        if grep -q "userns-remap" "$docker_config" 2>/dev/null; then
            record_check "Docker User Namespace" "PASS" "User namespace remapping enabled"
        else
            record_check "Docker User Namespace" "WARN" "User namespace remapping not configured"
        fi
    else
        record_check "Docker Config" "WARN" "Docker daemon configuration not found"
    fi
}

# Check network security
check_network_security() {
    local check_name="Network Security"
    
    # Check for open ports
    local listening_ports=$(netstat -tuln 2>/dev/null | grep LISTEN | wc -l || echo "0")
    if [[ "$listening_ports" -lt 20 ]]; then
        record_check "Listening Ports" "PASS" "$listening_ports listening ports detected"
    elif [[ "$listening_ports" -lt 50 ]]; then
        record_check "Listening Ports" "WARN" "$listening_ports listening ports - review necessity"
    else
        record_check "Listening Ports" "FAIL" "$listening_ports listening ports - too many exposed services" "MEDIUM"
    fi
    
    # Check for common insecure services
    local insecure_services=("telnet" "ftp" "rsh" "rlogin")
    local found_insecure=false
    
    for service in "${insecure_services[@]}"; do
        if netstat -tuln 2>/dev/null | grep -E ":23|:21|:513|:514" >/dev/null; then
            record_check "Insecure Services" "FAIL" "Insecure service $service detected" "HIGH"
            found_insecure=true
        fi
    done
    
    if [[ "$found_insecure" == false ]]; then
        record_check "Insecure Services" "PASS" "No common insecure services detected"
    fi
    
    # Check SSH configuration if present
    if [[ -f "/etc/ssh/sshd_config" ]]; then
        local ssh_config="/etc/ssh/sshd_config"
        
        if grep -q "^PasswordAuthentication no" "$ssh_config" 2>/dev/null; then
            record_check "SSH Password Auth" "PASS" "SSH password authentication disabled"
        else
            record_check "SSH Password Auth" "WARN" "SSH password authentication may be enabled"
        fi
        
        if grep -q "^PermitRootLogin no" "$ssh_config" 2>/dev/null; then
            record_check "SSH Root Login" "PASS" "SSH root login disabled"
        else
            record_check "SSH Root Login" "FAIL" "SSH root login may be enabled" "HIGH"
        fi
    fi
}

# Check file system security
check_filesystem_security() {
    local check_name="File System Security"
    
    # Check /tmp mount options
    if mount | grep -E "^.* on /tmp " | grep -q "noexec"; then
        record_check "Temp Filesystem" "PASS" "/tmp mounted with noexec"
    else
        record_check "Temp Filesystem" "WARN" "/tmp not mounted with noexec - consider hardening"
    fi
    
    # Check for world-writable files in critical directories
    local critical_dirs=("/etc" "/bin" "/sbin" "/usr/bin" "/usr/sbin")
    local found_writable=false
    
    for dir in "${critical_dirs[@]}"; do
        if [[ -d "$dir" ]]; then
            local writable_files=$(find "$dir" -type f -perm -002 2>/dev/null | head -5)
            if [[ -n "$writable_files" ]]; then
                record_check "World Writable Files" "FAIL" "World-writable files found in $dir" "HIGH"
                found_writable=true
                break
            fi
        fi
    done
    
    if [[ "$found_writable" == false ]]; then
        record_check "World Writable Files" "PASS" "No world-writable files in critical directories"
    fi
    
    # Check for SUID/SGID files
    local suid_count=$(find /usr -type f \( -perm -4000 -o -perm -2000 \) 2>/dev/null | wc -l)
    if [[ "$suid_count" -lt 100 ]]; then
        record_check "SUID/SGID Files" "PASS" "$suid_count SUID/SGID files found"
    else
        record_check "SUID/SGID Files" "WARN" "$suid_count SUID/SGID files - review necessity"
    fi
}

# Check system updates
check_system_updates() {
    local check_name="System Updates"
    
    if command -v apt >/dev/null 2>&1; then
        # Debian/Ubuntu
        local updates=$(apt list --upgradable 2>/dev/null | grep -c upgradable || echo "0")
        if [[ "$updates" -eq 0 ]]; then
            record_check "$check_name" "PASS" "System is up to date"
        elif [[ "$updates" -lt 10 ]]; then
            record_check "$check_name" "WARN" "$updates updates available"
        else
            record_check "$check_name" "FAIL" "$updates updates available - update system" "MEDIUM"
        fi
    elif command -v yum >/dev/null 2>&1; then
        # Red Hat/CentOS
        local updates=$(yum check-update --quiet 2>/dev/null | wc -l || echo "0")
        if [[ "$updates" -eq 0 ]]; then
            record_check "$check_name" "PASS" "System is up to date"
        else
            record_check "$check_name" "WARN" "Updates may be available - check with 'yum check-update'"
        fi
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS
        if softwareupdate -l 2>/dev/null | grep -q "No new software available"; then
            record_check "$check_name" "PASS" "macOS is up to date"
        else
            record_check "$check_name" "WARN" "macOS updates may be available"
        fi
    else
        record_check "$check_name" "WARN" "Could not check system updates"
    fi
}

# Check encryption status
check_encryption() {
    local check_name="Disk Encryption"
    
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        # Check for LUKS encryption
        if lsblk -f | grep -q "crypto_LUKS"; then
            record_check "$check_name" "PASS" "LUKS disk encryption detected"
        else
            record_check "$check_name" "WARN" "Disk encryption not detected - consider enabling"
        fi
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        # Check FileVault on macOS
        if fdesetup status | grep -q "FileVault is On"; then
            record_check "$check_name" "PASS" "FileVault encryption enabled"
        else
            record_check "$check_name" "FAIL" "FileVault encryption disabled" "HIGH"
        fi
    else
        record_check "$check_name" "WARN" "Could not check disk encryption status"
    fi
}

# Check for security tools
check_security_tools() {
    local check_name="Security Tools"
    
    local security_tools=("fail2ban" "rkhunter" "chkrootkit" "aide" "lynis")
    local found_tools=0
    
    for tool in "${security_tools[@]}"; do
        if command -v "$tool" >/dev/null 2>&1; then
            ((found_tools++))
            record_check "Security Tool: $tool" "PASS" "$tool is installed"
        fi
    done
    
    if [[ "$found_tools" -eq 0 ]]; then
        record_check "Security Tools" "WARN" "No security tools detected - consider installing fail2ban, rkhunter"
    else
        record_check "Security Tools" "PASS" "$found_tools security tools installed"
    fi
}

# Check Genesis-specific configurations
check_genesis_config() {
    local check_name="Genesis Configuration"
    
    # Check for Genesis project directory
    if [[ -d "genesis_project_build" ]]; then
        record_check "Genesis Directory" "PASS" "Genesis project directory found"
        
        # Check for sensitive files
        local sensitive_files=("secrets" "keys" ".env" "passwords")
        for pattern in "${sensitive_files[@]}"; do
            if find genesis_project_build -name "*$pattern*" -type f 2>/dev/null | grep -q .; then
                record_check "Sensitive Files" "WARN" "Potential sensitive files found - ensure proper protection"
                break
            fi
        done
        
        # Check file permissions
        local bad_perms=$(find genesis_project_build -type f -perm -044 2>/dev/null | head -5)
        if [[ -n "$bad_perms" ]]; then
            record_check "File Permissions" "WARN" "Files with permissive permissions found"
        else
            record_check "File Permissions" "PASS" "File permissions appear secure"
        fi
    else
        record_check "Genesis Directory" "WARN" "Genesis project directory not found in current location"
    fi
    
    # Check for Docker Compose files
    if [[ -f "docker-compose.yml" ]] || [[ -f "docker-compose-supabase-hardened.yml" ]]; then
        record_check "Docker Compose" "PASS" "Docker Compose configuration found"
        
        # Check for exposed ports in compose files
        if grep -r "0.0.0.0:" *.yml 2>/dev/null; then
            record_check "Docker Port Exposure" "FAIL" "Services exposed to all interfaces (0.0.0.0)" "HIGH"
        else
            record_check "Docker Port Exposure" "PASS" "No services exposed to all interfaces"
        fi
    fi
}

# Check environment variables
check_environment_variables() {
    local check_name="Environment Variables"
    
    # Check for potentially dangerous environment variables
    local dangerous_vars=("DOCKER_HOST" "KUBECONFIG" "AWS_ACCESS_KEY_ID" "GITHUB_TOKEN")
    local found_dangerous=false
    
    for var in "${dangerous_vars[@]}"; do
        if [[ -n "${!var:-}" ]]; then
            record_check "Environment Variable: $var" "WARN" "$var is set in environment"
            found_dangerous=true
        fi
    done
    
    if [[ "$found_dangerous" == false ]]; then
        record_check "Dangerous Env Vars" "PASS" "No dangerous environment variables detected"
    fi
    
    # Check for .env files
    local env_files=$(find . -name ".env*" -type f 2>/dev/null | head -5)
    if [[ -n "$env_files" ]]; then
        record_check "Environment Files" "WARN" ".env files found - ensure they contain no secrets"
    else
        record_check "Environment Files" "PASS" "No .env files found"
    fi
}

# Generate security report
generate_report() {
    local score=$((PASSED_CHECKS * 100 / TOTAL_CHECKS))
    
    echo
    echo "=== GENESIS SECURITY PREFLIGHT REPORT ==="
    echo "Generated: $(date)"
    echo "Total Checks: $TOTAL_CHECKS"
    echo "Passed: $PASSED_CHECKS"
    echo "Failed: $FAILED_CHECKS"
    echo "Warnings: $WARNING_CHECKS"
    echo "Security Score: $score%"
    echo
    
    if [[ "$score" -ge "$MIN_SECURITY_SCORE" ]]; then
        echo -e "${GREEN}✓ SECURITY ASSESSMENT: ACCEPTABLE${NC}"
        echo "System meets minimum security requirements for Genesis deployment."
    else
        echo -e "${RED}✗ SECURITY ASSESSMENT: INSUFFICIENT${NC}"
        echo "System does not meet minimum security requirements."
        echo "Address critical and high-severity issues before proceeding."
    fi
    
    echo
    echo "Detailed results saved to: $CHECK_RESULTS"
    echo "Full log available at: $LOG_FILE"
    
    # Return appropriate exit code
    if [[ "$score" -ge "$MIN_SECURITY_SCORE" && "$FAILED_CHECKS" -eq 0 ]]; then
        return 0
    else
        return 1
    fi
}

# Main execution
main() {
    echo -e "${BLUE}Genesis Project - Security Preflight Checks${NC}"
    echo "Scanning system for security vulnerabilities and misconfigurations..."
    echo
    
    # Initialize results file
    echo "[" > "$CHECK_RESULTS"
    
    # Run all security checks
    check_platform_support
    check_firewall_status
    check_docker_security
    check_network_security
    check_filesystem_security
    check_system_updates
    check_encryption
    check_security_tools
    check_genesis_config
    check_environment_variables
    
    # Close JSON array
    sed -i '$ s/,$//' "$CHECK_RESULTS" 2>/dev/null || true
    echo "]" >> "$CHECK_RESULTS"
    
    # Generate final report
    generate_report
}

# Help function
show_help() {
    cat << EOF
Genesis Security Preflight Checks

Usage: $0 [OPTIONS]

Options:
    --help          Show this help message
    --verbose       Enable verbose logging
    --json          Output results in JSON format only
    --fix           Attempt to fix common issues (interactive)

This script performs comprehensive security checks including:
    • Platform and OS security configuration
    • Firewall and network security settings
    • Docker container security
    • File system permissions and encryption
    • System updates and patch status
    • Security tool availability
    • Genesis-specific configuration issues

Exit Codes:
    0    All checks passed or only warnings
    1    Critical security issues found
    2    Script execution error

Examples:
    $0                    # Run all security checks
    $0 --json            # Output JSON results only
    $0 --verbose         # Detailed logging output

EOF
}

# Command line argument handling
case "${1:-}" in
    --help|-h)
        show_help
        exit 0
        ;;
    --json)
        main >/dev/null 2>&1
        cat "$CHECK_RESULTS"
        exit 0
        ;;
    --verbose)
        set -x
        main
        ;;
    "")
        main
        ;;
    *)
        echo "Unknown option: $1"
        show_help
        exit 2
        ;;
esac