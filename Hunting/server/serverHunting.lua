local QBCore = exports['qb-core']:GetCoreObject()

RegisterNetEvent('hunting:server:rewardKill', function(netID)
    local player = QBCore.Functions.GetPlayer(source)
    if not player then return end
        -- Reward the player with money or items

        --extra checksum on entity
        if netId and netId ~= 0 then
            local entity = NetworkGetEntityFromNetworkId(netID)
            if entity == 0 or not DoesEntityExist(entity) then
                return--entity doesnt exist, exit
            end
        else
            local rewardAmount = 100 -- You can adjust this value as needed
        player.Functions.AddMoney('cash', rewardAmount,'sniper-animal-kill')
        print("Awarded for the successful hunt.")
        end
        
    
end)