fx_version 'cerulean'
game 'gta5'

author 'FiveM Server Framework'
description 'Property Management System'
version '1.0.0'

dependencies { 'fivem-core' }

shared_scripts {
    'config.lua',
}

server_scripts {
    'server/properties.lua',
}

client_scripts {
    'client/main.lua',
}
