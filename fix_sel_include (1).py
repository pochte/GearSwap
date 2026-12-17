#!/usr/bin/env python3
"""
Comprehensive bug & nil-safety patcher for Sel-Include.lua.
Fixes confirmed crashes, typos, and unguarded table lookups in the uploaded include file:

1. `_global.debug_mode` & `tostring(status)` in `equip_gear_by_status` (undefined `_global` and `status`).
2. `state.AutoDefenseMode.value` in `prerender` tick (`state.AutoDefenseMode` is never defined in `init_include`).
3. `if user_target_change then if user_job_target_change(target)` copy-paste bug calling the wrong hook.
4. `if user_pet_change and not not eventArgs.handled then` double-negation logic bug (ran only when already handled!).
5. `sets.precast.RangedAttack` checked inside `get_midcast_set` instead of `sets.midcast.RangedAttack`.
6. `spell.target.name` / `spell.target.type` / `spell.target.id` / `spell.target.distance` accessed without checking `spell.target` first.
7. `player.target.id` in `default_aftercast` accessed without checking `player.target` first.
8. `sets.buff.Doom`, `sets.buff.Sleep`, `sets.Capacity`, `sets.TreasureHunter`, `sets.Kiting`, `sets.passive[...]` equipped without checking existence first.
9. `state.SkipProcWeapons` & non-string `newValue` in `state_change` guarded against nil.
10. `_settings.debug_mode` guarded with `_settings and _settings.debug_mode` in `display_breadcrumbs`.
"""

import shutil
import sys
from pathlib import Path

