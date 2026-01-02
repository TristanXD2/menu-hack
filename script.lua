local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xntrhacks/Elements/master/.lua"))()
local VentanaPrincipal = Library:CreateWindow("Menú de explotación")

local SeccionNoClip = VentanaPrincipal:CreateSection("No-Clip")
local SeccionTrampaCaminar = VentanaPrincipal:CreateSection("Trampa de caminar")
local SeccionModVelocidad = VentanaPrincipal:CreateSection("Modificador de velocidad")
local SeccionTrampaSalto = VentanaPrincipal:CreateSection("Trampa de salto")

local player = game.Players.LocalPlayer
local humanoid = player.Character.Humanoid

local NoClip = SeccionNoClip:CreateToggle("Activar no-clip", false, function(state)
    if state then
        humanoid.FloorMaterial = "Neón"
    else
        humanoid.FloorMaterial = "Hierba"
    end
end)

local TrampaCaminar = SeccionTrampaCaminar:CreateToggle("Activar trampa de caminar", false, function(state)
    if state then
        humanoid.WalkSpeed = Velocidad.Value
    else
        humanoid.WalkSpeed = 16
    end
end)

local ModVelocidad = SeccionModVelocidad:CreateToggle("Activar modificador de velocidad", false, function(state)
    if state then
        humanoid.WalkSpeed = Velocidad.Value
    else
        humanoid.WalkSpeed = 16
    end
end)
local Velocidad = SeccionModVelocidad:CreateSlider("Velocidad", 1, 10, 2)

local TrampaSalto = SeccionTrampaSalto:CreateToggle("Activar trampa de salto", false, function(state)
    if state then
        local jumpPower = AlturaSalto.Value
        player.Character:WaitForChild("LowerTorso"):WaitForChild("Rice":WaitForChild("Torso"):WaitForChild("Part"):WaitForChild("TouchedConnection"):FireServer(Target.Gravity))
    end
end)
local AlturaSalto = SeccionTrampaSalto:CreateSlider("Altura de salto", 10, 50, 20)

NoClip:On("Enabled", function()
    humanoid.FloorMaterial = "Neón"
end)
NoClip:On("Disabled", function()
    humanoid.FloorMaterial = "Hierba"
end)

TrampaCaminar:On("Enabled", function()
    humanoid.WalkSpeed = Velocidad.Value
end)
TrampaCaminar:On("Disabled", function()
    humanoid.WalkSpeed = 16
end)

ModVelocidad:On("Enabled", function()
    humanoid.WalkSpeed = Velocidad.Value
end)
ModVelocidad:On("Disabled", function()
    humanoid.WalkSpeed = 16
end)

TrampaSalto:On("Enabled", function()
    local jumpPower = AlturaSalto.Value
    player.Character:WaitForChild("LowerTorso"):WaitForChild("Rice":WaitForChild("Torso"):WaitForChild("Part"):WaitForChild("TouchedConnection"):FireServer(Target.Gravity))
end)
TrampaSalto:On("Disabled", function()
    -- sin acción
end)

SeccionNoClip:AddTools("Tutorial", "https://www.youtube.com/watch?v=dQw4w9WgXcQ")

Library:SelectSection(SeccionNoClip)
