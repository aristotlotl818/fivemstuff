fx_version 'cerulean'
game 'gta5'

author 'Aristolotl'
description 'FiveM Charactersheets for WOD20th'
version '1.0.0'

lua54 'yes'


client_scripts {
    'client/selectSheet.lua',
    'client/sheets/*.lua'
}

server_scripts {
    'server/selectSheet.lua',
    'server/sheets/*.lua'

}

-- Optional: NUI (HTML/CSS/JS) setup
ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js'
}

-- Optional: Force other resources to start before this one
dependencies {
    'oxmysql'
}
