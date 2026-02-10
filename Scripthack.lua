local DrRayLibrary = loadstring(game:HttpGet("https://raw.githubusercontent.com/AZYsGithub/DrRay-UI-Library/main/DrRay.lua"))()

local window = DrRayLibrary:Load("Cube Game", "Default")

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local tab1 = window:newTab("Auto Farm")
local AutoTP = false
local dangFarm = false
local TP_CFrame = CFrame.new(
    24.1219921,
    23.7067757,
   -0.209543303,
    0.870388865,
    1.66377738e-08,
   -0.492364973,
    4.13727186e-09,
    1,
    4.11052987e-08,
    0.492364973,
   -4.11052987e-08,
    0.870388865
)

tab1:newToggle("Bật / Tắt Auto TP", "", false, function(state)
    AutoTP = state
    if AutoTP then
        task.spawn(function()
            while AutoTP do
                local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                local hrp = char:WaitForChild("HumanoidRootPart")
                hrp.CFrame = TP_CFrame
                task.wait(0.2)
            end
        end)
    end
end)

tab1:newButton("TP 1 Lần", "", function()
    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart")
    hrp.CFrame = TP_CFrame
end)

tab1:newToggle("Bật / Tắt Auto Farm", "", false, function(state)
    dangFarm = state
    if dangFarm then
        task.spawn(function()
            while dangFarm do
                local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                local hrp = char:WaitForChild("HumanoidRootPart")
                hrp.CFrame = TP_CFrame
                task.wait(0.5)
            end
        end)
    end
end)

local tab2 = window:newTab("Chống Hồi Chiêu")
local AntiCD = false

tab2:newToggle("Bật / Tắt Anti Cooldown", "", false, function(state)
    AntiCD = state
    if AntiCD then
        task.spawn(function()
            while AntiCD do
                local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                for _, v in pairs(char:GetDescendants()) do
                    if v:IsA("NumberValue") and string.find(string.lower(v.Name), "cooldown") then
                        v.Value = 0
                    end
                end
                task.wait(0.1)
            end
        end)
    end
end)