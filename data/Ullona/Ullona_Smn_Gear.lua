-- Ullona_Smn_Gear.lua
-- SMN gear setup.

Me = Me or {}
Me.SMN = Me.SMN or {}

Me.SMN.AF = {
    head = "Glyphic Horn +1",
    hands = "Glyphic Bracers +1",
    handsPlus3 = "Glyphic Bracers +3",
    legs = "Glyphic Spats +1",
    feet = "Glyph. Pigaches +1",
}

Me.SMN.Rel = {
    head = "Beckoner's Horn +2",
    body = "Beck. Doublet +2",
    hands = "Beck. Bracers +2",
    legs = "Beck. Spats +2",
    feet = "Beck. Pigaches +2",
}

Me.SMN.Emp = {
    body = "Convoker's Doublet +1",
    legs = "Convoker's Spats +1",
    feet = "Convoker's Pigaches +1",
}

function select_default_macro_book()
    set_macro_page(1, 7)
end

function user_job_setup()
    state.OffenseMode:options('Normal', 'Acc')
    state.CastingMode:options('Normal', 'Resistant', 'OccultAcumen')
    state.IdleMode:options('Normal', 'PDT')
    state.Weapons:options('None', 'Tumafyrig', 'Marquetry', 'Frazil')

    set_macro_page(1, 7)

    gear.perp_staff = {name = "Mpaca's Staff"}
    gear.shomonjijoe = {name = "Shomonjijoe +1"}
    gear.magic_jse_back = {
        name="Campestres's Cape",
        augments={'Pet: Mag. Acc.+7', 'Pet: "Mag.Atk.Bns."+7'}
    }
    gear.phys_jse_back = "Campestres's Cape"

    send_command('bind @` gs c cycle MagicBurst')
    send_command('bind ^\\ gs c toggle PactSpamMode')
    send_command('bind !pause gs c toggle AutoSubMode')
    send_command('bind ^q gs c set CastingMode OccultAcumen')
    send_command('bind !q gs c weapons default;gs c reset CastingMode')
    send_command('bind ^a gs c wheelavatar')

    -- Pet commands: Shift+1 = Assault, Shift+2 = Retreat, Shift+3 = Release.
    send_command('bind ~1 input /pet "Assault" <t>')
    send_command('bind ~2 input /pet "Retreat" <me>')
    send_command('bind ~3 input /pet "Release" <me>')
end

function user_job_unload()
    send_command('unbind @`')
    send_command('unbind ^\\')
    send_command('unbind !pause')
    send_command('unbind ^q')
    send_command('unbind !q')
    send_command('unbind ^a')
    send_command('unbind ~1')
    send_command('unbind ~2')
    send_command('unbind ~3')
end


function user_job_lockstyle()
    send_command('input /lockstyleset 7')
end

