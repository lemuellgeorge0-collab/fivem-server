-- ============================================================================
-- Vehicle System Configuration
-- ============================================================================

Config = Config or {}

Config.VehicleSpawns = {
    { x = 225.4, y = -934.3, z = 24.1, heading = 0.0 },
    { x = 245.4, y = -944.3, z = 24.1, heading = 90.0 },
    { x = 265.4, y = -954.3, z = 24.1, heading = 180.0 },
}

Config.ImpoundLocation = { x = 400.0, y = -1000.0, z = 29.4, heading = 0.0 }

Config.VehiclePrices = {
    oracle = 50000,
    baller = 75000,
    fugitive = 60000,
    oracle80 = 45000,
    buffalo = 90000,
    t20 = 500000,
    adder = 1000000,
}

return Config
