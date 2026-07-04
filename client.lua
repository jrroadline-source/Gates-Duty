local function equipLoadout()
    local ped = PlayerPedId()
    RemoveAllPedWeapons(ped, true)
    for weapon, data in pairs(Config.Loadout) do
        local hash = GetHashKey(weapon)
        GiveWeaponToPed(ped, hash, 100, false, false)
        if data.components then
            for _, component in pairs(data.components) do
                GiveWeaponComponentToPed(ped, hash, GetHashKey(component))
            end
        end
    end
end

local function openDutyModal()
    local isOnDuty = lib.callback.await('gates_scripts:checkDutyStatus', false)
    if isOnDuty then
        local alert = lib.alertDialog({header = 'Duty System', content = 'You are currently on duty. Do you want to sign out?', centered = true, cancel = true})
        if alert == 'confirm' then
            local success, message = lib.callback.await('gates_scripts:toggleDuty', false, nil)
            lib.notify({title = 'Duty System', description = message, type = success and 'inform' or 'error'})
        end
        return
    end

    local deptOptions = {}
    for key, data in pairs(Config.Departments) do
        table.insert(deptOptions, {value = key, label = data.label})
    end

    local deptInput = lib.inputDialog('Department Portal', {{type = 'select', label = 'Select A Department', options = deptOptions, required = true}})
    if not deptInput then return end
    local jobKey = deptInput[1]

    local infoInput = lib.inputDialog(Config.Departments[jobKey].label .. ' Information', {
        {type = 'input', label = 'Your Name', description = 'Example: J. Doe', icon = 'user', required = true},
        {type = 'input', label = 'Callsign', description = 'Example: 2A-10', icon = 'hashtag', required = true}
    })

    if not infoInput then return end

    local success, message = lib.callback.await('gates_scripts:toggleDuty', false, jobKey, infoInput[1], infoInput[2])
    if success then
        lib.notify({title = 'Duty System', description = message, type = 'success'})
        local equip = lib.alertDialog({header = 'Loadout', content = 'Equip your duty loadout?', centered = true, cancel = true})
        if equip == 'confirm' then
            equipLoadout()
            lib.notify({title = 'Duty System', description = 'Loadout equipped.', type = 'success'})
        end
    else
        lib.notify({title = 'Duty System', description = message, type = 'error'})
    end
end

RegisterCommand('duty', function() openDutyModal() end, false)