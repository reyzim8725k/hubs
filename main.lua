local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

-- Configurações
local KEY_LINK = "https://4br.me/DAjvjldra"
local VALID_KEY = "KEY-432967"
local MAIN_SCRIPT_URL = "https://xenith-auth.online/v1/loader/5b193fc732db5c93"

local COLORS = {
	Background = Color3.fromRGB(9, 5, 15),
	Card = Color3.fromRGB(25, 13, 36),
	CardHighlight = Color3.fromRGB(47, 23, 57),
	Input = Color3.fromRGB(35, 18, 44),
	Purple = Color3.fromRGB(186, 76, 218),
	PurpleDark = Color3.fromRGB(145, 48, 174),
	Cyan = Color3.fromRGB(239, 112, 183),
	White = Color3.fromRGB(250, 250, 255),
	Muted = Color3.fromRGB(177, 169, 207),
	Success = Color3.fromRGB(74, 222, 128),
	Warning = Color3.fromRGB(250, 204, 21),
	Error = Color3.fromRGB(248, 113, 113),
}

local function runMainScript()
	local ok, src = pcall(function()
		return game:HttpGet(MAIN_SCRIPT_URL)
	end)
	if ok and type(src) == "string" and #src > 0 then
		local fn, err = loadstring(src)
		if fn then
			task.spawn(function()
				local executed, runtimeError = xpcall(fn, debug.traceback)
				if not executed then
					warn("Erro ao executar o loader remoto:\n" .. tostring(runtimeError))
				end
			end)
		else
			warn("Erro ao compilar o loader remoto: " .. tostring(err))
		end
	else
		warn("Falha ao baixar o loader remoto: " .. tostring(src))
	end
end

local playerGui = player:WaitForChild("PlayerGui")
if playerGui:FindFirstChild("ReyzimKeySystem") then
	playerGui.ReyzimKeySystem:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "ReyzimKeySystem"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local backdrop = Instance.new("Frame")
backdrop.Size = UDim2.fromScale(1, 1)
backdrop.BackgroundColor3 = COLORS.Background
backdrop.BackgroundTransparency = 0.28
backdrop.BorderSizePixel = 0
backdrop.ZIndex = 1
backdrop.Parent = gui

-- Brilho decorativo suave atrás do cartão
local glow = Instance.new("ImageLabel")
glow.Name = "AmbientGlow"
glow.AnchorPoint = Vector2.new(0.5, 0.5)
glow.Position = UDim2.fromScale(0.5, 0.5)
glow.Size = UDim2.fromOffset(470, 390)
glow.BackgroundTransparency = 1
glow.Image = "rbxassetid://5028857084"
glow.ImageColor3 = COLORS.Purple
glow.ImageTransparency = 0.82
glow.ZIndex = 1
glow.Parent = backdrop

local card = Instance.new("Frame")
card.Name = "MainCard"
card.Size = UDim2.new(0.9, 0, 0, 300)
card.Position = UDim2.fromScale(0.5, 0.56)
card.AnchorPoint = Vector2.new(0.5, 0.5)
card.BackgroundColor3 = COLORS.Card
card.BorderSizePixel = 0
card.ZIndex = 2
card.Parent = backdrop
Instance.new("UICorner", card).CornerRadius = UDim.new(0, 22)

local cardSize = Instance.new("UISizeConstraint")
cardSize.MinSize = Vector2.new(310, 300)
cardSize.MaxSize = Vector2.new(430, 300)
cardSize.Parent = card

local cardShadow = Instance.new("ImageLabel")
cardShadow.Name = "Shadow"
cardShadow.AnchorPoint = Vector2.new(0.5, 0.5)
cardShadow.Position = UDim2.fromScale(0.5, 0.5)
cardShadow.Size = UDim2.new(1, 42, 1, 42)
cardShadow.BackgroundTransparency = 1
cardShadow.Image = "rbxassetid://6014261993"
cardShadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
cardShadow.ImageTransparency = 0.34
cardShadow.ZIndex = 1
cardShadow.Parent = card

local cardStroke = Instance.new("UIStroke")
cardStroke.Color = Color3.fromRGB(112, 71, 180)
cardStroke.Transparency = 0.2
cardStroke.Thickness = 1.5
cardStroke.Parent = card

local cardGradient = Instance.new("UIGradient")
cardGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 17, 43)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(13, 11, 27)),
})
cardGradient.Rotation = 90
cardGradient.Parent = card

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, -32, 0, 4)
topBar.Position = UDim2.fromOffset(16, 12)
topBar.BackgroundColor3 = COLORS.Purple
 topBar.BorderSizePixel = 0
topBar.ZIndex = 3
topBar.Parent = card
Instance.new("UICorner", topBar).CornerRadius = UDim.new(1, 0)

local topGrad = Instance.new("UIGradient")
topGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, COLORS.Purple),
	ColorSequenceKeypoint.new(0.55, Color3.fromRGB(207, 79, 190)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(246, 132, 181)),
})
topGrad.Parent = topBar

