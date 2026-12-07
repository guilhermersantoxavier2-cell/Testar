-- Interface gerada pelo Luau Interface Studio
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera

local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local localPlayer = Players.LocalPlayer

-- ============================================
-- CONFIGURAÇÕES DO AIMBOT
-- ============================================
local AimSettings = {
    Enabled = false,
    FovEnabled = false,
    FovSize = 150,
    Intensity = 0.5,
    TargetPart = "Head",
}

-- @block RidePLGui
local gui = Instance.new("ScreenGui")
gui.Name = "RidePLGui"
gui.Enabled = true
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.IgnoreGuiInset = true
gui.Parent = playerGui

-- @block MainPanel
local panel = Instance.new("Frame")
panel.Name = "MainPanel"
panel.Size = UDim2.new(0, 320, 0, 170)
panel.AnchorPoint = Vector2.new(0.5, 0.5) -- CORRIGIDO: ancora no centro
panel.Position = UDim2.new(0.5, 0, 0.5, 0) -- CORRIGIDO: centralizado na tela
panel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
panel.BackgroundTransparency = 0
panel.BorderSizePixel = 0
panel.Visible = true
panel.Rotation = 0
panel.ZIndex = 1
panel.ClipsDescendants = true
panel.Parent = gui

-- @block UIStroke
local panelStroke = Instance.new("UIStroke")
panelStroke.Name = "UIStroke"
panelStroke.Color = Color3.fromRGB(255, 0, 0)
panelStroke.Thickness = 1.5
panelStroke.Transparency = 0
panelStroke.Enabled = true
panelStroke.Parent = panel

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 6)
panelCorner.Parent = panel

-- ============================================
-- FOV CIRCLE
-- ============================================
local fovCircle = Instance.new("Frame")
fovCircle.Name = "FovCircle"
fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
fovCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
fovCircle.Size = UDim2.new(0, AimSettings.FovSize * 2, 0, AimSettings.FovSize * 2)
fovCircle.BackgroundTransparency = 1
fovCircle.BorderSizePixel = 0
fovCircle.Visible = false
fovCircle.ZIndex = 999
fovCircle.Parent = gui

local fovCorner = Instance.new("UICorner")
fovCorner.CornerRadius = UDim.new(1, 0)
fovCorner.Parent = fovCircle

local fovStroke = Instance.new("UIStroke")
fovStroke.Color = Color3.fromRGB(255, 0, 0)
fovStroke.Thickness = 1.5
fovStroke.Transparency = 0.3
fovStroke.Parent = fovCircle

-- @block Abas (Menu da Esquerda)
local ui217 = Instance.new("Frame")
ui217.Name = "AbasCopy"
ui217.Size = UDim2.new(0, 110, 0, 120)
ui217.Position = UDim2.new(0, 10, 0, 40)
ui217.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
ui217.BackgroundTransparency = 0
ui217.BorderSizePixel = 0
ui217.Visible = true
ui217.ZIndex = 1
ui217.ClipsDescendants = true
ui217.Parent = panel

local ui218 = Instance.new("UIStroke")
ui218.Name = "UIStroke"
ui218.Color = Color3.fromRGB(255, 0, 0)
ui218.Thickness = 1.5
ui218.Transparency = 0
ui218.Enabled = true
ui218.Parent = ui217

local abasCorner = Instance.new("UICorner")
abasCorner.CornerRadius = UDim.new(0, 4)
abasCorner.Parent = ui217

-- @block TextButton_220 (Botão PVP)
local ui220 = Instance.new("TextButton")
ui220.Name = "TextButton_220"
ui220.Size = UDim2.new(0, 90, 0, 28)
ui220.Position = UDim2.new(0, 10, 0, 10)
ui220.BackgroundColor3 = Color3.fromRGB(49, 56, 76)
ui220.BackgroundTransparency = 0
ui220.BorderSizePixel = 0
ui220.Visible = true
ui220.ZIndex = 1
ui220.Text = "PVP"
ui220.Font = Enum.Font.Arcade
ui220.TextColor3 = Color3.fromRGB(255, 255, 255)
ui220.TextSize = 16
ui220.TextXAlignment = Enum.TextXAlignment.Center
ui220.AutoButtonColor = false
ui220.Parent = ui217

