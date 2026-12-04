--print("LOADING clientButcher.lua")

local butcherPed = nil

CreateThread(function()
   -- print("BUTCHER TEST 1: Thread started")
    local model = `s_m_y_factory_01`
    RequestModel(model)

    local timeout = 0
    while not HasModelLoaded(model) do
        Wait(50)
        timeout = timeout + 50
        if timeout > 5000 then
            print("BUTCHER ERROR: Model failed to load")
            return
        end
    end
    --print("BUTCHER TEST 2: Model loaded")

    local pedCoords = GetEntityCoords(PlayerPedId())
    --spawn the butcher near the player.
    --in the future this needs to be a fixed location, or a lists of random ones.
    local spawnCoords = pedCoords + vector3(0.0, 2.0, 0.0)

    butcherPed = CreatePed(4, model, spawnCoords.x, spawnCoords.y, spawnCoords.z - 1.0, 0.0, false, true)
    --print("BUTCHER TEST 3: Handle = " .. tostring(butcherPed) .. " | Exists = " .. tostring(DoesEntityExist(butcherPed)))

    FreezeEntityPosition(butcherPed, true)
    SetEntityInvincible(butcherPed, true)
    SetBlockingOfNonTemporaryEvents(butcherPed, true)
    SetModelAsNoLongerNeeded(model)

    exports.ox_target:addLocalEntity(butcherPed, {
        {
            name = 'butcher_open_menu',
            icon = 'fa-solid fa-drumstick-bite',
            label = 'Talk to Butcher',
            distance = 2.5,
            onSelect = function()
                TriggerEvent('hunting:client:openButcherMenu')
            end
        }
    })
end)

RegisterNetEvent('hunting:client:openButcherMenu', function()
    lib.registerContext({
        id = 'butcher_sell_menu_context',
        title = 'Paleto Bay Butcher',
        options = {
            {
                title = 'Sell All Hunting Meat',
                description = 'Sell all harvested meat.',
                icon = 'dollar-sign',
                onSelect = function()
                    TriggerServerEvent('hunting:server:sellMeat')
                end
            }
        }
    })

    lib.showContext('butcher_sell_menu_context')
end)