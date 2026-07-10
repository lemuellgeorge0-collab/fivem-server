-- ============================================================================
-- FiveM Server Configuration
-- ============================================================================

Config = {}

-- Database Configuration
Config.Database = {
    host = 'localhost',
    user = 'root',
    password = 'your_password',
    database = 'fivem_server',
    charset = 'utf8mb4',
}

-- Server Settings
Config.Server = {
    name = 'Ultimate FiveM Server',
    maxPlayers = 128,
    startingMoney = 5000,
    salary = 500,
    salaryInterval = 30, -- minutes
}

-- Spawn Locations
Config.SpawnLocations = {
    { x = 425.4, y = -979.3, z = 29.4, heading = 180.0, name = 'Mission Row' },
    { x = -1040.4, y = -2745.8, z = 21.4, heading = 0.0, name = 'Beach' },
    { x = 195.4, y = -937.3, z = 24.1, heading = 90.0, name = 'Downtown' },
    { x = -447.4, y = -354.3, z = 31.3, heading = 180.0, name = 'Pillbox' },
}

-- Jobs Configuration
Config.Jobs = {
    taxi = {
        name = 'Taxi Driver',
        salary = 700,
        maxEmployees = 50,
        vehicles = { 'taxi' },
    },
    delivery = {
        name = 'Delivery Driver',
        salary = 600,
        maxEmployees = 30,
        vehicles = { 'boxville', 'pounder' },
    },
    police = {
        name = 'Police Officer',
        salary = 1000,
        maxEmployees = 50,
        vehicles = { 'police', 'police2', 'police3' },
    },
    mechanic = {
        name = 'Mechanic',
        salary = 800,
        maxEmployees = 20,
        vehicles = { 'dilettante', 'dubsta' },
    },
    security = {
        name = 'Security Guard',
        salary = 750,
        maxEmployees = 30,
        vehicles = { 'dilettante' },
    },
}

-- Properties Configuration
Config.Properties = {
    { id = 1, label = 'Downtown Apartment', price = 50000, coords = { x = 310.4, y = -206.4, z = 43.0 }, interior = 'apt_downtown' },
    { id = 2, label = 'Beach House', price = 100000, coords = { x = -1470.4, y = -546.3, z = 43.1 }, interior = 'house_beach' },
    { id = 3, label = 'Executive Office', price = 250000, coords = { x = -75.4, y = -1103.3, z = 26.4 }, interior = 'office_exec' },
}

-- Vehicle Configuration
Config.Vehicles = {
    { model = 'oracle', price = 50000 },
    { model = 'baller', price = 75000 },
    { model = 't20', price = 500000 },
    { model = 'adder', price = 1000000 },
}

-- Inventory Configuration
Config.Inventory = {
    maxWeight = 1000,
    maxSlots = 50,
}

-- Items Database
Config.Items = {
    { name = 'cash', label = 'Cash', weight = 0, stackable = true },
    { name = 'phone', label = 'Phone', weight = 100, stackable = false },
    { name = 'id', label = 'ID Card', weight = 10, stackable = false },
    { name = 'keys', label = 'Keys', weight = 20, stackable = true },
    { name = 'weapon_pistol', label = 'Pistol', weight = 500, stackable = false },
    { name = 'ammo', label = 'Ammunition', weight = 50, stackable = true },
}

-- Admin Settings
Config.Admin = {
    adminLevel = 2,
    moderatorLevel = 1,
}

-- Teleport Locations
Config.TeleportLocations = {
    { name = 'City Hall', x = 425.4, y = -979.3, z = 29.4 },
    { name = 'Beach', x = -1040.4, y = -2745.8, z = 21.4 },
    { name = 'Police Station', x = 434.4, y = -979.3, z = 29.4 },
}

return Config
