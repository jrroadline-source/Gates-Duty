Config = {}

Config.Webhook = "YOUR_WEBHOOK_URL_HERE"

Config.Departments = {
    ['lspd'] = { label = 'Los Santos Police Department', discordRole = 'Your Discord ID' },
    ['bcso'] = { label = 'Blaine County Sheriff\'s Office', discordRole = 'Your Discord ID' },
    ['sast'] = { label = 'San Andreas State Troopers', discordRole = 'Your Discord ID' }
}

Config.Loadout = {
    weapon_carbinerifle = { components = {'component_at_ar_afgrip', 'component_at_ar_flsh', 'component_at_scope_medium'} },
    weapon_combatpistol = { components = {'component_at_pi_flsh'} },
    weapon_flashlight = {},
    weapon_flare = {},
    weapon_fireextinguisher = {},
    weapon_pumpshotgun = { components = {'component_at_ar_flsh'} }
}