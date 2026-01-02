ESX = exports['es_extended']:getSharedObject()

RegisterNetEvent("scoreboard:getData")
AddEventHandler("scoreboard:getData", function()
    local source = source
    local players = {}
    local leoCount, emsCount, mechCount, restCount = 0, 0, 0, 0

    for _, playerId in ipairs(GetPlayers()) do
        local xPlayer = ESX.GetPlayerFromId(playerId)
        if xPlayer then
            local job = xPlayer.job.name
            table.insert(players, {
                id = playerId,
                name = GetPlayerName(playerId),
                job = job
            })
            for i=1, #Config.LEO do
                if job == Config.LEO[i] then
                    leoCount = leoCount + 1
                end
            end
            for i=1, #Config.EMS do
                if job == Config.EMS[i] then
                    emsCount = emsCount + 1
                end
            end
            for i=1, #Config.MECH do
                if job == Config.MECH[i] then
                    mechCount = mechCount + 1
                end
            end
            for i=1, #Config.REST do
                if job == Config.REST[i] then
                    restCount = restCount + 1
                end
            end
               
        end
    end

    TriggerClientEvent("scoreboard:returnData", source, players, {
        LEO = leoCount,
        EMS = emsCount,
        Mechanic = mechCount,
        Restaurant = restCount
    })
end)
AddEventHandler("scoreboard:returnData", function(players, counts)
    SendNuiMessage(json.encode({
        action = "updatePlayers",
        players = players,
        counts = counts
    }))
end)