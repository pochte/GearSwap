-- WAR.lua
--
-- Weapon-mode option values must stay single-word (spaces/apostrophes break the console
-- status bar display) -- real item names are looked up from the short token instead.
main_weapon_items = {
    Chango      = "Chango",
    Conqueror   = "Conqueror",
    Bravura     = "Bravura",
    Ragnarok    = "Ragnarok",
    Naegling    = "Naegling",
    Montante    = "Montante +1",
    ShiningOne  = "Shining One",
    Firangi     = "Firangi",
}

off_weapon_items = {
    UtuGrip       = "Utu Grip",
    AlberStrap    = "Alber Strap",
    Reikiko       = "Reikiko",
    BlurredShield = "Blurred Shield +1",
}

-- Initialization function for this job file.
function get_sets()
    -- Load and initialize the include file.
    include('Sel-Include.lua')
    include('Ullona-shortcuts.lua')
end

-- Setup vars that are user-independent.
function job_setup()
    state.MainWeapon = M{['description'] = 'Main Weapon'}
    state.OffWeapon  = M{['description'] = 'Off Weapon'}

    state.Buff['Brazen Rush']     = buffactive['Brazen Rush'] or false
    state.Buff["Warrior's Charge"] = buffactive["Warrior's Charge"] or false
    state.Buff['Mighty Strikes']  = buffactive['Mighty Strikes'] or false
    state.Buff.Retaliation        = buffactive['Retaliation'] or false
    state.Buff.Restraint           = buffactive['Restraint'] or false
    state.Buff['Aftermath']       = buffactive['Aftermath'] or false
    state.Buff['Aftermath: Lv.3'] = buffactive['Aftermath: Lv.3'] or false
    state.Buff.Hasso              = buffactive.Hasso or false
    state.Buff.Seigan             = buffactive.Seigan or false

    state.Stance = M{['description'] = 'Stance', 'Hasso', 'Seigan', 'None'}

    autows = "Ukko's Fury"
    autofood = 'Soy Ramen'
    lastwarcry = ''

    update_melee_groups()

    init_job_states(
        {
            "Capacity",
            "AutoRuneMode",
            "AutoTrustMode",
            "AutoWSMode",
            "AutoShadowMode",
            "AutoFoodMode",
            "AutoStunMode",
            "AutoDefenseMode",
        },
        {
            "AutoBuffMode",
            "AutoSambaMode",
            "MainWeapon",
            "OffWeapon",
            "OffenseMode",
            "WeaponskillMode",
            "Stance",
            "IdleMode",
            "Passive",
            "RuneElement",
            "TreasureMode",
        }
    )

    -- Weapon choices.
    -- "None" leaves that slot unlocked for normal GearSwap / set behavior.
    state.MainWeapon:options(
        'None',
        'Chango',
        'Conqueror',
        'Bravura',
        'Ragnarok',
        'Naegling',
        'Montante',
        'ShiningOne',
        'Firangi'
    )

    state.OffWeapon:options(
        'None',
        'UtuGrip',
        'AlberStrap',
        'Reikiko',
        'BlurredShield'
    )
end

-- Weapon locking helper.
-- Unlock first, equip selected slots, then lock only non-'None' slots.
function lock_selected_weapons()
    enable('main', 'sub')

    local equip_slots = {}
    if state.MainWeapon.value ~= 'None' then
        local main_weapon = main_weapon_items[state.MainWeapon.value]
        if main_weapon then
            equip_slots.main = main_weapon
        end
    end

    if state.OffWeapon.value ~= 'None' then
        local off_weapon = off_weapon_items[state.OffWeapon.value]
        if off_weapon then
            equip_slots.sub = off_weapon
        end
    end

    if next(equip_slots) ~= nil then
        equip(equip_slots)
    end

    if state.MainWeapon.value ~= 'None' then
        disable('main')
    end
    if state.OffWeapon.value ~= 'None' then
        disable('sub')
    end
