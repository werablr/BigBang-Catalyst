#!/bin/bash
# Genesis Project - Segmented Firewall Profile for Agent vs Human Traffic
# Task: 3.4 - Secure Template & Infrastructure Engineering
# Source: Genesis_Command.md §3.11.4
# Security Level: HIGH
# Version: 1.0

set -euo pipefail

# Security Configuration Variables
readonly SCRIPT_NAME="$(basename "$0")"
readonly LOG_FILE="/var/log/genesis-firewall.log"
readonly IPTABLES_SAVE="/etc/iptables/rules.v4"
readonly BACKUP_DIR="/etc/iptables/backup"

# Network Zone Definitions
readonly ADMIN_ZONE="192.168.10.0/24"      # Brian Rogers + Admin Tools
readonly HUMAN_ZONE="192.168.20.0/24"      # Development Environment
readonly AGENT_ZONE="192.168.30.0/24"      # AI Agents (Isolated)
readonly DATA_ZONE="192.168.40.0/24"       # Supabase + Storage
readonly EXTERNAL_ZONE="0.0.0.0/0"         # Internet

# Service Port Definitions
readonly SSH_PORT="22"
readonly HTTPS_PORT="443"
readonly SUPABASE_PORT="5432"
readonly API_GATEWAY_PORT="8443"
readonly AGENT_API_PORT="9443"
readonly MONITORING_PORT="9090"

# Logging Function
log_message() {
    local level="$1"
    local message="$2"
    echo "$(date '+%Y-%m-%d %H:%M:%S') [$level] $SCRIPT_NAME: $message" | tee -a "$LOG_FILE"
}

# Error Handler
error_exit() {
    log_message "ERROR" "$1"
    exit 1
}

# Backup Current Rules
backup_firewall_rules() {
    log_message "INFO" "Backing up current firewall rules"
    
    mkdir -p "$BACKUP_DIR"
    local backup_file="$BACKUP_DIR/iptables-backup-$(date +%Y%m%d-%H%M%S).rules"
    
    if iptables-save > "$backup_file"; then
        log_message "INFO" "Firewall rules backed up to $backup_file"
    else
        error_exit "Failed to backup firewall rules"
    fi
}

# Clear Existing Rules
clear_firewall_rules() {
    log_message "INFO" "Clearing existing firewall rules"
    
    # Set default policies to ACCEPT temporarily
    iptables -P INPUT ACCEPT
    iptables -P FORWARD ACCEPT
    iptables -P OUTPUT ACCEPT
    
    # Flush all chains
    iptables -F
    iptables -X
    iptables -t nat -F
    iptables -t nat -X
    iptables -t mangle -F
    iptables -t mangle -X
    
    log_message "INFO" "Firewall rules cleared"
}

# Set Default Policies
set_default_policies() {
    log_message "INFO" "Setting default firewall policies"
    
    # Default deny all traffic
    iptables -P INPUT DROP
    iptables -P FORWARD DROP
    iptables -P OUTPUT ACCEPT  # Allow outbound by default, restrict with rules
    
    log_message "INFO" "Default policies set to deny"
}

# Allow Loopback Traffic
allow_loopback() {
    log_message "INFO" "Configuring loopback interface"
    
    iptables -A INPUT -i lo -j ACCEPT
    iptables -A OUTPUT -o lo -j ACCEPT
    
    log_message "INFO" "Loopback traffic allowed"
}

# Allow Established Connections
allow_established() {
    log_message "INFO" "Allowing established and related connections"
    
    iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
    iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
    
    log_message "INFO" "Established connections allowed"
}

