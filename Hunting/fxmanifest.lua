fx_version 'cerulean'
game 'gta5'

author 'Aristolotl'
description 'FiveM Hunting Script for Proof of Concept'
version '1.0.0'

lua54 'yes'

dependency 'qb-core'

client_scripts {
    'client/*.lua',
}

server_scripts {
    'server/*.lua'
}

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