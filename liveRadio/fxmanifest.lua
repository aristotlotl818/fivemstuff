fx_version 'cerulean'
game 'gta5'

author 'Aristolotl'
description 'FiveM NUI Radio'
version '1.0.0'

lua54 'yes'


client_scripts {
    'client/nui_rado.lua',
}

server_scripts {
    'server/nui_rado.lua'
}

-- Optional: NUI (HTML/CSS/JS) setup
--ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js'
}

-- Optional: Force other resources to start before this one
--[[dependencies {
    'oxmysql'
}]]--