fx_version 'cerulean'
game 'gta5'

name 'pvp-weapon-balance'
author 'openlewa'
description 'Weapon balance profile for PvP'
version '1.0.0'

lua54 'yes'
use_experimental_fxv2_oal 'yes'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_script 'client.lua'
