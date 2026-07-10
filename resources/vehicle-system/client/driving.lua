-- ============================================================================
-- Vehicle Driving System
-- ============================================================================

local vehicleSpeed = 0
local maxEngineHealth = 1000

-- Monitor driving
While true do
    Wait(100)
    local ped = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(ped, false)
    
    if vehicle ~= 0 then
        -- Get vehicle speed
        vehicleSpeed = GetEntitySpeed(vehicle)
        
        -- Damage from speed
        if vehicleSpeed > 50.0 then
            local health = GetVehicleEngineHealth(vehicle)
            if health > 100 then
                SmashVehicleWindow(vehicle, 0)
            end
        end
        
        -- Low fuel warning
        local fuel = GetVehicleFuelLevel(vehicle)
        if fuel < 15 then
            TriggerEvent('chat:addMessage', {
                args = {'Vehicle', 'Warning'},
                msg = 'Low fuel: ' .. fuel .. '%'
            })
        end
    end
end
