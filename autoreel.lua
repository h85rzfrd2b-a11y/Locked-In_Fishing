
-- Locked In Fishing | Delta iOS
-- Auto Reel V5

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = player:WaitForChild("PlayerGui")

local function getFishingControls()
    local hud = gui:FindFirstChild("FishingHUD")
    local canvas = hud and hud:FindFirstChild("Canvas")
    local action = canvas and canvas:FindFirstChild("Action")
    local button = action and action:FindFirstChild("TextButton")
    local line = button and button:FindFirstChild("Line")

    return button, line
end

local function getStatus(line)
    if not line or not line:IsA("TextLabel") then
        return "UNKNOWN"
    end

    local text = line.Text:upper()

    if text:find("LINE RUNNING") then
        return "RUNNING"
    end

    if text:find("SLACK") or text:find("REEL") then
        return "REEL"
    end

    return "UNKNOWN"
end

print("=== AUTO REEL V5 STARTED ===")

local previousStatus = ""

while task.wait(0.15) do
    local button, line = getFishingControls()

    if not button or not line then
        if previousStatus ~= "NOT FOUND" then
            warn("Fishing controls not found")
            previousStatus = "NOT FOUND"
        end
        continue
    end

    local status = getStatus(line)

    if status ~= previousStatus then
        print("FISHING STATUS:", status)
        print("ACTION TEXT:", line.Text)
        previousStatus = status
    end

    if status == "RUNNING" then
        -- Pause reeling while line is running

    elseif status == "REEL" then
        if firesignal then
            firesignal(button.Activated)
        else
            warn("Delta firesignal unavailable")
            break
        end
    end
end
