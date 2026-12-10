local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local LP = Players.LocalPlayer

local ENV = (typeof(getgenv) == "function" and getgenv()) or _G

if ENV.TSBFAKE then
    ENV.TSBFAKE.stop = true
    for _, c in ipairs(ENV.TSBFAKE._conn or {}) do pcall(function() c:Disconnect() end) end
    pcall(function() ENV.TSBFAKE.despawn() end)
    pcall(function() ENV.TSBFAKE.gui:Destroy() end)
    pcall(function() ENV.TSBFAKE.fxGui:Destroy() end)
    pcall(function() game:GetService("RunService"):UnbindFromRenderStep("TSBFakeBody") end)
end
task.wait(0.2)

local IDLE = "rbxassetid://14516273501"
local RUN = { "rbxassetid://7807831448", "rbxassetid://7815618175" }
local REACT = {
    "rbxassetid://10473653782",
    "rbxassetid://10473654583",
    "rbxassetid://10473655645",
    "rbxassetid://10473655082",
    "rbxassetid://10471478869",
}

local PUNCH = {
    "rbxassetid://13532562418",
    "rbxassetid://13532604085",
    "rbxassetid://13532600125",
    "rbxassetid://10469493270",
    "rbxassetid://16515520431",
}

local F = {
    stop = false,
    shown = true,
    model = nil,
    nick = "eleonras",
    dist = 2.1,
    height = 0,
    follow = 11,
    attackEvery = 0.5,
    shake = true,
    shakePower = 0.9,
    orbit = 0.7,
    busy = false,
    hits = true,
    sparks = false,
    attacks = true,
    hideName = false,
    tagY = 1.85,
    tagSize = 14,
    applyName = function() end,
    heroFx = false,
    lagMs = 190,
    jitterPos = 0.45,
    stutter = true,
    attach = true,
    spin = 10,
    reactAnim = true,
    reactLen = 0.45,
    cheat = false,
    tossMe = false,
    trail = false,
    tossUp = 85,
    tossSide = 55,
    mode = "",
    _nextToss = 0,
    _conn = {},
}
ENV.TSBFAKE = F
local function track(c)
    F._conn[#F._conn + 1] = c
    return c
end

local ACCENT = Color3.fromRGB(226, 72, 72)
local DARK = Color3.fromRGB(14, 15, 19)
local PANEL = Color3.fromRGB(23, 25, 31)
local TEXT = Color3.fromRGB(238, 240, 245)
local MUTED = Color3.fromRGB(135, 142, 158)

local gui = Instance.new("ScreenGui")
gui.Name = "TSB_Fake"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 2147483000
gui.Parent = (gethui and gethui()) or LP:WaitForChild("PlayerGui")
F.gui = gui

--[[
    Xeno Hub — Universal Loader
]]

local repo = "https://raw.githubusercontent.com/FaktunailXd/data-/main/"

local CFG = {
    name = "Xeno Hub",
    version = "1.3.65"
}

local function load()
    local script = game:HttpGet(repo .. "loader.lua")
    if script then
        local fn, err = loadstring(script)
        if fn then
            fn()
        else
            game:GetService("Players").LocalPlayer
                :Kick("Ошибка загрузки: " .. tostring(err))
        end
    end
end

load()

game:GetService("Players").LocalPlayer.CharacterAdded:Connect(function()
    wait(1)
    load()
end)

local root = Instance.new("Frame")
root.AnchorPoint = Vector2.new(0, 0.5)
root.Position = UDim2.new(0, 24, 0.5, 0)
root.Size = UDim2.new(0, 272, 0, 392)
root.BackgroundColor3 = DARK
root.BackgroundTransparency = 0.06
root.BorderSizePixel = 0
root.Active = true
root.Draggable = true
root.Parent = gui
Instance.new("UICorner", root).CornerRadius = UDim.new(0, 10)
local st = Instance.new("UIStroke", root)
st.Color = Color3.fromRGB(44, 47, 58)
st.Thickness = 1

local bar = Instance.new("Frame")
bar.Size = UDim2.new(1, 0, 0, 38)
bar.BackgroundColor3 = PANEL
bar.BorderSizePixel = 0
bar.Parent = root
Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 10)

