-- ============================================================================
-- Job System Configuration
-- ============================================================================

Config = Config or {}

Config.TaxiStartLocation = { x = 895.4, y = -179.3, z = 73.8, heading = 0.0 }
Config.TaxiVehicle = 'taxi'

Config.DeliveryStartLocation = { x = 425.4, y = -979.3, z = 29.4, heading = 0.0 }
Config.DeliveryVehicles = { 'boxville', 'pounder' }

Config.PoliceStartLocation = { x = 434.4, y = -979.3, z = 29.4, heading = 0.0 }
Config.PoliceVehicles = { 'police', 'police2', 'police3' }

Config.TaxiLocations = {
    { x = 425.4, y = -979.3, z = 29.4, label = 'Mission Row' },
    { x = -1040.4, y = -2745.8, z = 21.4, label = 'Beach' },
    { x = 195.4, y = -937.3, z = 24.1, label = 'Downtown' },
}

Config.DeliveryLocations = {
    { x = 100.0, y = 200.0, z = 20.0, label = 'Warehouse 1', reward = 500 },
    { x = 200.0, y = 300.0, z = 20.0, label = 'Warehouse 2', reward = 600 },
    { x = 300.0, y = 400.0, z = 20.0, label = 'Warehouse 3', reward = 700 },
}

return Config
