-- Ullona_Cor_Gear.lua
-- COR gear setup. One item per line.
-- Built to match completed THF/DNC style.
--
-- Inventory assumptions (current):
--   Full Mummu +2
--   Full Meghanada +2
--   Nyame Path B Rank 15
--   Nusku Shield (off-weapon swaps)
--   Commodore's Charm +1 (buy from AH)
--   Malignance set (already in use)
--
-- Future: Ikenga's Attire Set (RNG/COR Odyssey gear)
--   Group unlock normally goes to Rank 20; Rank 30 is full.
--   https://www.bg-wiki.com/ffxi/Ikenga%27s_Attire_Set
--   Strong Snapshot / Store TP / R.Acc / R.Atk / PDL set.
--   Swap targets noted in precast.RA, midcast.RA, WS.Ranged, engaged.
--
-- Current JSE: AF Laksamana +1, Relic Lanun +1, Empyrean Chasseur's +2.
-- Upgrade ranks: 1 = high priority; 2 = worthwhile; 3 = low priority; 4 = skip for now.
-- AF = Laksamana (Laksa.); Relic = Lanun; Empyrean = Chasseur's (Chas.).
-- Camulus's Mantle is the COR JSE cape; Null Shawl is the shared placeholder.
-- Normal engaged combat uses sets.engaged (melee TP). /ra automatically uses
-- sets.precast.RA and sets.midcast.RA, then GearSwap returns to sets.engaged.
-- Weapons are selected by MainWeapon / OffWeapon / RangedWeapon states in COR.lua.

-- =========================================================
-- CENTRAL EQUIPMENT REFERENCES
-- =========================================================

Me = Me or {}

Me.COR = {
    AF = { -- Laksamana (Artifact)
        -- body +3 R2: Rapid Shot/Recycle + ranged-WS damage
        -- legs +3 R1: Snapshot +15 (highest AF priority)
        -- head/feet +3 R3: QD damage (MAB sets usually win)
        -- hands +3 R4: low priority utility
        head  = "Laksa. Tricorne +1",
        body  = "Laksa. Frac +1",
        hands = "Laksa. Gants +1",
        legs  = "Laksa. Trews +1",
        feet  = "Laksa. Bottes +1",
    },

    Rel = { -- Lanun (Relic)
        -- head +3 R1: Phantom Roll +50 / job bonus proc (highest Relic priority)
        -- body +3 R2: Random Deal
        -- hands +3 R2: Fold (extra clear)
        -- legs +3 R2: Snake Eye
        -- feet +3 R2: Wild Card
        head  = "Lanun Tricorne +1",
        body  = "Lanun Frac +1",
        hands = "Lanun Gants +1",
        legs  = "Lanun Trews +1",
        feet  = "Lanun Bottes +1",
    },

    Emp = { -- Chasseur's (Empyrean)
        -- head +3 R1: Blitzer's Roll
        -- body +3 R1: Tactician's Roll (Regain) + Triple Shot body
        -- feet +3 R1: Courser's Roll (Snapshot)
        -- hands +3 R2: Allies' Roll
        -- legs +3 R2: Caster's Roll
        head  = "Chass. Tricorne +2",
        body  = "Chasseur's Frac +2",
        hands = "Chasseur's Gants +2",
        legs  = "Chas. Culottes +2",
        feet  = "Chass. Bottes +2",
        ear   = "Chas. Earring +1",
    },

    -- Ikenga's Attire (Odyssey, RNG/COR) — Rank 20 group unlock, Rank 30 full
    -- https://www.bg-wiki.com/ffxi/Ikenga%27s_Attire_Set
    -- Base (all ranks): R.Acc+40 R.Atk+40 M.Acc+40, Snapshot, Store TP, PDL
    -- Rank 30 path examples (pick per piece):
    --   Hat:      [1] R.Atk+30  [2] MAB+45  [3] R.Acc/M.Acc+15  [4] SB II+5
    --   Vest:     [1] R.Atk+30  [2] TP Bonus+200  [3] R.Acc/M.Acc+15  [4] Crit+5%
    --   Gloves:   [1] R.Atk+30  [2] Subtle Blow+15  [3] R.Acc/M.Acc+15  [4] Recycle+10
    --   Trousers: [1] R.Atk+30  [2] DT-10%  [3] R.Acc/M.Acc+15  [4] STR+5
    --   Clogs:    [1] R.Atk+30  [2] True Shot+10  [3] R.Acc/M.Acc+15  [4] AGI+5
    -- Priority swaps when owned:
    --   Snapshot / precast.RA: Hat, Vest, Gloves, Trousers, Clogs (all have Snapshot)
    --   midcast.RA / ranged TP: full set for STP + R.Acc/R.Atk
    --   Ranged WS: Vest (TP Bonus path), Clogs (True Shot path), Hat/Gloves as needed
    --   Engaged (ranged-heavy): Vest/Trousers for STP; Trousers DT path for hybrid
    Ikenga = {
        head  = "Ikenga's Hat",
        body  = "Ikenga's Vest",
        hands = "Ikenga's Gloves",
        legs  = "Ikenga's Trousers",
        feet  = "Ikenga's Clogs",
    },
}