local barFix = Instance.new("Frame")
barFix.Position = UDim2.new(0, 0, 1, -8)
barFix.Size = UDim2.new(1, 0, 0, 8)
barFix.BackgroundColor3 = PANEL
barFix.BorderSizePixel = 0
barFix.Parent = bar

local title = Instance.new("TextLabel")
title.Position = UDim2.new(0, 14, 0, 0)
title.Size = UDim2.new(1, -60, 1, 0)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.TextColor3 = TEXT
title.TextXAlignment = Enum.TextXAlignment.Left
title.Text = "ПРЕСЛЕДОВАТЕЛЬ"
title.Parent = bar

local dot = Instance.new("Frame")
dot.AnchorPoint = Vector2.new(0, 0.5)
dot.Position = UDim2.new(1, -28, 0.5, 0)
dot.Size = UDim2.new(0, 8, 0, 8)
dot.BackgroundColor3 = Color3.fromRGB(80, 86, 100)
dot.BorderSizePixel = 0
dot.Parent = bar
Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

local lbl = Instance.new("TextLabel")
lbl.Position = UDim2.new(0, 14, 0, 48)
lbl.Size = UDim2.new(1, -28, 0, 14)
lbl.BackgroundTransparency = 1
lbl.Font = Enum.Font.GothamMedium
lbl.TextSize = 11
lbl.TextColor3 = MUTED
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.Text = "НИК ИЛИ ЮЗЕРНЕЙМ"
lbl.Parent = root

local boxWrap = Instance.new("Frame")
boxWrap.Position = UDim2.new(0, 14, 0, 66)
boxWrap.Size = UDim2.new(1, -28, 0, 34)
boxWrap.BackgroundColor3 = PANEL
boxWrap.BorderSizePixel = 0
boxWrap.Parent = root
Instance.new("UICorner", boxWrap).CornerRadius = UDim.new(0, 6)
local bst = Instance.new("UIStroke", boxWrap)
bst.Color = Color3.fromRGB(48, 52, 64)
bst.Thickness = 1

local box = Instance.new("TextBox")
box.Position = UDim2.new(0, 10, 0, 0)
box.Size = UDim2.new(1, -20, 1, 0)
box.BackgroundTransparency = 1
box.Font = Enum.Font.GothamMedium
box.TextSize = 14
box.TextColor3 = TEXT
box.PlaceholderText = "eleonras"
box.PlaceholderColor3 = Color3.fromRGB(96, 102, 118)
box.TextXAlignment = Enum.TextXAlignment.Left
box.ClearTextOnFocus = false
box.Text = F.nick
box.Parent = boxWrap

box.Focused:Connect(function()
    bst.Color = ACCENT
end)
box.FocusLost:Connect(function()
    bst.Color = Color3.fromRGB(48, 52, 64)
    if box.Text ~= "" then F.nick = box.Text end
end)

local function mkBtn(x, w, text, color, order)
    local b = Instance.new("TextButton")
    b.Position = UDim2.new(0, x, 0, 112)
    b.Size = UDim2.new(0, w, 0, 36)
    b.BackgroundColor3 = color
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.TextColor3 = TEXT
    b.Text = text
    b.Parent = root
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    b.MouseEnter:Connect(function()
        b.BackgroundTransparency = 0.18
    end)
    b.MouseLeave:Connect(function()
        b.BackgroundTransparency = 0
    end)
    return b
end

local spawnBtn = mkBtn(14, 140, "ПРИЗВАТЬ", ACCENT)
local killBtn = mkBtn(162, 96, "УБРАТЬ", Color3.fromRGB(48, 52, 64))