end

function job_state_change(stateField, newValue, oldValue)
    if stateField == 'Main Weapon' or stateField == 'MainWeapon' then
        enable('main')
        send_command('wait 0.2; gs c lockselectedweapons')
    elseif stateField == 'Off Weapon' or stateField == 'OffWeapon' then
        enable('sub')
        send_command('wait 0.2; gs c lockselectedweapons')
    elseif stateField == 'Stance' then
        add_to_chat(160, 'Stance: '..tostring(newValue))
    end
end

function job_filtered_action(spell, eventArgs)
    if spell.type == 'WeaponSkill' then
        local available_ws = S(windower.ffxi.get_abilities().weapon_skills)
        if available_ws:contains(48) then
            if spell.english == "Upheaval" then
                windower.chat.input('/ws "Resolution" '..spell.target.raw)
                cancel_spell()
                eventArgs.cancel = true
            elseif spell.english == "Ukko's Fury" then
                send_command('@input /ws "Ground Strike" '..spell.target.raw)
                cancel_spell()
                eventArgs.cancel = true
            end
        end
    end
end

function job_precast(spell, spellMap, eventArgs)
    if spell.type == 'WeaponSkill' and state.AutoBuffMode.value ~= 'Off' then
        local abil_recasts = windower.ffxi.get_ability_recasts()
        if player.tp < 2250 and not buffactive['Blood Rage'] and abil_recasts[2] < latency then
            eventArgs.cancel = true
            windower.chat.input('/ja "Warcry" <me>')
            windower.chat.input:schedule(1, '/ws "'..spell.english..'" '..spell.target.raw..'')
            tickdelay = os.clock() + 1.25
            return
        elseif player.sub_job == 'SAM' and player.tp > 1850 and abil_recasts[140] < latency then
            eventArgs.cancel = true
            windower.chat.input('/ja "Sekkanoki" <me>')
            windower.chat.input:schedule(1, '/ws "'..spell.english..'" '..spell.target.raw..'')
            tickdelay = os.clock() + 1.25
            return
        elseif player.sub_job == 'SAM' and abil_recasts[134] < latency then
            eventArgs.cancel = true
            windower.chat.input('/ja "Meditate" <me>')
            windower.chat.input:schedule(1, '/ws "'..spell.english..'" '..spell.target.raw..'')
            tickdelay = os.clock() + 1.25
            return
        end
    end
end

