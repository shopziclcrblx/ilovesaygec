-- Ziclc FFlags Mac V4 - ULTRA LOW VISUALS
-- Client-side visual reduction for Roblox. No combat, aim, movement, or network changes.
-- FastFlag support varies by executor/client; Roblox may ignore these flags.

local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local StarterGui = game:GetService("StarterGui")

local flags = {
    {"DFFlagTextureQualityOverrideEnabled", "True"},
    {"DFIntTextureQualityOverride", "3"},
    {"DFIntDebugFRMQualityLevelOverride", "1"},
    {"FIntDebugTextureManagerSkipMips", "6"},
    {"FIntDebugAdditionalNumberOfMipsToSkipForNonAlbedoTextures", "4"},
    {"FIntRenderTextureMipBias", "3"},
    {"FIntTextureCompositorLowResFactor", "4"},
    {"FFlagPerformanceControlLowPowerTextureQualityEnabled", "True"},
    {"FIntPerformanceControlLowPowerTextureQualityPercent", "25"},
    {"FIntFRMMaxGrassDistance", "0"},
    {"FIntFRMMinGrassDistance", "0"},
    {"FIntRenderGrassDensityMin", "0"},
    {"FIntRenderGrassDensityMax", "0"},
    {"FIntRenderLocalLightUpdatesMax", "0"},
    {"FIntRenderLocalLightUpdatesMin", "0"},
    {"FIntRenderLocalLightFadeInMs", "0"},
    {"FIntSSAOMipLevels", "0"},
    {"FFlagClouds", "False"},
    {"FFlagFRMDisableCloudsAtLowQL", "True"},
    {"FFlagDebugRenderTerrainShadow", "False"},
    {"FFlagRenderEnvMapPBR", "False"},
    {"FFlagRenderColorCorrectionLUT", "False"},
    {"FFlagRenderColorCorrectionLUT3D", "False"},
    {"FFlagRenderParticleDetailTexture", "False"},
    {"FFlagRenderParticleWarpTexture", "False"},
    {"FFlagRenderParticleAlphaErosion", "False"},
    {"FFlagRenderParticleForceLegacy", "True"},
    {"FFlagRenderParticlesCapNonVisibleEmission", "True"},
    {"FFlagFRMUseGlobalParticleCountBudget", "True"},
    {"FFlagFRMUseParticleCountBudget", "True"},
    {"FIntParticleScalabilityMinMultNearHundredths", "0"},
    {"FIntParticleScalabilityMinMultMidHundredths", "0"},
    {"FIntParticleScalabilityMinMultFarHundredths", "0"},
    {"FIntRobloxGuiBlurIntensity", "0"},
    {"FFlagRenderWaterDemoteSHQ", "True"},
}

local attempted, passed, failed = #flags, 0, 0
for _, item in ipairs(flags) do
    if type(setfflag) == "function" then
        local ok = pcall(setfflag, item[1], item[2])
        if ok then passed += 1 else failed += 1 end
    else
        failed += 1
    end
end

local changed = 0
local function setProperty(obj, property, value)
    local ok = pcall(function()
        if obj[property] ~= value then
            obj[property] = value
            changed += 1
        end
    end)
    return ok
end

local function flattenObject(obj)
    -- Ability VFX and other expensive visual emitters.
    if obj:IsA("ParticleEmitter") then
        setProperty(obj, "Enabled", false)
        setProperty(obj, "Rate", 0)
    elseif obj:IsA("Trail") or obj:IsA("Beam")
        or obj:IsA("Smoke") or obj:IsA("Fire")
        or obj:IsA("Sparkles") then
        setProperty(obj, "Enabled", false)
    elseif obj:IsA("PointLight") or obj:IsA("SpotLight")
        or obj:IsA("SurfaceLight") then
        setProperty(obj, "Enabled", false)
        setProperty(obj, "Shadows", false)
    elseif obj:IsA("PostEffect") or obj:IsA("Highlight") then
        setProperty(obj, "Enabled", false)
    elseif obj:IsA("Decal") or obj:IsA("Texture") then
        -- Removes surface images locally; geometry remains visible.
        setProperty(obj, "Transparency", 1)
    elseif obj:IsA("SurfaceAppearance") then
        -- Hide PBR surface maps locally where the client permits it.
        setProperty(obj, "Color", Color3.fromRGB(128, 128, 128))
        setProperty(obj, "AlphaMode", Enum.AlphaMode.Overlay)
    elseif obj:IsA("BasePart") then
        -- Simplify material response without changing part position/size/collision.
        setProperty(obj, "Material", Enum.Material.SmoothPlastic)
        setProperty(obj, "Reflectance", 0)
        setProperty(obj, "CastShadow", false)
    end
end

-- Extremely stripped lighting.
setProperty(Lighting, "GlobalShadows", false)
setProperty(Lighting, "FogEnd", 1000000)
setProperty(Lighting, "EnvironmentDiffuseScale", 0)
setProperty(Lighting, "EnvironmentSpecularScale", 0)
for _, child in ipairs(Lighting:GetChildren()) do
    flattenObject(child)
end

local terrain = Workspace:FindFirstChildOfClass("Terrain")
if terrain then
    setProperty(terrain, "Decoration", false)
    setProperty(terrain, "WaterWaveSize", 0)
    setProperty(terrain, "WaterWaveSpeed", 0)
    setProperty(terrain, "WaterReflectance", 0)
    setProperty(terrain, "WaterTransparency", 1)
end

-- Process existing map, characters, and currently active ability effects.
for _, obj in ipairs(Workspace:GetDescendants()) do
    flattenObject(obj)
end

-- Catch VFX created later by abilities, bosses, weapons, and streamed-in areas.
local connection
connection = Workspace.DescendantAdded:Connect(function(obj)
    task.defer(function()
        if obj and obj.Parent then
            flattenObject(obj)
            for _, child in ipairs(obj:GetDescendants()) do
                flattenObject(child)
            end
        end
    end)
end)

pcall(function()
    StarterGui:SetCore("SendNotification", {
        Title = "Ziclc ULTRA LOW V4",
        Text = "Đã giảm hiệu ứng hình ảnh. FFlag calls: " .. passed .. "/" .. attempted,
        Duration = 7
    })
end)

print("[Ziclc V4] Ultra-low visuals active.")
print("[Ziclc V4] FFlag calls passed:", passed, "/", attempted, "| failed/unsupported:", failed)
print("[Ziclc V4] Local visual properties changed:", changed)
print("[Ziclc V4] Roblox may ignore FastFlags; the local visual changes are separate.")
