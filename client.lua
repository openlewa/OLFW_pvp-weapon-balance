local function getProfile(weapon)
    local weaponGroup = GetWeapontypeGroup(weapon)
    return Config.GroupProfiles[weaponGroup] or Config.DefaultProfile
end

local function getDistanceDamageMultiplier(profile)
    if not IsPlayerFreeAiming(cache.playerId) then
        return profile.damageClose
    end

    local aiming, entity = GetEntityPlayerIsFreeAimingAt(cache.playerId)
    if not aiming or entity == 0 then
        return profile.damageClose
    end

    local sourceCoords = GetEntityCoords(cache.ped)
    local targetCoords = GetEntityCoords(entity)
    local dist = #(sourceCoords - targetCoords)

    if dist <= Config.CloseRange then
        return profile.damageClose
    end

    if dist >= Config.MidRange then
        return profile.damageFar
    end

    local t = (dist - Config.CloseRange) / (Config.MidRange - Config.CloseRange)
    return profile.damageClose + (profile.damageFar - profile.damageClose) * t
end

CreateThread(function()
    while true do
        local weapon = GetSelectedPedWeapon(cache.ped)

        if weapon ~= `WEAPON_UNARMED` then
            local profile = getProfile(weapon)
            local damageMultiplier = getDistanceDamageMultiplier(profile)

            local recoil = profile.recoil
            if GetResourceState('pvp-fitness') == 'started' then
                recoil = recoil * (exports['pvp-fitness']:GetRecoilMultiplier() or 1.0)
            end
            SetWeaponRecoilShakeAmplitude(weapon, recoil)
            SetWeaponDamageModifierThisFrame(weapon, damageMultiplier)

            if IsPlayerFreeAiming(cache.playerId) then
                SetPedMoveRateOverride(cache.ped, profile.adsMoveRate)
            end
        end

        Wait(0)
    end
end)
