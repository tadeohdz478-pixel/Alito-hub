--// 🏡 ALITO HUB PRO DELUXE ULTIMATE | Brookhaven 💗🖤

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer
local cam = workspace.CurrentCamera

-- Personaje
local char, hum, hrp
local function loadChar(c)
    char = c
    hum = char:WaitForChild("Humanoid")
    hrp = char:WaitForChild("HumanoidRootPart")
end
loadChar(player.Character or player.CharacterAdded:Wait())
player.CharacterAdded:Connect(loadChar)

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "AlitoHubDeluxeUltimate"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

-- Toggle lateral
local toggle = Instance.new("TextButton", gui)
toggle.Size = UDim2.new(0,40,0,120)
toggle.Position = UDim2.new(0,0,0.5,-60)
toggle.Text = ">"
toggle.BackgroundColor3 = Color3.fromRGB(255,105,180)
toggle.TextColor3 = Color3.new(1,1,1)
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 22

-- Main
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,520,0,620)
main.Position = UDim2.new(0,-520,0.15,0)
main.BackgroundColor3 = Color3.fromRGB(10,10,10)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true

-- Title
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,50)
title.Text = "🏡 ALITO HUB PRO DELUXE ULTIMATE"
title.BackgroundColor3 = Color3.fromRGB(255,105,180)
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 22

-- Close
local close = Instance.new("TextButton", main)
close.Size = UDim2.new(0,34,0,34)
close.Position = UDim2.new(1,-40,0,8)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(220,0,0)
close.TextColor3 = Color3.new(1,1,1)
close.Font = Enum.Font.GothamBold
close.TextSize = 18
close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- Open / close lateral
local opened = false
toggle.MouseButton1Click:Connect(function()
    opened = not opened
    TweenService:Create(main,TweenInfo.new(0.3),
        {Position = opened and UDim2.new(0,50,0.15,0) or UDim2.new(0,-520,0.15,0)}
    ):Play()
    toggle.Text = opened and "<" or ">"
end)

-- TAB BUTTONS
local tabs = {}
local tabNames = {"Movilidad","Visual","Habilidades","Troll"}
local tabFrames = {}

for i,name in ipairs(tabNames) do
    local b = Instance.new("TextButton", main)
    b.Size = UDim2.new(0,120,0,40)
    b.Position = UDim2.new(0.05 + (i-1)*0.24,0,0,60)
    b.Text = name
    b.Font = Enum.Font.GothamBold
    b.TextSize = 16
    b.BackgroundColor3 = Color3.fromRGB(255,105,180)
    b.TextColor3 = Color3.new(1,1,1)
    tabs[name] = b

    -- Frames de cada pestaña
    local f = Instance.new("Frame", main)
    f.Size = UDim2.new(0,480,0,500)
    f.Position = UDim2.new(0.5,-240,0,110)
    f.BackgroundColor3 = Color3.fromRGB(20,20,20)
    f.BorderSizePixel = 0
    f.Visible = i==1
    tabFrames[name] = f
end

-- Cambiar pestaña
for name,btn in pairs(tabs) do
    btn.MouseButton1Click:Connect(function()
        for n,f in pairs(tabFrames) do
            f.Visible = n==name
        end
    end)
end

-- BOTÓN BASE
local function baseBtn(parent,text)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.new(0,440,0,40)
    b.Text = text
    b.BackgroundColor3 = Color3.fromRGB(0,0,0)
    b.TextColor3 = Color3.fromRGB(255,105,180)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    return b
end

-- =======================
-- MOVILIDAD
-- =======================
local mov = tabFrames["Movilidad"]

-- Fly
local flying = false
local speed = 1
local bv,bg
local fly = baseBtn(mov,"🕊️ Fly [OFF]")
fly.Position = UDim2.new(0,20,0,20)
local plus = baseBtn(mov,"➕ Velocidad")
plus.Position = UDim2.new(0,20,0,70)
local minus = baseBtn(mov,"➖ Velocidad")
minus.Position = UDim2.new(0,20,0,120)

fly.MouseButton1Click:Connect(function()
    flying = not flying
    if flying then
        bv = Instance.new("BodyVelocity",hrp)
        bg = Instance.new("BodyGyro",hrp)
        bv.MaxForce = Vector3.new(9e9,9e9,9e9)
        bg.MaxTorque = Vector3.new(9e9,9e9,9e9)
        fly.Text = "🕊️ Fly [ON]"
    else
        if bv then bv:Destroy() end
        if bg then bg:Destroy() end
        fly.Text = "🕊️ Fly [OFF]"
    end
end)
plus.MouseButton1Click:Connect(function() speed += 1 end)
minus.MouseButton1Click:Connect(function() speed = math.max(1,speed-1) end)

