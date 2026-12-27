--[[
    Ullona-Crafting.lua

    Command-driven crafting and gathering equipment.

    Commands:
        gs c craft cook
        gs c craft wood
        gs c craft fishing
        gs c craft mine
        gs c craft harvest
        gs c craft log
        gs c craft dig
        gs c craft chocobo
        gs c craft rings       -- unlocks/re-locks just ring1 & ring2 while crafting
        gs c craft off         -- unlocks all slots

    Add this file with:
        include('Ullona-Crafting.lua')

    IMPORTANT:
    1. Add the small dispatcher below near the beginning of user_self_command():

        if craft_self_command(cmdParams, eventArgs) then
            return
        end

    2. Optional cleanup in your job Lua's file_unload() when changing jobs:

        if craft_cleanup then
            craft_cleanup()
        end

    Empty placeholder sets intentionally equip nothing. The selected
    set's slots are still locked, so your current equipment stays put
    until you add gear to that set, zone, or use "gs c craft off".
]]

-- Ensure the parent set tables exist.
sets.Crafting = sets.Crafting or {}
sets.Gathering = sets.Gathering or {}

-----------------------------------------------------------------------
-- CRAFTING SETS
-- Add equipment as you acquire it. Unlisted slots are left untouched.
-----------------------------------------------------------------------

-- Alchemy
sets.Crafting.Alchemy = {
    -- main = "",
    -- sub = "",
    -- range = "",
    -- ammo = "",
    -- head = "",
    -- neck = "",
    -- ear1 = "",
    -- ear2 = "",
    -- body = "",
    -- hands = "",
    -- ring1 = "",
    -- ring2 = "",
    -- back = "",
    -- waist = "",
    -- legs = "",
    -- feet = "",
}

-- Bonecraft
sets.Crafting.Bonecraft = {
    -- main = "",
    -- sub = "",
    -- range = "",
    -- ammo = "",
    -- head = "",
    -- neck = "",
    -- ear1 = "",
    -- ear2 = "",
    -- body = "",
    -- hands = "",
    -- ring1 = "",
    -- ring2 = "",
    -- back = "",
    -- waist = "",
    -- legs = "",
    -- feet = "",
}

-- Clothcraft
sets.Crafting.Clothcraft = {
    -- main = "",
    -- sub = "",
    -- range = "",
    -- ammo = "",
    -- head = "",
    -- neck = "",
    -- ear1 = "",
    -- ear2 = "",
    -- body = "",
    -- hands = "",
    -- ring1 = "",
    -- ring2 = "",
    -- back = "",
    -- waist = "",
    -- legs = "",
    -- feet = "",
}

-- Cooking / Culinarian
sets.Crafting.Culinarian = {
    main = "Debahocho +1",
    head = "Chef's Hat",
    neck = "Culinarian's Torque",
    body = "Culinarian's Apron",
    -- sub = "",
    -- range = "",
    -- ammo = "",
    -- ear1 = "",
    -- ear2 = "",
    -- hands = "",
    -- back = "",
    -- waist = "",
    -- legs = "",
    -- feet = "",
    -- Rings are deliberately omitted so you can equip your desired crafter rings before/during crafting.
}

-- Goldsmithing
sets.Crafting.Goldsmithing = {
    -- main = "",
    -- sub = "",
    -- range = "",
    -- ammo = "",
    -- head = "",
    -- neck = "",
    -- ear1 = "",
    -- ear2 = "",
    -- body = "",
    -- hands = "",
    -- ring1 = "",
    -- ring2 = "",
    -- back = "",
    -- waist = "",
    -- legs = "",
    -- feet = "",
}

-- Leathercraft
sets.Crafting.Leathercraft = {
    -- main = "",
    -- sub = "",
    -- range = "",
    -- ammo = "",
    -- head = "",
    -- neck = "",
    -- ear1 = "",
    -- ear2 = "",
    -- body = "",
    -- hands = "",
    -- ring1 = "",
    -- ring2 = "",
    -- back = "",
    -- waist = "",
    -- legs = "",
    -- feet = "",
}