PATCHES = [
    # 1. _global.debug_mode & undefined `status` in equip_gear_by_status
    (
        "Fix _global.debug_mode nil crash and undefined `status` variable",
        "    if _global.debug_mode then add_to_chat(123,'Debug: Equip gear for status ['..tostring(status)..'], HP='..tostring(player.hp)) end",
        "    if _settings and _settings.debug_mode then add_to_chat(123,'Debug: Equip gear for status ['..tostring(playerStatus)..'], HP='..tostring(player.hp)) end",
    ),
    # 2. Undefined state.AutoDefenseMode in prerender tick
    (
        "Fix nil index on undefined state.AutoDefenseMode in prerender tick",
        "			if state.AutoDefenseMode.value and state.DefenseMode.value ~= 'None' then",
        "			if state.AutoDefenseMode and state.AutoDefenseMode.value and state.DefenseMode and state.DefenseMode.value ~= 'None' then",
    ),
    # 3. Copy-paste bug in target_change calling user_job_target_change twice instead of user_target_change
    (
    "Fix target_change calling user_job_target_change instead of user_target_change",
    "		if user_target_change then\n			if user_job_target_change(target) then return end\n		end",
    "		if user_target_change then\n			if user_target_change(target) then return end\n		end",
),
    # 4. Double negation `not not eventArgs.handled` in pet_change
    (
        "Fix double-negation (`not not eventArgs.handled`) in pet_change",
        "    if user_pet_change and not not eventArgs.handled then",
        "    if user_pet_change and not eventArgs.handled then",
    ),
    # 5. get_midcast_set checking sets.precast.RangedAttack instead of sets.midcast.RangedAttack
   (
    "Fix get_midcast_set checking sets.precast.RangedAttack instead of sets.midcast.RangedAttack",
    "    if spell.action_type == 'Ranged Attack' then\n        cat = (sets.precast.RangedAttack and 'RangedAttack') or 'RA'",
    "    if spell.action_type == 'Ranged Attack' then\n        cat = (sets.midcast.RangedAttack and 'RangedAttack') or 'RA'",
),
    # 6. Guard spell.target in default_pretarget
    (
        "Guard spell.target in default_pretarget",
        "	if spell.english == 'Warp II' and spell.target.name == player.name and state.SelfWarp2Block.value then",
        "	if spell.english == 'Warp II' and spell.target and spell.target.name == player.name and state.SelfWarp2Block.value then",
    ),
    # 7. Guard spell.target and sets in default_post_precast
    (
        "Guard spell.target and optional sets in default_post_precast",
        """				if hachirin_avail and spell.element and spell.element == world.weather_element and world.weather_intensity == 2 then
					equip({waist="Hachirin-no-Obi"})
				elseif orpheus_avail and spell.target.distance < 3 then
					equip({waist="Orpheus's Sash"})
				elseif hachirin_avail and spell.element and spell.element == world.weather_element and spell.element == world.day_element then
					equip({waist="Hachirin-no-Obi"})
				elseif orpheus_avail and spell.target.distance < 8 then
					equip({waist="Orpheus's Sash"})
				elseif hachirin_avail and spell.element and (spell.element == world.weather_element or spell.element == world.day_element) then
					equip({waist="Hachirin-no-Obi"})
				end
			end

			if state.SkillchainMode.value ~= 'Off' and sets.Skillchain then
				equip(sets.Skillchain)
			end
			
			if sets.Reive and buffactive['Reive Mark'] and sets.Reive.neck == "Ygnas's Resolve +1" then
				equip(sets.Reive)
			end
			
			if state.WeaponskillMode.value == 'Proc' and not (sets.precast.WS[spell.english] and sets.precast.WS[spell.english].Proc) and sets.precast.WS.Proc then
				equip(sets.precast.WS.Proc)
			end
			
			if state.Capacity.value == true then
				equip(sets.Capacity)
			end
			
			if state.TreasureMode.value ~= 'None' and not info.tagged_mobs[spell.target.id] and not TH_WS_exceptions:contains(spell.target.name) then
				equip(sets.TreasureHunter)
			end
			
		elif spell.action_type == 'Ability' then
			if spell.type == 'Waltz' then
				if spell.target.type == 'SELF' and sets.Self_Waltz and spell.english:startswith('Curing') then
					equip(sets.Self_Waltz)
				end
			elseif state.TreasureMode.value ~= 'None' and spell.target.type == 'MONSTER' and not info.tagged_mobs[spell.target.id] then
				equip(sets.TreasureHunter)
			end""",
        """				if hachirin_avail and spell.element and spell.element == world.weather_element and world.weather_intensity == 2 then
					equip({waist="Hachirin-no-Obi"})
				elseif orpheus_avail and spell.target and spell.target.distance and spell.target.distance < 3 then
					equip({waist="Orpheus's Sash"})
				elseif hachirin_avail and spell.element and spell.element == world.weather_element and spell.element == world.day_element then
					equip({waist="Hachirin-no-Obi"})
				elseif orpheus_avail and spell.target and spell.target.distance and spell.target.distance < 8 then
					equip({waist="Orpheus's Sash"})
				elseif hachirin_avail and spell.element and (spell.element == world.weather_element or spell.element == world.day_element) then
					equip({waist="Hachirin-no-Obi"})
				end
			end

			if state.SkillchainMode.value ~= 'Off' and sets.Skillchain then
				equip(sets.Skillchain)
			end
			
			if sets.Reive and buffactive['Reive Mark'] and sets.Reive.neck == "Ygnas's Resolve +1" then
				equip(sets.Reive)
			end
			
			if state.WeaponskillMode.value == 'Proc' and not (sets.precast.WS[spell.english] and sets.precast.WS[spell.english].Proc) and sets.precast.WS.Proc then
				equip(sets.precast.WS.Proc)
			end
			
			if state.Capacity.value == true and sets.Capacity then
				equip(sets.Capacity)
			end
			
			if state.TreasureMode and state.TreasureMode.value ~= 'None' and sets.TreasureHunter and spell.target and not info.tagged_mobs[spell.target.id] and not (TH_WS_exceptions and TH_WS_exceptions:contains(spell.target.name)) then
				equip(sets.TreasureHunter)
			end
			
		elif spell.action_type == 'Ability' then
			if spell.type == 'Waltz' then
				if spell.target and spell.target.type == 'SELF' and sets.Self_Waltz and spell.english:startswith('Curing') then
					equip(sets.Self_Waltz)
				end
			elseif state.TreasureMode and state.TreasureMode.value ~= 'None' and sets.TreasureHunter and spell.target and spell.target.type == 'MONSTER' and not info.tagged_mobs[spell.target.id] then
				equip(sets.TreasureHunter)
			end""",
    ),
    # 8. Guard spell.target and sets in default_post_midcast & default_post_pet_midcast
    (
        "Guard spell.target and optional sets in default_post_midcast & default_post_pet_midcast",
        """		if spell.target.type == 'SELF' and spellMap then
			if spellMap:contains('Cure') then
				if curecheat then
					if sets.HPCure then
						equip(sets.HPCure)
					end
					curecheat = false
				elif sets.Self_Healing then
					if sets.Self_Healing.SIRD and state.CastingMode.value:contains('SIRD') and (player.in_combat or being_attacked) and not buffactive['Aquaveil'] then
						equip(sets.Self_Healing.SIRD)
					else
						equip(sets.Self_Healing)
					end
				end
			elif spellMap == 'Refresh' and sets.Self_Refresh then
				equip(sets.Self_Refresh)
			end
		end
		
		if state.Capacity.value == true then
			if set.contains(spell.targets, 'Enemy') then
				if spell.skill == 'Elemental Magic' or spell.skill == 'Blue Magic' or spell.action_type == 'Ranged Attack' then
					equip(sets.Capacity)
				end
			end
		end
		
		if sets.Reive and buffactive['Reive Mark'] and (spell.skill == 'Elemental Magic' or spellMap == 'Cure' or spellMap == 'Curaga') then
			if sets.Reive.neck == "Arciela's Grace +1" then
				equip(sets.Reive)
			end
		end
		
		if state.TreasureMode.value ~= 'None' and spell.target.type == 'MONSTER' and not info.tagged_mobs[spell.target.id] then
			equip(sets.TreasureHunter)
		end
		
		if state.DefenseMode.value ~= 'None' and spell.action_type == 'Magic' and (player.in_combat or being_attacked) then
			if sets.midcast[spell.english] and sets.midcast[spell.english].DT then
				equip(sets.midcast[spell.english].DT)
			elif sets.midcast[spellMap] and sets.midcast[spellMap].DT then
				equip(sets.midcast[spellMap].DT)
			elif sets.midcast[spell.skill] and sets.midcast[spell.skill].DT then
				equip(sets.midcast[spell.skill].DT)
			elif sets.midcast.FastRecast.DT then
				equip(sets.midcast.FastRecast.DT)
			else
				handle_equipping_gear(player.status)
			end

			if spell.target.type == 'SELF' and spellMap and spellMap:contains('Cure') and sets.Self_Healing and sets.Self_Healing.DT then
				equip(sets.Self_Healing.DT)

			end
			
			eventArgs.handled = true
		end
	
	end
	
	if buffactive.doom then
		equip(sets.buff.Doom)
	end
end

function default_post_pet_midcast(spell, spellMap, eventArgs)
	if state.Capacity.value then
		equip(sets.Capacity)
	end

	if buffactive.doom then
		equip(sets.buff.Doom)
	end
end""",
        """		if spell.target and spell.target.type == 'SELF' and spellMap then
			if spellMap:contains('Cure') then
				if curecheat then
					if sets.HPCure then
						equip(sets.HPCure)
					end
					curecheat = false
				elif sets.Self_Healing then
					if sets.Self_Healing.SIRD and state.CastingMode.value:contains('SIRD') and (player.in_combat or being_attacked) and not buffactive['Aquaveil'] then
						equip(sets.Self_Healing.SIRD)
					else
						equip(sets.Self_Healing)
					end
				end
			elif spellMap == 'Refresh' and sets.Self_Refresh then
				equip(sets.Self_Refresh)
			end
		end
		
		if state.Capacity.value == true and sets.Capacity then
			if spell.targets and set.contains(spell.targets, 'Enemy') then
				if spell.skill == 'Elemental Magic' or spell.skill == 'Blue Magic' or spell.action_type == 'Ranged Attack' then
					equip(sets.Capacity)
				end
			end
		end
		
		if sets.Reive and buffactive['Reive Mark'] and (spell.skill == 'Elemental Magic' or spellMap == 'Cure' or spellMap == 'Curaga') then
			if sets.Reive.neck == "Arciela's Grace +1" then
				equip(sets.Reive)
			end
		end
		
		if state.TreasureMode and state.TreasureMode.value ~= 'None' and sets.TreasureHunter and spell.target and spell.target.type == 'MONSTER' and not info.tagged_mobs[spell.target.id] then
			equip(sets.TreasureHunter)
		end
		
		if state.DefenseMode.value ~= 'None' and spell.action_type == 'Magic' and (player.in_combat or being_attacked) then
			if sets.midcast[spell.english] and sets.midcast[spell.english].DT then
				equip(sets.midcast[spell.english].DT)
			elif sets.midcast[spellMap] and sets.midcast[spellMap].DT then
				equip(sets.midcast[spellMap].DT)
			elif sets.midcast[spell.skill] and sets.midcast[spell.skill].DT then
				equip(sets.midcast[spell.skill].DT)
			elif sets.midcast.FastRecast and sets.midcast.FastRecast.DT then
				equip(sets.midcast.FastRecast.DT)
			else
				handle_equipping_gear(player.status)
			end

			if spell.target and spell.target.type == 'SELF' and spellMap and spellMap:contains('Cure') and sets.Self_Healing and sets.Self_Healing.DT then
				equip(sets.Self_Healing.DT)
			end
			
			eventArgs.handled = true
		end
	
	end
	
	if buffactive.doom and sets.buff and sets.buff.Doom then
		equip(sets.buff.Doom)
	end
end

function default_post_pet_midcast(spell, spellMap, eventArgs)
	if state.Capacity.value and sets.Capacity then
		equip(sets.Capacity)
	end

	if buffactive.doom and sets.buff and sets.buff.Doom then
		equip(sets.buff.Doom)
	end
end""",
    ),
    # 9. Guard spell.target, player.target, and spellMap in default_aftercast & aftercast
    (
        "Guard spell.target and player.target in aftercast and default_aftercast",
        """    if state.Buff[spell.english:ucfirst()] ~= nil and spell.target.type == 'SELF' then
        state.Buff[spell.english:ucfirst()] = not spell.interrupted or buffactive[spell.english] or false
    end""",
        """    if state.Buff[spell.english:ucfirst()] ~= nil and spell.target and spell.target.type == 'SELF' then
        state.Buff[spell.english:ucfirst()] = not spell.interrupted or buffactive[spell.english] or false
    end""",
    ),
    (
        "Guard spell.target, player.target, and spellMap in default_aftercast",
        """		if state.TreasureMode.value ~= 'None' and state.DefenseMode.value == 'None' and spell.target.type == 'MONSTER' and not info.tagged_mobs[spell.target.id] then
			info.tagged_mobs[spell.target.id] = os.time()
			if player.target.id == spell.target.id and state.th_gear_is_locked then
				unlock_TH()
			end
		end
		if is_nuke(spell, spellMap) then
			if state.MagicBurstMode.value == 'Single' then state.MagicBurstMode:reset() end
			if state.ElementalWheel.value and (spell.skill == 'Elemental Magic' or spellMap:contains('ElementalNinjutsu')) then""",
        """		if state.TreasureMode and state.TreasureMode.value ~= 'None' and state.DefenseMode.value == 'None' and spell.target and spell.target.type == 'MONSTER' and not info.tagged_mobs[spell.target.id] then
			info.tagged_mobs[spell.target.id] = os.time()
			if player.target and player.target.id == spell.target.id and state.th_gear_is_locked then
				unlock_TH()
			end
		end
		if is_nuke(spell, spellMap) then
			if state.MagicBurstMode.value == 'Single' then state.MagicBurstMode:reset() end
			if state.ElementalWheel.value and (spell.skill == 'Elemental Magic' or (spellMap and spellMap:contains('ElementalNinjutsu'))) then""",
    ),
    # 10. Guard sets.Capacity, sets.buff.Sleep, sets.buff.Doom, sets.passive in get_idle_set / get_melee_set / apply_passive
    (
        "Guard optional sets in get_idle_set",
        """	if state.Capacity.value then 
		idleSet = set_combine(idleSet, sets.Capacity)
	end
	
    idleSet = apply_defense(idleSet)
    idleSet = apply_kiting(idleSet)
	
	if silent_check_disable() and state.DefenseMode.value == 'None' then
		if state.IdleMode.value:contains('MDT') and sets.defense.MDT then
			idleSet = set_combine(idleSet, sets.defense.MDT)
		elseif sets.defense.PDT then
			idleSet = set_combine(idleSet, sets.defense.PDT)
		end
	end
	
	if (buffactive.sleep or buffactive.Lullaby) and (player.main_job == 'SMN' and pet.isvalid) then
		idleSet = set_combine(idleSet, sets.buff.Sleep)
	end
	
    if buffactive.doom then
        idleSet = set_combine(idleSet, sets.buff.Doom)
    end""",
        """	if state.Capacity.value and sets.Capacity then 
		idleSet = set_combine(idleSet, sets.Capacity)
	end
	
    idleSet = apply_defense(idleSet)
    idleSet = apply_kiting(idleSet)
	
	if silent_check_disable() and state.DefenseMode.value == 'None' then
		if state.IdleMode.value:contains('MDT') and sets.defense and sets.defense.MDT then
			idleSet = set_combine(idleSet, sets.defense.MDT)
		elseif sets.defense and sets.defense.PDT then
			idleSet = set_combine(idleSet, sets.defense.PDT)
		end
	end
	
	if (buffactive.sleep or buffactive.Lullaby) and (player.main_job == 'SMN' and pet.isvalid) and sets.buff and sets.buff.Sleep then
		idleSet = set_combine(idleSet, sets.buff.Sleep)
	end
	
    if buffactive.doom and sets.buff and sets.buff.Doom then
        idleSet = set_combine(idleSet, sets.buff.Doom)
    end""",
    ),
    (
        "Guard optional sets in get_melee_set",
        """	if state.Capacity.value == true then 
		meleeSet = set_combine(meleeSet, sets.Capacity)
	end
	
    meleeSet = apply_defense(meleeSet)
    meleeSet = apply_kiting(meleeSet)
	
	if silent_check_disable() and state.DefenseMode.value == 'None' then
		if state.HybridMode.value:contains('MDT') and sets.defense.MDT then
			meleeSet = set_combine(meleeSet, sets.defense.MDT)
		elseif sets.defense.PDT then
			meleeSet = set_combine(meleeSet, sets.defense.PDT)
		end
	end
	
	if buffactive['Reive Mark'] and sets.Reive then
        meleeSet = set_combine(meleeSet, sets.Reive)
    end
	
	if (buffactive.sleep or buffactive.Lullaby) and sets.buff.Sleep then
        meleeSet = set_combine(meleeSet, sets.buff.Sleep)
    end
	
	if buffactive.doom then
        meleeSet = set_combine(meleeSet, sets.buff.Doom)
    end""",
        """	if state.Capacity.value == true and sets.Capacity then 
		meleeSet = set_combine(meleeSet, sets.Capacity)
	end
	
    meleeSet = apply_defense(meleeSet)
    meleeSet = apply_kiting(meleeSet)
	
	if silent_check_disable() and state.DefenseMode.value == 'None' then
		if state.HybridMode.value:contains('MDT') and sets.defense and sets.defense.MDT then
			meleeSet = set_combine(meleeSet, sets.defense.MDT)
		elseif sets.defense and sets.defense.PDT then
			meleeSet = set_combine(meleeSet, sets.defense.PDT)
		end
	end
	
	if buffactive['Reive Mark'] and sets.Reive then
        meleeSet = set_combine(meleeSet, sets.Reive)
    end
	
	if (buffactive.sleep or buffactive.Lullaby) and sets.buff and sets.buff.Sleep then
        meleeSet = set_combine(meleeSet, sets.buff.Sleep)
    end
	
	if buffactive.doom and sets.buff and sets.buff.Doom then
        meleeSet = set_combine(meleeSet, sets.buff.Doom)
    end""",
    ),
    (
        "Guard sets.passive lookup in apply_passive",
        """    if state.Passive.value ~= 'None' then
		baseSet = set_combine(baseSet, sets.passive[state.Passive.value])
	end""",
        """    if state.Passive.value ~= 'None' and sets.passive and sets.passive[state.Passive.value] then
		baseSet = set_combine(baseSet, sets.passive[state.Passive.value])
	end""",
    ),
    # 11. Guard state.SkipProcWeapons & non-string newValue in state_change
    (
        "Guard state.SkipProcWeapons and non-string newValue in state_change",
        """    if stateField == 'Weapons' then
		if state.AutoLockstyle and state.AutoLockstyle.value and newValue ~= oldValue then
			style_lock = true
		end

		if newValue == 'None' or (state.UnlockWeapons and state.UnlockWeapons.value) then
			-- Unlocked: midcast free to swap main/sub.
			enable('main','sub','range','ammo')
		elseif ((newValue:contains('DW') or newValue:contains('Dual')) and not can_dual_wield) or (newValue:contains('Proc') and state.SkipProcWeapons.value) then
			local startindex = state.Weapons.index
			while ((state.Weapons.value:contains('DW') or state.Weapons.value:contains('Dual')) and not can_dual_wield) or (state.SkipProcWeapons.value and state.Weapons.value:contains('Proc')) do
				state.Weapons:cycle()
				if startindex == state.Weapons.index then break end
			end

			if state.Weapons.value == 'None' then
				enable('main','sub','range','ammo')
			elif not (state.ReEquip and state.ReEquip.value) then
				equip_weaponset(state.Weapons.value)
			end
		elif sets.weapons and sets.weapons[newValue] then
			if not (state.ReEquip and state.ReEquip.value) then
				equip_weaponset(newValue)
			end
		else
			-- Missing set: warn and unlock — do NOT hard-reset Weapons (that was the annoying behavior).
			add_to_chat(123, "sets.weapons."..tostring(newValue).." does not exist — slots left unlocked. Add the set in your gear file.")
			enable('main','sub','range','ammo')
		end""",
        """    if stateField == 'Weapons' then
		if state.AutoLockstyle and state.AutoLockstyle.value and newValue ~= oldValue then
			style_lock = true
		end

		local skip_proc = state.SkipProcWeapons and state.SkipProcWeapons.value or false
		local val_str = tostring(newValue or '')

		if val_str == 'None' or (state.UnlockWeapons and state.UnlockWeapons.value) then
			-- Unlocked: midcast free to swap main/sub.
			enable('main','sub','range','ammo')
		elif ((val_str:contains('DW') or val_str:contains('Dual')) and not can_dual_wield) or (val_str:contains('Proc') and skip_proc) then
			local startindex = state.Weapons.index
			while ((state.Weapons.value:contains('DW') or state.Weapons.value:contains('Dual')) and not can_dual_wield) or (skip_proc and state.Weapons.value:contains('Proc')) do
				state.Weapons:cycle()
				if startindex == state.Weapons.index then break end
			end

			if state.Weapons.value == 'None' then
				enable('main','sub','range','ammo')
			elif not (state.ReEquip and state.ReEquip.value) then
				equip_weaponset(state.Weapons.value)
			end
		elif sets.weapons and sets.weapons[val_str] then
			if not (state.ReEquip and state.ReEquip.value) then
				equip_weaponset(val_str)
			end
		else
			-- Missing set: warn and unlock — do NOT hard-reset Weapons (that was the annoying behavior).
			add_to_chat(123, "sets.weapons."..val_str.." does not exist — slots left unlocked. Add the set in your gear file.")
			enable('main','sub','range','ammo')
		end""",
    ),
    # 12. Guard _settings in display_breadcrumbs
    (
        "Guard _settings in display_breadcrumbs",
        "    if not _settings.debug_mode then",
        "    if not (_settings and _settings.debug_mode) then",
    ),
]


