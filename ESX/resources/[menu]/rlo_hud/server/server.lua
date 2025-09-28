AddEventHandler('onResourceStart', function(resourceName)
	if (GetCurrentResourceName() == resourceName) then
		Wait(3000)
		TriggerClientEvent("rlo_hud:restart", -1)
	end
end)