--[[
    حقوق السكربت: مسلم (MUSLIM)
    الوصف: قفز لانهائي عند الاقتراب من الحائط فقط
]]--

local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local UserInputService = game:GetService("UserInputService")

-- إعدادات السكربت
local DetectionRange = 5 -- المسافة المطلوبة ليكون اللاعب قريباً من الحائط
local JumpPower = 50 -- قوة القفزة

-- وظيفة للبحث عن أقرب حائط
local function isNearWall()
    local rootPart = Character:FindFirstChild("HumanoidRootPart")
    if not rootPart then return false end

    -- إرسال "Raycast" في عدة اتجاهات حول اللاعب للتأكد من وجود حائط
    local directions = {
        rootPart.CFrame.LookVector,
        -rootPart.CFrame.LookVector,
        rootPart.CFrame.RightVector,
        -rootPart.CFrame.RightVector
    }

    local params = RaycastParams.new()
    params.FilterDescendantsInstances = {Character}
    params.FilterType = Enum.RaycastFilterType.Blacklist

    for _, dir in pairs(directions) do
        local result = game.Workspace:Raycast(rootPart.Position, dir * DetectionRange, params)
        if result then
            return true -- اللاعب قريب من حائط
        end
    end
    
    return false
end

-- تفعيل القفز اللانهائي عند الضغط على Space
UserInputService.JumpRequest:Connect(function()
    if isNearWall() then
        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

print("تم تفعيل سكربت مسلم بنجاح - القفز اللانهائي يعمل بجانب الحوائط فقط")
