local Field = "Pepper Patch"
local Speed = 45

function getStatus()
    local s, t, sc = 0, 0, false
    for _, v in pairs(game.Players.LocalPlayer.PlayerGui.Main.Buffs:GetChildren()) do
        if v.Name == "BuffIcon" and v:FindFirstChild("ImageLabel") then
            if v.ImageLabel.Image == "rbxassetid://6030799965" then
                s = tonumber(v.StackText.Text) or 1
                t = v.Cooldown.Size.Y.Scale
                if v.ImageLabel.ImageColor3.r > 0.8 then sc = true end
            end
        end
    end
    return s, t, sc
end

spawn(function()
    while task.wait(0.1) do
        local char = game.Players.LocalPlayer.Character
        local hum = char and char:FindFirstChild("Humanoid")
        local targets = workspace.Targets:GetChildren()
        local stack, time, sc = getStatus()
        if hum then
            hum.WalkSpeed = Speed
            if sc or (stack >= 10 and time < 0.5) then
                if #targets > 0 then hum:MoveTo(targets[#targets].Position) end
            elseif #targets > 0 then
                for i=1,#targets do hum:MoveTo(targets[i].Position) task.wait(0.3) end
            else
                local f = workspace.FlowerZones:FindFirstChild(Field)
                if f then hum:MoveTo(f.Position + Vector3.new(math.cos(tick())*20,0,math.sin(tick())*20)) end
            end
        end
    end
end)

spawn(function()
    while true do
        game.ReplicatedStorage.Events.PlayerAbilityEvent:FireServer("Stinger")
        local stats = game.Players.LocalPlayer.CoreStats
        if stats.Pollen.Value / stats.Capacity.Value > 0.9 then
            game.ReplicatedStorage.Events.PlayerAbilityEvent:FireServer("Micro-Converter")
        end
        task.wait(10)
    end
end)
