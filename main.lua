 -- SCRIPT: Invisible Hard v1.0 [ULTIMATE RECTANGLE EDITION]
-- DEVELOPER: Vikk official | POWERED BY: QUANTUM V14.0

local Player = game:GetService("Players").LocalPlayer
local RS = game:GetService("RunService")
local Rep = game:GetService("ReplicatedStorage")

-- [UI PRO RECTANGLE]
local Gui = Instance.new("ScreenGui", Player:WaitForChild("PlayerGui"))
local Main = Instance.new("Frame", Gui); Main.Size = UDim2.new(0, 300, 0, 400); Main.Position = UDim2.new(0.5, -150, 0.5, -200)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 15); Main.Active = true; Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8)
local Stroke = Instance.new("UIStroke", Main); Stroke.Thickness = 2
spawn(function() while wait() do for i = 0, 1, 0.01 do Stroke.Color = Color3.fromHSV(i, 1, 1); wait(0.05) end end end)

-- Auth
local Auth = Instance.new("Frame", Gui); Auth.Size = UDim2.new(0, 200, 0, 100); Auth.Position = UDim2.new(0.5, -100, 0.5, -50)
local Box = Instance.new("TextBox", Auth); Box.Size = UDim2.new(1,0,0,40); Box.PlaceholderText = "Input Key"
local Btn = Instance.new("TextButton", Auth); Btn.Size = UDim2.new(1,0,0,40); Btn.Position = UDim2.new(0,0,0,50); Btn.Text = "LOGIN"
Btn.MouseButton1Click:Connect(function()
    if Box.Text == "24032010" then Auth:Destroy(); Main.Visible = true else Box.Text = "WRONG KEY!" end
end)

-- Toggle
local function AddToggle(name, callback)
    local btn = Instance.new("TextButton", Main); btn.Size = UDim2.new(0.9, 0, 0, 45); btn.Position = UDim2.new(0.05, 0, 0, #Main:GetChildren() * 50 - 45)
    btn.Text = name .. " [OFF]"; btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state; btn.Text = name .. (state and " [ON]" or " [OFF]")
        btn.BackgroundColor3 = state and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(30, 30, 30); callback(state)
    end)
end

getgenv().AC = false; getgenv().MF = false; getgenv().AS = false
AddToggle("Auto Coin (Baisi)", function(s) getgenv().AC = s end)
AddToggle("Magnet ke Pangkalan", function(s) getgenv().MF = s end)
AddToggle("Anti-Steal", function(s) getgenv().AS = s end)

RS.Heartbeat:Connect(function()
    if getgenv().AC then pcall(function() for _,v in pairs(Rep:GetDescendants()) do if v:IsA("RemoteEvent") and v.Name:lower():find("coin") then v:FireServer() end end end) end
    if getgenv().MF then 
        local Base = workspace:FindFirstChild(Player.Name .. "Base") or workspace:FindFirstChild("Base")
        if Base then for _,v in pairs(workspace:GetDescendants()) do if v.Name:lower():find("fish") and v:IsA("BasePart") then v.CFrame = Base.CFrame + Vector3.new(0,2,0) end end end
    end
    if getgenv().AS then for _,v in pairs(workspace:GetDescendants()) do if v.Name:lower():find("fish") and v:IsA("BasePart") then v.Anchored = true end end end
end)
Main.Visible = false