-- Teletransportador
local savedCF
local saveTP = baseBtn(mov,"📍 Guardar posición")
saveTP.Position = UDim2.new(0,20,0,180)
local teleport = baseBtn(mov,"🌀 Teletransportar")
teleport.Position = UDim2.new(0,20,0,230)
saveTP.MouseButton1Click:Connect(function()
    savedCF = hrp.CFrame
end)
teleport.MouseButton1Click:Connect(function()
    if savedCF then hrp.CFrame = savedCF end
end)

-- Sprint y Super salto
local sprinting = false
local sprintBtn = baseBtn(mov,"🏃 Sprint [OFF]")
sprintBtn.Position = UDim2.new(0,20,0,280)

local superJump = false
local jumpBtn = baseBtn(mov,"⬆️ Super salto [OFF]")
jumpBtn.Position = UDim2.new(0,20,0,330)

sprintBtn.MouseButton1Click:Connect(function()
    sprinting = not sprinting
    sprintBtn.Text = sprinting and "🏃 Sprint [ON]" or "🏃 Sprint [OFF]"
end)
jumpBtn.MouseButton1Click:Connect(function()
    superJump = not superJump
    jumpBtn.Text = superJump and "⬆️ Super salto [ON]" or "⬆️ Super salto [OFF]"
end)

RunService.RenderStepped:Connect(function()
    if hum then
        -- Sprint
        hum.WalkSpeed = sprinting and 32 or 16
        -- Super salto
        hum.JumpPower = superJump and 150 or 50
        -- Fly
        if flying and bv and bg then
            bv.Velocity = cam.CFrame.LookVector * speed * 45
            bg.CFrame = cam.CFrame
        end
    end
end)

-- Glide
local glide = false
local glideBtn = baseBtn(mov,"🛸 Glide [OFF]")
glideBtn.Position = UDim2.new(0,20,0,380)
glideBtn.MouseButton1Click:Connect(function()
    glide = not glide
    glideBtn.Text = glide and "🛸 Glide [ON]" or "🛸 Glide [OFF]"
end)
RunService.RenderStepped:Connect(function()
    if glide and hrp then
        hrp.Velocity = hrp.Velocity * 0.95
    end
end)

-- =======================
-- VISUAL
-- =======================
local vis = tabFrames["Visual"]

-- Invisible
local invisible = false
local inv = baseBtn(vis,"👻 Invisible [OFF]")
inv.Position = UDim2.new(0,20,0,20)
inv.MouseButton1Click:Connect(function()
    invisible = not invisible
    for _,v in pairs(char:GetDescendants()) do
        if v:IsA("BasePart") or v:IsA("Decal") then
            v.Transparency = invisible and 1 or 0
        end
    end
    inv.Text = invisible and "👻 Invisible [ON]" or "👻 Invisible [OFF]"
end)

-- Noclip
local noclip = false
local noclipBtn = baseBtn(vis,"🚪 Atravesar paredes [OFF]")
noclipBtn.Position = UDim2.new(0,20,0,70)
noclipBtn.MouseButton1Click:Connect(function()
    noclip = not noclip
    noclipBtn.Text = noclip and "🚪 Atravesar paredes [ON]" or "🚪 Atravesar paredes [OFF]"
end)
RunService.Stepped:Connect(function()
    if noclip then
        for _,v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") then
                v.CanCollide = false
            end
        end
    end
end)

-- Glow
local glow = false
local glowBtn = baseBtn(vis,"✨ Glow [OFF]")
glowBtn.Position = UDim2.new(0,20,0,120)
glowBtn.MouseButton1Click:Connect(function()
    glow = not glow
    for _,v in pairs(char:GetDescendants()) do
        if v:IsA("BasePart") then
            v.Material = glow and Enum.Material.Neon or Enum.Material.Plastic
        end
    end
    glowBtn.Text = glow and "✨ Glow [ON]" or "✨ Glow [OFF]"
end)

-- =======================
-- HABILIDADES
-- =======================
local hab = tabFrames["Habilidades"]

-- Lista jugadores y espectear
local playerListFrame = Instance.new("Frame",hab)
playerListFrame.Size = UDim2.new(0,480,0,300)
playerListFrame.Position = UDim2.new(0,20,0,150)
playerListFrame.BackgroundColor3 = Color3.fromRGB(25,25,25)
playerListFrame.Visible = false
local playerListLayout = Instance.new("UIListLayout",playerListFrame)
playerListLayout.Padding = UDim.new(0,6)
playerListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local closeList = Instance.new("TextButton",playerListFrame)
closeList.Size = UDim2.new(0,30,0,30)
closeList.Position = UDim2.new(1,-35,0,5)
closeList.Text = "X"
closeList.BackgroundColor3 = Color3.fromRGB(200,0,0)
closeList.TextColor3 = Color3.new(1,1,1)
closeList.Font = Enum.Font.GothamBold
closeList.TextSize = 18
closeList.MouseButton1Click:Connect(function()
    playerListFrame.Visible = false
end)

