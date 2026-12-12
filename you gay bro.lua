local _0x2986 = game:GetService("Players")
local _0x0BDF = game:GetService("UserInputService")
local _0xB669 = game:GetService("ContextActionService")
local _0x952E = game:GetService("RunService")
local _0x9CEA = game:GetService("VirtualInputManager")
local _0x84A8 = game:GetService("Workspace")
local _0xC1D0 = game:GetService("CoreGui")local _0x952E = game:GetService("RunService")
local _0x84A8 = game:GetService("Workspace")
local _0x2986 = game:GetService("Players")
local _0x6A82 = game:GetService("UserInputService")
local _0x81A6 = _0x2986.LocalPlayer:GetMouse()
getgenv().AntiStunEnabled = false
getgenv().InfTPEnabled = false
getgenv().PlayerJumpPower = 0
getgenv().PlayerSpeedPower = 0
getgenv().HitboxEnabled = false
getgenv().HitboxShow = false
getgenv().HitboxSize = 10
_G.dragontorm = false
_G.ChonPhe ="Pirates"_0x952E.Stepped:Connect(function(time, _0xEECF)
local _0x55DA = _0x2986.LocalPlayer.Character
if not _0x55DA then return end
local _0x54ED = _0x55DA:FindFirstChild("Humanoid")
local _0x4C7C = _0x55DA:FindFirstChild("HumanoidRootPart")
if not _0x54ED or not _0x4C7C then return end
if getgenv().PlayerSpeedPower > 0 and not getgenv().AntiStunEnabled then
_0x54ED.WalkSpeed = getgenv().PlayerSpeedPower
elseif getgenv().PlayerSpeedPower == 0 and not getgenv().AntiStunEnabled then
_0x54ED.WalkSpeed = 16
end
if getgenv().PlayerJumpPower > 0 then
_0x54ED.UseJumpPower = true
_0x54ED.JumpPower = getgenv().PlayerJumpPower
elseif getgenv().PlayerJumpPower == 0 then
_0x54ED.UseJumpPower = true
_0x54ED.JumpPower = 50
end
if getgenv().AntiStunEnabled then
_0x54ED.WalkSpeed = 0
local _0xCB2E = getgenv().PlayerSpeedPower > 0 and getgenv().PlayerSpeedPower or 16
local _0x70A9 = Vector3.zero
if _0x6A82:IsKeyDown(Enum.KeyCode.W) then _0x70A9 = _0x70A9 + _0x84A8.CurrentCamera.CFrame.LookVector end
if _0x6A82:IsKeyDown(Enum.KeyCode.S) then _0x70A9 = _0x70A9 - _0x84A8.CurrentCamera.CFrame.LookVector end
if _0x6A82:IsKeyDown(Enum.KeyCode.A) then _0x70A9 = _0x70A9 - _0x84A8.CurrentCamera.CFrame.RightVector end
if _0x6A82:IsKeyDown(Enum.KeyCode.D) then _0x70A9 = _0x70A9 + _0x84A8.CurrentCamera.CFrame.RightVector end
_0x70A9 = Vector3.new(_0x70A9.X, 0, _0x70A9.Z)
if _0x70A9.Magnitude > 0 then
_0x70A9 = _0x70A9.Unit
_0x4C7C.CFrame = _0x4C7C.CFrame + (_0x70A9 * _0xCB2E * _0xEECF)
end
end
end)_0x6A82.InputBegan:Connect(function(input, gameProcessed)
if gameProcessed then return end
if getgenv().InfTPEnabled and input.UserInputType == Enum.UserInputType.MouseButton1 then
if _0x6A82:IsKeyDown(Enum.KeyCode.LeftControl) or _0x6A82:IsKeyDown(Enum.KeyCode.RightControl) then
local _0x55DA = _0x2986.LocalPlayer.Character
if _0x55DA and _0x55DA:FindFirstChild("HumanoidRootPart") and _0x81A6.Hit then
_0x55DA:PivotTo(CFrame.new(_0x81A6.Hit.Position + Vector3.new(0, 3, 0)))
end
end
end
end)
_0x952E.RenderStepped:Connect(function()
if not getgenv().HitboxEnabled then return end
local _0x8B1F = getgenv().HitboxSize
local _0x52F5 = getgenv().HitboxShow and 0.5 or 1
for _, player in ipairs(_0x2986:GetPlayers()) do
if player ~= _0x2986.LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
local _0x4C7C = player.Character.HumanoidRootPart
_0x4C7C.Size = Vector3.new(_0x8B1F, _0x8B1F, _0x8B1F)
_0x4C7C.Transparency = _0x52F5
_0x4C7C.CanCollide = false
end
end
local _0x65F4 = _0x84A8:FindFirstChild("Enemies")
if _0x65F4 then
for _, enemy in ipairs(_0x65F4:GetChildren()) do
if enemy:FindFirstChild("HumanoidRootPart") then
local _0x4C7C = enemy.HumanoidRootPart
_0x4C7C.Size = Vector3.new(_0x8B1F, _0x8B1F, _0x8B1F)
_0x4C7C.Transparency = _0x52F5
_0x4C7C.CanCollide = false
end
end
end
end)
local _0x2754 = _0x2986.LocalPlayer
local _0x8BCF = _0x84A8.CurrentCamera
if not getgenv().MacroConfig then
getgenv().MacroConfig = {
Settings = {
Enabled = false,
ActivationKey ="G",
LoopCombo = false,
AimTargetMode ="ClosestPlayer",
AimEnemies = false,
AutoSoruSkill = false,
SoruSkills = {},
SoruSkillDelay = 0,
AutoSoruCombo = false,
SoruComboDelay = 0,
AutoSoruKey ="R",
AutoSoruRSpamMs = 50,
AutoSoruActive = false
},
PredictionSettings = {
PredictionAimbot = false,
PredictionSoru = true,
PredictionSilentSoru = false,
MaxDistance = 500
},
ComboBlocks = {}
}
for i = 1, 12 do
getgenv().MacroConfig.ComboBlocks[i] = {
BlockName ="Combo ".. i,
Enabled = false,
EquipItem = { Enabled = false, ItemName ="Melee"},
BeforeSkill = {
Enabled = true,
Actions = {
{ Action ="Soru", Enabled = false, RunInThread = false, DelayAfter = 0 },
{ Action ="Jump", Enabled = false, RunInThread = false, SpamCount = 1, SpamInterval = 0.1, DelayAfter = 0 },
{ Action ="Click", Enabled = false, RunInThread = false, SpamCount = 1, SpamInterval = 0.1, DelayAfter = 0 }
}
},
SkillAction = {
Button ="Z", SpamCount = 1, SpamInterval = 0.01,
HoldTime = 0, DelayTime = 0, AimMode ="Body", VectorOffset = Vector3.new(0, 0, 0)
},
AfterSkill = {
Enabled = true,
Actions = {
{ Action ="Soru", Enabled = false, RunInThread = false, DelayAfter = 0 },
{ Action ="Jump", Enabled = false, RunInThread = false, SpamCount = 1, SpamInterval = 0.1, DelayAfter = 0 },
{ Action ="Click", Enabled = false, RunInThread = false, SpamCount = 1, SpamInterval = 0.1, DelayAfter = 0 }
}
},
BlockDelayAfter = 0
}
end
endgetgenv().MacroAimPos = nil
getgenv().SilentAimActive = true
getgenv().IsSpamming = getgenv().IsSpamming or {}
local _0x4D89 = false
local _0x8682 = nil
local _0x4D42 ="Body"local _0xA6C8 = Vector3.new(0,0,0)
local _0xB90C = nil
local _0xA0F2 = 65 / 140
local _0xB180 = 10
local _0x51E7 = {}
local _0x3291 = {}
local _0x293A = 1500
local _0x7464 = 1local function _0x0676(playerName)
local _0xC84D = _0x2986:FindFirstChild(playerName)
if not _0xC84D or not _0xC84D.Character then return nil end
local _0x57EF = _0xC84D.Character
local _0x57B3 = _0x57EF:FindFirstChild("HumanoidRootPart") or _0x57EF:FindFirstChild("UpperTorso") or _0x57EF:FindFirstChild("Torso") or _0x57EF:FindFirstChild("Head")
if not _0x57B3 then return nil end
local _0x0192 = tick()
local _0x3408 = _0x57B3.Position
if not _0x3291[playerName] then
_0x3291[playerName] = {
lastPos = _0x3408,
lastTime = _0x0192,
lastCheckTime = _0x0192,
speeds = {},
lastFinalValue = nil
}
return nil
end
local _0x7BE9 = _0x3291[playerName]
local _0xEECF = _0x0192 - _0x7BE9.lastTime
if _0xEECF > 0 then
local _0xD060 = (_0x3408 - _0x7BE9.lastPos).Magnitude
local _0x8209 = _0xD060 / _0xEECF
table.insert(_0x7BE9.speeds, _0x8209)
_0x7BE9.lastPos = _0x3408
_0x7BE9.lastTime = _0x0192
end
if _0x0192 - _0x7BE9.lastCheckTime >= 5 then
if #_0x7BE9.speeds > 0 then
local _0x3444 = math.huge
for _, s in ipairs(_0x7BE9.speeds) do
if s < _0x3444 then
_0x3444 = s
end
end
if _0x3444 ~= math.huge then
_0x7BE9.lastFinalValue = _0x3444 + 30
end
end
table.clear(_0x7BE9.speeds)
_0x7BE9.lastCheckTime = _0x0192
end
return _0x7BE9.lastFinalValue
end
task.spawn(function()
while task.wait() do
for _, _0x015B in ipairs(_0x2986:GetPlayers()) do
if _0x015B ~= _0x2754 then
_0x0676(_0x015B.Name)
end
end
end
end)local function _0xD746(_0xC84D)
local _0x3715 = _0x2986.LocalPlayer
if _0x3715 and _0x3715.Team and _0x3715.Team.Name =="Marines"then
if _0xC84D.Team and _0xC84D.Team.Name =="Marines"then
return false
end
end
if _0xC84D:GetAttribute("PvpDisabled") == true then
return false
end
if not _0xC84D or not _0xC84D.Character then
return false
end
local _0x55DA = _0xC84D.Character
if _0x55DA:FindFirstChild("TempSafeZone") then
return false
end
local _0x4C7C = _0x55DA:FindFirstChild("HumanoidRootPart")
if not _0x4C7C then
return false
end
local _0x39F8 = _0x84A8:FindFirstChild("_WorldOrigin") and _0x84A8._WorldOrigin:FindFirstChild("SafeZones")
if _0x39F8 then
local _0xEAF5 = _0x4C7C.Position
for _, v in ipairs(_0x39F8:GetChildren()) do
if v:IsA("BasePart") then
local _0x51D4 = v:FindFirstChildOfClass("SpecialMesh")
local _0x4A7F = _0x51D4 and (_0x51D4.Scale.X * 0.5) or (v.Size.X * 0.5)
if (v.Position - _0xEAF5).Magnitude <= _0x4A7F then
return false
end
end
end
end
return true
end
local function _0xA8F8()
local _0xEBA4 = getgenv().MacroConfig
local _0xD0D2 = _0xEBA4.Settings.AimTargetMode
local _0x484F = _0xEBA4.PredictionSettings.MaxDistance
local _0x55DA = _0x2754.Character
if not _0x55DA then return nil, nil end
local _0xA513 = _0x55DA:FindFirstChild("HumanoidRootPart") or _0x55DA:FindFirstChild("UpperTorso") or _0x55DA:FindFirstChild("Torso") or _0x55DA:FindFirstChild("Head")
if not _0xA513 then return nil, nil end
local _0xFE68 = _0xA513.Position
if _0xD0D2 =="ClosestPlayer"then
local _0xC721 = _0x484F
local _0xC84D = nil
local _0x57B3 = nil
for _, _0x015B in ipairs(_0x2986:GetPlayers()) do
if _0x015B ~= _0x2754 and _0x015B.Character and _0x015B.Character:FindFirstChild("Humanoid") and _0x015B.Character.Humanoid.Health > 0 and _0xD746(_0x015B) then
local _0x9F09 = _0x015B.Character:FindFirstChild("HumanoidRootPart") or _0x015B.Character:FindFirstChild("UpperTorso") or _0x015B.Character:FindFirstChild("Torso") or _0x015B.Character:FindFirstChild("Head")
if _0x9F09 then
local _0x22DE = (_0x9F09.Position - _0xFE68).Magnitude
if _0x22DE <= _0xC721 then
_0xC721 = _0x22DE
_0xC84D = _0x015B
_0x57B3 = _0x9F09
end
end
end
end
local _0x35DC = workspace:FindFirstChild("Enemies")
if _0x35DC and not _0xC84D and _0xEBA4.Settings.AimEnemies then
for _, e in pairs(_0x35DC:GetChildren()) do
if e:FindFirstChild("Humanoid") and e.Humanoid.Health > 0 and e:FindFirstChild("HumanoidRootPart") then
local _0x22DE = (e.HumanoidRootPart.Position - _0xFE68).Magnitude
if _0x22DE <= _0xC721 then
_0xC721 = _0x22DE
_0x57B3 = e.HumanoidRootPart
end
end
end
return nil, _0x57B3
end
return _0xC84D, _0x57B3
elseif _0xD0D2 =="Mouse"then
local _0x9A33 = _0x2754:GetMouse()
if _0x9A33.Target then
return nil, _0x9A33.Hit.Position
end
end
return nil, nil
endlocal function _0x82E4()
local _0x20D1 = nil
local _0xDD23 = 3000
local _0x55DA = _0x2754.Character
if not _0x55DA then return nil end
local _0x11D2 = _0x55DA:FindFirstChild("HumanoidRootPart") or _0x55DA:FindFirstChild("UpperTorso") or _0x55DA:FindFirstChild("Torso") or _0x55DA:FindFirstChild("Head")
if not _0x11D2 then return nil end
for _, player in ipairs(_0x2986:GetPlayers()) do
if player ~= _0x2754 and player.Character and _0xD746(player) then
local _0x57EF = player.Character
local _0x57B3 = _0x57EF:FindFirstChild("HumanoidRootPart") or _0x57EF:FindFirstChild("UpperTorso") or _0x57EF:FindFirstChild("Torso") or _0x57EF:FindFirstChild("Head")
if _0x57B3 then
local _0xD060 = (_0x11D2.Position - _0x57B3.Position).Magnitude
if _0xD060 < _0xDD23 then
_0xDD23 = _0xD060
_0x20D1 = player
end
end
end
end
return _0x20D1
endlocal function _0x08BA()
local _0x77DE = nil
local _0xBE5A = math.huge
local _0x86A0 = _0x015B.Character and _0x015B.Character:FindFirstChild("HumanoidRootPart")
if not _0x86A0 then return nil end
local function _0xAD87(v)
local _0x3B37 = v:FindFirstChildOfClass("Humanoid")
if v and _0x3B37 and v:FindFirstChild("HumanoidRootPart") and _0x3B37.Health > 0 then
local _0x4FF6 = (_0x86A0.Position - v.HumanoidRootPart.Position).Magnitude
if _0x4FF6 <= 500 and _0x4FF6 < _0xBE5A then
_0xBE5A = _0x4FF6
_0x77DE = v
end
end
end
local _0xCFEC = _0x84A8:FindFirstChild("Enemies") or _0x84A8
for _, v in pairs(_0xCFEC:GetChildren()) do
_0xAD87(v)
end
for _, player in pairs(_0x2986:GetPlayers()) do
if player ~= _0x015B and player.Character and _0xD746(player) then
_0xAD87(player.Character)
end
end
return _0x77DE
end_0x952E.RenderStepped:Connect(function()
if getgenv().MacroConfig.Settings.Enabled then
if not _0x4D89 then
local _0xC84D, _0x57B3 = _0xA8F8()
if _0x57B3 then
local _0x1C0D
local _0xE32D = _0x84A8:FindFirstChild("MacroPredVisual")
if getgenv().MacroConfig.PredictionSettings.PredictionAimbot and _0xE32D and _0xE32D.Transparency < 1 then
_0x1C0D = _0xE32D.Position
else
if typeof(_0x57B3) =="Instance"then
_0x1C0D = _0x57B3.Position
elseif typeof(_0x57B3) =="Vector3"then
_0x1C0D = _0x57B3
end
end
if _0x1C0D then
local _0x0AD8 = _0x8BCF.CFrame.Position
if (_0x1C0D - _0x0AD8).Magnitude > 0.01 then
local _0xECC0 = (_0x1C0D - _0x0AD8).Unit
getgenv().MacroAimPos = CFrame.lookAt(_0x1C0D, _0x1C0D + _0xECC0)
end
end
else
getgenv().MacroAimPos = nil
end
end
else
getgenv().MacroAimPos = nil
end
end)local function _0x82E4()
local _0x20D1 = nil
local _0xDD23 = 3000
local _0x55DA = _0x2754.Character
if not _0x55DA then return nil end
local _0x11D2 = _0x55DA:FindFirstChild("HumanoidRootPart") or _0x55DA:FindFirstChild("UpperTorso") or _0x55DA:FindFirstChild("Torso") or _0x55DA:FindFirstChild("Head")
if not _0x11D2 then return nil end
for _, player in ipairs(_0x2986:GetPlayers()) do
if player ~= _0x2754 and player.Character and _0xD746(player) then
local _0x57EF = player.Character
local _0x57B3 = _0x57EF:FindFirstChild("HumanoidRootPart") or _0x57EF:FindFirstChild("UpperTorso") or _0x57EF:FindFirstChild("Torso") or _0x57EF:FindFirstChild("Head")
if _0x57B3 then
local _0xD060 = (_0x11D2.Position - _0x57B3.Position).Magnitude
if _0xD060 < _0xDD23 then
_0xDD23 = _0xD060
_0x20D1 = player
end
end
end
end
return _0x20D1
endlocal function _0x2913(target)
if not target or not target.Character then return nil end
local _0x57EF = target.Character
local _0x57B3 = _0x57EF:FindFirstChild("HumanoidRootPart") or _0x57EF:FindFirstChild("UpperTorso") or _0x57EF:FindFirstChild("Torso") or _0x57EF:FindFirstChild("Head")
local _0xA944 = _0x57EF:FindFirstChild("Humanoid")
if not _0x57B3 then return nil end
local _0xCC17 = tick()
local _0xCCCE = _0x57B3.Position
if not _0x51E7[target.Name] then
_0x51E7[target.Name] = {lastPos = _0xCCCE, lastTime = _0xCC17, speeds = {}}
return _0xCCCE
end
local _0x7BE9 = _0x51E7[target.Name]
local _0xB4C8 = _0xCC17 - _0x7BE9.lastTime
if _0xB4C8 > 0 then
local _0x6675 = (_0xCCCE - _0x7BE9.lastPos).Magnitude
table.insert(_0x7BE9.speeds, _0x6675 / _0xB4C8)
if #_0x7BE9.speeds > _0xB180 then table.remove(_0x7BE9.speeds, 1) end
local _0x12DF = 0
for _, s in ipairs(_0x7BE9.speeds) do _0x12DF = _0x12DF + s end
local _0x2D1A = _0x12DF / #_0x7BE9.speeds
local _0xA3A7 = Vector3.new(0, 0, 0)
if _0x6675 > 0 then
_0xA3A7 = (_0xCCCE - _0x7BE9.lastPos).Unit
end
_0x7BE9.lastPos = _0xCCCE
_0x7BE9.lastTime = _0xCC17
if _0x2D1A > 0.5 then
local _0x217B = (_0xA944 and _0xA944.MoveDirection.Magnitude > 0) and (_0xA944.MoveDirection.Unit + _0x57B3.CFrame.LookVector).Unit or _0xA3A7
return _0x57B3.Position + (_0x217B * (_0x2D1A * _0xA0F2))
end
end
return _0xCCCE
endlocal function _0x72D9(keyStr, isHold, releaseDelay)
local _0x4960, _0xD33D = pcall(function() return Enum.KeyCode[keyStr] end)
if not _0x4960 then return end
_0x9CEA:SendKeyEvent(true, _0xD33D, false, game)
if not isHold then
_0x9CEA:SendKeyEvent(false, _0xD33D, false, game)
elseif releaseDelay then
task.spawn(function()
task.wait(releaseDelay)
_0x9CEA:SendKeyEvent(false, _0xD33D, false, game)
end)
end
end
local function _0x3815()
_0x9CEA:SendMouseButtonEvent(0, 0, 0, true, game, 1)
_0x9CEA:SendMouseButtonEvent(0, 0, 0, false, game, 1)
endlocal function _0x4903(actionData)
if not actionData.Enabled or not _0x4D89 then return true end
local _0x638A = actionData.Action
local _0xDA5B = actionData.SpamCount or 1
local _0xD64A = actionData.SpamInterval or 0
if _0x638A =="Soru"then
local _0xC84D = _0x82E4()
local _0x55DA = _0x2754.Character
if not _0x55DA then return false end
local _0x11D2 = _0x55DA:FindFirstChild("HumanoidRootPart") or _0x55DA:FindFirstChild("UpperTorso") or _0x55DA:FindFirstChild("Torso") or _0x55DA:FindFirstChild("Head")
if not _0x11D2 or not _0xC84D then return false end
local _0xEBA4 = getgenv().MacroConfig.PredictionSettings
local _0xBC73 = false
if _0xEBA4.PredictionSoru then
local _0xE57D = _0x2913(_0xC84D)
if _0xE57D then
_0x55DA:PivotTo(CFrame.new(_0xE57D, _0xE57D + _0x11D2.CFrame.LookVector))
_0xBC73 = true
end
else
local _0x7060 = tick()
while tick() - _0x7060 <= 5 do
if not _0x4D89 then return false end
local _0x57EF = _0xC84D.Character
if _0x57EF then
local _0x57B3 = _0x57EF:FindFirstChild("HumanoidRootPart") or _0x57EF:FindFirstChild("UpperTorso") or _0x57EF:FindFirstChild("Torso") or _0x57EF:FindFirstChild("Head")
if _0x57B3 then
local _0xF5F1 = _0x3291[_0xC84D.Name] and _0x3291[_0xC84D.Name].lastFinalValue or math.huge
local _0xA950 = 0
local _0x089B = _0x3291[_0xC84D.Name]
if _0x089B and #_0x089B.speeds > 0 then
_0xA950 = _0x089B.speeds[#_0x089B.speeds]
end
if _0xA950 < _0xF5F1 then
_0x55DA:PivotTo(CFrame.new(_0x57B3.Position, _0x57B3.Position + _0x11D2.CFrame.LookVector))
_0xBC73 = true
break
end
end
end
task.wait()
end
end
if _0xBC73 then
task.wait(0.075)
end
return _0xBC73
elseif _0x638A =="Jump"then
for i = 1, _0xDA5B do
if not _0x4D89 then break end
_0x9CEA:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
task.wait(0.05)
_0x9CEA:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
if _0xD64A > 0 then task.wait(_0xD64A) end
end
return true
elseif _0x638A =="Click"then
for i = 1, _0xDA5B do
if not _0x4D89 then break end
_0x3815()
if _0xD64A > 0 then task.wait(_0xD64A) end
end
return true
end
return true
endlocal function _0x7E9F(sectionInfo)
if not sectionInfo.Enabled or not _0x4D89 then return true end
for _, actionData in ipairs(sectionInfo.Actions) do
if not _0x4D89 then break end
if not actionData.Enabled then continue end
if actionData.RunInThread then
task.spawn(function()
_0x4903(actionData)
if actionData.DelayAfter and actionData.DelayAfter > 0 then
task.wait(actionData.DelayAfter)
end
end)
else
local _0x4960 = _0x4903(actionData)
if _0x4960 == false then return false end
if actionData.DelayAfter and actionData.DelayAfter > 0 then
task.wait(actionData.DelayAfter)
end
end
end
return true
endlocal function _0x0223(skillData, _0xDE74)
if not _0x4D89 or not skillData.Button then return true end
local _0xADF7 = nil
local _0x4C67 = nil
if _0xDE74 then
local _0x2F57 = tick()
while not _0xADF7 and tick() - _0x2F57 < 0.2 do
task.wait()
local _0x65BE = _0x2754:FindFirstChild("PlayerGui") and _0x2754.PlayerGui:FindFirstChild("Main")
if _0x65BE and _0x65BE:FindFirstChild("Skills") then
_0xADF7 = _0x65BE.Skills:FindFirstChild(_0xDE74)
end
end
if _0xADF7 and _0xADF7:FindFirstChild(skillData.Button) then
_0x4C67 = _0xADF7[skillData.Button]:FindFirstChild("Cooldown")
end
end
if _0x4C67 and _0x4C67.AbsoluteSize.X > 0 then
pcall(function()
Library:SendNotification("System","Skill ".. skillData.Button .." of ".. (_0xDE74 or"Weapon") .." is on cooldown")
end)
return false
end
_0x4D42 = skillData.AimMode or"Body"_0xA6C8 = skillData.VectorOffset or Vector3.new(0,0,0)_0xB90C = _0x952E.RenderStepped:Connect(function()
if not _0x4D89 then return end
local _0xC84D, _0x57B3 = _0xA8F8()
if _0xC84D and _0x57B3 then
_0x8682 = _0xC84D
local _0x1C0D
local _0xE32D = _0x84A8:FindFirstChild("MacroPredVisual")
if getgenv().MacroConfig.PredictionSettings.PredictionAimbot and _0xE32D and _0xE32D.Transparency < 1 then
_0x1C0D = _0xE32D.Position
else
_0x1C0D = _0x57B3.Position
end
if _0x1C0D then
if _0x4D42 =="Vector"and _0xA6C8 then
_0x1C0D = _0x1C0D + _0xA6C8
end
local _0x0AD8 = _0x8BCF.CFrame.Position
if (_0x1C0D - _0x0AD8).Magnitude > 0.01 then
local _0xECC0 = (_0x1C0D - _0x0AD8).Unit
getgenv().MacroAimPos = CFrame.lookAt(_0x1C0D, _0x1C0D + _0xECC0)
end
end
elseif _0x57B3 and typeof(_0x57B3) =="Vector3"then
local _0x1C0D = _0x57B3
if _0x4D42 =="Vector"and _0xA6C8 then
_0x1C0D = _0x1C0D + _0xA6C8
end
local _0x0AD8 = _0x8BCF.CFrame.Position
if (_0x1C0D - _0x0AD8).Magnitude > 0.01 then
local _0xECC0 = (_0x1C0D - _0x0AD8).Unit
getgenv().MacroAimPos = CFrame.lookAt(_0x1C0D, _0x1C0D + _0xECC0)
end
else
getgenv().MacroAimPos = nil
end
end)local _0xD0C3 = skillData.SpamCount or 1
local _0x10A1 = skillData.SpamInterval or 0
local _0x3680 = skillData.HoldTime or 0
local _0x62FF = skillData.DelayTime or 0
local _0xDAE0, _0x3B8B = pcall(function() return Enum.KeyCode[skillData.Button] end)
if _0xDAE0 then
for i = 1, _0xD0C3 do
if not _0x4D89 then break end
if _0x4C67 and _0x4C67.AbsoluteSize.X > 0 then break end
if _0x3680 > 0 then
_0x9CEA:SendKeyEvent(true, _0x3B8B, false, game)
task.wait(_0x3680)
_0x9CEA:SendKeyEvent(false, _0x3B8B, false, game)
else
_0x9CEA:SendKeyEvent(true, _0x3B8B, false, game)
task.wait(0.01)
_0x9CEA:SendKeyEvent(false, _0x3B8B, false, game)
end
if _0x10A1 > 0 and i < _0xD0C3 then
task.wait(_0x10A1)
end
end
end
if _0xB90C then
_0xB90C:Disconnect()
_0xB90C = nil
end
if _0x4D89 and _0x62FF > 0 then
task.wait(_0x62FF)
end
return true
endlocal function _0x1E86()local _0xFDF0 = _0x2754:FindFirstChild("PlayerGui")
if not _0xFDF0 then
return false
end
local _0x6061 = _0xFDF0:FindFirstChild("Main")
if not _0x6061 then
return false
end
local _0xB53F = _0x6061:FindFirstChild("Gateway")
local _0xC645 = _0xB53F and _0xB53F:FindFirstChild("MainContent")
local _0x2176 = _0xC645 and _0xC645:FindFirstChild("ScrollingFrame")
local _0xB717 = _0x2176 and _0x2176:FindFirstChild("Lava")if _0xB717 and _0xB717:IsA("GuiObject") and _0xB717.Visible thenif getconnections then
for _, connection in pairs(getconnections(_0xB717.MouseButton1Click)) do
connection:Fire()
end
for _, connection in pairs(getconnections(_0xB717.Activated)) do
connection:Fire()
end
elselocal _0x7ACB = _0xB717.AbsolutePosition.X + (_0xB717.AbsoluteSize.X / 2)
local _0xEC05 = _0xB717.AbsolutePosition.Y + (_0xB717.AbsoluteSize.Y / 2)
VirtualUser:ClickButton1(Vector2.new(_0x7ACB, _0xEC05))
end
return true
endreturn false
endlocal function _0xFE36(equipInfo)
if not equipInfo.Enabled or not equipInfo.ItemName or not _0x4D89 then return nil end
local _0x55DA = _0x2754.Character
local _0x4D96 = _0x2754:FindFirstChild("Backpack")
local _0x3B37 = _0x55DA and (_0x55DA:FindFirstChildOfClass("Humanoid") or _0x55DA:WaitForChild("Humanoid", 2))
if _0x3B37 and _0x4D96 and _0x55DA then
local _0x07C3 = nil
local _0x57C5 = string.lower(equipInfo.ItemName)
local function _0x3B73(container)
for _, item in ipairs(container:GetChildren()) do
if item:IsA("Tool") then
local _0x7511 = string.lower(item.Name)
local _0x448C = string.lower(item.ToolTip)
if _0x57C5 =="fruit"or _0x57C5 =="blox fruit"then
if _0x448C =="blox fruit"or string.find(_0x7511,"fruit") then return item end
elseif _0x57C5 =="melee"then
if _0x448C =="melee"or string.find(_0x7511,"combat") or string.find(_0x7511,"style") or item:FindFirstChild("MeleeScript") then return item end
elseif _0x57C5 =="sword"then
if _0x448C =="sword"or item:FindFirstChild("SwordScript") then return item end
elseif _0x57C5 =="gun"then
if _0x448C =="gun"or item:FindFirstChild("GunScript") then return item end
else
if string.find(_0x7511, _0x57C5) then return item end
end
end
end
return nil
end
_0x07C3 = _0x3B73(_0x55DA) or _0x3B73(_0x4D96)
if _0x07C3 then
if _0x07C3.Parent == _0x4D96 then
_0x3B37:EquipTool(_0x07C3)
end
return _0x07C3.Name
end
end
return nil
endlocal function _0x9D7E()
local _0xEBA4 = getgenv().MacroConfig
getgenv().ComboIsActive = true
getgenv().ComboTimeElapsed = 0
repeat
local _0x4FFE = #_0xEBA4.ComboBlocks
for i = 1, _0x4FFE do
local _0x96B3 = _0xEBA4.ComboBlocks[i]
if not _0x4D89 then break end
if not _0x96B3.Enabled then continue end
local _0xC84D, _0x57B3 = _0xA8F8()
_0x8682 = _0xC84D
local _0xDE74 = _0xFE36(_0x96B3.EquipItem)
local _0x7F2A = _0x7E9F(_0x96B3.BeforeSkill)
if not _0x7F2A then continue end
local _0xB970 = _0x0223(_0x96B3.SkillAction, _0xDE74)
if not _0xB970 then continue end
local _0x8B0A = _0x7E9F(_0x96B3.AfterSkill)
if not _0x8B0A then continue end
local _0x37B0 = i + 1
local _0xD844 = nil
while _0x37B0 <= _0x4FFE do
if _0xEBA4.ComboBlocks[_0x37B0].Enabled then
_0xD844 = _0xEBA4.ComboBlocks[_0x37B0]
break
end
_0x37B0 = _0x37B0 + 1
end
if not _0xD844 and _0xEBA4.Settings.LoopCombo then
for j = 1, i do
if _0xEBA4.ComboBlocks[j].Enabled then
_0xD844 = _0xEBA4.ComboBlocks[j]
break
end
end
end
if _0xD844 and _0x4D89 then
_0xFE36(_0xD844.EquipItem)
end
if _0x96B3.BlockDelayAfter and _0x96B3.BlockDelayAfter > 0 and _0x4D89 then
task.wait(_0x96B3.BlockDelayAfter)
end
end
until not _0xEBA4.Settings.LoopCombo or not _0x4D89
_0x4D89 = false
getgenv().ComboIsActive = false
if getgenv().BlinkComboUI then
task.spawn(getgenv().BlinkComboUI)
end
if _0xB90C then
_0xB90C:Disconnect()
_0xB90C = nil
end
endgetgenv().ToggleMacroState = function()
local _0xEBA4 = getgenv().MacroConfig
if not _0xEBA4.Settings.Enabled then return end
_0x4D89 = not _0x4D89
if _0x4D89 then
task.spawn(_0x9D7E)
else
if _0xB90C then
_0xB90C:Disconnect()
_0xB90C = nil
end
end
end_0x0BDF.InputBegan:Connect(function(input, gameProcessed)
if gameProcessed then return end
local _0xEBA4 = getgenv().MacroConfig
local _0xF006, _0x063F = pcall(function() return Enum.KeyCode[_0xEBA4.Settings.ActivationKey] end)
if _0xF006 and input.KeyCode == _0x063F then
if typeof(getgenv().ToggleMacroState) =="function"then
getgenv().ToggleMacroState()
end
end
local _0xB7D2, _0xA709 = pcall(function() return Enum.KeyCode[_0xEBA4.Settings.AutoSoruKey] end)
if _0xB7D2 and input.KeyCode == _0xA709 then
_0xEBA4.Settings.AutoSoruActive = not _0xEBA4.Settings.AutoSoruActive
end
end)local _0x19DC = false
local _0x325A = 0
local _0xA091 = false
local function _0x1BD8()
if not _0xA091 then
_0xA091 = true
local _0x4229
_0x4229 = hookmetamethod(game,"__namecall", function(self, ...)
local _0xBEB7 = {...}
local _0x11A8 = getnamecallmethod()
if not checkcaller() and _0x11A8 =="FireServer"and tostring(self) =="CommE"and _0xBEB7[1] =="Soru"then
_0x325A = tick()
end
return _0x4229(self, ...)
end)
end
local _0x0604 = _0x2986.LocalPlayer
local _0xD7FD = _0x0604 and _0x0604.Character
if not _0xD7FD then
return false
end
local _0x3B37 = _0xD7FD:FindFirstChildOfClass("Humanoid")
local _0x4A41 = _0x0604:FindFirstChild("Data") and _0x0604.Data:FindFirstChild("Race")
local _0x4690 = 15
if _0x4A41 and _0x4A41.Value =="Human"and _0x4A41:FindFirstChild("Evolved") then
_0x4690 = 10
end
local _0x30E4 = _0xD7FD:GetAttribute("FlashstepCooldown")
if _0x30E4 and type(_0x30E4) =="number"and _0x30E4 > 0 then
_0x4690 = _0x4690 * (1 - _0x30E4)
end
local _0x6E44 = 0
if _0x3B37 then
local _0x3A99 = _0x3B37:GetAttribute("SoruCharges")
if _0x3A99 and type(_0x3A99) =="number"then
_0x6E44 = _0x3A99
end
end
local _0x21D7 = math.max(0, _0x4690 - (tick() - _0x325A))
local _0x63EC = (_0x21D7 <= 0) or (_0x6E44 > 0)
return not _0x63EC
endtask.spawn(function()
while task.wait() do
local _0xEBA4 = getgenv().MacroConfig
if _0xEBA4 and _0xEBA4.Settings.Enabled then
local _0x751C = _0x1BD8()
if _0x751C and not _0x19DC then
if _0xEBA4.Settings.AutoSoruSkill and #_0xEBA4.Settings.SoruSkills > 0 then
task.spawn(function()
for _, skillKeyStr in ipairs(_0xEBA4.Settings.SoruSkills) do
local _0x6FE9, _0xD2C8 = pcall(function() return Enum.KeyCode[skillKeyStr] end)
if _0x6FE9 then
_0x9CEA:SendKeyEvent(true, _0xD2C8, false, game)
task.wait(0.01)
_0x9CEA:SendKeyEvent(false, _0xD2C8, false, game)
end
task.wait(_0xEBA4.Settings.SoruSkillDelay)
end
end)
end
if _0xEBA4.Settings.AutoSoruCombo and not _0x4D89 then
task.spawn(function()
if _0xEBA4.Settings.SoruComboDelay > 0 then
task.wait(_0xEBA4.Settings.SoruComboDelay)
end
_0x4D89 = true
_0x9D7E()
end)
end
end
_0x19DC = _0x751C
end
end
end)
if getgenv().MacroConfig then
if getgenv().MacroConfig.Settings.SilentAim == nil then
getgenv().MacroConfig.Settings.SilentAim = true
end
if getgenv().MacroConfig.Settings.DrawTracer == nil then
getgenv().MacroConfig.Settings.DrawTracer = true
end
end
local _0x91E2 = Instance.new("Highlight")
_0x91E2.Name ="MacroESP"_0x91E2.FillColor = Color3.fromRGB(255, 50, 50)
_0x91E2.OutlineColor = Color3.fromRGB(255, 255, 255)
_0x91E2.FillTransparency = 0.5
_0x91E2.OutlineTransparency = 0
_0x91E2.Parent = _0xC1D0
local _0xE5F5 = Instance.new("LineHandleAdornment")
_0xE5F5.Name ="MacroTracer"_0xE5F5.Color3 = Color3.fromRGB(255, 0, 0)
_0xE5F5.Thickness = 6
_0xE5F5.Transparency = 0
_0xE5F5.ZIndex = 10
_0xE5F5.AlwaysOnTop = true
_0xE5F5.Parent = _0xC1D0
local _0xE488 = Instance.new("Part")
_0xE488.Name ="MacroPredVisual"_0xE488.Size = Vector3.new(1.2, 1.2, 1.2)
_0xE488.Shape = Enum.PartType.Ball
_0xE488.Material = Enum.Material.Neon
_0xE488.Color = Color3.fromRGB(0, 255, 255)
_0xE488.CanCollide = false
_0xE488.Anchored = true
_0xE488.Transparency = 1
local _0x5F62 = Instance.new("PointLight")
_0x5F62.Color = Color3.fromRGB(0, 255, 255)
_0x5F62.Range = 8
_0x5F62.Brightness = 2
_0x5F62.Enabled = false
_0x5F62.Parent = _0xE488
_0xE488.Parent = _0x84A8_0x952E.RenderStepped:Connect(function()
if not getgenv().MacroConfig.Settings.Enabled then
_0x91E2.Adornee = nil
_0xE5F5.Visible = false
_0xE488.Transparency = 1
_0x5F62.Enabled = false
return
end
local _0xC84D, _0x57B3 = _0xA8F8()
_0x8682 = _0xC84D
getgenv().CurrentTargetPart = _0x57B3
local _0x55DA = _0x2754.Character
local _0xA513 = _0x55DA and (_0x55DA:FindFirstChild("HumanoidRootPart") or _0x55DA:FindFirstChild("UpperTorso") or _0x55DA:FindFirstChild("Torso"))
if _0x8682 and _0x8682.Character and _0xA513 then
local _0x8EAB = _0x8682.Character:FindFirstChild("HumanoidRootPart") or _0x8682.Character:FindFirstChild("UpperTorso")
if _0x8EAB then
local _0xC721 = (_0xA513.Position - _0x8EAB.Position).Magnitude
if getgenv().MacroConfig.Settings.DrawTracer then
_0x91E2.Adornee = _0x8682.Character
_0xE5F5.Visible = true
else
_0x91E2.Adornee = nil
_0xE5F5.Visible = false
end
_0xE5F5.Adornee = _0xA513
_0xE5F5.Length = _0xC721
_0xE5F5.CFrame = CFrame.lookAt(Vector3.zero, _0xA513.CFrame:PointToObjectSpace(_0x8EAB.Position))
if getgenv().MacroConfig.PredictionSettings.PredictionAimbot then
local _0x7AE9 = _0x2913(_0x8682)
if _0x7AE9 then
_0xE488.Position = _0x7AE9
if getgenv().MacroConfig.Settings.DrawTracer then
_0xE488.Transparency = 0.2
_0x5F62.Enabled = true
else
_0xE488.Transparency = 1
_0x5F62.Enabled = false
end
else
_0xE488.Transparency = 1
_0x5F62.Enabled = false
end
else
_0xE488.Transparency = 1
_0x5F62.Enabled = false
end
else
_0x91E2.Adornee = nil
_0xE5F5.Visible = false
_0xE488.Transparency = 1
_0x5F62.Enabled = false
end
elseif _0x57B3 and typeof(_0x57B3) =="Instance"and _0xA513 then
local _0xC721 = (_0xA513.Position - _0x57B3.Position).Magnitude
if getgenv().MacroConfig.Settings.DrawTracer then
_0x91E2.Adornee = _0x57B3.Parent
_0xE5F5.Visible = true
else
_0x91E2.Adornee = nil
_0xE5F5.Visible = false
end
_0xE5F5.Adornee = _0xA513
_0xE5F5.Length = _0xC721
_0xE5F5.CFrame = CFrame.lookAt(Vector3.zero, _0xA513.CFrame:PointToObjectSpace(_0x57B3.Position))
_0xE488.Transparency = 1
_0x5F62.Enabled = false
else
_0x91E2.Adornee = nil
_0xE5F5.Visible = false
_0xE488.Transparency = 1
_0x5F62.Enabled = false
end
end)task.spawn(function()
while task.wait(1) do
if _0x2754 and (not _0x2754.Character or not _0x2754.Character:FindFirstChild("HumanoidRootPart")) then
pcall(function()
local _0xB3C1 = game:GetService("ReplicatedStorage")
local _0x6865 = _0xB3C1:FindFirstChild("Remotes") and _0xB3C1.Remotes:FindFirstChild("CommF_")
if _0x6865 then
_0x6865:InvokeServer("SetTeam", _G.ChonPhe or"Pirates")
end
end)
end
end
end)local _0xDAC9 = game:GetService("Players").LocalPlayer:GetMouse()
local _0x5D97 = getrawmetatable(game)
local _0x1F62 = _0x5D97.__namecall
local _0x9BA5 = _0x5D97.__index
setreadonly(_0x5D97, false)
_0x5D97.__index = newcclosure(function(self, key)
if getgenv().MacroConfig and getgenv().MacroConfig.Settings.Enabled and getgenv().MacroConfig.Settings.SilentAim then
if (key =="Hit"or key =="Target") then
if not checkcaller() and self == _0xDAC9 then
local _0x57B3 = getgenv().CurrentTargetPart
if _0x57B3 then
if key =="Hit"then
return getgenv().MacroAimPos or CFrame.new(_0x57B3.Position)
elseif key =="Target"then
return _0x57B3
end
end
end
end
end
return _0x9BA5(self, key)
end)
_0x5D97.__namecall = newcclosure(function(self, ...)
local _0x44CE = getnamecallmethod()
if getgenv().MacroConfig and getgenv().MacroConfig.Settings.Enabled and getgenv().MacroConfig.Settings.SilentAim then
if (_0x44CE =="FireServer"or _0x44CE =="InvokeServer") and not checkcaller() and getgenv().MacroAimPos then
local _0x487B = {...}
local _0x38D9 = getgenv().CurrentTargetPart
local _0x1E9A = getgenv().MacroAimPos.Position
if _0x44CE =="FireServer"and typeof(self) =="Instance"and (self.Name =="RemoteEvent"or self.ClassName =="RemoteEvent") then
local _0x0C1C = tostring(_0x487B[1])
if _0x0C1C ~="true"and _0x0C1C ~="false"then
for i, v in ipairs(_0x487B) do
local _0x4B61 = typeof(v)
if _0x4B61 =="Vector3"then
_0x487B[i] = _0x1E9A
elseif _0x4B61 =="vector"then
_0x487B[i] = vector.create(_0x1E9A.X, _0x1E9A.Y, _0x1E9A.Z)
elseif _0x4B61 =="CFrame"then
_0x487B[i] = getgenv().MacroAimPos or CFrame.new(_0x1E9A)
end
end
return _0x1F62(self, unpack(_0x487B))
end
elseif _0x44CE =="InvokeServer"and typeof(self) =="Instance"and self.ClassName =="RemoteFunction"then
local _0x0B94 = tostring(_0x487B[1])
local _0x6C05 = (typeof(_0x0B94) =="string"and string.len(_0x0B94) == 1 and _0x0B94:match("%u"))
if _0x6C05 then
local function _0xA8DF(t)
for tk, tv in pairs(t) do
local _0x5BB0 = typeof(tv)
if _0x5BB0 =="Vector3"then
t[tk] = _0x1E9A
elseif _0x5BB0 =="CFrame"then
t[tk] = getgenv().MacroAimPos or CFrame.new(_0x1E9A)
elseif _0x5BB0 =="table"then
_0xA8DF(tv)
end
end
end
for i, v in ipairs(_0x487B) do
local _0xC271 = typeof(v)
if _0xC271 =="Vector3"then
_0x487B[i] = _0x1E9A
elseif _0xC271 =="vector"then
_0x487B[i] = vector.create(_0x1E9A.X, _0x1E9A.Y, _0x1E9A.Z)
elseif _0xC271 =="CFrame"then
_0x487B[i] = getgenv().MacroAimPos or CFrame.new(_0x1E9A)
elseif _0xC271 =="Instance"and (v:IsA("BasePart") or v:IsA("Model")) then
if _0x38D9 then _0x487B[i] = _0x38D9 end
elseif _0xC271 =="table"then
_0xA8DF(v)
end
end
if typeof(_0x487B[2]) =="Vector3"or typeof(_0x487B[2]) =="CFrame"then
if _0x38D9 then
_0x487B[3] = _0x38D9
end
end
return _0x1F62(self, unpack(_0x487B))
else
for i, v in ipairs(_0x487B) do
local _0xC271 = typeof(v)
if _0xC271 =="Vector3"then
_0x487B[i] = _0x1E9A
elseif _0xC271 =="vector"then
_0x487B[i] = vector.create(_0x1E9A.X, _0x1E9A.Y, _0x1E9A.Z)
elseif _0xC271 =="CFrame"then
_0x487B[i] = getgenv().MacroAimPos or CFrame.new(_0x1E9A)
end
end
return _0x1F62(self, unpack(_0x487B))
end
end
end
end
return _0x1F62(self, ...)
end)
setreadonly(_0x5D97, true)local _0x2986 = game:GetService("Players")
local _0x2162 = game:GetService("ReplicatedStorage")
local _0x84A8 = game:GetService("Workspace")
local _0x015B = _0x2986.LocalPlayer
local _0x2CE0 = _0x2162:FindFirstChild("Remotes") and _0x2162.Remotes:FindFirstChild("Validator2")
_G.dragontorm = false
local _0x3769 = nil
pcall(function()
local _0x3B69 = getrawmetatable(game);
local _0x0FE4 = _0x3B69.__namecall;
setreadonly(_0x3B69, false);
_0x3B69.__namecall = newcclosure(function(self, ...)
local _0x11A8 = getnamecallmethod();
local _0xBEB7 = { ... }
if _G.dragontorm and tostring(_0x11A8) =="FireServer"and tostring(self) =="ShootGunEvent"then
if _0x3769 then
_0xBEB7[1] = _0x3769
return _0x0FE4(self, unpack(_0xBEB7))
end
end
return _0x0FE4(self, ...)
end);
end)
local function _0x08BA()
local _0x77DE = nil
local _0xBE5A = math.huge
local _0x86A0 = _0x015B.Character and _0x015B.Character:FindFirstChild("HumanoidRootPart")
if not _0x86A0 then return nil end
local function _0xAD87(v)
local _0x3B37 = v:FindFirstChildOfClass("Humanoid")
if v and _0x3B37 and v:FindFirstChild("HumanoidRootPart") and humanoi... (236 KB left)
