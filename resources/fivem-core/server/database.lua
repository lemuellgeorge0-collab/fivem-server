-- ============================================================================
-- Database Management System
-- ============================================================================

local db = {}
db.connected = false

-- Initialize Database Connection
function db.initialize()
    local connectionString = string.format(
        "mysql:host=%s;user=%s;password=%s;database=%s;charset=%s",
        Config.Database.host,
        Config.Database.user,
        Config.Database.password,
        Config.Database.database,
        Config.Database.charset
    )
    
    print('^2[DATABASE]^7 Connecting to database...')
    -- MySQL connection handled via ox_mysql wrapper
    db.connected = true
    print('^2[DATABASE]^7 Connected successfully!')
end

-- Query wrapper function
function db.query(query, params, callback)
    if not db.connected then
        print('^1[DATABASE ERROR]^7 Database not connected!')
        return
    end
    
    MySQL.query(query, params or {}, function(result)
        if callback then
            callback(result)
        end
    end)
end

-- Insert function
function db.insert(table, data, callback)
    local keys = {}
    local values = {}
    local placeholders = {}
    
    for k, v in pairs(data) do
        table.insert(keys, k)
        table.insert(values, v)
        table.insert(placeholders, '?')
    end
    
    local query = "INSERT INTO " .. table .. " (" .. table.concat(keys, ", ") .. ") VALUES (" .. table.concat(placeholders, ", ") .. ")"
    db.query(query, values, callback)
end

-- Update function
function db.update(table, data, where, callback)
    local sets = {}
    local values = {}
    
    for k, v in pairs(data) do
        table.insert(sets, k .. " = ?")
        table.insert(values, v)
    end
    
    for k, v in pairs(where) do
        table.insert(values, v)
    end
    
    local whereClause = ""
    for k, v in pairs(where) do
        if whereClause ~= "" then whereClause = whereClause .. " AND " end
        whereClause = whereClause .. k .. " = ?"
    end
    
    local query = "UPDATE " .. table .. " SET " .. table.concat(sets, ", ") .. " WHERE " .. whereClause
    db.query(query, values, callback)
end

-- Select function
function db.select(table, columns, where, callback)
    local query = "SELECT " .. (columns or "*") .. " FROM " .. table
    local values = {}
    
    if where then
        local whereClause = ""
        for k, v in pairs(where) do
            if whereClause ~= "" then whereClause = whereClause .. " AND " end
            whereClause = whereClause .. k .. " = ?"
            table.insert(values, v)
        end
        query = query .. " WHERE " .. whereClause
    end
    
    db.query(query, values, callback)
end

-- Delete function
function db.delete(table, where, callback)
    local query = "DELETE FROM " .. table
    local values = {}
    
    if where then
        local whereClause = ""
        for k, v in pairs(where) do
            if whereClause ~= "" then whereClause = whereClause .. " AND " end
            whereClause = whereClause .. k .. " = ?"
            table.insert(values, v)
        end
        query = query .. " WHERE " .. whereClause
    end
    
    db.query(query, values, callback)
end

-- Initialize on resource start
db.initialize()

return db
