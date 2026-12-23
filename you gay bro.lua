-- Smart Map Culling V8: aggressive visual-asset stripping.
-- Stop restores culling/settings, NOT stripped assets. Rejoin to restore those.
-- Memory reporting is diagnostic; Luau cannot cap Roblox process RAM.
local env=(getgenv and getgenv()) or _G
if env.VapeMapCulling then env.VapeMapCulling.Stop() end
local Players=game:GetService("Players")
local Workspace=game:GetService("Workspace")
local Lighting=game:GetService("Lighting")
local RunService=game:GetService("RunService")
local player=Players.LocalPlayer
local config={ShowRadius=80,HideRadius=100,MoveThreshold=6,BatchSize=300,
    BatchDelay=0.03,BudgetMs=2,RemoveSky=true,DisableEffects=true,
    DisablePostEffects=true,DisableShadows=true,SimpleMaterials=true,
    HideTextures=false,SimplifyWater=true,AggressiveMemory=true,LowMeshDetail=true}
for k,v in pairs(env.VapeMapCullingConfig or {}) do if config[k]~=nil then config[k]=v end end
config.ShowRadius=math.max(0,tonumber(config.ShowRadius) or 80)
config.HideRadius=math.max(config.ShowRadius,tonumber(config.HideRadius) or 100)
config.BatchSize=math.max(1,tonumber(config.BatchSize) or 300)
config.BatchDelay=math.max(0.01,tonumber(config.BatchDelay) or 0.03)
config.BudgetMs=math.max(0.1,tonumber(config.BudgetMs) or 2)
config.MoveThreshold=math.max(0.1,tonumber(config.MoveThreshold) or 6)
local state={Config=config,Running=true,Tracked=0,Pending=0,AssetsCleared=0,SkiesRemoved=0,Memory={}}
env.VapeMapCulling=state
local list,index={},{}
-- One sparse weak-key column per changed property, not a table for every instance.
local originals={}
local connections={}
local skies={}
local queue,head,tail={},1,0
local pending=setmetatable({},{__mode="k"})
local scanAt=1
local dirty=true
local effects={ParticleEmitter=true,Trail=true,Beam=true,Smoke=true,Fire=true,
    Sparkles=true,PointLight=true,SpotLight=true,SurfaceLight=true,Highlight=true}
local function change(obj,key,value)
    if obj[key]==value then return end
    local column=originals[key]
    if not column then column=setmetatable({},{__mode="k"});originals[key]=column end
    if column[obj]==nil then column[obj]=obj[key] end
    obj[key]=value
end
local function restore(obj)
    for key,column in pairs(originals) do
        local value=column[obj]
        if value~=nil then
            pcall(function() obj[key]=value end)
            column[obj]=nil
        end
    end
end
local function protected(obj)
    local at=obj
    while at and at~=Workspace do
        if at:IsA("Tool") or at.Name=="Characters" or at.Name=="Enemies" or at.Name=="NPCs"
            or (at:IsA("Model") and at:FindFirstChildOfClass("Humanoid")) then return true end
        at=at.Parent
    end
    return false
