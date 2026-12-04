
RegisterNetEvent("hunting:server:sellMeat", function()
    local src = source
    local player = QBCore.Functions.GetPlayer(src)
    if not player then return end

    local targetItemName = "sandwich"
    local targetLabel = "raw venison"
    local pricePerUnit = 50

    local items = exports.ox_inventory:GetInventoryItems(src) or {}
    local totalSold = 0

    for slot, item in pairs(items) do
        local metaLabel = (item.metadata and item.metadata.label) or (item.info and item.info.label)
        if item.name == targetItemName and type(metaLabel) == "string" and string.lower(metaLabel) == targetLabel then
            local count = item.count or item.amount or 0
            if count > 0 then
                local removed = exports.ox_inventory:RemoveItem(src, targetItemName, count, nil, slot)
                if removed then
                    totalSold = totalSold + count
                end
            end
        end
    end

    if totalSold > 0 then
        local totalPrice = totalSold * pricePerUnit
        player.Functions.AddMoney("cash", totalPrice, "butcher-sale")
        TriggerClientEvent("QBCore:Notify", src, ("You sold %d Raw Venison for $%d"):format(totalSold, totalPrice), "success")
    else
        TriggerClientEvent("QBCore:Notify", src, "You have no Raw Venison to sell.", "error")
    end
end)