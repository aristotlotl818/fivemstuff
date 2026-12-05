--if car
--what do if car? - If radio station = on, if radio station == 'this station'?
--if not car return end

local isRadioActive = false
local requiredWait = 1000
local driverClockedIn = nil
local isRadioJockyStation = false
local ped = PlayerPedId()
local stationWhitelist = {
    ["pirate_jock"] = {
        allowed = true,
        url = "theirURL"
    }
}

local function checkStation(station, whitelist)
    return whitelist[station] and whitelist[station].allowed == true
end
Citizen.CreateThread(function()
    while true do
        Citizen.wait(requiredWait)
        local currentVehicle = GetVehiclePedIsIn(ped, false)
        local radioStation = GetPlayerRadioStationName()
            return true
        end
    end
    return false
end

local function StationChanged(stationName)
    local stationData = stationWhitelist[stationName]
    
    if stationData and stationData.allowed then
        SendNUIMessage({
            type = "showRadioJocky",
            action = "playRadioStream",
            url = stationData.url
        })
    else
        SendNUIMessage({
            type = "hideRadioJocky",
            action = "stopRadioStream"
        })
    end
end
Citizen.CreateThread(function()
    while true do
        Citizen.wait(requiredWait)
        local currentVehicle = GetVehiclePedIsIn(ped, false)
        local radioStation = GetPlayerRadioStationName()
        isRadioActive = IsVehicleRadioOn(currentVehicle)
        isRadioJockyStation = checkStation(radioStation, registeredStations)
        if IsPedInAnyVehicle(ped, false)  and isRadioActive and isRadioJockyStation then
            StationChanged(radioStation)
        end
    end
end)
