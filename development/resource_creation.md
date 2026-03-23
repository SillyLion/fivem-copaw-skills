# FiveM Resource Creation

Create standardized FiveM resource structure with templates.

## Description

This skill creates a complete FiveM resource structure with proper directory layout, fxmanifest.lua, and template files for quick development start.

## Department Assignment

- **Department**: 尚书省 (Shangshu - Execution Department)
- **Ministry**: 工部 (Works Ministry)
- **Recommended Agent**: works_minister

## Parameters

- `resource_name` (required): Resource name (lowercase, use underscores or hyphens)
- `resource_type` (required): Type - "basic", "esx", "qbcore", "vrp", or "ui_resource"
- `include_database` (optional): Include database support. Default: false
- `include_config` (optional): Create config file. Default: true

## Instructions

When creating a FiveM resource:

1. **Validate Resource Name**
   - Only lowercase letters, numbers, underscores, hyphens
   - Length 3-50 characters
   - Not starting with a number

2. **Create Directory Structure**
   - Main resource folder
   - client/, server/, shared/ subdirectories
   - Optional: html/, sql/ directories

3. **Generate fxmanifest.lua**
   - Set fx_version and game
   - Configure scripts
   - Add metadata

4. **Create Template Files**
   - Basic client/server scripts
   - Config file
   - README.md

5. **Add Optional Components**
   - UI files (HTML/CSS/JS)
   - Database schema
   - Additional utilities

## Directory Structure

### Basic Resource
```
resource_name/
├── fxmanifest.lua
├── README.md
├── client/
│   └── main.lua
├── server/
│   └── main.lua
└── shared/
    └── config.lua
```

### With UI
```
resource_name/
├── ...
└── html/
    ├── index.html
    ├── style.css
    └── script.js
```

### With Database
```
resource_name/
├── ...
├── server/
│   ├── main.lua
│   └── database.lua
└── sql/
    └── install.sql
```

## File Templates

### fxmanifest.lua
```lua
fx_version 'cerulean'
game 'gta5'

author 'Your Name'
description 'Resource Description'
version '1.0.0'

shared_scripts {
    'shared/config.lua'
}

client_scripts {
    'client/*.lua'
}

server_scripts {
    'server/*.lua'
}
```

### shared/config.lua
```lua
Config = {}

Config.Debug = false
Config.Locale = 'en'

-- Add your configuration here
```

### client/main.lua
```lua
-- Client Script
local PlayerData = {}

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1000)

        -- Your code here
    end
end)
```

### server/main.lua
```lua
-- Server Script

RegisterNetEvent('resource:event')
AddEventHandler('resource:event', function(data)
    local _source = source

    -- Your code here
end)
```

### README.md
```markdown
# Resource Name

## Description
Brief description of your resource

## Installation
1. Place resource in `resources` folder
2. Add `ensure resource_name` to server.cfg
3. Configure `shared/config.lua`
4. Restart server

## Configuration
Edit `shared/config.lua` to customize

## Dependencies
- None

## Version
1.0.0
```

## ESX Template

For ESX resources, add:

```lua
-- fxmanifest.lua
dependencies {
    'es_extended'
}

-- client/main.lua
ESX = exports['es_extended']:getSharedObject()

-- server/main.lua
ESX = exports['es_extended']:getSharedObject()
```

## QBCore Template

For QBCore resources:

```lua
-- fxmanifest.lua
dependencies {
    'qb-core'
}

-- client/main.lua
local QBCore = exports['qb-core']:GetCoreObject()

-- server/main.lua
local QBCore = exports['qb-core']:GetCoreObject()
```

## UI Resource Template

### html/index.html
```html
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div id="app">
        <!-- Your UI here -->
    </div>
    <script src="script.js"></script>
</body>
</html>
```

### html/script.js
```javascript
window.addEventListener('message', (event) => {
    const data = event.data;

    if (data.action === 'show') {
        document.getElementById('app').style.display = 'block';
    }
});

document.addEventListener('keydown', (event) => {
    if (event.key === 'Escape') {
        fetch(`https://${GetParentResourceName()}/close`, {
            method: 'POST'
        });
    }
});
```

## Example Usage

```
User: "Create a new ESX shop resource called esx_myshop"

Agent Response:
🏗️ Creating FiveM Resource: esx_myshop

📁 Directory Structure:
✅ esx_myshop/
✅ esx_myshop/fxmanifest.lua
✅ esx_myshop/README.md
✅ esx_myshop/client/main.lua
✅ esx_myshop/server/main.lua
✅ esx_myshop/shared/config.lua

📝 Generated Files:
- fxmanifest.lua (ESX template)
- Client script with ESX integration
- Server script with ESX integration
- Config file with shop settings
- README with installation instructions

🎯 Next Steps:
1. Edit shared/config.lua for shop locations
2. Implement shop logic in client/main.lua
3. Add server-side validation in server/main.lua
4. Add to server.cfg: ensure esx_myshop
5. Restart server

✅ Resource structure created successfully!
```

## Related Skills

- lua_development - Write Lua code
- documentation_generator - Generate docs
- config_manager - Manage configuration

## Tags

development, resource, creation, fivem, scaffolding, 尚书省, 工部
