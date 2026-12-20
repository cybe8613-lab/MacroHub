
-- MACRO HUB
-- Tabs Module v0.1

local TabsModule = {}

function TabsModule.Create(Theme, Parent)
    local Container = Instance.new("Frame")
    Container.Name = "TabsContainer"
    Container.Size = UDim2.new(0, 135, 1, 0)
    Container.BackgroundColor3 = Theme.Surface
    Container.BorderSizePixel = 0
    Container.Parent = Parent

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = Container

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 6)
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Parent = Container

    local Padding = Instance.new("UIPadding")
    Padding.PaddingTop = UDim.new(0, 12)
    Padding.PaddingLeft = UDim.new(0, 8)
    Padding.PaddingRight = UDim.new(0, 8)
    Padding.Parent = Container

    local Tabs = {}
    local ActiveTab = nil

    local function SelectTab(Name)
        ActiveTab = Name

        for TabName, Button in pairs(Tabs) do
            local Selected = TabName == Name

            Button.BackgroundColor3 = Selected
                and Theme.Accent
                or Theme.Surface

            Button.TextColor3 = Selected
                and Color3.fromRGB(255, 255, 255)
                or Theme.Muted
        end
    end

    local function AddTab(Name)
        local Button = Instance.new("TextButton")
        Button.Name = Name .. "Tab"
        Button.Size = UDim2.new(1, 0, 0, 36)
        Button.BackgroundColor3 = Theme.Surface
        Button.BorderSizePixel = 0
        Button.Text = Name
        Button.TextColor3 = Theme.Muted
        Button.Font = Theme.BoldFont
        Button.TextSize = 12
        Button.AutoButtonColor = false
        Button.Parent = Container

        local ButtonCorner = Instance.new("UICorner")
        ButtonCorner.CornerRadius = UDim.new(0, 6)
        ButtonCorner.Parent = Button

        Tabs[Name] = Button

        Button.MouseButton1Click:Connect(function()
            SelectTab(Name)
        end)

        return Button
    end

    AddTab("MACRO")
    AddTab("VISUALS")
    AddTab("SETTINGS")

    SelectTab("MACRO")

    return {
        Root = Container,
        Buttons = Tabs,
        Select = SelectTab,
        AddTab = AddTab
    }
end

return TabsModule
