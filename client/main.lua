local strobing = false
local generation = 0

RegisterCommand(Config.Command, function()
    generation = generation + 1

    if strobing then
        strobing = false
        return
    end

    local ped = PlayerPedId()

    if IsEntityDead(ped) or not IsPedArmed(ped, 4) then
        return
    end

    local weapon = GetSelectedPedWeapon(ped)
    local session = generation

    strobing = true

    CreateThread(function()
        while strobing and session == generation do
            if PlayerPedId() ~= ped
                or IsEntityDead(ped)
                or GetSelectedPedWeapon(ped) ~= weapon
                or IsPedInAnyVehicle(ped, false) then
                break
            end

            SetControlNormal(0, 54, 1.0)
            Wait(0)
            SetControlNormal(0, 54, 0.0)

            Wait(Config.FlashInterval)
        end

        if session == generation then
            strobing = false
        end
    end)
end, false)

RegisterKeyMapping(Config.Command, 'Toggle Tactical Flashlight', 'keyboard', Config.Keybind)