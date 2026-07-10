fx_version 'cerulean'
game 'gta5'

author 'FiveM Server Framework'
description 'Complete FiveM Open World Server Framework'
version '1.0.0'

dependencies { '/server:7290' }

shared_scripts {
    'config.lua',
    '@ox_lib/init.lua',
}

server_scripts {
    'server/database.lua',
    'server/player.lua',
    'server/admin.lua',
    'server/commands.lua',
}

client_scripts {
    'client/main.lua',
    'client/ui.lua',
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js',
}
