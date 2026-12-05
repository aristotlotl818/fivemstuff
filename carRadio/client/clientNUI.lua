local CUSTOM_RADIO = 'RADIO_19_USER'
local pvic = nil
local activeSounds = {}
local soundId = nil

CreateThread(function()
    AddTextEntry('CUSTOM_CAR_RADIO', 'Live Sat FM')
end)

local function stopVicAudio(netId)
    soundId = activeSounds[netId]
    if soundId then
        if exports.xsound:soundExists(soundId) then
            exports.xsound:stopSound(soundId)
        end
        activeSounds[netId] = nil
        exports.xsound:releaseSoundId(soundId)
    end
end

