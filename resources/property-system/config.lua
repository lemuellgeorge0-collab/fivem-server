-- ============================================================================
-- Property System Configuration
-- ============================================================================

Config = Config or {}

Config.Properties = {
    { id = 1, label = 'Downtown Apartment', price = 50000, beds = 2, x = 310.4, y = -206.4, z = 43.0, interior = 'apt_mod_01' },
    { id = 2, label = 'Beach House', price = 100000, beds = 3, x = -1470.4, y = -546.3, z = 43.1, interior = 'h_e_mc_mansion01_a' },
    { id = 3, label = 'Executive Office', price = 250000, beds = 1, x = -75.4, y = -1103.3, z = 26.4, interior = 'v_office_a' },
    { id = 4, label = 'Penthouse Suite', price = 500000, beds = 4, x = 150.0, y = -300.0, z = 45.0, interior = 'hei_apt1_a' },
}

Config.StorageLimit = 100 -- Item slots in property storage

return Config