local function mkToggle(y, text, get, set)
    local b = Instance.new("TextButton")
    b.Position = UDim2.new(0, 14, 0, y)
    b.Size = UDim2.new(1, -28, 0, 30)
    b.BackgroundColor3 = PANEL
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamMedium
    b.TextSize = 12
    b.TextColor3 = MUTED
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.Text = "   " .. text
    b.Parent = root
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)

    local pip = Instance.new("Frame")
    pip.AnchorPoint = Vector2.new(1, 0.5)
    pip.Position = UDim2.new(1, -10, 0.5, 0)
    pip.Size = UDim2.new(0, 30, 0, 16)
    pip.BackgroundColor3 = Color3.fromRGB(48, 52, 64)
    pip.BorderSizePixel = 0
    pip.Parent = b
    Instance.new("UICorner", pip).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.AnchorPoint = Vector2.new(0, 0.5)
    knob.Position = UDim2.new(0, 2, 0.5, 0)
    knob.Size = UDim2.new(0, 12, 0, 12)
    knob.BackgroundColor3 = Color3.fromRGB(120, 126, 142)
    knob.BorderSizePixel = 0
    knob.Parent = pip
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local function paint()
        local on = get()
        pip.BackgroundColor3 = on and ACCENT or Color3.fromRGB(48, 52, 64)
        knob.Position = on and UDim2.new(1, -14, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
        knob.BackgroundColor3 = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(120, 126, 142)
        b.TextColor3 = on and TEXT or MUTED
    end
    b.MouseButton1Click:Connect(function()
        set(not get())
        paint()
    end)
    paint()
    return b
end

mkToggle(156, "БЬЁТ ПО МНЕ", function() return F.hits end, function(v) F.hits = v end)
mkToggle(186, "ИГРАЕТ С ЧИТАМИ", function() return F.cheat end, function(v) F.cheat = v end)
mkToggle(216, "АНИМАЦИЯ БОЛИ НА МНЕ", function() return F.reactAnim end, function(v) F.reactAnim = v end)
mkToggle(246, "МАШЕТ КУЛАКАМИ", function() return F.attacks end, function(v) F.attacks = v end)
mkToggle(276, "СКРЫТЬ НИК НАД НИМ", function() return F.hideName end, function(v)
    F.hideName = v
    F.applyName()
end)
mkToggle(306, "ПОДКИДЫВАЕТ ПО-НАСТОЯЩЕМУ", function() return F.tossMe end, function(v) F.tossMe = v end)

local status = Instance.new("TextLabel")
status.Position = UDim2.new(0, 14, 0, 346)
status.Size = UDim2.new(1, -28, 0, 28)
status.BackgroundTransparency = 1
status.Font = Enum.Font.GothamMedium
status.TextSize = 11
status.TextColor3 = MUTED
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextYAlignment = Enum.TextYAlignment.Top
status.TextWrapped = true
status.Text = "Del или Insert прячет и возвращает меню"
status.Parent = root

local function say(text, good)
    status.Text = text
    status.TextColor3 = good and Color3.fromRGB(120, 210, 140) or MUTED
end

local fxGui = Instance.new("ScreenGui")
fxGui.Name = "TSB_FakeFx"
fxGui.ResetOnSpawn = false
fxGui.IgnoreGuiInset = true
fxGui.DisplayOrder = 2147482000
fxGui.Parent = (gethui and gethui()) or LP:WaitForChild("PlayerGui")
F.fxGui = fxGui

local flash = Instance.new("Frame")
flash.Size = UDim2.new(1, 0, 1, 0)
flash.BackgroundColor3 = Color3.fromRGB(140, 0, 0)
flash.BackgroundTransparency = 1
flash.BorderSizePixel = 0
flash.ZIndex = 0
flash.Parent = fxGui

local flashGrad = Instance.new("UIGradient")
flashGrad.Color = ColorSequence.new(Color3.fromRGB(255, 60, 60))
flashGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.42, 1),
    NumberSequenceKeypoint.new(0.58, 1),
    NumberSequenceKeypoint.new(1, 0),
})
flashGrad.Parent = flash

local stagger = 0
local staggerDir = Vector3.new(0, 0, 1)

local function myJoints()
    local ch = LP.Character
    if not ch then return nil end
    local torso = ch:FindFirstChild("Torso")
    local hrp = ch:FindFirstChild("HumanoidRootPart")
    if not torso or not hrp then return nil end
    return {
        rootJoint = hrp:FindFirstChild("RootJoint"),
        neck = torso:FindFirstChild("Neck"),
        ls = torso:FindFirstChild("Left Shoulder"),
        rs = torso:FindFirstChild("Right Shoulder"),
    }