local ui220Corner = Instance.new("UICorner")
ui220Corner.CornerRadius = UDim.new(0, 4)
ui220Corner.Parent = ui220

local ui221 = Instance.new("Frame")
ui221.Name = "Frame_221"
ui221.Size = UDim2.new(1, 0, 0, 2)
ui221.Position = UDim2.new(0, 0, 0, 0)
ui221.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
ui221.BorderSizePixel = 0
ui221.ZIndex = 2
ui221.Parent = ui220

local ui224 = Instance.new("ImageLabel")
ui224.Name = "ImageLabel_224"
ui224.Size = UDim2.new(0, 24, 0, 24)
ui224.Position = UDim2.new(0, 4, 0.5, 0)
ui224.AnchorPoint = Vector2.new(0, 0.5)
ui224.BackgroundTransparency = 1
ui224.ZIndex = 2
ui224.Image = "rbxthumb://type=Asset&id=99778456558475&w=150&h=150"
ui224.ScaleType = Enum.ScaleType.Fit
ui224.Parent = ui220

-- @block Abas (Menu da Direita)
local ui179 = Instance.new("Frame")
ui179.Name = "Abas"
ui179.Size = UDim2.new(0, 175, 0, 120)
ui179.Position = UDim2.new(0, 135, 0, 40)
ui179.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
ui179.BackgroundTransparency = 0
ui179.BorderSizePixel = 0
ui179.Visible = true
ui179.ZIndex = 1
ui179.ClipsDescendants = true
ui179.Parent = panel

local ui180 = Instance.new("UIStroke")
ui180.Name = "UIStroke"
ui180.Color = Color3.fromRGB(255, 0, 0)
ui180.Thickness = 1.5
ui180.Transparency = 0
ui180.Enabled = true
ui180.Parent = ui179

local ui179Corner = Instance.new("UICorner")
ui179Corner.CornerRadius = UDim.new(0, 4)
ui179Corner.Parent = ui179

-- @block TextLabel_183 (Título HowHub)
local ui183 = Instance.new("TextLabel")
ui183.Name = "TextLabel_183"
ui183.Size = UDim2.new(0, 100, 0, 20)
ui183.Position = UDim2.new(0, 10, 0, 6)
ui183.BackgroundTransparency = 1
ui183.ZIndex = 2
ui183.Text = "HowHub"
ui183.Font = Enum.Font.Arcade
ui183.TextColor3 = Color3.fromRGB(255, 255, 255)
ui183.TextSize = 18
ui183.TextXAlignment = Enum.TextXAlignment.Left
ui183.Parent = panel

-- ============================================
-- SCROLLING FRAME PARA CONTEÚDO PVP
-- ============================================
local pvpScroll = Instance.new("ScrollingFrame")
pvpScroll.Name = "PVPScroll"
pvpScroll.Size = UDim2.new(1, -4, 1, -4)
pvpScroll.Position = UDim2.new(0, 2, 0, 2)
pvpScroll.BackgroundTransparency = 1
pvpScroll.BorderSizePixel = 0
pvpScroll.ScrollBarThickness = 3
pvpScroll.ScrollBarImageColor3 = Color3.fromRGB(255, 30, 30)
pvpScroll.CanvasSize = UDim2.new(0, 0, 0, 220) -- espaço suficiente para o conteúdo
pvpScroll.ScrollBarImageTransparency = 0.2
pvpScroll.Visible = false
pvpScroll.ZIndex = 2
pvpScroll.Parent = ui179

-- Container para o conteúdo dentro do scroll
local pvpContent = Instance.new("Frame")
pvpContent.Name = "PVPContent"
pvpContent.Size = UDim2.new(1, 0, 0, 220)
pvpContent.Position = UDim2.new(0, 0, 0, 0)
pvpContent.BackgroundTransparency = 1
pvpContent.ZIndex = 2
pvpContent.Parent = pvpScroll