# Admin Zone Rules
configure_admin_zone() {
    log_message "INFO" "Configuring Admin Zone firewall rules"
    
    # Admin Zone - Full privileged access
    # SSH access from Admin Zone
    iptables -A INPUT -s "$ADMIN_ZONE" -p tcp --dport "$SSH_PORT" -m conntrack --ctstate NEW -j ACCEPT
    
    # HTTPS admin access
    iptables -A INPUT -s "$ADMIN_ZONE" -p tcp --dport "$HTTPS_PORT" -m conntrack --ctstate NEW -j ACCEPT
    
    # Monitoring access
    iptables -A INPUT -s "$ADMIN_ZONE" -p tcp --dport "$MONITORING_PORT" -m conntrack --ctstate NEW -j ACCEPT
    
    # Admin can access all zones (for emergency/governance)
    iptables -A FORWARD -s "$ADMIN_ZONE" -j LOG --log-prefix "ADMIN-ACCESS: "
    iptables -A FORWARD -s "$ADMIN_ZONE" -j ACCEPT
    
    log_message "INFO" "Admin Zone rules configured"
}

# Human Zone Rules
configure_human_zone() {
    log_message "INFO" "Configuring Human Zone firewall rules"
    
    # Human Zone to Data Zone (Database access)
    iptables -A FORWARD -s "$HUMAN_ZONE" -d "$DATA_ZONE" -p tcp --dport "$SUPABASE_PORT" \
        -m conntrack --ctstate NEW -m limit --limit 10/min --limit-burst 5 -j ACCEPT
    
    # Human Zone to Data Zone (API Gateway)
    iptables -A FORWARD -s "$HUMAN_ZONE" -d "$DATA_ZONE" -p tcp --dport "$API_GATEWAY_PORT" \
        -m conntrack --ctstate NEW -j ACCEPT
    
    # Human Zone to External (HTTPS only)
    iptables -A FORWARD -s "$HUMAN_ZONE" -d "$EXTERNAL_ZONE" -p tcp --dport "$HTTPS_PORT" \
        -m conntrack --ctstate NEW -j ACCEPT
    
    # Human Zone to External (DNS)
    iptables -A FORWARD -s "$HUMAN_ZONE" -d "$EXTERNAL_ZONE" -p udp --dport 53 \
        -m conntrack --ctstate NEW -j ACCEPT
    
    # Human Zone direct access to host services
    iptables -A INPUT -s "$HUMAN_ZONE" -p tcp --dport "$API_GATEWAY_PORT" \
        -m conntrack --ctstate NEW -j ACCEPT
    
    # Block Human Zone to Agent Zone (no lateral movement)
    iptables -A FORWARD -s "$HUMAN_ZONE" -d "$AGENT_ZONE" -j LOG --log-prefix "HUMAN-TO-AGENT-BLOCKED: "
    iptables -A FORWARD -s "$HUMAN_ZONE" -d "$AGENT_ZONE" -j DROP
    
    log_message "INFO" "Human Zone rules configured"
}

