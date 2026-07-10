-- ============================================================================
-- Delivery Client System
-- ============================================================================

local deliveryTarget = nil
local deliveryActive = false

-- Set delivery target
RegisterNetEvent('setDeliveryTarget')
AddEventHandler('setDeliveryTarget', function(location)
    deliveryTarget = location
    deliveryActive = true
    
    -- Create GPS waypoint
    SetNewWaypoint(location.x, location.y)
end)

-- Check distance and delivery complete
While true do
    Wait(500)
    if deliveryActive and deliveryTarget then
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)
        local distance = #(coords - vector3(deliveryTarget.x, deliveryTarget.y, deliveryTarget.z))
        
        if distance < 15.0 then
            TriggerEvent('chat:addMessage', {
                args = {'Delivery'},
                msg = 'Package delivered! Return to depot.'
            })
        end
        
        if distance < 5.0 then
            TriggerServerEvent('deliveryComplete')
            deliveryActive = false
            deliveryTarget = nil
        end
    end
end
