--// REMOTE EVENT LOOP TOGGLE

_G.RemoteSpam = not _G.RemoteSpam

local Players = game:GetService("Players")
local player = Players.LocalPlayer

--// SI SE APAGA
if not _G.RemoteSpam then
    if _G.RemoteLoop then
        _G.RemoteLoop = false
    end
    return
end

_G.RemoteLoop = true

task.spawn(function()

    while _G.RemoteLoop do
        task.wait(0.01)

        local character = player.Character
        if not character then
            continue
        end

        local remote = character:FindFirstChild("RemoteEvent")
        if not remote then
            continue
        end

        pcall(function()
            remote:FireServer(true)
        end)
    end
end)
