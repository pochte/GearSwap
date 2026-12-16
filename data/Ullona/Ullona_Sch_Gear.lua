-- Ullona_Sch_Gear.lua
-- SCH gear setup.

-- Centralized SCH REM gear.
Me = Me or {}
Me.SCH = Me.SCH or {}

Me.SCH.AF = {
    body = "Academic's Gown",
}

Me.SCH.Rel = {
    body = "Pedagogy Gown",
    legs = "Pedagogy Pants",
    feet = "Peda. Loafers",
}

Me.SCH.Emp = {
    head = "Arbatel Bonnet +1",
    hands = "Arbatel Bracers +1",
    legs = "Arbatel Pants +1",
    feet = "Arbatel Loafers +1",
}

function user_job_setup()
    state.OffenseMode:options('Normal')
    state.CastingMode:options('Normal', 'Resistant', 'MB', 'MB Resistant', '9k')
    state.IdleMode:options('Normal', 'PDT')
    state.HybridMode:options('Normal', 'PDT')
    state.PhysicalDefenseMode:options('PDT')
    state.MagicalDefenseMode:options('MDT')
    state.ResistDefenseMode:options('MEVA')
    state.Weapons:options('None', 'Default', 'Mpaca', 'Daybreak')

    gear.nuke_jse_back = "Izdubar Mantle"
    -- get: Lugh's Cape {'INT+20','Mag. Acc+20 /Mag. Dmg.+20','"Mag.Atk.Bns."+10'}

    gear.obi_cure_back = "Tempered Cape +1"
    gear.obi_cure_waist = "Hachirin-no-Obi"

    gear.obi_low_nuke_waist = "Hachirin-no-Obi"
    gear.obi_high_nuke_waist = "Hachirin-no-Obi"

    set_macro_page(1, 8)

    -- Keybinds
    send_command('bind ^` gs c cycle ElementalMode')
    send_command('bind @` gs c cycle MagicBurstMode')
    send_command('bind ^q gs c set CastingMode OccultAcumen')
    send_command('bind !q gs c weapons default;gs c reset CastingMode')
    send_command('bind @f10 gs c cycle RecoverMode')
    send_command('bind @f8 gs c toggle AutoNukeMode')
    send_command('bind !pause gs c toggle AutoSubMode')
    send_command('bind @^` input /ja "Parsimony" DIL0