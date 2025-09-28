fx_version 'cerulean'
game 'gta5'

author 'AngelicXS'
version '1.4.4'

lua54 'yes'

shared_script '@ox_lib/init.lua'

client_script {
    'client/*.lua',
}

server_script {
	'server.lua',
}

shared_script 'config.lua'
