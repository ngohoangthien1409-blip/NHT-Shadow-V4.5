
--==================================================
-- NHT SHADOW V4.5
-- FULL CLIENT SCRIPT
-- StarterPlayer > StarterPlayerScripts
--==================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("NHT_SHADOW_V45")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "NHT_SHADOW_V45"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local folder = ReplicatedStorage:WaitForChild("NHT_Shadow", 10)
local control = folder and folder:FindFirstChild("Control")
local powerEvent = folder and folder:FindFirstChild("NHT_PowerEvent")

local modules = {
    "Anti-AFK", "Anti-Fling", "Anti-Lag",
    "Anti-Void", "Anti-Kick", "Anti-Spam",
    "Anti-Freeze", "Anti-Ragdoll", "Anti-Death",
    "Anti-Exploit", "FREEZE", "GOD MODE", "INVISIBLE"
}

local antiKeys = {
    ["Anti-AFK"] = "AntiAFK",
    ["Anti-Fling"] = "AntiFling",
    ["Anti-Lag"] = "AntiLag",
    ["Anti-Void"] = "AntiVoid",
    ["Anti-Kick"] = "AntiKick",
    ["Anti-Spam"] = "AntiSpam",
    ["Anti-Freeze"] = "AntiFreeze",
    ["Anti-Ragdoll"] = "AntiRagdoll",
    ["Anti-Death"] = "AntiDeath",
    ["Anti-Exploit"] = "AntiExploit"
}

local states, buttons = {}, {}
for _, name in ipairs(modules) do
    states[name] = false
end

local function create(class, parent, props)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function corner(obj, radius)
    create("UICorner", obj, {
        CornerRadius = UDim.new(0, radius)
    })
end

-- MAIN MENU
local main = create("Frame", gui, {
    Name = "Main",
    Size = UDim2.fromOffset(330, 455),
    Position = UDim2.new(0.5, -165, 0.5, -227),
    BackgroundColor3 = Color3.fromRGB(20, 20, 30),
    BackgroundTransparency = 0.25,
    BorderSizePixel = 0
})
corner(main, 16)

local mainStroke = create("UIStroke", main, {
    Thickness = 3
})

-- HEADER
local header = create("Frame", main, {
    Size = UDim2.new(1, -12, 0, 52),
    Position = UDim2.fromOffset(6, 6),
    BackgroundColor3 = Color3.fromRGB(40, 40, 55),
    BackgroundTransparency = 0.25,
    BorderSizePixel = 0
})
corner(header, 12)

create("TextLabel", header, {
    Size = UDim2.new(1, -55, 1, 0),
    Position = UDim2.fromOffset(12, 0),
    BackgroundTransparency = 1,
    Text = "⚡ NHT SHADOW V4.5",
    TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.GothamBlack,
    TextSize = 17,
    TextXAlignment = Enum.TextXAlignment.Left
})

local close = create("TextButton", header, {
    Size = UDim2.fromOffset(36, 34),
    Position = UDim2.new(1, -42, 0.5, -17),
    BackgroundColor3 = Color3.fromRGB(90, 45, 55),
    BackgroundTransparency = 0.2,
    Text = "-",
    TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.GothamBold,
    TextSize = 25
})
corner(close, 9)

local status = create("TextLabel", main, {
    Size = UDim2.new(1, -20, 0, 27),
    Position = UDim2.fromOffset(10, 62),
    BackgroundTransparency = 1,
    Text = "NHT SYSTEM | 0 / 13 ACTIVE",
    TextColor3 = Color3.fromRGB(100, 255, 180),
    Font = Enum.Font.GothamBold,
    TextSize = 12
})

-- ALL ON / OFF
local allOn = create("TextButton", main, {
    Size = UDim2.new(0.5, -15, 0, 34),
    Position = UDim2.fromOffset(10, 92),
    BackgroundColor3 = Color3.fromRGB(25, 125, 75),
    BackgroundTransparency = 0.2,
    Text = "BẬT TẤT CẢ",
    TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.GothamBold,
    TextSize = 12
})
corner(allOn, 9)

local allOff = create("TextButton", main, {
    Size = UDim2.new(0.5, -15, 0, 34),
    Position = UDim2.new(0.5, 5, 0, 92),
    BackgroundColor3 = Color3.fromRGB(145, 45, 55),
    BackgroundTransparency = 0.2,
    Text = "TẮT TẤT CẢ",
    TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.GothamBold,
    TextSize = 12
})
corner(allOff, 9)

