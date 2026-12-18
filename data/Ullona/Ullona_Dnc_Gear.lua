
-- Ullona_Dnc_Gear.lua
-- Built from Ullona_Thf_Gear.lua inventory + Malignance Chapeau + DNC AF+3 (Maxixi +3)
-- + DNC Relic +1 (Horos +1) + DNC Empyrean +2 (Maculele +2; waiting on Starstones for +3).

-- =========================================================
-- CENTRAL EQUIPMENT REFERENCES
-- =========================================================

Me = Me or {}

Me.DNC = {
    AF = { -- Maxixi (Artifact)
        head = "Maxixi Tiara +3",
        body = "Maxixi Casaque +3",
        hands = "Maxixi Bangles +3",
        legs = "Maxixi Tights +3",
        feet = "Maxixi Toe Shoes +3",
    },

    Rel = { -- Horos (Relic)
        head = "Horos Tiara +1",
        body = "Horos Casaque +1",
        hands = "Horos Bangles +1",
        legs = "Horos Tights +1",
        feet = "Horos Toe Shoes +1",
    },

    Emp = { -- Maculele (Empyrean)
        head = "Maculele Tiara +1",
        body = "Maculele Casaque +1",
        hands = "Maculele Bangles +1",
        legs = "Maculele Tights +1",
        feet = "Maculele Toe Shoes +1",
        ear = "Maculele Earring +1"
    },
}

