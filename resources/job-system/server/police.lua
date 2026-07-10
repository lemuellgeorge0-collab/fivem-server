-- ============================================================================
-- Police Job System
-- ============================================================================

local policeDispatch = {}

-- Get police dispatch
RegisterCommand('dispatch', function(source, args, rawCommand)
    local playerData = GetPlayerData(source)
    
    if playerData.job ~= 'police' then
        TriggerClientEvent('notify', source, 'You are not a police officer', 'error')
        return
    end
    
    -- Random crime locations
    local crimes = {
        { x = 100.0, y = 200.0, z = 20.0, type = 'robbery', reward = 1000 },
        { x = 200.0, y = 300.0, z = 20.0, type = 'assault', reward = 800 },
        { x = 300.0, y = 400.0, z = 20.0, type = 'carjacking', reward = 900 },
    }
    
    local crime = crimes[math.random(#crimes)]
    policeDispatch[source] = {
        location = crime,
        started = os.time(),
    }
    
    TriggerClientEvent('setCrimeScene', source, crime)
    TriggerClientEvent('notify', source, 'Dispatch: ' .. crime.type .. ' at location', 'info')
end, false)

-- Arrest suspect
RegisterNetEvent('arrestSuspect')
AddEventHandler('arrestSuspect', function(targetId)
    local source = source
    local playerData = GetPlayerData(source)
    
    if playerData.job == 'police' then
        CompleteJobTask(source, 'arrest', policeDispatch[source].location.reward)
        policeDispatch[source] = nil
    end
end)
