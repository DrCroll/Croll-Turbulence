fx_version 'cerulean'
game 'gta5'

name 'Croll-Turbulence'
author 'Croll'
description 'Standalone open-source resource to disable plane/heli turbulence while inside aircraft.'
version '1.0.0'

lua54 'yes'

shared_scripts {
    'config.lua',
    'locales/en.lua',
}

client_scripts {
    'client/main.lua',
}
