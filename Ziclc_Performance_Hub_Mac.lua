-- ZICLC PERFORMANCE HUB | Roblox macOS
-- Client-side visual/performance helper. No remote calls, no aim/farm/attack features.
-- Run from Opiumware in a Roblox experience.

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local player = Players.LocalPlayer
if not player then
    warn("[Ziclc Performance Hub] LocalPlayer unavailable.")
    return
end

local old = player:WaitForChild("PlayerGui"):FindFirstChild("ZiclcPerformanceHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "ZiclcPerformanceHub"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(260, 178)
frame.Position = UDim2.new(0, 18, 0.42, 0)
frame.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
frame.BorderSizePixel = 0
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(85, 91, 108)
stroke.Thickness = 1
stroke.Parent = frame

local function label(parent, text, size, pos, color, font)
    local obj = Instance.new("TextLabel")
    obj.BackgroundTransparency = 1
    obj.Size = size
    obj.Position = pos
    obj.Font = font or Enum.Font.Gotham
    obj.Text = text
    obj.TextColor3 = color or Color3.fromRGB(235, 238, 245)
    obj.TextSize = 12
    obj.TextXAlignment = Enum.TextXAlignment.Left
    obj.Parent = parent
    return obj
end

label(frame, "ZICLC  |  PERFORMANCE HUB", UDim2.new(1, -20, 0, 26), UDim2.fromOffset(12, 8), Color3.fromRGB(255,255,255), Enum.Font.GothamBold)
local stats = label(frame, "FPS: --    |    Mode: DEFAULT", UDim2.new(1, -24, 0, 20), UDim2.fromOffset(12, 37), Color3.fromRGB(178, 205, 255))
local status = label(frame, "Ready. Choose a graphics profile.", UDim2.new(1, -24, 0, 20), UDim2.fromOffset(12, 58), Color3.fromRGB(190, 194, 204))

local function makeButton(text, x, y, width, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(width, 30)
    b.Position = UDim2.fromOffset(x, y)
    b.BackgroundColor3 = Color3.fromRGB(55, 64, 84)
    b.TextColor3 = Color3.fromRGB(255,255,255)
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 11
    b.Text = text
    b.AutoButtonColor = true
    b.Parent = frame
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    b.MouseButton1Click:Connect(callback)
    return b
end

local saved = {
    globalShadows = Lighting.GlobalShadows,
    brightness = Lighting.Brightness,
    fogEnd = Lighting.FogEnd,
}
local changedEffects = {}
local lowMode = false

local function setStatus(text)
    status.Text = text
end

local function lowGraphics()
    local ok, err = pcall(function()
        UserGameSettings.SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
    end)
    Lighting.GlobalShadows = false
    Lighting.Brightness = 1
    Lighting.FogEnd = 100000
    local terrain = workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        pcall(function() terrain.Decoration = false end)
    end

    -- Hide costly visual-only effects locally where the client permits it.
    table.clear(changedEffects)
    for _, item in ipairs(game:GetDescendants()) do
        if item:IsA("ParticleEmitter") or item:IsA("Trail") or item:IsA("Beam") then
            local success, wasEnabled = pcall(function() return item.Enabled end)
            if success and wasEnabled then
                table.insert(changedEffects, item)
                pcall(function() item.Enabled = false end)
            end
        elseif item:IsA("PostEffect") then
            local success, wasEnabled = pcall(function() return item.Enabled end)
            if success and wasEnabled then
                table.insert(changedEffects, item)
                pcall(function() item.Enabled = false end)
            end
        end
    end
    lowMode = true
    if ok then
        setStatus("LOW mode applied (client-side visuals).")
    else
        setStatus("Some settings blocked: " .. tostring(err))
    end
end

local function restore()
    pcall(function()
        Lighting.GlobalShadows = saved.globalShadows
        Lighting.Brightness = saved.brightness
        Lighting.FogEnd = saved.fogEnd
    end)
    for _, item in ipairs(changedEffects) do
        if item and item.Parent then pcall(function() item.Enabled = true end) end
    end
    table.clear(changedEffects)
    lowMode = false
    setStatus("Visual settings restored where possible.")
end

makeButton("LOW GRAPHICS", 12, 91, 112, lowGraphics)
makeButton("RESTORE", 136, 91, 112, restore)
makeButton("HIDE PANEL", 12, 130, 112, function()
    frame.Visible = false
    local reopen = Instance.new("TextButton")
    reopen.Name = "ZiclcReopen"
    reopen.Size = UDim2.fromOffset(92, 28)
    reopen.Position = UDim2.new(0, 18, 0.42, 0)
    reopen.BackgroundColor3 = Color3.fromRGB(35, 42, 58)
    reopen.TextColor3 = Color3.new(1,1,1)
    reopen.Text = "ZICLC HUB"
    reopen.Font = Enum.Font.GothamBold
    reopen.TextSize = 11
    reopen.Parent = gui
    Instance.new("UICorner", reopen).CornerRadius = UDim.new(0, 7)
    reopen.MouseButton1Click:Connect(function()
        frame.Visible = true
        reopen:Destroy()
    end)
end)
makeButton("CLOSE", 136, 130, 112, function()
    restore()
    gui:Destroy()
end)

local frames, elapsed, currentFPS = 0, 0, 0
RunService.RenderStepped:Connect(function(dt)
    frames += 1
    elapsed += dt
    if elapsed >= 1 then
        currentFPS = math.floor(frames / elapsed + 0.5)
        frames, elapsed = 0, 0
        stats.Text = ("FPS: %d    |    Mode: %s"):format(currentFPS, lowMode and "LOW" or "DEFAULT")
    end
end)

print("[Ziclc Performance Hub] Loaded. Use LOW GRAPHICS to reduce client-side visual load.")
