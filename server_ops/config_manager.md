# FiveM Config Manager

Manage and optimize FiveM server.cfg configuration.

## Description

This skill manages server.cfg configuration files, validates settings, optimizes performance, and ensures security best practices.

## Department Assignment

- **Department**: 尚书省 (Shangshu - Execution Department)
- **Ministry**: 吏部 (Personnel Ministry)
- **Recommended Agent**: personnel_minister

## Parameters

- `action` (required): Action - "validate", "optimize", "generate", or "compare"
- `config_file` (optional): Config file path. Default: "server.cfg"

## Instructions

When managing server configuration:

1. **Validate Configuration**
   - Check required fields
   - Verify syntax
   - Validate values
   - Check security settings

2. **Optimize Settings**
   - Performance tuning
   - Security hardening
   - Network optimization
   - Resource limits

3. **Generate Configuration**
   - Create from template
   - Apply best practices
   - Add comments
   - Set defaults

4. **Compare Configurations**
   - Diff two configs
   - Identify changes
   - Suggest improvements

## Essential Settings

### Network
```
endpoint_add_tcp "0.0.0.0:30120"
endpoint_add_udp "0.0.0.0:30120"
sv_maxclients 32
```

### Server Info
```
sv_hostname "^2My FiveM Server^7"
sv_projectName "My RP Server"
sv_projectDesc "A roleplay server"
tags "roleplay, economy, custom"
```

### Security
```
sv_endpointprivacy true
sv_scriptHookAllowed 0
rcon_password "strong_password_here"
sv_enforceGameBuild 2802
```

### Performance
```
sv_licenseKey "your_license_key"
onesync on
```

## Configuration Template

```
# FiveM Server Configuration

# Network Settings
endpoint_add_tcp "0.0.0.0:30120"
endpoint_add_udp "0.0.0.0:30120"

# Server Information
sv_hostname "^2My FiveM Server^7"
sv_maxclients 32
sv_projectName "My Server"
sv_projectDesc "Server Description"

# License Key (Required)
sv_licenseKey "your_license_key_here"

# Security
sv_endpointprivacy true
sv_scriptHookAllowed 0
rcon_password "change_this_password"
sv_enforceGameBuild 2802

# Performance
onesync on

# Database (if using MySQL)
set mysql_connection_string "mysql://user:pass@localhost/database?charset=utf8mb4"

# Core Resources
ensure mapmanager
ensure chat
ensure spawnmanager
ensure sessionmanager
ensure basic-gamemode
ensure hardcap

# Framework (ESX example)
ensure es_extended
ensure esx_menu_default
ensure esx_menu_dialog
ensure esx_menu_list

# Custom Resources
# ensure your_resource
```

## Validation Rules

### Required Fields
- endpoint_add_tcp
- endpoint_add_udp
- sv_hostname
- sv_maxclients
- sv_licenseKey

### Security Checks
- rcon_password not empty or default
- sv_scriptHookAllowed = 0 (production)
- sv_endpointprivacy = true

## Optimization Recommendations

### Performance
```
# Enable OneSync
onesync on

# Set game build
sv_enforceGameBuild 2802

# Database connection pooling
set mysql_connection_string "mysql://user:pass@localhost/db?charset=utf8mb4&connectionLimit=10"
```

### Security
```
# Enable endpoint privacy
sv_endpointprivacy true

# Disable ScriptHook (production)
sv_scriptHookAllowed 0

# Strong RCON password
rcon_password "Use_A_Strong_Password_Here_16+_chars"
```

### Stability
```
# Resource limits
sv_maxclients 32  # Don't exceed your license

# Restart schedule (use txAdmin or cron)
# Daily restart recommended
```

## Example Usage

```
User: "Validate my server.cfg"

Agent Response:
🔍 Validating server.cfg...

✅ Required Fields:
- endpoint_add_tcp: ✅ Configured
- endpoint_add_udp: ✅ Configured
- sv_hostname: ✅ Set
- sv_maxclients: ✅ 32
- sv_licenseKey: ✅ Present

⚠️ Security Issues:

1. RCON Password (HIGH)
   Current: "changeme"
   Issue: Weak/default password
   Fix: Use strong password (16+ characters)

2. ScriptHook Enabled (CRITICAL)
   Current: sv_scriptHookAllowed 1
   Issue: Security risk in production
   Fix: Set to 0

3. Endpoint Privacy (MEDIUM)
   Current: Not set
   Issue: IP exposure
   Fix: Add sv_endpointprivacy true

💡 Optimization Suggestions:

1. Enable OneSync
   Add: onesync on

2. Set Game Build
   Add: sv_enforceGameBuild 2802

3. Database Connection String
   Current: Missing
   Add: set mysql_connection_string "..."

📊 Configuration Score: 65/100

Would you like me to generate an optimized config?
```

## Related Skills

- server_start - Start with config
- security_audit - Security check
- resource_manager - Resource configuration

## Tags

configuration, server-ops, optimization, fivem, 尚书省, 吏部
