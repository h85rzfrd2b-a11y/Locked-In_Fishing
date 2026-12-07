
-- Locked In Fishing | Delta iOS
-- Auto Reel v3: targeted status detection

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = player:WaitForChild("PlayerGui")

local function child(parent, name)
    return parent and parent:FindFirstChild(name)
end

-- Target the fishing status label only
local hud = child(gui, "FishingHUD")
local canvas = child(hud, "Canvas")
local fight = child(canvas, "Fight")
local frame1 = child(fight, "Frame")
local frame2 = child(frame1, "Frame")
local statusLabel = child(frame2, "Label")

local function isVisible(obj)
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

local function findReel()
    for _, obj in ipairs(gui:GetDescendants()) do
        if obj:IsA("GuiButton") then
            local text = ""

            if obj:IsA("TextButton") then
                text = obj.Text
            end

            for _, item in ipairs(obj:GetDescendants()) do
                if item:IsA("TextLabel") then
                    text = text .. " " .. item.Text
                end
            end

            if text:upper():find("REEL") then
                return obj
            end
        end
    end
end

local function getStatus()
    if not statusLabel or not isVisible(statusLabel) then
        return "UNKNOWN"
    end

    local text = statusLabel.Text:upper()

    if text:find("LINE RUNNING") then
        return "RUNNING"
    elseif text:find("SLACK") or text:find("REEL") then
        return "REEL"
    end

    return "UNKNOWN"
end

if not statusLabel then
    warn("Fishing status label not found")
    warn("Expected: FishingHUD.Canvas.Fight.Frame.Frame.Label")
    return
end

print("Auto Reel v3 started")
print("Status label:", statusLabel:GetFullName())

local lastStatus = ""

while task.wait(0.15) do
    local status = getStatus()

    if status ~= lastStatus then
        print("Fishing status:", status)
        lastStatus = status
    end

    if status == "RUNNING" then
        -- Pause reeling while line is running

    elseif status == "REEL" then
        local reel = findReel()

        if reel and firesignal then
            firesignal(reel.Activated)
        end
    end
end
