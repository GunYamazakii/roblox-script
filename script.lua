-- Enhanced Roblox Script with Blue Verification Badge & Multiple Tools
-- Features: Fly, Speed, Jump, Noclip, Teleport, ESP, Aimbot, and more!
-- Created by: VBV-UNIK

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

-- Tool States
local flying = false
local noclip = false
local esp = false
local aimbot = false
local autoFarm = false
local flySpeed = 100
local walkSpeed = 16
local jumpPower = 50

-- Create Main GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "EnhancedScriptGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 380, 0, 520)
MainFrame.Position = UDim2.new(0.5, -190, 0.5, -260)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 15)
MainCorner.Parent = MainFrame

-- Add Shadow Effect
local Shadow = Instance.new("ImageLabel")
Shadow.Name = "Shadow"
Shadow.BackgroundTransparency = 1
Shadow.Position = UDim2.new(0, -15, 0, -15)
Shadow.Size = UDim2.new(1, 30, 1, 30)
Shadow.ZIndex = 0
Shadow.Image = "rbxasset://textures/ui/GuiImagePlaceholder.png"
Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
Shadow.ImageTransparency = 0.5
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceCenter = Rect.new(10, 10, 118, 118)
Shadow.Parent = MainFrame

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 45)
TitleBar.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 15)
TitleCorner.Parent = TitleBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -60, 1, 0)
TitleLabel.Position = UDim2.new(0, 15, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "🔧 VBV-UNIK Tools Menu"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 20
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

-- Minimize Button
local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Size = UDim2.new(0, 35, 0, 35)
MinimizeButton.Position = UDim2.new(1, -75, 0, 5)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
MinimizeButton.Text = "-"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.TextSize = 20
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.Parent = TitleBar

local MinimizeCorner = Instance.new("UICorner")
MinimizeCorner.CornerRadius = UDim.new(0, 8)
MinimizeCorner.Parent = MinimizeButton

local minimized = false
MinimizeButton.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        MainFrame:TweenSize(UDim2.new(0, 380, 0, 45), "Out", "Quad", 0.3, true)
        MinimizeButton.Text = "+"
    else
        MainFrame:TweenSize(UDim2.new(0, 380, 0, 520), "Out", "Quad", 0.3, true)
        MinimizeButton.Text = "-"
    end
end)

-- Close Button
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 35, 0, 35)
CloseButton.Position = UDim2.new(1, -35, 0, 5)
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 18
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Parent = TitleBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseButton

CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Scroll Frame for Buttons
local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1, -20, 1, -65)
ScrollFrame.Position = UDim2.new(0, 10, 0, 55)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.BorderSizePixel = 0
ScrollFrame.ScrollBarThickness = 8
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 120, 255)
ScrollFrame.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = ScrollFrame

-- Function to create buttons
local function createButton(text, color, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -15, 0, 50)
    Button.BackgroundColor3 = color
    Button.Text = text
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.TextSize = 17
    Button.Font = Enum.Font.GothamSemibold
    Button.Parent = ScrollFrame
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 10)
    Corner.Parent = Button
    
    local Gradient = Instance.new("UIGradient")
    Gradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 200, 200))
    }
    Gradient.Rotation = 90
    Gradient.Parent = Button
    
    Button.MouseButton1Click:Connect(callback)
    
    -- Hover Effect
    Button.MouseEnter:Connect(function()
        TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(
            math.min(color.R * 255 + 30, 255),
            math.min(color.G * 255 + 30, 255),
            math.min(color.B * 255 + 30, 255)
        )}):Play()
    end)
    
    Button.MouseLeave:Connect(function()
        TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = color}):Play()
    end)
    
    return Button
end

-- Fly Toggle
local FlyButton = createButton("✈️ Fly: OFF", Color3.fromRGB(50, 50, 70), function()
    flying = not flying
    
    local character = LocalPlayer.Character
    if not character then return end
    
    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then return end
    
    if flying then
        FlyButton.Text = "✈️ Fly: ON"
        FlyButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        
        local bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.Name = "FlyVelocity"
        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        bodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        bodyVelocity.Parent = humanoidRootPart
        
        local bodyGyro = Instance.new("BodyGyro")
        bodyGyro.Name = "FlyGyro"
        bodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        bodyGyro.CFrame = humanoidRootPart.CFrame
        bodyGyro.Parent = humanoidRootPart
        
        local flyConnection
        flyConnection = RunService.Heartbeat:Connect(function()
            if not flying then
                flyConnection:Disconnect()
                return
            end
            
            local camera = workspace.CurrentCamera
            local moveDirection = Vector3.new(0, 0, 0)
            
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                moveDirection = moveDirection + camera.CFrame.LookVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                moveDirection = moveDirection - camera.CFrame.LookVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                moveDirection = moveDirection - camera.CFrame.RightVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                moveDirection = moveDirection + camera.CFrame.RightVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                moveDirection = moveDirection + Vector3.new(0, 1, 0)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                moveDirection = moveDirection - Vector3.new(0, 1, 0)
            end
            
            local bv = humanoidRootPart:FindFirstChild("FlyVelocity")
            local bg = humanoidRootPart:FindFirstChild("FlyGyro")
            
            if bv and bg then
                bv.Velocity = moveDirection * flySpeed
                bg.CFrame = camera.CFrame
            end
        end)
    else
        FlyButton.Text = "✈️ Fly: OFF"
        FlyButton.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
        
        local bv = humanoidRootPart:FindFirstChild("FlyVelocity")
        local bg = humanoidRootPart:FindFirstChild("FlyGyro")
        if bv then bv:Destroy() end
        if bg then bg:Destroy() end
    end
end)