-- ---------- FOCUS ----------
local focusLabel = Instance.new("TextLabel")
focusLabel.Name = "FocusLabel"
focusLabel.Size = UDim2.new(0, 60, 0, 20)
focusLabel.Position = UDim2.new(0, 5, 0, 5)
focusLabel.BackgroundTransparency = 1
focusLabel.Text = "Focus"
focusLabel.Font = Enum.Font.Arcade
focusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
focusLabel.TextSize = 14
focusLabel.TextXAlignment = Enum.TextXAlignment.Left
focusLabel.ZIndex = 3
focusLabel.Parent = pvpContent

local toggleContainer = Instance.new("Frame")
toggleContainer.Name = "ToggleContainer"
toggleContainer.Size = UDim2.new(0, 44, 0, 20)
toggleContainer.Position = UDim2.new(1, -49, 0, 5)
toggleContainer.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
toggleContainer.BorderSizePixel = 0
toggleContainer.ZIndex = 3
toggleContainer.Parent = pvpContent

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(1, 0)
toggleCorner.Parent = toggleContainer

local toggleStroke = Instance.new("UIStroke")
toggleStroke.Color = Color3.fromRGB(255, 0, 0)
toggleStroke.Thickness = 1.5
toggleStroke.Transparency = 0.5
toggleStroke.Parent = toggleContainer

local toggleKnob = Instance.new("Frame")
toggleKnob.Name = "Knob"
toggleKnob.Size = UDim2.new(0, 16, 0, 16)
toggleKnob.Position = UDim2.new(0, 2, 0.5, 0)
toggleKnob.AnchorPoint = Vector2.new(0, 0.5)
toggleKnob.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
toggleKnob.BorderSizePixel = 0
toggleKnob.ZIndex = 4
toggleKnob.Parent = toggleContainer

local knobCorner = Instance.new("UICorner")
knobCorner.CornerRadius = UDim.new(1, 0)
knobCorner.Parent = toggleKnob

local toggleButton = Instance.new("TextButton")
toggleButton.Name = "ToggleButton"
toggleButton.Size = UDim2.new(1, 0, 1, 0)
toggleButton.BackgroundTransparency = 1
toggleButton.Text = ""
toggleButton.ZIndex = 5
toggleButton.Parent = toggleContainer

local focusEnabled = false

local function updateFocusToggle()
    local targetPos, targetColor
    if focusEnabled then
        targetPos = UDim2.new(1, -18, 0.5, 0)
        targetColor = Color3.fromRGB(255, 30, 30)
        toggleStroke.Transparency = 0
    else
        targetPos = UDim2.new(0, 2, 0.5, 0)
        targetColor = Color3.fromRGB(200, 200, 200)
        toggleStroke.Transparency = 0.5
    end
    TweenService:Create(toggleKnob, TweenInfo.new(0.2, Enum.EasingStyle.Quad), { Position = targetPos, BackgroundColor3 = targetColor }):Play()
    TweenService:Create(toggleContainer, TweenInfo.new(0.2), { BackgroundColor3 = focusEnabled and Color3.fromRGB(60, 20, 20) or Color3.fromRGB(45, 45, 45) }):Play()
    AimSettings.Enabled = focusEnabled
end

toggleButton.MouseButton1Click:Connect(function()
    focusEnabled = not focusEnabled
    updateFocusToggle()
end)

-- ---------- FOV ----------
local fovLabel = Instance.new("TextLabel")
fovLabel.Name = "FovLabel"
fovLabel.Size = UDim2.new(0, 60, 0, 20)
fovLabel.Position = UDim2.new(0, 5, 0, 35)
fovLabel.BackgroundTransparency = 1
fovLabel.Text = "Fov"
fovLabel.Font = Enum.Font.Arcade
fovLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
fovLabel.TextSize = 14
fovLabel.TextXAlignment = Enum.TextXAlignment.Left
fovLabel.ZIndex = 3
fovLabel.Parent = pvpContent

local fovToggleContainer = Instance.new("Frame")
fovToggleContainer.Name = "FovToggleContainer"
fovToggleContainer.Size = UDim2.new(0, 44, 0, 20)
fovToggleContainer.Position = UDim2.new(1, -49, 0, 35)
fovToggleContainer.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
fovToggleContainer.BorderSizePixel = 0
fovToggleContainer.ZIndex = 3
fovToggleContainer.Parent = pvpContent

