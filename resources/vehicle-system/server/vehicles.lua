-- ============================================================================
-- Vehicle Management System
-- ============================================================================

local vehicles = {}

-- Spawn vehicle for player
function SpawnPlayerVehicle(source, model)
    if not model then return end
    
    local playerData = GetPlayerData(source)
    if not playerData then return end
    
    -- Check if player owns vehicle
    MySQL.query('SELECT * FROM player_vehicles WHERE player_id = ? AND model = ?', {playerData.id, model}, function(result)
        if result[1] then
            TriggerClientEvent('spawnVehicle', source, model, playerData.x, playerData.y, playerData.z)
        else
            TriggerClientEvent('notify', source, 'You do not own this vehicle', 'error')
        end
    end)
end

-- Purchase vehicle
function PurchaseVehicle(source, model)
    local playerData = GetPlayerData(source)
    if not playerData then return end
    
    local price = Config.VehiclePrices[model] or 50000
    
    if playerData.money < price then
        TriggerClientEvent('notify', source, 'Insufficient funds', 'error')
        return
    end
    
    MySQL.query('INSERT INTO player_vehicles (player_id, model, purchased_at) VALUES (?, ?, NOW())', {playerData.id, model}, function(result)
        if result then
            playerData.money = playerData.money - price
            TriggerClientEvent('notify', source, 'Vehicle purchased for $' .. price, 'success')
            SpawnPlayerVehicle(source, model)
        end
    end)
end

-- Impound vehicle
function ImpoundVehicle(source, vehicleEntity)
    MySQL.query('INSERT INTO impounded_vehicles (player_id, model, impounded_at) VALUES (?, ?, NOW())',
        {GetPlayerData(source).id, GetEntityModel(vehicleEntity)})
    DeleteEntity(vehicleEntity)
    TriggerClientEvent('notify', source, 'Vehicle impounded', 'info')
end

-- Get impounded vehicles
function GetImpoundedVehicles(source)
    local playerData = GetPlayerData(source)
    MySQL.query('SELECT * FROM impounded_vehicles WHERE player_id = ?', {playerData.id}, function(result)
        TriggerClientEvent('updateImpoundList', source, result)
    end)
end

-- Release impounded vehicle (requires payment)
function ReleaseVehicle(source, vehicleId)
    local playerData = GetPlayerData(source)
    local fee = 500 -- Release fee
    
    if playerData.money < fee then
        TriggerClientEvent('notify', source, 'Cannot afford release fee: $' .. fee, 'error')
        return
    end
    
    MySQL.query('SELECT * FROM impounded_vehicles WHERE id = ?', {vehicleId}, function(result)
        if result[1] then
            MySQL.query('DELETE FROM impounded_vehicles WHERE id = ?', {vehicleId})
            playerData.money = playerData.money - fee
            TriggerClientEvent('notify', source, 'Vehicle released for $' .. fee, 'success')
        end
    end)
end

-- Damage vehicle
function DamageVehicle(entity, damage)
    local currentHealth = GetEntityHealth(entity)
    SetEntityHealth(entity, currentHealth - damage)
end

-- Repair vehicle
function RepairVehicle(source, entity)
    local playerData = GetPlayerData(source)
    if playerData.job ~= 'mechanic' then
        TriggerClientEvent('notify', source, 'Only mechanics can repair vehicles', 'error')
        return
    end
    
    SetEntityHealth(entity, 1000)
    SmashVehicleWindow(entity, 0)
    SmashVehicleWindow(entity, 1)
    SmashVehicleWindow(entity, 2)
    SmashVehicleWindow(entity, 3)
    TriggerClientEvent('notify', source, 'Vehicle repaired', 'success')
end

-- Vehicle fuel system
local fuelLevels = {}

function SetVehicleFuel(vehicle, fuel)
    fuelLevels[vehicle] = fuel
end

function GetVehicleFuel(vehicle)
    return fuelLevels[vehicle] or 100
end

-- Fuel consumption
SetInterval(1000, function()
    for vehicle, fuel in pairs(fuelLevels) do
        if DoesEntityExist(vehicle) then
            if GetVehicleEngineHealth(vehicle) > 0 then
                fuelLevels[vehicle] = fuel - 0.1
                if fuel <= 0 then
                    SmashVehicleWindow(vehicle, 0)
                end
            end
        else
            fuelLevels[vehicle] = nil
        end
    end
end)

return {
    SpawnPlayerVehicle = SpawnPlayerVehicle,
    PurchaseVehicle = PurchaseVehicle,
    ImpoundVehicle = ImpoundVehicle,
    GetImpoundedVehicles = GetImpoundedVehicles,
    ReleaseVehicle = ReleaseVehicle,
    DamageVehicle = DamageVehicle,
    RepairVehicle = RepairVehicle,
    SetVehicleFuel = SetVehicleFuel,
    GetVehicleFuel = GetVehicleFuel,
}