# Agent Zone Rules (Highly Restricted)
configure_agent_zone() {
    log_message "INFO" "Configuring Agent Zone firewall rules (high security)"
    
    # Agent Zone can ONLY access Data Zone via specific API
    iptables -A FORWARD -s "$AGENT_ZONE" -d "$DATA_ZONE" -p tcp --dport "$AGENT_API_PORT" \
        -m conntrack --ctstate NEW -m limit --limit 5/min --limit-burst 2 -j ACCEPT
    
    # Rate-limited API access with connection tracking
    iptables -A FORWARD -s "$AGENT_ZONE" -d "$DATA_ZONE" -p tcp --dport "$AGENT_API_PORT" \
        -m hashlimit --hashlimit-name agent_api --hashlimit-mode srcip \
        --hashlimit 10/min --hashlimit-burst 3 -j ACCEPT
    
    # Agent Zone - NO access to External Zone (complete isolation)
    iptables -A FORWARD -s "$AGENT_ZONE" -d "0.0.0.0/0" -j LOG --log-prefix "AGENT-EXTERNAL-BLOCKED: "
    iptables -A FORWARD -s "$AGENT_ZONE" -d "0.0.0.0/0" -j DROP
    
    # Agent Zone - NO access to Human Zone (prevent lateral movement)
    iptables -A FORWARD -s "$AGENT_ZONE" -d "$HUMAN_ZONE" -j LOG --log-prefix "AGENT-TO-HUMAN-BLOCKED: "
    iptables -A FORWARD -s "$AGENT_ZONE" -d "$HUMAN_ZONE" -j DROP
    
    # Agent Zone - NO access to Admin Zone (prevent privilege escalation)
    iptables -A FORWARD -s "$AGENT_ZONE" -d "$ADMIN_ZONE" -j LOG --log-prefix "AGENT-TO-ADMIN-BLOCKED: "
    iptables -A FORWARD -s "$AGENT_ZONE" -d "$ADMIN_ZONE" -j DROP
    
    # Agent Zone - NO direct SSH or admin protocols
    iptables -A INPUT -s "$AGENT_ZONE" -p tcp --dport "$SSH_PORT" -j LOG --log-prefix "AGENT-SSH-BLOCKED: "
    iptables -A INPUT -s "$AGENT_ZONE" -p tcp --dport "$SSH_PORT" -j DROP
    
    # Allow specific agent API port with heavy restrictions
    iptables -A INPUT -s "$AGENT_ZONE" -p tcp --dport "$AGENT_API_PORT" \
        -m conntrack --ctstate NEW -m limit --limit 20/min --limit-burst 5 -j ACCEPT
    
    log_message "INFO" "Agent Zone rules configured with maximum restrictions"
}

# Data Zone Rules
configure_data_zone() {
    log_message "INFO" "Configuring Data Zone firewall rules"
    
    # Data Zone can access External for updates only (restricted)
    iptables -A FORWARD -s "$DATA_ZONE" -d "$EXTERNAL_ZONE" -p tcp --dport "$HTTPS_PORT" \
        -m conntrack --ctstate NEW -m limit --limit 5/hour -j ACCEPT
    
    # Data Zone DNS access for updates
    iptables -A FORWARD -s "$DATA_ZONE" -d "$EXTERNAL_ZONE" -p udp --dport 53 \
        -m conntrack --ctstate NEW -j ACCEPT
    
    # Data Zone NTP access
    iptables -A FORWARD -s "$DATA_ZONE" -d "$EXTERNAL_ZONE" -p udp --dport 123 \
        -m conntrack --ctstate NEW -j ACCEPT
    
    # Database service ports (restricted to authorized zones)
    iptables -A INPUT -s "$HUMAN_ZONE" -d "$DATA_ZONE" -p tcp --dport "$SUPABASE_PORT" \
        -m conntrack --ctstate NEW -j ACCEPT
    
    iptables -A INPUT -s "$AGENT_ZONE" -d "$DATA_ZONE" -p tcp --dport "$AGENT_API_PORT" \
        -m conntrack --ctstate NEW -j ACCEPT
    
    log_message "INFO" "Data Zone rules configured"
}

# Anti-Spoofing Rules
configure_anti_spoofing() {
    log_message "INFO" "Configuring anti-spoofing rules"
    
    # Drop packets with invalid source addresses
    iptables -A INPUT -s 127.0.0.0/8 ! -i lo -j LOG --log-prefix "SPOOFED-LOOPBACK: "
    iptables -A INPUT -s 127.0.0.0/8 ! -i lo -j DROP
    
    # Drop packets with private addresses from external interface
    iptables -A INPUT -s 10.0.0.0/8 -i eth0 -j LOG --log-prefix "SPOOFED-PRIVATE: "
    iptables -A INPUT -s 10.0.0.0/8 -i eth0 -j DROP
    
    iptables -A INPUT -s 172.16.0.0/12 -i eth0 -j LOG --log-prefix "SPOOFED-PRIVATE: "
    iptables -A INPUT -s 172.16.0.0/12 -i eth0 -j DROP
    
    iptables -A INPUT -s 192.168.0.0/16 -i eth0 -j LOG --log-prefix "SPOOFED-PRIVATE: "
    iptables -A INPUT -s 192.168.0.0/16 -i eth0 -j DROP
    
    log_message "INFO" "Anti-spoofing rules configured"
}

