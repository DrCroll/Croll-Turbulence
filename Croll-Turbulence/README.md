# Croll-Turbulence

Standalone, open-source FiveM resource that disables (or reduces) **plane and helicopter turbulence** while you are inside the aircraft.

## Features

- **Standalone**: no framework required (works with Qbox/QBCore/ESX/Standalone)
- **Helicopters**:
  - `SetHeliTurbulenceScalar(vehicle, value)`
  - optional extra stability via `SetHelicopterRollPitchYawMult(vehicle, value)`
- **Planes**:
  - `SetPlaneTurbulenceMultiplier(vehicle, value)`
- **Lightweight**: only runs while you are in a plane/heli and re-applies on a configurable interval
- **Open Source**: MIT licensed

## Installation

1. Put the folder in your resources directory:
   - `resources/[SCRIPTS]/[addons]/`
2. Add to your `server.cfg`:

```
ensure Croll-Turbulence
```

## Configuration

Edit `config.lua`:

- **Apply interval**
  - `Config.ApplyIntervalMs` (default `100`)
- **Helicopters**
  - `Config.Heli.enabled`
  - `Config.Heli.turbulenceScalar` (default `0.0`)
  - `Config.Heli.rollPitchYawMult` (default `0.0`, set to `nil` to disable this native)
- **Planes**
  - `Config.Plane.enabled`
  - `Config.Plane.turbulenceMultiplier` (default `0.0`)
- **Cleanup**
  - `Config.RestoreOnStop` (default `true`) attempts to restore multipliers on resource stop

## How it works

Client-side loop checks the vehicle you are currently in:

- If it’s a helicopter (`IsThisModelAHeli`) it applies your heli settings.
- If it’s a plane (`IsThisModelAPlane`) it applies your plane settings.
- Otherwise it sleeps longer and does nothing.
