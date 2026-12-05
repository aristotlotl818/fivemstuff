fx_version 'cerulean'
game 'gta5'

author 'Aristolotl'
description 'FiveM Play audio in a car via NUI.'
version '1.0.0'

lua54 'yes'
dependency 'qb-core'
shared_script '@ox_lib/init.lua'

supersede_radio 'RADIO_19_USER' {
    url = 'about:blank',
    volume = 0.5,
    name = 'LIVE_SAT_FM'
}

client_scripts {
    'client/clientNUI.lua'
}


server_scripts {
    'server/serverNUI.lua'
}
