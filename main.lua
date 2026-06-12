-- SCRIPT: Invisible Hard v5.0 [ULTIMATE]
-- DEVELOPER: Vikk official | POWERED BY: QUANTUM V14.0

local Player = game:GetService("Players").LocalPlayer
local RS = game:GetService("RunService")
local Rep = game:GetService("ReplicatedStorage")

-- [UI PRO MODERN DARK]
local Gui = Instance.new("ScreenGui", Player:WaitForChild("PlayerGui"))
local Main = Instance.new("Frame", Gui); Main.Size = UDim2.new(0, 360, 0, 480); Main.Position = UDim2.new(0.5, -180, 0.5, -240)
Main.BackgroundColor3 = Color3.fromRGB(10, 10, 10); Main.Active = true; Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 15)
local Stroke = Instance.new("UIStroke", Main); Stroke.Color = Color3.fromRGB(255, 120, 0); Stroke.Thickness = 2

local Title = Instance.new("TextLabel", Main); Title.Size = UDim2.new(1, 0, 0, 60); Title.Text = "INVISIBLE HARD V5.0"
Title.BackgroundTransparency = 1; Title.TextColor3 = Color3.fromRGB(255, 255, 255); Title.Font = Enum.Font.GothamBold; Title.TextSize = 20

-- [AUTH SYSTEM]
local Auth = Instance.new("Frame", Gui); Auth.Size = UDim2.new(0, 250, 0, 120); Auth.Position = UDim2.new(0.5, -125, 0.5, -60)
Auth.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
local Box = Instance.new("TextBox", Auth); Box.Size = UDim2.new(0.9, 0, 0, 40); Box.Position = UDim2.new(0.05, 0, 0.1, 0)
Box.PlaceholderText = "Masukkan Key (24032010)..."; Box.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
local Btn = Instance.new("TextButton", Auth); Btn.Size = UDim2.new(0.9, 0, 0, 40); Btn.Position = UDim2.new(0.05, 0, 0.6, 0)
Btn.Text = "LOGIN AKSES"; Btn.BackgroundColor3 = Color3.fromRGB(255, 120, 0)

Btn.MouseButton1Click:Connect(function()
    if Box.Text == "24032010" then Auth:Destroy(); Main.Visible = true else Box.Text = "KEY SALAH!" end
end)

-- [LOGIC GACOR]
local function AddToggle(name, callback)
    local btn = Instance.new("TextButton", Main); btn.Size = UDim2.new(0.9, 0, 0, 50); btn.Position = UDim2.new(0.05, 0, 0, #Main:GetChildren() * 60 - 50)
    btn.Text = name .. " [OFF]"; btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state; btn.Text = name .. (state and " [ON]" or " [OFF]")
        btn.BackgroundColor3 = state and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(30, 30, 30); callback(state)
    end)
end

getgenv().AC = false; getgenv().MF = false; getgenv().AS = false
AddToggle("Auto Coin (Baisi)", function(s) getgenv().AC = s end)
AddToggle("Magnet Semua Ikan", function(s) getgenv().MF = s end)
AddToggle("Anti-Steal Proteksi", function(s) getgenv().AS = s end)

RS.Heartbeat:Connect(function()
    if getgenv().AC then pcall(function() for _,v in pairs(Rep:GetDescendants()) do if v:IsA("RemoteEvent") and v.Name:lower():find("coin") then v:FireServer() end end end) end
    if getgenv().MF then pcall(function() for _,v in pairs(workspace:GetDescendants()) do if v.Name:lower():find("fish") and v:IsA("BasePart") then v.CFrame = Player.Character.HumanoidRootPart.CFrame end end end) end
    if getgenv().AS then pcall(function() for _,v in pairs(workspace:GetDescendants()) do if v.Name:lower():find("fish") and v:IsA("BasePart") then v.Anchored = true end end end) end
end)

Main.Visible = false
