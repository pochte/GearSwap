-- Ullona_Geo_Gear.lua
-- GEO gear setup.

Me = Me or {}
Me.GEO = Me.GEO or {}

Me.GEO.AF = {
    head = "Geomancy Galero +1",
    body = "Geomancy Tunic +3",
    hands = "Geo. Mitaines +4",
    legs = "Geomancy Pants +3",
    feet = "Geomancy Sandals +4",
}

Me.GEO.Rel = {
    head = "Bagua Galero",
    body = "Bagua Tunic",
    hands = "Bagua Mitaines +3",
    legs = "Bagua Pants +3",
    feet = "Bagua Sandals +3",
}

Me.GEO.Emp = {
    head = "Azimuth Hood +3",
    body = "Azimuth Coat +3",
    hands = "Azimuth Gloves +3",
    legs = "Azimuth Tights +3",
    feet = "Azimuth Gaiters +3",
}

ws_by_main_weapon = {
    Idris = 'Exudation',
    Maxentius = 'Black Halo',
}
ws_by_main_weapon_default = 'Exudation'
include('smart-ws.lua')

function user_job_setup()
    state.OffenseMode:options('Normal', 'None')
    state.CastingMode:options('Normal', 'Resistant', 'MB', 'MB Resistant')
    state.IdleMode:options('Normal', 'PDT')
    state.PhysicalDefenseMode:options('PDT', 'NukeLock', 'GeoLock', 'PetPDT')
    state.MagicalDefenseMode:options('MDT', 'NukeLock')
    state.ResistDefenseMode:options('MEVA')

    state.MainWeapon:options('None', 'Idris', 'Maxentius')
    state.OffWeapon:options('None', 'GenmeiShield', 'AmmurapiShield', 'Culminus')

    autoindi = "Fury"
    autogeo = "Frailty"

    autoindimelee = "Fury"
    autogeomelee = "Frailty"
    autoindimage = "Focus"
    autogeomage = "Languor"

    autoentrustee = "<st>"
    autoentrust = "Haste"

    indi_duration = 290

    send_command('bind !` gs c cycle CastingMode')
    send_command('bind !f12 gs c toggle PetHPMode')
    send_command('bind @f10 gs c smartna')
    send_command('bind ^backspace input /ja "Entrust" <me>')
    send_command('bind !backspace input /ja "Life Cycle" <me>')
    send_command('bind @backspace input /ma "Sleep II" <t>')
    send_command('bind ^delete input /ma "Aspir III" <t>')
    send_command('bind @delete input /ma "Sleep" <t>')

    equip({range="Dunna", ammo="empty"})
    disable('range', 'ammo')

    send_command('wait 3; gs c lockselectedweapons')

    set_macro_page(1, 4)
end

function user_job_unload()
    send_command('unbind !f12')
    send_command('unbind @f10')
    send_command('unbind ^backspace')
    send_command('unbind !backspace')
    send_command('unbind @backspace')
    send_command('unbind ^delete')
    send_command('unbind @delete')
end

function user_job_lockstyle()
    send_command('input /lockstyleset 4')
end