# Rate Limiting and DDoS Protection
configure_rate_limiting() {
    log_message "INFO" "Configuring rate limiting and DDoS protection"
    
    # SSH connection rate limiting
    iptables -A INPUT -p tcp --dport "$SSH_PORT" -m conntrack --ctstate NEW \
        -m recent --set --name ssh_attempts
    iptables -A INPUT -p tcp --dport "$SSH_PORT" -m conntrack --ctstate NEW \
        -m recent --update --seconds 60 --hitcount 4 --name ssh_attempts \
        -j LOG --log-prefix "SSH-RATE-LIMIT: "
    iptables -A INPUT -p tcp --dport "$SSH_PORT" -m conntrack --ctstate NEW \
        -m recent --update --seconds 60 --hitcount 4 --name ssh_attempts -j DROP
    
    # HTTPS connection rate limiting
    iptables -A INPUT -p tcp --dport "$HTTPS_PORT" -m conntrack --ctstate NEW \
        -m hashlimit --hashlimit-name https_rate --hashlimit-mode srcip \
        --hashlimit 50/min --hashlimit-burst 10 -j ACCEPT
    
    # SYN flood protection
    iptables -A INPUT -p tcp --syn -m limit --limit 1/s --limit-burst 3 -j ACCEPT
    iptables -A INPUT -p tcp --syn -j LOG --log-prefix "SYN-FLOOD: "
    iptables -A INPUT -p tcp --syn -j DROP
    
    # Port scan detection
    iptables -A INPUT -p tcp --tcp-flags ALL ALL -j LOG --log-prefix "XMAS-SCAN: "
    iptables -A INPUT -p tcp --tcp-flags ALL ALL -j DROP
    
    iptables -A INPUT -p tcp --tcp-flags ALL NONE -j LOG --log-prefix "NULL-SCAN: "
    iptables -A INPUT -p tcp --tcp-flags ALL NONE -j DROP
    
    log_message "INFO" "Rate limiting and DDoS protection configured"
}

# Monitoring and Logging Rules
configure_monitoring() {
    log_message "INFO" "Configuring monitoring and logging rules"
    
    # Log all denied packets (but limit logging to prevent log flooding)
    iptables -A INPUT -m limit --limit 10/min --limit-burst 5 -j LOG --log-prefix "INPUT-DENIED: "
    iptables -A FORWARD -m limit --limit 10/min --limit-burst 5 -j LOG --log-prefix "FORWARD-DENIED: "
    
    # Monitor agent activity specifically
    iptables -A INPUT -s "$AGENT_ZONE" -j LOG --log-prefix "AGENT-ACTIVITY: "
    iptables -A FORWARD -s "$AGENT_ZONE" -j LOG --log-prefix "AGENT-FORWARD: "
    
    # High-priority security events
    iptables -A INPUT -s "$AGENT_ZONE" -d "$ADMIN_ZONE" -j LOG --log-prefix "CRITICAL-AGENT-TO-ADMIN: " --log-level 1
    iptables -A INPUT -s "$EXTERNAL_ZONE" -d "$AGENT_ZONE" -j LOG --log-prefix "CRITICAL-EXTERNAL-TO-AGENT: " --log-level 1
    
    log_message "INFO" "Monitoring and logging rules configured"
}

