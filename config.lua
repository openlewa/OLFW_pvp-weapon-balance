Config = {}

Config.CloseRange = 20.0
Config.MidRange = 55.0

Config.DefaultProfile = {
    recoil = 1.0,
    damageClose = 1.0,
    damageFar = 0.85,
    adsMoveRate = 0.9
}

Config.GroupProfiles = {
    -- Pistols
    [416676503] = { recoil = 1.15, damageClose = 1.0, damageFar = 0.75, adsMoveRate = 0.95 },
    -- SMGs
    [3337201093] = { recoil = 1.05, damageClose = 0.95, damageFar = 0.70, adsMoveRate = 0.90 },
    -- Rifles
    [970310034] = { recoil = 1.20, damageClose = 1.05, damageFar = 0.80, adsMoveRate = 0.85 },
    -- Shotguns
    [860033945] = { recoil = 1.35, damageClose = 1.10, damageFar = 0.45, adsMoveRate = 0.82 },
    -- Snipers
    [3082541095] = { recoil = 1.40, damageClose = 1.10, damageFar = 1.05, adsMoveRate = 0.78 },
    -- Heavy
    [2725924767] = { recoil = 1.25, damageClose = 1.05, damageFar = 0.70, adsMoveRate = 0.80 }
}