function job_post_precast(spell, spellMap, eventArgs)
    if spell.type == 'WeaponSkill' then
        local WSset = standardize_set(get_precast_set(spell, spellMap))
        local wsacc = check_ws_acc()

        if (WSset.ear1 == "Moonshade Earring" or WSset.ear2 == "Moonshade Earring") then
            if get_effective_player_tp(spell, WSset) > 3200 then
                if wsacc:contains('Acc') and not buffactive['Sneak Attack'] and sets.AccMaxTP then
                    local AccMaxTPset = standardize_set(sets.AccMaxTP)
                    if (AccMaxTPset.ear1:startswith("Lugra Earring") or AccMaxTPset.ear2:startswith("Lugra Earring")) and not classes.DuskToDawn and sets.AccDayMaxTPWSEars then
                        equip(sets.AccDayMaxTPWSEars[spell.english] or sets.AccDayMaxTPWSEars)
                    else
                        equip(sets.AccMaxTP[spell.english] or sets.AccMaxTP)
                    end
                elseif sets.MaxTP then
                    local MaxTPset = standardize_set(sets.MaxTP)
                    if (MaxTPset.ear1:startswith("Lugra Earring") or MaxTPset.ear2:startswith("Lugra Earring")) and not classes.DuskToDawn and sets.DayMaxTPWSEars then
                        equip(sets.DayMaxTPWSEars[spell.english] or sets.DayMaxTPWSEars)
                    else
                        equip(sets.MaxTP[spell.english] or sets.MaxTP)
                    end
                end
            else
                if wsacc:contains('Acc') and not buffactive['Sneak Attack'] and (WSset.ear1:startswith("Lugra Earring") or WSset.ear2:startswith("Lugra Earring")) and not classes.DuskToDawn and sets.AccDayWSEars then
                    equip(sets.AccDayWSEars[spell.english] or sets.AccDayWSEars)
                elseif (WSset.ear1:startswith("Lugra Earring") or WSset.ear2:startswith("Lugra Earring")) and not classes.DuskToDawn and sets.DayWSEars then
                    equip(sets.DayWSEars[spell.english] or sets.DayWSEars)
                end
            end
        elseif (WSset.ear1:startswith("Lugra Earring") or WSset.ear2:startswith("Lugra Earring")) and not classes.DuskToDawn then
            if wsacc:contains('Acc') and not buffactive['Sneak Attack'] and sets.AccDayWSEars then
                equip(sets.AccDayWSEars[spell.english] or sets.AccDayWSEars)
            elseif sets.DayWSEars then
                equip(sets.DayWSEars[spell.english] or sets.DayWSEars)
            end
        end

        if wsacc:contains('Acc') and not buffactive['Sneak Attack'] then
            if state.Buff.Charge and state.Buff['Mighty Strikes'] and sets.ACCWSMightyCharge then
                equip(sets.ACCWSMightyCharge)
            elseif state.Buff.Charge and sets.ACCWSCharge then
                equip(sets.ACCWSCharge)
            elseif state.Buff['Mighty Strikes'] and sets.ACCWSMighty then
                equip(sets.AccWSMighty)
            end
        else
            if state.Buff.Charge and state.Buff['Mighty Strikes'] and sets.WSMightyCharge then
                equip(sets.WSMightyCharge)
            elseif state.Buff.Charge and sets.WSCharge then
                equip(sets.WSCharge)
            elseif state.Buff['Mighty Strikes'] and sets.WSMighty then
                equip(sets.WSMighty)
            end
        end
    end
end

function job_aftercast(spell, spellMap, eventArgs)
    if not spell.interrupted and spell.english == 'Warcry' then
        lastwarcry = player.name
    end
    send_command('wait 0.1; gs c lockselectedweapons')
end

function job_buff_change(buff, gain)
    if buff == 'Warcry' then
        if gain and windower.ffxi.get_ability_recasts()[2] > 297 then
            lastwarcry = player.name
        else
            lastwarcry = ''
        end
    end
    update_melee_groups()
end

function job_update(cmdParams, eventArgs)
    update_melee_groups()
    if player.sub_job ~= 'SAM' and state.Stance.value ~= "None" then
        state.Stance:set("None")
    end
    send_command('wait 0.1; gs c lockselectedweapons')
end

function job_self_command(commandArgs, eventArgs)
    local cmd = commandArgs[1] and commandArgs[1]:lower()
    if cmd == 'castws' then
        handle_autows(commandArgs)
        eventArgs.handled = true
    elseif cmd == 'lockselectedweapons' then
        lock_selected_weapons()
        eventArgs.handled = true
    elseif cmd == 'weapons' and commandArgs[2] then
        local target_mode = commandArgs[2]
        if main_weapon_items[target_mode] then
            state.MainWeapon:set(target_mode)
            eventArgs.handled = true
        elseif sets.weapons and sets.weapons[target_mode] then
            equip(sets.weapons[target_mode])
            eventArgs.handled = true
        end
    end
end

function job_customize_idle_set(idleSet)
    if state.MainWeapon.value ~= 'None' then
        local weapon = main_weapon_items[state.MainWeapon.value]
        if weapon then
            idleSet = set_combine(idleSet, {main = weapon})
        end
    end
    if state.OffWeapon.value ~= 'None' then
        local off_weapon = off_weapon_items[state.OffWeapon.value]
        if off_weapon then
            idleSet = set_combine(idleSet, {sub = off_weapon})
        end
    end
    return idleSet
