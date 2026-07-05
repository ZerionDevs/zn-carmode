local driftMode = false
local nuiVisible = false

local function isPedInVehicle()
    local ped = PlayerPedId()
    return IsPedSittingInAnyVehicle(ped)
end

local function getVehicle()
    local ped = PlayerPedId()
    return GetVehiclePedIsIn(ped, false)
end

local function setMode(mode)
    driftMode = mode == 'drift'
    SendNUIMessage({ action = 'updateMode', mode = mode })
end

local function sendTopNotify(text)
    SendNUIMessage({ action = 'notify', text = text })
end

local function isDriverSeat()
    local ped = PlayerPedId()
    if not IsPedSittingInAnyVehicle(ped) then
        return false
    end

    local vehicle = GetVehiclePedIsIn(ped, false)
    local driver = GetPedInVehicleSeat(vehicle, -1)
    return driver == ped
end

local function toggleNui()
    nuiVisible = not nuiVisible
    SetNuiFocus(nuiVisible, nuiVisible)
    SendNUIMessage({ action = 'toggle', visible = nuiVisible })
    SendNUIMessage({ action = 'updateMode', mode = driftMode and 'drift' or 'normal' })
end

RegisterCommand('carmode', function()
    if not isDriverSeat() then
        sendTopNotify('You cannot open this setting because you are not driving')
        return
    end

    toggleNui()
end)

RegisterNUICallback('setMode', function(data, cb)
    if data.mode == 'drift' or data.mode == 'normal' then
        setMode(data.mode)
    end
    cb('ok')
end)

RegisterNUICallback('close', function(data, cb)
    nuiVisible = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'toggle', visible = false })
    cb('ok')
end)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)

        if isPedInVehicle() and driftMode then
            local vehicle = getVehicle()
            if vehicle ~= 0 then
                if IsControlPressed(0, 21) then -- SHIFT
                    SetVehicleReduceGrip(vehicle, true)
                    if IsControlPressed(0, 34) or IsControlPressed(0, 35) then -- A or D
                        local direction = IsControlPressed(0, 34) and -1.0 or 1.0
                        local speed = GetEntitySpeed(vehicle)
                        local forward = GetEntityForwardVector(vehicle)
                        local right = vector3(forward.y, -forward.x, 0.0)
                        local driftForce = 0.65 * speed
                        ApplyForceToEntity(vehicle, 1, right.x * driftForce * direction, right.y * driftForce * direction, 0.0, 0.0, 0.0, 0.0, false, true, true, false, false)
                    end
                else
                    SetVehicleReduceGrip(vehicle, false)
                end
            end
        end
    end
end)
