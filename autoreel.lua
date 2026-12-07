-- Locked In Fishing | Delta iOS Test
-- Automatic reel control

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local running = true

local function findReel()
    for _, obj in ipairs(player.PlayerGui:GetDescendants()) do
        if obj:IsA("TextButton") and obj.Text:upper():find("REEL") then
            return obj
        end
    end
end

local function findStatus()
    for _, obj in ipairs(player.PlayerGui:GetDescendants()) do
        if obj:IsA("TextLabel") then
            local t = obj.Text:upper()
            if t:find("LINE RUNNING") or t:find("SLACK") then
                return t
            end
        end
    end
end

local reel = findReel()

if not reel then
    warn("REEL button not found. Start a fishing fight first.")
    return
end

print("Auto Reel test started!")

while running and task.wait(0.15) do
    local status = findStatus()

    if status and status:find("LINE RUNNING") then
        print("Line running - stopping reel")
    else
        if firesignal then
            firesignal(reel.Activated)
        else
            warn("Delta does not support firesignal")
            break
        end
    end
end
