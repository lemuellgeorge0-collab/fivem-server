-- ============================================================================
-- Job Management System
-- ============================================================================

local jobPlayers = {}

-- Start job
function StartJob(source, jobName)
    local playerData = GetPlayerData(source)
    if not playerData then return end
    
    if playerData.job ~= 'unemployed' then
        TriggerClientEvent('notify', source, 'You already have a job', 'error')
        return
    end
    
    local jobConfig = Config.Jobs[jobName]
    if not jobConfig then
        TriggerClientEvent('notify', source, 'Job not found', 'error')
        return
    end
    
    -- Count job employees
    MySQL.query('SELECT COUNT(*) as count FROM players WHERE job = ?', {jobName}, function(result)
        if result[1].count >= jobConfig.maxEmployees then
            TriggerClientEvent('notify', source, 'Job is full', 'error')
            return
        end
        
        SetPlayerData(source, 'job', jobName)
        jobPlayers[source] = jobName
        TriggerClientEvent('notify', source, 'You are now a ' .. jobConfig.name, 'success')
        TriggerClientEvent('startJobTutorial', source, jobName)
    end)
end

-- Quit job
function QuitJob(source)
    local playerData = GetPlayerData(source)
    if not playerData then return end
    
    if playerData.job == 'unemployed' then
        TriggerClientEvent('notify', source, 'You are not employed', 'error')
        return
    end
    
    SetPlayerData(source, 'job', 'unemployed')
    jobPlayers[source] = nil
    TriggerClientEvent('notify', source, 'You quit your job', 'success')
end

-- Get job employees
function GetJobEmployees(jobName)
    return MySQL.query.await('SELECT * FROM players WHERE job = ?', {jobName})
end

-- Complete job task
function CompleteJobTask(source, taskType, reward)
    local playerData = GetPlayerData(source)
    if not playerData then return end
    
    if playerData.job == 'unemployed' then
        TriggerClientEvent('notify', source, 'You must have a job', 'error')
        return
    end
    
    -- Add reward
    playerData.money = playerData.money + reward
    
    -- Log task
    MySQL.query('INSERT INTO job_tasks (player_id, job_name, task_type, reward, completed_at) VALUES (?, ?, ?, ?, NOW())',
        {playerData.id, playerData.job, taskType, reward})
    
    TriggerClientEvent('notify', source, 'Task completed! Earned $' .. reward, 'success')
end

-- Job commands
RegisterCommand('jobs', function(source, args, rawCommand)
    local jobList = 'Available jobs: '
    for jobName, jobConfig in pairs(Config.Jobs) do
        jobList = jobList .. jobName .. ' (' .. jobConfig.salary .. '/min), '
    end
    TriggerClientEvent('chat:addMessage', source, {
        args = {'Jobs'},
        msg = jobList
    })
end, false)

RegisterCommand('startjob', function(source, args, rawCommand)
    if not args[1] then
        TriggerClientEvent('notify', source, 'Usage: /startjob [jobname]', 'error')
        return
    end
    StartJob(source, args[1])
end, false)

RegisterCommand('quitjob', function(source, args, rawCommand)
    QuitJob(source)
end, false)

return {
    StartJob = StartJob,
    QuitJob = QuitJob,
    GetJobEmployees = GetJobEmployees,
    CompleteJobTask = CompleteJobTask,
}
