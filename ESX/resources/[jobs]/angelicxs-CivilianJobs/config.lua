----------------------------------------------------------------------
-- Thanks for supporting AngelicXS Scripts!							--
-- Support can be found at: https://discord.gg/tQYmqm4xNb			--
-- More paid scripts at: https://angelicxs.tebex.io/ 				--
-- More FREE scripts at: https://github.com/GouveiaXS/ 				--
-- Images are provided for new items if you choose to add them 		--
----------------------------------------------------------------------

----------------------------------------------------------------------
--						Main Configuration 							--
--			To configure jobs uniquely see each client file			--
--			for additional config options specific to the job		--
----------------------------------------------------------------------

-- Model info: https://docs.fivem.net/docs/game-references/ped-models/
-- Blip info: https://docs.fivem.net/docs/game-references/blips/

Config = {}

Config.UseESX = true						-- Use ESX Framework
Config.UseQBCore = false						-- Use QBCore Framework (Ignored if Config.UseESX = true)

Config.NHInput = false						-- Use NH-Input [https://github.com/nerohiro/nh-keyboard]
Config.NHMenu = false						-- Use NH-Menu [https://github.com/whooith/nh-context]
Config.QBInput = false						-- Use QB-Input (Ignored if Config.NHInput = true) [https://github.com/qbcore-framework/qb-input]
Config.QBMenu = false						-- Use QB-Menu (Ignored if Config.NHMenu = true) [https://github.com/qbcore-framework/qb-menu]
Config.OXLib = true						-- Use the OX_lib (Ignored if Config.NHInput or Config.QBInput = true) [https://github.com/overextended/ox_lib]  !! must add shared_script '@ox_lib/init.lua' and lua54 'yes' to fxmanifest!!

Config.UseCustomNotify = false				-- Use a custom notification script, must complete event below.
-- Only complete this event if Config.UseCustomNotify is true; mythic_notification provided as an example
RegisterNetEvent('angelicxs-CivilianJobs:CustomNotify')
AddEventHandler('angelicxs-CivilianJobs:CustomNotify', function(message, type)
    --exports.mythic_notify:SendAlert(type, message, 4000)
end)

-- Visual Preference
Config.Use3DText = true 					-- Use 3D text for NPC/Job interactions; only turn to false if Config.UseThirdEye is turned on and IS working.
Config.UseThirdEye = true 					-- Enables using a third eye (third eye requires the following arguments debugPoly, useZ, options {event, icon, label}, distance)
Config.ThirdEyeName = 'ox_target' 			-- Name of third eye aplication
Config.UsePedAsJobBoss = true				-- Creates a ped at the interaction location to initiate each job (required if Config.UseThirdEye = true)

-- General Blip Preference
Config.JobBlipSize = 0.7
Config.BlipMarkerColour = 24
Config.BlipRouteColour = 15


-- Rewards Configuration
Config.AccountMoney = 'money' 				-- How you want the job completion to be paid.

-- Usable Item Config
Config.ScubaItemName = 'diving_gear'		-- Name of scuba gear item to put on/take off scuba gear

-- General Configuration
Config.UsePlayerJob = true					-- If true requires the player to have the appropriate job; job uses and names identified next
Config.VehicleSteward = false				-- If true, will not let the player do any more jobs if they have returned a destroyed vehicle (they will need to relog to reset this)
Config.ContinousMode = true					-- If true, will give a menu asking the player to do the next job when they finish instead of going back to the main ped (NOT ENABLED FOR TAXI OR SCUBA JOB).
Config.BusJobOn = true						-- If true allows the bus job
Config.BusJobName = 'bus-driver'			-- Name of the bus job, used if Config.UsePlayerJob = true
Config.ForkliftJobOn = true					-- If true allows the forklift job
Config.ForkliftJobName = 'forklift-driver'	-- Name of the forklift job, used if Config.UsePlayerJob = true
Config.TaxiJobOn = true						-- If true allows the taxi job
Config.TaxiJobName = 'taxi-driver'			-- Name of the taxi job, used if Config.UsePlayerJob = true
Config.ScubaJobOn = false					-- If true allows the scuba job
Config.ScubaJobName = 'scuba-diver'			-- Name of the scuba job, used if Config.UsePlayerJob = true
Config.JetSkiJobOn = true					-- If true allows the JetSKi job
Config.JetSkiJobName = 'lifeguard'			-- Name of the JetSKi job, used if Config.UsePlayerJob = true
Config.HeliJobOn = true						-- If true allows the Heli job
Config.HeliJobName = 'heli-driver'			-- Name of the Heli job, used if Config.UsePlayerJob = true
Config.GarbageJobOn = true					-- If true allows the Garbage job
Config.GarbageJobName = 'garbage-driver'	-- Name of the Garbage job, used if Config.UsePlayerJob = true


-- Vehicle Keys and Fuel; set the below event to give the player keys and fuel for the vehicle (if applicable)
RegisterNetEvent('angelicxs-CivilianJobs:VehicleInitation')
AddEventHandler('angelicxs-CivilianJobs:VehicleInitation', function(vehicle)
	-- Example provided:
	TriggerEvent("vehiclekeys:client:SetOwner", GetVehicleNumberPlateText(vehicle))
    exports["ps-fuel"]:SetFuel(vehicle, 99)
end)

-- Configuración de Idioma
Config.LangType = {
	['error'] = 'error',
	['success'] = 'éxito',
	['info'] = 'información'
}

Config.Lang = {
	['request_job_3d'] = 'Presiona ~r~[E]~w~ para cambiar de trabajo.',
	['request_job'] = 'Cambiar Trabajo',
	['request_work_3d'] = 'Presiona ~r~[E]~w~ para pedir trabajo. \n Presiona ~r~[G]~w~ para devolver el vehículo de trabajo. \n Presiona ~r~[F]~w~ para saber cómo funciona el trabajo.',
	['request_work'] = 'Pedir Trabajo',
	['ask_how_to'] = 'Preguntar cómo funciona el trabajo',
	['wrong_job'] = '¡No tienes el trabajo correcto para hacer esto!',
	['at_route_marker'] = '¡Has llegado al destino indicado!',
	['vehicle_out'] = '¡Ya se te proporcionó un vehículo!',
	['gen_how_to'] = 'Presiona F8 para abrir la consola y leer cómo funciona el trabajo.',
	['vehicle_return_request'] = 'Devolver Vehículo',
	['vehicle_return'] = '¡Has devuelto tu vehículo de trabajo!',
	['vehicle_far'] = '¡Acerca tu vehículo para devolverlo!',
	['vehicle_not_out'] = '¡No tienes un vehículo activo actualmente!',
	['vehicle_destroyed'] = '¡Destruiste nuestro vehículo! Voy a contárselo a todo el pueblo y hoy no recibirás otro.',
	['vehicle_destroyed_notice'] = 'Has destruido un vehículo de trabajo, vuelve mañana para otra oportunidad.',
	['payment_notice_money'] = 'Has recibido el siguiente pago por tu trabajo: $',
	['payment_notice_item'] = 'Has recibido el siguiente objeto por tu trabajo:',
	['gen_anchor_boat'] = 'Debes estar en un bote para usar este comando.',
	['gen_anchor_boat_activate'] = 'Debes estar en el asiento del conductor para anclar o desanclar el bote.',
	['gen_anchor_boat_off'] = 'Has desanclado el bote.',
	['gen_anchor_boat_on'] = 'Has anclado el bote.',
	['getting_vehicle'] = "¡Estoy preparando tu vehículo ahora!",
	['continous_mode_header'] = "¿Quieres empezar otro trabajo?",
	['continous_mode_yes'] = "Sí",
	['continous_mode_no'] = "No",
	['continous_mode_no_explain'] = "¡Regresa al encargado para devolver tu vehículo o pedir otro trabajo!",

-- Bus
	['bus_how_to'] = 'Conduce a cada parada marcada en tu ruta y espera a que un pasajero suba o baje. El pago se hace cuando el pasajero baja. Si te saltas una parada debes volver para recoger/dejar al pasajero.',
	['bus_route_complete'] = '¡Has completado la ruta, regresa a la terminal de buses para devolver el vehículo o pedir una nueva ruta!',
	['bus_on_route'] = '¡Ya tienes una ruta asignada, termínala antes de pedir otra!',
	['bus_start'] = '¡Adelante, completa la ruta que te asigné!',
	['bus_get_on'] = 'Un pasajero está subiendo.',
	['bus_get_off'] = 'Un pasajero está bajando.',

-- Montacargas
	['forklift_how_to'] = 'Lleva el montacargas al lugar indicado para recoger el pallet, usa el numpad 5 y 8 para bajar/subir las horquillas. Llévalo al camión indicado para recibir el pago.',
	['forklift_start'] = '¡Ve a buscar el pallet y ponlo en el camión marcado!',
	['forklift_on_job'] = '¡No has terminado la orden actual!',
	['forklift_job_complete'] = '¡Completaste la orden, devuelve el montacargas o pide otra orden!',
	['forklift_no_pallets'] = "Inténtalo más tarde, ¡parece que todo el trabajo está siendo atendido!",

-- Taxi
	['taxi_how_to'] = 'Con el tiempo recibirás una carrera que puedes aceptar o rechazar. Si la rechazas deberás esperar otra. Al aceptar recoge al pasajero y llévalo a su destino para recibir el pago.',
	['taxi_start'] = '¡Sal a conducir, pronto te enviaré tu primera carrera!',
	['taxi_working'] = '¡Sal y completa algunas carreras!',
	['taxi_menu_header_1'] = 'Solicitud de Taxi Entrante:\nNombre: ',
	['taxi_menu_header_2'] = '\nTarifa Estimada: $',
	['taxi_menu_yes'] = 'Aceptar Carrera',
	['taxi_menu_no'] = 'Rechazar Carrera',
	['taxi_get_on'] = 'Un pasajero está subiendo.',
	['taxi_get_off'] = 'Un pasajero está bajando.',
	['taxi_bring_client'] = '¡Lleva al cliente a su destino!',
	['taxi_fare_accepted'] = 'Has aceptado la carrera, ve a recoger a ',
	['taxi_fare_declined'] = 'Has rechazado la carrera, espera otra solicitud.',
	['taxi_route_complete'] = '¡Has completado la carrera, recibirás otra cuando esté disponible!',

-- Buceo
	['scuba_how_to'] = 'Explicación larga aquí',
	['scuba_start'] = 'Ve al área indicada y busca las cajas, asegúrate de tener tu equipo antes de ir. Se detectaron la siguiente cantidad de cajas en la zona:',
	['scuba_on_job'] = '¡Ya tienes una ubicación de buceo asignada!',
	['scuba_salvage'] = 'Recuperar Caja',
	['scuba_salvage_3d'] = 'Presiona ~r~[E]~w~ para recuperar la caja.',
	['scuba_salvage_complete'] = '¡Recuperaste la caja con éxito!',
	['scuba_75'] = 'El tanque de oxígeno está al 75%!',
	['scuba_50'] = 'El tanque de oxígeno está al 50%!',
	['scuba_25'] = 'El tanque de oxígeno está al 25%!',
	['scuba_in_water'] = '¡No puedes hacer esto mientras estás en el agua!',

-- Helicóptero
	['heli_how_to'] = 'Explicación larga aquí',
	['heli_start'] = 'Recoge la entrega prioritaria y entrégala al cliente.',
	['heli_on_job'] = '¡No has terminado la orden actual!',
	['heli_job_complete'] = '¡Completaste la orden, regresa al helipuerto y devuelve el helicóptero o pide otra orden!',
	['heli_start_timer'] = "El helicóptero fue cargado con solo 10 minutos de combustible. ¡Completa el trabajo antes de que se acabe y destruya el motor!",
	['heli_end_timer'] = "¡El combustible del helicóptero se acabó y el motor fue destruido, salta! ",

-- Salvavidas
	['jetski_how_to'] = 'Ve al lugar indicado para recoger al civil que se está ahogando, luego tráelo de vuelta al salvavidas para salvarlo y recibir el pago.',
	['jetski_start'] = '¡Ve a revisar esta área, recibimos una llamada de que alguien necesita ayuda!',
	['jetski_on_job'] = '¡No has revisado el último reporte!',
	['jetski_job_complete'] = '¡Lo salvaste! Devuelve tu vehículo o revisa más reportes con el salvavidas.',
	['jetski_help_civ'] = '¡Encontraste al civil! Detente cerca para ayudarlo.',
	['jetski_return_civ'] = '¡Devuelve al civil al salvavidas para asegurarte que esté bien!',

-- Basura
	['garbage_how_to'] = 'Conduce a cada lugar marcado para recoger la basura y luego tira la bolsa en el camión. Una vez que completes todas las paradas recibirás el pago.',
	['garbage_start'] = 'Sigue la ruta marcada para recoger la basura y tirarla en el camión.',
	['garbage_on_job'] = '¡No has terminado la ruta asignada!',
	['garbage_search_bin_3D'] = 'Presiona ~r~[E]~w~ para revisar la basura.',
	['garbage_search_bin'] = 'Revisar Basura',
	['garbage_route_complete'] = '¡Ruta completa! Habla con el Maestro de la Basura para devolver el camión o pedir otra ruta.',
	['garbage_get_garbage'] = 'Presiona ~r~[G]~w~ para agarrar la basura.',
	['garbage_put_garbage'] = 'Presiona ~r~[G]~w~ para poner la basura en el camión.',
	['garbage_item_find'] = '¡Encontraste un objeto en la basura!',
	['garbage_item_nofind'] = 'No hay nada en la basura.',
	['garbage_in_truck'] = '¡La basura fue cargada, dirígete al siguiente punto!',
}

Config.ErrorCodes = {
	['dev'] = 'Por favor proporciona la siguiente información a tu equipo de desarrollo:',
	['001'] = 'La función Randomizer en la configuración principal falló. La lista era nil y fue llamada desde el siguiente evento:',
	['002'] = 'Un bucle return/break terminó de forma no intencionada. Fue llamado desde el siguiente evento:',
	['003'] = 'Advertencia, el siguiente modelo tardó más de un (1) segundo en cargarse (referencia de HashGrabber - main.lua):',
	['004'] = 'Se pidió crear una ruta indefinida desde el siguiente evento:',
	['005'] = 'Un segundo spawn de ped fue abortado automáticamente, solicitando al eventor:',
	['006'] = 'Un segundo spawn de vehículo fue abortado automáticamente, solicitando al eventor:',
	['007'] = 'Advertencia, se detectó un error, revisa el comentario para más detalles, solicitando al eventor:', -- !!!! Si ves este error probablemente fue activado por un injector !!!!
	['008'] = 'Se intentó un despawn de vehículo sin un NPC de trabajo generado',
	['009'] = '¡Un pago no se realizó! (referencia desde DistancePayment - main.lua)',  -- !!!! Si ves este error probablemente fue activado por un injector !!!!
	['010'] = '¡Un pago no se realizó! (referencia desde PaymentFlat - main.lua)',  -- !!!! Si ves este error probablemente fue activado por un injector !!!!
	['011'] = '¡Un pago no se realizó! (referencia desde PaymentItem - main.lua)',  -- !!!! Si ves este error probablemente fue activado por un injector !!!!
	['012'] = 'Exploit detectado.',
	['013'] = 'El jugador con el siguiente ID de servidor y licencia fue expulsado por exploit sospechoso (ejecutó múltiples eventos de pago/ítem en menos de 1 segundo): ',
}
