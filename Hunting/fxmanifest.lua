fx_version 'cerulean'
game 'gta5'

author 'Aristolotl'
description 'FiveM Hunting Script for Proof of Concept'
version '1.0.0'

lua54 'yes'

dependencies {
    'ox_lib',
    'ox_target',
    'qb-core'
}

shared_scripts {
    '@ox_lib/init.lua'
}
client_scripts {
    'client/clientHunting.lua',
    'client/clientButcher.lua'
}

server_scripts {
    'server/serverHunting.lua'
}
--why no load right
-- Optional: NUI (HTML/CSS/JS) setup
--ui_page 'html/index.html'

--[[files {
    'html/index.html',
    'html/style.css',
    'html/script.js'
}]]--

-- Optional: Force other resources to start before this one
--[[dependencies {
    'oxmysql'
}]]--