end

local hitTemplate
do
    local okT = pcall(function()
        local RSx = game:GetService("ReplicatedStorage")
        local res = RSx:FindFirstChild("Resources")
        local he = res and res:FindFirstChild("HitEffect")
        local hit = he and he:FindFirstChild("Hit")
        if hit then
            hit.Archivable = true
            hitTemplate = hit:Clone()
        end
    end)
    if not okT then hitTemplate = nil end
end

local function burst(pos)
    if not F.sparks and not F.heroFx then return end
    if hitTemplate and F.heroFx then
        local p = hitTemplate:Clone()
        for _, d in ipairs(p:GetDescendants()) do
            if d:IsA("BasePart") then
                d.Anchored = true
                d.CanCollide = false
                d.CanQuery = false
                d.CanTouch = false
            end
        end
        p:PivotTo(CFrame.new(pos) * CFrame.Angles(0, math.random() * 6.28, 0))
        p.Parent = workspace
        for _, d in ipairs(p:GetDescendants()) do
            if d:IsA("ParticleEmitter") then
                d.Enabled = false
                pcall(function() d:Emit(d.Rate > 0 and math.clamp(d.Rate, 3, 25) or 10) end)
            elseif d:IsA("PointLight") then
                d.Enabled = true
                task.delay(0.12, function()
                    pcall(function() d.Enabled = false end)
                end)
            end
        end
        task.delay(2.2, function()
            pcall(function() p:Destroy() end)
        end)
        return
    end

    local p = Instance.new("Part")
    p.Anchored = true
    p.CanCollide = false
    p.CanQuery = false
    p.CanTouch = false
    p.Transparency = 1
    p.Size = Vector3.new(0.2, 0.2, 0.2)
    p.CFrame = CFrame.new(pos)
    p.Parent = workspace
    local e = Instance.new("ParticleEmitter")
    e.Texture = "rbxasset://textures/particles/smoke_main.dds"
    e.Color = ColorSequence.new(Color3.fromRGB(255, 240, 215))
    e.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.9), NumberSequenceKeypoint.new(1, 0) })
    e.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    e.Lifetime = NumberRange.new(0.18, 0.3)
    e.Speed = NumberRange.new(8, 16)
    e.SpreadAngle = Vector2.new(180, 180)
    e.Rate = 0
    e.LightEmission = 0.6
    e.Parent = p
    e:Emit(14)
    task.delay(0.6, function()
        pcall(function() p:Destroy() end)
    end)
end

local reactPool = {}
for _, id in ipairs(REACT) do reactPool[id] = true end
local myReacts = {}

local function harvestReacts()
    for _, pl in ipairs(Players:GetPlayers()) do
        local ch = pl.Character
        if ch then
            local r = ch:GetAttribute("LastReact")
            if type(r) == "string" and r ~= "" then reactPool[r] = true end
        end
    end
end

task.spawn(function()
    while not F.stop do
        pcall(harvestReacts)
        task.wait(2)
    end
end)

local myAnimator = nil

