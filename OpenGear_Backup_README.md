# OpenGear Console Server Backup Automation

## 🎯 Overview

Comprehensive automated backup solution for OpenGear console servers and connected network devices. This solution provides weekly automated backups of OpenGear configurations, connected node discovery, and Lighthouse integration data to a Linux mount folder.

## 🚀 Features

### **Complete Backup Coverage**
- ✅ **OpenGear System Configuration** - Full system backup and text exports
- ✅ **Network & Port Configuration** - All network and serial port settings
- ✅ **User & Authentication Settings** - User accounts and authentication configuration
- ✅ **Connected Nodes Discovery** - Automatic detection of connected devices
- ✅ **Node Configuration Backup** - Attempt to backup connected device configs
- ✅ **Lighthouse Integration** - Lighthouse data export (if applicable)

### **Enterprise Features**
- ✅ **Automated Scheduling** - Weekly cron-based execution
- ✅ **Backup Retention** - Configurable retention policy (default 30 days)
- ✅ **Compression & Archiving** - Efficient tar.gz backup archives
- ✅ **Email Notifications** - Success/failure notifications
- ✅ **Comprehensive Logging** - Detailed execution logs
- ✅ **Error Handling** - Robust failure detection and recovery

## 📁 Files Overview

| File | Purpose | Type |
|------|---------|------|
| `opengear_backup_automation.sh` | Shell script backup solution | Bash Script |
| `OpenGear_Backup_Automation.yaml` | Ansible playbook orchestration | Ansible Playbook |
| `opengear_inventory.ini` | OpenGear servers inventory | Ansible Inventory |
| `setup_opengear_cron.sh` | Automated cron setup script | Setup Script |
| `README.md` | This documentation | Documentation |

## 🛠️ Prerequisites

### **System Requirements**
- Linux system with SSH access to OpenGear devices
- Mounted backup directory (e.g., `/mnt/backups/opengear`)
- SSH key-based authentication to OpenGear devices
- Ansible (for playbook-based solution)
- Standard Linux utilities: ssh, tar, find, mail

### **OpenGear Requirements**
- SSH access enabled
- Administrative user account
- Console server with connected devices (optional)
- Lighthouse integration (optional)

### **Network Requirements**
- Network connectivity to OpenGear management interface
- SSH port (22) access
- DNS resolution or IP connectivity

## 🔧 Setup Instructions

### **1. SSH Key Setup**

```bash
# Generate SSH key for OpenGear backup
ssh-keygen -t rsa -b 2048 -f ~/.ssh/opengear_backup_key -N ""

# Copy public key to OpenGear device
ssh-copy-id -i ~/.ssh/opengear_backup_key.pub admin@your-opengear-host

# Test SSH connectivity
ssh -i ~/.ssh/opengear_backup_key admin@your-opengear-host "echo 'Connection successful'"
```

### **2. Configuration Customization**

#### **Shell Script Configuration** (`opengear_backup_automation.sh`)
```bash
# Edit configuration variables
OPENGEAR_HOST="your-opengear-hostname.company.com"
OPENGEAR_USER="admin"
OPENGEAR_SSH_KEY="~/.ssh/opengear_backup_key"
BACKUP_BASE_DIR="/mnt/backups/opengear"
NOTIFICATION_EMAIL="admin@company.com"
```

#### **Ansible Inventory** (`opengear_inventory.ini`)
```ini
[opengear_servers]
opengear-01.company.com ansible_host=192.168.1.100
opengear-02.company.com ansible_host=192.168.1.101

[opengear_servers:vars]
ansible_user=admin
ansible_ssh_private_key_file=~/.ssh/opengear_backup_key
```

### **3. Backup Directory Setup**

```bash
# Create backup directory structure
sudo mkdir -p /mnt/backups/opengear
sudo chown backup:backup /mnt/backups/opengear
sudo chmod 755 /mnt/backups/opengear

# Ensure mount point is persistent (add to /etc/fstab if needed)
```

### **4. Weekly Automation Setup**

#### **Option A: Automated Cron Setup**
```bash
# Make setup script executable
chmod +x setup_opengear_cron.sh

# Run automated setup
./setup_opengear_cron.sh
```

#### **Option B: Manual Cron Setup**
```bash
# Edit cron for backup user
sudo crontab -u backup -e

# Add weekly backup (Sundays at 2 AM)
0 2 * * 0 /opt/network/opengear_backup/opengear_backup_automation.sh >> /var/log/opengear_backup/weekly_backup.log 2>&1
```

## 🔄 Usage Options

### **1. Shell Script Execution**

```bash
# Manual backup execution
./opengear_backup_automation.sh

# Check logs
tail -f /mnt/backups/opengear/backup.log
```

### **2. Ansible Playbook Execution**

```bash
# Manual playbook execution
ansible-playbook -i opengear_inventory.ini OpenGear_Backup_Automation.yaml

# Execute with verbose output
ansible-playbook -i opengear_inventory.ini OpenGear_Backup_Automation.yaml -v

# Execute for specific host
ansible-playbook -i opengear_inventory.ini OpenGear_Backup_Automation.yaml --limit opengear-01.company.com
```

### **3. Testing and Validation**

```bash
# Test SSH connectivity
ansible opengear_servers -i opengear_inventory.ini -m ping

# Test OpenGear commands
ssh -i ~/.ssh/opengear_backup_key admin@opengear-host "config system show"

# Verify backup directory
ls -la /mnt/backups/opengear/
```

