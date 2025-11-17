local showCoordinates = false

-- Command to toggle coordinate display
RegisterCommand('coordinates', function(source, args, rawCommand)
    showCoordinates = not showCoordinates
    
    if showCoordinates then
        TriggerEvent('chat:addMessage', {
            color = {0, 255, 0},
            multiline = true,
            args = {"Coordinates", "Coordinate display enabled"}
        })
    else
        TriggerEvent('chat:addMessage', {
            color = {255, 0, 0},
            multiline = true,
            args = {"Coordinates", "Coordinate display disabled"}
        })
    end
end, false)

-- Main thread to display coordinates
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        
        if showCoordinates then
            local playerPed = PlayerPedId()
            local coords = GetEntityCoords(playerPed)
            local heading = GetEntityHeading(playerPed)
            
            -- Format coordinates to 2 decimal places
            local x = math.floor(coords.x * 100) / 100
            local y = math.floor(coords.y * 100) / 100
            local z = math.floor(coords.z * 100) / 100
            local h = math.floor(heading * 100) / 100
            
            -- Display coordinates on screen
            DrawTxt(0.015, 0.25, 1.0, 1.0, 0.4, 
                "X: " .. x .. "\n" ..
                "Y: " .. y .. "\n" ..
                "Z: " .. z .. "\n" ..
                "Heading: " .. h,
                255, 255, 255, 255)
        end
    end
end)

-- Function to draw text on screen
function DrawTxt(x, y, width, height, scale, text, r, g, b, a)
    SetTextFont(0)
    SetTextProportional(0)
    SetTextScale(scale, scale)
    SetTextColour(r, g, b, a)
    SetTextDropShadow(0, 0, 0, 0, 255)
    SetTextEdge(1, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextEntry("STRING")
    AddTextComponentString(text)
    DrawText(x, y)
end
