# FiveM Server Start

Start FiveM server with configuration validation and resource checks.

## Description

This skill manages FiveM server startup, validates server.cfg configuration, checks resource integrity, and monitors the startup process to ensure successful launch.

## Department Assignment

- **Department**: 尚书省 (Shangshu - Execution Department)
- **Ministry**: 兵部 (Military Ministry)
- **Recommended Agent**: military_minister

## Parameters

- `server_path` (required): FiveM server root directory path
- `config_file` (optional): server.cfg configuration file path. Default: "server.cfg"
- `check_resources` (optional): Check resource integrity before starting. Default: true

## Instructions

When starting a FiveM server:

1. **Validate Configuration**
   - Check `server.cfg` exists and is readable
   - Verify required fields: `endpoint_add_tcp`, `endpoint_add_udp`, `sv_hostname`, `sv_maxclients`, `sv_licenseKey`
   - Validate syntax and values

2. **Check Resources**
   - Verify resource directories exist
   - Check for missing dependencies
   - Validate `fxmanifest.lua` files

3. **Start Server**
   - Execute appropriate command for OS
   - Monitor startup output
   - Check for errors

4. **Verify Startup**
   - Wait for "Server started" message
   - Confirm listening on configured ports
   - Check resource loading status

## Startup Commands

### Windows
```bash
cd {server_path}
FXServer.exe +exec {config_file}
```

### Linux
```bash
cd {server_path}
./run.sh +exec {config_file}
```

## Configuration Validation

Required fields in `server.cfg`:
```
endpoint_add_tcp "0.0.0.0:30120"
endpoint_add_udp "0.0.0.0:30120"
sv_hostname "My Server"
sv_maxclients 32
sv_licenseKey "your_key_here"
```

## Success Indicators

Look for these messages in startup log:
- "Server started"
- "Listening on 0.0.0.0:30120"
- "Resource monitoring thread started"

## Common Issues

### Port Already in Use
```
Error: Address already in use
```
**Solution**: Change port or stop conflicting process

### Missing Resources
```
Error: Could not find resource 'resource_name'
```
**Solution**: Install missing resource or remove from server.cfg

### Invalid License Key
```
Error: Invalid license key
```
**Solution**: Get valid key from https://keymaster.fivem.net/

## Example Usage

```
User: "Start my FiveM server at D:/FiveM/server"

Agent Response:
🚀 Starting FiveM Server...

✅ Configuration validated
✅ Resources checked (45 resources found)
✅ Starting server process...

📡 Server Status:
- Listening on 0.0.0.0:30120
- Max players: 32
- Resources loaded: 45/45
- Status: Running

🎮 Server is ready for players!
```

## Related Skills

- config_manager - Manage server configuration
- resource_manager - Manage resources
- log_analyzer - Analyze startup logs

## Tags

server-ops, startup, fivem, configuration, 尚书省, 兵部
