
-- Locked In Fishing | Auto Catch
-- Delta iOS diagnostic build

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

print("=== LOCKED IN FISHING SCAN ===")

for _, gui in ipairs(playerGui:GetDescendants()) do
    if gui:IsA("GuiObject") then
        local text = ""

        if gui:IsA("TextLabel")
        or gui:IsA("TextButton")
        or gui:IsA("TextBox") then
            text = gui.Text
        end

        local name = gui.Name:lower()
        local content = text:lower()

        if name:find("fish")
        or name:find("drag")
        or name:find("reel")
        or name:find("line")
        or name:find("jump")
        or content:find("reel")
        or content:find("drag")
        or content:find("running") then

            print(
                "FOUND:",
                gui:GetFullName(),
                "TEXT:",
                text,
                "VISIBLE:",
                gui.Visible,
                "POSITION:",
                tostring(gui.AbsolutePosition),
                "SIZE:",
                tostring(gui.AbsoluteSize)
            )
        end
    end
end

print("=== SCAN FINISHED ===")