local fovToggleCorner = Instance.new("UICorner")
fovToggleCorner.CornerRadius = UDim.new(1, 0)
fovToggleCorner.Parent = fovToggleContainer

local fovToggleStroke = Instance.new("UIStroke")
fovToggleStroke.Color = Color3.fromRGB(255, 0, 0)
fovToggleStroke.Thickness = 1.5
fovToggleStroke.Transparency = 0.5
fovToggleStroke.Parent = fovToggleContainer

local fovToggleKnob = Instance.new("Frame")
fovToggleKnob.Name = "Knob"
fovToggleKnob.Size = UDim2.new(0, 16, 0, 16)
fovToggleKnob.Position = UDim2.new(0, 2, 0.5, 0)
fovToggleKnob.AnchorPoint = Vector2.new(0, 0.5)
fovToggleKnob.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
fovToggleKnob.BorderSizePixel = 0
fovToggleKnob.ZIndex = 4
fovToggleKnob.Parent = fovToggleContainer

local fovKnobCorner = Instance.new("UICorner")
fovKnobCorner.CornerRadius = UDim.new(1, 0)
fovKnobCorner.Parent = fovToggleKnob

local fovToggleButton = Instance.new("TextButton")
fovToggleButton.Name = "ToggleButton"
fovToggleButton.Size = UDim2.new(1, 0, 1, 0)
fovToggleButton.BackgroundTransparency = 1
fovToggleButton.Text = ""
fovToggleButton.ZIndex = 5
fovToggleButton.Parent = fovToggleContainer

local fovEnabled = false

-- Slider do FOV (criado ANTES da função que o mostra)
local fovSliderFrame = Instance.new("Frame")
fovSliderFrame.Name = "FovSliderFrame"
fovSliderFrame.Size = UDim2.new(0, 155, 0, 32)
fovSliderFrame.Position = UDim2.new(0, 5, 0, 62)
fovSliderFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
fovSliderFrame.BorderSizePixel = 0
fovSliderFrame.Visible = false
fovSliderFrame.ZIndex = 3
fovSliderFrame.Parent = pvpContent

local sliderCorner = Instance.new("UICorner")
sliderCorner.CornerRadius = UDim.new(0, 4)
sliderCorner.Parent = fovSliderFrame

local sliderStroke = Instance.new("UIStroke")
sliderStroke.Color = Color3.fromRGB(255, 0, 0)
sliderStroke.Thickness = 1
sliderStroke.Transparency = 0.4
sliderStroke.Parent = fovSliderFrame

local fovValueLabel = Instance.new("TextLabel")
fovValueLabel.Name = "ValueLabel"
fovValueLabel.Size = UDim2.new(0, 40, 0, 14)
fovValueLabel.Position = UDim2.new(1, -45, 0, 2)
fovValueLabel.BackgroundTransparency = 1
fovValueLabel.Text = tostring(AimSettings.FovSize)
fovValueLabel.Font = Enum.Font.Arcade
fovValueLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
fovValueLabel.TextSize = 12
fovValueLabel.TextXAlignment = Enum.TextXAlignment.Right
fovValueLabel.ZIndex = 4
fovValueLabel.Parent = fovSliderFrame

local sliderBar = Instance.new("Frame")
sliderBar.Name = "Bar"
sliderBar.Size = UDim2.new(0, 145, 0, 6)
sliderBar.Position = UDim2.new(0, 5, 1, -14)
sliderBar.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
sliderBar.BorderSizePixel = 0
sliderBar.ZIndex = 3
sliderBar.Parent = fovSliderFrame

local sliderBarCorner = Instance.new("UICorner")
sliderBarCorner.CornerRadius = UDim.new(1, 0)
sliderBarCorner.Parent = sliderBar

