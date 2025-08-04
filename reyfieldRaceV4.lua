-- ✅ Load Rayfield UI
local Rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Rayfield/main/source"))()

-- ✅ Cài đặt cửa sổ chính
local Window = Rayfield:CreateWindow({
    Name = "🔥 Race V4 GUI | Obii F",
    LoadingTitle = "Race V4 Loading...",
    LoadingSubtitle = "UI Đang Tải...",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "RaceV4",
        FileName = "RaceV4_Config"
    }
})

-- ✅ Tạo Tab Race
local RaceTab = Window:CreateTab("🏁 Race V4", 4483362458)
RaceTab:CreateSection("🔁 Auto System")

-- ========== ⚙️ Teleport ==========
RaceTab:CreateButton({
    Name = "Temple of Time",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(28286, 14895, 102))
        wait(0.2)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(28286, 14950, 102)
    end
})

RaceTab:CreateButton({
    Name = "Mua Gear + Kéo Cần",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("ActivateLever")
        wait(0.5)
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyRaceV4Gear")
    end
})

RaceTab:CreateButton({
    Name = "Đến Cửa Trial Race",
    Callback = function()
        local race = game.Players.LocalPlayer.Data.Race.Value
        local pos = {
            Cyborg = Vector3.new(28988, 14896, -12219),
            Ghoul = Vector3.new(29010, 14896, -12433),
            Human = Vector3.new(28787, 14896, -12393),
            Angel = Vector3.new(28776, 14896, -12177),
            Shark = Vector3.new(28910, 14896, -12070)
        }
        if pos[race] then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(pos[race])
        end
    end
})

-- ========== ⚔️ Kill Player Trial ==========
getgenv().KillPlayerTrial = false
RaceTab:CreateToggle({
    Name = "☠️ Kill Player Trial (Bay Trên + Click)",
    CurrentValue = false,
    Callback = function(state)
        getgenv().KillPlayerTrial = state
        local player = game.Players.LocalPlayer
        while getgenv().KillPlayerTrial do
            for _, p in pairs(game.Players:GetPlayers()) do
                if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    local pos = p.Character.HumanoidRootPart.Position + Vector3.new(0, 20, 0)
                    player.Character.HumanoidRootPart.CFrame = CFrame.new(pos)
                    game:GetService("VirtualInputManager"):SendMouseButtonEvent(500, 500, 0, true, game, 1)
                    game:GetService("VirtualInputManager"):SendMouseButtonEvent(500, 500, 0, false, game, 1)
                end
            end
            wait(0.4)
        end
    end
})

-- ========== 🔁 Auto Trial ==========
getgenv().AutoTrial = false
RaceTab:CreateToggle({
    Name = "🚀 Auto Trial Theo Race",
    CurrentValue = false,
    Callback = function(state)
        getgenv().AutoTrial = state
        local race = game.Players.LocalPlayer.Data.Race.Value
        while getgenv().AutoTrial do
            if race == "Cyborg" then
                for _, v in pairs(workspace:GetDescendants()) do
                    if v.Name == "Bomb" and v:IsA("BasePart") then
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.CFrame + Vector3.new(20, 0, 0)
                    end
                end
            elseif race == "Ghoul" or race == "Human" then
                for _, enemy in pairs(workspace.Enemies:GetChildren()) do
                    if enemy:FindFirstChild("HumanoidRootPart") then
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = enemy.HumanoidRootPart.CFrame + Vector3.new(0, 15, 0)
                    end
                end
            elseif race == "Angel" then
                local dest = workspace:FindFirstChild("Destination")
                if dest then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = dest.CFrame
                end
            elseif race == "Shark" then
                local sb = workspace:FindFirstChild("SeaBeast")
                if sb and sb:FindFirstChild("HumanoidRootPart") then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = sb.HumanoidRootPart.CFrame + Vector3.new(0, 10, 0)
                end
            end
            wait(0.3)
        end
    end
})

-- ========== 🛡️ Auto Equip ==========
function EquipType(typeName)
    for _, tool in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
        if tool.ToolTip == typeName or tool.Name:lower():find(typeName:lower()) then
            tool.Parent = game.Players.LocalPlayer.Character
        end
    end
end

RaceTab:CreateToggle({
    Name = "🌀 Auto Equip Melee",
    CurrentValue = false,
    Callback = function(v)
        while v do
            EquipType("Melee")
            wait(0.3)
        end
    end
})

RaceTab:CreateToggle({
    Name = "🗡️ Auto Equip Sword",
    CurrentValue = false,
    Callback = function(v)
        while v do
            EquipType("Sword")
            wait(0.3)
        end
    end
})

RaceTab:CreateToggle({
    Name = "🍇 Auto Equip Blox Fruit",
    CurrentValue = false,
    Callback = function(v)
        while v do
            EquipType("Blox Fruit")
            wait(0.3)
        end
    end
})