-- Espectear
local specBtn = baseBtn(hab,"👁️ Espectear")
specBtn.Position = UDim2.new(0,20,0,20)
local spectating = false
local spectatedPlayer = nil
specBtn.MouseButton1Click:Connect(function()
    playerListFrame.Visible = true
    for _,v in pairs(playerListFrame:GetChildren()) do
        if v:IsA("TextButton") and v~=closeList then v:Destroy() end
    end
    for _,p in pairs(Players:GetPlayers()) do
        if p ~= player then
            local b = Instance.new("TextButton",playerListFrame)
            b.Size = UDim2.new(1,0,0,38)
            b.Text = p.Name
            b.BackgroundColor3 = Color3.fromRGB(0,0,0)
            b.TextColor3 = Color3.fromRGB(255,105,180)
            b.Font = Enum.Font.GothamBold
            b.TextSize = 14
            b.MouseButton1Click:Connect(function()
                if p.Character and p.Character:FindFirstChild("Humanoid") then
                    cam.CameraSubject = p.Character.Humanoid
                    spectating = true
                    spectatedPlayer = p
                end
            end)
            b.Parent = playerListFrame
        end
    end
end)

local stopSpec = baseBtn(hab,"❌ Dejar de espectear")
stopSpec.Position = UDim2.new(0,20,0,70)
stopSpec.MouseButton1Click:Connect(function()
    if spectating then
        cam.CameraSubject = char:FindFirstChildOfClass("Humanoid")
        spectating = false
        spectatedPlayer = nil
    end
end)

-- Mini juego: Brincar rápido
local miniGameBtn = baseBtn(hab,"🎮 Brincar rápido")
miniGameBtn.Position = UDim2.new(0,20,0,120)
miniGameBtn.MouseButton1Click:Connect(function()
    for i=1,5 do
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
        task.wait(0.2)
    end
end)

-- =======================
-- TROLL
-- =======================
local troll = tabFrames["Troll"]

-- Giro loco
local spin = false
local spinBtn = baseBtn(troll,"🌀 Giro loco [OFF]")
spinBtn.Position = UDim2.new(0,20,0,20)
spinBtn.MouseButton1Click:Connect(function()
    spin = not spin
    spinBtn.Text = spin and "🌀 Giro loco [ON]" or "🌀 Giro loco [OFF]"
end)

-- Rebote loco
local bounce = false
local bounceBtn = baseBtn(troll,"🦘 Rebote loco [OFF]")
bounceBtn.Position = UDim2.new(0,20,0,70)
bounceBtn.MouseButton1Click:Connect(function()
    bounce = not bounce
    bounceBtn.Text = bounce and "🦘 Rebote loco [ON]" or "🦘 Rebote loco [OFF]"
end)

-- Cabeza gigante
local bigHead = false
local headBtn = baseBtn(troll,"🧠 Cabeza gigante [OFF]")
headBtn.Position = UDim2.new(0,20,0,120)
headBtn.MouseButton1Click:Connect(function()
    bigHead = not bigHead
    local h = char:FindFirstChild("Head")
    if h then
        h.Size = bigHead and Vector3.new(5,5,5) or Vector3.new(2,1,1)
    end
    headBtn.Text = bigHead and "🧠 Cabeza gigante [ON]" or "🧠 Cabeza gigante [OFF]"
end)

-- Cámara loca
local camCrazy = false
local camBtn = baseBtn(troll,"🎥 Cámara loca [OFF]")
camBtn.Position = UDim2.new(0,20,0,170)
camBtn.MouseButton1Click:Connect(function()
    camCrazy = not camCrazy
    camBtn.Text = camCrazy and "🎥 Cámara loca [ON]" or "🎥 Cámara loca [OFF]"
end)

-- Carrito loco (solo tuyo)
local cartCrazy = false
local cartBtn = baseBtn(troll,"🛒 Carrito loco [OFF]")
cartBtn.Position = UDim2.new(0,20,0,220)
cartBtn.MouseButton1Click:Connect(function()
    cartCrazy = not cartCrazy
    cartBtn.Text = cartCrazy and "🛒 Carrito loco [ON]" or "🛒 Carrito loco [OFF]"
end)

-- Loop Troll
RunService.RenderStepped:Connect(function()
    if spin then
        hrp.CFrame = hrp.CFrame * CFrame.Angles(0,math.rad(10),0)
    end
    if bounce then
        hrp.Velocity = Vector3.new(hrp.Velocity.X,math.sin(tick()*10)*5,hrp.Velocity.Z)
    end
    if camCrazy then
        cam.CFrame = cam.CFrame * CFrame.Angles(0,math.rad(math.sin(tick()*5)*15),0)
    end
    if cartCrazy then
        if not hrp:FindFirstChild("Cart") then
            local part = Instance.new("Part")
            part.Name = "Cart"
            part.Size = Vector3.new(4,1,2)
            part.Anchored = false
            part.CanCollide = true
            part.Position = hrp.Position + Vector3.new(0,0,3)
            part.Parent = workspace
        end
    end
end)