local sliderFill = Instance.new("Frame")
sliderFill.Name = "Fill"
sliderFill.Size = UDim2.new((AimSettings.FovSize - 50) / 450, 0, 1, 0)
sliderFill.Position = UDim2.new(0, 0, 0, 0)
sliderFill.BackgroundColor3 = Color3.fromRGB(255, 30, 30)
sliderFill.BorderSizePixel = 0
sliderFill.ZIndex = 4
sliderFill.Parent = sliderBar

local sliderFillCorner = Instance.new("UICorner")
sliderFillCorner.CornerRadius = UDim.new(1, 0)
sliderFillCorner.Parent = sliderFill

local sliderKnob = Instance.new("Frame")
sliderKnob.Name = "Knob"
sliderKnob.Size = UDim2.new(0, 12, 0, 12)
sliderKnob.Position = UDim2.new((AimSettings.FovSize - 50) / 450, 0, 0.5, 0)
sliderKnob.AnchorPoint = Vector2.new(0.5, 0.5)
sliderKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sliderKnob.BorderSizePixel = 0
sliderKnob.ZIndex = 5
sliderKnob.Parent = sliderBar

local sliderKnobCorner = Instance.new("UICorner")
sliderKnobCorner.CornerRadius = UDim.new(1, 0)
sliderKnobCorner.Parent = sliderKnob

local sliderKnobStroke = Instance.new("UIStroke")
sliderKnobStroke.Color = Color3.fromRGB(255, 0, 0)
sliderKnobStroke.Thickness = 1.5
sliderKnobStroke.Parent = sliderKnob

local FOV_MIN, FOV_MAX = 50, 500
local draggingSlider = false

local function updateSliderFromInput(inputX)
    local barAbsPos = sliderBar.AbsolutePosition.X
    local barWidth = sliderBar.AbsoluteSize.X
    if barWidth <= 0 then return end
    local relativeX = math.clamp((inputX - barAbsPos) / barWidth, 0, 1)
    local value = math.floor(FOV_MIN + relativeX * (FOV_MAX - FOV_MIN))
    AimSettings.FovSize = value
    fovValueLabel.Text = tostring(value)
    sliderFill.Size = UDim2.new(relativeX, 0, 1, 0)
    sliderKnob.Position = UDim2.new(relativeX, 0, 0.5, 0)
    fovCircle.Size = UDim2.new(0, value * 2, 0, value * 2)
end

-- CORRIGIDO: input em qualquer parte do frame do slider (não só na barra fina)
fovSliderFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingSlider = true
        updateSliderFromInput(input.Position.X)
    end
end)

-- CORRIGIDO: input global captura o arrasto mesmo se o mouse sair do slider
UserInputService.InputChanged:Connect(function(input)
    if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        updateSliderFromInput(input.Position.X)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingSlider = false
    end
end)

-- Função que atualiza o toggle do FOV (agora o slider já existe)
local function updateFovToggle()
    local targetPos, targetColor
    if fovEnabled then
        targetPos = UDim2.new(1, -18, 0.5, 0)
        targetColor = Color3.fromRGB(255, 30, 30)
        fovToggleStroke.Transparency = 0
    else
        targetPos = UDim2.new(0, 2, 0.5, 0)
        targetColor = Color3.fromRGB(200, 200, 200)
        fovToggleStroke.Transparency = 0.5
    end
    TweenService:Create(fovToggleKnob, TweenInfo.new(0.2, Enum.EasingStyle.Quad), { Position = targetPos, BackgroundColor3 = targetColor }):Play()
    TweenService:Create(fovToggleContainer, TweenInfo.new(0.2), { BackgroundColor3 = fovEnabled and Color3.fromRGB(60, 20, 20) or Color3.fromRGB(45, 45, 45) }):Play()
    AimSettings.FovEnabled = fovEnabled
    fovSliderFrame.Visible = fovEnabled
    fovCircle.Visible = fovEnabled
end

fovToggleButton.MouseButton1Click:Connect(function()
    fovEnabled = not fovEnabled
    updateFovToggle()
end)

