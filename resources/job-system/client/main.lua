-- ============================================================================
-- Job Client System
-- ============================================================================

local currentJob = nil
local currentTarget = nil

-- Start job tutorial
RegisterNetEvent('startJobTutorial')
AddEventHandler('startJobTutorial', function(jobName)
    TriggerEvent('chat:addMessage', {
        args = {'Job Tutorial'},
        msg = 'You are now a ' .. jobName .. '. Use job-specific commands to start work.'
    })
end)

-- Job info display
While true do
    Wait(100)
    local ped = PlayerPedId()
    local job = GetPlayerJob(ped)
    
    if job and job ~= 'unemployed' then
        local infoText = 'Job: ' .. job
        DrawText(infoText, 10, 10)
    end
end
