-- PURPLE NEON | RETAIL TYCOON
-- Local visual UI demo. Automation buttons are placeholders only.
-- Intended for Roblox Studio LocalScript; executor compatibility is not guaranteed.

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local player = Players.LocalPlayer

local old = player:WaitForChild("PlayerGui"):FindFirstChild("PurpleNeon")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "PurpleNeon"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local purple = Color3.fromRGB(180, 50, 255)
local dark = Color3.fromRGB(20, 10, 35)

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(330, 420)
main.Position = UDim2.new(.5, -165, .5, -210)
main.BackgroundColor3 = dark
main.Active = true
main.Draggable = true
main.Parent = gui

local corner = Instance.new("UICorner", main)
corner.CornerRadius = UDim.new(0, 14)
local outline = Instance.new("UIStroke", main)
outline.Color = purple
outline.Thickness = 2

local function makeButton(parent, text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -24, 0, 38)
    b.Position = UDim2.fromOffset(12, y)
    b.BackgroundColor3 = Color3.fromRGB(48, 22, 75)
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.Text = text
    b.Parent = parent
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    local s = Instance.new("UIStroke", b)
    s.Color = purple
    b.MouseButton1Click:Connect(callback)
    return b
end

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "✦ PURPLE NEON ✦"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 21
title.Parent = main

local pages = {}
local function createPage(name)
    local p = Instance.new("Frame")
    p.Size = UDim2.new(1, 0, 1, -105)
    p.Position = UDim2.fromOffset(0, 105)
    p.BackgroundTransparency = 1
    p.Visible = false
    p.Parent = main
    pages[name] = p
    return p
end

local function showPage(name)
    for n,p in pairs(pages) do p.Visible = n == name end
end

local home = createPage("Главная")
local map = createPage("Карта")
local colors = createPage("Цвета")

local function makeTab(name, x)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(100, 34)
    b.Position = UDim2.fromOffset(x, 58)
    b.BackgroundColor3 = Color3.fromRGB(55, 25, 85)
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = name
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.Parent = main
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,8)
    b.MouseButton1Click:Connect(function() showPage(name) end)
end

makeTab("Главная", 8)
makeTab("Карта", 115)
makeTab("Цвета", 222)

local product = "Диван"
local amount = 1
local productBtn
productBtn = makeButton(home, "Товар: Диван", 5, function()
    local list = {"Диван","Стол","Стул","Шкаф","Кровать"}
    local index = table.find(list, product) or 1
    product = list[index % #list + 1]
    productBtn.Text = "Товар: " .. product
end)

local amountBtn
amountBtn = makeButton(home, "Количество: 1", 50, function()
    amount = amount + 1
    if amount > 100 then amount = 1 end
    amountBtn.Text = "Количество: " .. amount
end)

local autoBuy, autoDelivery = false, false
local buyBtn, deliveryBtn
buyBtn = makeButton(home, "Авто-закупка: ВЫКЛ", 95, function()
    autoBuy = not autoBuy
    buyBtn.Text = "Авто-закупка: " .. (autoBuy and "ВКЛ" or "ВЫКЛ")
end)
deliveryBtn = makeButton(home, "Авто-отвозка: ВЫКЛ", 140, function()
    autoDelivery = not autoDelivery
    deliveryBtn.Text = "Авто-отвозка: " .. (autoDelivery and "ВКЛ" or "ВЫКЛ")
end)
makeButton(home, "Автоматизация: демо-режим", 185, function()
    print("Автоматизация не подключена")
end)

makeButton(map, "☀ День", 5, function() Lighting.ClockTime = 14 end)
makeButton(map, "☾ Ночь", 50, function() Lighting.ClockTime = 0 end)
makeButton(map, "Яркость +", 95, function()
    Lighting.Brightness = math.clamp(Lighting.Brightness + 0.5, 0, 10)
end)
makeButton(map, "Яркость -", 140, function()
    Lighting.Brightness = math.clamp(Lighting.Brightness - 0.5, 0, 10)
end)

local correction = Lighting:FindFirstChild("PurpleNeonFX")
if not correction then
    correction = Instance.new("ColorCorrectionEffect")
    correction.Name = "PurpleNeonFX"
    correction.Parent = Lighting
end
makeButton(map, "Эффект дождя", 185, function()
    correction.TintColor = Color3.fromRGB(165,180,220)
    correction.Saturation = -0.3
end)
makeButton(map, "Ясная погода", 230, function()
    correction.TintColor = Color3.new(1,1,1)
    correction.Saturation = 0
end)

local palette = {
    {"Фиолетовый", Color3.fromRGB(180,50,255)},
    {"Синий", Color3.fromRGB(30,120,255)},
    {"Розовый", Color3.fromRGB(255,40,170)},
    {"Зелёный", Color3.fromRGB(30,220,130)},
    {"Красный", Color3.fromRGB(255,40,60)}
}
for i,item in ipairs(palette) do
    makeButton(colors, item[1], 5 + (i-1)*45, function()
        purple = item[2]
        outline.Color = purple
        for _,obj in ipairs(main:GetDescendants()) do
            if obj:IsA("UIStroke") then obj.Color = purple end
        end
    end)
end

local hide = Instance.new("TextButton")
hide.Size = UDim2.fromOffset(30,30)
hide.Position = UDim2.new(1,-38,0,9)
hide.Text = "×"
hide.TextColor3 = Color3.new(1,1,1)
hide.BackgroundColor3 = purple
hide.Parent = main
Instance.new("UICorner", hide)

local reopen = Instance.new("TextButton")
reopen.Size = UDim2.fromOffset(120,40)
reopen.Position = UDim2.new(0,15,.5,0)
reopen.Text = "OPEN MENU"
reopen.BackgroundColor3 = purple
reopen.TextColor3 = Color3.new(1,1,1)
reopen.Visible = false
reopen.Parent = gui
Instance.new("UICorner", reopen)

hide.MouseButton1Click:Connect(function()
    main.Visible = false
    reopen.Visible = true
end)
reopen.MouseButton1Click:Connect(function()
    main.Visible = true
    reopen.Visible = false
end)

showPage("Главная")
print("PURPLE NEON LOADED")