-- ---------- INTENSITY ----------
local intensityLabel = Instance.new("TextLabel")
intensityLabel.Name = "IntensityLabel"
intensityLabel.Size = UDim2.new(0, 80, 0, 14)
intensityLabel.Position = UDim2.new(0, 5, 0, 102)
intensityLabel.BackgroundTransparency = 1
intensityLabel.Text = "Intensity"
intensityLabel.Font = Enum.Font.Arcade
intensityLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
intensityLabel.TextSize = 12
intensityLabel.TextXAlignment = Enum.TextXAlignment.Left
intensityLabel.ZIndex = 3
intensityLabel.Parent = pvpContent

local intensityValueLabel = Instance.new("TextLabel")
intensityValueLabel.Name = "ValueLabel"
intensityValueLabel.Size = UDim2.new(0, 40, 0, 14)
intensityValueLabel.Position = UDim2.new(1, -45, 0, 102)
intensityValueLabel.BackgroundTransparency = 1
intensityValueLabel.Text = string.format("%.0f%%", AimSettings.Intensity * 100)
intensityValueLabel.Font = Enum.Font.Arcade
intensityValueLabel.TextColor3 = Color3.fromRGB(255, 30, 30)
intensityValueLabel.TextSize = 12
intensityValueLabel.TextXAlignment = Enum.TextXAlignment.Right
intensityValueLabel.ZIndex = 3
intensityValueLabel.Parent = pvpContent

local intensityBar = Instance.new("Frame")
intensityBar.Name = "IntensityBar"
intensityBar.Size = UDim2.new(0, 145, 0, 6)
intensityBar.Position = UDim2.new(0, 5, 0, 118)
intensityBar.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
intensityBar.BorderSizePixel = 0
intensityBar.ZIndex = 3
intensityBar.Parent = pvpContent

local intensityBarCorner = Instance.new("UICorner")
intensityBarCorner.CornerRadius = UDim.new(1, 0)
intensityBarCorner.Parent = intensityBar

local intensityFill = Instance.new("Frame")
intensityFill.Name = "Fill"
intensityFill.Size = UDim2.new(AimSettings.Intensity, 0, 1, 0)
intensityFill.BackgroundColor3 = Color3.fromRGB(255, 30, 30)
intensityFill.BorderSizePixel = 0
intensityFill.ZIndex = 4
intensityFill.Parent = intensityBar

local intensityFillCorner = Instance.new("UICorner")
intensityFillCorner.CornerRadius = UDim.new(1, 0)
intensityFillCorner.Parent = intensityFill

local intensityKnob = Instance.new("Frame")
intensityKnob.Name = "Knob"
intensityKnob.Size = UDim2.new(0, 12, 0, 12)
intensityKnob.Position = UDim2.new(AimSettings.Intensity, 0, 0.5, 0)
intensityKnob.AnchorPoint = Vector2.new(0.5, 0.5)
intensityKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
intensityKnob.BorderSizePixel = 0
intensityKnob.ZIndex = 5
intensityKnob.Parent = intensityBar

local intensityKnobCorner = Instance.new("UICorner")
intensityKnobCorner.CornerRadius = UDim.new(1, 0)
intensityKnobCorner.Parent = intensityKnob

local intensityKnobStroke = Instance.new("UIStroke")
intensityKnobStroke.Color = Color3.fromRGB(255, 0, 0)
intensityKnobStroke.Thickness = 1.5
intensityKnobStroke.Parent = intensityKnob

local draggingIntensity = false

local function updateIntensityFromInput(inputX)
    local barAbsPos = intensityBar.AbsolutePosition.X
    local barWidth = intensityBar.AbsoluteSize.X
    if barWidth <= 0 then return end
    local relativeX = math.clamp((inputX - barAbsPos) / barWidth, 0, 1)
    AimSettings.Intensity = relativeX
    intensityValueLabel.Text = string.format("%.0f%%", relativeX * 100)
    intensityFill.Size = UDim2.new(relativeX, 0, 1, 0)
    intensityKnob.Position = UDim2.new(relativeX, 0, 0.5, 0)
end

