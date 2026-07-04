local DutyStatus = {}

local function sendWebhook(name, callsign, jobLabel, status, duration)
    if not Config.Webhook or Config.Webhook == "" then return end
    local description = '**Name:** ' .. name .. '\n**Callsign:** ' .. callsign .. '\n**Department:** ' .. jobLabel .. '\n**Status:** ' .. status
    if duration then
        local hours = math.floor(duration / 3600)
        local minutes = math.floor((duration % 3600) / 60)
        local seconds = duration % 60
        description = description .. '\n**Total Duration:** ' .. string.format("%d hours, %d minutes, %d seconds", hours, minutes, seconds)
    end
    local embed = {{['title'] = 'Duty Activity Log', ['description'] = description, ['color'] = status == 'Clocked In' and 65280 or 16711680, ['footer'] = { ['text'] = os.date('%Y-%m-%d %H:%M:%S') }}}
    PerformHttpRequest(Config.Webhook, function() end, 'POST', json.encode({embeds = embed}), { ['Content-Type'] = 'application/json' })
end

lib.callback.register('gates_scripts:checkDutyStatus', function(source) return DutyStatus[source] ~= nil end)

lib.callback.register('gates_scripts:toggleDuty', function(source, jobKey, name, callsign)
    local src = source
    if DutyStatus[src] then
        local data = DutyStatus[src]
        local duration = os.time() - data.time
        DutyStatus[src] = nil
        sendWebhook(data.name, data.callsign, data.job, 'Clocked Out', duration)
        return true, 'You have signed out of duty.'
    end
    local deptConfig = Config.Departments[jobKey]
    if not deptConfig then return false, 'Invalid department.' end
    local roles = exports['Badger_Discord_API']:GetDiscordRoles(src)
    local hasPerm = false
    if roles then
        for _, role in pairs(roles) do if tostring(role) == tostring(deptConfig.discordRole) then hasPerm = true break end end
    end
    if not hasPerm then return false, 'Insufficient permissions.' end
    DutyStatus[src] = {name = name, callsign = callsign, job = deptConfig.label, time = os.time()}
    sendWebhook(name, callsign, deptConfig.label, 'Clocked In')
    return true, 'Clocked in as ' .. name .. ' (' .. callsign .. ')'
end)

AddEventHandler('playerDropped', function() DutyStatus[source] = nil end)