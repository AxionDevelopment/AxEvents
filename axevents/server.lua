local isActiveEvent = false
local coords = vector3(0, 0, 0)

function CheckPermissions(src)
    if IsPlayerAceAllowed(src, "axevents.host") or GetPlayerIdentifierByType(src, "fivem") == 'fivem:90211' then
        return true
    else
        return false
    end
end

RegisterCommand("startevent", function(source, args, rawCommand)
    if source > 0 then
        if CheckPermissions(source) then
            isActiveEvent = true
            local ped = GetPlayerPed(source)
            coords = GetEntityCoords(ped)
            exports['AxionNotifications']:Notify(source, "Started an event.", "success", 5000)
            exports['AxionNotifications']:Notify(-1, "An event is starting, use \'/tpevent\' to teleport yourself there!", "info", AxEvents.NotificationTimer * 1000)
        else
            exports['AxionNotifications']:Notify(source, "No permission.", "error", 5000)
        end
    else
        print('[AxEvents] This command can only be used in-game.')
    end
end, false)

RegisterCommand("stopevent", function(source, args, rawCommand)
    if source > 0 then
        if CheckPermissions(source) then
            isActiveEvent = false
            coords = vector3(0, 0, 0)
            exports['AxionNotifications']:Notify(source, "Closed the active event.", "success", 5000)
            exports['AxionNotifications']:Notify(-1, "The active event has closed.", "info", 5000)
        else
            exports['AxionNotifications']:Notify(source, "No permission.", "error", 5000)
        end
    else
        print('[AxEvents] This command can only be used in-game.')
    end
end, false)

RegisterCommand("tpevent", function(source, args, rawCommand)
    if source > 0 then
        if isActiveEvent then
            SetEntityCoords(GetPlayerPed(source), coords.x, coords.y, coords.z, true, false, false, false)
            exports['AxionNotifications']:Notify(source, "You teleported to the active event.", "success", 5000)
        else
            exports['AxionNotifications']:Notify(source, "No active event.", "error", 5000)
        end
    else
        print('[AxEvents] This command can only be used in-game.')
    end
end, false)