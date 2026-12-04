local ROLL_COOLDOWN = 2 -- seconds between rolls per player
local BROADCAST_RADIUS = 20.0 -- meters
local DISPLAY_DURATION = 5000 -- milliseconds
local lastRoll = {}

math.randomseed(os.time() + GetGameTimer())

AddEventHandler('playerDropped', function()
    lastRoll[source] = nil
end)

RegisterNetEvent('hex_dice:requestRoll', function()
    local src = source
    local now = os.time()

    if lastRoll[src] and (now - lastRoll[src]) < ROLL_COOLDOWN then
        return
    end
    lastRoll[src] = now

    local ped = GetPlayerPed(src)
    if not ped or ped == 0 then return end

    local origin = GetEntityCoords(ped)
    local result = math.random(1, 20)
    local playerName = GetPlayerName(src) or ('Player ' .. tostring(src))

    local payload = {
        player = playerName,
        roll = result,
        duration = DISPLAY_DURATION
    }

    -- Include the roller and every connected player within range.
    for _, playerId in ipairs(GetPlayers()) do
        local target = tonumber(playerId)
        local targetPed = GetPlayerPed(target)

        if targetPed and targetPed ~= 0 then
            local targetCoords = GetEntityCoords(targetPed)
            if #(targetCoords - origin) <= BROADCAST_RADIUS then
                TriggerClientEvent('hex_dice:showResult', target, payload)
            end
        end
    end
end)
