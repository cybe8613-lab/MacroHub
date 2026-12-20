
--[[
    MACRO HUB
    Core v0.3
    Main entry point
]]

print("[MACRO HUB] Starting...")

local Players = game:GetService("Players")

local Player = Players.LocalPlayer
if not Player then
    warn("[MACRO HUB] LocalPlayer not found")
    return
end

local PlayerGui = Player:WaitForChild("PlayerGui")

-- Prevent duplicate windows
local Existing = PlayerGui:FindFirstChild("MacroHub")
if Existing then
    Existing:Destroy()
end

-- Create screen
local Screen = Instance.new("ScreenGui")
Screen.Name = "MacroHub"
Screen.ResetOnSpawn = false
Screen.IgnoreGuiInset = true
Screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Screen.Parent = PlayerGui

-- Error handling
local function LoadModule(name)
    local success, result = pcall(function()
        return require(script.Parent.ui:WaitForChild(name))
    end)

    if not success then
        warn("[MACRO HUB] Failed to load " .. name .. ": " .. tostring(result))
        Screen:Destroy()
        return nil
    end

    return result
end

-- Load modules
local Theme = LoadModule("theme")
if not Theme then return end

local WindowModule = LoadModule("window")
if not WindowModule then return end

local TabsModule = LoadModule("tabs")
if not TabsModule then return end

local ComponentsModule = LoadModule("components")
if not ComponentsModule then return end

-- Create interface
local success, err = pcall(function()
    local Window = WindowModule.Create(Theme, Screen)
    local Tabs = TabsModule.Create(Theme, Window.Content)
    local Components = ComponentsModule.Create(Theme)

    print("[MACRO HUB] Interface created")
end)

if not success then
    warn("[MACRO HUB] UI error: " .. tostring(err))
    Screen:Destroy()
    return
end

print("[MACRO HUB] Core loaded successfully")
