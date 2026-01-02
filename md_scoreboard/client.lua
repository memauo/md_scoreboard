local scoreVisible = false

RegisterCommand("scoreboard:show", function()
    scoreVisible = not scoreVisible
    if scoreVisible then
        SendNuiMessage(json.encode({action="show"}))
        TriggerServerEvent("scoreboard:getData")
    else
        SendNuiMessage(json.encode({action="hide"}))
    end
end, false)

RegisterKeyMapping("scoreboard:show", "Toggle Scoreboard", "keyboard", Config.Keybind)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        if IsControlJustPressed(0, 172) then
            SendNuiMessage(json.encode({action="up"}))
        end
        if IsControlJustPressed(0, 173) then
            SendNuiMessage(json.encode({action="down"}))
        end
    end
end)

RegisterNetEvent("scoreboard:returnData")
AddEventHandler("scoreboard:returnData", function(players, counts)
    SendNuiMessage(json.encode({
        action = "updatePlayers",
        players = players,
        counts = counts
    }))
end)