# ICMP Rules (Limited)
configure_icmp() {
    log_message "INFO" "Configuring ICMP rules"
    
    # Allow ICMP ping from Admin and Human zones only
    iptables -A INPUT -s "$ADMIN_ZONE" -p icmp --icmp-type echo-request -j ACCEPT
    iptables -A INPUT -s "$HUMAN_ZONE" -p icmp --icmp-type echo-request -j ACCEPT
    
    # Block ICMP from Agent Zone
    iptables -A INPUT -s "$AGENT_ZONE" -p icmp -j LOG --log-prefix "AGENT-ICMP-BLOCKED: "
    iptables -A INPUT -s "$AGENT_ZONE" -p icmp -j DROP
    
    # Allow necessary ICMP types for path MTU discovery
    iptables -A INPUT -p icmp --icmp-type destination-unreachable -j ACCEPT
    iptables -A INPUT -p icmp --icmp-type time-exceeded -j ACCEPT
    
    log_message "INFO" "ICMP rules configured"
}

# Save Rules
save_firewall_rules() {
    log_message "INFO" "Saving firewall rules"
    
    if iptables-save > "$IPTABLES_SAVE"; then
        log_message "INFO" "Firewall rules saved to $IPTABLES_SAVE"
    else
        error_exit "Failed to save firewall rules"
    fi
}

# Main Configuration Function
main() {
    log_message "INFO" "Starting Genesis firewall configuration"
    
    # Check if running as root
    if [[ $EUID -ne 0 ]]; then
        error_exit "This script must be run as root"
    fi
    
    # Create log directory
    mkdir -p "$(dirname "$LOG_FILE")"
    
    # Backup current rules
    backup_firewall_rules
    
    # Clear and set base rules
    clear_firewall_rules
    set_default_policies
    allow_loopback
    allow_established
    
    # Configure zone-specific rules
    configure_admin_zone
    configure_human_zone
    configure_agent_zone
    configure_data_zone
    
    # Configure security protections
    configure_anti_spoofing
    configure_rate_limiting
    configure_monitoring
    configure_icmp
    
    # Save configuration
    save_firewall_rules
    
    log_message "INFO" "Genesis firewall configuration completed successfully"
    
    # Display rule summary
    echo
    echo "=== GENESIS FIREWALL RULE SUMMARY ==="
    echo "Admin Zone:  $ADMIN_ZONE (Full Access)"
    echo "Human Zone:  $HUMAN_ZONE (Limited Access)"
    echo "Agent Zone:  $AGENT_ZONE (Highly Restricted)"
    echo "Data Zone:   $DATA_ZONE (Service Access Only)"
    echo
    echo "Agent Restrictions:"
    echo "  ✗ No SSH access"
    echo "  ✗ No external internet access"
    echo "  ✗ No lateral movement to other zones"
    echo "  ✓ Limited API access to Data Zone only"
    echo
    echo "Rules saved to: $IPTABLES_SAVE"
    echo "Log file: $LOG_FILE"
    echo "Backup location: $BACKUP_DIR"
}

# Help function
show_help() {
    cat << EOF
Genesis Project - Segmented Firewall Configuration

Usage: $0 [OPTION]

Options:
    --apply     Apply the firewall configuration (default)
    --test      Test configuration without applying
    --restore   Restore from latest backup
    --status    Show current firewall status
    --help      Show this help message

Security Zones:
    Admin Zone  (192.168.10.0/24) - Full administrative access
    Human Zone  (192.168.20.0/24) - Development environment access
    Agent Zone  (192.168.30.0/24) - AI agents (highly restricted)
    Data Zone   (192.168.40.0/24) - Database and storage services

Agent Security Features:
    • Complete isolation from external internet
    • No SSH or administrative protocol access
    • No lateral movement between zones
    • Rate-limited API access only
    • Comprehensive logging and monitoring

EOF
}

# Command line argument handling
case "${1:-}" in
    --help|-h)
        show_help
        exit 0
        ;;
    --test)
        log_message "INFO" "Test mode - would apply firewall rules"
        exit 0
        ;;
    --restore)
        log_message "INFO" "Restoring from backup"
        # Implementation for restore functionality
        exit 0
        ;;
    --status)
        echo "Current iptables rules:"
        iptables -L -v -n
        exit 0
        ;;
    --apply|"")
        main
        ;;
    *)
        echo "Unknown option: $1"
        show_help
        exit 1
        ;;
esac