local animalWhitelist = {
    --predefined hash list for allowed animals, cant have hitman:GTA5
    GetHashKey(`a_c_deer`),
    GetHashKey(`a_c_boar`),
    GetHashKey(`a_c_coyote`),
    GetHashKey(`a_c_mtlion`),
    GetHashKey(`a_c_rabbit_01`),
    GetHashKey(`a_c_pig`)
}

AddEventHandler('gameEventTriggered', function(name, args)
    --create the event handler that will catch that something was shot
    if name == 'CEventNetworkEntityDamage' then
        local victim = args[1]
        local attacker = args[2]
        local weaponHash = args[3]
        local isDead = args[4] == true
        local isAnimal = false
        for _, animalHash in ipairs(animalWhitelist) do
            if GetEntityModel(victim) == animalHash then
                isAnimal = true
                break
            end
        end
        -- Check if the victim is a ped and the attacker is a player
        if IsEntityAPed(victim) and isAnimal and isDead and IsEntityAPed(attacker) and IsPedAPlayer(attacker) then
            -- Check if the weapon used is a hunting rifle (you can add more weapon hashes as needed)
            local huntingRifles = {
                GetHashKey("WEAPON_SNIPERRIFLE")
            }

            for _, rifle in ipairs(huntingRifles) do
                if weaponHash == rifle then
                    -- Trigger your custom event here
                    local netId = NetworkGetNetworkIdFromEntity(victim)
                    TriggerEvent('hunting:server:rewardKill', netId)
                    break
                end
            end
        end
    end
end)

local QBCore = exports['qb-core']:GetCoreObject()