function user_job_setup()
    state.OffenseMode:options('Normal', 'Acc')
    state.RangedMode:options('Normal', 'Acc')
    state.WeaponskillMode:options('Match', 'Normal', 'Acc', 'Proc')
    state.CastingMode:options('Normal', 'Resistant')
    state.IdleMode:options('Normal', 'PDT', 'Refresh')
    state.HybridMode:options('Normal', 'DT')
    state.PhysicalDefenseMode:options('PDT')
    state.MagicalDefenseMode:options('MDT')
    state.ResistDefenseMode:options('MEVA')
    state.ExtraMeleeMode = M{['description']='Extra Melee Mode', 'None', 'DWMax'}
    state.CompensatorMode:options('Always', '300', '1000', 'Never')

    -- Placeholder ammo. Upgrade targets: Chrono Bullet (RA/physical WS),
    -- Orichalcum Bullet (magical WS), Animikii Bullet (Quick Draw).
    gear.RAbullet = 'Steel Bullet'
    gear.WSbullet = 'Steel Bullet'
    gear.MAbullet = 'Steel Bullet'
    gear.QDbullet = 'Steel Bullet'
    options.ammo_warning_limit = 15

    -- Shared placeholder for all Camulus's Mantle variants.
    gear.cor_jse_back = 'Null Shawl'

    send_command('bind ^` gs c cycle ElementalMode')
    send_command('bind !` gs c elemental quickdraw')
    send_command('bind ^backspace input /ja "Double-up" <me>')
    send_command('bind @backspace input /ja "Snake Eye" <me>')
    send_command('bind !backspace input /ja "Fold" <me>')
    send_command('bind ^@!backspace input /ja "Crooked Cards" <me>')
    send_command('bind ^\\ input /ja "Random Deal" <me>')
    send_command('bind !\\ input /ja "Bolter\'s Roll" <me>')
    send_command('bind ^@!\\ gs c toggle LuzafRing')
    send_command('bind @f7 gs c toggle RngHelper')

    -- Weapon loadouts.
    -- !e  = Savage Blade setup (Naegling + Gleti's)
    -- ^q  = Dagger TP / Aeolian (Tauret + Gleti's)
    -- @q  = Ranged / Compensator + Nusku
    -- !q  = Naegling + Nusku (single-wield melee)
    send_command('bind !e gs c set MainWeapon Naegling;gs c set OffWeapon GletisKnife')
    send_command('bind ^q gs c set MainWeapon Tauret;gs c set OffWeapon GletisKnife')
    send_command('bind @q gs c set MainWeapon Naegling;gs c set OffWeapon NuskuShield;gs c set RangedWeapon Compensator')
    send_command('bind !q gs c set MainWeapon Naegling;gs c set OffWeapon NuskuShield')
    send_command('bind ^a gs c set MainWeapon None;gs c set OffWeapon None;gs c set RangedWeapon None;gs c set WeaponskillMode Match')
    send_command('bind ~f7 gs c cycle RangedWeapon')
    send_command('bind @pause roller roll')

    select_default_macro_book()
end

function user_job_unload()
    send_command('unbind ^`')
    send_command('unbind !`')
    send_command('unbind ^backspace')
    send_command('unbind @backspace')
    send_command('unbind !backspace')
    send_command('unbind ^@!backspace')
    send_command('unbind ^\\')
    send_command('unbind !\\')
    send_command('unbind ^@!\\')
    send_command('unbind @f7')
    send_command('unbind !e')
    send_command('unbind ^q')
    send_command('unbind @q')
    send_command('unbind !q')
    send_command('unbind ^a')
    send_command('unbind ~f7')
    send_command('unbind @pause')
end

function init_gear_sets()

    -- =========================================================
    -- JOB ABILITIES
    -- =========================================================

    sets.precast.JA['Triple Shot'] = {
        body = Me.COR.Emp.body,          -- Chasseur's Frac (Tactician's / Triple Shot)
    }
    sets.precast.JA['Snake Eye'] = {
        legs = Me.COR.Rel.legs,          -- Lanun Trews
    }
    sets.precast.JA['Wild Card'] = {
        feet = Me.COR.Rel.feet,          -- Lanun Bottes
    }
    sets.precast.JA['Random Deal'] = {
        body = Me.COR.Rel.body,          -- Lanun Frac
    }
    sets.precast.FoldDoubleBust = {
        hands = Me.COR.Rel.hands,        -- Lanun Gants
    }

    -- Phantom Roll base (DT while rolling + duration)
    sets.precast.CorsairRoll = {
        head  = Me.COR.Rel.head,         -- Lanun Tricorne (Roll +50) — upgrade to +3 ASAP
        neck  = "Commodore Charm +1",    -- duration + AGI/Acc
        ear1  = "Alabaster Earring",
        ear2  = "Genmei Earring",
        body  = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = "Murky Ring",
        ring2 = "Vertigo Ring",
        back  = gear.cor_jse_back,       -- Camulus's Mantle (Phantom Roll+)
        waist = "Platinum Moogle Belt",
        legs  = "Malignance Tights",
        feet  = "Malignance Boots",
    }
    sets.precast.LuzafRing = {ring2 = "Luzaf's Ring"}

    -- Empy roll-specific enhancements (swap when casting that roll)
    sets.precast.CorsairRoll["Caster's Roll"]  = set_combine(sets.precast.CorsairRoll, {legs = Me.COR.Emp.legs})
    sets.precast.CorsairRoll["Courser's Roll"] = set_combine(sets.precast.CorsairRoll, {feet = Me.COR.Emp.feet})
    sets.precast.CorsairRoll["Blitzer's Roll"] = set_combine(sets.precast.CorsairRoll, {head = Me.COR.Emp.head})
    sets.precast.CorsairRoll["Tactician's Roll"] = set_combine(sets.precast.CorsairRoll, {body = Me.COR.Emp.body})
    sets.precast.CorsairRoll["Allies' Roll"]   = set_combine(sets.precast.CorsairRoll, {hands = Me.COR.Emp.hands})

    -- =========================================================
    -- QUICK DRAW
    -- =========================================================

    -- Magic accuracy base
    sets.precast.CorsairShot = {
        ammo  = gear.QDbullet,
        head  = "Mummu Bonnet +2",
        neck  = "Sanctity Necklace",
        ear1  = "Crep. Earring",
        ear2  = "Hecate's Earring",
        body  = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = "Crepuscular Ring",
        ring2 = "Kishar Ring",
        back  = gear.cor_jse_back,
        waist = "Eschan Stone",
        legs  = "Malignance Tights",
        feet  = "Malignance Boots",
    }
    -- Damage-oriented QD
    sets.precast.CorsairShot.Damage = set_combine(sets.precast.CorsairShot, {
        neck  = "Baetyl Pendant",
        hands = "Leyline Gloves",
        ring1 = "Resonance Ring",
        ring2 = "Locus Ring",
        legs  = "SV Loincloth +1",
    })
    -- Proc / safe QD
    sets.precast.CorsairShot.Proc = {
        ammo  = gear.RAbullet,
        head  = "Nyame Helm",
        neck  = "Null Loop",
        ear1  = "Genmei Earring",
        ear2  = "Alabaster Earring",
        body  = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = "Murky Ring",
        ring2 = "Vertigo Ring",
        back  = gear.cor_jse_back,
        waist = "Platinum Moogle Belt",
        legs  = "Malignance Tights",
        feet  = "Malignance Boots",
    }
    sets.precast.CorsairShot['Light Shot'] = set_combine(sets.precast.CorsairShot, {})
    sets.precast.CorsairShot['Dark Shot']  = set_combine(sets.precast.CorsairShot['Light Shot'], {ring2 = "Archon Ring"})

    -- =========================================================
    -- WALTZ / FAST CAST
    -- =========================================================

    sets.precast.Waltz = {hands = "Slither Gloves +1", feet = "Rawhide Boots"}
    sets.Self_Waltz = {ring1 = "Asklepian Ring"}
    sets.precast.Waltz['Healing Waltz'] = {}

    sets.precast.FC = {
        head  = "Nyame Helm",
        neck  = "Voltsurge Torque",
        ear1  = "Loquac. Earring",
        ear2  = "Magnetic Earring",
        body  = "Malignance Tabard",
        hands = "Leyline Gloves",
        ring1 = "Kishar Ring",
        ring2 = "Lebeche Ring",
        back  = gear.cor_jse_back,
        waist = "Platinum Moogle Belt",
        legs  = "Malignance Tights",
        feet  = "Malignance Boots",
    }
    sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {neck = "Magoraga Beads"})
    sets.precast.FC.Cure     = set_combine(sets.precast.FC, {ear2 = "Mendi. Earring"})

    -- =========================================================
    -- SNAPSHOT (precast.RA)
    -- =========================================================

    sets.precast.RA = {
        ammo  = gear.RAbullet,
        head  = "Meghanada Visor +2",     -- strong Snapshot piece you own
        -- head = Me.COR.Ikenga.head,    -- Ikenga's Hat (Snapshot+6) when owned
        -- head = Me.COR.Emp.head,       -- Chass. Tricorne +3 for Rapid Shot later
        body  = "Malignance Tabard",
        -- body = Me.COR.Ikenga.body,    -- Ikenga's Vest (Snapshot+9) when owned
        -- body = Me.COR.AF.body,        -- Laksa. Frac +3 later (Rapid Shot/Recycle)
        hands = "Nzame Bracers",          -- replace when you get better Snapshot hands
        -- hands = Me.COR.Ikenga.hands,  -- Ikenga's Gloves (Snapshot+7) when owned
        ring1 = "Crepuscular Ring",
        back  = gear.cor_jse_back,        -- Camulus's Mantle (Snapshot+10)
        legs  = "Malignance Tights",
        -- legs = Me.COR.Ikenga.legs,    -- Ikenga's Trousers (Snapshot+8) when owned
        -- legs = Me.COR.AF.legs,        -- Laksa. Trews +3 = Snapshot +15 (R1 upgrade)
        feet  = "Meg. Jam. +2",
        -- feet = Me.COR.Ikenga.feet,    -- Ikenga's Clogs (Snapshot+5) when owned
    }
    sets.precast.RA.Flurry  = set_combine(sets.precast.RA, {})
    sets.precast.RA.Flurry2 = set_combine(sets.precast.RA, {})

    -- =========================================================
    -- WEAPON SKILLS
    -- Nyame Path B Rank 15 is treated as your primary WSD shell.
    -- =========================================================

    sets.precast.WS = {}

    -- Melee physical (Savage Blade, etc.)
    sets.precast.WS.Melee = {
        head  = "Nyame Helm",
        neck  = "Fotia Gorget",
        ear1  = "Moonshade Earring",
        ear2  = "Ishvara Earring",
        body  = "Nyame Mail",
        hands = "Nyame Gauntlets",
        ring1 = "Cornelia's Ring",
        ring2 = "Rufescent Ring",
        back  = gear.cor_jse_back,        -- Camulus's Mantle (STR+20 / WSD+10%)
        waist = "Fotia Belt",
        legs  = "Nyame Flanchard",
        feet  = "Nyame Sollerets",
    }

    -- Ranged physical (Last Stand, etc.)
    sets.precast.WS.Ranged = {
        head  = "Meghanada Visor +2",
        -- head = Me.COR.Ikenga.head,    -- Ikenga's Hat (R.Atk path or MAB path)
        neck  = "Fotia Gorget",
        ear1  = "Moonshade Earring",
        ear2  = "Crep. Earring",
        body  = "Nyame Mail",
        -- body = Me.COR.Ikenga.body,    -- Ikenga's Vest (TP Bonus+200 path is strong)
        hands = "Meg. Gloves +2",         -- strong WSD gloves you own
        -- hands = Me.COR.Ikenga.hands,  -- Ikenga's Gloves when ranked
        ring1 = "Cornelia's Ring",
        ring2 = "Bellona's Ring",
        back  = gear.cor_jse_back,        -- Camulus's Mantle (AGI+20 / WSD+10%)
        waist = "Fotia Belt",
        legs  = "Nyame Flanchard",
        -- legs = Me.COR.Ikenga.legs,    -- Ikenga's Trousers (R.Atk or DT path)
        feet  = "Meg. Jam. +2",
        -- feet = Me.COR.Ikenga.feet,    -- Ikenga's Clogs (True Shot+10 path)
    }

    sets.precast.WS.Melee.Acc = set_combine(sets.precast.WS.Melee, {
        head  = "Meghanada Visor +2",
        neck  = "Null Loop",
        ear2  = "Crep. Earring",
        body  = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring2 = "Mars's Ring",
        waist = "Null Belt",
        legs  = "Malignance Tights",
        feet  = "Malignance Boots",
    })
    sets.precast.WS.Ranged.Acc = set_combine(sets.precast.WS.Ranged, {
        neck  = "Null Loop",
        body  = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring2 = "Crepuscular Ring",
        waist = "Null Belt",
        legs  = "Malignance Tights",
        feet  = "Malignance Boots",
    })
    sets.precast.WS.Acc  = sets.precast.WS.Melee.Acc
    sets.precast.WS.Proc = {
        head  = "Nyame Helm",
        neck  = "Null Loop",
        ear1  = "Genmei Earring",
        ear2  = "Alabaster Earring",
        body  = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = "Murky Ring",
        ring2 = "Vertigo Ring",
        back  = gear.cor_jse_back,
        waist = "Platinum Moogle Belt",
        legs  = "Malignance Tights",
        feet  = "Malignance Boots",
    }

    sets.MaxTP    = {}
    sets.AccMaxTP = {}

    -- =========================================================
    -- MIDCAST
    -- =========================================================

    sets.midcast.FastRecast = set_combine(sets.precast.FC, {})
    sets.midcast.Cure = {
        head  = "Nyame Helm",
        ear1  = "Loquac. Earring",
        ear2  = "Mendi. Earring",
        body  = "Malignance Tabard",
        hands = "Leyline Gloves",
        ring1 = "Janniston Ring",
        ring2 = "Lebeche Ring",
        back  = gear.cor_jse_back,
        waist = "Acerbic Sash +1",
        legs  = "Carmine Cuisses +1",
        feet  = "Malignance Boots",
    }
    sets.Self_Healing   = {ring1 = "Kunaji Ring", ring2 = "Asklepian Ring"}
    sets.Cure_Received  = {ring1 = "Kunaji Ring", ring2 = "Asklepian Ring"}
    sets.Self_Refresh   = {}
    sets.midcast.Utsusemi = sets.midcast.FastRecast

    -- Ranged attack (midcast.RA)
    -- Ikenga full set is a strong STP / R.Acc / R.Atk alternative when ranked.
    sets.midcast.RA = {
        ammo  = gear.RAbullet,
        head  = "Meghanada Visor +2",
        -- head = Me.COR.Ikenga.head,    -- Ikenga's Hat (STP+8)
        neck  = "Null Loop",
        ear1  = "Crep. Earring",
        ear2  = Me.COR.Emp.ear,          -- Chas. Earring +1
        body  = "Malignance Tabard",
        -- body = Me.COR.Ikenga.body,    -- Ikenga's Vest (STP+11)
        -- body = Me.COR.AF.body,        -- Laksa. Frac +3 later
        hands = "Meg. Gloves +2",
        -- hands = Me.COR.Ikenga.hands,  -- Ikenga's Gloves (STP+9)
        ring1 = "Crepuscular Ring",
        ring2 = "Rajas Ring",
        back  = gear.cor_jse_back,        -- Camulus's Mantle (AGI/R.Acc/Store TP)
        waist = "Eschan Stone",
        legs  = "Malignance Tights",
        -- legs = Me.COR.Ikenga.legs,    -- Ikenga's Trousers (STP+10 / DT-10% path)
        feet  = "Meg. Jam. +2",
        -- feet = Me.COR.Ikenga.feet,    -- Ikenga's Clogs (STP+7)
    }
    sets.midcast.RA.Acc = set_combine(sets.midcast.RA, {
        ring2 = "Longshot Ring",
        waist = "Null Belt",
    })

    sets.buff['Triple Shot'] = {
        body = Me.COR.Emp.body,          -- Chasseur's Frac
    }

    -- =========================================================
    -- IDLE / DEFENSE
    -- =========================================================

    sets.DayIdle   = {}
    sets.NightIdle  = {}
    sets.buff.Doom  = set_combine(sets.buff.Doom, {})
    sets.resting    = {}

    sets.idle = {
        head  = "Nyame Helm",
        neck  = "Elite Royal Collar",
        ear1  = "Alabaster Earring",
        ear2  = "Genmei Earring",
        body  = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = "Murky Ring",
        ring2 = "Meghanada Ring",
        back  = "Archon Cape",
        waist = "Null Belt",
        legs  = "Carmine Cuisses +1",
        feet  = "Malignance Boots",
    }
    sets.idle.PDT = {
        head  = "Nyame Helm",
        neck  = "Elite Royal Collar",
        ear1  = "Alabaster Earring",
        ear2  = "Genmei Earring",
        body  = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = "Murky Ring",
        ring2 = "Meghanada Ring",
        back  = "Archon Cape",
        waist = "Null Belt",
        legs  = "Malignance Tights",
        feet  = "Malignance Boots",
    }
    sets.idle.Refresh = set_combine(sets.idle, {})

    sets.defense.PDT = {
        head  = "Nyame Helm",
        neck  = "Null Loop",
        ear1  = "Alabaster Earring",
        ear2  = "Genmei Earring",
        body  = "Nyame Mail",
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = "Meghanada Ring",
        back  = "Archon Cape",
        waist = "Platinum Moogle Belt",
        legs  = "Nyame Flanchard",
        feet  = "Nyame Sollerets",
    }
    sets.defense.MDT = {
        head  = "Nyame Helm",
        neck  = "Null Loop",
        ear1  = "Alabaster Earring",
        ear2  = "Odnowa Earring +1",
        body  = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = "Murky Ring",
        ring2 = "Archon Ring",
        back  = gear.cor_jse_back,
        waist = "Platinum Moogle Belt",
        legs  = "Malignance Tights",
        feet  = "Malignance Boots",
    }
    sets.defense.MEVA = {
        head  = "Nyame Helm",
        neck  = "Null Loop",
        ear1  = "Alabaster Earring",
        ear2  = "Odnowa Earring +1",
        body  = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = "Archon Ring",
        ring2 = "Shadow Ring",
        back  = gear.cor_jse_back,
        waist = "Null Belt",
        legs  = "Malignance Tights",
        feet  = "Malignance Boots",
    }

    sets.Kiting = {legs = "Carmine Cuisses +1", waist = "Platinum Moogle Belt"}
    sets.TreasureHunter = set_combine(sets.TreasureHunter, {})
    sets.DWMax = {feet = "Rawhide Boots"}

    -- =========================================================
    -- ENGAGED
    -- =========================================================

    -- Default: Malignance DT + multi-hit hybrid
    -- Ikenga (esp. Vest/Trousers) is a strong STP option for ranged-heavy TP when owned.
    sets.engaged = {
        head  = "Malignance Chapeau",    -- if you have it; else Nyame Helm
        neck  = "Null Loop",
        ear1  = "Cessance Earring",
        ear2  = "Crep. Earring",
        body  = "Malignance Tabard",
        -- body = Me.COR.Ikenga.body,    -- Ikenga's Vest (STP+11) for ranged TP
        hands = "Malignance Gloves",
        ring1 = "Petrov Ring",
        ring2 = "Rajas Ring",
        back  = gear.cor_jse_back,        -- Camulus's Mantle (DEX/Acc/Store TP)
        waist = "Sailfi Belt +1",
        legs  = "Malignance Tights",
        -- legs = Me.COR.Ikenga.legs,    -- Ikenga's Trousers (STP+10 / DT-10% path)
        feet  = "Malignance Boots",
    }
    -- Aggressive multi-hit alternative (swap head/body/hands/feet to Mummu if you want more damage)
    -- sets.engaged.Mummu = {
    --     head  = "Mummu Bonnet +2",
    --     body  = "Mummu Jacket +2",
    --     hands = "Mummu Wrists +2",
    --     feet  = "Mummu Gamashes +2",
    -- }

    sets.engaged.Acc = set_combine(sets.engaged, {
        neck  = "Null Loop",
        ring2 = "Mars's Ring",
        waist = "Null Belt",
    })
    sets.engaged.DT = set_combine(sets.engaged, {
        neck  = "Null Loop",
        ear1  = "Alabaster Earring",
        ring1 = "Murky Ring",
        waist = "Platinum Moogle Belt",
    })
    sets.engaged.Acc.DT = set_combine(sets.engaged.Acc, {
        ear1  = "Alabaster Earring",
        ring1 = "Murky Ring",
    })

    sets.engaged.DW        = set_combine(sets.engaged, {})
    sets.engaged.DW.Acc    = set_combine(sets.engaged.Acc, {})
    sets.engaged.DW.DT     = set_combine(sets.engaged.DT, {})
    sets.engaged.DW.Acc.DT = set_combine(sets.engaged.Acc.DT, {})
end

function select_default_macro_book()
    set_macro_page(1, 8)
end

function user_job_lockstyle()
    send_command('input /lockstyleset 8')
end
