
-- MACRO HUB
-- UI Theme v0.1

local Theme = {}

Theme.Background = Color3.fromRGB(17, 17, 23)
Theme.Surface = Color3.fromRGB(24, 24, 33)
Theme.SurfaceLight = Color3.fromRGB(32, 32, 43)

Theme.Accent = Color3.fromRGB(157, 92, 255)
Theme.AccentDark = Color3.fromRGB(110, 65, 190)

Theme.Text = Color3.fromRGB(240, 240, 245)
Theme.Muted = Color3.fromRGB(145, 145, 160)

Theme.Success = Color3.fromRGB(100, 220, 160)
Theme.Warning = Color3.fromRGB(255, 190, 80)
Theme.Error = Color3.fromRGB(255, 90, 100)

Theme.Font = Enum.Font.Gotham
Theme.BoldFont = Enum.Font.GothamBold

Theme.CornerRadius = UDim.new(0, 8)

return Theme
