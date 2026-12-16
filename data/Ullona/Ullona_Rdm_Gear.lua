```lua
-- Ullona_Rdm_Gear.lua
-- RDM gear setup.
-- AF / Relic / Empyrean equipment allocated by specialised use.


-- CENTRALIZED RDM REM GEAR


Me = Me or {}
Me.RDM = Me.RDM or {}

Me.RDM.AF = {
    body = "Vitiation Tabard +4",
    head = "Vitiation Chapeau +4",
    hands = "Vitiation Gloves +3",
    legs = "Vitiation Tights +4",
    feet = "Vitiation Boots +3",
}

Me.RDM.Rel = {
    head = "Atrophy Chapeau +4",
    body = "Atrophy Tabard +4",
    hands = "Atrophy Gloves +4",
    legs = "Atrophy Tights +4",
}

Me.RDM.Emp = {
    head = "Lethargy Chappel +3",
    body = "Lethargy Sayon +3",
    hands = "Lethargy Gantherots +3",
    legs = "Lethargy Fuseau +3",
    feet = "Lethargy Houseaux +3",
    ear = "Lethargy Earring",
}

-- WEAPON SKILL ROUTING


ws_by_main_weapon = {
    Tauret = 'Exenterator',
    Maxentius = 'Black Halo',
}

ws_by_main_weapon_default = 'Savage Blade'
include('smart-ws.lua')

 
-- JOB SETUP
 

function user_job_setup()
    state.OffenseMode:options('Normal', 'Acc', 'FullAcc')
    state.HybridMode:options('Normal', 'DT')
    state.WeaponskillMode:options('Match', 'Proc')
    state.AutoBuffMode:options('Off', 'Auto', 'AutoMelee')
    state.CastingMode:options('Normal', 'Resistant', 'MB', 'MB Resistant')
    state.IdleMode:options('Normal', 'PDT', 'MDT')
    state.PhysicalDefenseMode:options('PDT', 'NukeLock')
    state.MagicalDefenseMode:options('MDT')
    state.ResistDefenseMode:options('MEVA')

    state.MainWeapon:options('None', 'Naegling', 'Maxentius', 'Tauret')
    state.OffWeapon:options('None', 'Culminus', 'SacroBulwark', 'AmmurapiShield', 'ArchdukeShield', 'DemersalDegen', 'Machaera', 'GletisKnife', 'Daybreak')

    set_macro_page(1, 3)

    -- Modifier keys: ^ = Ctrl, ! = Alt, @ = Win, ~ = Shift
    send_command('bind !` gs c cycle CastingMode')
    send_command('bind ^@!` input /ja "Accession" <me>')
    send_command('bind ^backspace input /ja "Saboteur" <me>')
    send_command('bind !backspace input /ja "Spontaneity" <t>')
    send_command('bind @backspace input /ja "Composure" <me>')
    send_command('bind != input /ja "Penury" <me>')
    send_command('bind @= input /ja "Parsimony" <me>')
    send_command('bind ^delete input /ja "Dark Arts" <me>')
    send_command('bind !pause input /ja "Light Arts" <me>')
    send_command('bind !delete input /ja "Addendum: Black" <me>')
    send_command('bind @delete input /ja "Manifestation" <me>')
    send_command('bind @f10 gs c smartna')
    send_command('bind ^a gs c barelement')
    send_command('bind !a gs c barstatus')
end

function user_job_unload()
    send_command('unbind !`')
    send_command('unbind ^@!`')
    send_command('unbind ^backspace')
    send_command('unbind !backspace')
    send_command('unbind @backspace')
    send_command('unbind !=')
    send_command('unbind @=')
    send_command('unbind ^delete')
    send_command('unbind !pause')
    send_command('unbind !delete')
    send_command('unbind @delete')
    send_command('unbind @f10')
    send_command('unbind ^a')
    send_command('unbind !a')
end

function user_job_lockstyle()
    send_command('input /lockstyleset 3')
end

 
-- GEAR SETS
 