-- CORRIGIDO: clique em qualquer parte do "frame" da barra (área maior de clique)
local intensityClickArea = Instance.new("TextButton")
intensityClickArea.Name = "ClickArea"
intensityClickArea.Size = UDim2.new(1, 0, 0, 14)
intensityClickArea.Position = UDim2.new(0, 0, 0.5, 0)
intensityClickArea.AnchorPoint = Vector2.new(0, 0.5)
intensityClickArea.BackgroundTransparency = 1
intensityClickArea.Text = ""
intensityClickArea.ZIndex = 6
intensityClickArea.Parent = intensityBar

intensityClickArea.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingIntensity = true
        updateIntensityFromInput(input.Position.X)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if draggingIntensity and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        updateIntensityFromInput(input.Position.X)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingIntensity = false
    end
end)

-- ---------- Troca de aba ----------
local pvpTabActive = false

local function setPvpTab(active)
    pvpTabActive = active
    pvpScroll.Visible = active
    if active then
        TweenService:Create(ui220, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(180, 30, 30) }):Play()
    else
        TweenService:Create(ui220, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(49, 56, 76) }):Play()
    end
end

ui220.MouseButton1Click:Connect(function()
    setPvpTab(not pvpTabActive)
end)

-- ============================================
-- BOTÕES DE FECHAR E MINIMIZAR
-- ============================================
local function createWindowButton(name, text, color, positionX)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Size = UDim2.new(0, 20, 0, 20)
    btn.Position = UDim2.new(1, positionX, 0, 6)
    btn.AnchorPoint = Vector2.new(1, 0)
    btn.BackgroundColor3 = color
    btn.BorderSizePixel = 0
    btn.Text = text
    btn.Font = Enum.Font.Arcade
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 12
    btn.ZIndex = 5
    btn.AutoButtonColor = false
    btn.Parent = panel

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(255, 0, 0)
    stroke.Thickness = 1
    stroke.Parent = btn

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 3)
    corner.Parent = btn

    return btn
end

local closeButton = createWindowButton("CloseButton", "X", Color3.fromRGB(180, 30, 30), -8)
local minimizeButton = createWindowButton("MinimizeButton", "-", Color3.fromRGB(200, 140, 20), -32)

-- ============================================
-- ESTADO E ANIMAÇÕES
-- ============================================
local isMinimized = false
local originalPanelSize = panel.Size
local minimizedPanelSize = UDim2.new(0, 160, 0, 32)

local function minimizePanel()
    if isMinimized then return end
    isMinimized = true
    ui217.Visible = false
    ui179.Visible = false
    TweenService:Create(panel, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = minimizedPanelSize
    }):Play()
    TweenService:Create(ui183, TweenInfo.new(0.3), { TextSize = 14 }):Play()
end

local function restorePanel()
    if not isMinimized then return end
    isMinimized = false
    ui217.Visible = true
    ui179.Visible = true
    TweenService:Create(panel, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = originalPanelSize
    }):Play()
    TweenService:Create(ui183, TweenInfo.new(0.3), { TextSize = 18 }):Play()
end

local function closeGui()
    local tween = TweenService:Create(panel, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1
    })
    local strokeTween = TweenService:Create(panelStroke, TweenInfo.new(0.2), { Transparency = 1 })
    tween:Play()
    strokeTween:Play()
    tween.Completed:Wait()
    gui:Destroy()
end

closeButton.MouseButton1Click:Connect(closeGui)
minimizeButton.MouseButton1Click:Connect(function()
    if isMinimized then restorePanel() else minimizePanel() end
end)

-- ============================================
-- SISTEMA DE DRAG (CORRIGIDO)
-- Só inicia o drag quando o clique é no fundo do painel
-- ou no título (não em botões, sliders, toggles, etc.)
-- ============================================
local dragging = false
local dragInput, dragStart, startPos

-- Lista de elementos que NÃO devem iniciar o drag
local noDrag = {
    [ui220] = true,
    [toggleButton] = true,
    [fovToggleButton] = true,
    [fovSliderFrame] = true,
    [intensityClickArea] = true,
    [intensityBar] = true,
    [closeButton] = true,
    [minimizeButton] = true,
}

local function canDragFrom(target)
    local current = target
    while current and current ~= panel do
        if noDrag[current] then return false end
        current = current.Parent
    end
    return true
end