end

function job_customize_melee_set(meleeSet)
    if state.MainWeapon.value ~= 'None' then
        local weapon = main_weapon_items[state.MainWeapon.value]
        if weapon then
            meleeSet = set_combine(meleeSet, {main = weapon})
        end
    end
    if state.OffWeapon.value ~= 'None' then
        local off_weapon = off_weapon_items[state.OffWeapon.value]
        if off_weapon then
            meleeSet = set_combine(meleeSet, {sub = off_weapon})
        end
    end
    if not state.OffenseMode.value:contains('Acc') and state.HybridMode.value == 'Normal' and buffactive['Retaliation'] then
        meleeSet = set_combine(meleeSet, sets.buff.Retaliation)
    end
    if not state.OffenseMode.value:contains('Acc') and state.HybridMode.value == 'Normal' and buffactive['Restraint'] then
        meleeSet = set_combine(meleeSet, sets.buff.Restraint)
    end
    return meleeSet
end

function update_melee_groups()
    if player then
        classes.CustomMeleeGroups:clear()
        if data.areas.adoulin:contains(world.area) and buffactive.Ionis then
            classes.CustomMeleeGroups:append('Adoulin')
        end
        if state.Buff['Brazen Rush'] or state.Buff["Warrior's Charge"] then
            classes.CustomMeleeGroups:append('Charge')
        end
        if state.Buff['Mighty Strikes'] then
            classes.CustomMeleeGroups:append('Mighty')
        end
        if (player.equipment.main == "Conqueror" and buffactive['Aftermath: Lv.3'])
            or ((player.equipment.main == "Bravura" or player.equipment.main == "Ragnarok") and state.Buff['Aftermath']) then
            classes.CustomMeleeGroups:append('AM')
        end
    end
end

function job_tick()
    if check_hasso() then return true end
    if check_buff() then return true end
    return false
end

function check_hasso()
    if not (state.Stance.value == 'None' or state.Buff.Hasso or state.Buff.Seigan) and player.sub_job == 'SAM' and player.in_combat then
        local abil_recasts = windower.ffxi.get_ability_recasts()
        if state.Stance.value == 'Hasso' and abil_recasts[138] < latency then
            windower.chat.input('/ja "Hasso" <me>')
            tickdelay = os.clock() + 1.1
            return true
        elseif state.Stance.value == 'Seigan' and abil_recasts[139] < latency then
            windower.chat.input('/ja "Seigan" <me>')
            tickdelay = os.clock() + 1.1
            return true
        end
    end
    return false
end

function check_buff()
    if state.AutoBuffMode.value ~= 'Off' and player.in_combat then
        local abil_recasts = windower.ffxi.get_ability_recasts()
        if not buffactive.Retaliation and abil_recasts[8] < latency then
            windower.chat.input('/ja "Retaliation" <me>')
            tickdelay = os.clock() + 1.1
            return true
        elseif not buffactive.Restraint and abil_recasts[9] < latency then
            windower.chat.input('/ja "Restraint" <me>')
            tickdelay = os.clock() + 1.1
            return true
        elseif not buffactive['Blood Rage'] and abil_recasts[11] < latency then
            windower.chat.input('/ja "Blood Rage" <me>')
            tickdelay = os.clock() + 1.1
            return true
        elseif not buffactive.Berserk and abil_recasts[1] < latency then
            windower.chat.input('/ja "Berserk" <me>')
            tickdelay = os.clock() + 1.1
            return true
        elseif not buffactive.Aggressor and abil_recasts[4] < latency then
            windower.chat.input('/ja "Aggressor" <me>')
            tickdelay = os.clock() + 1.1
            return true
        end
    end
    return false
end

function job_unload()
    enable('main', 'sub')
end
