local pvic = nil
RegisterNetEvent('carRadio:updateNUI', function(netId,data)
    pvic = NetworkGetEntityFromNetworkId(netId)
    if not DoesEntityExist(pvic) then return end

    Entity(pvic).state:set('customRadio', data, true)
end)