fx_version 'cerulean'
game 'gta5'

author 'FiveM Server Framework'
description 'Job Management System'
version '1.0.0'

dependencies { 'fivem-core' }

shared_scripts {
    'config.lua',
}

server_scripts {
    'server/jobs.lua',
    'server/taxi.lua',
    'server/delivery.lua',
    'server/police.lua',
}

client_scripts {
    'client/main.lua',
    'client/taxi.lua',
    'client/delivery.lua',
}