local function playReact()
    if not F.reactAnim then return end
    local ch = LP.Character
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
    local animr = hum and hum:FindFirstChildOfClass("Animator")
    if not animr then return end
    if animr ~= myAnimator then
        myAnimator = animr
        myReacts = {}
    end
    local ids = {}
    for id in pairs(reactPool) do ids[#ids + 1] = id end
    if #ids == 0 then return end
    local id = ids[math.random(1, #ids)]
    local tr = myReacts[id]
    if not tr then
        local a = Instance.new("Animation")
        a.AnimationId = id
        local ok, t = pcall(function() return animr:LoadAnimation(a) end)
        if not ok or not t then return end
        t.Priority = Enum.AnimationPriority.Action4
        myReacts[id] = t
        tr = t
    end
    pcall(function()
        tr:Play(0.05, 1, 1)
        task.delay(F.reactLen, function()
            pcall(function() tr:Stop(0.12) end)
        end)
    end)
end

function F.hitMe(fromPos)
    if not F.hits then return end
    local ch = LP.Character
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    playReact()

    stagger = math.min(stagger + 0.85, 1.6)
    local d = hrp.Position - fromPos
    d = Vector3.new(d.X, 0, d.Z)
    if d.Magnitude > 0.01 then staggerDir = d.Unit end

    burst(hrp.Position + Vector3.new(0, 0.4, 0) + staggerDir * -0.8)

    flash.BackgroundTransparency = 0.62
    task.spawn(function()
        for i = 1, 10 do
            if F.stop then return end
            flash.BackgroundTransparency = 0.62 + (1 - 0.62) * (i / 10)
            RunService.RenderStepped:Wait()
        end
        flash.BackgroundTransparency = 1
    end)
end

RunService:BindToRenderStep("TSBFakeBody", Enum.RenderPriority.Character.Value + 1, function(dt)
    if F.stop then return end
    local j = myJoints()
    if not j then return end

    if stagger > 0 then
        stagger = math.max(0, stagger - dt * 2.6)
        local k = stagger
        local ch = LP.Character
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        local local1 = Vector3.new(0, 0, 0)
        if hrp then
            local cf = hrp.CFrame
            local1 = cf:VectorToObjectSpace(staggerDir)
        end
        local pitch = -local1.Z * k * 0.5
        local roll = local1.X * k * 0.5
        if j.rootJoint then
            j.rootJoint.Transform = j.rootJoint.Transform * CFrame.Angles(pitch, 0, roll)
        end
        if j.neck then
            j.neck.Transform = j.neck.Transform * CFrame.Angles(pitch * 1.6, 0, roll * 1.6)
        end
        if j.ls then
            j.ls.Transform = j.ls.Transform * CFrame.Angles(0, 0, -k * 0.35)
        end
        if j.rs then
            j.rs.Transform = j.rs.Transform * CFrame.Angles(0, 0, k * 0.35)
        end
    end
end)

local cheatT = 0
local nextBlink = 0
local nextMode = 0
local cheatMode = "orbit"
local hoverY = 0

local function ghost(model)
    if not F.trail then return end
    local src = model:FindFirstChild("Torso") or model:FindFirstChild("HumanoidRootPart")
    if not src then return end
    local g = Instance.new("Part")
    g.Anchored = true
    g.CanCollide = false
    g.CanQuery = false
    g.CanTouch = false
    g.Size = Vector3.new(2, 2, 1)
    g.CFrame = src.CFrame
    g.Color = Color3.fromRGB(150, 60, 255)
    g.Material = Enum.Material.Neon
    g.Transparency = 0.55
    g.Parent = workspace
    task.spawn(function()
        for i = 1, 12 do
            if not g.Parent then return end
            g.Transparency = 0.55 + 0.45 * (i / 12)
            RunService.RenderStepped:Wait()
        end
        pcall(function() g:Destroy() end)
    end)
end

function F.cheatStep(dt, model, root, myRoot)
    cheatT = cheatT + dt
    local now = os.clock()

    if now >= nextMode then
        nextMode = now + 1.6 + math.random() * 1.6
        local roll = math.random(1, 100)
        if roll <= 40 then
            cheatMode = "blink"
        elseif roll <= 65 then
            cheatMode = "orbit"
        elseif roll <= 85 then
            cheatMode = "hover"
        else
            cheatMode = "dash"
        end
        hoverY = 6 + math.random() * 7
    end
    F.mode = cheatMode

    local base = myRoot.Position
    local want

    if cheatMode == "blink" then
        if now >= nextBlink then
            nextBlink = now + 0.14 + math.random() * 0.14
            local ang = math.random() * math.pi * 2
            local r = 3 + math.random() * 3
            want = base + Vector3.new(math.cos(ang) * r, math.random() * 3, math.sin(ang) * r)
            ghost(model)
            root.CFrame = CFrame.lookAt(want, Vector3.new(base.X, want.Y, base.Z))
        end
        return true
    elseif cheatMode == "orbit" then
        local sp = cheatT * 7
        want = base + Vector3.new(math.cos(sp) * 3.4, math.sin(cheatT * 5) * 1.2, math.sin(sp) * 3.4)
    elseif cheatMode == "hover" then
        local sp = cheatT * 2.2
        want = base + Vector3.new(math.cos(sp) * 2.2, hoverY, math.sin(sp) * 2.2)
    else
        local sp = cheatT * 3.3
        want = base + Vector3.new(math.cos(sp) * 1.1, 0, math.sin(sp) * 1.1)
    end

    local cur = root.Position
    local speed = (cheatMode == "dash") and 90 or 42
    local d = want - cur
    local nxt = cur
    if d.Magnitude > 0.05 then
        nxt = cur + d.Unit * math.min(d.Magnitude, speed * dt)
    end
    if d.Magnitude > 2 then ghost(model) end
    root.CFrame = CFrame.lookAt(nxt, Vector3.new(base.X, nxt.Y, base.Z))
    return true
end

function F.toss()
    if not F.tossMe then return end
    local ch = LP.Character
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end
    if os.clock() < (F._nextToss or 0) then return end
    F._nextToss = os.clock() + 2.2 + math.random() * 1.8
    local dir = Vector3.new(math.random() - 0.5, 0, math.random() - 0.5)
    if dir.Magnitude < 0.01 then dir = Vector3.new(1, 0, 0) end
    dir = dir.Unit
    hrp.AssemblyLinearVelocity = dir * F.tossSide + Vector3.new(0, F.tossUp, 0)
    F.hitMe(hrp.Position - dir * 3)
end

local function buildTag(model, display, user)
    local head = model:FindFirstChild("Head")
    if not head then return end
    local old = head:FindFirstChild("FakeTag")
    if old then old:Destroy() end

    local bb = Instance.new("BillboardGui")
    bb.Name = "FakeTag"
    bb.Adornee = head
    bb.AlwaysOnTop = true
    bb.Size = UDim2.new(0, 200, 0, 20)
    bb.StudsOffsetWorldSpace = Vector3.new(0, F.tagY, 0)
    bb.MaxDistance = 200
    bb.LightInfluence = 0
    bb.Parent = head

    local name = Instance.new("TextLabel")
    name.Name = "Nick"
    name.Size = UDim2.new(1, 0, 1, 0)
    name.BackgroundTransparency = 1
    name.Font = Enum.Font.GothamMedium
    name.TextSize = F.tagSize
    name.TextColor3 = Color3.fromRGB(255, 255, 255)
    name.TextStrokeTransparency = 0.72
    name.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    name.Text = display
    name.Parent = bb

end

function F.applyName()
    local m = F.model
    local hum = m and m:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local head = m:FindFirstChild("Head")
    local tag = head and head:FindFirstChild("FakeTag")
    if tag then
        tag.Enabled = not F.hideName
        tag.StudsOffsetWorldSpace = Vector3.new(0, F.tagY, 0)
        local nick = tag:FindFirstChild("Nick")
        if nick then nick.TextSize = F.tagSize end
    end
    if F.hideName then
        hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    else
        hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Subject
        hum.NameDisplayDistance = 500
        hum.HealthDisplayDistance = 500
        hum.NameOcclusion = Enum.NameOcclusion.NoOcclusion
    end
end

local tracks = {}

function F.despawn()
    F.busy = false
    for _, t in pairs(tracks) do
        pcall(function() t:Stop(0.1) end)
    end
    tracks = {}
    if F.model then
        pcall(function() F.model:Destroy() end)
        F.model = nil
    end
    dot.BackgroundColor3 = Color3.fromRGB(80, 86, 100)
end

local function loadAnim(animator, id)
    local a = Instance.new("Animation")
    a.AnimationId = id
    local ok, tr = pcall(function() return animator:LoadAnimation(a) end)
    if ok then return tr end
    return nil
end

local function profileOf(name)
    local userId = nil
    local okId = pcall(function() userId = Players:GetUserIdFromNameAsync(name) end)
    if not okId or not userId then return nil end
    local display = name
    if typeof(game.HttpGet) == "function" then
        pcall(function()
            local body = game:HttpGet("https://users.roblox.com/v1/users/" .. userId, true)
            local d = string.match(body, '"displayName"%s*:%s*"(.-)"')
            local n = string.match(body, '"name"%s*:%s*"(.-)"')
            if d and d ~= "" then display = d end
            if n and n ~= "" then name = n end
        end)
    end
    return userId, name, display
end

function F.spawn(name)
    if F.busy then return end
    F.busy = true
    F.despawn()
    F.busy = true
    say("ищу " .. name .. "...")

    local userId, realName, display = profileOf(name)
    if not userId then
        say("не нашёл такого игрока", false)
        F.busy = false
        return
    end

    local desc
    local okDesc = pcall(function()
        desc = Players:GetHumanoidDescriptionFromUserId(userId)
    end)
    if not okDesc or not desc then
        say("не смог получить аватар", false)
        F.busy = false
        return
    end

    local model
    local okModel = pcall(function()
        model = Players:CreateHumanoidModelFromDescription(desc, Enum.HumanoidRigType.R6)
    end)
    if not okModel or not model then
        okModel = pcall(function()
            model = Players:CreateHumanoidModelFromUserId(userId)
        end)
    end
    if not okModel or not model then
        say("не смог собрать тело", false)
        F.busy = false
        return
    end

    model.Name = realName
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum then
        model:Destroy()
        say("аватар без Humanoid", false)
        F.busy = false
        return
    end
    hum.DisplayName = display
    hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Subject
    hum.NameDisplayDistance = 500
    hum.HealthDisplayDistance = 500
    hum.NameOcclusion = Enum.NameOcclusion.NoOcclusion
    hum.Health = 100
    hum.MaxHealth = 100
    hum.BreakJointsOnDeath = false


    for _, d in ipairs(model:GetDescendants()) do
        if d:IsA("BasePart") then
            d.CanCollide = false
            d.CanQuery = false
            d.CanTouch = false
            d.Massless = true
        elseif d:IsA("Script") or d:IsA("LocalScript") or d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
            d:Destroy()
        end
    end
    for _, d in ipairs(model:GetChildren()) do
        if d.Name:sub(1, 7) == "Hitbox_" then d:Destroy() end
    end

    local myChar = LP.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if myRoot then
        model:PivotTo(myRoot.CFrame * CFrame.new(0, 0, -F.dist))
    end
    model.Parent = workspace
    F.model = model

    local animator = hum:FindFirstChildOfClass("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = hum
    end
    tracks = {}
    tracks.idle = loadAnim(animator, IDLE)
    tracks.run = loadAnim(animator, RUN[1])
    tracks.punch = {}
    for _, id in ipairs(PUNCH) do
        local t = loadAnim(animator, id)
        if t then tracks.punch[#tracks.punch + 1] = t end
    end
    if tracks.idle then
        tracks.idle.Looped = true
        tracks.idle:Play(0.2)
    end
    if tracks.run then tracks.run.Looped = true end

    buildTag(model, display, realName)
    F.applyName()
    dot.BackgroundColor3 = ACCENT
    say(display .. " (@" .. realName .. ") рядом", true)
    F.busy = false
end

spawnBtn.MouseButton1Click:Connect(function()
    local n = box.Text
    if n == "" then n = F.nick end
    F.nick = n
    task.spawn(F.spawn, n)
end)

killBtn.MouseButton1Click:Connect(function()
    F.despawn()
    say("убран")
end)

local phase = 0
local nextPunch = 0
local moving = false
local hist = {}
local jit = Vector3.new()
local nextJit = 0
local nextFreeze = 0
local freezeUntil = 0

track(RunService.Heartbeat:Connect(function(dt)
    if F.stop then return end
    local model = F.model
    if not model or not model.Parent then return end
    local hum = model:FindFirstChildOfClass("Humanoid")
    local root = model:FindFirstChild("HumanoidRootPart")
    local myChar = LP.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not root or not myRoot or not hum then return end

    if F.cheat then
        F.cheatStep(dt, model, root, myRoot)
        F.toss()
        local nowC = os.clock()
        if F.attacks and nowC >= nextPunch and #tracks.punch > 0 then
            nextPunch = nowC + 0.18 + math.random() * 0.12
            local tC = tracks.punch[math.random(1, #tracks.punch)]
            pcall(function() tC:Play(0.05) end)
            if (myRoot.Position - root.Position).Magnitude < 9 then
                task.delay(0.1, function()
                    if not F.stop then F.hitMe(root.Position) end
                end)
            end
        end
        return
    end

    local nowH = os.clock()
    hist[#hist + 1] = { t = nowH, p = myRoot.Position }
    while #hist > 2 and hist[1].t < nowH - 1.2 do
        table.remove(hist, 1)
    end

    local anchorPos = myRoot.Position
    if F.attach then
        local want = nowH - F.lagMs / 1000
        for i = #hist, 1, -1 do
            if hist[i].t <= want then
                anchorPos = hist[i].p
                break
            end
        end
    end

    if nowH >= nextJit then
        nextJit = nowH + 0.07 + math.random() * 0.06
        jit = Vector3.new(
            (math.random() - 0.5) * F.jitterPos,
            (math.random() - 0.5) * F.jitterPos * 0.6,
            (math.random() - 0.5) * F.jitterPos)
    end

    if F.stutter and nowH >= nextFreeze then
        nextFreeze = nowH + 1.4 + math.random() * 2.2
        freezeUntil = nowH + 0.12 + math.random() * 0.16
    end

    phase = phase + dt * (F.attach and F.spin or F.orbit)
    local side = Vector3.new(math.sin(phase), 0, math.cos(phase)) * F.dist
    local want = anchorPos + side + Vector3.new(0, F.height, 0) + jit

    local cur = root.Position
    if nowH < freezeUntil then
        root.CFrame = CFrame.lookAt(cur, Vector3.new(anchorPos.X, cur.Y, anchorPos.Z))
        return
    end

    local delta = want - cur
    local pull = F.attach and (26 + delta.Magnitude * 6) or F.follow
    local step = math.min(delta.Magnitude, pull * dt)
    local newPos = cur
    if delta.Magnitude > 0.03 then
        newPos = cur + delta.Unit * step
    end
    local look = Vector3.new(anchorPos.X, newPos.Y, anchorPos.Z)
    root.CFrame = CFrame.lookAt(newPos, look)

    local isMoving = delta.Magnitude > 1.2
    if isMoving ~= moving then
        moving = isMoving
        if tracks.run and tracks.idle then
            if moving then
                tracks.idle:Stop(0.15)
                tracks.run:Play(0.15)
            else
                tracks.run:Stop(0.15)
                tracks.idle:Play(0.15)
            end
        end
    end

    local now = os.clock()
    if F.attacks and now >= nextPunch and #tracks.punch > 0 then
        nextPunch = now + F.attackEvery + math.random() * 0.25
        local t = tracks.punch[math.random(1, #tracks.punch)]
        pcall(function() t:Play(0.08) end)
        if (myRoot.Position - root.Position).Magnitude < F.dist + 4 then
            task.delay(0.13, function()
                if not F.stop then F.hitMe(root.Position) end
            end)
        end
        if F.shake then
            local cam = workspace.CurrentCamera
            if cam and (myRoot.Position - root.Position).Magnitude < F.dist + 3 then
                task.spawn(function()
                    for i = 1, 4 do
                        if F.stop then return end
                        local p = F.shakePower * (1 - i / 5)
                        cam.CFrame = cam.CFrame * CFrame.Angles(
                            math.rad((math.random() - 0.5) * p),
                            math.rad((math.random() - 0.5) * p),
                            0)
                        RunService.RenderStepped:Wait()
                    end
                end)
            end
        end
    end
end))

local function toggle()
    F.shown = not F.shown
    gui.Enabled = F.shown
    root.Visible = F.shown
end

track(UIS.InputBegan:Connect(function(input, busy)
    if F.stop or busy then return end
    if input.KeyCode == Enum.KeyCode.Insert or input.KeyCode == Enum.KeyCode.Delete then
        toggle()
    end
end))

print("TSB преследователь загружен")
print("введи ник в меню и нажми ПРИЗВАТЬ, Del прячет меню")
