-- GARDEN HACK HUB v1.0
-- Compact UI Demo

local P = game:GetService("Players").LocalPlayer
local G = Instance.new("ScreenGui")
G.Name = "GardenHub"
G.ResetOnSpawn = false
G.Parent = P:WaitForChild("PlayerGui")

local F = Instance.new("Frame", G)
F.Size = UDim2.fromOffset(220, 260)
F.Position = UDim2.new(.5,-110,.5,-130)
F.BackgroundColor3 = Color3.fromRGB(12,18,14)
F.Active = true
F.Draggable = true

local C = Instance.new("UICorner",F)
C.CornerRadius = UDim.new(0,12)

local S = Instance.new("UIStroke",F)
S.Color = Color3.fromRGB(50,255,100)

local function button(name,y,callback)
    local B = Instance.new("TextButton",F)
    B.Size = UDim2.new(1,-20,0,32)
    B.Position = UDim2.fromOffset(10,y)
    B.BackgroundColor3 = Color3.fromRGB(25,55,35)
    B.TextColor3 = Color3.new(1,1,1)
    B.Text = name
    B.TextSize = 13
    B.Font = Enum.Font.GothamBold
    Instance.new("UICorner",B)
    B.MouseButton1Click:Connect(callback)
    return B
end

local function toggle(name,y)
    local on = false
    local B = button(name.." : OFF",y,function()
        on = not on
        B.Text = name.." : "..(on and "ON" or "OFF")
    end)
end

local T = Instance.new("TextLabel",F)
T.Size = UDim2.new(1,0,0,40)
T.BackgroundTransparency = 1
T.Text = "GARDEN HUB 🌱"
T.TextColor3 = Color3.fromRGB(80,255,120)
T.Font = Enum.Font.GothamBold
T.TextSize = 18

toggle("Auto Farm (DEMO)",45)
toggle("Auto Collect (DEMO)",83)
toggle("Auto Buy (DEMO)",121)

local money = 1000000
local M = button("Virtual Money: 1000000",159,function()
    money = money + 1000000
    M.Text = "Virtual Money: "..money
end)

button("CLOSE HUB",205,function()
    G:Destroy()
end)
