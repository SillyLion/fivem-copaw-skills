# FiveM Lua Development

Develop FiveM resources with Lua scripting for client and server.

## Description

This skill assists in developing FiveM resources using Lua, including creating client/server scripts, implementing game mechanics, and following best practices for FiveM development.

## Department Assignment

- **Department**: 尚书省 (Shangshu - Execution Department)
- **Ministry**: 兵部 (Military Ministry)
- **Recommended Agent**: military_minister

## Parameters

- `resource_name` (required): Name of the resource
- `resource_type` (required): Type - "gamemode", "script", "map", "ui", or "library"
- `framework` (optional): Framework to use - "standalone", "esx", "qbcore", "vrp", or "custom". Default: "standalone"

## Instructions

When developing FiveM Lua scripts:

1. **Plan Structure**
   - Determine client vs server logic
   - Identify required natives
   - Plan event communication

2. **Write Client Scripts**
   - Use proper threading with `Citizen.Wait()`
   - Implement game mechanics
   - Handle UI interactions

3. **Write Server Scripts**
   - Implement business logic
   - Handle database operations
   - Manage player data

4. **Add Error Handling**
   - Use `pcall()` for risky operations
   - Add logging
   - Validate inputs

5. **Test and Debug**
   - Test in-game
   - Check console for errors
   - Optimize performance

## Basic Templates

### Client Script
```lua
-- Client Script
local PlayerData = {}

-- Initialize
Citizen.CreateThread(function()
    while not ESX do
        Citizen.Wait(100)
    end

    ESX.PlayerData = ESX.GetPlayerData()
end)

-- Main loop
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)

        -- Your code here
        -- Use appropriate Wait() to reduce CPU usage
    end
end)

-- Event handler
RegisterNetEvent('resource:clientEvent')
AddEventHandler('resource:clientEvent', function(data)
    -- Handle event
end)
```

### Server Script
```lua
-- Server Script
ESX = exports['es_extended']:getSharedObject()

-- Event handler
RegisterNetEvent('resource:serverEvent')
AddEventHandler('resource:serverEvent', function(data)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)

    if not xPlayer then return end

    -- Your logic here
end)

-- Command
RegisterCommand('mycommand', function(source, args, rawCommand)
    local xPlayer = ESX.GetPlayerFromId(source)

    if not xPlayer then return end

    -- Command logic
end, false)
```

## Common Natives

### Player
```lua
local ped = PlayerPedId()
local playerId = PlayerId()
local serverId = GetPlayerServerId(playerId)
local playerName = GetPlayerName(playerId)
```

### Vehicle
```lua
local vehicle = GetVehiclePedIsIn(ped, false)
local isInVehicle = IsPedInAnyVehicle(ped, false)
SetVehicleEngineOn(vehicle, true, false, true)
```

### Coordinates
```lua
local coords = GetEntityCoords(ped)
local heading = GetEntityHeading(ped)
SetEntityCoords(ped, x, y, z, false, false, false, true)
```

### UI Notifications
```lua
-- ESX
ESX.ShowNotification('Message')

-- Native
BeginTextCommandThefeedPost('STRING')
AddTextComponentSubstringPlayerName('Message')
EndTextCommandThefeedPostTicker(false, false)
```

## Best Practices

1. **Use Citizen.Wait() Properly**
```lua
-- ❌ Bad - No wait, blocks server
while true do
    -- code
end

-- ✅ Good
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1000) -- Adjust based on needs
        -- code
    end
end)
```

2. **Separate Client and Server Logic**
```lua
-- Client handles UI and game world
-- Server handles data and validation
```

3. **Validate on Server**
```lua
RegisterNetEvent('resource:buy')
AddEventHandler('resource:buy', function(itemId, amount)
    local _source = source

    -- ✅ Validate on server
    if type(itemId) ~= 'string' then return end
    if type(amount) ~= 'number' or amount < 1 then return end

    -- Process purchase
end)
```

4. **Use Exports for APIs**
```lua
-- In fxmanifest.lua
exports {
    'GetData',
    'SetData'
}

-- In script
function GetData()
    return data
end

-- Usage from other resources
local data = exports['resource_name']:GetData()
```

## Debugging

### Client Console (F8)
```lua
print('Debug: ' .. tostring(value))
```

### Server Console
```lua
print('^2[INFO]^7 Message')
print('^1[ERROR]^7 Error message')
```

### Error Handling
```lua
local success, result = pcall(function()
    return riskyFunction()
end)

if not success then
    print('Error: ' .. tostring(result))
end
```

## Example Usage

```
User: "Create a simple shop script for ESX"

Agent Response:
📝 Creating ESX Shop Script...

**Client Script** (client/main.lua):
```lua
ESX = exports['es_extended']:getSharedObject()

local shops = {
    {coords = vector3(25.7, -1347.3, 29.5), name = "Shop 1"}
}

Citizen.CreateThread(function()
    for _, shop in pairs(shops) do
        local blip = AddBlipForCoord(shop.coords)
        SetBlipSprite(blip, 52)
        SetBlipScale(blip, 0.8)
        SetBlipColour(blip, 2)
        BeginTextCommandSetBlipName('STRING')
        AddTextComponentSubstringPlayerName(shop.name)
        EndTextCommandSetBlipName(blip)
    end
end)

Citizen.CreateThread(function()
    while true do
        local wait = 1000
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)

        for _, shop in pairs(shops) do
            local distance = #(coords - shop.coords)

            if distance < 10.0 then
                wait = 0
                DrawMarker(1, shop.coords.x, shop.coords.y, shop.coords.z - 1.0,
                    0, 0, 0, 0, 0, 0, 1.0, 1.0, 1.0, 0, 255, 0, 100, false, true, 2, false, nil, nil, false)

                if distance < 2.0 then
                    ESX.ShowHelpNotification('Press ~INPUT_CONTEXT~ to open shop')

                    if IsControlJustReleased(0, 38) then
                        OpenShopMenu()
                    end
                end
            end
        end

        Citizen.Wait(wait)
    end
end)

function OpenShopMenu()
    -- Open shop UI
    ESX.ShowNotification('Shop opened!')
end
```

**Server Script** (server/main.lua):
```lua
ESX = exports['es_extended']:getSharedObject()

RegisterNetEvent('shop:buyItem')
AddEventHandler('shop:buyItem', function(itemName, amount)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)

    if not xPlayer then return end

    -- Validate
    if type(itemName) ~= 'string' or type(amount) ~= 'number' then
        return
    end

    -- Process purchase
    -- Add your logic here
end)
```

✅ Shop script created! Test it in-game.
```

## Related Skills

- resource_creation - Create resource structure
- error_debugger - Debug Lua errors
- documentation_generator - Generate docs

## Tags

development, lua, scripting, fivem, coding, 尚书省, 兵部
