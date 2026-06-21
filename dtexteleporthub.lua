local local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.Name = "TeleportGui"

-- 1. TẠO FRAME MENU
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 200, 0, 150)
frame.Position = UDim2.new(0.5, -100, 0.5, -75)
frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
frame.Active = true
frame.Draggable = true -- Cho phép kéo thả
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", frame).Color = Color3.fromRGB(0, 255, 255)

-- 2. TẠO CÁC PHẦN TỬ TRONG MENU
local title = Instance.new("TextLabel", frame)
title.Text = "dtex Teleport"
title.Size = UDim2.new(1, 0, 0.3, 0)
title.BackgroundTransparency = 1
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold

local toggleBtn = Instance.new("TextButton", frame)
toggleBtn.Size = UDim2.new(0.8, 0, 0.4, 0)
toggleBtn.Position = UDim2.new(0.1, 0, 0.4, 0)
toggleBtn.Text = "TELEPORT: OFF"
toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 8)

-- 3. NÚT ĐÓNG/MỞ MENU
local openBtn = Instance.new("TextButton", gui)
openBtn.Size = UDim2.new(0, 50, 0, 50)
openBtn.Position = UDim2.new(0, 20, 0.5, 0)
openBtn.Text = "MENU"
openBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
openBtn.Draggable = true
Instance.new("UICorner", openBtn).CornerRadius = UDim.new(0, 25)

-- 4. LOGIC GHOST MODE (Thoát xác)
local isGhost = false
local ghostChar = nil

toggleBtn.MouseButton1Click:Connect(function()
    isGhost = not isGhost
    local char = player.Character
    if not char then return end

    if isGhost then
        toggleBtn.Text = "TELEPORT: ON"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        
        ghostChar = char:Clone()
        ghostChar.HumanoidRootPart.Anchored = true
        ghostChar.Parent = workspace
        
        char.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        for _, v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") then v.Transparency = 0.5 end
        end
    else
        toggleBtn.Text = "TELEPORT: OFF"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        
        if ghostChar then
            char.HumanoidRootPart.CFrame = ghostChar.HumanoidRootPart.CFrame
            ghostChar:Destroy()
            ghostChar = nil
        end
        char.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Viewer
        for _, v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") then v.Transparency = 0 end
        end
    end
end)

-- 5. ANIMATION ĐÓNG/MỞ MENU
local isOpen = true
openBtn.MouseButton1Click:Connect(function()
    isOpen = not isOpen
    local targetPos = isOpen and UDim2.new(0.5, -100, 0.5, -75) or UDim2.new(1.5, 0, 0.5, -75)
    TweenService:Create(frame, TweenInfo.new(0.4, Enum.EasingStyle.Back), {Position = targetPos}):Play()
end)
6