-- SCROLLING BUTTONS
local list = create("ScrollingFrame", main, {
    Size = UDim2.new(1, -20, 1, -140),
    Position = UDim2.fromOffset(10, 133),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    CanvasSize = UDim2.fromOffset(0, #modules * 46)
})

create("UIListLayout", list, {
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder
})

local function updateStatus()
    local count = 0
    for _, enabled in pairs(states) do
        if enabled then count += 1 end
    end
    status.Text = "NHT SYSTEM | " .. count .. " / 13 ACTIVE"
end

local function send(name, enabled)
    local key = antiKeys[name]

    if key and control then
        task.spawn(function()
            local ok, err = pcall(function()
                control:InvokeServer("SET", {
                    name = key,
                    enabled = enabled
                })
            end)
            if not ok then warn("NHT Anti:", err) end
        end)
    elseif (
        name == "FREEZE" or
        name == "GOD MODE" or
        name == "INVISIBLE"
    ) and powerEvent then
        powerEvent:FireServer(name, enabled)
    else
        warn("NHT: Server chưa kết nối cho " .. name)
    end
end

local function refresh(name)
    local button = buttons[name]
    if not button then return end

    button.Text = name .. "     " ..
        (states[name] and "ON" or "OFF")

    TweenService:Create(button, TweenInfo.new(0.15), {
        BackgroundColor3 = states[name]
            and Color3.fromRGB(25, 125, 75)
            or Color3.fromRGB(45, 45, 60)
    }):Play()

    updateStatus()
end

for index, name in ipairs(modules) do
    local button = create("TextButton", list, {
        Size = UDim2.new(1, -5, 0, 40),
        BackgroundColor3 = Color3.fromRGB(45, 45, 60),
        BackgroundTransparency = 0.25,
        Text = name .. "     OFF",
        TextColor3 = Color3.new(1, 1, 1),
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        LayoutOrder = index
    })
    corner(button, 9)
    buttons[name] = button

    button.Activated:Connect(function()
        states[name] = not states[name]
        refresh(name)
        send(name, states[name])
    end)
end

allOn.Activated:Connect(function()
    for _, name in ipairs(modules) do
        states[name] = true
        refresh(name)
        send(name, true)
    end
end)

allOff.Activated:Connect(function()
    for _, name in ipairs(modules) do
        states[name] = false
        refresh(name)
        send(name, false)
    end
end)

-- MINI ICON
local icon = create("TextButton", gui, {
    Name = "NHT_Reopen",
    Size = UDim2.fromOffset(58, 58),
    Position = UDim2.new(0, 18, 0.5, -29),
    BackgroundColor3 = Color3.fromRGB(20, 20, 30),
    BackgroundTransparency = 0.25,
    Text = "⚡",
    TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.GothamBlack,
    TextSize = 31,
    Visible = false,
    Active = true
})
corner(icon, 50)

local iconStroke = create("UIStroke", icon, {
    Thickness = 3
})

-- DRAG SUPPORT
local function makeDraggable(object, handle, onTap)
    local dragging = false
    local moved = false
    local startInput
    local startPosition
    local activeTouch

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then

            dragging = true
            moved = false
            startInput = input.Position
            startPosition = object.Position

            if input.UserInputType == Enum.UserInputType.Touch then
                activeTouch = input
            end
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if not dragging then return end

        local mouseMove = input.UserInputType ==
            Enum.UserInputType.MouseMovement
        local touchMove = input == activeTouch

        if mouseMove or touchMove then
            local delta = input.Position - startInput

            if math.abs(delta.X) + math.abs(delta.Y) > 6 then
                moved = true
            end

            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input == activeTouch then

            local wasMoved = moved
            dragging = false
            activeTouch = nil

            if onTap and not wasMoved then
                onTap()
            end
        end
    end)
end

makeDraggable(main, header)

makeDraggable(icon, icon, function()
    main.Visible = true
    icon.Visible = false
end)

close.Activated:Connect(function()
    main.Visible = false
    icon.Visible = true
end)

-- RGB BORDER
task.spawn(function()
    local hue = 0
    while gui.Parent do
        hue = (hue + 0.004) % 1
        local color = Color3.fromHSV(hue, 1, 1)
        mainStroke.Color = color
        iconStroke.Color = color
        task.wait(0.03)
    end
end)

print("NHT SHADOW V4.5 CLIENT LOADED")
