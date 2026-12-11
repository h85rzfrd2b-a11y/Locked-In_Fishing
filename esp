
-- LOCKED IN FISHING
-- BROAD WORKSPACE SCANNER

local Workspace = game:GetService("Workspace")

print("=== WORKSPACE SCAN START ===")

local count = 0

for _, obj in ipairs(Workspace:GetDescendants()) do
    local name = obj.Name:lower()

    if name:find("fish")
    or name:find("shark")
    or name:find("marlin")
    or name:find("bait")
    or name:find("catch")
    or name:find("model") then

        count += 1

        print(
            "FOUND:", obj:GetFullName(),
            "| CLASS:", obj.ClassName
        )
    end
end

print("TOTAL MATCHES:", count)
print("=== WORKSPACE SCAN END ===")
