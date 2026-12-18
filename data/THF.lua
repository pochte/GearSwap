-- THF.lua
-- Weapon-mode option values must stay single-word (spaces/apostrophes break the console
-- status bar display) -- real item names are looked up from the short token instead.
main_weapon_items = {
    Twashtar = "Twashtar",
    Tauret = "Tauret",
    Naegling = "Naegling"
}

off_weapon_items = {
    GletisKnife = "Gleti's Knife",
    Tauret = "Tauret",
    Sandung = "Sandung"
}

ranged_weapon_items = {
    Wingcutter = "Wingcutter"
}

-- Initialization function for this job file.
function get_sets()
    -- Load and initialize the include file.
    include('Sel-Include.lua')
    include('Ullona-shortcuts')
end

-- Job setup.
function job_setup()
    -- Weapon states need real options, otherwise .value is nil.
    state.MainWeapon = M{
        ['description']='Main Weapon',
        'None',
        'Twashtar',
        'Tauret',
        'Naegling'
    }

    state.OffWeapon = M{
        ['description']='Off Weapon',
        'None',
        'GletisKnife',
        'Tauret',
        'Sandung'
    }

    state.RangedWeapon = M{
        ['description']='Ranged Weapon',
        'None',
        'Wingcutter'
    }

    state.Buff['Sneak Attack'] = buffactive['Sneak Attack'] or false
    state.Buff['Trick Attack'] = buffactive['Trick Attack'] or false
    state.Buff['Feint'] = buffactive['Feint'] or false
    state.Buff['Aftermath: Lv.3'] = buffactive['Aftermath: Lv.3'] or false

    -- For th_action_check() below: extends Treasure Hunter credit beyond the standard
    -- ranged-attack/Aeolian-Edge cases.
    info.default_ja_ids = S{35, 204}
    info.default_u_ja_ids = S{201, 202, 203, 205, 207}

    autows = "Rudra's Storm"
    rangedautows = "Last Stand"
    autofood = 'Soy Ramen'

    update_melee_groups()

    init_job_states(
        {
            "Capacity",
            "AutoRuneMode",
            "AutoTrustMode",
            "AutoNukeMode",
            "AutoWSMode",
            "AutoShadowMode",
            "AutoFoodMode",
            "AutoStunMode",
            "AutoDefenseMode"
        },
        {
            "AutoBuffMode",
            "MainWeapon",
            "OffWeapon",
            "RangedWeapon",
            "OffenseMode",
            "WeaponskillMode",
            "IdleMode",
            "Passive",
            "RuneElement",
            "ElementalMode",
            "CastingMode",
            "TreasureMode"
        }
    )
end

 -------------------
-- Nil-safe helpers
 -------------------

-- Returns the real item name for a weapon state, or nil if unset/None/unknown.
function get_weapon_item(mode, items)
    if mode and mode.value and mode.value ~= 'None' then
        return items[mode.value]
    end
    return nil
end

-- True if a state exists and its value equals val.
function mode_is(st, val)
    return st ~= nil and st.value == val
end

-- True if a state exists and its value is something other than 'None'.
function mode_active(st)
    return st ~= nil and st.value ~= nil and st.value ~= 'None'
end

-- True if Treasure Hunter should be worn alongside SATA / weaponskills.
function th_sata_active()
    return mode_is(state.TreasureMode, 'SATA')
        or mode_is(state.TreasureMode, 'Fulltime')
end

-- Layers the selected main/sub/range weapons onto a set and returns it.
function apply_weapon_selection(baseSet)
    local main = get_weapon_item(state.MainWeapon, main_weapon_items)
    if main then
        baseSet = set_combine(baseSet, {main = main})
    end

    local sub = get_weapon_item(state.OffWeapon, off_weapon_items)
    if sub then
        baseSet = set_combine(baseSet, {sub = sub})
    end

    local range = get_weapon_item(state.RangedWeapon, ranged_weapon_items)
    if range then
        baseSet = set_combine(baseSet, {
            range = range,
            ammo = empty
        })
    end

    return baseSet
end

-- Selects fallback melee ammo based on the Bard buff Mambo.
-- This is used only when the selected gear set has no explicit ammo.
-- Wingcutter selection reserves the ranged/ammo slots and disables this fallback.
function get_smart_melee_ammo()
    if mode_active(state.RangedWeapon) then
        return nil
    end

    if buffactive['Mambo'] then
        return 'Coiste Bodhar'
    end

    return 'Crepuscular Pebble'
end

 -------------------
-- Job-specific hooks for standard casting events.
 -------------------

function job_filtered_action(spell, eventArgs)
    if spell.type == 'WeaponSkill' then
        local available_ws =
            S(windower.ffxi.get_abilities().weapon_skills)

        -- WS 112 is Double Thrust, meaning a Spear is equipped.
        if available_ws:contains(32) then
            if spell.english == "Rudra's Storm" then
                windower.chat.input(
                    '/ws "Savage Blade" '..spell.target.raw
                )
                cancel_spell()
                eventArgs.cancel = true
            end
        end
    end
end