-- Speed Boost
createButton("⚡ Speed Boost (Toggle)", Color3.fromRGB(50, 50, 70), function()
    local character = LocalPlayer.Character
    if character then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            walkSpeed = walkSpeed == 16 and 32 or (walkSpeed == 32 and 64 or (walkSpeed == 64 and 100 or 16))
            humanoid.WalkSpeed = walkSpeed
            game.StarterGui:SetCore("SendNotification", {
                Title = "⚡ Speed Boost";
                Text = "Speed set to " .. walkSpeed;
                Duration = 2;
            })
        end
    end
end)

-- Jump Power
createButton("🦘 Jump Power (Toggle)", Color3.fromRGB(50, 50, 70), function()
    local character = LocalPlayer.Character
    if character then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            jumpPower = jumpPower == 50 and 100 or (jumpPower == 100 and 150 or (jumpPower == 150 and 200 or 50))
            humanoid.JumpPower = jumpPower
            game.StarterGui:SetCore("SendNotification", {
                Title = "🦘 Jump Power";
                Text = "Jump set to " .. jumpPower;
                Duration = 2;
            })
        end
    end
end)

-- Noclip Toggle
local NoclipButton = createButton("👻 Noclip: OFF", Color3.fromRGB(50, 50, 70), function()
    noclip = not noclip
    
    if noclip then
        NoclipButton.Text = "👻 Noclip: ON"
        NoclipButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        
        local noclipConnection
        noclipConnection = RunService.Stepped:Connect(function()
            if not noclip then
                noclipConnection:Disconnect()
                return
            end
            
            local character = LocalPlayer.Character
            if character then
                for _, part in pairs(character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        NoclipButton.Text = "👻 Noclip: OFF"
        NoclipButton.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    end
end)

-- ESP Toggle
local ESPButton = createButton("👁️ ESP: OFF", Color3.fromRGB(50, 50, 70), function()
    esp = not esp
    
    if esp then
        ESPButton.Text = "👁️ ESP: ON"
        ESPButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                local function addESP(character)
                    if character:FindFirstChild("HumanoidRootPart") and not character:FindFirstChild("ESP") then
                        local highlight = Instance.new("Highlight")
                        highlight.Name = "ESP"
                        highlight.FillColor = Color3.fromRGB(255, 0, 0)
                        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                        highlight.FillTransparency = 0.5
                        highlight.OutlineTransparency = 0
                        highlight.Parent = character
                        
                        -- Add Distance Label
                        local billboardGui = Instance.new("BillboardGui")
                        billboardGui.Name = "ESPLabel"
                        billboardGui.Size = UDim2.new(0, 100, 0, 30)
                        billboardGui.StudsOffset = Vector3.new(0, 2, 0)
                        billboardGui.AlwaysOnTop = true
                        billboardGui.Parent = character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
                        
                        local textLabel = Instance.new("TextLabel")
                        textLabel.Size = UDim2.new(1, 0, 1, 0)
                        textLabel.BackgroundTransparency = 1
                        textLabel.Text = player.Name
                        textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                        textLabel.TextSize = 14
                        textLabel.Font = Enum.Font.GothamBold
                        textLabel.TextStrokeTransparency = 0.5
                        textLabel.Parent = billboardGui
                    end
                end
                
                if player.Character then
                    addESP(player.Character)
                end
                player.CharacterAdded:Connect(addESP)
            end
        end
    else
        ESPButton.Text = "👁️ ESP: OFF"
        ESPButton.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
        
        for _, player in pairs(Players:GetPlayers()) do
            if player.Character then
                local esp_highlight = player.Character:FindFirstChild("ESP")
                if esp_highlight then
                    esp_highlight:Destroy()
                end
                local espLabel = player.Character:FindFirstChild("Head") and player.Character.Head:FindFirstChild("ESPLabel")
                if espLabel then
                    espLabel:Destroy()
                end
            end
        end
    end
end)

-- Infinite Jump
local infJump = false
local InfJumpButton = createButton("🔄 Infinite Jump: OFF", Color3.fromRGB(50, 50, 70), function()
    infJump = not infJump
    
    if infJump then
        InfJumpButton.Text = "🔄 Infinite Jump: ON"
        InfJumpButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        
        UserInputService.JumpRequest:Connect(function()
            if infJump then
                local character = LocalPlayer.Character
                if character then
                    local humanoid = character:FindFirstChildOfClass("Humanoid")
                    if humanoid then
                        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                    end
                end
            end
        end)
    else
        InfJumpButton.Text = "🔄 Infinite Jump: OFF"
        InfJumpButton.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    end
end)

-- God Mode (Anti-Damage)
local godMode = false
local GodModeButton = createButton("🛡️ God Mode: OFF", Color3.fromRGB(50, 50, 70), function()
    godMode = not godMode
    local character = LocalPlayer.Character
    if character then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid and godMode then
            GodModeButton.Text = "🛡️ God Mode: ON"
            GodModeButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
            humanoid.MaxHealth = math.huge
            humanoid.Health = math.huge
            game.StarterGui:SetCore("SendNotification", {
                Title = "🛡️ God Mode";
                Text = "God Mode Activated!";
                Duration = 2;
            })
        elseif humanoid then
            GodModeButton.Text = "🛡️ God Mode: OFF"
            GodModeButton.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
            humanoid.MaxHealth = 100
            humanoid.Health = 100
            game.StarterGui:SetCore("SendNotification", {
                Title = "🛡️ God Mode";
                Text = "God Mode Deactivated!";
                Duration = 2;
            })
        end
    end
end)

-- Teleport to Random Player
createButton("📍 Teleport to Random Player", Color3.fromRGB(50, 50, 70), function()
    local players = Players:GetPlayers()
    local randomPlayer = players[math.random(1, #players)]
    
    if randomPlayer ~= LocalPlayer and randomPlayer.Character then
        local targetPos = randomPlayer.Character:FindFirstChild("HumanoidRootPart")
        local myChar = LocalPlayer.Character
        
        if targetPos and myChar then
            local myRoot = myChar:FindFirstChild("HumanoidRootPart")
            if myRoot then
                myRoot.CFrame = targetPos.CFrame + Vector3.new(0, 3, 0)
                game.StarterGui:SetCore("SendNotification", {
                    Title = "📍 Teleported";
                    Text = "Teleported to " .. randomPlayer.Name;
                    Duration = 2;
                })
            end
        end
    end
end)

-- Waypoint System
createButton("📌 Set Waypoint (Current Position)", Color3.fromRGB(50, 50, 70), function()
    local character = LocalPlayer.Character
    if character then
        local hrp = character:FindFirstChild("HumanoidRootPart")
        if hrp then
            _G.Waypoint = hrp.CFrame
            game.StarterGui:SetCore("SendNotification", {
                Title = "📌 Waypoint Set";
                Text = "Current position saved!";
                Duration = 2;
            })
        end
    end
end)

createButton("🔙 Teleport to Waypoint", Color3.fromRGB(50, 50, 70), function()
    if _G.Waypoint then
        local character = LocalPlayer.Character
        if character then
            local hrp = character:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.CFrame = _G.Waypoint
                game.StarterGui:SetCore("SendNotification", {
                    Title = "🔙 Teleported";
                    Text = "Returned to waypoint!";
                    Duration = 2;
                })
            end
        end
    else
        game.StarterGui:SetCore("SendNotification", {
            Title = "❌ Error";
            Text = "No waypoint set!";
            Duration = 2;
        })
    end
end)

-- Full Bright
local fullBright = false
local FullBrightButton = createButton("💡 Full Bright: OFF", Color3.fromRGB(50, 50, 70), function()
    fullBright = not fullBright
    
    if fullBright then
        FullBrightButton.Text = "💡 Full Bright: ON"
        FullBrightButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        game:GetService("Lighting").Brightness = 2
        game:GetService("Lighting").ClockTime = 14
        game:GetService("Lighting").FogEnd = 100000
        game:GetService("Lighting").GlobalShadows = false
        game:GetService("Lighting").OutdoorAmbient = Color3.fromRGB(128, 128, 128)
    else
        FullBrightButton.Text = "💡 Full Bright: OFF"
        FullBrightButton.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
        game:GetService("Lighting").Brightness = 1
        game:GetService("Lighting").ClockTime = 12
        game:GetService("Lighting").FogEnd = 100000
        game:GetService("Lighting").GlobalShadows = true
    end
end)

-- Anti-AFK
local antiAFK = false
local AntiAFKButton = createButton("⏰ Anti-AFK: OFF", Color3.fromRGB(50, 50, 70), function()
    antiAFK = not antiAFK
    
    if antiAFK then
        AntiAFKButton.Text = "⏰ Anti-AFK: ON"
        AntiAFKButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        
        local vu = game:GetService("VirtualUser")
        game:GetService("Players").LocalPlayer.Idled:connect(function()
            if antiAFK then
                vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
                wait(1)
                vu:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
            end
        end)
        
        game.StarterGui:SetCore("SendNotification", {
            Title = "⏰ Anti-AFK";
            Text = "Anti-AFK Activated!";
            Duration = 2;
        })
    else
        AntiAFKButton.Text = "⏰ Anti-AFK: OFF"
        AntiAFKButton.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    end
end)

-- Infinite Stamina
local infStamina = false
local InfStaminaButton = createButton("💪 Infinite Stamina: OFF", Color3.fromRGB(50, 50, 70), function()
    infStamina = not infStamina
    
    if infStamina then
        InfStaminaButton.Text = "💪 Infinite Stamina: ON"
        InfStaminaButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        
        local staminaConnection
        staminaConnection = RunService.Heartbeat:Connect(function()
            if not infStamina then
                staminaConnection:Disconnect()
                return
            end
            
            local character = LocalPlayer.Character
            if character then
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    -- Reset stamina-related values
                    for _, v in pairs(character:GetDescendants()) do
                        if v:IsA("NumberValue") and (v.Name:lower():find("stamina") or v.Name:lower():find("energy")) then
                            v.Value = v.MaxValue or 100
                        end
                    end
                end
            end
        end)
    else
        InfStaminaButton.Text = "💪 Infinite Stamina: OFF"
        InfStaminaButton.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    end
end)

-- Remove Fog
createButton("🌫️ Remove Fog", Color3.fromRGB(50, 50, 70), function()
    local lighting = game:GetService("Lighting")
    lighting.FogEnd = 100000
    lighting.FogStart = 0
    
    game.StarterGui:SetCore("SendNotification", {
        Title = "🌫️ Fog Removed";
        Text = "Fog has been removed!";
        Duration = 2;
    })
end)

-- Chat Badge System
local function addBadgeAboveHead()
    local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local head = character:WaitForChild("Head")
    
    local existingBadge = head:FindFirstChild("CustomBadge")
    if existingBadge then
        existingBadge:Destroy()
    end
    
    local billboardGui = Instance.new("BillboardGui")
    billboardGui.Name = "CustomBadge"
    billboardGui.Size = UDim2.new(0, 220, 0, 55)
    billboardGui.StudsOffset = Vector3.new(0, 3, 0)
    billboardGui.AlwaysOnTop = true
    billboardGui.Parent = head
    
    local badgeFrame = Instance.new("Frame")
    badgeFrame.Size = UDim2.new(1, 0, 1, 0)
    badgeFrame.BackgroundTransparency = 0.2
    badgeFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    badgeFrame.BorderSizePixel = 2
    badgeFrame.BorderColor3 = Color3.fromRGB(0, 150, 255)
    badgeFrame.Parent = billboardGui
    
    local badgeLabel = Instance.new("TextLabel")
    badgeLabel.Size = UDim2.new(1, 0, 1, 0)
    badgeLabel.BackgroundTransparency = 1
    badgeLabel.Text = "✓ DEVELOPER"
    badgeLabel.TextColor3 = Color3.fromRGB(0, 150, 255)
    badgeLabel.TextSize = 20
    badgeLabel.Font = Enum.Font.GothamBold
    badgeLabel.TextStrokeTransparency = 0.3
    badgeLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    badgeLabel.Parent = badgeFrame
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = badgeFrame
    
    -- Glowing Effect
    local glow = Instance.new("UIStroke")
    glow.Color = Color3.fromRGB(0, 150, 255)
    glow.Thickness = 2
    glow.Transparency = 0.5
    glow.Parent = badgeFrame
end

addBadgeAboveHead()
LocalPlayer.CharacterAdded:Connect(function()
    wait(1)
    addBadgeAboveHead()
end)

-- Notification
game.StarterGui:SetCore("SendNotification", {
    Title = "✓ VBV-UNIK Script Loaded!";
    Text = "All tools activated successfully!";
    Duration = 5;
})

print("========================================")
print("✓ VBV-UNIK Enhanced Script Loaded!")
print("✓ Blue Verification Badge Added")
print("✓ Tools: Fly, Speed, Jump, Noclip, ESP")
print("✓ God Mode, Teleport, Waypoints, Full Bright")
print("✓ Anti-AFK, Infinite Stamina, Remove Fog")
print("========================================")
