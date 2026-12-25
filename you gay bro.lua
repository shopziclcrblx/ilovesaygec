
--========================================
-- BLOX FRUITS SMART MAP CULLING V5
-- CPU OPTIMIZED + SKILL EFFECT REMOVER
--========================================

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local Player = Players.LocalPlayer

-- CONFIG
local SHOW_RADIUS = 30
local HIDE_RADIUS = 50

local MOVE_THRESHOLD = 6
local BATCH_SIZE = 50
local BATCH_DELAY = 0.01

-- STORAGE
local Parts = {}
local NewObjects = {}

local Scanning = false

-- SKILL EFFECT CLASSES
local EFFECT_CLASSES = {
    ParticleEmitter = true,
    Trail = true,
    Beam = true,
    Smoke = true,
    Fire = true,
    Sparkles = true,
    PointLight = true,
    SpotLight = true,
    SurfaceLight = true,
    Highlight = true,
}

local Effects = {}

-- Check NPC / Player
local function IsCharacterOrNPC(part)
    local model = part:FindFirstAncestorOfClass("Model")

    while model do
        if model:FindFirstChildOfClass("Humanoid") then
            return true
        end

        model = model.Parent
            and model.Parent:FindFirstAncestorOfClass("Model")
    end

    return false
end

-- Distance to actual surface
local function SurfaceDistance(part, position)
    local localPos = part.CFrame:PointToObjectSpace(position)
    local half = part.Size / 2

    local closest = Vector3.new(
        math.clamp(localPos.X, -half.X, half.X),
        math.clamp(localPos.Y, -half.Y, half.Y),
        math.clamp(localPos.Z, -half.Z, half.Z)
    )

    local worldPoint = part.CFrame:PointToWorldSpace(closest)

    return (worldPoint - position).Magnitude
end

-- Disable skill effects
local function DisableEffect(obj)
    if EFFECT_CLASSES[obj.ClassName] then
        if Effects[obj] == nil then
            Effects[obj] = obj.Enabled
        end

        obj.Enabled = false

    elseif obj:IsA("Explosion") then
        obj.Visible = false
    end
end

-- Register objects
local function Register(obj)

    -- Map parts
    if obj:IsA("BasePart") then

        if not Parts[obj] then
            Parts[obj] = {
                original = obj.LocalTransparencyModifier,
                visible = true
            }

            table.insert(NewObjects, obj)
        end
    end

    -- Skill effects
    DisableEffect(obj)
end

-- Existing map and effects
for _, obj in ipairs(Workspace:GetDescendants()) do
    Register(obj)
end

-- Automatically detect new map / skill effects
Workspace.DescendantAdded:Connect(Register)

-- Update one map part
local function UpdatePart(part, center)

    local data = Parts[part]

    if not data or not part.Parent then
        Parts[part] = nil
        return
    end

    if IsCharacterOrNPC(part) then
        return
    end

    local distance = SurfaceDistance(part, center)
    local show = data.visible

    if data.visible and distance > HIDE_RADIUS then
        show = false

    elseif not data.visible and distance <= SHOW_RADIUS then
        show = true
    end

    if show ~= data.visible then
        data.visible = show

        part.LocalTransparencyModifier =
            show and data.original or 1
    end
end

-- Process map batches
local function ScanMap()

    if Scanning then return end
    Scanning = true

    local snapshot = {}

    for part in pairs(Parts) do
        table.insert(snapshot, part)
    end

    local index = 1

    while index <= #snapshot do

        local character = Player.Character
        local root = character and
            character:FindFirstChild("HumanoidRootPart")

        if not root then
            task.wait(0.1)
            continue
        end

        local center = root.Position
        local count = 0

        while index <= #snapshot and count < BATCH_SIZE do

            local part = snapshot[index]

            UpdatePart(part, center)

            index += 1
            count += 1
        end

        task.wait(BATCH_DELAY)
    end

    -- Process newly registered map parts
    while #NewObjects > 0 do

        local part = table.remove(NewObjects, 1)

        local character = Player.Character
        local root = character and
            character:FindFirstChild("HumanoidRootPart")

        if root then
            UpdatePart(part, root.Position)
        end
    end

    Scanning = false
end

-- Initial scan
task.spawn(ScanMap)

-- Movement detector
task.spawn(function()

    local lastPosition = nil

    while task.wait(0.1) do

        local character = Player.Character
        local root = character and
            character:FindFirstChild("HumanoidRootPart")

        if not root then
            lastPosition = nil
            continue
        end

        local position = root.Position

        if not lastPosition then
            lastPosition = position
        end

        if (position - lastPosition).Magnitude >= MOVE_THRESHOLD then

            lastPosition = position

            task.spawn(ScanMap)
        end
    end
end)

print("================================")
print("SMART MAP CULLING V5")
print("CPU OPTIMIZATION: ON")
print("SKILL EFFECT REMOVER: ON")
print("SHOW:", SHOW_RADIUS)
print("HIDE:", HIDE_RADIUS)
print("================================")