function job_pretarget(spell, spellMap, eventArgs)
end

function job_precast(spell, spellMap, eventArgs)
    -- Amnesia -> Ecphoria Ring
    check_ecphoria_for_ja(spell)

    -- SATA -> Assassin's Charge chain
    if spell.type == 'WeaponSkill'
        and mode_is(state.SATAMode, true) then

        local abil_recasts =
            windower.ffxi.get_ability_recasts()

        if not buffactive['Sneak Attack'] then
            local sa_id =
                get_ability_recast_id_by_name('Sneak Attack')

            if sa_id
                and abil_recasts[sa_id] < latency then
                eventArgs.cancel = true
                cancel_spell()

                windower.chat.input(
                    '/ja "Sneak Attack" <me>'
                )

                windower.chat.input:schedule(
                    1,
                    '/ws "'..spell.english..'" '..spell.target.raw
                )
                return
            end
        end

        if not buffactive['Trick Attack'] then
            local ta_id =
                get_ability_recast_id_by_name('Trick Attack')

            if ta_id
                and abil_recasts[ta_id] < latency then
                eventArgs.cancel = true
                cancel_spell()

                windower.chat.input(
                    '/ja "Trick Attack" <me>'
                )

                windower.chat.input:schedule(
                    1,
                    '/ws "'..spell.english..'" '..spell.target.raw
                )
                return
            end
        end
    end

    -- Assassin's Charge before weapon skills.
    if spell.type == 'WeaponSkill'
        and not buffactive["Assassin's Charge"] then

        local abil_recasts =
            windower.ffxi.get_ability_recasts()

        local ac_id =
            get_ability_recast_id_by_name("Assassin's Charge")

        if ac_id
            and abil_recasts[ac_id] < latency then
            eventArgs.cancel = true
            cancel_spell()

            windower.chat.input(
                '/ja "Assassin\'s Charge" <me>'
            )

            windower.chat.input:schedule(
                1,
                '/ws "'..spell.english..'" '..spell.target.raw
            )
            return
        end
    end
end

function job_post_precast(spell, spellMap, eventArgs)
    if spell.type == 'WeaponSkill' then
        if (spell.english == 'Aeolian Edge'
            or spell.english == 'Cyclone')
            and mode_active(state.TreasureMode)
            and sets.TreasureHunter then

            equip(sets.TreasureHunter)
            return
        end

        local WSset =
            standardize_set(
                get_precast_set(spell, spellMap)
            )

        local wsacc = check_ws_acc()

        if WSset.ear1 == "Moonshade Earring"
            or WSset.ear2 == "Moonshade Earring" then

            -- Replace Moonshade Earring if we're at cap TP.
            if get_effective_player_tp(spell, WSset) > 3200 then
                if wsacc:contains('Acc')
                    and not state.Buff['Sneak Attack']
                    and not state.Buff['Trick Attack']
                    and sets.AccMaxTP then

                    equip(
                        sets.AccMaxTP[spell.english]
                        or sets.AccMaxTP
                    )

                elseif sets.MaxTP then
                    equip(
                        sets.MaxTP[spell.english]
                        or sets.MaxTP
                    )
                end
            end
        end

        if mode_is(state.AmbushMode, true)
            and sets.Ambush then

            if state.Buff['Sneak Attack'] == false
                and state.Buff['Trick Attack'] == false then
                equip(sets.Ambush)
            end
        end
    end

    if spell.english == 'Sneak Attack'
        or spell.english == 'Trick Attack'
        or spell.type == 'WeaponSkill' then

        if th_sata_active() and sets.TreasureHunter then
            equip(sets.TreasureHunter)
        end
    end
end

function job_post_midcast(spell, spellMap, eventArgs)
    if mode_active(state.TreasureMode)
        and spell.action_type == 'Ranged Attack'
        and sets.TreasureHunter then

        equip(sets.TreasureHunter)
    end
end

function job_aftercast(spell, spellMap, eventArgs)
    -- Weaponskills wipe SATA/Feint.
    -- Turn those state vars off before default gearing is attempted.
    if spell.type == 'WeaponSkill'
        and not spell.interrupted then

        state.Buff['Sneak Attack'] = false
        state.Buff['Trick Attack'] = false
        state.Buff['Feint'] = false
    end
end

function job_post_aftercast(spell, spellMap, eventArgs)
    -- If Feint is active, put that gear set on top of regular gear.
    check_buff('Feint', eventArgs)
end

 -------------------
-- Job-specific hooks for non-casting events.
 -------------------

function job_buff_change(buff, gain)
    -- Sel-Include.lua handles the user_buff_change dispatch.
    -- Do not call user_buff_change() here or it will fire twice.
    update_melee_groups()

    -- Mambo changes the smart melee ammo. Re-equip so the fallback
    -- changes immediately, unless a selected gear set specifies ammo.
    if buff == 'Mambo' and player then
        handle_equipping_gear(player.status)
    end
end

-- User code that supplements standard library decisions.
function get_custom_wsmode(spell, spellMap, defaut_wsmode)
    local wsmode

    if state.Buff['Sneak Attack'] then
        wsmode = 'SA'
    end

    if state.Buff['Trick Attack'] then
        wsmode = (wsmode or '') .. 'TA'
    end

    return wsmode
