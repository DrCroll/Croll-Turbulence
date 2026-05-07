local lastVehicle = 0

local function isHeliVehicle(vehicle)
    return IsThisModelAHeli(GetEntityModel(vehicle))
end

local function isPlaneVehicle(vehicle)
    return IsThisModelAPlane(GetEntityModel(vehicle))
end

local function applyHeli(vehicle)
    if not Config.Heli.enabled then
        return
    end
    SetHeliTurbulenceScalar(vehicle, Config.Heli.turbulenceScalar)
    local rpy = Config.Heli.rollPitchYawMult
    if rpy ~= nil then
        SetHelicopterRollPitchYawMult(vehicle, rpy)
    end
end

local function applyPlane(vehicle)
    if not Config.Plane.enabled then
        return
    end
    SetPlaneTurbulenceMultiplier(vehicle, Config.Plane.turbulenceMultiplier)
end

local function applyAircraft(vehicle)
    if vehicle == 0 or not DoesEntityExist(vehicle) then
        return
    end
    if isHeliVehicle(vehicle) then
        applyHeli(vehicle)
    elseif isPlaneVehicle(vehicle) then
        applyPlane(vehicle)
    end
end

local function restoreDefaults(vehicle)
    if vehicle == 0 or not DoesEntityExist(vehicle) then
        return
    end
    if isHeliVehicle(vehicle) then
        SetHeliTurbulenceScalar(vehicle, 1.0)
        if Config.Heli.rollPitchYawMult ~= nil then
            SetHelicopterRollPitchYawMult(vehicle, 1.0)
        end
    elseif isPlaneVehicle(vehicle) then
        SetPlaneTurbulenceMultiplier(vehicle, 1.0)
    end
end

CreateThread(function()
    local idleWait = 750

    while true do
        local ped = PlayerPedId()
        local inVehicle = IsPedInAnyVehicle(ped, false)
        local vehicle = inVehicle and GetVehiclePedIsIn(ped, false) or 0

        if inVehicle and vehicle ~= 0 then
            local heli = isHeliVehicle(vehicle)
            local plane = isPlaneVehicle(vehicle)
            if heli or plane then
                lastVehicle = vehicle
                applyAircraft(vehicle)
                Wait(math.max(0, Config.ApplyIntervalMs or 100))
            else
                lastVehicle = 0
                Wait(idleWait)
            end
        else
            lastVehicle = 0
            Wait(idleWait)
        end
    end
end)

AddEventHandler('onResourceStop', function(resourceName)
    if resourceName ~= GetCurrentResourceName() then
        return
    end
    if not Config.RestoreOnStop then
        return
    end
    restoreDefaults(lastVehicle)
end)
