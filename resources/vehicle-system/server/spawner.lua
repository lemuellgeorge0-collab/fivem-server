-- ============================================================================
-- Vehicle Spawner
-- ============================================================================

local vehicle_module = require('server/vehicles')

-- Spawn vehicle at location
function SpawnVehicleAtLocation(model, x, y, z, heading)
    local modelHash = GetHashKey(model)
    RequestModel(modelHash)
    while not HasModelLoaded(modelHash) do
        Wait(0)
    end
    
    local vehicle = CreateVehicle(modelHash, x, y, z, heading, true, false)
    SetVehicleOnGround(vehicle)
    
    return vehicle
end

-- Job vehicles spawner
RegisterCommand('jobvehicle', function(source, args, rawCommand)
    local playerData = GetPlayerData(source)
    
    if playerData.job == 'unemployed' then
        TriggerClientEvent('notify', source, 'You must have a job to spawn a vehicle', 'error')
        return
    end
    
    local jobConfig = Config.Jobs[playerData.job]
    if not jobConfig or not jobConfig.vehicles[1] then
        TriggerClientEvent('notify', source, 'Your job does not have vehicles', 'error')
        return
    end
    
    local vehicleModel = jobConfig.vehicles[1]
    local spawn = Config.VehicleSpawns[1]
    
    TriggerClientEvent('spawnVehicle', source, vehicleModel, spawn.x, spawn.y, spawn.z, spawn.heading)
    TriggerClientEvent('notify', source, 'Job vehicle spawned', 'success')
end, false)

-- Buy vehicle command
RegisterCommand('buyvehicle', function(source, args, rawCommand)
    if not args[1] then
        TriggerClientEvent('notify', source, 'Usage: /buyvehicle [model]', 'error')
        return
    end
    
    local model = args[1]
    vehicle_module.PurchaseVehicle(source, model)
end, false)

-- View impound lot
RegisterCommand('impound', function(source, args, rawCommand)
    vehicle_module.GetImpoundedVehicles(source)
end, false)

print('^2[VEHICLE SYSTEM]^7 Loaded!')
