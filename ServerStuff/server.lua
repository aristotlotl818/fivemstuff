local QBCore = exports['qb-core']:GetCoreObject()

RegisterCommand("giveitem", function(source, args)
    -- Only allow running from the server console (source 0)
    if source ~= 0 then return end

    local targetId = tonumber(args[1])
    local item = args[2]
    local amount = tonumber(args[3]) or 1

    if not targetId or not item then
        print("Usage: giveitem [id] [item] [amount]")
        return
    end

    local Player = QBCore.Functions.GetPlayer(targetId)
    if Player then
        Player.Functions.AddItem(item, amount)
        print(("Gave %sx %s to player %s"):format(amount, item, targetId))
    else
        print("Player not found or not loaded in.")
    end
end, true)