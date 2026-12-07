local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = player:WaitForChild("PlayerGui")

local function findReel()
    for _, obj in ipairs(gui:GetDescendants()) do
        if obj:IsA("GuiButton") then
            local text = obj:IsA("TextButton") and obj.Text or ""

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

local reel = findReel()

if reel then
    print("FOUND REEL BUTTON:", reel:GetFullName())
else
    warn("REEL BUTTON STILL NOT FOUND")
end
