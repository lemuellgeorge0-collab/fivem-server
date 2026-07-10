-- ============================================================================
-- Taxi Client System
-- ============================================================================

local taxiTarget = nil
local taxiActive = false

-- Set taxi target
RegisterNetEvent('setTaxiTarget')
AddEventHandler('setTaxiTarget', function(location)
    taxiTarget = location
    taxiActive = true
    
    -- Create GPS waypoint
    SetNewWaypoint(location.x, location.y)
end)

-- Check distance and arrival
While true do
    Wait(500)
    if taxiActive and taxiTarget then
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)
        local distance = #(coords - vector3(taxiTarget.x, taxiTarget.y, taxiTarget.z))
        
        if distance < 10.0 then
            TriggerServerEvent('taxiArrive')
            taxiActive = false
            taxiTarget = nil
        end
    end
end