local badge = Instance.new("Frame")
badge.Size = UDim2.fromOffset(96, 24)
badge.Position = UDim2.fromOffset(18, 27)
badge.BackgroundColor3 = Color3.fromRGB(49, 27, 83)
badge.BackgroundTransparency = 0.12
badge.BorderSizePixel = 0
badge.ZIndex = 3
badge.Parent = card
Instance.new("UICorner", badge).CornerRadius = UDim.new(1, 0)

local badgeStroke = Instance.new("UIStroke")
badgeStroke.Color = Color3.fromRGB(139, 92, 246)
badgeStroke.Transparency = 0.45
badgeStroke.Thickness = 1
badgeStroke.Parent = badge

local badgeText = Instance.new("TextLabel")
badgeText.Size = UDim2.fromScale(1, 1)
badgeText.BackgroundTransparency = 1
badgeText.Text = "  ◈  KEY SYSTEM"
badgeText.TextColor3 = Color3.fromRGB(225, 200, 255)
badgeText.Font = Enum.Font.GothamBold
badgeText.TextSize = 10
badgeText.ZIndex = 4
badgeText.Parent = badge

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(30, 30)
closeBtn.Position = UDim2.new(1, -48, 0, 24)
closeBtn.BackgroundColor3 = Color3.fromRGB(37, 29, 63)
closeBtn.BackgroundTransparency = 0.1
closeBtn.Text = "×"
closeBtn.TextColor3 = Color3.fromRGB(211, 202, 237)
closeBtn.Font = Enum.Font.GothamMedium
closeBtn.TextSize = 20
closeBtn.AutoButtonColor = false
closeBtn.BorderSizePixel = 0
closeBtn.ZIndex = 4
closeBtn.Parent = card
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(1, 0)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -36, 0, 28)
title.Position = UDim2.fromOffset(18, 62)
title.BackgroundTransparency = 1
title.Text = "REYZIM SCRIPTS"
title.TextColor3 = COLORS.White
title.Font = Enum.Font.GothamBlack
title.TextSize = 20
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 3
title.Parent = card

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -36, 0, 18)
subtitle.Position = UDim2.fromOffset(18, 90)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Insira sua chave para liberar o acesso"
subtitle.TextColor3 = COLORS.Muted
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 12
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.ZIndex = 3
subtitle.Parent = card

local inputHolder = Instance.new("Frame")
inputHolder.Size = UDim2.new(1, -36, 0, 46)
inputHolder.Position = UDim2.fromOffset(18, 122)
inputHolder.BackgroundColor3 = COLORS.Input
inputHolder.BorderSizePixel = 0
inputHolder.ZIndex = 3
inputHolder.Parent = card
Instance.new("UICorner", inputHolder).CornerRadius = UDim.new(0, 13)

local inputIcon = Instance.new("TextLabel")
inputIcon.Size = UDim2.fromOffset(28, 46)
inputIcon.Position = UDim2.fromOffset(10, 0)
inputIcon.BackgroundTransparency = 1
inputIcon.Text = "♢"
inputIcon.TextColor3 = Color3.fromRGB(184, 133, 255)
inputIcon.Font = Enum.Font.GothamBold
inputIcon.TextSize = 18
inputIcon.ZIndex = 4
inputIcon.Parent = inputHolder

local inputStroke = Instance.new("UIStroke")
inputStroke.Color = Color3.fromRGB(93, 63, 157)
inputStroke.Transparency = 0.15
inputStroke.Thickness = 1.25
inputStroke.Parent = inputHolder

local keyInput = Instance.new("TextBox")
keyInput.Size = UDim2.new(1, -48, 1, 0)
keyInput.Position = UDim2.fromOffset(40, 0)
keyInput.BackgroundTransparency = 1
keyInput.Text = ""
keyInput.PlaceholderText = "Cole sua Key aqui"
keyInput.PlaceholderColor3 = Color3.fromRGB(137, 129, 169)
keyInput.TextColor3 = COLORS.White
keyInput.ClearTextOnFocus = false
keyInput.Font = Enum.Font.GothamMedium
keyInput.TextSize = 13
keyInput.TextXAlignment = Enum.TextXAlignment.Left
keyInput.ZIndex = 4
keyInput.Parent = inputHolder

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -36, 0, 20)
statusLabel.Position = UDim2.fromOffset(18, 175)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "●  Aguardando sua Key..."
statusLabel.TextColor3 = COLORS.Cyan
statusLabel.Font = Enum.Font.GothamMedium
statusLabel.TextSize = 11
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.ZIndex = 3
statusLabel.Parent = card