function init_gear_sets()

    -- Weapons are independently locked through state.MainWeapon / state.OffWeapon.
    -- smart-ws.lua handles gs c castws.

 
    -- JOB ABILITIES
 

    sets.precast.JA['Chainspell'] = {
        body = Me.RDM.AF.body,
    }

    sets.precast.Waltz = {}
    sets.precast.Waltz['Healing Waltz'] = {}

 
    -- FAST CAST
 

    sets.precast.FC = {
        main = "Emissary",
        sub = "Culminus",
        head = Me.RDM.Rel.head,
        body = Me.RDM.AF.body,
        legs = "Ayanmo Cosciales +2",
        hands = "Leyline Gloves",
        feet = "Bunzi's Sabots",
        ear1 = "Malignance Earring",
        ear2 = Me.RDM.Emp.ear,
        ring1 = "Naji's Loop",
        ring2 = "Kishar Ring",
        waist = "Cornelia's Belt",
        neck = "Voltsurge Torque",
    }

    sets.precast.FC.Enfeebling = set_combine(sets.precast.FC, {
        head = Me.RDM.AF.head,
    })

    sets.precast.Stoneskin = set_combine(sets.precast.FC, {
        waist = "Siegel Sash",
        legs = "Querkening Brais",
    })

    sets.precast.FC.Impact = set_combine(sets.precast.FC, {
        head = empty,
        body = "Twilight Cloak",
        ring1 = "Archon Ring",
    })

    sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {
        neck = "Magoraga Beads",
    })

    sets.precast.FC.Dispelga = set_combine(sets.precast.FC, {
        main = "Daybreak",
        sub = "Culminus",
    })

    sets.precast['Healing Magic'] = set_combine(sets.precast.FC, {
        main = "Daybreak",
        sub = "Sors Shield",
        legs = "Doyen Pants",
        body = "Vanya Robe",
    })

 
    -- WEAPONSKILLS
 

    sets.precast.WS = {
        head = Me.RDM.AF.head,
        body = "Egbesu Frock",
        legs = "Malignance Tights",
        hands = Me.RDM.Rel.hands,
        feet = Me.RDM.Emp.feet,
        neck = "Fotia Gorget",
        back = "Sucellos's Cape",
        waist = "Fotia Belt",
        ear1 = "Crepuscular Earring",
        ear2 = "Ishvara Earring",
        ring1 = "Cornelia's Ring",
        ring2 = "Mars's Ring",
        ammo = "Oshasha's Treatise",
        range = empty,
    }

    sets.precast.WS.Proc = sets.precast.WS

    sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {
        ear1 = "Moonshade Earring",
    })

    sets.precast.WS['Exenterator'] = set_combine(sets.precast.WS, {})

    sets.precast.WS['Black Halo'] = set_combine(sets.precast.WS, {
        ear1 = "Moonshade Earring",
    })

 
    -- MIDCAST / RECOVERY
 

    sets.RecoverMP = {}
    sets.midcast.FastRecast = sets.precast.FC

 
    -- HEALING MAGIC
 

    sets.midcast['Healing Magic'] = {
        main = "Bunzi's Rod",
        sub = "Sacro Bulwark",
        head = "Vanya Hood",
        body = "Bunzi's Robe",
        hands = "Bokwus Gloves",
        neck = "Nodens Gorget",
        ear1 = "Glorious Earring",
        ear2 = "Mendicant's Earring",
        ring1 = "Naji's Loop",
        ring2 = "Janniston Ring",
        back = "Ghostfyre Cape",
        legs = Me.RDM.Rel.legs,
        feet = "Vanya Clogs",
    }

    sets.precast.Cure = set_combine(sets.precast.FC, {
        main = "Daybreak",
        sub = "Sors Shield",
        legs = "Doyen Pants",
        body = "Vanya Robe",
        back = "Pahtli Cape",
    })

    sets.precast.FC.Cure = sets.precast.Cure

    sets.midcast.Cure = set_combine(sets.midcast['Healing Magic'], {
        main = "Daybreak",
        sub = "Sors Shield",
    })

    sets.midcast.LightWeatherCure = {
        main = "Daybreak",
        sub = "Sors Shield",
    }

    sets.midcast.LightDayCure = set_combine(sets.midcast.Cure, {
        main = "Daybreak",
        sub = "Sors Shield",
    })

    sets.midcast.StatusRemoval = set_combine(sets.midcast.FastRecast, {})

    sets.midcast.Cursna = set_combine(sets.midcast['Healing Magic'], {
        neck = "Nodens Gorget",
        hands = "Bokwus Gloves",
        back = "Tempered Cape +1",
        waist = "Cornelia's Belt",
        feet = "Vanya Clogs",
    })

    sets.midcast.Curaga = set_combine(sets.midcast['Healing Magic'], {
        main = "Daybreak",
        sub = "Sors Shield",
    })

    sets.Self_Healing = {
        ring1 = "Kunaji Ring",
    }

    sets.Cure_Received = {}

 
    -- ENHANCING MAGIC
 

    sets.precast['Enhancing Magic'] = set_combine(sets.precast.FC, {
        main = "Daybreak",
        sub = "Ammurapi Shield",
    })

    -- General enhancing magic.
    -- AF body, Empyrean head/legs/feet, Relic hands.
    sets.midcast['Enhancing Magic'] = {
        main = "Daybreak",
        sub = "Ammurapi Shield",
        head = Me.RDM.Emp.head,
        body = Me.RDM.AF.body,
        legs = Me.RDM.Emp.legs,
        hands = Me.RDM.Rel.hands,
        feet = Me.RDM.Emp.feet,
        neck = "Duelist's Torque +1",
        ear1 = "Andoaa Earring",
        ear2 = Me.RDM.Emp.ear,
        ring1 = "Lebeche Ring",
        ring2 = "Murky Ring",
        back = "Sucellos's Cape",
        waist = "Embla Sash",
    }

    -- Composure buffs on other players.
    sets.buff.ComposureOther = {
        head = Me.RDM.Emp.head,
        body = Me.RDM.Emp.body,
        hands = Me.RDM.Emp.hands,
        legs = Me.RDM.Emp.legs,
        feet = Me.RDM.Emp.feet,
    }

    -- Enhancing skill-focused equipment.
    sets.EnhancingSkill = set_combine(sets.midcast['Enhancing Magic'], {
        body = Me.RDM.AF.body,
        hands = Me.RDM.AF.hands,
        legs = Me.RDM.Rel.legs,
        feet = Me.RDM.Emp.feet,
    })

    -- Refresh.
    sets.midcast.Refresh = set_combine(sets.midcast['Enhancing Magic'], {
        head = "Amalric Coif +1",
        body = Me.RDM.Rel.body,
        hands = Me.RDM.Rel.hands,
        legs = Me.RDM.Emp.legs,
        feet = Me.RDM.Emp.feet,
    })

    sets.Self_Refresh = set_combine(sets.midcast.Refresh, {
        feet = "Inspirited Boots",
    })

    sets.midcast.Regen = set_combine(sets.midcast['Enhancing Magic'], {
        main = "Bolelabunga",
        sub = "Ammurapi Shield",
        feet = "Bunzi's Sabots",
    })

    sets.midcast.Temper = set_combine(sets.EnhancingSkill, {})
    sets.midcast.Temper.DW = set_combine(sets.midcast.Temper, {})

    sets.midcast.Enspell = set_combine(sets.midcast.Temper, {
        back = "Ghostfyre Cape",
        legs = Me.RDM.AF.legs,
        head = "Umuthi Hat",
        main = "Archduke's Sword",
    })

    sets.midcast.Enspell.DW = set_combine(sets.midcast.Enspell, {})

    sets.midcast.Stoneskin = set_combine(sets.midcast['Enhancing Magic'], {
        waist = "Siegel Sash",
        legs = "Shedir Seraweels",
        head = "Umuthi Hat",
        hands = Me.RDM.AF.hands,
        neck = "Nodens Gorget",
    })

    sets.midcast.ShockSpikes = set_combine(sets.midcast['Enhancing Magic'], {
        legs = Me.RDM.AF.legs,
    })

    sets.midcast.BlazeSpikes = set_combine(sets.midcast.ShockSpikes, {})
    sets.midcast.IceSpikes = set_combine(sets.midcast.ShockSpikes, {})

    sets.midcast.Gain = set_combine(sets.EnhancingSkill, {
        hands = Me.RDM.AF.hands,
    })

    sets.midcast.BarElement = set_combine(sets.EnhancingSkill, {})

    sets.precast.Aquaveil = set_combine(sets.precast.FC, {
        hands = Me.RDM.AF.hands,
        main = "Vadose Rod",
        sub = "Culminus",
    })

 
    -- ENFEEBLING MAGIC
 

    -- General potency and accuracy.
    sets.midcast['Enfeebling Magic'] = {
        main = "Mpaca's Staff",
        sub = "Daduchos Grip",
        head = Me.RDM.AF.head,
        body = Me.RDM.Emp.body,
        legs = Me.RDM.Emp.legs,
        hands = Me.RDM.Emp.hands,
        feet = Me.RDM.AF.feet,
        neck = "Duelist's Torque +1",
        ear1 = "Malignance Earring",
        ear2 = Me.RDM.Emp.ear,
        ring1 = "Crepuscular Ring",
        ring2 = "Kishar Ring",
        back = "Sucellos's Cape",
        waist = "Null Belt",
        range = empty,
        ammo = "Regal Gem",
    }

    -- Resistant / magic accuracy arrangement.
    sets.midcast['Enfeebling Magic'].Resistant =
        set_combine(sets.midcast['Enfeebling Magic'], {
            head = Me.RDM.Rel.head,
            body = Me.RDM.Rel.body,
            hands = Me.RDM.Emp.hands,
            legs = Me.RDM.Rel.legs,
            feet = Me.RDM.AF.feet,
            back = "Null Shawl",
            ear1 = "Snotra Earring",
            sub = "Daduchos Grip",
            ring1 = "Vertigo Ring",
            neck = "Null Loop",
        })

    -- Duration-oriented enfeebles.
    sets.midcast.DurationOnlyEnfeebling =
        set_combine(sets.midcast['Enfeebling Magic'], {
            head = Me.RDM.AF.head,
            body = Me.RDM.Emp.body,
            hands = Me.RDM.Emp.hands,
            legs = Me.RDM.Emp.legs,
            feet = Me.RDM.Emp.feet,
            ear1 = "Snotra Earring",
            waist = "Obstinate Sash",
            main = "Chatoyant Staff",
            sub = "Daduchos Grip",
        })

    sets.midcast.Silence =
        set_combine(sets.midcast.DurationOnlyEnfeebling, {})

    sets.midcast.Silence.Resistant =
        sets.midcast['Enfeebling Magic'].Resistant

    sets.midcast.Sleep =
        set_combine(sets.midcast.DurationOnlyEnfeebling, {})

    sets.midcast.Sleep.Resistant =
        set_combine(sets.midcast['Enfeebling Magic'].Resistant, {
            waist = "Null Belt",
        })

    sets.midcast.Bind =
        set_combine(sets.midcast.DurationOnlyEnfeebling, {})

    sets.midcast.Bind.Resistant =
        set_combine(sets.midcast['Enfeebling Magic'].Resistant, {
            waist = "Null Belt",
        })

    sets.midcast.Break =
        set_combine(sets.midcast.DurationOnlyEnfeebling, {})

    sets.midcast.Break.Resistant =
        set_combine(sets.midcast['Enfeebling Magic'].Resistant, {
            waist = "Null Belt",
        })

    sets.midcast.Dispel =
        set_combine(sets.midcast['Enfeebling Magic'].Resistant, {})

    sets.midcast.Dispelga =
        set_combine(sets.midcast['Enfeebling Magic'].Resistant, {
            main = "Daybreak",
            sub = "Culminus",
        })

    -- Skill-focused enfeebling.
    sets.midcast.SkillBasedEnfeebling =
        set_combine(sets.midcast['Enfeebling Magic'], {
            head = Me.RDM.AF.head,
            body = Me.RDM.Emp.body,
            hands = Me.RDM.Emp.hands,
            legs = Me.RDM.Rel.legs,
            feet = Me.RDM.AF.feet,
            ear2 = "Alabaster Earring",
        })

    sets.midcast['Frazzle II'] =
        set_combine(sets.midcast['Enfeebling Magic'].Resistant, {})

    sets.midcast['Frazzle III'] =
        set_combine(sets.midcast.SkillBasedEnfeebling, {})

    sets.midcast['Frazzle III'].Resistant =
        sets.midcast['Enfeebling Magic'].Resistant

    sets.midcast['Distract III'] =
        set_combine(sets.midcast.SkillBasedEnfeebling, {})

    sets.midcast['Distract III'].Resistant =
        sets.midcast['Enfeebling Magic'].Resistant

    sets.midcast['Gravity'] =
        set_combine(sets.midcast.SkillBasedEnfeebling, {
            legs = "Chironic Hose",
        })

    sets.midcast['Gravity II'] = sets.midcast['Gravity']

 
    -- ELEMENTAL MAGIC
 

    sets.midcast['Elemental Magic'] = {
        main = "Marin Staff +1",
        sub = "Daduchos Grip",
        ammo = "Ghastly Tathlum",
        head = Me.RDM.Emp.head,
        body = Me.RDM.Emp.body,
        legs = Me.RDM.Emp.legs,
        hands = Me.RDM.Emp.hands,
        feet = Me.RDM.AF.feet,
        neck = "Baetyl Pendant",
        ear1 = "Malignance Earring",
        ear2 = "Hecate's Earring",
        ring1 = "Jhakri Ring",
        ring2 = "Freke Ring",
        back = "Izdubar Mantle",
        waist = "Hachirin-no-Obi",
        range = empty,
    }

    sets.midcast['Elemental Magic'].Resistant =
        set_combine(sets.midcast['Elemental Magic'], {
            main = "Mpaca's Staff",
            neck = "Incanter's Torque",
            head = Me.RDM.Rel.head,
            waist = "Null Belt",
            back = "Null Shawl",
            ammo = "Regal Gem",
        })

    sets.midcast['Elemental Magic'].Fodder =
        set_combine(sets.midcast['Elemental Magic'], {})

    sets.midcast['Elemental Magic'].Proc =
        set_combine(sets.midcast['Elemental Magic'], {})

    sets.midcast['Elemental Magic'].HighTierNuke =
        set_combine(sets.midcast['Elemental Magic'], {})

    sets.midcast['Elemental Magic'].HighTierNuke.Resistant =
        set_combine(sets.midcast['Elemental Magic'].Resistant, {})

    sets.midcast['Elemental Magic'].HighTierNuke.Fodder =
        set_combine(sets.midcast['Elemental Magic'].Fodder, {})

    sets.midcast.Impact =
        set_combine(sets.midcast['Elemental Magic'], {
            head = empty,
            body = "Twilight Cloak",
        })

 
    -- MAGIC BURST
 

    sets.MagicBurst =
        set_combine(sets.midcast['Elemental Magic'], {
            main = "Bunzi's Rod",
            sub = "Culminus",
            head = Me.RDM.Emp.head,
            body = "Bunzi's Robe",
            hands = "Bunzi's Gloves",
            legs = Me.RDM.Emp.legs,
            feet = "Bunzi's Sabots",
            neck = "Mizukage-no-Kubikazari",
            ring1 = "Locus Ring",
            ring2 = "Freke Ring",
        })

    sets.ResistantMagicBurst =
        set_combine(sets.MagicBurst, {})

    sets.midcast['Divine Magic'] =
        set_combine(sets.midcast['Elemental Magic'], {
            feet = "Medium's Sabots",
            body = "Vanya Robe",
        })

 
    -- ELEMENTAL ENFEEBLES
 

    sets.midcast.Dia = sets.midcast['Enfeebling Magic']
    sets.midcast.Diaga = sets.midcast['Enfeebling Magic']
    sets.midcast['Dia II'] = sets.midcast['Enfeebling Magic']
    sets.midcast['Dia III'] = sets.midcast['Enfeebling Magic']
    sets.midcast.Bio = sets.midcast['Enfeebling Magic']
    sets.midcast['Bio II'] = sets.midcast['Enfeebling Magic']

    sets.midcast['Bio III'] =
        set_combine(sets.midcast['Enfeebling Magic'], {
            head = Me.RDM.AF.head,
        })

 
    -- DARK MAGIC
 

    sets.midcast['Dark Magic'] = {
        head = "Jhakri Coronal +2",
        body = "Jhakri Robe +2",
        legs = "Jhakri Slops +2",
        hands = "Malignance Gloves",
        feet = "Jhakri Pigaches +2",
        neck = "Erra Pendant",
        ear1 = "Malignance Earring",
        ear2 = "Alabaster Earring",
        ring1 = "Crepuscular Ring",
        ring2 = "Evanescence Ring",
        back = "Izdubar Mantle",
        waist = "Eschan Stone",
        ammo = "Ghastly Tathlum",
        range = empty,
        main = "Marin Staff +1",
        sub = "Daduchos Grip",
    }

    sets.midcast.Drain =
        set_combine(sets.midcast['Dark Magic'], {
            neck = "Erra Pendant",
        })

    sets.midcast.Aspir =
        set_combine(sets.midcast.Drain, {
            waist = "Fucho-no-Obi",
            feet = "Merlinic Crackows",
        })

    sets.midcast.Stun =
        set_combine(sets.midcast['Dark Magic'], {})

    sets.midcast.Stun.Resistant =
        set_combine(sets.midcast['Dark Magic'], {})

 
    -- BUFF AND SITUATIONAL SETS
 

    sets.buff.Saboteur = {
        hands = Me.RDM.Emp.hands,
    }

    sets.buff.Sublimation = {
        waist = "Embla Sash",
    }

    sets.buff.DTSublimation = {
        waist = "Embla Sash",
    }

    sets.HPDown = {}
    sets.HPCure = {}
    sets.buff.Doom = {}

 
    -- RESTING
 

    sets.resting = {
        main = "Chatoyant Staff",
        sub = "Oneiros Grip",
    }

 
    -- IDLE
 

    sets.idle = {
        main = "Daybreak",
        sub = "Archduke's Shield",
        ammo = "Crepuscular Pebble",
        head = Me.RDM.AF.head,
        body = Me.RDM.Emp.body,
        legs = "Carmine Cuisses +1",
        hands = "Malignance Gloves",
        feet = "Malignance Boots",
        neck = "Null Loop",
        ear1 = "Odnowa Earring +1",
        ear2 = "Alabaster Earring",
        ring1 = "Ayanmo Ring",
        ring2 = "Murky Ring",
        back = "Archon Cape",
        waist = "Null Belt",
        range = empty,
    }

    sets.idle.PDT =
        set_combine(sets.idle, {
            main = "Emissary",
            sub = "Sacro Bulwark",
        })

    sets.idle.MDT = set_combine(sets.idle, {})
    sets.idle.Weak = set_combine(sets.idle, {})

    sets.idle.DTHippo =
        set_combine(sets.idle.PDT, {
            back = "Archon Cape",
            legs = "Carmine Cuisses +1",
        })

 
    -- DEFENSE
 

    sets.defense.PDT = {}
    sets.defense.NukeLock = sets.midcast['Elemental Magic']
    sets.defense.MDT = set_combine(sets.idle.MDT, {})
    sets.defense.MEVA = set_combine(sets.defense.MDT, {})

    sets.Kiting = {
        legs = "Carmine Cuisses +1",
        main = "Daybreak",
        sub = "Sacro Bulwark",
        ammo = "Crepuscular Pebble",
    }

 
    -- LATENT REFRESH
 

    sets.latent_refresh = {
        waist = "Fucho-no-Obi",
    }

    sets.latent_refresh_grip = {
        main = "Mpaca's Staff",
        sub = "Oneiros Grip",
    }

    sets.DayIdle = {}
    sets.NightIdle = {}

 
    -- ELEMENTAL BONUS OVERLAYS
 

    sets.element = {
        Fire = {},
        Ice = {},
        Wind = {},
        Earth = {},
        Lightning = {},
        Water = {},
        Light = {},
        Dark = {},
    }

    sets.element.enspell = {
        Fire = {},
        Ice = {},
        Wind = {},
        Earth = {},
        Lightning = {},
        Water = {},
        Light = {},
        Dark = {},
    }

 
    -- SITUATIONAL SETS
 

    sets.Cure_Received = {}

 
    -- ENGAGED
 

    sets.engaged = {
        neck = "Lissome Necklace",
        ear1 = "Sherida Earring",
        ear2 = "Cessance Earring",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = "Petrov Ring",
        ring2 = "Rajas Ring",
        back = "Sucellos's Cape",
        waist = "Sailfi Belt +1",
        legs = "Malignance Tights",
        feet = "Malignance Boots",
        ammo = "Crepuscular Pebble",
        range = empty,
    }

    sets.engaged.Acc =
        set_combine(sets.engaged, {
            ammo = "Ginsen",
            waist = "Null Belt",
            ring2 = "Mars's Ring",
        })

    sets.engaged.FullAcc =
        set_combine(sets.engaged.Acc, {
            back = "Null Shawl",
            neck = "Null Loop",
        })

    sets.engaged.DT = set_combine(sets.engaged, {})
    sets.engaged.Acc.DT = set_combine(sets.engaged.Acc, {})
    sets.engaged.FullAcc.DT = set_combine(sets.engaged.FullAcc, {})

    sets.engaged.DW = set_combine(sets.engaged, {})
    sets.engaged.DW.Acc = set_combine(sets.engaged.Acc, {})
    sets.engaged.DW.FullAcc = set_combine(sets.engaged.FullAcc, {})
    sets.engaged.DW.DT = set_combine(sets.engaged, {})
    sets.engaged.DW.Acc.DT = set_combine(sets.engaged.Acc, {})
    sets.engaged.DW.FullAcc.DT = set_combine(sets.engaged.FullAcc, {})

    -- No named per-weapon-mode aliases needed.
    -- The library auto-selects sets.engaged.DW when dual-wielding.

end
```