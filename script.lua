print("VOID HUB CLEAN | MADI'S HUB ULTIMATE LOADED")

local plr = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")

local loadGui = Instance.new("ScreenGui", plr.PlayerGui)
local loadFrame = Instance.new("Frame", loadGui)
loadFrame.Size = UDim2.new(0, 320, 0, 120)
loadFrame.Position = UDim2.new(0.5, -160, 0.5, -60)
loadFrame.BackgroundColor3 = Color3.fromRGB(20, 10, 15)
Instance.new("UICorner", loadFrame).CornerRadius = UDim.new(0, 20)

local loadText = Instance.new("TextLabel", loadFrame)
loadText.Size = UDim2.new(1, 0, 1, 0)
loadText.Text = "Madi's Hub Loading..."
loadText.TextColor3 = Color3.fromRGB(255, 120, 160)
loadText.Font = Enum.Font.GothamBold
loadText.TextSize = 22
loadText.BackgroundTransparency = 1
task.wait(1.5)
loadText.Text = "Voidware Integrated."
task.wait(1)
loadGui:Destroy()

local gui = Instance.new("ScreenGui", plr.PlayerGui)
gui.Name = "MadiHubGui"
gui.ResetOnSpawn = false

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 520, 0, 420)
main.Position = UDim2.new(0.5, -260, 0.5, -210)
main.BackgroundColor3 = Color3.fromRGB(20, 10, 15)
main.ClipsDescendants = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 18)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(255, 120, 160)
stroke.Thickness = 1.5

local top = Instance.new("Frame", main)
top.Size = UDim2.new(1, 0, 0, 34)
top.BackgroundColor3 = Color3.fromRGB(30, 12, 20)
Instance.new("UICorner", top).CornerRadius = UDim.new(0, 18)

local title = Instance.new("TextLabel", top)
title.Size = UDim2.new(1, -60, 1, 0)
title.Position = UDim2.new(0, 15, 0, 0)
title.Text = "MADI'S HUB | VOIDWARE"
title.TextColor3 = Color3.fromRGB(255, 200, 210)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 12
title.TextXAlignment = Enum.TextXAlignment.Left

local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0, 120, 1, -34)
sidebar.Position = UDim2.new(0, 0, 0, 34)
sidebar.BackgroundColor3 = Color3.fromRGB(25, 10, 18)

local content = Instance.new("Frame", main)
content.Size = UDim2.new(1, -120, 1, -34)
content.Position = UDim2.new(0, 120, 0, 34)
content.BackgroundTransparency = 1

local counterLabel = Instance.new("TextLabel", content)
counterLabel.Size = UDim2.new(0.9, 0, 0, 25)
counterLabel.Position = UDim2.new(0.05, 0, 0, 10)
counterLabel.BackgroundColor3 = Color3.fromRGB(40, 15, 25)
counterLabel.Text = "ITEMS ON MAP: 0"
counterLabel.TextColor3 = Color3.fromRGB(255, 120, 160)
counterLabel.Font = Enum.Font.GothamBold
counterLabel.TextSize = 11
Instance.new("UICorner", counterLabel).CornerRadius = UDim.new(0, 6)

local pages = {}
local function makeTab(name, y)
    local b = Instance.new("TextButton", sidebar)
    b.Size = UDim2.new(1, -10, 0, 30)
    b.Position = UDim2.new(0, 5, 0, y)
    b.Text = name
    b.Font = Enum.Font.GothamMedium
    b.TextSize = 11
    b.BackgroundColor3 = Color3.fromRGB(45, 15, 25)
    b.TextColor3 = Color3.fromRGB(255, 200, 210)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    local p = Instance.new("ScrollingFrame", content)
    p.Size = UDim2.new(1, 0, 1, -45)
    p.Position = UDim2.new(0, 0, 0, 45)
    p.BackgroundTransparency = 1
    p.Visible = false
    p.CanvasSize = UDim2.new(0, 0, 2, 0)
    p.ScrollBarThickness = 2
    pages[name] = p
    b.MouseButton1Click:Connect(function()
        for _, pg in pairs(pages) do pg.Visible = false end
        p.Visible = true
    end)
    return p
end

local farmPage = makeTab("FARM", 10)
local combatPage = makeTab("COMBAT", 45)
local worldPage = makeTab("WORLD", 80)
farmPage.Visible = true

local function createBtn(parent, text, y, callback)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.new(0.9, 0, 0, 35)
    b.Position = UDim2.new(0.05, 0, 0, y)
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.BackgroundColor3 = Color3.fromRGB(70, 20, 35)
    b.TextColor3 = Color3.fromRGB(255, 220, 230)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    b.MouseButton1Click:Connect(function() callback(b) end)
end

