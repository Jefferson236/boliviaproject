fx_version 'adamant'

game 'gta5'
lua54 'yes'

author 'CSYON'
description 'Real Life Online 3.0 Official Release'
version '1.0'

local postalFile = 'rlo-postals.json'
ui_page 'html/ui.html'

shared_script '@es_extended/imports.lua'

server_scripts {
	"server/*.lua"
}

client_scripts {
	"client/config.lua",
	"client/client.lua"
}

files {
	'html/ui.html',
	'html/style.css',
	'html/grid.css',
	'html/main.js',
	'html/img/*.png',
	'html/img/jobs/*.png',
}

file(postalFile)
postal_file(postalFile)