-- ============================================================================
-- Property Client Side
-- ============================================================================

local playerProperties = {}

-- Update player properties UI
RegisterNetEvent('updatePlayerProperties')
AddEventHandler('updatePlayerProperties', function(properties)
    playerProperties = properties
    TriggerEvent('chat:addMessage', {
        args = {'Properties', 'Total: ' .. #properties},
        msg = 'You own ' .. #properties .. ' properties'
    })
end)

-- Property blip display
While true do
    Wait(1000)
    if playerProperties and #playerProperties > 0 then
        for _, prop in ipairs(playerProperties) do
            local propInfo = GetPropertyInfo(prop.property_id)
            if propInfo then
                local blip = AddBlipForCoord(propInfo.x, propInfo.y, propInfo.z)
                SetBlipSprite(blip, 150)
                SetBlipColour(blip, 2)
                AddTextComponentString(propInfo.label)
                SetBlipRoute(blip, true)
            end
        end
    end
end