## 📊 Backup Components

### **OpenGear Configuration Backups**
- **System Configuration** - Complete system backup and text export
- **Network Configuration** - IP settings, VLAN configuration, routing
- **Port Configuration** - Serial port settings, console server configuration
- **User Configuration** - User accounts, permissions, groups
- **Authentication Configuration** - LDAP, RADIUS, local authentication
- **Smart Console Configuration** - Smart console settings and policies

### **Connected Nodes**
- **Node Discovery** - Automatic detection of connected devices
- **Port Status** - Active/inactive port status monitoring
- **Device Configuration** - Attempt to backup device configurations via console
- **Session Information** - Active console sessions and connections

### **Lighthouse Integration** (if applicable)
- **Configuration Export** - Lighthouse server configuration
- **Device Inventory** - Managed device inventory
- **Monitoring Data** - Historical monitoring and alerts

## 📈 Backup Structure

```
/mnt/backups/opengear/
├── 20251014_020000/                    # Timestamp-based backup directory
│   ├── opengear_config/               # OpenGear configuration files
│   │   ├── system_config.backup       # Binary system backup
│   │   ├── system_config.txt          # Text configuration export
│   │   ├── network_config.txt         # Network configuration
│   │   ├── ports_config.txt           # Port configuration
│   │   ├── users_config.txt           # User configuration
│   │   └── auth_config.txt            # Authentication configuration
│   ├── nodes_config/                  # Connected nodes configuration
│   │   ├── port_1/                    # Per-port backup directories
│   │   │   ├── port_status.txt        # Port status information
│   │   │   └── device_config.txt      # Device configuration (if available)
│   │   └── port_N/                    # Additional ports
│   ├── lighthouse_data/               # Lighthouse integration data
│   │   ├── lighthouse_config.xml      # Lighthouse configuration
│   │   ├── device_inventory.xml       # Device inventory
│   │   └── monitoring_data.xml        # Monitoring data
│   └── connected_nodes.txt            # Node discovery results
├── opengear_backup_20251014_020000.tar.gz  # Compressed archive
├── backup_report_20251014_020000.txt       # Backup report
└── backup.log                              # Execution log
```

## ⚙️ Customization Options

### **Retention Policy**
```bash
# Modify retention in script
RETENTION_DAYS=30  # Keep backups for 30 days

# Or in Ansible vars
retention_days: 30
```

### **Email Notifications**
```bash
# Configure email settings
NOTIFICATION_EMAIL="admin@company.com"
SMTP_SERVER="smtp.company.com"

# Disable notifications
NOTIFICATION_EMAIL=""
```

### **Backup Components**
```yaml
# Customize backup components in Ansible
backup_components:
  - system_config
  - network_config
  - port_config
  - user_config
  - connected_nodes
  # Remove components as needed
```

### **Connected Device Support**
```bash
# Add device-specific backup commands
declare -A device_commands=(
    ["cisco_ios"]="show running-config"
    ["cisco_nxos"]="show running-config"
    ["juniper"]="show configuration | display set"
    ["arista"]="show running-config"
    # Add your device types
)
```

## 🚨 Troubleshooting

### **Common Issues**

**SSH Connection Failed**
```bash
# Check SSH key permissions
chmod 600 ~/.ssh/opengear_backup_key

# Test SSH manually
ssh -i ~/.ssh/opengear_backup_key admin@opengear-host

# Check OpenGear SSH settings
ssh admin@opengear-host "config ssh show"
```

**Backup Directory Issues**
```bash
# Check mount point
df -h /mnt/backups/opengear

# Check permissions
ls -ld /mnt/backups/opengear
sudo chown backup:backup /mnt/backups/opengear
```

**Node Configuration Backup Failed**
```bash
# Check port connectivity
ssh -i ~/.ssh/opengear_backup_key admin@opengear-host "pmshell portmanager port_status 1"

# Test manual console connection
ssh -i ~/.ssh/opengear_backup_key admin@opengear-host "pmshell connect 1"
```

### **Log Analysis**
```bash
# Check backup logs
tail -f /mnt/backups/opengear/backup.log

# Check cron execution
grep opengear /var/log/cron

# Check system logs
journalctl -u cron | grep opengear
```

## 📋 Monitoring and Maintenance

### **Backup Verification**
```bash
# Check recent backups
ls -la /mnt/backups/opengear/opengear_backup_*.tar.gz | head -5

# Verify backup contents
tar -tzf /mnt/backups/opengear/opengear_backup_latest.tar.gz

# Check backup sizes
du -sh /mnt/backups/opengear/opengear_backup_*.tar.gz
```

### **Performance Monitoring**
```bash
# Monitor backup execution time
grep "duration" /mnt/backups/opengear/backup.log

# Check disk usage
df -h /mnt/backups/opengear

# Monitor network usage during backup
iftop -i eth0
```

### **Regular Maintenance**
- **Monthly:** Review backup logs for errors
- **Quarterly:** Test backup restoration process
- **Annually:** Update SSH keys and credentials
- **As needed:** Update device-specific backup commands

## 📄 License

MIT License - Free to use and modify for your infrastructure backup needs

---

**Created by:** Network Infrastructure Team  
**Focus:** OpenGear Console Server Management & Automation  
**Skills:** Network Operations, Backup Automation, Infrastructure Management