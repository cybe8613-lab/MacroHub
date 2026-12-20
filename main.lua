
--[[
    MACRO HUB
    Version: 0.1.0
    Core Module
]]

local MacroHub = {}

MacroHub.Name = "MACRO HUB"
MacroHub.Version = "0.1.0"
MacroHub.Running = true

-- Services
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Theme
local Theme = {
    Background = Color3.fromRGB(17, 17, 23),
    Surface = Color3.fromRGB(24, 24, 33),
    Accent = Color3.fromRGB(157, 92, 255),
    Text = Color3.fromRGB(240, 240, 245),
    Muted = Color3.fromRGB(145, 145, 160)
}

-- Interface
local Screen = Instance.new("ScreenGui")
Screen.Name = "MacroHub"
Screen.ResetOnSpawn = false
Screen.Parent = PlayerGui

local Window = Instance.new("Frame")
Window.Name = "MainWindow"
Window.Size = UDim2.fromOffset(580, 380)
Window.Position = UDim2.new(0.5, -290, 0.5, -190)
Window.BackgroundColor3 = Theme.Background
Window.BorderSizePixel = 0
Window.Parent = Screen

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = Window

local Stroke = Instance.new("UIStroke")
Stroke.Color = Theme.Accent
Stroke.Transparency = 0.5
Stroke.Thickness = 1
Stroke.Parent = Window

-- Header
local Header = Instance.new("TextLabel")
Header.Name = "Header"
Header.Size = UDim2.new(1, -24, 0, 45)
Header.Position = UDim2.fromOffset(12, 0)
Header.BackgroundTransparency = 1
Header.Text = "MACRO HUB"
Header.TextColor3 = Theme.Text
Header.Font = Enum.Font.GothamBold
Header.TextSize = 17
Header.TextXAlignment = Enum.TextXAlignment.Left
Header.Parent = Window

-- Content
local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Size = UDim2.new(1, -24, 1, -65)
Content.Position = UDim2.fromOffset(12, 55)
Content.BackgroundColor3 = Theme.Surface
Content.BorderSizePixel = 0
Content.Parent = Window

local ContentCorner = Instance.new("UICorner")
ContentCorner.CornerRadius = UDim.new(0, 8)
ContentCorner.Parent = Content

local Welcome = Instance.new("TextLabel")
Welcome.Size = UDim2.new(1, -20, 0, 35)
Welcome.Position = UDim2.fromOffset(10, 10)
Welcome.BackgroundTransparency = 1
Welcome.Text = "Welcome to Macro Hub"
Welcome.TextColor3 = Theme.Text
Welcome.Font = Enum.Font.GothamBold
Welcome.TextSize = 16
Welcome.TextXAlignment = Enum.TextXAlignment.Left
Welcome.Parent = Content

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -20, 0, 25)
Status.Position = UDim2.fromOffset(10, 48)
Status.BackgroundTransparency = 1
Status.Text = "CORE INITIALIZED"
Status.TextColor3 = Color3.fromRGB(100, 220, 160)
Status.Font = Enum.Font.Code
Status.TextSize = 12
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.Parent = Content

print("[MACRO HUB] Core initialized")
print("[MACRO HUB] Version: " .. MacroHub.Version)

return MacroHub
