
-- Locked In Fishing | Delta iOS
-- Auto Reel V4

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = player:WaitForChild("PlayerGui")

local function getStatusLabel()
    local hud = gui:FindFirstChild("FishingHUD")
    if not hud then return nil end

    local canvas = hud:FindFirstChild("Canvas")
    local fight = canvas and canvas:FindFirstChild("Fight")
    local frame1 = fight and fight:FindFirstChild("Frame")
    local frame2 = frame1 and frame1:FindFirstChild("Frame")

    return frame2 and frame2:FindFirstChild("Label")
end

local function visible(obj)
    local current = obj

    while current and current ~= gui do
        if current:IsA("GuiObject") and not current.Visible then
            return false
        end

        if current:IsA("ScreenGui") and not current.Enabled then
            return false
        end

        current = current.Parent
    end

    return true
end

local function getStatus()
    local label = getStatusLabel()

    if not label or not visible(label) then
        return "UNKNOWN"
    end

    local text = label.Text:upper()

    if text:find("LINE RUNNING") then
        return "RUNNING"
    elseif text:find("SLACK") or text:find("REEL") then
        return "REEL"
    end

    return "UNKNOWN"
end

local function findReel()
    for _, obj in ipairs(gui:GetDescendants()) do
        if obj:IsA("GuiButton") and visible(obj) then
            local text = ""

            if obj:IsA("TextButton") then
                text = obj.Text
            end

            for _, child in ipairs(obj:GetDescendants()) do
                if child:IsA("TextLabel") then
                    text = text .. " " .. child.Text
                end
            end

            if text:upper():find("REEL") then
                return obj
            end
        end
    end
end

print("Auto Reel V4 started")

local previousStatus = ""

while task.wait(0.15) do
    local status = getStatus()

    if status ~= previousStatus then
        print("Fishing status:", status)
        previousStatus = status
    end

    if status == "REEL" then
        local button = findReel()

        if button and firesignal then
            firesignal(button.Activated)
        end
    end
end