-- Smithing
sets.Crafting.Smithing = {
    -- main = "",
    -- sub = "",
    -- range = "",
    -- ammo = "",
    -- head = "",
    -- neck = "",
    -- ear1 = "",
    -- ear2 = "",
    -- body = "",
    -- hands = "",
    -- ring1 = "",
    -- ring2 = "",
    -- back = "",
    -- waist = "",
    -- legs = "",
    -- feet = "",
}

-- Woodworking
sets.Crafting.Woodworking = {
    hands = "Carpenter's Gloves",
    -- main = "",
    -- sub = "",
    -- range = "",
    -- ammo = "",
    -- head = "",
    -- neck = "",
    -- ear1 = "",
    -- ear2 = "",
    -- body = "",
    -- ring1 = "",
    -- ring2 = "",
    -- back = "",
    -- waist = "",
    -- legs = "",
    -- feet = "",
}

-----------------------------------------------------------------------
-- GATHERING SETS
-----------------------------------------------------------------------

-- Fishing: full set from your original list, with Lu Shang's Fishing Rod.
-- Ring slots are intentionally omitted.
sets.Gathering.Fishing = {
    main = "Lu Shang's Fishing Rod",
    neck = "Fisher's Torque",
    body = "Fisherman's Smock",
    hands = "Fsh. Gloves",
    waist = "Fisherman's Rope",
    legs = "Fisherman's Hose",
    feet = "Waders",
}

sets.Gathering.Mining = {
    -- main = "",
    -- sub = "",
    -- range = "",
    -- ammo = "",
    -- head = "",
    -- neck = "",
    -- ear1 = "",
    -- ear2 = "",
    -- body = "",
    -- hands = "",
    -- ring1 = "",
    -- ring2 = "",
    -- back = "",
    -- waist = "",
    -- legs = "",
    -- feet = "",
}

sets.Gathering.Harvesting = {
    -- main = "",
    -- sub = "",
    -- range = "",
    -- ammo = "",
    -- head = "",
    -- neck = "",
    -- ear1 = "",
    -- ear2 = "",
    -- body = "",
    -- hands = "",
    -- ring1 = "",
    -- ring2 = "",
    -- back = "",
    -- waist = "",
    -- legs = "",
    -- feet = "",
}

sets.Gathering.Logging = {
    -- main = "",
    -- sub = "",
    -- range = "",
    -- ammo = "",
    -- head = "",
    -- neck = "",
    -- ear1 = "",
    -- ear2 = "",
    -- body = "",
    -- hands = "",
    -- ring1 = "",
    -- ring2 = "",
    -- back = "",
    -- waist = "",
    -- legs = "",
    -- feet = "",
}

sets.Gathering.Digging = {
    -- main = "",
    -- sub = "",
    -- range = "",
    -- ammo = "",
    -- head = "",
    -- neck = "",
    -- ear1 = "",
    -- ear2 = "",
    -- body = "",
    -- hands = "",
    -- ring1 = "",
    -- ring2 = "",
    -- back = "",
    -- waist = "",
    -- legs = "",
    -- feet = "",
}

sets.Gathering.Chocobo = {
    -- main = "",
    -- sub = "",
    -- range = "",
    -- ammo = "",
    -- head = "",
    -- neck = "",
    -- ear1 = "",
    -- ear2 = "",
    -- body = "",
    -- hands = "",
    -- ring1 = "",
    -- ring2 = "",
    -- back = "",
    -- waist = "",
    -- legs = "",
    -- feet = "",
}

-----------------------------------------------------------------------
-- COMMAND DISPATCH, RING TOGGLE & AUTO-UNLOCK ON ZONE
-----------------------------------------------------------------------

local craft_lock_slots = {
    'main', 'sub', 'range', 'ammo',
    'head', 'neck', 'ear1', 'ear2',
    'body', 'hands', 'ring1', 'ring2',
    'back', 'waist', 'legs', 'feet',
}

