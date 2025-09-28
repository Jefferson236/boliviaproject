if not Framework.ESX() then return end

local client = client
local firstSpawn = false

AddEventHandler("esx_skin:resetFirstSpawn", function()
    firstSpawn = true
end)

AddEventHandler("esx_skin:playerRegistered", function()
    if(firstSpawn) then
        InitializeCharacter(Framework.GetGender(true))
    end
end)

RegisterNetEvent("skinchanger:loadSkin2", function(ped, skin)
    if not skin.model then skin.model = "mp_m_freemode_01" end
    client.setPedAppearance(ped, skin)
    Framework.CachePed()
end)

RegisterNetEvent("skinchanger:getSkin", function(cb)
    while not Framework.PlayerData do
        Wait(1000)
    end
    lib.callback("illenium-appearance:server:getAppearance", false, function(appearance)
        cb(appearance)
        Framework.CachePed()
    end)
end)


local function LoadSkin(skin, cb)
    -- Guard: if skin is nil / not a table, try to fetch it from the server
    if not skin or type(skin) ~= "table" then
        print("^1[illenium-appearance] LoadSkin: received nil or invalid skin, requesting from server...^7")

        local ok, appearance = pcall(function()
            return lib.callback.await("illenium-appearance:server:getAppearance", false)
        end)

        if ok and appearance and type(appearance) == "table" then
            skin = appearance
            print("^2[illenium-appearance] LoadSkin: got appearance from server.^7")
        else
            print("^1[illenium-appearance] LoadSkin: server returned no appearance; applying initial clothes fallback.^7")
            SetInitialClothes(Config.InitialPlayerClothes[Framework.GetGender(true)])
            if Framework.PlayerData and Framework.PlayerData.loadout then
                TriggerEvent("esx:restoreLoadout")
            end
            Framework.CachePed()
            if cb ~= nil then cb() end
            return
        end
    end

    -- At this point 'skin' is guaranteed to be a table (or we've returned)
    if skin.model then
        client.setPlayerAppearance(skin)
    else
        -- invisible fallback (maybe failed registration or server restart)
        SetInitialClothes(Config.InitialPlayerClothes[Framework.GetGender(true)])
    end

    if Framework.PlayerData and Framework.PlayerData.loadout then
        TriggerEvent("esx:restoreLoadout")
    end

    Framework.CachePed()
    if cb ~= nil then cb() end
end


RegisterNetEvent("skinchanger:loadSkin", function(skin, cb)
    LoadSkin(skin, cb)
end)

local function loadClothes(_, clothes)
    local components = Framework.ConvertComponents(clothes, client.getPedComponents(cache.ped))
    local props = Framework.ConvertProps(clothes, client.getPedProps(cache.ped))

    client.setPedComponents(cache.ped, components)
    client.setPedProps(cache.ped, props)
end

RegisterNetEvent("skinchanger:loadClothes", function(_, clothes)
    loadClothes(_, clothes)
end)

RegisterNetEvent("esx_skin:openSaveableMenu", function(onSubmit, onCancel)
    InitializeCharacter(Framework.GetGender(true), onSubmit, onCancel)
end)

local function exportHandler(exportName, func)
  AddEventHandler(('__cfx_export_skinchanger_%s'):format(exportName), function(setCB)
      setCB(func)
  end)
end

exportHandler("GetSkin", function()
    while not Framework.PlayerData do
        Wait(1000)
    end

    local appearance = lib.callback.await("illenium-appearance:server:getAppearance", false)
    return appearance
end)

exportHandler("LoadSkin", function(skin)
    return LoadSkin(skin)
end)

exportHandler("LoadClothes", function(playerSkin, clothesSkin)
    return loadClothes(playerSkin, clothesSkin)
end)