function user_job_setup()
    state.OffenseMode:options('Normal', 'SomeAcc', 'Acc', 'FullAcc', 'Fodder')
    state.HybridMode:options('Normal', 'DT')
    state.WeaponskillMode:options('Match', 'Normal', 'SomeAcc', 'Acc', 'FullAcc', 'Fodder', 'Proc')
    state.IdleMode:options('Normal', 'Sphere')
    state.PhysicalDefenseMode:options('PDT')
    state.MagicalDefenseMode:options('MDT')
    state.ResistDefenseMode:options('MEVA')
    state.Weapons:options('None', 'DaggerTP', 'Savage')

    state.ExtraMeleeMode = M{
        ['description'] = 'Extra Melee Mode',
        'None',
        'DWMax'
    }

    gear.stp_jse_back = {
        name="Senuna's Mantle",
        augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10',}
    }

    gear.wsd_jse_back = {
        name="Senuna's Mantle",
        augments={'DEX+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}
    }

    -- Additional local binds
    send_command('bind @` gs c step')
    send_command('bind ^!@` gs c toggle usealtstep')
    send_command('bind ^@` gs c cycle mainstep')
    send_command('bind !@` gs c cycle altstep')
    send_command('bind ^` input /ja "Saber Dance" <me>')
    send_command('bind !` input /ja "Fan Dance" <me>')
    send_command('bind ^\\\\ input /ja "Chocobo Jig II" <me>')
    send_command('bind !\\\\ input /ja "Spectral Jig" <me>')
    send_command('bind !backspace input /ja "Reverse Flourish" <me>')
    send_command('bind ^backspace input /ja "No Foot Rise" <me>')
    send_command('bind %~` gs c cycle SkillchainMode')
    send_command('bind ^a gs c cycle mainstep')
    send_command('bind !a gs c toggle usealtstep')

    select_default_macro_book()
end

function user_job_unload()
    send_command('unbind @`')
    send_command('unbind ^!@`')
    send_command('unbind ^@`')
    send_command('unbind !@`')
    send_command('unbind ^`')
    send_command('unbind !`')
    send_command('unbind ^\\\\')
    send_command('unbind !\\\\')
    send_command('unbind !backspace')
    send_command('unbind ^backspace')
    send_command('unbind %~`')
    send_command('unbind ^a')
    send_command('unbind !a')
end

function init_gear_sets()

    -- SPECIAL SETS

    sets.TreasureHunter = {
        waist="Chaac Belt",
        ammo="Perfect Lucky Egg"
    }

    sets.Kiting = {
        waist="Platinum Moogle Belt",
        feet="Tandava Crackows"
    }

    sets.buff.Doom = set_combine(sets.buff.Doom, {})
    sets.buff.Sleep = {}

    -- Extra Melee sets
    sets.DWMax = {
        waist="Patentia Sash",
        feet="Rawhide Boots"
    }

    -- Weapons sets (adjust main/sub to match your active daggers/swords)
    sets.weapons.None = {}
    sets.weapons.DaggerTP = {
        main="Tauret",
        sub="Gleti's Knife"
    }
    sets.weapons.Savage = {
        main="Naegling",
        sub="Gleti's Knife"
    }

    -- JOB ABILITIES & FLOURISHES / STEPS / WALTZ / JIGS / SAMBAS

    sets.precast.JA['No Foot Rise'] = {
        body=Me.DNC.Rel.body
    }

    sets.precast.JA['Trance'] = {
        head=Me.DNC.Rel.head
    }

    sets.precast.Waltz = {
        ammo="Yamarang",
        head=Me.DNC.Rel.head,
        body=Me.DNC.AF.body,
        hands="Slither Gloves +1",
        ring1="Asklepian Ring",
        feet=Me.DNC.AF.feet
    }

    sets.Self_Waltz = set_combine(sets.precast.Waltz, {
        head="Mummu Bonnet +2",
        ring1="Asklepian Ring"
    })

    sets.precast.Waltz['Healing Waltz'] = set_combine(sets.precast.Waltz, {})

    sets.precast.Samba = {
        head=Me.DNC.AF.head,
        back=gear.stp_jse_back
    }

    sets.precast.Jig = {
        legs=Me.DNC.Rel.legs,
        feet=Me.DNC.AF.feet
    }

    sets.precast.Step = {
        ammo="Yamarang",
        head=Me.DNC.AF.head,
        neck="Null Loop",
        ear1="Sherida Earring",
        ear2="Cessance Earring",
        body="Mummu Jacket +2",
        hands=Me.DNC.AF.hands,
        ring1="Mars's Ring",
        ring2="Meghanada Ring",
        back=gear.stp_jse_back,
        waist="Null Belt",
        legs=Me.DNC.AF.legs,
        feet=Me.DNC.AF.feet
    }

    sets.Enmity = {
        head=Me.DNC.Emp.head,
        neck="Unmoving Collar +1",
        ear2="Odnowa Earring +1",
        body=Me.DNC.Emp.body,
        hands=Me.DNC.Emp.hands,
        ring1="Petrov Ring",
        ring2="Murky Ring",
        waist="Platinum Moogle Belt",
        legs=Me.DNC.Emp.legs,
        feet=Me.DNC.Emp.feet
    }

    sets.precast.JA.Provoke = set_combine(sets.Enmity, sets.TreasureHunter)

    sets.precast.Flourish1 = {}

    sets.precast.Flourish1['Violent Flourish'] = set_combine(sets.precast.Step, {
        body=Me.DNC.Emp.body,
        hands=Me.DNC.Emp.hands
    })

    sets.precast.Flourish1['Animated Flourish'] = set_combine(sets.Enmity, sets.TreasureHunter)

    sets.precast.Flourish1['Desperate Flourish'] = set_combine(sets.precast.Step, {})

    sets.precast.Flourish2 = {}

    sets.precast.Flourish2['Reverse Flourish'] = {
        hands=Me.DNC.Emp.hands,
        back=gear.stp_jse_back
    }

    sets.precast.Flourish3 = {}

    sets.precast.Flourish3['Striking Flourish'] = {
        body=Me.DNC.Emp.body
    }

    sets.precast.Flourish3['Climactic Flourish'] = {
        ammo="Charis Feather",
        head=Me.DNC.Emp.head
    }

    -- FAST CAST

    sets.precast.FC = {
        head="Nyame Helm",
        neck="Voltsurge Torque",
        ear1="Alabaster Earring",
        ear2="Loquacious Earring",
        body=Me.DNC.Emp.body,
        hands="Leyline Gloves",
        ring1="Lebeche Ring",
        ring2="Murky Ring",
        waist="Cornelia's Belt",
        legs="Malignance Tights",
        feet="Mummu Gamashes +2"
    }

    sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {
        neck="Magoraga Beads",
        hands="Rawhide Gloves"
    })

    -- WEAPONSKILLS

    sets.precast.WS = {
        ammo="Oshasha's Treatise",
        head=Me.DNC.Emp.head,
        neck="Fotia Gorget",
        ear1="Moonshade Earring",
        ear2="Ishvara Earring",
        body="Nyame Mail",
        hands="Nyame Gauntlets",
        ring1="Cornelia's Ring",
        ring2="Rufescent Ring",
        back=gear.wsd_jse_back,
        waist="Fotia Belt",
        legs="Nyame Flanchard",
        feet="Nyame Sollerets"
    }

    sets.precast.WS.SomeAcc = set_combine(sets.precast.WS, {
        hands="Leyline Gloves",
        ring2="Meghanada Ring",
        ear2="Crepuscular Earring"
    })

    sets.precast.WS.Acc = set_combine(sets.precast.WS.SomeAcc, {
        neck="Null Loop",
        waist="Null Belt"
    })

    sets.precast.WS.FullAcc = set_combine(sets.precast.WS.Acc, {
        ring1="Mars's Ring",
        ear1="Alabaster Earring"
    })

    sets.precast.WS.Fodder = set_combine(sets.precast.WS, {
        back="Null Shawl"
    })

    sets.precast.WS.Proc = set_combine(sets.precast.WS, {
        head="Malignance Chapeau",
        body="Malignance Tabard",
        hands="Malignance Gloves",
        legs="Malignance Tights",
        feet="Malignance Boots",
        neck="Null Loop",
        ring1="Mars's Ring",
        ring2="Meghanada Ring"
    })

    sets.precast.WS["Rudra's Storm"] = set_combine(sets.precast.WS, {
        head=Me.DNC.Emp.head,
        body="Nyame Mail",
        hands=Me.DNC.AF.hands,
        legs="Nyame Flanchard",
        feet="Nyame Sollerets",
        neck="Fotia Gorget",
        waist="Fotia Belt",
        ring1="Cornelia's Ring",
        ring2="Rufescent Ring",
        back=gear.wsd_jse_back
    })

    sets.precast.WS["Shark Bite"] = set_combine(sets.precast.WS, {
        head=Me.DNC.Emp.head,
        body="Nyame Mail",
        hands=Me.DNC.AF.hands,
        legs="Nyame Flanchard",
        feet="Nyame Sollerets",
        neck="Fotia Gorget",
        waist="Fotia Belt",
        ring1="Cornelia's Ring",
        ring2="Rufescent Ring",
        back=gear.wsd_jse_back
    })

    sets.precast.WS['Evisceration'] = set_combine(sets.precast.WS, {
        ammo="Charis Feather",
        head="Mummu Bonnet +2",
        body="Mummu Jacket +2",
        hands="Mummu Wrists +2",
        legs="Mummu Kecks +2",
        feet="Mummu Gamashes +2",
        neck="Fotia Gorget",
        waist="Fotia Belt",
        ear1="Sherida Earring",
        ear2="Cessance Earring",
        ring1="Mars's Ring",
        ring2="Meghanada Ring"
    })

    sets.precast.WS['Pyrrhic Kleos'] = set_combine(sets.precast.WS, {
        head=Me.DNC.Emp.head,
        body="Gleti's Cuirass",
        hands=Me.DNC.AF.hands,
        legs="Gleti's Breeches",
        feet="Gleti's Boots",
        neck="Fotia Gorget",
        waist="Sailfi Belt +1",
        ear1="Sherida Earring",
        ear2="Cessance Earring",
        ring1="Mars's Ring",
        ring2="Rufescent Ring",
        back=gear.stp_jse_back
    })

    sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {
        head=Me.DNC.Emp.head,
        body="Nyame Mail",
        hands="Nyame Gauntlets",
        legs="Nyame Flanchard",
        feet="Nyame Sollerets",
        neck="Fotia Gorget",
        waist="Sailfi Belt +1",
        ring1="Cornelia's Ring",
        ring2="Rufescent Ring",
        back=gear.wsd_jse_back
    })

    sets.precast.WS['Aeolian Edge'] = set_combine(sets.precast.WS, {
        head="Nyame Helm",
        body="Nyame Mail",
        hands="Nyame Gauntlets",
        legs="Nyame Flanchard",
        feet="Nyame Sollerets",
        neck="Sanctity Necklace",
        waist="Fotia Belt",
        ring1="Cornelia's Ring",
        ring2="Murky Ring"
    })

    sets.precast.WS['Aeolian Edge'].TH = set_combine(sets.precast.WS['Aeolian Edge'], sets.TreasureHunter)

    sets.MaxTP = {
        ear1="Ishvara Earring",
        ear2="Sherida Earring"
    }

    sets.AccMaxTP = {
        ear1="Cessance Earring",
        ear2="Sherida Earring"
    }

    sets.Skillchain = {
        hands=Me.DNC.Emp.hands
    }

    -- MIDCAST

    sets.midcast.FastRecast = set_combine(sets.precast.FC, {})

    sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast, {
        neck="Magoraga Beads",
        back="Null Shawl"
    })

    -- IDLE & DEFENSE SETS

    sets.resting = {}

    sets.ExtraRegen = {
        waist="Null Belt"
    }

    sets.idle = {
        ammo="Crepuscular Pebble",
        head="Malignance Chapeau",
        neck="Null Loop",
        ear1="Alabaster Earring",
        ear2="Odnowa Earring +1",
        body="Gleti's Cuirass",
        hands="Gleti's Gauntlets",
        ring1="Murky Ring",
        ring2="Meghanada Ring",
        back="Null Shawl",
        waist="Null Belt",
        legs="Gleti's Breeches",
        feet="Gleti's Boots"
    }

    sets.idle.Sphere = set_combine(sets.idle, {
        waist="Null Belt"
    })

    sets.defense.PDT = {
        ammo="Crepuscular Pebble",
        head="Malignance Chapeau",
        neck="Null Loop",
        ear1="Alabaster Earring",
        ear2="Genmei Earring",
        body="Malignance Tabard",
        hands="Gleti's Gauntlets",
        ring1="Murky Ring",
        ring2="Meghanada Ring",
        back="Archon Cape",
        waist="Platinum Moogle Belt",
        legs="Malignance Tights",
        feet="Malignance Boots"
    }

    sets.defense.MDT = {
        ammo="Crepuscular Pebble",
        head="Malignance Chapeau",
        neck="Null Loop",
        ear1="Alabaster Earring",
        ear2="Odnowa Earring +1",
        body="Malignance Tabard",
        hands="Malignance Gloves",
        ring1="Murky Ring",
        ring2="Archon Ring",
        back="Null Shawl",
        waist="Platinum Moogle Belt",
        legs="Malignance Tights",
        feet="Malignance Boots"
    }

    sets.defense.MEVA = {
        ammo="Crepuscular Pebble",
        head="Malignance Chapeau",
        neck="Null Loop",
        ear1="Alabaster Earring",
        ear2="Odnowa Earring +1",
        body="Malignance Tabard",
        hands="Malignance Gloves",
        ring1="Archon Ring",
        ring2="Shadow Ring",
        back="Null Shawl",
        waist="Null Belt",
        legs="Malignance Tights",
        feet="Malignance Boots"
    }

    -- ENGAGED SETS
    -- Ammo intentionally omitted: SmartAmmo handles melee ammo.

    sets.engaged = {
        head="Malignance Chapeau",
        neck="Anu Torque",
        ear1="Sherida Earring",
        ear2="Cessance Earring",
        body="Malignance Tabard",
        hands="Malignance Gloves",
        ring1="Petrov Ring",
        ring2="Epona's Ring",
        back=gear.stp_jse_back,
        waist="Sailfi Belt +1",
        legs="Malignance Tights",
        feet="Malignance Boots"
    }

    sets.engaged.SomeAcc = set_combine(sets.engaged, {
        neck="Sanctity Necklace",
        ear2="Cessance Earring"
    })

    sets.engaged.Acc = set_combine(sets.engaged.SomeAcc, {
        neck="Null Loop",
        ring1="Mars's Ring"
    })

    sets.engaged.FullAcc = set_combine(sets.engaged.Acc, {
        ring1="Mars's Ring",
        ear2="Cessance Earring",
        waist="Null Belt"
    })

    sets.engaged.Fodder = set_combine(sets.engaged, {
        back="Null Shawl"
    })

    sets.engaged.DT = set_combine(sets.engaged, {
        head="Malignance Chapeau",
        body="Malignance Tabard",
        hands="Malignance Gloves",
        legs="Malignance Tights",
        feet="Malignance Boots",
        ring1="Murky Ring",
        ring2="Meghanada Ring"
    })

    sets.engaged.SomeAcc.DT = set_combine(sets.engaged.SomeAcc, sets.engaged.DT)
    sets.engaged.Acc.DT = set_combine(sets.engaged.Acc, sets.engaged.DT)
    sets.engaged.FullAcc.DT = set_combine(sets.engaged.FullAcc, sets.engaged.DT)
    sets.engaged.Fodder.DT = set_combine(sets.engaged.Fodder, sets.engaged.DT)

    -- BUFF SETS

    sets.buff['Saber Dance'] = {
        legs=Me.DNC.Rel.legs
    }

    sets.buff['Climactic Flourish'] = {
        ammo="Charis Feather",
        head=Me.DNC.Emp.head,
        body="Gleti's Cuirass"
    }

    sets.buff.Doom = set_combine(sets.buff.Doom, {})
    sets.buff.Sleep = {}
end

function select_default_macro_book()
    if player.sub_job == 'NIN' then
        set_macro_page(1, 9)
    elseif player.sub_job == 'SAM' then
        set_macro_page(9, 9)
    elseif player.sub_job == 'THF' then
        set_macro_page(8, 9)
    else
        set_macro_page(10, 9)
    end
end
