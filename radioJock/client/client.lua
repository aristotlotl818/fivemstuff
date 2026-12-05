local requiredWait = 1000
local ped = PlayerPedId()
local isRadioActive = false
local inVehicle = false
local currentStation = nil

local registeredStations = {
    "pirate_jock"
}

Citizen.CreateThread(function()
    currentStation = GetPlayerRadioStationName()
    while true do
        wait(requiredWait)
        local currentVehicle = GetVehiclePedIsIn(ped, false)
end)