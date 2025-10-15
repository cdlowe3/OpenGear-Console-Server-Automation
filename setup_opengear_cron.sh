#!/bin/bash

# =============================================================================
# OpenGear Weekly Backup Cron Setup Script
# =============================================================================
# Purpose: Setup automated weekly OpenGear backups via cron
# Author: Network Infrastructure Team
# Usage: ./setup_opengear_cron.sh

# Configuration
SCRIPT_DIR="/opt/network/opengear_backup"
ANSIBLE_PLAYBOOK="$SCRIPT_DIR/OpenGear_Backup_Automation.yaml"
INVENTORY_FILE="$SCRIPT_DIR/opengear_inventory.ini"
LOG_DIR="/var/log/opengear_backup"
CRON_USER="backup"

echo "=========================================="
echo "OpenGear Backup Cron Setup"
echo "=========================================="

# Create directories
echo "Creating backup directories..."
sudo mkdir -p "$SCRIPT_DIR"
sudo mkdir -p "$LOG_DIR" 
sudo mkdir -p "/mnt/backups/opengear"

# Copy files to script directory
echo "Copying backup scripts..."
sudo cp opengear_backup_automation.sh "$SCRIPT_DIR/"
sudo cp OpenGear_Backup_Automation.yaml "$SCRIPT_DIR/"
sudo cp opengear_inventory.ini "$SCRIPT_DIR/"

# Set permissions
sudo chmod +x "$SCRIPT_DIR/opengear_backup_automation.sh"
sudo chown -R "$CRON_USER:$CRON_USER" "$SCRIPT_DIR"
sudo chown -R "$CRON_USER:$CRON_USER" "$LOG_DIR"
sudo chown -R "$CRON_USER:$CRON_USER" "/mnt/backups/opengear"

# Create cron job for weekly execution (Sundays at 2 AM)
echo "Setting up weekly cron job..."

CRON_COMMAND="0 2 * * 0 cd $SCRIPT_DIR && ansible-playbook -i $INVENTORY_FILE $ANSIBLE_PLAYBOOK >> $LOG_DIR/weekly_backup.log 2>&1"

# Add cron job for backup user
(sudo crontab -u "$CRON_USER" -l 2>/dev/null; echo "$CRON_COMMAND") | sudo crontab -u "$CRON_USER" -

# Alternative: Use the shell script directly
SHELL_CRON="0 2 * * 0 $SCRIPT_DIR/opengear_backup_automation.sh >> $LOG_DIR/shell_backup.log 2>&1"

echo "=========================================="
echo "Cron Setup Complete!"
echo "=========================================="
echo "Weekly backup scheduled for Sundays at 2:00 AM"
echo ""
echo "Cron job options:"
echo "1. Ansible Playbook: $CRON_COMMAND"
echo "2. Shell Script: $SHELL_CRON"
echo ""
echo "Log files will be written to: $LOG_DIR"
echo "Backup archives stored in: /mnt/backups/opengear"
echo ""
echo "To verify cron setup:"
echo "sudo crontab -u $CRON_USER -l"
echo ""
echo "To manually test backup:"
echo "cd $SCRIPT_DIR"
echo "ansible-playbook -i $INVENTORY_FILE $ANSIBLE_PLAYBOOK"
echo "=========================================="