end
local function remove(part)
    restore(part)
    local queued=pending[part]
    if queued then queue[queued]=false;pending[part]=nil end
    local slot=index[part]
    if not slot then return end
    local last=list[#list]
    list[slot]=last;list[#list]=nil;index[part]=nil
    if last and last~=part then index[last]=slot end
    state.Tracked=#list
    dirty=true
end
local function register(obj)
    if not obj.Parent then return end
    if config.RemoveSky and obj:IsA("Sky") and obj.Parent==Lighting then
        if config.AggressiveMemory then
            obj:Destroy();state.SkiesRemoved+=1
        else skies[obj]=Lighting;obj.Parent=nil end
        return
    end
    if config.DisableEffects and effects[obj.ClassName] then change(obj,"Enabled",false)
    elseif config.DisableEffects and obj:IsA("Explosion") then change(obj,"Visible",false)
    elseif config.DisablePostEffects and obj:IsA("PostEffect") then change(obj,"Enabled",false) end
    if not obj:IsDescendantOf(Workspace) or protected(obj) then return end
    if config.AggressiveMemory then
        -- Remove asset references, not collision meshes, scripts or interaction objects.
        -- Keep instances intact because game scripts can still hold references to them.
        local function clear(key)
            local ok,value=pcall(function() return obj[key] end)
            if ok and type(value)=="string" and value~="" then
                local changed=pcall(function() obj[key]="" end)
                if changed then state.AssetsCleared+=1 end
            end
        end
        if obj:IsA("MeshPart") then clear("TextureID")
        elseif obj:IsA("SpecialMesh") then clear("TextureId")
        elseif obj:IsA("Decal") or obj:IsA("Texture") then clear("Texture")
        elseif obj:IsA("SurfaceAppearance") then
            clear("ColorMap");clear("MetalnessMap");clear("NormalMap");clear("RoughnessMap")
        elseif obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Trail") then
            clear("Texture")
            if obj:IsA("ParticleEmitter") then pcall(function() obj:Clear() end) end
        end
    end
    if obj:IsA("BasePart") then
        if not index[obj] then
            list[#list+1]=obj;index[obj]=#list;state.Tracked=#list;dirty=true
        end
        if config.LowMeshDetail and (obj:IsA("MeshPart") or obj:IsA("PartOperation")) then
            pcall(change,obj,"RenderFidelity",Enum.RenderFidelity.Performance)
        end
        if config.DisableShadows then change(obj,"CastShadow",false) end
        if config.SimpleMaterials then change(obj,"Material",Enum.Material.SmoothPlastic);change(obj,"Reflectance",0) end
    elseif config.HideTextures and (obj:IsA("Decal") or obj:IsA("Texture")) then change(obj,"Transparency",1) end
end
local function enqueue(obj)
    if pending[obj] then return end
    tail+=1;queue[tail]=obj;pending[obj]=tail
end
connections[#connections+1]=Workspace.DescendantAdded:Connect(enqueue)
connections[#connections+1]=Lighting.DescendantAdded:Connect(enqueue)
connections[#connections+1]=Workspace.DescendantRemoving:Connect(remove)
connections[#connections+1]=Lighting.DescendantRemoving:Connect(remove)
if config.DisableShadows then change(Lighting,"GlobalShadows",false) end
if config.SimplifyWater then
    local terrain=Workspace.Terrain
    change(terrain,"WaterWaveSize",0);change(terrain,"WaterWaveSpeed",0)
    change(terrain,"WaterReflectance",0)
end
-- Incremental traversal avoids allocating a full GetDescendants snapshot every scan.
local stack={Workspace,Lighting}
local lastPosition
local elapsed=0
local memoryElapsed=10
local stats=game:GetService("Stats")
local function sampleMemory()
    local ok,total=pcall(function() return stats:GetTotalMemoryUsageMb() end)
    if ok then
        state.Memory.EngineMB=total
        state.Memory.InitialEngineMB=state.Memory.InitialEngineMB or total
        state.Memory.ChangeMB=total-state.Memory.InitialEngineMB
    end
    for _,name in ipairs({"LuaHeap","Instances","GraphicsTexture","GraphicsMeshParts"}) do
        local got,value=pcall(function() return stats:GetMemoryUsageMbForTag(Enum.DeveloperMemoryTag[name]) end)
        if got then state.Memory[name]=value end
    end
    state.Memory.Note="Roblox engine counters; not an OS working-set cap"
end
function state.GetMemory() sampleMemory();return state.Memory end
local function update(part,center)
    if not part.Parent then remove(part);return end
    if protected(part) then
        restore(part)
        remove(part);return
    end
    local pos=part.CFrame:PointToObjectSpace(center)
    local half=part.Size*0.5
    local dx=math.max(math.abs(pos.X)-half.X,0)
    local dy=math.max(math.abs(pos.Y)-half.Y,0)
    local dz=math.max(math.abs(pos.Z)-half.Z,0)
    local distance2=dx*dx+dy*dy+dz*dz
    local column=originals.LocalTransparencyModifier
    local original=column and column[part]
    local hidden=original~=nil and part.LocalTransparencyModifier==1
    if distance2>config.HideRadius*config.HideRadius then change(part,"LocalTransparencyModifier",1)
    elseif hidden and distance2<=config.ShowRadius*config.ShowRadius then
        part.LocalTransparencyModifier=original
        column[part]=nil
    end
end
connections[#connections+1]=RunService.Heartbeat:Connect(function(dt)
    if not state.Running then return end
    memoryElapsed+=dt
    if memoryElapsed>=10 then memoryElapsed=0;sampleMemory() end
    elapsed+=dt
    if elapsed<config.BatchDelay then return end
    elapsed=0
    local deadline=os.clock()+config.BudgetMs/1000
    local processed=0
    local c=player.Character
    local root=c and c:FindFirstChild("HumanoidRootPart")
    local center=root and root.Position
    if center and (not lastPosition or (center-lastPosition).Magnitude>=config.MoveThreshold) then
        dirty=true;lastPosition=center
    end
    while processed<config.BatchSize and os.clock()<deadline do
        local obj
        if head<=tail then
            obj=queue[head];queue[head]=nil;head+=1
            if obj then pending[obj]=nil end
        elseif #stack>0 then
            obj=stack[#stack];stack[#stack]=nil
            if obj.Parent or obj==Workspace or obj==Lighting then
                for _,child in ipairs(obj:GetChildren()) do stack[#stack+1]=child end
            end
        else break end
        processed+=1
        local ok,err=true,nil
        if obj then ok,err=pcall(register,obj) end
        if not ok then state.LastError=tostring(err) end
    end
    if head>tail then queue={};head=1;tail=0
    elseif head>4096 and head>tail/2 then
        local compact={}
        local n=0
        for i=head,tail do
            local obj=queue[i]
            if obj then n+=1;compact[n]=obj;pending[obj]=n end
        end
        queue=compact;head=1;tail=n
    end
    state.Pending=tail-head+1
    if #stack==0 then stack={} end
    if not center then return end
    if dirty and scanAt==1 then dirty=false end
    while processed<config.BatchSize and os.clock()<deadline and scanAt<=#list do
        local part=list[scanAt];scanAt+=1;processed+=1
        local ok,err=pcall(update,part,center)
        if not ok then state.LastError=tostring(err) end
    end
    if scanAt>#list and dirty then scanAt=1 end
end)
function state.Stop()
    if not state.Running then return end
    state.Running=false
    for _,connection in ipairs(connections) do connection:Disconnect() end
    for key,column in pairs(originals) do
        for obj,value in pairs(column) do pcall(function() obj[key]=value end) end
    end
    for sky,parent in pairs(skies) do pcall(function() if not sky.Parent then sky.Parent=parent end end) end
    list={};index={};queue={};stack={};skies={};originals={};pending={}
    table.clear(connections)
    state.Tracked=0;state.Pending=0
    if env.VapeMapCulling==state then env.VapeMapCulling=nil end
end
print("[Map Culling V8] AggressiveMemory="..tostring(config.AggressiveMemory).."; RAM counters: getgenv().VapeMapCulling.GetMemory()")
