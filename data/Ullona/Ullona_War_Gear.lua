-- Ullona_War_Gear.lua
-- WAR gear setup built from Ullona (main) + Rainekumo (mule) exports (2026-12-25, v16 - WS Cichol's Mantle active; TP cape fallback)
-- AF / Relic / Empyrean equipment allocated per gear recommendation chart.

-- REM Grind Order for Ullona WAR (2026-12-25):
--   1. Relic (Agoge):  Mask (+3/+4 Warcry/WSD), Calligae (+3/+4 Berserk dur), Lorica/Mufflers/Cuisses
--   2. AF (Pummeler's): Lorica (+3/+4 WSD/Berserk), Cuisses & Calligae (+3/+4 DA/TP), Mask/Mufflers
--   3. Empyrean (Boii): Lorica (+3 Blood Rage), Mufflers (+3 Restraint/WSD), Cuisses (+3 PDL/TP), Calligae (+3 Retaliation), Mask (+3)

-- CENTRALIZED WAR REM GEAR

Me = Me or {}
Me.WAR = Me.WAR or {}

-- PLACEHOLDER REM TABLES (swap to +3/+4 once built; Ambu +2 plugged into active sets below)
Me.WAR.AF = {
    head  = "", -- Placeholder: Pummeler's Mask +3
    body  = "", -- Placeholder: Pummeler's Lorica +3
    hands = "", -- Placeholder: Pummeler's Mufflers +3
    legs  = "", -- Placeholder: Pummeler's Cuisses +3
    feet  = "", -- Placeholder: Pummeler's Calligae +3
}

Me.WAR.Rel = {
    head  = "", -- Placeholder: Agoge Mask +3
    body  = "", -- Placeholder: Agoge Lorica +3
    hands = "", -- Placeholder: Agoge Mufflers +3
    legs  = "", -- Placeholder: Agoge Cuisses +3
    feet  = "", -- Placeholder: Agoge Calligae +3
}

Me.WAR.Emp = {
    head  = "", -- Placeholder: Boii Mask +3 (HQ/Emp target)
    body  = "", -- Placeholder: Boii Lorica +3 (HQ/Emp target)
    hands = "", -- Placeholder: Boii Mufflers +3 (HQ/Emp target)
    legs  = "", -- Placeholder: Boii Cuisses +3 (HQ/Emp target)
    feet  = "", -- Placeholder: Boii Calligae +3 (HQ/Emp target)
    ear   = "Boii Earring +2", -- Confirmed Sortie +2 pull
    back  = "Cichol's Mantle", -- Base WAR JSE cape (placeholder until HQ/augmented rolls)
}

-- Active Ambu +2 filler tables (Sulevia's Mask skipped)
Me.WAR.AmbuFlamma = {
    head  = "Flam. Zucchetto +2",
    body  = "", -- Not in delivered batch
    hands = "", -- Not in delivered batch
    legs  = "", -- Not in delivered batch
    feet  = "Flam. Gambieras +2",
    ring  = "Flamma Ring",
}

Me.WAR.AmbuSulevia = {
    head  = "", -- Skipped
    body  = "", -- Not in delivered batch
    hands = "Sulev. Gauntlets +2",
    legs  = "Sulev. Cuisses +2",
    feet  = "", -- Not in delivered batch
    ring  = "Sulevia's Ring",
}



-- Owned Sakpata's pieces (Odyssey Kalunga Veng 1; legs augmented Rank 1, hands Rank 0)
Me.WAR.Sakpata = {
    hands = "Sakpata's Gauntlets",
    legs  = { name="Sakpata's Cuisses", augments={'Path: A',} },
}

-- Best-fit slot fallbacks (Nyame Path B, Sacro Breastplate, all-jobs accessories)
Me.WAR.Flex = {
    head  = { name="Nyame Helm", augments={'Path: B',} },
    body  = "Sacro Breastplate",
    hands = { name="Nyame Gauntlets", augments={'Path: B',} },
    legs  = { name="Nyame Flanchard", augments={'Path: B',} },
    feet  = { name="Nyame Sollerets", augments={'Path: B',} },
    neck  = "Null Loop",
    waist = { name="Sailfi Belt +1", augments={'Path: A',} },
    back  = "Null Shawl",
    ring1 = { name="Murky Ring", augments={'Path: A',} },
    ring2 = "Cornelia's Ring",
    ammo  = { name="Coiste Bodhar", augments={'Path: A'} },
    feet  = "Hermes' Sandals", -- +12% movement speed (30k AH/budget filler)
}

-- AMBUSCADE +2 WISHLIST (Commented in so you can grab them with your spare Ambu mats)
-- WAR-eligible Ambuscade +2 sets:
--   * Flamma +2 (Haste / Store TP / Multi-Attack / Accuracy) — great early TP & WS filler until Sakpata/REM
--       head  = "Flam. Zucchetto +2",   -- Strong TP/Haste/STP/TA head
--       body  = "Flamma Korazin +2",
--       hands = "Flam. Manopolas +2",
--       legs  = "Flamma Dirs +2",
--       feet  = "Flam. Gambieras +2",   -- Strong TP/DA/STP feet
--       ring  = "Flamma Ring",
--   * Sulevia +2 (DT / Vitality / Double Attack / WS damage) — solid DT/hybrid & Upheaval filler
--       head  = "Sulevia's Mask +2",
--       body  = "Sulevia's Plate. +2",
--       hands = "Sulev. Gauntlets +2",  -- Solid early WSD/DT hands
--       legs  = "Sulev. Cuisses +2",    -- Solid early DA/DT legs
--       feet  = "Sulev. Leggings +2",
--       ring  = "Sulevia's Ring",
-- (Tip: Grab Flam. Zucchetto +2, Flam. Gambieras +2, Sulev. Gauntlets +2, Sulev. Cuisses +2,
--  and Flamma Ring first if you don't have Sakpata yet; Nyame Path B already beats most Ambu WS slots.)

-- WEAPON SKILL ROUTING

ws_by_main_weapon = {
    Naegling    = "Savage Blade",
    LorgMor     = "Judgment",       -- Owned (Ullona)
    Caliburnus  = "Imperator",      -- Owned (Ullona)
    Maxentius   = "Black Halo",     -- Owned (Ullona)
    Chango      = "Upheaval",       -- Wishlist
    ShiningOne  = "Impulse Drive",  -- Wishlist
    Conqueror   = "King's Justice", -- Wishlist
    Bravura     = "Metatron Torment", -- Wishlist
    Ragnarok    = "Resolution",     -- Wishlist
}

ws_by_main_weapon_default = "Savage Blade"
include('smart-ws.lua')

-- JOB SETUP

function user_job_setup()
    state.OffenseMode:options('Normal', 'SomeAcc', 'Acc', 'FullAcc', 'Fodder')
    state.WeaponskillMode:options('Match', 'Normal', 'SomeAcc', 'Acc', 'FullAcc', 'Fodder')
    state.HybridMode:options('Normal')
    state.PhysicalDefenseMode:options('PDT', 'PDTReraise')
    state.MagicalDefenseMode:options('MDT', 'MDTReraise')
    state.ResistDefenseMode:options('MEVA')
    state.IdleMode:options('Normal', 'PDT', 'Refresh', 'Reraise')
    state.ExtraMeleeMode = M{['description'] = 'Extra Melee Mode', 'None'}
    state.Passive = M{['description'] = 'Passive Mode', 'None', 'Twilight'}

    state.MainWeapon:options(
        'None',
        'Naegling',
        'LorgMor',
        'Caliburnus',
        'Maxentius',
        'Daybreak',
        'MalignancePole',
        'Chango',
        'ShiningOne'
    )
    state.OffWeapon:options(
        'None',
        'SacroBulwark',
        'KajaGrip',
        'DemersalDegen',
        'BlurredShield',
        'UtuGrip'
    )

    -- Single-cape budget phase (2026-12-25): WS Cichol's Mantle prioritized; TP falls back to Null Shawl until 2nd cape is bought
    gear.ws_cape = {name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%'}}
    gear.tp_cape = "Null Shawl" -- Fallback until 2nd Cichol's Mantle (DEX/DA) is acquired

    -- Modifier keys: ^ = Ctrl, ! = Alt, @ = Win, ~ = Shift
    send_command('bind ^` input /ja "Hasso" <me>')
    send_command('bind !` input /ja "Seigan" <me>')
    send_command('bind @` gs c cycle SkillchainMode')
    send_command('bind !r gs c weapons Naegling;gs c update')

    select_default_macro_book()
end

function user_job_unload()
    send_command('unbind ^`')
    send_command('unbind !`')
    send_command('unbind @`')
    send_command('unbind !r')
end

function user_job_lockstyle()
    send_command('input /lockstyleset 10')
end

-- GEAR SETS

function init_gear_sets()
    -- Weapons are independently locked through state.MainWeapon / state.OffWeapon.
    -- smart-ws.lua handles gs c castws.

    sets.Enmity = {
        neck="Null Loop",
        ring1="Petrov Ring",
        ring2="Murky Ring",
    }
    sets.Knockback = { back="Philidor mantle" } -- DT -5%, Enmity +5, KB -2
    -- Base WAR JSE back fallback (when not using Cichol's Mantle augments or Philidor mantle): Me.WAR.Emp.back
    sets.passive.Twilight = {head="Twilight Helm", body="Twilight Mail"}

    -- JOB ABILITIES
    sets.precast.JA['Berserk']          = {back=gear.tp_cape}
    sets.precast.JA['Warcry']           = { head=Me.WAR.Rel.head } -- Target: Agoge Mask +3/+4 (Warcry duration/effect)
    sets.precast.JA['Defender']         = { back=Me.WAR.Emp.back }
    sets.precast.JA['Aggressor']        = { body=Me.WAR.Rel.body, head=Me.WAR.AF.head } -- Targets: Agoge Lorica +3, Pummeler's Mask +3/+4
    sets.precast.JA['Mighty Strikes']   = { hands=Me.WAR.Rel.hands } -- Target: Agoge Mufflers +3/+4
    sets.precast.JA["Warrior's Charge"] = { legs=Me.WAR.Rel.legs } -- Target: Agoge Cuisses +3/+4
    sets.precast.JA['Tomahawk']         = { ammo="Thr. Tomahawk", feet=Me.WAR.Rel.feet } -- Target: Agoge Calligae +3/+4
    sets.precast.JA['Retaliation']      = { feet=Me.WAR.Emp.feet ~= "" and Me.WAR.Emp.feet or Me.WAR.AmbuSulevia.feet, hands=Me.WAR.AF.hands } -- Targets: Boii Calligae +3, Pummeler's Mufflers +3/+4
    sets.precast.JA['Restraint']        = { hands=Me.WAR.Emp.hands ~= "" and Me.WAR.Emp.hands or Me.WAR.AmbuFlamma.hands } -- Target: Boii Mufflers +3
    sets.precast.JA['Blood Rage']       = { body=Me.WAR.Emp.body } -- Target: Boii Lorica +3
    sets.precast.JA['Brazen Rush']      = {}
    sets.precast.JA['Provoke']          = set_combine(sets.Enmity, {})

    sets.precast.Waltz = {}
    sets.precast.Waltz['Healing Waltz'] = {}
    sets.precast.Step = {}
    sets.precast.Flourish1 = {}

    -- FAST CAST (Owned Ullona pieces)
    sets.precast.FC = {
        neck="Voltsurge Torque",
        ear1="Loquac. Earring",
        hands={ name="Leyline Gloves", augments={'Accuracy+15','Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+3',}},
        ring1="Lebeche Ring",
        waist="Cornelia's Belt",
    }
    sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {neck="Magoraga Beads"})

    -- MIDCAST
    sets.midcast.FastRecast = set_combine(sets.precast.FC, {
        waist="Fucho-no-Obi",
    })
    sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast, {})
    sets.midcast.Cure = {}

    sets.Self_Healing  = {ring2="Kunaji Ring"}
    sets.Cure_Received = {ring2="Kunaji Ring"}

    -- WEAPONSKILLS (Owned Nyame Path B + Ullona all-jobs accessories)
    -- Owned/found (Rainekumo/storage): Knobkierrie (ammo) | Remaining: Warrior's Bead Necklace +2 (later)
    -- Ambu +2 WS filler options (Nyame Path B already beats most of these):
    --   hands = "Sulevia's Gauntlets", (NQ delivered)
    --   legs  = "Sulevia's Cuisses", (NQ delivered)
    sets.precast.WS = {
        ammo="Knobkierrie", -- Found on Rainekumo/storage
        head={ name="Nyame Helm", augments={'Path: B',}},
        neck="Fotia Gorget",
        ear1={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
        ear2=Me.WAR.Emp.ear,
        body="Nyame Mail",
        hands={ name="Nyame Gauntlets", augments={'Path: B',}},
        ring1="Cornelia's Ring",
        ring2="Rufescent Ring",
        back=gear.ws_cape,
        waist={ name="Sailfi Belt +1", augments={'Path: A',}},
        legs={ name="Nyame Flanchard", augments={'Path: B',}},
        feet={ name="Nyame Sollerets", augments={'Path: B',}},
    }

    sets.precast.WS.SomeAcc = set_combine(sets.precast.WS, {
        ear2="Ishvara Earring",
        ring2="Crepuscular Ring",
    })
    sets.precast.WS.Acc = set_combine(sets.precast.WS.SomeAcc, {
        neck="Null Loop",
        waist="Fotia Belt",
    })
    sets.precast.WS.FullAcc = set_combine(sets.precast.WS.Acc, {
        back="Null Shawl",
        waist="Null Belt",
    })
    sets.precast.WS.Fodder = set_combine(sets.precast.WS, {})

    for _, ws_name in ipairs({
        'Savage Blade',
        'Judgment',
        'Black Halo',
        'Imperator',
        'Upheaval',
        'Resolution',
        'Impulse Drive',
        "Ukko's Fury",
        "King's Justice",
    }) do
        sets.precast.WS[ws_name]          = set_combine(sets.precast.WS, {})
        sets.precast.WS[ws_name].SomeAcc  = set_combine(sets.precast.WS.SomeAcc, {})
        sets.precast.WS[ws_name].Acc      = set_combine(sets.precast.WS.Acc, {})
        sets.precast.WS[ws_name].FullAcc  = set_combine(sets.precast.WS.FullAcc, {})
        sets.precast.WS[ws_name].Fodder   = set_combine(sets.precast.WS.Fodder, {})
    end

    -- Replace Moonshade at >3000 TP
    sets.MaxTP            = {ear1="Ishvara Earring", ear2=Me.WAR.Emp.ear}
    sets.AccMaxTP         = {ear1="Cessance Earring", ear2=Me.WAR.Emp.ear}
    sets.AccDayMaxTPWSEars = sets.AccMaxTP
    sets.DayMaxTPWSEars   = sets.MaxTP
    sets.AccDayWSEars     = {ear1="Cessance Earring", ear2={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}}}
    sets.DayWSEars        = {ear1="Ishvara Earring", ear2={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}}}

    sets.AccWSMightyCharge = {}
    sets.AccWSCharge       = {}
    sets.WSMightyCharge    = {}
    sets.WSCharge          = {}
    sets.WSMighty          = {}

    -- RESTING / IDLE / DEFENSE (Owned Nyame Path B + Ullona DT accessories)
    sets.resting = {}


    -- Sacro Breastplate (Odin HTBF) integration:
    --   * Idle / PDT / MDT: strong physical stats + MDB +12 (verify DT cap in-game)
    --   * WS / Acc: high STR/ATK/ACC alternative or upgrade over Nyame Mail
    sets.idle = {
        ammo="Crepuscular Pebble",
        head={ name="Nyame Helm", augments={'Path: B',}},
        neck="Null Loop",
        ear1="Odnowa Earring +1",
        ear2={ name="Alabaster Earring", augments={'Path: A',}},
        body="Sacro Breastplate",
        hands={ name="Nyame Gauntlets", augments={'Path: B',}},
        ring1={ name="Murky Ring", augments={'Path: A',}},
        ring2="Sheltered Ring",
        back="Null Shawl",
        waist="Null Belt",
        legs={ name="Nyame Flanchard", augments={'Path: B',}},
        feet={ name="Nyame Sollerets", augments={'Path: B',}},
    }
    sets.idle.PDT     = set_combine(sets.idle, {waist="Plat. Mog. Belt"})
    sets.idle.Refresh = set_combine(sets.idle, {waist="Fucho-no-Obi"})
    sets.idle.Weak    = set_combine(sets.idle, {head="Twilight Helm", body="Twilight Mail"})
    sets.idle.Reraise = set_combine(sets.idle, {head="Twilight Helm", body="Twilight Mail"})
    -- Optional town/roam override if you want Hermes' Sandals in idle too:
    -- sets.idle = set_combine(sets.idle, { feet=Me.WAR.Flex.feet })

    sets.defense.PDT = set_combine(sets.idle.PDT, {
        head=Me.WAR.AmbuSulevia.head,
        body=Me.WAR.AmbuSulevia.body,
        hands=Me.WAR.Sakpata.hands, -- Rank 0
        legs=Me.WAR.Sakpata.legs, -- Rank 1 RP
        feet=Me.WAR.AmbuSulevia.feet,
        ring2=Me.WAR.AmbuSulevia.ring,
        ear1="Genmei Earring",
        back="Archon Cape",
    })
    sets.defense.PDTReraise = set_combine(sets.defense.PDT, {head="Twilight Helm", body="Twilight Mail"})
    sets.defense.MDT = set_combine(sets.idle, {
        ear1="Odnowa Earring +1",
        ring1="Shadow Ring",
        ring2=Me.WAR.Flex.ring1,
        back=Me.WAR.Flex.back,
    })
    sets.defense.MDTReraise = set_combine(sets.defense.MDT, {head="Twilight Helm", body="Twilight Mail"})
    sets.defense.MEVA = sets.defense.MDT

    sets.Kiting = { feet=Me.WAR.Flex.feet } -- +12% movement speed while moving
    sets.Reraise = {head="Twilight Helm", body="Twilight Mail"}
    sets.buff.Doom = set_combine(sets.buff.Doom, {})
    sets.buff.Sleep = {}

    -- ENGAGED (Owned Coiste Bodhar Path A, Nyame Path B, Boii Earring +2, Sailfi Belt +1 Path A)
    -- Recommended upgrades to acquire: Sakpata's set (TP/DT), Niqmaddu Ring, Telos/Schere Earring, Blurred Shield +1, Utu Grip
    -- Ambu +2 filler options while building Sakpata/REM:
    --   head  = "Flam. Zucchetto +2",
    --   feet  = "Flam. Gambieras +2",
    --   hands = "Sulev. Gauntlets +2",
    --   legs  = "Sulev. Cuisses +2",
    --   ring1 = "Flamma Ring",
    sets.engaged = {
        ammo={ name="Coiste Bodhar", augments={'Path: A',}},
        head=Me.WAR.AmbuFlamma.head,
        neck="Null Loop",
        ear1={ name="Schere Earring", augments={'Path: A',} }, -- Rank 20
        ear2=Me.WAR.Emp.ear,
        body=Me.WAR.AmbuFlamma.body,
        hands=Me.WAR.AmbuFlamma.hands,
        ring1=Me.WAR.AmbuFlamma.ring,
        ring2="Rajas Ring",
        back=gear.tp_cape,
        waist={ name="Sailfi Belt +1", augments={'Path: A',}},
        legs=Me.WAR.AmbuSulevia.legs,
        feet=Me.WAR.AmbuFlamma.feet,
    }
    sets.engaged.SomeAcc = set_combine(sets.engaged, {
        ammo="Ginsen",
        ring2="Crepuscular Ring",
    })
    sets.engaged.Acc = set_combine(sets.engaged.SomeAcc, {
        body="Sacro Breastplate",
        ring1="Mars's Ring",
        waist="Cornelia's Belt",
        -- grip="Bloodrain strap", -- optional STP/Acc fallback for 2H grip swaps
    })
    sets.engaged.FullAcc = set_combine(sets.engaged.Acc, {
        back="Null Shawl",
        waist="Null Belt",
    })
    sets.engaged.Fodder = set_combine(sets.engaged, {
        body = Me.WAR.Flex.body,
        ring2 = Me.WAR.Flex.ring1,
    })

    -- EXTRA SPECIAL SETS
    sets.buff.Retaliation = {}
    sets.buff.Restraint    = {}
    sets.TreasureHunter  = {ammo="Per. Lucky Egg", waist="Chaac Belt"}

    -- Delivered inventory notes (2026-12-25):
    --   Owned/delivered: Zantetsuken (lockstyle), Bloodrain Strap, Flam. Zucchetto +2, Sacro Breastplate,
    --                    Sulev. Gauntlets +2, Sulev. Cuisses +2, Flam. Gambieras +2, Boii Earring +2, Lugra Earring +1,
    --                    Flamma Ring, Sulevia's Ring, Coiste Bodhar Path A (Sulevia's Mask skipped)
    -- Owned/upgraded (2026-12-25): Schere Earring (Type A, Rank 20), Sakpata's Gauntlets (R0), Sakpata's Cuisses (R1), Knobkierrie (Rainekumo/storage)
    -- Odyssey wishlist remaining: Beithir Ring, Ikenga's Axe, Bunzi's Chopper, remaining Sakpata's pieces
    --   Not delivered (cleared/commented): Flamma +2/Sulevia +2 upgrades, Flamma/Sulevia rings, Adapa shield,
    --                                      Philidor mantle, Hermes' Sandals, 2nd Cichol's Mantle (TP/DA pending)

    -- Weapon sets
    sets.weapons.Naegling       = {main="Naegling", sub="Sacro Bulwark"}
    sets.weapons.LorgMor        = {main="Lorg Mor", sub="Sacro Bulwark"}
    sets.weapons.Caliburnus     = {main="Caliburnus", sub="Sacro Bulwark"}
    sets.weapons.Maxentius      = {main="Maxentius", sub="Sacro Bulwark"}
    sets.weapons.Daybreak       = {main="Daybreak", sub="Sacro Bulwark"}
    sets.weapons.MalignancePole = {main="Malignance Pole", sub="Kaja Grip"}
    sets.weapons.Chango         = {main="Chango", sub="Utu Grip"}       -- Wishlist
    sets.weapons.ShiningOne     = {main="Shining One", sub="Utu Grip"}  -- Wishlist
    -- sets.weapons.Instigator  = {main="Instigator", sub="Kaja Grip"}      -- Interim GA / buff-duration placeholder
    -- sets.weapons.BunzisChopper = {main="Bunzi's Chopper", sub="Utu Grip"}  -- Odyssey GA wishlist
end

function select_default_macro_book()
    if player.sub_job == 'SAM' then
        set_macro_page(3, 10)
    elseif player.sub_job == 'DNC' then
        set_macro_page(4, 10)
    elseif player.sub_job == 'THF' then
        set_macro_page(1, 10)
    else
        set_macro_page(1, 10)
    end
end
