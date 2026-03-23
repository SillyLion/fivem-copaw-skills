# FiveM Documentation Generator

Generate comprehensive documentation for FiveM resources.

## Description

This skill automatically generates professional documentation for FiveM resources including README files, API documentation, and usage guides.

## Department Assignment

- **Department**: 尚书省 (Shangshu - Execution Department)
- **Ministry**: 礼部 (Ritual Ministry)
- **Recommended Agent**: ritual_minister

## Parameters

- `resource_path` (required): Resource directory path
- `doc_format` (optional): Format - "markdown", "html", or "pdf". Default: "markdown"
- `include_code_examples` (optional): Include code examples. Default: true

## Instructions

When generating documentation:

1. **Extract Information**
   - Parse fxmanifest.lua
   - Analyze code structure
   - Identify exports and events
   - Find configuration options

2. **Generate Sections**
   - Overview and description
   - Installation guide
   - Configuration
   - Usage examples
   - API reference
   - Changelog

3. **Add Code Examples**
   - Usage examples
   - Configuration samples
   - API call examples

4. **Format Output**
   - Markdown formatting
   - Code highlighting
   - Clear structure
   - Professional appearance

## Documentation Structure

### README.md Template

```markdown
# Resource Name

![Version](https://img.shields.io/badge/version-1.0.0-blue)
![License](https://img.shields.io/badge/license-MIT-green)

## Description

Brief description of the resource and its purpose.

## Features

- Feature 1
- Feature 2
- Feature 3

## Requirements

- FiveM Server
- es_extended (if ESX)
- mysql-async (if database)

## Installation

1. Download the resource
2. Extract to `resources/` folder
3. Add to `server.cfg`:
   ```
   ensure resource_name
   ```
4. Configure `shared/config.lua`
5. Import SQL file (if applicable)
6. Restart server

## Configuration

Edit `shared/config.lua`:

```lua
Config = {}

Config.Option1 = true
Config.Option2 = "value"
```

## Usage

### Commands

- `/command1` - Description
- `/command2 [arg]` - Description with argument

### Examples

```lua
-- Example usage
TriggerEvent('resource:event', data)
```

## API

### Exports

#### GetData
```lua
exports['resource_name']:GetData()
```
Returns player data.

### Events

#### resource:clientEvent
```lua
AddEventHandler('resource:clientEvent', function(data)
    -- Handle event
end)
```

## Support

- Discord: [Link]
- GitHub Issues: [Link]

## License

MIT License

## Credits

- Author: Your Name
- Contributors: List
```

### API Documentation Template

```markdown
# API Documentation

## Client Exports

### FunctionName(param1, param2)

**Description**: Function description

**Parameters**:
- `param1` (string): Parameter description
- `param2` (number): Parameter description

**Returns**: Return value description

**Example**:
```lua
local result = exports['resource_name']:FunctionName('value', 123)
```

## Server Exports

### ServerFunction(source, data)

**Description**: Server function description

**Parameters**:
- `source` (number): Player server ID
- `data` (table): Data table

**Example**:
```lua
exports['resource_name']:ServerFunction(source, {
    id = 1,
    name = "test"
})
```

## Events

### Client Events

#### resource:clientEvent

**Type**: Client Event

**Parameters**:
- `data` (table): Event data

**Example**:
```lua
AddEventHandler('resource:clientEvent', function(data)
    print(data.message)
end)
```

### Server Events

#### resource:serverEvent

**Type**: Server Event

**Parameters**:
- `data` (table): Event data

**Example**:
```lua
RegisterNetEvent('resource:serverEvent')
AddEventHandler('resource:serverEvent', function(data)
    local _source = source
    -- Handle event
end)
```
```

## Auto-Extraction

The skill automatically extracts:

### From fxmanifest.lua
- Resource name
- Version
- Author
- Description
- Dependencies

### From Code
- Exported functions
- Registered events
- Commands
- Configuration options

## Example Usage

```
User: "Generate documentation for my esx_shops resource"

Agent Response:
📝 Generating Documentation for esx_shops...

🔍 Analyzing resource...
✅ fxmanifest.lua parsed
✅ 15 files analyzed
✅ 8 exports found
✅ 12 events found
✅ 5 commands found

📄 Generated Files:

1. README.md
   - Overview and features
   - Installation guide
   - Configuration
   - Usage examples
   - 2,450 words

2. API.md
   - 8 client exports
   - 4 server exports
   - 12 events documented
   - Code examples included

3. CHANGELOG.md
   - Version history
   - Release notes

📊 Documentation Stats:
- Total pages: 3
- Code examples: 24
- Screenshots: 0 (add manually)
- Completeness: 95%

✅ Documentation generated successfully!

Location: resources/esx_shops/docs/

Next steps:
1. Review generated docs
2. Add screenshots if needed
3. Customize examples
4. Publish to GitHub
```

## Best Practices

1. **Keep Updated**
   - Regenerate after major changes
   - Update version numbers
   - Maintain changelog

2. **Clear Examples**
   - Real-world use cases
   - Complete code samples
   - Expected outputs

3. **User-Friendly**
   - Clear language
   - Step-by-step guides
   - Troubleshooting section

4. **Multi-Language**
   - English primary
   - Translations if needed

## Related Skills

- resource_creation - Create resources
- lua_development - Code development
- config_manager - Configuration docs

## Tags

documentation, markdown, api-docs, fivem, 尚书省, 礼部
