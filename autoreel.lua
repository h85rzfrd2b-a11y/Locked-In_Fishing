

-- Locked In Fishing | Delta iOS

-- Auto Reel V6

local Players = game:GetService("Players")

local player = Players.LocalPlayer

local gui = player:WaitForChild("PlayerGui")

local function findControls()

    local hud = gui:FindFirstChild("FishingHUD")

    local canvas = hud and hud:FindFirstChild("Canvas")

    local action = canvas and canvas:FindFirstChild("Action")

    local button = action and action:FindFirstChild("TextButton")

    local content = button and button:FindFirstChild("Content")

    local label = content and content:FindFirstChild("TextLabel")

    return button, label

end

print("=== AUTO REEL V6 STARTED ===")

while task.wait(0.15) do

    local button, label = findControls()

    if not button or not label then

        continue

    end

    if not button.Visible then

        continue

    end

    if label.Text:upper():find("REEL") then

        if firesignal then

            firesignal(button.Activated)

        end

    end

end