-- Usamos uma área invisível de "cabeçalho" para arrastar (mais seguro)
local dragHeader = Instance.new("TextButton")
dragHeader.Name = "DragHeader"
dragHeader.Size = UDim2.new(1, 0, 0, 30)
dragHeader.Position = UDim2.new(0, 0, 0, 0)
dragHeader.BackgroundTransparency = 1
dragHeader.Text = ""
dragHeader.ZIndex = 0
dragHeader.AutoButtonColor = false
dragHeader.Parent = panel

dragHeader.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = panel.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

dragHeader.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        panel.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- ============================================
-- ANIMAÇÃO DE ABERTURA
-- ============================================
local startSizeOriginal = panel.Size

panel.Size = UDim2.new(0, 0, 0, 0)
panel.BackgroundTransparency = 1
panelStroke.Transparency = 1
ui183.TextTransparency = 1

task.wait(0.1)

local openTween = TweenService:Create(panel, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = startSizeOriginal,
    BackgroundTransparency = 0
})
local openStroke = TweenService:Create(panelStroke, TweenInfo.new(0.4), { Transparency = 0 })
local openText = TweenService:Create(ui183, TweenInfo.new(0.3), { TextTransparency = 0 })
openTween:Play()
openStroke:Play()
openText:Play()

-- ============================================
-- EFEITO HOVER NO BOTÃO PVP
-- ============================================
ui220.MouseEnter:Connect(function()
    if not pvpTabActive then
        TweenService:Create(ui220, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(255, 0, 0) }):Play()
    end
end)

ui220.MouseLeave:Connect(function()
    if not pvpTabActive then
        TweenService:Create(ui220, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(49, 56, 76) }):Play()
    end
end)

-- ============================================
-- SISTEMA DE AIMBOT
-- ============================================
RunService.RenderStepped:Connect(function()
    if AimSettings.FovEnabled then
        fovCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
    end
end)

local function getBestTarget()
    local bestTarget = nil
    local shortestDist = math.huge
    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= localPlayer and player.Character then
            local character = player.Character
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            local head = character:FindFirstChild(AimSettings.TargetPart)
            local rootPart = character:FindFirstChild("HumanoidRootPart")

            if humanoid and humanoid.Health > 0 and head and rootPart then
                local sameTeam = false
                if localPlayer.Team and player.Team then
                    sameTeam = (localPlayer.Team == player.Team)
                end

                if not sameTeam then
                    local screenPoint, onScreen = Camera:WorldToViewportPoint(head.Position)
                    if onScreen then
                        local screenPos = Vector2.new(screenPoint.X, screenPoint.Y)
                        local distToCenter = (screenPos - screenCenter).Magnitude
                        local withinFov = true
                        if AimSettings.FovEnabled then
                            withinFov = distToCenter <= AimSettings.FovSize
                        end
                        if withinFov and distToCenter < shortestDist then
                            shortestDist = distToCenter
                            bestTarget = head
                        end
                    end
                end
            end
        end
    end
    return bestTarget
end

RunService.RenderStepped:Connect(function(deltaTime)
    if not AimSettings.Enabled then return end
    if not Camera then Camera = Workspace.CurrentCamera end
    if not Camera then return end

    local target = getBestTarget()
    if not target then return end

    local targetPos = target.Position
    local currentCFrame = Camera.CFrame
    local targetCFrame = CFrame.lookAt(currentCFrame.Position, targetPos)
    local intensity = AimSettings.Intensity
    local lerpSpeed = intensity * 15
    local alpha = math.clamp(deltaTime * lerpSpeed, 0, 1)
    local newCFrame = currentCFrame:Lerp(targetCFrame, alpha)

    if intensity > 0.85 then
        Camera.CFrame = newCFrame
    else
        local rotDiff = (targetCFrame.LookVector - currentCFrame.LookVector) * intensity
        local newLook = (currentCFrame.LookVector + rotDiff).Unit
        Camera.CFrame = CFrame.lookAt(currentCFrame.Position, currentCFrame.Position + newLook)
    end
end)

print("HowHub carregado! Focus/Fov/Intensity prontos.")