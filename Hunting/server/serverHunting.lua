local QBCore = exports['qb-core']:GetCoreObject()

RegisterNetEvent('hunting:server:rewardKill', function(netID)
    --print("Triggered server side hunting script")
    local player = QBCore.Functions.GetPlayer(source)
    if not player then 
        --print("is not a player in server side hunting script")    
        return 
    end
        --print("is a player in server side hunting script")    
        -- Reward the player with money or items

        --extra checksum on entity
        if netId and netId ~= 0 then
        --print("net Id is good in server side hunting script")  
            local entity = NetworkGetEntityFromNetworkId(netID)
            if entity == 0 or not DoesEntityExist(entity) then
        --print("entity doesnt exist in server side hunting script")  
                return--entity doesnt exist, exit
            end
        else
        --print("entity does exist in server side hunting script") 
        --    local rewardAmount = 100 -- You can adjust this value as needed
        --player.Functions.AddMoney('cash', rewardAmount,'sniper-animal-kill')
local info = {
    label = "RAW VENISON",
    description = "Freshly harvested deer meat for the butcher."
}

player.Functions.AddItem('sandwich', 1, false, info)
       -- print("Awarded for the successful hunt.")
        end
        
    
end)
