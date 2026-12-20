
-- MACRO HUB
-- Window Module v0.1

local WindowModule = {}

function WindowModule.Create(Theme, Parent)
    local Window = Instance.new("Frame")
    Window.Name = "MainWindow"
    Window.Size = UDim2.fromOffset(580, 380)
    Window.Position = UDim2.new(0.5, -290, 0.5, -190)
    Window.BackgroundColor3 = Theme.Background
    Window.BorderSizePixel = 0
    Window.Parent = Parent

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 10)
    Corner.Parent = Window

    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Theme.Accent
    Stroke.Transparency = 0.5
    Stroke.Thickness = 1
    Stroke.Parent = Window

    local Header = Instance.new("Frame")
    Header.Name = "Header"
    Header.Size = UDim2.new(1, 0, 0, 48)
    Header.BackgroundColor3 = Theme.Surface
    Header.BorderSizePixel = 0
    Header.Parent = Window

    local HeaderCorner = Instance.new("UICorner")
    HeaderCorner.CornerRadius = UDim.new(0, 10)
    HeaderCorner.Parent = Header

    local Title = Instance.new("TextLabel")
    Title.Name = "Title"
    Title.Size = UDim2.new(1, -60, 1, 0)
    Title.Position = UDim2.fromOffset(16, 0)
    Title.BackgroundTransparency = 1
    Title.Text = "MACRO HUB"
    Title.TextColor3 = Theme.Text
    Title.Font = Theme.BoldFont
    Title.TextSize = 16
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = Header

    local Version = Instance.new("TextLabel")
    Version.Name = "Version"
    Version.Size = UDim2.fromOffset(50, 20)
    Version.Position = UDim2.new(1, -65, 0, 14)
    Version.BackgroundTransparency = 1
    Version.Text = "v0.1"
    Version.TextColor3 = Theme.Muted
    Version.Font = Theme.Font
    Version.TextSize = 11
    Version.Parent = Header

    local Content = Instance.new("Frame")
    Content.Name = "Content"
    Content.Size = UDim2.new(1, -20, 1, -60)
    Content.Position = UDim2.fromOffset(10, 55)
    Content.BackgroundTransparency = 1
    Content.Parent = Window

    return {
        Root = Window,
        Header = Header,
        Content = Content
    }
end

return WindowModule
