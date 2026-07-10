-- ============================================================================
-- Admin Management System
-- ============================================================================

local admins = {}

-- Load admin list
local function loadAdmins()
    MySQL.query('SELECT * FROM admins', {}, function(result)
        if result then
            for _, admin in ipairs(result) do
                admins[admin.identifier] = admin.level
            end
        end
    end)
end

-- Check if player is admin
function IsPlayerAdmin(source)
    local identifier = GetPlayerIdentifier(source, 0)
    return admins[identifier] and admins[identifier] >= Config.Admin.adminLevel
end

-- Check if player is moderator
function IsPlayerModerator(source)
    local identifier = GetPlayerIdentifier(source, 0)
    return admins[identifier] and admins[identifier] >= Config.Admin.moderatorLevel
end

-- Get admin level
function GetAdminLevel(source)
    local identifier = GetPlayerIdentifier(source, 0)
    return admins[identifier] or 0
end

-- Add admin
function AddAdmin(identifier, level)
    admins[identifier] = level
    MySQL.query('INSERT INTO admins (identifier, level) VALUES (?, ?) ON DUPLICATE KEY UPDATE level = ?', {identifier, level, level})
end

-- Remove admin
function RemoveAdmin(identifier)
    admins[identifier] = nil
    MySQL.query('DELETE FROM admins WHERE identifier = ?', {identifier})
end

loadAdmins()

return {
    IsPlayerAdmin = IsPlayerAdmin,
    IsPlayerModerator = IsPlayerModerator,
    GetAdminLevel = GetAdminLevel,
    AddAdmin = AddAdmin,
    RemoveAdmin = RemoveAdmin,
}
