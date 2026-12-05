local duiMonitor = nil
local txdName = 'custom_tv_txd'
local txnName = 'custom_tv_txn'
local tvModel = 0
local targetName = 0
local tvIsActive = false
local tvWidth = 720
local tvHeight = 1280
local size = nil
local spawnedTvs = {}
local TvRenderTargets = {
    [`prop_tv_flat_01`] = 'tvscreen',
    [`prop_tv_flat_02`] = 'tvscreen',
    [`prop_tv_flat_02b`] = 'tvscreen',
    [`prop_tv_flat_03`] = 'tvscreen',
    [`prop_tv_flat_03b`] = 'tvscreen',
    [`prop_tv_03`] = 'tvscreen',
    [`ex_prop_ex_tv_flat_01`] = 'ex_tvscreen',
    [`sm_prop_smug_tv_flat_01`] = 'tvscreen'
}
local selectedTVKey = nil
local tvStates = 0
local entityRenderId = nil

--qb third eye should call this function when a tv is targeted
local function selectTV(entity,url)
    local tvKey = GetTvKeyFromEntity(entity)
    if not tvKey then return end

    selectedTVKey = tvKey
    tvStates[tvKey] = tvStates[key] or {
        url = url,
        entity = entity,
        tvModel = GetEntityModel(entity),
        entityRenderID = GetRenderIdForModel(entity),
        powered = true
    }

    tvStates[tvKey].url = url
    tvStates[tvKey].entity = entity
    tvStates[tvKey].powered = true

    EnsureDuiExists(tvStates[tvKey].url)
    StartDrawLoop()
end

--time to setup third eye
CreateThread(function()
    local models = {}
    for modelHash in pairs(TvModelTargets) do
        models[#models + 1] = modelHash
    end

    exports['qb-target']:AddTargetModel(models, {
        options = {
            {
                event = 'tv:client:selectTV',
                icon = 'fas fa-tv',
                label = 'Select TV',
                canInteract = function(entity)
                    local tvKey = GetTvKeyFromEntity(entity)
                    if not tvKey then return false end
                    return true
                end
            }
        },
        distance = 2.5
    })
end)