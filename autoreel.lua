

-- Locked In Fishing | Delta iOS

-- Action Inspector V2

local player = game:GetService("Players").LocalPlayer

local gui = player:WaitForChild("PlayerGui")

local hud = gui:WaitForChild("FishingHUD")

local canvas = hud:WaitForChild("Canvas")

local action = canvas:WaitForChild("Action")

local button = action:WaitForChild("TextButton")

print("=== ACTION INSPECTOR V2 ===")

local function inspect(obj)

    local text = ""

    if obj:IsA("TextLabel")

    or obj:IsA("TextButton")

    or obj:IsA("TextBox") then

        text = obj.Text

    end

    print(

        "PATH:", obj:GetFullName(),

        "| CLASS:", obj.ClassName,

        "| TEXT:", text

    )

end

inspect(button)

for _, obj in ipairs(button:GetDescendants()) do

    inspect(obj)

end

print("=== INSPECTION COMPLETE ===")