function init_gear_sets()
    sets.precast.JA = {
        Bolster = {body=Me.GEO.Rel.body},
        ['Life Cycle'] = {
            body=Me.GEO.AF.body,
            back="Nantosuelta's Cape",
        },
        ['Radial Arcana'] = {feet=Me.GEO.Rel.feet},
        ['Mending Halation'] = {legs=Me.GEO.Rel.legs},
        ['Cardinal Chant'] = {head=Me.GEO.AF.head},
        ['Full Circle'] = {
            head=Me.GEO.Emp.head,
            hands=Me.GEO.Rel.hands,
        },
        ['Curative Recantation'] = {
            hands=Me.GEO.Rel.hands,
        },
    }

    sets.buff.Entrust = {}
    sets.buff['Blaze of Glory'] = {
        head=Me.GEO.Rel.head,
        main="Idris",
    }

    sets.precast.FC = {
        main="Cath Palug Hammer",
        sub="Culminus",
        head="Nahtirah Hat",
        body="Agwu's Robe",
        hands="Agwu's Gages",
        legs=Me.GEO.AF.legs,
        feet="Regal Pumps",
        neck="Voltsurge Torque",
        ear1="Loquacious Earring",
        ear2="Malignance Earring",
        ring1="Naji's Loop",
        ring2="Kishar Ring",
        back="Null Shawl",
        waist="Embla Sash",
    }

    sets.precast.FC.Geomancy = set_combine(sets.precast.FC, {
        main="Idris",
        sub="Genmei Shield",
    })

    sets.precast.FC['Elemental Magic'] = set_combine(sets.precast.FC, {
        hands=Me.GEO.Rel.hands,
        neck="Baetyl Pendant",
        ring1="Mallquis Ring",
    })

    sets.precast.FC.Cure = set_combine(sets.precast.FC, {
        main="Daybreak",
        sub="Sors Shield",
        head="Vanya Hood",
        body="Vanya Robe",
        hands="Bokwus Gloves",
        feet="Vanya Clogs",
        ear1="Malignance Earring",
        ear2="Mendicant's Earring",
        ring1="Lebeche Ring",
        ring2="Janniston Ring",
        legs="Ayanmo Cosciales +2",
        back="Pahtli Cape",
    })

    sets.precast['Healing Magic'] = set_combine(sets.precast.FC, {
        main="Daybreak",
        sub="Sors Shield",
        legs="Doyen Pants",
        body="Vanya Robe",
    })

    sets.precast.Cure = set_combine(sets.precast.FC.Cure, {
        legs="Doyen Pants",
        body="Vanya Robe",
        main="Daybreak",
        sub="Sors Shield",
        back="Pahtli Cape",
    })

    sets.Self_Healing = {ring1="Kunaji Ring"}
    sets.Cure_Received = {}
    sets.Self_Refresh = {feet="Inspirited Boots"}

    sets.precast.FC['Enhancing Magic'] = set_combine(sets.precast.FC, {
        main="Daybreak",
        sub="Ammurapi Shield",
        head="Nahtirah Hat",
        body="Jhakri Robe +2",
        legs=Me.GEO.AF.legs,
        hands=Me.GEO.AF.hands,
        feet=Me.GEO.AF.feet,
        ear1="Magnetic Earring",
        ear2="Gifted Earring",
        ring1="Lebeche Ring",
        ring2={name="Murky Ring", bag="wardrobe"},
        back="Null Shawl",
        waist="Embla Sash",
    })

    sets.precast.FC.Stoneskin = set_combine(sets.precast.FC['Enhancing Magic'], {
        waist="Siegel Sash",
        legs="Querkening Brais",
        head="Umuthi Hat",
        neck="Nodens Gorget",
    })

    sets.precast.FC.Impact = set_combine(sets.precast.FC, {
        head="empty",
        body="Twilight Cloak",
    })

    sets.precast.FC.Dispelga = set_combine(sets.precast.FC, {
        main="Daybreak",
        sub="Culminus",
    })

    sets.precast.Aquaveil = set_combine(sets.precast.FC['Enhancing Magic'], {
        main="Vadose Rod",
        sub="Culminus",
    })

    sets.precast.WS = {
        head="Nyame Helm",
        body="Egbesu Frock",
        hands="Nyame Gauntlets",
        legs="Nyame Flanchard",
        feet="Nyame Sollerets",
        neck="Fotia Gorget",
        ear1="Crepuscular Earring",
        ear2="Ishvara Earring",
        ring1="Cornelia's Ring",
        ring2="Mars's Ring",
        back="Null Shawl",
        waist="Fotia Belt",
    }

    sets.precast.WS['Black Halo'] = set_combine(sets.precast.WS, {
        ear1="Moonshade Earring",
    })

    sets.precast.WS['Exudation'] = set_combine(sets.precast.WS, {
        ear1="Moonshade Earring",
    })

    sets.precast.WS['Flash Nova'] = {
        head="Jhakri Coronal +2",
        neck="Baetyl Pendant",
        ear1="Hecate's Earring",
        ear2="Malignance Earring",
        body="Jhakri Robe +2",
        hands="Jhakri Cuffs +2",
        ring1="Locus Ring",
        ring2="Freke Ring",
        back="Izdubar Mantle",
        waist="Hachirin-no-Obi",
        legs="Jhakri Slops +2",
        feet="Jhakri Pigaches +2",
    }

    sets.midcast.FastRecast = {}

    sets.midcast.Geomancy = {
        main="Idris",
        sub="Genmei Shield",
        head=Me.GEO.Emp.head,
        neck="Incanter's Torque",
        ear1="Gifted Earring",
        ear2={name="Azimuth Earring +1", priority=2},
        body=Me.GEO.Rel.body,
        hands=Me.GEO.AF.hands,
        ring1="Vertigo Ring",
        ring2="Murky Ring",
        back="Lifestream Cape",
        waist="Null Belt",
        legs=Me.GEO.Rel.legs,
        feet=Me.GEO.Emp.feet,
    }

    sets.midcast.Geomancy.Indi = set_combine(sets.midcast.Geomancy, {
        main="Idris",
        back="Lifestream Cape",
        legs=Me.GEO.Rel.legs,
        feet=Me.GEO.Emp.feet,
    })

    sets.midcast['Healing Magic'] = {
        main="Daybreak",
        sub="Sors Shield",
        head="Vanya Hood",
        body="Vrikodara Jupon",
        hands="Bokwus Gloves",
        neck="Nodens Gorget",
        ear1="Gifted Earring",
        ear2="Mendicant's Earring",
        ring1="Lebeche Ring",
        ring2="Janniston Ring",
        back="Tempered Cape +1",
        legs="Gyve Trousers",
        feet="Vanya Clogs",
    }

    sets.midcast.LightWeatherCure = {
        main="Daybreak",
        sub="Sors Shield",
        head="Vanya Hood",
        neck="Nodens Gorget",
        ear1="Gifted Earring",
        ear2="Malignance Earring",
        body="Vrikodara Jupon",
        hands="Bokwus Gloves",
        ring1="Janniston Ring",
        ring2="Lebeche Ring",
        back="Twilight Cape",
        waist="Hachirin-no-Obi",
        legs=Me.GEO.AF.legs,
        feet="Vanya Clogs",
    }

    sets.midcast.LightDayCure = set_combine(sets.midcast['Healing Magic'], {
        main="Daybreak",
        sub="Sors Shield",
    })

    sets.midcast.Cure = sets.midcast['Healing Magic']

    sets.midcast.Curaga = set_combine(sets.midcast.Cure, {
        main="Daybreak",
        sub="Sors Shield",
    })

    sets.midcast.Cursna = set_combine(sets.midcast['Healing Magic'], {
        neck="Nodens Gorget",
        hands="Bokwus Gloves",
        back="Tempered Cape +1",
        waist="Cornelia's Belt",
        feet="Vanya Clogs",
    })

    sets.midcast.StatusRemoval = set_combine(sets.midcast.FastRecast, {
        main="Cath Palug Hammer",
        sub="Sors Shield",
    })

    sets.midcast['Elemental Magic'] = {
        main="Marin Staff +1",
        sub="Daduchos Grip",
        head=Me.GEO.Emp.head,
        body=Me.GEO.Emp.body,
        hands=Me.GEO.Emp.hands,
        neck="Baetyl Pendant",
        ear1="Malignance Earring",
        ear2="Hecate's Earring",
        ring1="Jhakri Ring",
        ring2="Freke Ring",
        back="Null Shawl",
        waist="Hachirin-no-Obi",
        legs=Me.GEO.Emp.legs,
        feet=Me.GEO.Emp.feet,
    }

    sets.midcast['Elemental Magic'].Resistant = {
        main="Mpaca's Staff",
        sub="Daduchos Grip",
        head=Me.GEO.Emp.head,
        body=Me.GEO.Emp.body,
        hands=Me.GEO.Emp.hands,
        neck="Incanter's Torque",
        ear1="Gwati Earring",
        ear2="Malignance Earring",
        ring1="Jhakri Ring",
        ring2="Freke Ring",
        waist="Null Belt",
        back="Null Shawl",
        legs=Me.GEO.Emp.legs,
        feet=Me.GEO.Emp.feet,
    }

    sets.midcast['Elemental Magic'].Fodder = sets.midcast['Elemental Magic']
    sets.midcast['Elemental Magic'].Proc = sets.midcast['Elemental Magic']
    sets.midcast['Elemental Magic'].HighTierNuke = sets.midcast['Elemental Magic']
    sets.midcast['Elemental Magic'].HighTierNuke.Resistant = sets.midcast['Elemental Magic'].Resistant
    sets.midcast['Elemental Magic'].HighTierNuke.Fodder = sets.midcast['Elemental Magic']

    sets.midcast['Dark Magic'] = {
        main="Bunzi's Rod",
        sub="Ammurapi Shield",
        head="Mallquis Chapeau +2",
        body=Me.GEO.Emp.body,
        hands=Me.GEO.Emp.hands,
        legs=Me.GEO.Emp.legs,
        feet=Me.GEO.Emp.feet,
        neck="Erra Pendant",
        ear1="Alabaster Earring",
        ear2="Malignance Earring",
        ring1="Mallquis Ring",
        ring2="Evanescence Ring",
        back="Null Shawl",
        waist="Eschan Stone",
    }

    sets.midcast.Drain = set_combine(sets.midcast['Dark Magic'], {
        head=Me.GEO.Rel.head,
        waist="Fucho-no-Obi",
        feet="Agwu's Pigaches",
    })

    sets.midcast.Aspir = set_combine(sets.midcast.Drain, {
        waist="Fucho-no-Obi",
        feet="Agwu's Pigaches",
    })

    sets.midcast.Stun = set_combine(sets.midcast['Dark Magic'], {
        main="Mpaca's Staff",
        sub="Daduchos Grip",
        neck="Null Loop",
        ear1="Crepuscular Earring",
        ring1="Mallquis Ring",
        ring2="Kishar Ring",
        back="Null Shawl",
        waist="Null Belt",
    })
    sets.midcast.Stun.Resistant = sets.midcast.Stun
    sets.midcast.Impact = sets.precast.FC.Impact

    sets.midcast['Enfeebling Magic'] = {
        main="Mpaca's Staff",
        sub="Daduchos Grip",
        head="Mallquis Chapeau +2",
        body="Vanya Robe",
        hands=Me.GEO.Emp.hands,
        legs="Jhakri Slops +2",
        feet=Me.GEO.Rel.feet,
        neck="Null Loop",
        ear1="Crepuscular Earring",
        ear2="Malignance Earring",
        ring1="Mallquis Ring",
        ring2="Kishar Ring",
        back="Null Shawl",
        waist="Null Belt",
    }

    sets.midcast['Enfeebling Magic'].Resistant = set_combine(
        sets.midcast['Enfeebling Magic'],
        {
            main="Chatoyant Staff",
            back="Null Shawl",
            ear1="Gwati Earring",
            ring1="Vertigo Ring",
        }
    )

    sets.midcast.Dispel = sets.midcast['Enfeebling Magic'].Resistant

    sets.midcast.Dispelga = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {
        main="Daybreak",
        sub="Culminus",
    })

    sets.TreasureHunter = {
        waist="Chaac Belt",
    }

    sets.midcast.Dia = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
    sets.midcast['Dia II'] = sets.midcast.Dia
    sets.midcast.Bio = sets.midcast.Dia
    sets.midcast['Bio II'] = sets.midcast.Dia

    sets.midcast['Divine Magic'] = set_combine(sets.midcast['Elemental Magic'], {
        body="Vanya Robe",
        feet="Medium's Sabots",
    })

    sets.midcast['Enhancing Magic'] = {
        main="Daybreak",
        sub="Ammurapi Shield",
        head=Me.GEO.AF.head,
        body="Mallquis Saio +2",
        legs=Me.GEO.AF.legs,
        hands=Me.GEO.AF.hands,
        feet=Me.GEO.AF.feet,
        ear1="Magnetic Earring",
        ear2="Andoaa Earring",
        ring1="Vertigo Ring",
        ring2="Murky Ring",
        waist="Siegel Sash",
    }

    sets.midcast.Stoneskin = set_combine(sets.midcast['Enhancing Magic'], {
        waist="Siegel Sash",
        legs="Shedir Seraweels",
        head="Umuthi Hat",
        neck="Nodens Gorget",
    })

    sets.midcast.Refresh = set_combine(sets.midcast['Enhancing Magic'], {
        head="Umuthi Hat",
    })

    sets.midcast.Aquaveil = set_combine(sets.midcast['Enhancing Magic'], {
        main="Vadose Rod",
        sub="Culminus",
        head="Umuthi Hat",
        hands="Agwu's Gages",
        waist="Embla Sash",
        legs="Shedir Seraweels",
    })

    sets.midcast.BarElement = set_combine(sets.precast.FC['Enhancing Magic'], {
        legs="Shedir Seraweels",
    })

    sets.midcast.Protect = set_combine(sets.midcast['Enhancing Magic'], {
        ring2="Sheltered Ring",
        ear1="Gifted Earring",
        ear2="Malignance Earring",
        waist="Embla Sash",
    })

    sets.midcast.Protectra = sets.midcast.Protect
    sets.midcast.Shell = sets.midcast.Protect
    sets.midcast.Shellra = sets.midcast.Protect

    sets.resting = {
        main="Chatoyant Staff",
        sub="Oneiros Grip",
        head="Nahtirah Hat",
        neck="Null Loop",
        ear1="Gifted Earring",
        ear2="Odnowa Earring +1",
        body=Me.GEO.AF.body,
        hands="Jhakri Cuffs +2",
        ring1="Vertigo Ring",
        ring2="Murky Ring",
        back="Archon Cape",
        legs="Assiduity Pants +1",
        feet="Jhakri Pigaches +2",
    }

    sets.idle = {
        main="Idris",
        sub="Genmei Shield",
        range="Dunna",
        ammo="empty",
        head=Me.GEO.Emp.head,
        neck="Elite Royal Collar",
        ear1="Alabaster Earring",
        ear2="Odnowa Earring +1",
        body=Me.GEO.Emp.body,
        hands=Me.GEO.Rel.hands,
        ring1="Archon Ring",
        ring2="Murky Ring",
        back="Archon Cape",
        waist="Fucho-no-Obi",
        legs="Assiduity Pants +1",
        feet=Me.GEO.Rel.feet,
    }

    sets.idle.PDT = set_combine(sets.idle, {
        main="Idris",
        sub="Genmei Shield",
        head="Nyame Helm",
        ear1="Genmei Earring",
        body="Nyame Mail",
        hands="Nyame Gauntlets",
        ring1="Vertigo Ring",
        ring2="Murky Ring",
        waist="Null Belt",
        legs="Nyame Flanchard",
        feet="Nyame Sollerets",
    })

    sets.idle.Pet = set_combine(sets.idle, {
        main="Idris",
        sub="Genmei Shield",
        head=Me.GEO.Emp.head,
        ear1="Handler's Earring",
        ear2="Handler's Earring +1",
        body=Me.GEO.AF.body,
        hands=Me.GEO.AF.hands,
        ring1="Vertigo Ring",
        ring2="Murky Ring",
        back="Nantosuelta's Cape",
        feet=Me.GEO.Rel.feet,
        waist="Null Belt",
        legs="Assiduity Pants +1",
        neck="Bagua Charm +1",
    })

    sets.idle.PDT.Pet = set_combine(sets.idle.Pet, {
        neck="Null Loop",
        body="Nyame Mail",
        legs="Nyame Flanchard",
    })

    local indi_idle = {
        main="Idris",
        back="Nantosuelta's Cape",
        legs=Me.GEO.Rel.legs,
        feet=Me.GEO.Emp.feet,
    }

    sets.idle.Indi = set_combine(sets.idle, indi_idle)
    sets.idle.Pet.Indi = set_combine(sets.idle.Pet, indi_idle)
    sets.idle.PDT.Indi = set_combine(sets.idle.PDT, indi_idle)
    sets.idle.PDT.Pet.Indi = set_combine(sets.idle.PDT.Pet, indi_idle)
    sets.idle.Weak = sets.idle.PDT

    sets.defense.PDT = {
        main="Idris",
        sub="Genmei Shield",
        head="Nyame Helm",
        neck="Null Loop",
        ear1="Alabaster Earring",
        ear2="Genmei Earring",
        body="Nyame Mail",
        hands="Nyame Gauntlets",
        ring1="Vertigo Ring",
        ring2="Murky Ring",
        back="Null Shawl",
        waist="Null Belt",
        legs="Nyame Flanchard",
        feet="Nyame Sollerets",
    }

    sets.defense.MDT = set_combine(sets.defense.PDT, {
        ear2="Odnowa Earring +1",
        ring2="Archon Ring",
        back="Null Shawl",
    })

    sets.defense.MEVA = {
        main="Daybreak",
        sub="Culminus",
        head="Agwu's Cap",
        neck="Null Loop",
        ear1="Alabaster Earring",
        ear2="Odnowa Earring +1",
        body="Agwu's Robe",
        hands="Agwu's Gages",
        ring1="Archon Ring",
        ring2="Shadow Ring",
        back="Null Shawl",
        waist="Null Belt",
        legs="Agwu's Slops",
        feet="Agwu's Pigaches",
    }

    sets.defense.PetPDT = sets.idle.PDT.Pet
    sets.defense.NukeLock = sets.midcast['Elemental Magic']
    sets.defense.GeoLock = sets.midcast.Geomancy.Indi

    sets.Kiting = {
        feet=Me.GEO.AF.feet,
        waist="Platinum Moogle Belt",
    }

    sets.PetHP = {
        head=Me.GEO.Rel.head,
        back="Nantosuelta's Cape",
    }

    sets.latent_refresh = {waist="Fucho-no-Obi"}
    sets.latent_refresh_grip = {sub="Oneiros Grip"}
    sets.DayIdle = {}
    sets.NightIdle = {}
    sets.HPDown = {}
    sets.buff.Doom = sets.buff.Doom or {}

    sets.engaged = {
        main="Idris",
        head="Nyame Helm",
        neck="Null Loop",
        ear1="Cessance Earring",
        ear2="Crepuscular Earring",
        body="Nyame Mail",
        hands="Nyame Gauntlets",
        ring1="Petrov Ring",
        ring2="Rajas Ring",
        back="Null Shawl",
        waist="Eschan Stone",
        legs="Nyame Flanchard",
        feet="Nyame Sollerets",
    }

    sets.engaged.DW = {}

    sets.RecoverMP = {}

    sets.MagicBurst = set_combine(sets.midcast['Divine Magic'], {
        main="Bunzi's Rod",
        sub="Ammurapi Shield",
        head="Agwu's Cap",
        body="Agwu's Robe",
        hands="Agwu's Gages",
        legs=Me.GEO.Emp.legs,
        feet=Me.GEO.Emp.feet,
        neck="Mizukage-no-Kubikazari",
        ring1="Locus Ring",
        ring2="Freke Ring",
    })

    sets.ResistantMagicBurst = sets.MagicBurst
    sets.buff.Sublimation = {waist="Embla Sash"}
    sets.buff.DTSublimation = {waist="Embla Sash"}

    sets.weapons.Idris = {
        main="Idris",
        sub="Genmei Shield",
    }

    sets.weapons.DualWeapons = {
        main="Cath Palug Hammer",
        sub="Vadose Rod",
    }

    sets.element = sets.element or {}
    sets.element.Fire = {}
    sets.element.Ice = {}
    sets.element.Wind = {}
    sets.element.Earth = {}
    sets.element.Water = {}
    sets.element.Thunder = {}
    sets.element.Light = {}
    sets.element.Dark = {}

    sets.RecoverBurst = sets.RecoverMP
    sets.ResistantRecoverBurst = sets.RecoverBurst
    sets.MaxTP = {}
end