def find_target_file() -> Path:
    if len(sys.argv) > 1:
        p = Path(sys.argv[1])
        if p.is_file():
            return p
        raise FileNotFoundError(f"Specified file not found: {p}")

    for c in [Path("Sel-Include.lua"), Path("libs/Sel-Include.lua"), Path("../libs/Sel-Include.lua")]:
        if c.is_file():
            return c

    for lua_file in Path(".").glob("*.lua"):
        try:
            text = lua_file.read_text(encoding="utf-8", errors="ignore")
            if "function init_include()" in text and "equip_gear_by_status" in text:
                return lua_file
        except OSError:
            continue

    raise FileNotFoundError(
        "Could not find Sel-Include.lua in the current directory.\n"
        "Run this script inside your GearSwap libs folder or pass the file path:\n"
        "  python fix_sel_include.py path/to/Sel-Include.lua"
    )


def main() -> None:
    target = find_target_file()
    raw_bytes = target.read_bytes()
    line_ending = "\r\n" if b"\r\n" in raw_bytes else "\n"
    text = raw_bytes.decode("utf-8").replace("\r\n", "\n")

    applied = 0
    already = 0
    missed = []

    for desc, old, new in PATCHES:
        if old in text:
            text = text.replace(old, new, 1)
            applied += 1
            print(f"[APPLIED] {desc}")
        elif new in text:
            already += 1
            print(f"[SKIPPED - ALREADY PATCHED] {desc}")
        else:
            missed.append(desc)
            print(f"[NOT FOUND] {desc}")

    if applied > 0:
        backup = target.with_suffix(target.suffix + ".bak")
        shutil.copy2(target, backup)
        target.write_bytes(text.replace("\n", line_ending).encode("utf-8"))
        print(f"\nBackup saved to: {backup}")
        print(f"Successfully applied {applied} fix(es) to {target}.")
    else:
        print(f"\nNo new changes written ({already} already patched, {len(missed)} unmatched).")


if __name__ == "__main__":
    main()