local function styleButton(button, colorA, colorB)
	button.BackgroundColor3 = colorA
	button.AutoButtonColor = false
	button.BorderSizePixel = 0
	Instance.new("UICorner", button).CornerRadius = UDim.new(0, 12)

	local gradient = Instance.new("UIGradient")
	gradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, colorA),
		ColorSequenceKeypoint.new(1, colorB),
	})
	gradient.Rotation = 25
	gradient.Parent = button

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(255, 255, 255)
	stroke.Transparency = 0.82
	stroke.Thickness = 1
	stroke.Parent = button

	button.MouseEnter:Connect(function()
		TweenService:Create(button, TweenInfo.new(0.15), {
			Size = UDim2.new(button.Size.X.Scale, button.Size.X.Offset, 0, 47),
			BackgroundTransparency = 0.08,
		}):Play()
	end)

	button.MouseLeave:Connect(function()
		TweenService:Create(button, TweenInfo.new(0.15), {
			Size = UDim2.new(button.Size.X.Scale, button.Size.X.Offset, 0, 44),
			BackgroundTransparency = 0,
		}):Play()
	end)
end

local getKeyBtn = Instance.new("TextButton")
getKeyBtn.Size = UDim2.new(0.5, -22, 0, 44)
getKeyBtn.Position = UDim2.fromOffset(18, 211)
getKeyBtn.Text = "↗   PEGAR KEY"
getKeyBtn.TextColor3 = COLORS.White
getKeyBtn.Font = Enum.Font.GothamBold
getKeyBtn.TextSize = 12
getKeyBtn.ZIndex = 4
getKeyBtn.Parent = card
styleButton(getKeyBtn, Color3.fromRGB(126, 46, 205), Color3.fromRGB(168, 85, 247))

local verifyBtn = Instance.new("TextButton")
verifyBtn.Size = UDim2.new(0.5, -22, 0, 44)
verifyBtn.Position = UDim2.new(0.5, 4, 0, 211)
verifyBtn.Text = "✓   VERIFICAR KEY"
verifyBtn.TextColor3 = COLORS.White
verifyBtn.Font = Enum.Font.GothamBold
verifyBtn.TextSize = 12
verifyBtn.ZIndex = 4
verifyBtn.Parent = card
styleButton(verifyBtn, Color3.fromRGB(158, 54, 167), Color3.fromRGB(239, 112, 183))

-- Estados de foco
keyInput.Focused:Connect(function()
	TweenService:Create(inputStroke, TweenInfo.new(0.18), {
		Color = COLORS.Cyan,
		Transparency = 0,
		Thickness = 1.8,
	}):Play()
end)

keyInput.FocusLost:Connect(function()
	TweenService:Create(inputStroke, TweenInfo.new(0.18), {
		Color = Color3.fromRGB(93, 63, 157),
		Transparency = 0.15,
		Thickness = 1.25,
	}):Play()
end)

closeBtn.MouseEnter:Connect(function()
	TweenService:Create(closeBtn, TweenInfo.new(0.15), {
		BackgroundColor3 = Color3.fromRGB(183, 55, 91),
		TextColor3 = COLORS.White,
	}):Play()
end)

closeBtn.MouseLeave:Connect(function()
	TweenService:Create(closeBtn, TweenInfo.new(0.15), {
		BackgroundColor3 = Color3.fromRGB(37, 29, 63),
		TextColor3 = Color3.fromRGB(211, 202, 237),
	}):Play()
end)

-- Animação suave de entrada
card.Position = UDim2.new(0.5, 0, 0.56, 0)
card.BackgroundTransparency = 1
cardShadow.ImageTransparency = 1
TweenService:Create(card, TweenInfo.new(0.38, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
	Position = UDim2.fromScale(0.5, 0.5),
	BackgroundTransparency = 0,
}):Play()
TweenService:Create(cardShadow, TweenInfo.new(0.38, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
	ImageTransparency = 0.34,
}):Play()

getKeyBtn.MouseButton1Click:Connect(function()
	if setclipboard then
		setclipboard(KEY_LINK)
		statusLabel.Text = "●  Link copiado! Abra o Chrome para pegar a Key."
		statusLabel.TextColor3 = COLORS.Success
	else
		keyInput.Text = KEY_LINK
		statusLabel.Text = "●  Copie o link no campo acima e abra o Chrome."
		statusLabel.TextColor3 = COLORS.Warning
	end
end)

verifyBtn.MouseButton1Click:Connect(function()
	local typed = keyInput.Text:gsub("^%s+", ""):gsub("%s+$", "")
	if typed == "" then
		statusLabel.Text = "●  Cole a Key antes de verificar."
		statusLabel.TextColor3 = COLORS.Error
		inputStroke.Color = Color3.fromRGB(239, 68, 68)
		return
	end

	if typed == VALID_KEY then
		statusLabel.Text = "●  Key correta! Liberando script..."
		statusLabel.TextColor3 = COLORS.Success
		inputStroke.Color = Color3.fromRGB(34, 197, 94)

		task.wait(0.4)
		local outTween = TweenService:Create(card, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
			Position = UDim2.new(0.5, 0, 0.44, 0),
			BackgroundTransparency = 1,
		})
		outTween:Play()
		outTween.Completed:Wait()
		gui:Destroy()
		runMainScript()
	else
		statusLabel.Text = "●  Key inválida! Tente novamente."
		statusLabel.TextColor3 = COLORS.Error
		inputStroke.Color = Color3.fromRGB(239, 68, 68)
	end
end)

closeBtn.MouseButton1Click:Connect(function()
	gui:Destroy()
end)
