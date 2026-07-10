-- ============================================================================
-- Taxi Job System
-- ============================================================================

local activeTaxis = {}

-- Get taxi job
RegisterCommand('taxi', function(source, args, rawCommand)
    local playerData = GetPlayerData(source)
    
    if playerData.job ~= 'taxi' then
        TriggerClientEvent('notify', source, 'You are not a taxi driver', 'error')
        return
    end
    
    -- Get random passenger location
    local taxi = Config.TaxiLocations[math.random(#Config.TaxiLocations)]
    activeTaxis[source] = {
        destination = taxi,
        started = os.time(),
        reward = 500,
    }
    
    TriggerClientEvent('setTaxiTarget', source, taxi)
    TriggerClientEvent('notify', source, 'Passenger waiting at ' .. taxi.label, 'info')
end, false)

-- Arrive at taxi location
RegisterNetEvent('taxiArrive')
AddEventHandler('taxiArrive', function()
    local source = source
    if activeTaxis[source] then
        local taxi = activeTaxis[source]
        CompleteJobTask(source, 'taxi_ride', taxi.reward)
        activeTaxis[source] = nil
    end
end)
