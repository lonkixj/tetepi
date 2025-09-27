--// Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

--// Variables
local noclipEnabled = false

--// GUI
local ScreenGui = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
ScreenGui.Name = "PhoneNoFlyGUI"

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 260, 0, 250)
MainFrame.Position = UDim2.new(0, 10, 0, 50)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.Active = true
MainFrame.Draggable = true

-- Watermark
local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Text = "@Javkison"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18

-- NoClip Button
local NoClipButton = Instance.new("TextButton", MainFrame)
NoClipButton.Size = UDim2.new(1, -20, 0, 40)
NoClipButton.Position = UDim2.new(0, 10, 0, 50)
NoClipButton.Text = "NoClip [OFF]"
NoClipButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
NoClipButton.TextColor3 = Color3.fromRGB(255, 255, 255)

-- Speed Label
local SpeedLabel = Instance.new("TextLabel", MainFrame)
SpeedLabel.Size = UDim2.new(1, -20, 0, 20)
SpeedLabel.Position = UDim2.new(0, 10, 0, 100)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedLabel.Text = "Speed: "..Humanoid.WalkSpeed
SpeedLabel.Font = Enum.Font.Gotham
SpeedLabel.TextSize = 14

-- Speed Slider
local SpeedSlider = Instance.new("TextBox", MainFrame)
SpeedSlider.Size = UDim2.new(1, -20, 0, 30)
SpeedSlider.Position = UDim2.new(0, 10, 0, 120)
SpeedSlider.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
SpeedSlider.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedSlider.Text = tostring(Humanoid.WalkSpeed)
SpeedSlider.Font = Enum.Font.Gotham
SpeedSlider.TextSize = 14
SpeedSlider.ClearTextOnFocus = false

-- TP UP Button
local TPButton = Instance.new("TextButton", MainFrame)
TPButton.Size = UDim2.new(1, -20, 0, 40)
TPButton.Position = UDim2.new(0, 10, 0, 160)
TPButton.Text = "TP UP +100"
TPButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
TPButton.TextColor3 = Color3.fromRGB(255, 255, 255)

-- Collapse Button
local CollapseButton = Instance.new("TextButton", MainFrame)
CollapseButton.Size = UDim2.new(0, 30, 0, 30)
CollapseButton.Position = UDim2.new(1, -35, 0, 5)
CollapseButton.BackgroundColor3 = Color3.fromRGB(50,50,50)
CollapseButton.TextColor3 = Color3.fromRGB(255,255,255)
CollapseButton.Text = "-"
CollapseButton.Font = Enum.Font.Gotham
CollapseButton.TextSize = 18

local collapsed = false
local originalSize = MainFrame.Size
CollapseButton.MouseButton1Click:Connect(function()
    collapsed = not collapsed
    if collapsed then
        MainFrame.Size = UDim2.new(MainFrame.Size.X.Scale, MainFrame.Size.X.Offset, 0, 30)
        for _,v in pairs(MainFrame:GetChildren()) do
            if v ~= Title and v ~= CollapseButton then
                v.Visible = false
            end
        end
        CollapseButton.Text = "+"
    else
        MainFrame.Size = originalSize
        for _,v in pairs(MainFrame:GetChildren()) do
            v.Visible = true
        end
        CollapseButton.Text = "-"
    end
end)

-- Button functionality
NoClipButton.MouseButton1Click:Connect(function()
    noclipEnabled = not noclipEnabled
    NoClipButton.Text = noclipEnabled and "NoClip [ON]" or "NoClip [OFF]"
end)

SpeedSlider.FocusLost:Connect(function()
    local val = tonumber(SpeedSlider.Text)
    if val then Humanoid.WalkSpeed = val; SpeedLabel.Text = "Speed: "..val end
end)

TPButton.MouseButton1Click:Connect(function()
    HumanoidRootPart.CFrame = HumanoidRootPart.CFrame + Vector3.new(0,100,0)
end)

-- NoClip
RunService.Stepped:Connect(function()
    if noclipEnabled then
        for _,p in pairs(Character:GetDescendants()) do
            if p:IsA("BasePart") then
                p.CanCollide = false
            end
        end
    end
end)
