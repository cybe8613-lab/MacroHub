
--[[
    MACRO HUB
    Core v0.4
    GitHub Actions / Darklua Bundle
]]

local Players = game:GetService("Players")

local function log(message)
    print("[MACRO HUB] " .. tostring(message))
end

local function fail(message)
    warn("[MACRO HUB] ERROR: " .. tostring(message))
end

log("Starting Core...")

-- Load project modules
local success, result = pcall(function()
    local Theme = require("./ui/theme")
    local WindowModule = require("./ui/window")
    local TabsModule = require("./ui/tabs")
    local ComponentsModule = require("./ui/components")

    return {
        Theme = Theme,
        Window = WindowModule,
        Tabs = TabsModule,
        Components = ComponentsModule
    }
end)

if not success then
    fail(result)
    return
end

local Modules = result

-- Check module exports
for name, module in pairs(Modules) do
    if type(module) ~= "table" then
        fail(name .. " module must return a table")
        return
    end
end

log("Modules loaded")

-- Find local player
local Player = Players.LocalPlayer

if not Player then
    fail("LocalPlayer unavailable")
    return
end

local PlayerGui = Player:WaitForChild("PlayerGui")

-- Remove previous interface
local Previous = PlayerGui:FindFirstChild("MacroHub")

if Previous then
    Previous:Destroy()
end

-- Create interface
local Screen = Instance.new("ScreenGui")
Screen.Name = "MacroHub"
Screen.ResetOnSpawn = false
Screen.IgnoreGuiInset = true
Screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local buildSuccess, buildError = pcall(function()
    local Window = Modules.Window.Create(
        Modules.Theme,
        Screen
    )

    assert(Window and Window.Content, "Window creation failed")

    local Tabs = Modules.Tabs.Create(
        Modules.Theme,
        Window.Content
    )

    assert(Tabs, "Tabs creation failed")

    local Components = Modules.Components.Create(
        Modules.Theme
    )

    assert(Components, "Components creation failed")

    return {
        Window = Window,
        Tabs = Tabs,
        Components = Components
    }
end)

if not buildSuccess then
    Screen:Destroy()
    fail(buildError)
    return
end

Screen.Parent = PlayerGui

log("Macro Hub initialized")
log("Core v0.4 ready")
