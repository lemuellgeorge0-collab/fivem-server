-- ============================================================================
-- Delivery Job System
-- ============================================================================

local activeDeliveries = {}

-- Get delivery job
RegisterCommand('delivery', function(source, args, rawCommand)
    local playerData = GetPlayerData(source)
    
    if playerData.job ~= 'delivery' then
        TriggerClientEvent('notify', source, 'You are not a delivery driver', 'error')
        return
    end
    
    -- Get random delivery location
    local delivery = Config.DeliveryLocations[math.random(#Config.DeliveryLocations)]
    activeDeliveries[source] = {
        destination = delivery,
        started = os.time(),
        reward = delivery.reward,
    }
    
    TriggerClientEvent('setDeliveryTarget', source, delivery)
    TriggerClientEvent('notify', source, 'Delivery to ' .. delivery.label, 'info')
end, false)

-- Complete delivery
RegisterNetEvent('deliveryComplete')
AddEventHandler('deliveryComplete', function()
    local source = source
    if activeDeliveries[source] then
        local delivery = activeDeliveries[source]
        CompleteJobTask(source, 'delivery', delivery.reward)
        activeDeliveries[source] = nil
    end
end)
