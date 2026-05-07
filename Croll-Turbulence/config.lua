Config = Config or {}

-- How often to re-apply natives while you are in a matching aircraft (ms).
-- Higher = slightly less CPU; lower = more resilient if the game resets scalars.
Config.ApplyIntervalMs = 100

Config.Heli = {
    enabled = true,
    turbulenceScalar = 0.0,
    -- Extra stability (optional). Set to nil to skip calling this native.
    rollPitchYawMult = 0.0,
}

Config.Plane = {
    enabled = true,
    turbulenceMultiplier = 0.0,
}

-- When the resource stops, try to restore defaults on the last vehicle you were in.
Config.RestoreOnStop = true
