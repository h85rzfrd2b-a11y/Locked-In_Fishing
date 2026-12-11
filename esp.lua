
-- LOCKED IN FISHING
-- STRIPED MARLIN + GOBLIN SHARK ESP
-- Delta iOS

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer

local TARGETS = {
    ["striped marlin"] = {
        color = Color3.fromRGB(255, 190, 40)
    },
    ["goblin shark"] = {
        color = Color3.fromRGB(190, 70, 255)
    }
}

local tracked = {}

local function getPart(obj)
    if obj:IsA("BasePart") then
        return obj
    end

    if obj:IsA("Model") then
        return obj.PrimaryPart
            or obj:FindFirstChildWhichIsA("BasePart", true)
    end

    return obj:FindFirstChildWhichIsA("BasePart", true)
end

local function getTarget(obj)
    local name = obj.Name:lower()

    for target, settings in pairs(TARGETS) do
        local normalizedTarget = target:lower()

        if name:find(normalizedTarget, 1, true) then
            return target, settings
        end
    end
end

local function addESP(obj, target, settings)
    if tracked[obj] then return end

    local part = getPart(obj)
    if not part then return end

    local highlight = Instance.new("Highlight")
    highlight.Name = "FishESP_Highlight"
    highlight.Adornee = obj
    highlight.FillColor = settings.color
    highlight.OutlineColor = settings.color
    highlight.FillTransparency = 0.65
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = obj

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "FishESP_Label"
    billboard.Adornee = part
    billboard.Size = UDim2.new(0, 180, 0, 45)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = player:WaitForChild("PlayerGui")

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = settings.color
    label.TextStrokeTransparency = 0
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = billboard

    tracked[obj] = {
        highlight = highlight,
        billboard = billboard,
        label = label,
        part = part,
        target = target
    }

    print("[FISH ESP] Found:", target)
end

local function scan()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        local target, settings = getTarget(obj)

        if target then
            addESP(obj, target, settings)
        end
    end
end

task.spawn(function()
    while task.wait(2) do
        scan()

        local character = player.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")

        for obj, data in pairs(tracked) do
            if not obj.Parent then
                data.billboard:Destroy()
                data.highlight:Destroy()
                tracked[obj] = nil
            elseif root and data.part.Parent then
                local distance =
                    (root.Position - data.part.Position).Magnitude

                data.label.Text = string.format(
                    "%s | %.0f studs",
                    data.target,
                    distance
                )
            end
        end
    end
end)

scan()

print("================================")
print(" STRIPED MARLIN + GOBLIN SHARK ESP")
print(" ESP ACTIVE")
print("================================")
