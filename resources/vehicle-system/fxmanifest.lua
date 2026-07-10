fx_version 'cerulean'
game 'gta5'

author 'FiveM Server Framework'
description 'Vehicle Management System'
version '1.0.0'

dependencies { 'fivem-core' }

shared_scripts {
    'config.lua',
}

server_scripts {
    'server/vehicles.lua',
    'server/spawner.lua',
}

client_scripts {
    'client/main.lua',
    'client/driving.lua',
}