end

-- Weapon lock enforcement.
function enforce_weapon_locks()
    local main = get_weapon_item(state.MainWeapon, main_weapon_items)
    if main then
        equip({main = main})
    end

    local sub = get_weapon_item(state.OffWeapon, off_weapon_items)
    if sub then
        equip({sub = sub})
    end

    local range = get_weapon_item(state.RangedWeapon, ranged_weapon_items)
    if range then
        equip({
            range = range,
            ammo = empty
        })
    end
end

-- Called any time we attempt to handle automatic gear equips.
function job_handle_equipping_gear(playerStatus, eventArgs)
    check_buff('Sneak Attack', eventArgs)
    check_buff('Trick Attack', eventArgs)

    -- Re-apply the selected weapon locks LAST.
    enforce_weapon_locks()
end

-- Weapon selection
function job_customize_idle_set(idleSet)
    return apply_weapon_selection(idleSet)
end

-- Modify the default melee set after it was constructed.
function job_customize_melee_set(meleeSet)
    meleeSet = apply_weapon_selection(meleeSet)

    -- Ambush mode.
    if mode_is(state.AmbushMode, true)
        and sets.Ambush then

        meleeSet = set_combine(meleeSet, sets.Ambush)
    end

    -- Full-time Treasure Hunter.
    if mode_is(state.TreasureMode, 'Fulltime')
        and sets.TreasureHunter then

        meleeSet = set_combine(meleeSet, sets.TreasureHunter)
    end

    -- Extra melee modes.
    if mode_is(state.ExtraMeleeMode, 'Suppa') and sets.Suppa then
        meleeSet = set_combine(meleeSet, sets.Suppa)

    elseif mode_is(state.ExtraMeleeMode, 'DWMax') and sets.DWMax then
        meleeSet = set_combine(meleeSet, sets.DWMax)

    elseif mode_is(state.ExtraMeleeMode, 'Parry') and sets.Parry then
        meleeSet = set_combine(meleeSet, sets.Parry)
    end

    -- Explicit ammo in the selected gear set always wins.
    -- Only use the Mambo-sensitive ammo when no set has specified ammo.
    -- Wingcutter selection is excluded because it reserves the ranged/ammo slots.
    if meleeSet.ammo == nil then
        local smart_ammo = get_smart_melee_ammo()

        if smart_ammo then
            meleeSet = set_combine(meleeSet, {
                ammo = smart_ammo
            })
        end
    end

    return meleeSet
end

-- Custom commands
function job_self_command(commandArgs, eventArgs)
end

function job_tick()
    return false
end

-- Called by the 'update' self-command.
function job_update(cmdParams, eventArgs)
    th_update(cmdParams, eventArgs)
    update_melee_groups()
end

-- Function to display the current relevant user state when doing an update.
function display_current_job_state(eventArgs)
    local msg = 'Melee'

    if state.CombatForm.has_value then
        msg = msg .. ' (' .. state.CombatForm.value .. ')'
    end

    msg = msg .. ': '
    msg = msg .. state.OffenseMode.value

    if state.HybridMode.value ~= 'Normal' then
        msg = msg .. '/' .. state.HybridMode.value
    end

    msg = msg .. ', WS: ' .. state.WeaponskillMode.value

    if state.DefenseMode.value ~= 'None' then
        msg = msg .. ', Defense: ' ..
            state[state.DefenseMode.value .. 'DefenseMode'].value
    end

    if state.Kiting.value == true then
        msg = msg .. ', Kiting'
    end

    if state.PCTargetMode.value ~= 'default' then
        msg = msg .. ', Target PC: ' .. state.PCTargetMode.value
    end

    if state.SelectNPCTargets.value == true then
        msg = msg .. ', Target NPCs'
    end

    msg = msg .. ', TH: ' .. tostring(state.TreasureMode.value)

    add_to_chat(122, msg)
    eventArgs.handled = true
end

 -------------------
-- Utility functions specific to this job.
 -------------------

-- State buff checks that will equip buff gear and mark the event as handled.
function check_buff(buff_name, eventArgs)
    if state.Buff[buff_name] then
        equip(
            (sets.buff and sets.buff[buff_name])
            or {}
        )

        if th_sata_active() and sets.TreasureHunter then
            equip(sets.TreasureHunter)
        end

        if eventArgs then
            eventArgs.handled = true
        end
    end
end

function update_melee_groups()
    if player and player.equipment and player.equipment.main then
        classes.CustomMeleeGroups:clear()

        if player.equipment.main == "Vajra"
            and state.Buff['Aftermath: Lv.3'] then

            classes.CustomMeleeGroups:append('AM')
        end
    end
end

-- Treasure Hunter action checks
function th_action_check(category, param)
    if category == 2
        or (category == 3 and param == 30)
        or (category == 6 and info.default_ja_ids:contains(param))
        or (category == 14 and info.default_u_ja_ids:contains(param)) then

        return true
    end
end