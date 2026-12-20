
-- MACRO HUB
-- Components Module v0.1

local Components = {}

function Components.Create(Theme)
    local UI = {}

    -- BUTTON
    function UI.Button(Parent, Text, Callback)
        local Button = Instance.new("TextButton")
        Button.Name = "HubButton"
        Button.Size = UDim2.new(1, 0, 0, 34)
        Button.BackgroundColor3 = Theme.SurfaceLight
        Button.BorderSizePixel = 0
        Button.Text = Text
        Button.TextColor3 = Theme.Text
        Button.Font = Theme.BoldFont
        Button.TextSize = 12
        Button.AutoButtonColor = false
        Button.Parent = Parent

        local Corner = Instance.new("UICorner")
        Corner.CornerRadius = Theme.CornerRadius
        Corner.Parent = Button

        Button.MouseButton1Click:Connect(function()
            if Callback then
                Callback()
            end
        end)

        return Button
    end

    -- TOGGLE
    function UI.Toggle(Parent, Text, Default, Callback)
        local Enabled = Default == true

        local Button = Instance.new("TextButton")
        Button.Name = "HubToggle"
        Button.Size = UDim2.new(1, 0, 0, 34)
        Button.BackgroundColor3 = Theme.SurfaceLight
        Button.BorderSizePixel = 0
        Button.Text = ""
        Button.Parent = Parent

        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(1, -55, 1, 0)
        Label.Position = UDim2.fromOffset(10, 0)
        Label.BackgroundTransparency = 1
        Label.Text = Text
        Label.TextColor3 = Theme.Text
        Label.Font = Theme.Font
        Label.TextSize = 12
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Parent = Button

        local Indicator = Instance.new("Frame")
        Indicator.Size = UDim2.fromOffset(28, 16)
        Indicator.Position = UDim2.new(1, -38, 0.5, -8)
        Indicator.BackgroundColor3 = Theme.Muted
        Indicator.BorderSizePixel = 0
        Indicator.Parent = Button

        local Corner = Instance.new("UICorner")
        Corner.CornerRadius = UDim.new(1, 0)
        Corner.Parent = Indicator

        local function Update()
            Indicator.BackgroundColor3 = Enabled
                and Theme.Accent
                or Theme.Muted

            if Callback then
                Callback(Enabled)
            end
        end

        Button.MouseButton1Click:Connect(function()
            Enabled = not Enabled
            Update()
        end)

        Update()

        return {
            Button = Button,
            Get = function()
                return Enabled
            end,
            Set = function(Value)
                Enabled = Value == true
                Update()
            end
        }
    end

    -- SLIDER
    function UI.Slider(Parent, Text, Min, Max, Default, Callback)
        local Value = math.clamp(Default, Min, Max)

        local Container = Instance.new("Frame")
        Container.Name = "HubSlider"
        Container.Size = UDim2.new(1, 0, 0, 52)
        Container.BackgroundColor3 = Theme.SurfaceLight
        Container.BorderSizePixel = 0
        Container.Parent = Parent

        local Corner = Instance.new("UICorner")
        Corner.CornerRadius = Theme.CornerRadius
        Corner.Parent = Container

        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(1, -20, 0, 22)
        Label.Position = UDim2.fromOffset(10, 2)
        Label.BackgroundTransparency = 1
        Label.TextColor3 = Theme.Text
        Label.Font = Theme.Font
        Label.TextSize = 12
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Parent = Container

        local Bar = Instance.new("Frame")
        Bar.Size = UDim2.new(1, -20, 0, 5)
        Bar.Position = UDim2.fromOffset(10, 35)
        Bar.BackgroundColor3 = Theme.Muted
        Bar.BorderSizePixel = 0
        Bar.Parent = Container

        local Fill = Instance.new("Frame")
        Fill.BackgroundColor3 = Theme.Accent
        Fill.BorderSizePixel = 0
        Fill.Parent = Bar

        local function Update(NewValue)
            Value = math.clamp(NewValue, Min, Max)

            local Percent = (Value - Min) / (Max - Min)
            Fill.Size = UDim2.new(Percent, 0, 1, 0)
            Label.Text = Text .. ": " .. tostring(Value)

            if Callback then
                Callback(Value)
            end
        end

        Update(Value)

        return {
            Root = Container,
            Get = function()
                return Value
            end,
            Set = Update
        }
    end

    return UI
end

return Components
