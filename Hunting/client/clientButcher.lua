----304.8936, 6116.4443, 31.4993, 203.1008
local butcherPed = nil
print("DEBUG: Butcher Server script file loaded!")
CreateThread(function()
    local model = `s_m_y_factory_01` -- or `s_m_m_autoshop_02` / `csb_chef`
    local coords = vector4(304.8936, 6116.4443, 31.4993, 203.1008) -- Paleto Bay Cluckin' Bell / butcher area (adjust as needed)

    -- 1. Load the ped model into memory
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(10)
    end

    -- 2. Spawn the ped (subtract 1.0 from Z so feet sit on the ground instead of floating)
    butcherPed = CreatePed(4, model, coords.x, coords.y, coords.z - 1.0, coords.w, false, true)
    print("Butcher ped handle:", butcherPed, "exists:", DoesEntityExist(butcherPed))
    -- 3. Lock the ped so it acts like a shopkeeper
    FreezeEntityPosition(butcherPed, true)
    SetEntityInvincible(butcherPed, true)
    SetBlockingOfNonTemporaryEvents(butcherPed, true)

    -- Optional: Give the ped an idle clipboard or standing scenario
    TaskStartScenarioInPlace(butcherPed, 'WORLD_HUMAN_CLIPBOARD', 0, true)

    -- 4. Release the model from memory
    SetModelAsNoLongerNeeded(model)
end)