_G.BringStuff = false
_G.KillAura = false
_G.InfJump = false
_G.SpeedEnabled = false
_G.WSValue = 50
_G.ESP = false

createBtn(farmPage, "BRING ITEMS: OFF", 10, function(self)
    _G.BringStuff = not _G.BringStuff
    self.Text = _G.BringStuff and "BRING ITEMS: ON" or "BRING ITEMS: OFF"
end)

createBtn(combatPage, "KILL AURA: OFF", 10, function(self)
    _G.KillAura = not _G.KillAura
    self.Text = _G.KillAura and "KILL AURA: ON" or "KILL AURA: OFF"
end)

createBtn(combatPage, "PLAYER ESP: OFF", 55, function(self)
    _G.ESP = not _G.ESP
    self.Text = _G.ESP and "PLAYER ESP: ON" or "PLAYER ESP: OFF"
end)

createBtn(worldPage, "INF JUMP: OFF", 10, function(self)
    _G.InfJump = not _G.InfJump
    self.Text = _G.InfJump and "INF JUMP: ON" or "INF JUMP: OFF"
end)

createBtn(worldPage, "FPS BOOST", 55, function(self)
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("DataModelMesh") or v:IsA("CharacterMesh") or v:IsA("BasePart") then
            v.Material = Enum.Material.SmoothPlastic
            if v:IsA("BasePart") then v.Reflectance = 0 end
        elseif v:IsA("Decal") or v:IsA("Texture") then
            v:Destroy()
        end
    end
    Lighting.GlobalShadows = false
    self.Text = "FPS BOOSTED"
end)

UIS.JumpRequest:Connect(function()
    if _G.InfJump then plr.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping") end
end)

task.spawn(function()
    while task.wait(0.3) do
        local char = plr.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local count = 0
        if root then
            for _, v in pairs(game.Workspace:GetChildren()) do
                if v:IsA("BasePart") and (v.Name:find("Log") or v.Name:find("Gold") or v.Name:find("Flower") or v.Name:find("Gear") or v.Name:find("Scrap")) then
                    count = count + 1
                    if _G.BringStuff then
                        v.CFrame = root.CFrame
                        if firetouchinterest then firetouchinterest(root, v, 0) firetouchinterest(root, v, 1) end
                    end
                end
                if _G.KillAura and v:FindFirstChild("Humanoid") and v ~= char then
                    local tRoot = v:FindFirstChild("HumanoidRootPart")
                    if tRoot and (root.Position - tRoot.Position).Magnitude < 25 then
                        local rem = ReplicatedStorage:FindFirstChild("Attack", true) or ReplicatedStorage:FindFirstChild("Hit", true)
                        if rem and rem:IsA("RemoteEvent") then rem:FireServer(v) end
                    end
                end
            end
            for _, p in pairs(game.Players:GetPlayers()) do
                if p ~= plr and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    local h = p.Character:FindFirstChild("Highlight")
                    if _G.ESP then
                        if not h then
                            h = Instance.new("Highlight", p.Character)
                            h.FillColor = Color3.fromRGB(255, 120, 160)
                            h.OutlineColor = Color3.new(1, 1, 1)
                        end
                    elseif h then h:Destroy() end
                end
            end
        end
        counterLabel.Text = "ITEMS ON MAP: " .. count
    end
end)

local hide = Instance.new("TextButton", top)
hide.Size = UDim2.new(0, 30, 0, 24)
hide.Position = UDim2.new(1, -35, 0.5, -12)
hide.Text = "_"
hide.BackgroundColor3 = Color3.fromRGB(90, 30, 50)
hide.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UICorner", hide).CornerRadius = UDim.new(0, 8)

local open = Instance.new("TextButton", gui)
open.Size = UDim2.new(0, 45, 0, 45)
open.Position = UDim2.new(0, 20, 0.5, -22)
open.Text = "M"
open.Visible = false
open.BackgroundColor3 = Color3.fromRGB(90, 30, 50)
open.TextColor3 = Color3.new(1, 1, 1)
open.Font = Enum.Font.GothamBold
Instance.new("UICorner", open).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", open).Color = Color3.fromRGB(255, 120, 160)

hide.MouseButton1Click:Connect(function() main.Visible = false open.Visible = true end)
open.MouseButton1Click:Connect(function() main.Visible = true open.Visible = false end)

local drag, dStart, sPos
top.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then drag = true dStart = i.Position sPos = main.Position end end)
top.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then drag = false end end)
UIS.InputChanged:Connect(function(i) if drag and i.UserInputType == Enum.UserInputType.MouseMovement then local d = i.Position - dStart main.Position = UDim2.new(sPos.X.Scale, sPos.X.Offset + d.X, sPos.Y.Scale, sPos.Y.Offset + d.Y) end end)
