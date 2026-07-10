-- ============================================================================
-- Vehicle Client Side
-- ============================================================================

local playerVehicle = nil

-- Spawn vehicle
RegisterNetEvent('spawnVehicle')
AddEventHandler('spawnVehicle', function(model, x, y, z, heading)
    local modelHash = GetHashKey(model)
    RequestModel(modelHash)
    
    while not HasModelLoaded(modelHash) do
        Wait(0)
    end
    
    if playerVehicle then
        DeleteEntity(playerVehicle)
    end
    
    playerVehicle = CreateVehicle(modelHash, x, y, z, heading or 0.0, true, false)
    SetVehicleOnGround(playerVehicle)
    TaskWarpPedIntoVehicle(PlayerPedId(), playerVehicle, -1)
    
    TriggerEvent('chat:addMessage', {
        args = {'Vehicle', 'Vehicle spawned'},
        msg = 'Your vehicle has been spawned'
    })
end)

-- Vehicle entered event
AddEventHandler('playerEnteredVehicle', function(vehicle)
    playerVehicle = vehicle
end)

-- Vehicle exited event
AddEventHandler('playerLeftVehicle', function(vehicle)
    if vehicle == playerVehicle then
        playerVehicle = nil
    end
end)

print('^2[VEHICLE CLIENT]^7 Loaded!')
