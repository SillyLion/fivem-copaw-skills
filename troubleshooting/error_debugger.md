# FiveM Error Debugger

Diagnose and fix common FiveM errors with detailed analysis and solutions.

## Description

This skill helps diagnose and resolve FiveM server and resource errors by analyzing error messages, stack traces, and providing specific solutions with code examples.

## Department Assignment

- **Department**: 门下省 (Menxia - Review Department)
- **Ministry**: 刑部 (Justice Ministry)
- **Recommended Agent**: validator, justice_minister

## Parameters

- `error_message` (required): The error message or stack trace
- `resource_name` (optional): Name of the resource causing the error
- `context` (optional): Where the error occurred - "client", "server", or "unknown". Default: "unknown"

## Instructions

When debugging FiveM errors:

1. **Identify Error Type**
   - Parse the error message
   - Determine if it's Lua, resource, database, or network error
   - Assess severity and impact

2. **Locate Error Source**
   - Extract file path and line number from stack trace
   - Identify the problematic code section
   - Check for related errors

3. **Analyze Context**
   - Review surrounding code
   - Check variable initialization
   - Verify function definitions
   - Examine event flow

4. **Provide Solutions**
   - Explain the root cause
   - Offer specific fixes with code examples
   - Suggest preventive measures
   - Include debugging tips

5. **Verify Fix**
   - Recommend testing steps
   - Suggest monitoring approaches

## Common Error Patterns

### Lua Errors

#### "attempt to index a nil value"
**Cause**: Accessing a property of an uninitialized variable

**Solution**:
```lua
-- ❌ Bad
local data = PlayerData.job.name

-- ✅ Good
if PlayerData and PlayerData.job then
    local data = PlayerData.job.name
end

-- ✅ Better with default
local data = PlayerData and PlayerData.job and PlayerData.job.name or "unemployed"
```

#### "attempt to call a nil value"
**Cause**: Calling a function that doesn't exist

**Solution**:
```lua
-- ❌ Bad
ESX.GetPlayerData()

-- ✅ Good
if ESX and ESX.GetPlayerData then
    ESX.GetPlayerData()
end

-- ✅ Better with exports
if GetResourceState('es_extended') == 'started' then
    local ESX = exports['es_extended']:getSharedObject()
    ESX.GetPlayerData()
end
```

#### "stack overflow"
**Cause**: Infinite recursion or loop

**Solution**:
```lua
-- ❌ Bad - Infinite loop
while true do
    -- No wait, blocks server
end

-- ✅ Good
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1000) -- Wait 1 second
        -- Your code
    end
end)
```

### Resource Errors

#### "Failed to load resource"
**Causes**:
- Invalid `fxmanifest.lua` syntax
- Missing script files
- Incorrect file paths (case-sensitive on Linux)

**Solution**:
```lua
-- Check fxmanifest.lua syntax
fx_version 'cerulean'
game 'gta5'

-- Verify all files exist
client_scripts {
    'client/main.lua',  -- Check this file exists
    'client/utils.lua'
}

server_scripts {
    '@mysql-async/lib/MySQL.lua',  -- Check dependency
    'server/main.lua'
}
```

#### "Resource X is missing dependency Y"
**Solution**:
1. Install the missing dependency
2. Add to `fxmanifest.lua`:
```lua
dependencies {
    'es_extended',
    'mysql-async'
}
```
3. Ensure correct load order in `server.cfg`:
```
ensure mysql-async
ensure es_extended
ensure your_resource
```

### Database Errors

#### "MySQL connection failed"
**Solutions**:
```bash
# Check server.cfg
set mysql_connection_string "mysql://user:password@localhost/database?charset=utf8mb4"

# Verify MySQL is running
# Windows: services.msc
# Linux: systemctl status mysql

# Test connection
mysql -u user -p database

# Check firewall
# Allow port 3306
```

#### "Table doesn't exist"
**Solution**:
```sql
-- Run the resource's SQL installation script
-- Usually in resources/resource_name/sql/install.sql

-- Or create manually
CREATE TABLE IF NOT EXISTS `users` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `identifier` VARCHAR(60) NOT NULL,
    `name` VARCHAR(100),
    UNIQUE KEY `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
```

### Network Errors

#### "Connection timed out"
**Solutions**:
1. Check firewall rules (allow port 30120)
2. Verify port forwarding
3. Check `server.cfg`:
```
endpoint_add_tcp "0.0.0.0:30120"
endpoint_add_udp "0.0.0.0:30120"
```

## Debugging Tools

### Client Console
- Press `F8` to open
- View client-side errors
- Test commands

### Server Console
- View full stack traces
- Monitor resource performance
- Execute admin commands

### Resource Monitor
```
resmon
```
Shows resource performance metrics

### Profiler
Available in txAdmin for performance analysis

## Prevention Tips

1. **Use Error Handling**
```lua
local success, result = pcall(function()
    -- Potentially failing code
    return riskyOperation()
end)

if not success then
    print("Error: " .. tostring(result))
end
```

2. **Add Logging**
```lua
local function log(level, message)
    print(string.format("[%s] %s: %s",
        GetCurrentResourceName(),
        level,
        message
    ))
end

log("INFO", "Resource started")
log("ERROR", "Failed to load data")
```

3. **Validate Input**
```lua
RegisterNetEvent('resource:event')
AddEventHandler('resource:event', function(data)
    -- Type checking
    if type(data) ~= 'table' then
        return print("Invalid data type")
    end

    -- Null checking
    if not data.id or not data.name then
        return print("Missing required fields")
    end

    -- Range checking
    if data.amount < 0 or data.amount > 1000000 then
        return print("Amount out of range")
    end
end)
```

## Example Usage

```
User: "I'm getting 'attempt to index a nil value' error in my shop script"

Agent Response:
🔍 Error Analysis: attempt to index a nil value

📍 Root Cause:
You're trying to access a property of a variable that hasn't been initialized or is nil.

🔧 Common Scenarios:

1. PlayerData not loaded yet
2. ESX object not initialized
3. Table field doesn't exist

💡 Solution:

```lua
-- Add nil checks before accessing
if PlayerData and PlayerData.job then
    local jobName = PlayerData.job.name
else
    print("PlayerData not ready")
end

-- Or use safe navigation
local jobName = PlayerData?.job?.name or "unknown"
```

🛡️ Prevention:
- Always check if variables exist before accessing
- Wait for framework initialization
- Use defensive programming practices

Would you like me to review your specific code?
```

## Related Skills

- log_analyzer - Analyze error logs
- security_audit - Check for security-related errors
- performance_monitor - Identify performance issues

## Tags

debugging, error-handling, troubleshooting, fivem, lua, 门下省, 刑部
