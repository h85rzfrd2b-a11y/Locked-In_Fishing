

-- Locked In Fishing | Delta iOS

-- Action Control Inspector

local player = game:GetService("Players").LocalPlayer

local gui = player:WaitForChild("PlayerGui")

local hud = gui:WaitForChild("FishingHUD")

local canvas = hud:WaitForChild("Canvas")

local action = canvas:WaitForChild("Action")

local button = action:WaitForChild("TextButton")

print("=== ACTION CONTROL INSPECTOR ===")

for _, obj in ipairs(button:GetDescendants()) do

    local text = ""

    if obj:IsA("TextLabel") or obj:IsA("TextButton") then

        text = obj.Text

    end

    print(

        obj:GetFullName(),

        "CLASS:", obj.ClassName,

        "TEXT:", text,

        "VISIBLE:", obj.Visible

    )

end

print("=== INSPECTION COMPLETE ===")
