RegisterCommand('roll', function()
    TriggerServerEvent('hex_dice:requestRoll')
end, false)

RegisterNetEvent('hex_dice:showResult', function(data)
    SendNUIMessage({
        action = 'show',
        player = data.player,
        roll = data.roll,
        duration = data.duration or 5000
    })
end)
