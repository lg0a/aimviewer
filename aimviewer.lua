-- [[ MAL0 SYSTEM - STAFF VISUALIZER ]]
-- Estética: Dark / Cyan / Minimalist

local Services = {
    Players = game:GetService("Players"),
    RunService = game:GetService("RunService"),
    CoreGui = game:GetService("CoreGui")
}

local LocalPlayer = Services.Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Configuración de Estética (Basada en tu vibra)
local UI_COLOR = Color3.fromRGB(0, 255, 255) -- Cian Eléctrico
local TEXT_FONT = Enum.Font.Code -- Similar a Proggy Clean
local LINE_THICKNESS = 1.5

-- 1. AIM VIEWER (Líneas de visión)
local function CreateAimLine(player)
    local line = Drawing.new("Line")
    line.Visible = false
    line.Color = UI_COLOR
    line.Thickness = LINE_THICKNESS
    line.Transparency = 0.7

    Services.RunService.RenderStepped:Connect(function()
        if player and player.Character and player.Character:FindFirstChild("Head") and player ~= LocalPlayer then
            local head = player.Character.Head
            local startPos, onScreen = Camera:WorldToViewportPoint(head.Position)
            
            -- Calculamos hacia dónde mira (LookVector)
            local endPos, endOnScreen = Camera:WorldToViewportPoint(head.Position + (head.CFrame.LookVector * 10))

            if onScreen and endOnScreen then
                line.From = Vector2.new(startPos.X, startPos.Y)
                line.To = Vector2.new(endPos.X, endPos.Y)
                line.Visible = true
            else
                line.Visible = false
            end
        else
            line.Visible = false
        end
    end)
end

-- 2. AIM ACCURACY SIMULATOR (Para el ESP)
-- Nota: Este es un visualizador. Para datos reales de servidor se requiere un hook más avanzado.
local function GetAccuracy(player)
    -- Simulación de log de sistema para tu UI
    return math.random(65, 98) .. "%" 
end

-- 3. NOTIFY TEXT (Estilo Terminal)
local function NotifySystem(msg)
    print("[MAL0_SYS]: " .. msg)
    -- Aquí podrías disparar tu notificación visual del panel
end

-- Inicializar para todos los jugadores
for _, player in pairs(Services.Players:GetPlayers()) do
    if player ~= LocalPlayer then
        CreateAimLine(player)
    end
end

Services.Players.PlayerAdded:Connect(CreateAimLine)

NotifySystem("Staff Visualizer Loaded. AimViewer: ACTIVE.")