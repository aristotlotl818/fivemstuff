local animalWhitelist = {
    --predefined hash list for allowed animals, cant have hitman:GTA5
    `a_c_deer`,
    `a_c_boar`,
    `a_c_coyote`,
    `a_c_mtlion`,
    `a_c_rabbit_01`,
    `a_c_pig`
}

AddEventHandler('gameEventTriggered', function(name, args)
    --create the event handler that will catch that something was shot
    if name == 'CEventNetworkEntityDamage' then
        print("Event triggered for hunt")
        local victim = args[1]
        local attacker = args[2]
        local weaponHash = args[7]
        local isDead = args[6] == 1
        local isAnimal = false
        --print("Iterating over animal hashes")
        --print(('args[6] raw: %s (type: %s) | victim exists: %s | isPed: %s | isAnimal: %s')
        :format(tostring(args[4]), type(args[4]), tostring(DoesEntityExist(victim)), tostring(IsEntityAPed(victim)), tostring(isAnimal)))
        for _, animalHash in ipairs(animalWhitelist) do
            if GetEntityModel(victim) == animalHash then
                isAnimal = true
                break
            end
        end
        --[[if IsEntityAPed(attacker) then
            print("Attacker is a ped in the hunting script")
        end

        if IsPedAPlayer(attacker) then
            print("Attacker is a player in the hunting script")
        end
        if IsEntityAPed(victim) then
            print("Victim is a ped in the hunting script")
        end
        if isAnimal then
            print("Animal shot is in the hashes in the hunting script")
        end
        if isDead then
            print("Animal is dead in the hunting script")
        end]]
        -- Check if the victim is a ped and the attacker is a player
        if IsEntityAPed(victim) and isAnimal and isDead and IsEntityAPed(attacker) and IsPedAPlayer(attacker) then
            -- Check if the weapon used is a hunting rifle (you can add more weapon hashes as needed)
            local huntingRifles = {
                "WEAPON_SNIPERRIFLE"
            }

            for _, rifle in ipairs(huntingRifles) do
                    print("WeaponHash: " .. weaponHash .. " rifle: " .. rifle)
                if weaponHash == GetHashKey(rifle) then
                    -- Trigger your custom event here
                    
                    --print("WeaponHash is valid in client side hunting script")
                    local netId = NetworkGetNetworkIdFromEntity(victim)
                    TriggerServerEvent('hunting:server:rewardKill', netId)
                    break
                --else
                    --print("WeaponHash is not valid in client side hunting script")
                end
            end
        end
    end
end)

