-- ============================================================================
-- Property Management System
-- ============================================================================

local properties = {}

-- Get property info
function GetPropertyInfo(propertyId)
    return Config.Properties[propertyId]
end

-- Get player properties
function GetPlayerProperties(source)
    local playerData = GetPlayerData(source)
    if not playerData then return end
    
    MySQL.query('SELECT * FROM player_properties WHERE player_id = ?', {playerData.id}, function(result)
        TriggerClientEvent('updatePlayerProperties', source, result)
    end)
end

-- Buy property
function BuyProperty(source, propertyId)
    local playerData = GetPlayerData(source)
    if not playerData then return end
    
    local property = GetPropertyInfo(propertyId)
    if not property then
        TriggerClientEvent('notify', source, 'Property not found', 'error')
        return
    end
    
    -- Check if already owned
    MySQL.query('SELECT * FROM player_properties WHERE property_id = ? AND player_id = ?', {propertyId, playerData.id}, function(result)
        if result[1] then
            TriggerClientEvent('notify', source, 'You already own this property', 'error')
            return
        end
        
        -- Check funds
        if playerData.money < property.price then
            TriggerClientEvent('notify', source, 'Insufficient funds', 'error')
            return
        end
        
        -- Purchase
        MySQL.query('INSERT INTO player_properties (player_id, property_id, purchased_at) VALUES (?, ?, NOW())',
            {playerData.id, propertyId}, function(buyResult)
                if buyResult then
                    playerData.money = playerData.money - property.price
                    TriggerClientEvent('notify', source, 'Property purchased for $' .. property.price, 'success')
                    GetPlayerProperties(source)
                end
            end)
    end)
end

-- Sell property
function SellProperty(source, propertyId)
    local playerData = GetPlayerData(source)
    if not playerData then return end
    
    local property = GetPropertyInfo(propertyId)
    if not property then return end
    
    MySQL.query('DELETE FROM player_properties WHERE property_id = ? AND player_id = ?', {propertyId, playerData.id}, function(result)
        if result.affectedRows > 0 then
            local salePrice = math.floor(property.price * 0.8) -- 80% of original
            playerData.money = playerData.money + salePrice
            TriggerClientEvent('notify', source, 'Property sold for $' .. salePrice, 'success')
            GetPlayerProperties(source)
        end
    end)
end

-- Store item in property
function StorePropertyItem(source, propertyId, item, amount)
    MySQL.query('INSERT INTO property_storage (property_id, item_name, amount) VALUES (?, ?, ?) ON DUPLICATE KEY UPDATE amount = amount + ?',
        {propertyId, item, amount, amount})
end

-- Retrieve item from property
function RetrievePropertyItem(source, propertyId, item, amount)
    MySQL.query('UPDATE property_storage SET amount = amount - ? WHERE property_id = ? AND item_name = ?',
        {amount, propertyId, item})
end

-- Get property storage
function GetPropertyStorage(propertyId)
    return MySQL.query.await('SELECT * FROM property_storage WHERE property_id = ?', {propertyId})
end

-- Decorate property (placeholder for interior customization)
function DecorateProperty(source, propertyId, decorationId)
    MySQL.query('UPDATE player_properties SET decoration = ? WHERE property_id = ?', {decorationId, propertyId})
    TriggerClientEvent('notify', source, 'Property decorated', 'success')
end

-- List properties for sale
RegisterCommand('properties', function(source, args, rawCommand)
    GetPlayerProperties(source)
end, false)

-- Buy property command
RegisterCommand('buyproperty', function(source, args, rawCommand)
    if not args[1] then
        TriggerClientEvent('notify', source, 'Usage: /buyproperty [propertyid]', 'error')
        return
    end
    
    local propertyId = tonumber(args[1])
    if propertyId then
        BuyProperty(source, propertyId)
    end
end, false)

-- Sell property command
RegisterCommand('sellproperty', function(source, args, rawCommand)
    if not args[1] then
        TriggerClientEvent('notify', source, 'Usage: /sellproperty [propertyid]', 'error')
        return
    end
    
    local propertyId = tonumber(args[1])
    if propertyId then
        SellProperty(source, propertyId)
    end
end, false)

return {
    GetPropertyInfo = GetPropertyInfo,
    GetPlayerProperties = GetPlayerProperties,
    BuyProperty = BuyProperty,
    SellProperty = SellProperty,
    StorePropertyItem = StorePropertyItem,
    RetrievePropertyItem = RetrievePropertyItem,
    GetPropertyStorage = GetPropertyStorage,
    DecorateProperty = DecorateProperty,
}
