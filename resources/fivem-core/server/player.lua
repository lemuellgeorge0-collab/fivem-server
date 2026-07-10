-- ============================================================================
-- Player Management System
-- ============================================================================

local players = {}

-- Register new player
local function registerPlayer(source, identifier, name)
    print('^2[PLAYER]^7 Registering player: ' .. name)
    
    MySQL.query('INSERT INTO players (identifier, name, created_at) VALUES (?, ?, NOW())', {identifier, name}, function(result)
        if result then
            players[source] = {
                id = result.insertId,
                identifier = identifier,
                name = name,
                money = Config.Server.startingMoney,
                bank = 0,
                job = 'unemployed',
                job_grade = 0,
                x = Config.SpawnLocations[1].x,
                y = Config.SpawnLocations[1].y,
                z = Config.SpawnLocations[1].z,
                heading = Config.SpawnLocations[1].heading,
            }
            TriggerClientEvent('playerSpawn', source, players[source])
        end
    end)
end

-- Load player data
local function loadPlayer(source, identifier)
    MySQL.query('SELECT * FROM players WHERE identifier = ?', {identifier}, function(result)
        if result[1] then
            players[source] = result[1]
            TriggerClientEvent('playerSpawn', source, players[source])
        else
            registerPlayer(source, identifier, GetPlayerName(source))
        end
    end)
end

-- Save player data
local function savePlayer(source)
    if not players[source] then return end
    
    local player = players[source]
    MySQL.query('UPDATE players SET money = ?, bank = ?, job = ?, job_grade = ?, x = ?, y = ?, z = ?, heading = ? WHERE id = ?',
        {player.money, player.bank, player.job, player.job_grade, player.x, player.y, player.z, player.heading, player.id})
end

-- Player join event
AddEventHandler('playerJoining', function()
    local source = source
    local identifier = GetPlayerIdentifier(source, 0)
    print('^2[PLAYER]^7 Player joining: ' .. GetPlayerName(source))
    loadPlayer(source, identifier)
end)

-- Player drop event
AddEventHandler('playerDropped', function(reason)
    local source = source
    if players[source] then
        savePlayer(source)
        players[source] = nil
    end
    print('^3[PLAYER]^7 Player dropped: ' .. GetPlayerName(source) .. ' - Reason: ' .. reason)
end)

-- Get player data
function GetPlayerData(source)
    return players[source]
end

-- Update player data
function SetPlayerData(source, key, value)
    if players[source] then
        players[source][key] = value
        savePlayer(source)
    end
end

-- Salary system
SetInterval(Config.Server.salaryInterval * 60000, function()
    for source, player in pairs(players) do
        if player.job ~= 'unemployed' then
            local jobSalary = Config.Jobs[player.job] and Config.Jobs[player.job].salary or 0
            player.bank = player.bank + jobSalary
            TriggerClientEvent('notify', source, 'You received $' .. jobSalary .. ' salary', 'success')
        end
    end
end)

return {
    GetPlayerData = GetPlayerData,
    SetPlayerData = SetPlayerData,
}
