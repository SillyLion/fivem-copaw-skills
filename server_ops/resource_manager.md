# FiveM Resource Manager

Manage FiveM resources including installation, updates, and configuration.

## Description

This skill manages FiveM resources through their lifecycle - installing, updating, enabling, disabling, and removing resources while handling dependencies.

## Department Assignment

- **Department**: 尚书省 (Shangshu - Execution Department)
- **Ministry**: 吏部 (Personnel Ministry)
- **Recommended Agent**: personnel_minister

## Parameters

- `action` (required): Action - "install", "update", "enable", "disable", "remove", or "list"
- `resource_name` (optional): Resource name
- `resource_path` (optional): Resource path or GitHub URL

## Instructions

When managing FiveM resources:

1. **Install Resource**
   - Download or copy to resources directory
   - Check fxmanifest.lua
   - Install dependencies
   - Add to server.cfg
   - Verify integrity

2. **Update Resource**
   - Backup current version
   - Download new version
   - Compare configurations
   - Update files
   - Test compatibility

3. **Enable/Disable**
   - Modify server.cfg
   - Restart or hot-reload
   - Verify status

4. **Remove Resource**
   - Backup if needed
   - Remove from server.cfg
   - Delete files
   - Clean dependencies

## Commands

```bash
# List resources
ls -la resources/

# Check manifest
cat resources/resource_name/fxmanifest.lua

# In-game commands
refresh resource_name  # Reload resource
start resource_name    # Start resource
stop resource_name     # Stop resource
restart resource_name  # Restart resource
```

## Installation Workflow

1. **Download Resource**
```bash
cd resources/
git clone https://github.com/user/resource.git
# or
unzip resource.zip
```

2. **Check Dependencies**
```lua
-- In fxmanifest.lua
dependencies {
    'es_extended',
    'mysql-async'
}
```

3. **Add to server.cfg**
```
ensure resource_name
```

4. **Restart Server**
```bash
restart resource_name
# or restart server
```

## Update Workflow

1. **Backup Current Version**
```bash
cp -r resources/resource_name resources/resource_name.backup
```

2. **Download Update**
```bash
cd resources/resource_name
git pull
# or replace files
```

3. **Check Changes**
```bash
diff config.lua config.lua.backup
```

4. **Test**
```bash
restart resource_name
```

## Best Practices

1. **Always Backup**
   - Before updates
   - Before configuration changes
   - Keep version history

2. **Check Dependencies**
   - Install in correct order
   - Verify versions
   - Test compatibility

3. **Test First**
   - Use test server
   - Verify functionality
   - Check for conflicts

4. **Document Changes**
   - Keep changelog
   - Note configuration changes
   - Track versions

## Example Usage

```
User: "Install esx_shops resource"

Agent Response:
📦 Installing Resource: esx_shops

🔍 Checking dependencies...
✅ es_extended (installed)
✅ mysql-async (installed)

📥 Downloading resource...
✅ Downloaded from GitHub

📁 Installing to resources/esx_shops/
✅ Files copied

📝 Checking fxmanifest.lua...
✅ Valid manifest

⚙️ Adding to server.cfg...
✅ Added: ensure esx_shops

🔄 Starting resource...
✅ Resource started successfully

✅ Installation Complete!

Next steps:
1. Configure shared/config.lua
2. Run SQL: sql/install.sql
3. Test in-game
```

## Related Skills

- resource_creation - Create new resources
- config_manager - Manage configuration
- server_start - Restart server

## Tags

resource-management, installation, fivem, server-ops, 尚书省, 吏部