local craft_commands = {
    -- Crafting aliases
    cook         = sets.Crafting.Culinarian,
    cooking      = sets.Crafting.Culinarian,
    culinarian   = sets.Crafting.Culinarian,

    alchemy      = sets.Crafting.Alchemy,
    bone         = sets.Crafting.Bonecraft,
    bonecraft    = sets.Crafting.Bonecraft,
    cloth        = sets.Crafting.Clothcraft,
    clothcraft   = sets.Crafting.Clothcraft,
    gold         = sets.Crafting.Goldsmithing,
    goldsmith    = sets.Crafting.Goldsmithing,
    goldsmithing = sets.Crafting.Goldsmithing,
    leather      = sets.Crafting.Leathercraft,
    leathercraft = sets.Crafting.Leathercraft,
    smith        = sets.Crafting.Smithing,
    smithing     = sets.Crafting.Smithing,
    wood         = sets.Crafting.Woodworking,
    woodworking  = sets.Crafting.Woodworking,

    -- Gathering aliases
    fishing      = sets.Gathering.Fishing,
    fish         = sets.Gathering.Fishing,
    mine         = sets.Gathering.Mining,
    mining       = sets.Gathering.Mining,
    harvest      = sets.Gathering.Harvesting,
    harvesting   = sets.Gathering.Harvesting,
    log          = sets.Gathering.Logging,
    logging      = sets.Gathering.Logging,
    dig          = sets.Gathering.Digging,
    digging      = sets.Gathering.Digging,
    chocobo      = sets.Gathering.Chocobo,
}

local craft_active = false
local rings_unlocked = false
local slot_unpack = unpack or table.unpack
local craft_zone_event_id = nil

local function craft_chat(message)
    if windower and windower.add_to_chat then
        windower.add_to_chat(207, '[Crafting] ' .. message)
    end
end

local function craft_unlock_all(reason_msg)
    if craft_active then
        enable(slot_unpack(craft_lock_slots))
        craft_active = false
        rings_unlocked = false
        if reason_msg then
            craft_chat(reason_msg)
        end
    end
end

function craft_cleanup()
    craft_unlock_all()
    if craft_zone_event_id and windower and windower.unregister_event then
        windower.unregister_event(craft_zone_event_id)
        craft_zone_event_id = nil
    end
end

if windower and windower.register_event then
    craft_zone_event_id = windower.register_event('zone change', function()
        craft_unlock_all('Zoned; equipment slots unlocked.')
    end)
end

function craft_self_command(cmdParams, eventArgs)
    if not cmdParams or string.lower(tostring(cmdParams[1] or '')) ~= 'craft' then
        return false
    end

    local selection = string.lower(tostring(cmdParams[2] or ''))

    if selection == 'off' or selection == 'unlock' or selection == 'normal' then
        enable(slot_unpack(craft_lock_slots))
        craft_active = false
        rings_unlocked = false
        craft_chat('Equipment slots unlocked.')
        return true
    end

    if selection == 'ring' or selection == 'rings' then
        if not craft_active then
            craft_chat('No crafting/gathering set is currently locked.')
            return true
        end

        if rings_unlocked then
            disable('ring1', 'ring2')
            rings_unlocked = false
            craft_chat('Ring slots locked.')
        else
            enable('ring1', 'ring2')
            rings_unlocked = true
            craft_chat('Ring slots unlocked for swapping (run "gs c craft rings" again to lock).')
        end
        return true
    end

    local selected_set = craft_commands[selection]
    if not selected_set then
        craft_chat('Unknown set. Use: craft cook/wood/alchemy/bone/cloth/gold/leather/smith/fishing/mine/harvest/log/dig/chocobo/rings/off')
        return true
    end

    -- Clear any previous crafting/gathering lock before changing sets.
    enable(slot_unpack(craft_lock_slots))

    -- Equip only the slots defined in this set (rings stay whatever you equipped manually).
    equip(selected_set)

    -- Lock every equipment slot, including both rings, until craft off or zoning.
    disable(slot_unpack(craft_lock_slots))
    craft_active = true
    rings_unlocked = false

    craft_chat(selection .. ' set equipped; all slots (including rings) locked until off/zone.')
    return true
end
