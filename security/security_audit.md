# FiveM Security Audit

Audit FiveM server security configuration and detect potential vulnerabilities.

## Description

This skill performs comprehensive security audits on FiveM servers, checking configuration files, resource security, ACE permissions, and network settings. It identifies vulnerabilities and provides actionable recommendations.

## Department Assignment

- **Department**: 门下省 (Menxia - Review Department)
- **Ministry**: 刑部 (Justice Ministry)
- **Recommended Agent**: reviewer, justice_minister

## Parameters

- `audit_scope` (optional): Scope of audit - "full", "config", "resources", "permissions", or "network". Default: "full"
- `severity_threshold` (optional): Minimum severity level to report - "low", "medium", "high", or "critical". Default: "medium"

## Instructions

When performing a FiveM security audit:

1. **Analyze Server Configuration**
   - Check `server.cfg` for critical security settings
   - Verify `sv_endpointprivacy` is enabled
   - Ensure `sv_scriptHookAllowed` is disabled (production)
   - Validate `rcon_password` strength
   - Check `sv_enforceGameBuild` is set

2. **Review ACE Permissions**
   - Audit admin permissions configuration
   - Check for overly permissive wildcards
   - Verify command access restrictions
   - Review principal assignments

3. **Scan Resource Security**
   - Check for SQL injection vulnerabilities
   - Verify client-side validation
   - Review event security and validation
   - Check file access controls
   - Look for hardcoded credentials

4. **Network Security Assessment**
   - Review firewall rules
   - Check open ports
   - Assess DDoS protection
   - Verify endpoint configuration

5. **Generate Report**
   - Categorize findings by severity (critical, high, medium, low)
   - Provide specific remediation steps
   - Include code examples for fixes
   - Calculate compliance score

## Security Checklist

### Critical Issues
- ScriptHook enabled in production
- Weak or default RCON password
- SQL injection vulnerabilities
- Unvalidated client input

### High Priority
- Missing ACE permission controls
- Endpoint privacy disabled
- Unrestricted admin commands
- Outdated server/resources

### Medium Priority
- Firewall misconfiguration
- Missing logging
- Insufficient monitoring
- Backup gaps

## Common Vulnerabilities

### SQL Injection
**Pattern**: `MySQL.Async.fetchAll("SELECT * FROM users WHERE id = " .. id)`

**Fix**:
```lua
MySQL.Async.fetchAll('SELECT * FROM users WHERE id = @id', {
    ['@id'] = id
}, function(result)
    -- Handle result
end)
```

### Unsafe Network Events
**Pattern**: Unvalidated `RegisterNetEvent` handlers

**Fix**:
```lua
RegisterNetEvent('resource:event')
AddEventHandler('resource:event', function(data)
    local _source = source

    -- Validate source
    if not _source then return end

    -- Validate data
    if type(data) ~= 'table' then return end

    -- Check permissions
    if not IsPlayerAceAllowed(_source, 'resource.action') then
        return
    end

    -- Process validated data
end)
```

### Hardcoded Credentials
**Pattern**: `local password = "admin123"`

**Fix**: Use environment variables or secure config files

## Output Format

Provide a structured report with:

1. **Executive Summary**
   - Total issues found
   - Breakdown by severity
   - Overall compliance score

2. **Detailed Findings**
   - Issue description
   - Location (file:line)
   - Severity level
   - Remediation steps
   - Code examples

3. **Recommendations**
   - Prioritized action items
   - Best practices
   - Security hardening tips

## Example Usage

```
User: "Audit my FiveM server security"

Agent Response:
🔒 FiveM Security Audit Report

📊 Summary:
- Total Issues: 8
- Critical: 2
- High: 3
- Medium: 3
- Compliance Score: 65/100

🚨 Critical Issues:

1. SQL Injection Vulnerability
   Location: resources/esx_shops/server/main.lua:45
   Issue: Unparameterized SQL query
   Fix: Use parameterized queries with @parameters

2. ScriptHook Enabled
   Location: server.cfg:12
   Issue: sv_scriptHookAllowed 1 in production
   Fix: Set sv_scriptHookAllowed 0

[... detailed findings ...]

✅ Recommendations:
1. Immediately disable ScriptHook
2. Implement parameterized queries
3. Enable endpoint privacy
4. Strengthen RCON password
```

## Related Skills

- error_debugger - For debugging security-related errors
- log_analyzer - For analyzing security logs
- config_manager - For fixing configuration issues

## Tags

security, audit, vulnerability-scan, fivem, server-ops, 门下省, 刑部
