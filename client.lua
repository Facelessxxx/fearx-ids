local showIDs = false

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        
        if IsControlPressed(0, 20) then
            showIDs = true
        else
            showIDs = false
        end
        
        if showIDs then
            local players = GetActivePlayers()
            
            for _, player in ipairs(players) do
                local ped = GetPlayerPed(player)
                local coords = GetEntityCoords(ped)
                local playerCoords = GetEntityCoords(PlayerPedId())
                local distance = #(playerCoords - coords)
                
                if distance <= 10.0 then
                    local x, y, z = table.unpack(coords)
                    local serverId = GetPlayerServerId(player)
                    
                    DrawText3D(x, y, z + 1.0, "ID: " .. serverId)
                end
            end
        end
    end
end)

function DrawText3D(x, y, z, text)
    local onScreen, _x, _y = World3dToScreen2d(x, y, z)
    local px, py, pz = table.unpack(GetGameplayCamCoords())
    local dist = #(vector3(px, py, pz) - vector3(x, y, z))
    
    local scale = (1 / dist) * 2
    local fov = (1 / GetGameplayCamFov()) * 100
    scale = scale * fov
    
    if onScreen then
        SetTextScale(0.0 * scale, 0.55 * scale)
        SetTextFont(4)
        SetTextProportional(1)
        SetTextColour(255, 255, 255, 255)
        SetTextDropshadow(0, 0, 0, 0, 255)
        SetTextEdge(2, 0, 0, 0, 150)
        SetTextDropShadow()
        SetTextOutline()
        SetTextEntry("STRING")
        SetTextCentre(1)
        AddTextComponentString(text)
        DrawText(_x, _y)
    end
end
