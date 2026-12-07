
-- Locked In Fishing | Delta iOS
-- Auto Reel v2

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = player:WaitForChild("PlayerGui")

local function getButtonText(obj)
    local text = ""

    if obj:IsA("TextButton") then
        text = obj.Text
    end

    for _, child in ipairs(obj:GetDescendants()) do
        if child:IsA("TextLabel") then
            text = text .. " " .. child.Text
        end
    end

    return text:upper()
end

local function findReel()
    for _, obj in ipairs(gui:GetDescendants()) do
        if obj:IsA("GuiButton") then
            if getButtonText(obj):find("REEL") then
                return obj
            end
        end
    end
end

local function getStatus()
    for _, obj in ipairs(gui:GetDescendants()) do
        if obj:IsA("TextLabel") then
            local text = obj.Text:upper()

            if text:find("LINE RUNNING") then
                return "RUNNING"
            end

            if text:find("SLACK") then
                return "REEL"
            end
        end
    end

    return "REEL"
end

print("Auto Reel v2 started")

while task.wait(0.2) do
    local reel = findReel()

    if not reel then
        warn("Waiting for REEL button...")
        continue
    end

    if getStatus() == "RUNNING" then
        print("Line running - pause")
    elseif firesignal then
        firesignal(reel.Activated)
    else
        warn("Delta firesignal unavailable")
        break
    end
end