function init_gear_sets()
    -- Weapon modes

    sets.weapons = sets.weapons or {}
    sets.weapons.Tumafyrig = {main="Tumafyrig"}
    sets.weapons.Marquetry = {main="Marquetry Staff"}
    sets.weapons.Frazil = {main="Frazil Staff"}

    sets.TreasureHunter = set_combine(sets.TreasureHunter or {}, {
        feet = gear.merlinic_treasure_feet
    })

    -- Job abilities

    sets.precast.JA['Astral Flow'] = {head=Me.SMN.AF.head}

    sets.precast.JA['Elemental Siphon'] = {
        main="Tumafyrig",
        head=Me.SMN.Rel.head,
        body=Me.SMN.Rel.body,
        hands="Lamassu Mitts +1",
        legs=Me.SMN.Rel.legs,
        feet=Me.SMN.Rel.feet,
        neck="Incanter's Torque",
        ear1="Andoaa Earring",
        ring1="Evoker's Ring",
        ring2="Inyanga Ring",
        back="Conveyance Cape",
        waist="Lucidity Sash",
    }

    sets.precast.JA['Mana Cede'] = {hands=Me.SMN.Rel.hands}

    -- Blood Pact precast / delay reduction

    sets.precast.BloodPactWard = {
        ammo="Seraphicaller",
        head=Me.SMN.Rel.head,
        body=gear.shomonjijoe,
        hands=Me.SMN.AF.hands,
        legs=Me.SMN.AF.legs,
        feet=Me.SMN.AF.feet,
        neck="Caller's Pendant",
        ear1="Caller's Earring",
        back="Conveyance Cape",
    }

    sets.precast.BloodPactWard['Mewing Lullaby'] = set_combine(
        sets.precast.BloodPactWard, {
            head=Me.SMN.Rel.head,
            body=gear.shomonjijoe,
        }
    )

    sets.precast.BloodPactRage = sets.precast.BloodPactWard

    -- Fast Cast

    sets.precast.FC = {
        main="Mpaca's Staff",
        sub="Willpower Grip",
        head="Nahtirah Hat",
        body="Inyanga Jubbah +2",
        hands="SV Gauntlets +1",
        legs="Querkening Brais",
        feet="Regal Pumps",
        neck="Voltsurge Torque",
        ear1="Loquacious Earring",
        ear2="Malignance Earring",
        ring1="Naji's Loop",
        ring2="Kishar Ring",
        waist="Embla Sash",
    }

    sets.precast.FC.Cure = set_combine(sets.precast.FC, {
        main="Vadose Rod",
        sub="empty",
        ammo="Psilomene",
        head="Vanya Hood",
        hands="Bokwus Gloves",
        legs="Gyve Trousers",
        feet="Vanya Clogs",
        ear1="Loquacious Earring",
        ear2="Novia Earring",
        ring1="Lebeche Ring",
        ring2="Janniston Ring",
        back="Tempered Cape +1",
        waist="Acerbic Sash +1",
    })

    sets.precast.FC['Enhancing Magic'] = set_combine(sets.precast.FC, {
        hands="Bokwus Gloves",
        legs="Shedir Seraweels",
        feet="Medium's Sabots",
        ear1="Magnetic Earring",
        ear2="Andoaa Earring",
        ring2="Vertigo Ring",
        waist="Siegel Sash",
    })

    sets.precast.FC.Stoneskin = set_combine(sets.precast.FC['Enhancing Magic'], {
        head="Umuthi Hat",
        neck="Nodens Gorget",
        legs="Shedir Seraweels",
        waist="Siegel Sash",
    })

    sets.precast.FC.Impact = set_combine(sets.precast.FC, {
        head="empty",
        body="Twilight Cloak",
    })

    sets.precast.FC.Dispelga = set_combine(sets.precast.FC, {
        main="Daybreak",
        sub="Culminus",
    })

    sets.precast.Stoneskin = set_combine(sets.precast.FC, {
        waist="Siegel Sash",
        legs="Querkening Brais",
    })

    -- Weaponskills

    sets.precast.WS = {}

    -- Player midcast: healing / status removal

    sets.midcast.Cure = {
        main="Bunzi's Rod",
        head="Vanya Hood",
        body="Vrikodara Jupon",
        hands="Bokwus Gloves",
        legs="Gyve Trousers",
        feet="Vanya Clogs",
        neck="Nodens Gorget",
        ear1="Mendicant's Earring",
        ear2="Gifted Earring",
        ring1="Lebeche Ring",
        ring2="Janniston Ring",
    }

    sets.Self_Healing = {}
    sets.Cure_Received = {}
    sets.Self_Refresh = {}

    sets.midcast.Cursna = set_combine(sets.midcast.Cure, {
        hands="Bokwus Gloves",
        feet="Vanya Clogs",
        neck="Nodens Gorget",
        back="Tempered Cape +1",
        waist="Cornelia's Belt",
    })

    sets.midcast.StatusRemoval = set_combine(sets.midcast.FastRecast or {}, {
        sub="Clemency Grip",
    })

    -- Player midcast: summoning and nuking

    sets.midcast['Summoning Magic'] = {
        main="Tumafyrig",
        ammo="Seraphicaller",
        head=Me.SMN.Rel.head,
        body=Me.SMN.Rel.body,
        hands="Lamassu Mitts +1",
        legs=Me.SMN.Rel.legs,
        feet=Me.SMN.Rel.feet,
        neck="Incanter's Torque",
        ear1="Andoaa Earring",
        ear2="Beck. Earring +2",
        ring1="Evoker's Ring",
        ring2="Inyanga Ring",
        back="Conveyance Cape",
        waist="Lucidity Sash",
    }

    -- This set remains empty unless another part of the job file supplies
    -- the base Elemental Magic equipment.
    sets.midcast['Elemental Magic'] = sets.midcast['Elemental Magic'] or {}

    sets.midcast['Elemental Magic'].Resistant = set_combine(
        sets.midcast['Elemental Magic'], {
            main="Mpaca's Staff",
            head="Inyanga Tiara +2",
            neck="Incanter's Torque",
            waist="Null Belt",
            back="Null Shawl",
        }
    )

    sets.midcast['Elemental Magic'].OccultAcumen = set_combine(
        sets.midcast['Elemental Magic'], {
            main="Mpaca's Staff",
            neck="Incanter's Torque",
            waist="Acerbic Sash +1",
        }
    )

    sets.midcast.Impact = set_combine(
        sets.midcast['Elemental Magic'], {
            head="empty",
            body="Twilight Cloak",
        }
    )

    sets.midcast['Divine Magic'] = set_combine(
        sets.midcast['Elemental Magic'], {
            feet="Medium's Sabots",
            body="Vanya Robe",
        }
    )

    sets.midcast['Dark Magic'] = set_combine(
        sets.midcast['Elemental Magic'], {
            neck="Erra Pendant",
            ear1="Alabaster Earring",
            ear2="Malignance Earring",
            ring1="Crepuscular Ring",
            ring2="Evanescence Ring",
            back="Izdubar Mantle",
            waist="Eschan Stone",
        }
    )

    sets.midcast.Drain = set_combine(sets.midcast['Dark Magic'], {
        neck="Erra Pendant",
        waist="Fucho-no-Obi",
        feet="Merlinic Crackows",
    })

    sets.midcast.Aspir = sets.midcast.Drain
    sets.midcast.Stun = sets.midcast['Dark Magic']

    sets.midcast.Stun.Resistant = set_combine(sets.midcast.Stun, {
        main="Mpaca's Staff",
        neck="Incanter's Torque",
    })

    sets.midcast['Enfeebling Magic'] = {
        main="Mpaca's Staff",
        sub="Willpower Grip",
        head="Bunzi's Hat",
        body="Bunzi's Robe",
        legs="Bunzi's Pants",
        feet="Bunzi's Sabots",
        hands="Bunzi's Gloves",
        neck="Null Loop",
        ear1="Malignance Earring",
        ear2="Crepuscular Earring",
        ring1="Inyanga Ring",
        ring2="Crepuscular Ring",
        waist="Null Belt",
        back="Null Shawl",
    }

    sets.midcast['Enfeebling Magic'].Resistant = set_combine(
        sets.midcast['Enfeebling Magic'], {
            main="Mpaca's Staff",
            neck="Incanter's Torque",
            waist="Null Belt",
        }
    )

    sets.midcast.Dia = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
    sets.midcast.Diaga = sets.midcast.Dia
    sets.midcast['Dia II'] = sets.midcast.Dia
    sets.midcast.Bio = sets.midcast.Dia
    sets.midcast['Bio II'] = sets.midcast.Dia

    -- Enhancing magic

    sets.midcast['Enhancing Magic'] = {
        main="Daybreak",
        sub="Ammurapi Shield",
        ammo="Psilomene",
        head="Umuthi Hat",
        body="Bunzi's Robe",
        hands="Bokwus Gloves",
        legs="Shedir Seraweels",
        feet="Regal Pumps",
        neck="Incanter's Torque",
        ear1="Andoaa Earring",
        ear2="Gifted Earring",
        back="Izdubar Mantle",
        waist="Embla Sash",
    }

    sets.midcast.Refresh = set_combine(sets.midcast['Enhancing Magic'], {
        head="Umuthi Hat",
    })

    sets.midcast.Regen = set_combine(sets.midcast['Enhancing Magic'], {
        main="Bolelabunga",
        feet="Bunzi's Sabots",
    })

    sets.midcast.Aquaveil = set_combine(sets.midcast['Enhancing Magic'], {
        main="Vadose Rod",
        sub="Culminus",
        legs="Shedir Seraweels",
    })

    sets.midcast.BarElement = set_combine(sets.precast.FC['Enhancing Magic'], {
        legs="Shedir Seraweels",
    })

    -- Pet Blood Pact wards

    sets.midcast.Pet = sets.midcast.Pet or {}

    sets.midcast.Pet.BloodPactWard = {
        main="Tumafyrig",
        ammo="Seraphicaller",
        head=Me.SMN.Rel.head,
        body=Me.SMN.Rel.body,
        hands=Me.SMN.AF.handsPlus3,
        legs=Me.SMN.Rel.legs,
        feet=Me.SMN.Rel.feet,
        neck="Incanter's Torque",
        ear1="Andoaa Earring",
        ear2="Beck. Earring +2",
        ring1="Evoker's Ring",
        ring2="Fervor Ring",
        back="Conveyance Cape",
        waist="Lucidity Sash",
    }

    sets.midcast.Pet.DebuffBloodPactWard = {
        main="Marquetry Staff",
        ammo="Seraphicaller",
        head="Bunzi's Hat",
        body="Bunzi's Robe",
        hands="Lamassu Mitts +1",
        legs="Bunzi's Pants",
        feet="Bunzi's Sabots",
        neck="Adad Amulet",
        ear1="Lugalbanda Earring",
        ear2="Beck. Earring +2",
        ring1="C. Palug Ring",
        ring2="Murky Ring",
        back=gear.magic_jse_back,
        waist="Regal Belt",
    }

    sets.midcast.Pet.DebuffBloodPactWard.Acc =
        sets.midcast.Pet.DebuffBloodPactWard

    -- Pet Blood Pact rage: physical and magical

    sets.midcast.Pet.PhysicalBloodPactRage = {
        main="Tumafyrig",
        ammo="Seraphicaller",
        head=Me.SMN.Rel.head,
        body=Me.SMN.Emp.body,
        hands=Me.SMN.Rel.hands,
        legs=Me.SMN.Emp.legs,
        feet=Me.SMN.Emp.feet,
        neck="Shulmanu Collar",
        ear1="Lugalbanda Earring",
        ear2="Beck. Earring +2",
        ring1="C. Palug Ring",
        ring2="Murky Ring",
        back=gear.phys_jse_back,
        waist="Regal Belt",
    }

    sets.midcast.Pet.PhysicalBloodPactRage.AM = set_combine(
        sets.midcast.Pet.PhysicalBloodPactRage, {
            body="Bunzi's Robe",
            feet="Bunzi's Sabots",
        }
    )

    sets.midcast.Pet.PhysicalBloodPactRage.Acc = set_combine(
        sets.midcast.Pet.PhysicalBloodPactRage, {
            body="Bunzi's Robe",
            hands="Bunzi's Gloves",
            legs=Me.SMN.Emp.legs,
            feet="Bunzi's Sabots",
            neck="Adad Amulet",
        }
    )

    sets.midcast.Pet.MagicalBloodPactRage = {
        main="Frazil Staff",
        ammo="Seraphicaller",
        head="Bunzi's Hat",
        body=gear.shomonjijoe,
        hands="Asteria's Mitts +1",
        legs="Enticer's Pants",
        feet="Bunzi's Sabots",
        neck="Adad Amulet",
        ear1="Lugalbanda Earring",
        ear2="Beck. Earring +2",
        ring1="C. Palug Ring",
        ring2="Murky Ring",
        back=gear.magic_jse_back,
        waist="Regal Belt",
    }

    sets.midcast.Pet.MagicalBloodPactRage.Acc = set_combine(
        sets.midcast.Pet.MagicalBloodPactRage, {
            main="Marquetry Staff",
            body="Bunzi's Robe",
            hands="Bunzi's Gloves",
            legs="Bunzi's Pants",
            feet="Bunzi's Sabots",
        }
    )

    sets.midcast.Pet.MagicalBloodPactRage.Ifrit = set_combine(
        sets.midcast.Pet.MagicalBloodPactRage, {
            ring2="Fervor Ring",
        }
    )

    -- Spirit spells are ordinary pet spell midcasts, not Blood Pacts.

    sets.midcast.Pet.WhiteMagic = {
        legs=Me.SMN.AF.legs,
    }

    sets.midcast.Pet['Elemental Magic'] = set_combine(
        sets.midcast.Pet.MagicalBloodPactRage, {
            legs=Me.SMN.AF.legs,
        }
    )

    sets.midcast.Pet['Elemental Magic'].Resistant = set_combine(
        sets.midcast.Pet['Elemental Magic'], {
            main="Marquetry Staff",
            body="Bunzi's Robe",
            head="Bunzi's Hat",
            hands="Bunzi's Gloves",
            legs="Bunzi's Pants",
            feet="Bunzi's Sabots",
        }
    )

    sets.midcast.Pet.Impact = sets.midcast.Pet.DebuffBloodPactWard

    -- Idle / perpetuation

    sets.idle = {
        main="Mpaca's Staff",
        sub="Willpower Grip",
        ammo="Crepuscular Pebble",
        head=Me.SMN.Rel.head,
        body=gear.shomonjijoe,
        hands="Asteria's Mitts +1",
        legs="Assid. Pants +1",
        feet=Me.SMN.Rel.feet,
        neck="Elite Royal Collar",
        ear1="Alabaster Earring",
        ear2="Beck. Earring +2",
        ring1="Evoker's Ring",
        ring2="Inyanga Ring",
        back="Conveyance Cape",
        waist="Regal Belt",
    }

    sets.idle.PDT = {
        main="Malignance Pole",
        sub="Willpower Grip",
        ammo="Crepuscular Pebble",
        head="Nyame Helm",
        body="Nyame Mail",
        hands="Nyame Gauntlets",
        legs="Nyame Flanchard",
        feet="Nyame Sollerets",
        neck="Elite Royal Collar",
        ear1="Alabaster Earring",
        ear2="Odnowa Earring +1",
        ring1="Murky Ring",
        ring2="Inyanga Ring",
        back="Archon Cape",
        waist="Null Belt",
    }

    sets.idle.Avatar = {
        main="Mpaca's Staff",
        sub="Oneiros Grip",
        ammo="Seraphicaller",
        head=Me.SMN.Rel.head,
        body=Me.SMN.Rel.body,
        hands=Me.SMN.Rel.hands,
        legs="Assid. Pants +1",
        feet=Me.SMN.Rel.feet,
        neck="Null Loop",
        ear1="Handler's Earring +1",
        ear2="Handler's Earring",
        ring1="Evoker's Ring",
        ring2="Inyanga Ring",
        back="Conveyance Cape",
        waist="Regal Belt",
    }

    sets.idle.PDT.Avatar = set_combine(sets.idle.Avatar, {
        main="Malignance Pole",
        body=gear.shomonjijoe,
        head="Nyame Helm",
        hands=Me.SMN.Rel.hands,
        legs="Nyame Flanchard",
        feet="Nyame Sollerets",
        neck="Adad Amulet",
        ear1="Odnowa Earring +1",
        ear2="Beck. Earring +2",
        ring1="Murky Ring",
        back="Archon Cape",
        waist="Regal Belt",
    })

    sets.idle.Spirit = set_combine(sets.idle.Avatar, {
        body=gear.shomonjijoe,
        ear1="Alabaster Earring",
        ear2="Odnowa Earring +1",
        waist="Fucho-no-Obi",
    })

    sets.idle.PDT.Spirit = set_combine(sets.idle.PDT.Avatar, {
        feet="Battlecast Gaiters",
    })

    sets.idle.Avatar.Favor = set_combine(sets.idle.Avatar, {
        head=Me.SMN.Rel.head,
        body=gear.shomonjijoe,
        hands=Me.SMN.Rel.hands,
        legs="Assid. Pants +1",
        feet=Me.SMN.Rel.feet,
        waist="Lucidity Sash",
    })

    sets.idle.Avatar.Engaged = {
        main="Tumafyrig",
        sub="Oneiros Grip",
        ammo="Seraphicaller",
        head=Me.SMN.Rel.head,
        body=Me.SMN.Rel.body,
        hands=Me.SMN.Rel.hands,
        legs="Assid. Pants +1",
        feet=Me.SMN.Rel.feet,
        neck="Shulmanu Collar",
        ear1="Lugalbanda Earring",
        ear2="Beck. Earring +2",
        ring1="Evoker's Ring",
        ring2="C. Palug Ring",
        back=gear.phys_jse_back,
        waist="Regal Belt",
    }

    sets.idle.Avatar.Engaged.Carbuncle = set_combine(
        sets.idle.Avatar.Engaged, {
            hands="Asteria's Mitts +1",
        }
    )

    sets.idle.Avatar.Engaged['Cait Sith'] = set_combine(
        sets.idle.Avatar.Engaged, {
            hands="Lamassu Mitts +1",
        }
    )

    -- Avatar perpetuation / refresh

    sets.perp = set_combine(sets.idle.Avatar, {
        main="Mpaca's Staff",
        head=Me.SMN.Rel.head,
        body=gear.shomonjijoe,
        hands=Me.SMN.Rel.hands,
        legs="Assid. Pants +1",
        feet=Me.SMN.Rel.feet,
        ring1="Evoker's Ring",
        waist="Lucidity Sash",
    })

    sets.perp.Day = {}
    sets.perp.Weather = {}

    sets.perp.Carbuncle = set_combine(sets.perp, {
        hands="Asteria's Mitts +1",
    })

    sets.perp.Diabolos = set_combine(sets.perp, {
        waist="Diabolos's Rope",
    })

    sets.perp.Alexander = sets.midcast.Pet.BloodPactWard
    sets.perp.staff_and_grip = {}

    -- Defense / movement / latent

    sets.defense.PDT = sets.idle.PDT

    sets.defense.MDT = {
        main="Malignance Pole",
        sub="Willpower Grip",
        ammo="Crepuscular Pebble",
        head="Nyame Helm",
        body="Nyame Mail",
        hands="Nyame Gauntlets",
        legs="Nyame Flanchard",
        feet="Nyame Sollerets",
        neck="Null Loop",
        ear1="Alabaster Earring",
        ear2="Odnowa Earring +1",
        ring1="Murky Ring",
        ring2="Inyanga Ring",
        back="Archon Cape",
        waist="Platinum Moogle Belt",
    }

    sets.defense.MEVA = {
        main="Daybreak",
        sub="Genmei Shield",
        ammo="Crepuscular Pebble",
        head="Bunzi's Hat",
        body="Bunzi's Robe",
        hands="Bunzi's Gloves",
        legs="Bunzi's Pants",
        feet="Bunzi's Sabots",
        neck="Null Loop",
        ear1="Alabaster Earring",
        ear2="Odnowa Earring +1",
        ring1="Murky Ring",
        ring2="Inyanga Ring",
        back="Null Shawl",
        waist="Null Belt",
    }

    sets.Kiting = set_combine(sets.idle.Avatar, {
        feet="Herald's Gaiters",
        waist="Platinum Moogle Belt",
    })

    sets.latent_refresh = {waist="Fucho-no-Obi"}
    sets.latent_refresh_grip = {sub="Oneiros Grip"}
    sets.DayIdle = {}
    sets.NightIdle = {}
    sets.HPDown = {}

    -- Buff / utility sets

    sets.buff.Doom = set_combine(sets.buff.Doom or {}, {})
    sets.buff.Sleep = {}
    sets.buff.Sublimation = {waist="Embla Sash"}
    sets.buff.DTSublimation = {waist="Embla Sash"}

    -- Custom mode placeholders expected by SMN.lua

    sets.engaged = {}

    sets.element = sets.element or {}
    sets.element.Fire = {}
    sets.element.Ice = {}
    sets.element.Wind = {}
    sets.element.Earth = {}
    sets.element.Water = {}
    sets.element.Thunder = {}
    sets.element.Light = {}
    sets.element.Dark = {}

    sets.MagicBurst = set_combine(sets.midcast['Elemental Magic'], {
        neck="Mizukage-no-Kubikazari",
        ring1="Locus Ring",
        ring2="Freke Ring",
    })

    sets.RecoverMP = {}
    sets.RecoverBurst = set_combine(sets.RecoverMP, {})
    sets.ResistantRecoverBurst = set_combine(sets.RecoverBurst, {})
    sets.MaxTP = {}
end