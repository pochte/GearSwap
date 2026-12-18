
-- =========================================================
-- SMART AMMO
-- Shared GearSwap ammo handling.
--
-- Eligible jobs:
-- WAR, MNK, RDM, THF, PLD, DRK, BST, BRD,
-- RNG, SAM, NIN, DRG, BLU, COR, DNC, RUN
--
-- Rules:
--   IDLE:
--     Crepuscular Pebble
--
--   ENGAGED MELEE:
--     Mambo active     = Coiste Bodhar
--     Mambo inactive   = Crepuscular Pebble
--
--   ENGAGED RANGED:
--     Leave ammo alone.
--
--   SONG CASTING:
--     This library is not called by precast/midcast.
--     GearSwap handles the requested instrument.
--
-- Explicit ammo in engaged sets takes priority.
-- =========================================================

SmartAmmo = SmartAmmo or {}

SmartAmmo.Pebble = 'Crepuscular Pebble'
SmartAmmo.Coiste = 'Coiste Bodhar'

-- ---------------------------------------------------------
-- CHECK MAMBO
-- ---------------------------------------------------------

function SmartAmmo.has_mambo()
    return buffactive
        and buffactive['Mambo']
        and true
        or false
end

-- ---------------------------------------------------------
-- IDLE AMMO
-- ---------------------------------------------------------

function SmartAmmo.idle(equipSet)

    if type(equipSet) ~= 'table' then
        return equipSet
    end

    -- Always use the Pebble while idle.
    return set_combine(equipSet, {
        ammo = SmartAmmo.Pebble
    })
end

-- ---------------------------------------------------------
-- ENGAGED AMMO
-- ---------------------------------------------------------

function SmartAmmo.engaged(equipSet, rangedMode)

    if type(equipSet) ~= 'table' then
        return equipSet
    end

    -- Ranged combat owns its own ammunition.
    if rangedMode then
        return equipSet
    end

    -- Preserve explicitly selected ammo.
    if equipSet.ammo ~= nil then
        return equipSet
    end

    -- Select melee ammo based on Mambo.
    local ammo = SmartAmmo.has_mambo()
        and SmartAmmo.Coiste
        or SmartAmmo.Pebble

    return set_combine(equipSet, {
        ammo = ammo
    })
end

-- ---------------------------------------------------------
-- REFRESH EQUIPMENT
-- Call after Mambo gain/loss or a relevant mode change.
-- ---------------------------------------------------------

function SmartAmmo.refresh()

    if player then
        handle_equipping_gear(player.status)
    end
end
