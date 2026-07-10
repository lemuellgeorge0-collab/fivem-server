-- ============================================================================
-- Command System
-- ============================================================================

local admin = require('server/admin')
local player_module = require('server/player')

-- Help command
RegisterCommand('help', function(source, args, rawCommand)
    TriggerClientEvent('chat:addMessage', source, {
        args = {'Help'},
        msg = 'Available commands: /job, /bank, /inventory, /properties, /character'
    })
end, false)

-- Job command
RegisterCommand('job', function(source, args, rawCommand)
    if not args[1] then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'Job'},
            msg = 'Usage: /job [jobname]'
        })
        return
    end
    
    local jobName = args[1]
    if not Config.Jobs[jobName] then
        TriggerClientEvent('notify', source, 'Job not found', 'error')
        return
    end
    
    local playerData = player_module.GetPlayerData(source)
    if playerData then
        player_module.SetPlayerData(source, 'job', jobName)
        TriggerClientEvent('notify', source, 'You are now a ' .. Config.Jobs[jobName].name, 'success')
    end
end, false)

-- Money command
RegisterCommand('money', function(source, args, rawCommand)
    local playerData = player_module.GetPlayerData(source)
    if playerData then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'Money'},
            msg = 'Cash: $' .. playerData.money .. ' | Bank: $' .. playerData.bank
        })
    end
end, false)

-- Admin: Kick command
RegisterCommand('kick', function(source, args, rawCommand)
    if not admin.IsPlayerAdmin(source) then
        TriggerClientEvent('notify', source, 'Insufficient permissions', 'error')
        return
    end
    
    if not args[1] then
        TriggerClientEvent('notify', source, 'Usage: /kick [id] [reason]', 'error')
        return
    end
    
    local playerId = tonumber(args[1])
    local reason = args[2] or 'No reason provided'
    
    if playerId and GetPlayerName(playerId) then
        DropPlayer(playerId, reason)
        TriggerClientEvent('notify', source, 'Player kicked', 'success')
    else
        TriggerClientEvent('notify', source, 'Player not found', 'error')
    end
end, false)

-- Admin: Ban command
RegisterCommand('ban', function(source, args, rawCommand)
    if not admin.IsPlayerAdmin(source) then
        TriggerClientEvent('notify', source, 'Insufficient permissions', 'error')
        return
    end
    
    if not args[1] then
        TriggerClientEvent('notify', source, 'Usage: /ban [id] [reason]', 'error')
        return
    end
    
    local playerId = tonumber(args[1])
    local reason = args[2] or 'No reason provided'
    local identifier = GetPlayerIdentifier(playerId, 0)
    
    if identifier then
        MySQL.query('INSERT INTO bans (identifier, reason, banned_at) VALUES (?, ?, NOW())', {identifier, reason})
        DropPlayer(playerId, 'You have been banned: ' .. reason)
        TriggerClientEvent('notify', source, 'Player banned', 'success')
    else
        TriggerClientEvent('notify', source, 'Player not found', 'error')
    end
end, false)

-- Admin: Give money command
RegisterCommand('givemoney', function(source, args, rawCommand)
    if not admin.IsPlayerAdmin(source) then
        TriggerClientEvent('notify', source, 'Insufficient permissions', 'error')
        return
    end
    
    local playerId = tonumber(args[1])
    local amount = tonumber(args[2]) or 0
    
    if playerId and amount > 0 then
        player_module.SetPlayerData(playerId, 'money', player_module.GetPlayerData(playerId).money + amount)
        TriggerClientEvent('notify', playerId, 'You received $' .. amount, 'success')
        TriggerClientEvent('notify', source, 'Gave $' .. amount .. ' to player', 'success')
    else
        TriggerClientEvent('notify', source, 'Usage: /givemoney [id] [amount]', 'error')
    end
end, false)

-- Admin: Teleport command
RegisterCommand('goto', function(source, args, rawCommand)
    if not admin.IsPlayerAdmin(source) then
        TriggerClientEvent('notify', source, 'Insufficient permissions', 'error')
        return
    end
    
    local target = tonumber(args[1])
    if target and GetPlayerName(target) then
        TriggerClientEvent('teleportToPlayer', source, target)
        TriggerClientEvent('notify', source, 'Teleported to player', 'success')
    else
        TriggerClientEvent('notify', source, 'Player not found', 'error')
    end
end, false)

print('^2[COMMANDS]^7 All commands loaded!')
