local ok, erro = pcall(function()

local function abrirMenu()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local Stats = game:GetService("Stats")
local GuiService = game:GetService("GuiService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera
local mouse = player:GetMouse()
local container
pcall(function() container = gethui() end)
container = container or game:GetService("CoreGui")
for _, v in ipairs(container:GetChildren()) do
	if v.Name == "ZzDashboard" then v:Destroy() end
end

local F = { Speed = 16, Jump = 50, FlySpeed = 50, FOV = 70,
	AimbotFov = 120, AimSmooth = 5, TeamCheck = false,
	EspNome = true, EspHp = true, EspDistanciaTexto = true,
	EspDistancia = 400, EspTransparencia = 0.5 }
local function char() return player.Character end
local function hum() local c = char() return c and c:FindFirstChildOfClass("Humanoid") end
local function root() local c = char() return c and c:FindFirstChild("HumanoidRootPart") end

local orig = {
	Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime,
	FogEnd = Lighting.FogEnd, GlobalShadows = Lighting.GlobalShadows,
	Ambient = Lighting.Ambient, Gravity = workspace.Gravity,
}

local Roxo = Color3.fromRGB(139, 92, 246)
local RoxoEscuro = Color3.fromRGB(88, 60, 180)
local Preto = Color3.fromRGB(8, 8, 16)
local Card = Color3.fromRGB(18, 18, 30)
local Card2 = Color3.fromRGB(24, 24, 40)
local Branco = Color3.new(1, 1, 1)
local CinzaTexto = Color3.fromRGB(165, 165, 190)
local FOTO = "rbxassetid://110678428915896"

local function fonte(obj)
	pcall(function() obj.FontFace = Font.fromId(12187371840) end)
end
local function arredondar(obj, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r or 12)
	c.Parent = obj
end
local function borda(obj, cor)
	local s = Instance.new("UIStroke")
	s.Color = cor or Color3.fromRGB(45, 45, 70)
	s.Thickness = 1
	s.Parent = obj
	return s
end

local gui = Instance.new("ScreenGui")
gui.Name = "ZzDashboard"
gui.ResetOnSpawn = false
gui.Parent = container

local janela = Instance.new("Frame")
janela.Size = UDim2.fromOffset(520, 330)
janela.Position = UDim2.new(0.5, -260, 0.5, -165)
janela.BackgroundColor3 = Preto
janela.BorderSizePixel = 0
janela.Active = true
janela.Draggable = true
janela.ClipsDescendants = true
janela.Parent = gui
arredondar(janela, 16)
local bordaJanela = borda(janela, RoxoEscuro)

local fundo = Instance.new("ImageLabel")
fundo.Size = UDim2.new(1, 160, 1, 80)
fundo.Position = UDim2.new(0, -80, 0, -40)
fundo.BackgroundTransparency = 1
fundo.Image = FOTO
fundo.ImageTransparency = 0.45
fundo.ScaleType = Enum.ScaleType.Crop
fundo.ZIndex = 0
fundo.Parent = janela

local sombra = Instance.new("Frame")
sombra.Size = UDim2.new(1, 0, 1, 0)
sombra.BackgroundColor3 = Preto
sombra.BackgroundTransparency = 0.35
sombra.BorderSizePixel = 0
sombra.ZIndex = 0
sombra.Parent = janela
arredondar(sombra, 16)

local escala = Instance.new("UIScale")
escala.Parent = janela
local function ajustarEscala()
	local vp = camera.ViewportSize
	escala.Scale = math.min(1, (vp.X - 16) / 520, (vp.Y - 16) / 330)
end
ajustarEscala()
camera:GetPropertyChangedSignal("ViewportSize"):Connect(ajustarEscala)

local logoIcone = Instance.new("ImageLabel")
logoIcone.Size = UDim2.fromOffset(36, 36)
logoIcone.Position = UDim2.new(0, 12, 0, 6)
logoIcone.BackgroundColor3 = Preto
logoIcone.BorderSizePixel = 0
logoIcone.Image = FOTO
logoIcone.ScaleType = Enum.ScaleType.Crop
logoIcone.ZIndex = 2
logoIcone.Parent = janela
arredondar(logoIcone, 18)
borda(logoIcone, Roxo)

local logo = Instance.new("TextLabel")
logo.Size = UDim2.new(0, 80, 0, 42)
logo.Position = UDim2.new(0, 54, 0, 4)
logo.BackgroundTransparency = 1
logo.Text = "Zz"
logo.TextSize = 22
logo.TextColor3 = Branco
logo.TextXAlignment = Enum.TextXAlignment.Left
logo.ZIndex = 2
logo.Parent = janela
fonte(logo)

local subtitulo = Instance.new("TextLabel")
subtitulo.Size = UDim2.new(0, 180, 0, 42)
subtitulo.Position = UDim2.new(0, 100, 0, 4)
subtitulo.BackgroundTransparency = 1
subtitulo.Text = "Universal Dashboard"
subtitulo.TextSize = 13
subtitulo.TextColor3 = CinzaTexto
subtitulo.TextXAlignment = Enum.TextXAlignment.Left
subtitulo.ZIndex = 2
subtitulo.Parent = janela
fonte(subtitulo)

local fotoPerfil = Instance.new("ImageLabel")
fotoPerfil.Size = UDim2.fromOffset(36, 36)
fotoPerfil.Position = UDim2.new(1, -210, 0, 6)
fotoPerfil.BackgroundColor3 = Card2
fotoPerfil.BorderSizePixel = 0
fotoPerfil.ZIndex = 2
fotoPerfil.Parent = janela
arredondar(fotoPerfil, 18)
borda(fotoPerfil, Roxo)
task.spawn(function()
	local ok2, conteudo = pcall(function()
		return Players:GetUserThumbnailAsync(player.UserId,
			Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
	end)
	if ok2 then fotoPerfil.Image = conteudo end
end)

local nomePerfil = Instance.new("TextLabel")
nomePerfil.Size = UDim2.new(0, 80, 0, 36)
nomePerfil.Position = UDim2.new(1, -170, 0, 6)
nomePerfil.BackgroundTransparency = 1
nomePerfil.Text = player.Name
nomePerfil.TextSize = 12
nomePerfil.TextColor3 = Branco
nomePerfil.TextXAlignment = Enum.TextXAlignment.Left
nomePerfil.ZIndex = 2
nomePerfil.Parent = janela
fonte(nomePerfil)

local corpo = Instance.new("Frame")
corpo.Size = UDim2.new(1, 0, 1, -48)
corpo.Position = UDim2.new(0, 0, 0, 48)
corpo.BackgroundTransparency = 1
corpo.ZIndex = 2
corpo.Parent = janela

local bolinhaMenu = Instance.new("ImageButton")
bolinhaMenu.Size = UDim2.fromOffset(58, 58)
bolinhaMenu.Position = UDim2.new(0, 16, 0.5, -29)
bolinhaMenu.BackgroundColor3 = Preto
bolinhaMenu.BorderSizePixel = 0
bolinhaMenu.Image = FOTO
bolinhaMenu.ScaleType = Enum.ScaleType.Crop
bolinhaMenu.Active = true
bolinhaMenu.Draggable = true
bolinhaMenu.Visible = false
bolinhaMenu.ZIndex = 10
bolinhaMenu.Parent = gui
arredondar(bolinhaMenu, 29)
borda(bolinhaMenu, Roxo)
bolinhaMenu.MouseButton1Click:Connect(function()
	bolinhaMenu.Visible = false
	janela.Visible = true
end)

local function botaoTopo(texto, x, cor)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.fromOffset(34, 34)
	btn.Position = UDim2.new(1, x, 0, 6)
	btn.BackgroundColor3 = cor
	btn.BorderSizePixel = 0
	btn.Text = texto
	btn.TextSize = 15
	btn.TextColor3 = Branco
	btn.ZIndex = 3
	btn.Parent = janela
	arredondar(btn, 10)
	return btn
end
local btnMin = botaoTopo("-", -82, Card2)
local btnFechar = botaoTopo("X", -42, Color3.fromRGB(70, 18, 30))
btnMin.MouseButton1Click:Connect(function()
	janela.Visible = false
	bolinhaMenu.Visible = true
end)
btnFechar.MouseButton1Click:Connect(function() gui:Destroy() end)

local menu = Instance.new("Frame")
menu.Size = UDim2.new(0, 128, 1, -16)
menu.Position = UDim2.new(0, 10, 0, 6)
menu.BackgroundColor3 = Card
menu.BackgroundTransparency = 0.12
menu.BorderSizePixel = 0
menu.Parent = corpo
arredondar(menu, 14)
borda(menu)

local menuTitulo = Instance.new("TextLabel")
menuTitulo.Size = UDim2.new(1, -20, 0, 26)
menuTitulo.Position = UDim2.new(0, 12, 0, 8)
menuTitulo.BackgroundTransparency = 1
menuTitulo.Text = "MENU GERAL"
menuTitulo.TextSize = 11
menuTitulo.TextColor3 = CinzaTexto
menuTitulo.TextXAlignment = Enum.TextXAlignment.Left
menuTitulo.Parent = menu
fonte(menuTitulo)

local listaMenu = Instance.new("Frame")
listaMenu.Size = UDim2.new(1, -16, 1, -90)
listaMenu.Position = UDim2.new(0, 8, 0, 36)
listaMenu.BackgroundTransparency = 1
listaMenu.Parent = menu
local layoutMenu = Instance.new("UIListLayout")
layoutMenu.Padding = UDim.new(0, 3)
layoutMenu.Parent = listaMenu

local paginas, botoesAba = {}, {}
local function criarAba(emoji, nome)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 25)
	btn.BackgroundColor3 = Card
	btn.BackgroundTransparency = 0.3
	btn.BorderSizePixel = 0
	btn.Text = "  " .. emoji .. "  " .. nome
	btn.TextSize = 12
	btn.TextColor3 = CinzaTexto
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.Parent = listaMenu
	arredondar(btn, 8)
	fonte(btn)
	local pagina = Instance.new("ScrollingFrame")
	pagina.Size = UDim2.new(1, -158, 1, -16)
	pagina.Position = UDim2.new(0, 148, 0, 6)
	pagina.BackgroundTransparency = 1
	pagina.BorderSizePixel = 0
	pagina.ScrollBarThickness = 3
	pagina.ScrollBarImageColor3 = Roxo
	pagina.CanvasSize = UDim2.new(0, 0, 0, 0)
	pagina.AutomaticCanvasSize = Enum.AutomaticSize.Y
	pagina.Visible = false
	pagina.Parent = corpo
	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 8)
	layout.Parent = pagina
	paginas[nome] = pagina
	botoesAba[nome] = btn
	btn.MouseButton1Click:Connect(function()
		for n, p in pairs(paginas) do
			p.Visible = n == nome
			botoesAba[n].BackgroundColor3 = n == nome and Roxo or Card
			botoesAba[n].BackgroundTransparency = n == nome and 0 or 0.3
			botoesAba[n].TextColor3 = n == nome and Branco or CinzaTexto
		end
	end)
	return pagina
end

local cardPro = Instance.new("Frame")
cardPro.Size = UDim2.new(1, -16, 0, 44)
cardPro.Position = UDim2.new(0, 8, 1, -52)
cardPro.BackgroundColor3 = Roxo
cardPro.BorderSizePixel = 0
cardPro.ClipsDescendants = true
cardPro.Parent = menu
arredondar(cardPro, 12)
local gradientePro = Instance.new("UIGradient")
gradientePro.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, RoxoEscuro),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(200, 160, 255)),
	ColorSequenceKeypoint.new(1, RoxoEscuro),
})
gradientePro.Parent = cardPro
local txtPro = Instance.new("TextLabel")
txtPro.Size = UDim2.new(1, -16, 1, 0)
txtPro.Position = UDim2.new(0, 10, 0, 0)
txtPro.BackgroundTransparency = 1
txtPro.Text = "⭐ Zz PRO\nkey 1234"
txtPro.TextSize = 12
txtPro.TextColor3 = Branco
txtPro.TextXAlignment = Enum.TextXAlignment.Left
txtPro.Parent = cardPro
fonte(txtPro)

local animarStats = {}

local function tituloPagina(pagina, texto, sub)
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -6, 0, 44)
	label.BackgroundTransparency = 1
	label.Text = texto .. "\n" .. sub
	label.TextSize = 17
	label.TextColor3 = Branco
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextYAlignment = Enum.TextYAlignment.Top
	label.Parent = pagina
	fonte(label)
end

local function linhaCards(pagina)
	local linha = Instance.new("Frame")
	linha.Size = UDim2.new(1, -6, 0, 86)
	linha.BackgroundTransparency = 1
	linha.Parent = pagina
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.Padding = UDim.new(0, 8)
	layout.Parent = linha
	return linha
end

local function cardStat(linha, emoji, nome, cor)
	local card = Instance.new("Frame")
	card.Size = UDim2.new(0.25, -6, 1, 0)
	card.BackgroundColor3 = Card
	card.BackgroundTransparency = 0.08
	card.BorderSizePixel = 0
	card.ClipsDescendants = true
	card.Parent = linha
	arredondar(card, 12)
	borda(card, cor)
	local labelNome = Instance.new("TextLabel")
	labelNome.Size = UDim2.new(1, -46, 0, 22)
	labelNome.Position = UDim2.new(0, 8, 0, 6)
	labelNome.BackgroundTransparency = 1
	labelNome.Text = nome
	labelNome.TextSize = 11
	labelNome.TextColor3 = CinzaTexto
	labelNome.TextXAlignment = Enum.TextXAlignment.Left
	labelNome.Parent = card
	fonte(labelNome)
	local fundoIcone = Instance.new("Frame")
	fundoIcone.Size = UDim2.fromOffset(30, 30)
	fundoIcone.Position = UDim2.new(1, -38, 0, 6)
	fundoIcone.BackgroundColor3 = cor
	fundoIcone.BackgroundTransparency = 0.25
	fundoIcone.BorderSizePixel = 0
	fundoIcone.Parent = card
	arredondar(fundoIcone, 9)
	borda(fundoIcone, cor)
	local img = Instance.new("TextLabel")
	img.Size = UDim2.new(1, 0, 1, 0)
	img.BackgroundTransparency = 1
	img.Text = emoji
	img.TextSize = 19
	img.Parent = fundoIcone
	local valor = Instance.new("TextLabel")
	valor.Size = UDim2.new(1, -14, 0, 32)
	valor.Position = UDim2.new(0, 8, 0, 30)
	valor.BackgroundTransparency = 1
	valor.Text = "-"
	valor.TextSize = 24
	valor.TextColor3 = Branco
	valor.TextXAlignment = Enum.TextXAlignment.Left
	valor.Parent = card
	fonte(valor)
	local barras = {}
	for i = 1, 6 do
		local barra = Instance.new("Frame")
		barra.Size = UDim2.fromOffset(5, 8)
		barra.Position = UDim2.new(0, 6 + i * 9, 1, -6)
		barra.AnchorPoint = Vector2.new(0, 1)
		barra.BackgroundColor3 = cor
		barra.BackgroundTransparency = 0.2
		barra.BorderSizePixel = 0
		barra.Parent = card
		arredondar(barra, 2)
		table.insert(barras, barra)
	end
	table.insert(animarStats, {fundo = fundoIcone, img = img, barras = barras, fase = math.random() * 10})
	return valor
end

local function botao(pagina, texto, callback)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -6, 0, 40)
	btn.BackgroundColor3 = Card
	btn.BackgroundTransparency = 0.08
	btn.BorderSizePixel = 0
	btn.Text = "  " .. texto
	btn.TextSize = 13
	btn.TextColor3 = Branco
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.Parent = pagina
	arredondar(btn, 12)
	borda(btn)
	fonte(btn)
	btn.MouseButton1Click:Connect(callback)
	return btn
end

local function toggle(pagina, texto, callback)
	local ligado = false
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -6, 0, 44)
	btn.BackgroundColor3 = Card
	btn.BackgroundTransparency = 0.08
	btn.BorderSizePixel = 0
	btn.Text = ""
	btn.AutoButtonColor = true
	btn.Parent = pagina
	arredondar(btn, 12)
	borda(btn)
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -70, 1, 0)
	label.Position = UDim2.new(0, 14, 0, 0)
	label.BackgroundTransparency = 1
	label.Active = false
	label.Text = texto
	label.TextSize = 13
	label.TextColor3 = Branco
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = btn
	fonte(label)
	local fundoToggle = Instance.new("Frame")
	fundoToggle.Size = UDim2.fromOffset(44, 24)
	fundoToggle.Position = UDim2.new(1, -56, 0.5, -12)
	fundoToggle.BackgroundColor3 = Color3.fromRGB(42, 42, 60)
	fundoToggle.BorderSizePixel = 0
	fundoToggle.Active = false
	fundoToggle.Parent = btn
	arredondar(fundoToggle, 12)
	local bolinha = Instance.new("Frame")
	bolinha.Size = UDim2.fromOffset(20, 20)
	bolinha.Position = UDim2.new(0, 2, 0.5, -10)
	bolinha.BackgroundColor3 = CinzaTexto
	bolinha.BorderSizePixel = 0
	bolinha.Active = false
	bolinha.Parent = fundoToggle
	arredondar(bolinha, 10)
	btn.MouseButton1Click:Connect(function()
		ligado = not ligado
		fundoToggle.BackgroundColor3 = ligado and Roxo or Color3.fromRGB(42, 42, 60)
		bolinha.Position = ligado and UDim2.new(1, -22, 0.5, -10) or UDim2.new(0, 2, 0.5, -10)
		bolinha.BackgroundColor3 = ligado and Branco or CinzaTexto
		local ok2, err = pcall(callback, ligado)
		if not ok2 then warn("Toggle erro:", err) end
	end)
end

local function slider(pagina, texto, minimo, maximo, inicial, callback)
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1, -6, 0, 56)
	frame.BackgroundColor3 = Card
	frame.BackgroundTransparency = 0.08
	frame.BorderSizePixel = 0
	frame.Parent = pagina
	arredondar(frame, 12)
	borda(frame)
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -28, 0, 24)
	label.Position = UDim2.new(0, 14, 0, 4)
	label.BackgroundTransparency = 1
	label.Text = texto .. ": " .. inicial
	label.TextSize = 13
	label.TextColor3 = Branco
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = frame
	fonte(label)
	local trilho = Instance.new("TextButton")
	trilho.Size = UDim2.new(1, -28, 0, 14)
	trilho.Position = UDim2.new(0, 14, 0, 34)
	trilho.BackgroundColor3 = Color3.fromRGB(42, 42, 60)
	trilho.BorderSizePixel = 0
	trilho.Text = ""
	trilho.AutoButtonColor = false
	trilho.Parent = frame
	arredondar(trilho, 7)
	local preenchido = Instance.new("Frame")
	preenchido.Size = UDim2.new((inicial - minimo) / (maximo - minimo), 0, 1, 0)
	preenchido.BackgroundColor3 = Roxo
	preenchido.BorderSizePixel = 0
	preenchido.Active = false
	preenchido.Parent = trilho
	arredondar(preenchido, 7)
	local arrastando = false
	local function atualizar(input)
		local rel = math.clamp((input.Position.X - trilho.AbsolutePosition.X) / trilho.AbsoluteSize.X, 0, 1)
		local valor = math.floor(minimo + rel * (maximo - minimo))
		preenchido.Size = UDim2.new(rel, 0, 1, 0)
		label.Text = texto .. ": " .. valor
		callback(valor)
	end
	trilho.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch then
			arrastando = true atualizar(input)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if arrastando and (input.UserInputType == Enum.UserInputType.MouseMovement
			or input.UserInputType == Enum.UserInputType.Touch) then
			atualizar(input)
		end
	end)
	UserInputService.InputEnded:Connect(function() arrastando = false end)
end

task.spawn(function()
	local inicio = os.clock()
	while gui.Parent do
		local t = os.clock() - inicio
		fundo.Position = UDim2.new(0, -80 + math.sin(t * 0.7) * 70, 0, -40 + math.cos(t * 0.5) * 25)
		fundo.Rotation = math.sin(t * 0.4) * 3
		bordaJanela.Thickness = 1.2 + math.sin(t * 2) * 0.6
		logoIcone.Rotation = math.sin(t * 1.2) * 14
		fotoPerfil.Rotation = math.sin(t * 0.8) * 4
		gradientePro.Offset = Vector2.new(math.sin(t * 1.5), 0)
		if bolinhaMenu.Visible then
			local pulso = 58 + math.sin(t * 3) * 4
			bolinhaMenu.Size = UDim2.fromOffset(pulso, pulso)
			bolinhaMenu.Rotation = math.sin(t * 2) * 6
		end
		for _, item in ipairs(animarStats) do
			local pulso = 1 + math.sin(t * 3 + item.fase) * 0.08
			item.fundo.Size = UDim2.fromOffset(30 * pulso, 30 * pulso)
			item.img.Rotation = math.sin(t * 2 + item.fase) * 8
			for i, barra in ipairs(item.barras) do
				local altura = 6 + (math.sin(t * 4 + item.fase + i * 0.9) * 0.5 + 0.5) * 12
				barra.Size = UDim2.fromOffset(5, altura)
			end
		end
		RunService.RenderStepped:Wait()
	end
end)

local flyVel, flyGyro, flyGui
local subindo, descendo = false, false
local function pararFly()
	if flyVel then flyVel:Destroy() flyVel = nil end
	if flyGyro then flyGyro:Destroy() flyGyro = nil end
	if flyGui then flyGui:Destroy() flyGui = nil end
	subindo, descendo = false, false
	local h = hum() if h then h.PlatformStand = false end
end
local function iniciarFly()
	pararFly()
	local r, h = root(), hum()
	if not r or not h then return end
	h.PlatformStand = true
	flyVel = Instance.new("BodyVelocity")
	flyVel.MaxForce = Vector3.new(99999, 99999, 99999)
	flyVel.Velocity = Vector3.zero
	flyVel.Parent = r
	flyGyro = Instance.new("BodyGyro")
	flyGyro.MaxTorque = Vector3.new(99999, 99999, 99999)
	flyGyro.P = 10000
	flyGyro.Parent = r
	flyGui = Instance.new("ScreenGui") flyGui.Parent = container
	local function botaoFly(txt, posY, fn)
		local b = Instance.new("TextButton")
		b.Size = UDim2.fromOffset(54, 54)
		b.Position = UDim2.new(1, -70, 0.5, posY)
		b.BackgroundColor3 = Preto
		b.BackgroundTransparency = 0.2
		b.BorderSizePixel = 0
		b.Text = txt b.TextSize = 24
		b.TextColor3 = Branco
		b.Parent = flyGui
		arredondar(b, 27)
		b.InputBegan:Connect(function() fn(true) end)
		b.InputEnded:Connect(function() fn(false) end)
	end
	botaoFly("↑", -70, function(v) subindo = v end)
	botaoFly("↓", 0, function(v) descendo = v end)
	task.spawn(function()
		while F.Fly and flyVel and root() and hum() do
			local vel = hum().MoveDirection * F.FlySpeed
			if subindo then vel += Vector3.new(0, 40, 0) end
			if descendo then vel -= Vector3.new(0, 40, 0) end
			flyVel.Velocity = vel
			flyGyro.CFrame = camera.CFrame
			RunService.RenderStepped:Wait()
		end
		pararFly()
	end)
end

local function restaurarNoclip()
	if char() then
		for _, p in ipairs(char():GetDescendants()) do
			if p:IsA("BasePart") then p.CanCollide = p.Name ~= "HumanoidRootPart" end
		end
	end
end

local function aplicarFullbright(ligado)
	if ligado then
		Lighting.Brightness = 3
		Lighting.ClockTime = 14
		Lighting.FogEnd = 100000
		Lighting.GlobalShadows = false
		pcall(function() Lighting.Ambient = Color3.new(1, 1, 1) end)
	else
		Lighting.Brightness = orig.Brightness
		Lighting.ClockTime = orig.ClockTime
		Lighting.FogEnd = orig.FogEnd
		Lighting.GlobalShadows = orig.GlobalShadows
		pcall(function() Lighting.Ambient = orig.Ambient end)
	end
end

local espObjs = {}
local function atualizarESP()
	for _, o in pairs(espObjs) do if o then o:Destroy() end end
	table.clear(espObjs)
	if not F.EspPlayers then return end
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character and root() then
			local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
			if hrp and (root().Position - hrp.Position).Magnitude < F.EspDistancia then
				local hl = Instance.new("Highlight")
				hl.FillColor = Roxo hl.OutlineColor = Branco
				hl.FillTransparency = F.EspTransparencia
				hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				hl.Parent = plr.Character
				table.insert(espObjs, hl)
				local partes = {}
				if F.EspNome then table.insert(partes, plr.Name) end
				if F.EspHp then
					local h = plr.Character:FindFirstChildOfClass("Humanoid")
					table.insert(partes, "HP " .. (h and math.floor(h.Health) or 0))
				end
				if F.EspDistanciaTexto then
					table.insert(partes, math.floor((root().Position - hrp.Position).Magnitude) .. "m")
				end
				if #partes > 0 then
					local bb = Instance.new("BillboardGui")
					bb.Size = UDim2.fromOffset(190, 34)
					bb.StudsOffset = Vector3.new(0, 3, 0)
					bb.AlwaysOnTop = true
					bb.Parent = hrp
					local txt = Instance.new("TextLabel")
					txt.Size = UDim2.fromScale(1, 1)
					txt.BackgroundTransparency = 1
					txt.Text = table.concat(partes, "  ")
					txt.TextColor3 = Branco txt.TextSize = 14
					txt.Font = Enum.Font.GothamBold
					txt.TextStrokeTransparency = 0
					txt.Parent = bb
					table.insert(espObjs, bb)
				end
			end
		end
	end
end

local function mesmoTime(plr)
	if plr.Team and player.Team and plr.Team == player.Team then
		return true
	end
	if plr.TeamColor == player.TeamColor
		and #game:GetService("Teams"):GetTeams() > 0 then
		return true
	end
	return false
end
local function alvoMaisPerto()
	local melhor, menor = nil, F.AimbotFov
	local centro = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character and plr.Character:FindFirstChild("Head") then
			if F.TeamCheck and mesmoTime(plr) then
				continue
			end
			local h = plr.Character:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 then
				local pos, naTela = camera:WorldToViewportPoint(plr.Character.Head.Position)
				if naTela and pos.Z > 0 then
					local dist = (Vector2.new(pos.X, pos.Y) - centro).Magnitude
					if dist < menor then menor = dist melhor = plr end
				end
			end
		end
	end
	return melhor
end

task.spawn(function()
	while task.wait(0.15) do
		local h = hum()
		if h then
			if F.SpeedOn then h.WalkSpeed = F.Speed end
			if F.JumpOn then h.UseJumpPower = true h.JumpPower = F.Jump end
		end
		if F.Fullbright then aplicarFullbright(true) end
	end
end)
task.spawn(function() while task.wait(1.5) do atualizarESP() end end)
RunService.Stepped:Connect(function()
	if F.Noclip and char() then
		for _, p in ipairs(char():GetDescendants()) do
			if p:IsA("BasePart") then p.CanCollide = false end
		end
	end
end)
UserInputService.JumpRequest:Connect(function()
	if F.InfiniteJump then
		local h = hum()
		if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)
UserInputService.InputBegan:Connect(function(input, processado)
	if not processado and F.InfiniteJump and input.KeyCode == Enum.KeyCode.Space then
		local h = hum()
		if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)
player.Idled:Connect(function()
	if F.AntiAfk then
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end
end)

local Main = criarAba("🏠", "Main")
local Aimbot = criarAba("🎯", "Aimbot")
local PlayerTab = criarAba("🧍", "Player")
local Visual = criarAba("👁️", "Visual")
local Teleport = criarAba("🌀", "Teleport")
local Misc = criarAba("⚙️", "Misc")

tituloPagina(Main, "Visão Geral", "Bem-vindo de volta, " .. player.Name)
local linha = linhaCards(Main)
local statFps = cardStat(linha, "📊", "FPS", Color3.fromRGB(139, 92, 246))
local statPing = cardStat(linha, "📶", "Ping", Color3.fromRGB(80, 200, 255))
local statPlayers = cardStat(linha, "👥", "Players", Color3.fromRGB(80, 230, 140))
local statSpeed = cardStat(linha, "⚡", "Speed", Color3.fromRGB(255, 190, 60))
local frames, ultimoFps = 0, os.clock()
RunService.RenderStepped:Connect(function() frames += 1 end)
task.spawn(function()
	while task.wait(1) do
		local agora = os.clock()
		statFps.Text = tostring(math.floor(frames / (agora - ultimoFps)))
		frames, ultimoFps = 0, agora
		local ping = 0
		pcall(function() ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) end)
		statPing.Text = tostring(ping)
		statPlayers.Text = tostring(#Players:GetPlayers())
		local h = hum()
		statSpeed.Text = tostring(h and math.floor(h.WalkSpeed) or 0)
	end
end)

toggle(Main, "🕊️ Fly", function(v)
	F.Fly = v
	if v then iniciarFly() else pararFly() end
end)
slider(Main, "Fly Speed", 20, 150, 50, function(v) F.FlySpeed = v end)
toggle(Main, "👻 Noclip", function(v)
	F.Noclip = v
	if not v then restaurarNoclip() end
end)
toggle(Main, "🏃 Speed forcado", function(v)
	F.SpeedOn = v
	local h = hum()
	if h then h.WalkSpeed = v and F.Speed or 16 end
end)
slider(Main, "WalkSpeed", 16, 120, 16, function(v)
	F.Speed = v
	if F.SpeedOn and hum() then hum().WalkSpeed = v end
end)
botao(Main, "📍 Click Teleport TP Tool", function()
	local tool = Instance.new("Tool")
	tool.Name = "Click TP" tool.RequiresHandle = false tool.Parent = player.Backpack
	tool.Activated:Connect(function()
		if mouse.Hit and root() then
			root().CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0))
		end
	end)
end)

tituloPagina(Aimbot, "Aimbot", "Mira, FOV, smooth, team check e ESP")
local circuloFov = Instance.new("Frame")
circuloFov.AnchorPoint = Vector2.new(0.5, 0.5)
circuloFov.BackgroundTransparency = 1
circuloFov.BorderSizePixel = 0
circuloFov.Visible = false
circuloFov.ZIndex = 5
circuloFov.Parent = gui
arredondar(circuloFov, 999)
local strokeFov = Instance.new("UIStroke")
strokeFov.Color = Roxo
strokeFov.Thickness = 1.5
strokeFov.Transparency = 0.3
strokeFov.Parent = circuloFov
local pontinho = Instance.new("Frame")
pontinho.AnchorPoint = Vector2.new(0.5, 0.5)
pontinho.Size = UDim2.fromOffset(5, 5)
pontinho.BackgroundColor3 = Roxo
pontinho.BorderSizePixel = 0
pontinho.Visible = false
pontinho.ZIndex = 5
pontinho.Parent = gui
arredondar(pontinho, 3)

toggle(Aimbot, "🎯 Aimbot (trava na cabeca)", function(v)
	F.Aimbot = v
	circuloFov.Visible = v
	pontinho.Visible = v
end)
slider(Aimbot, "FOV do Aimbot", 30, 300, 120, function(v) F.AimbotFov = v end)
slider(Aimbot, "Aim Smooth", 1, 20, 5, function(v) F.AimSmooth = v end)
toggle(Aimbot, "👥 Team Check (nao mira no time)", function(v) F.TeamCheck = v end)
toggle(Aimbot, "👁️ ESP Players", function(v)
	F.EspPlayers = v
	atualizarESP()
end)
toggle(Aimbot, "🏷️ Esconder nome do ESP", function(v)
	F.EspNome = not v
	atualizarESP()
end)
toggle(Aimbot, "❤️ Esconder HP do ESP", function(v)
	F.EspHp = not v
	atualizarESP()
end)
toggle(Aimbot, "📏 Esconder distancia do ESP", function(v)
	F.EspDistanciaTexto = not v
	atualizarESP()
end)
slider(Aimbot, "Distancia do ESP", 50, 1000, 400, function(v)
	F.EspDistancia = v
	atualizarESP()
end)
slider(Aimbot, "Transparencia do ESP", 0, 90, 50, function(v)
	F.EspTransparencia = v / 100
	atualizarESP()
end)

task.spawn(function()
	while gui.Parent do
		local vp = camera.ViewportSize
		local inset = GuiService:GetGuiInset()
		local centroX = vp.X / 2 - inset.X
		local centroY = vp.Y / 2 - inset.Y
		circuloFov.Position = UDim2.fromOffset(centroX, centroY)
		circuloFov.Size = UDim2.fromOffset(F.AimbotFov * 2, F.AimbotFov * 2)
		pontinho.Position = UDim2.fromOffset(centroX, centroY)
		if F.Aimbot then
			local alvo = alvoMaisPerto()
			if alvo then
				local destino = CFrame.new(camera.CFrame.Position,
					alvo.Character.Head.Position)
				local forca = math.clamp(1 / F.AimSmooth, 0.03, 1)
				camera.CFrame = camera.CFrame:Lerp(destino, forca)
			end
		end
		RunService.RenderStepped:Wait()
	end
end)

tituloPagina(PlayerTab, "Player", "Personagem e movimento")
toggle(PlayerTab, "🦘 Jump forcado", function(v)
	F.JumpOn = v
	local h = hum()
	if h then h.UseJumpPower = true h.JumpPower = v and F.Jump or 50 end
end)
slider(PlayerTab, "JumpPower", 50, 250, 50, function(v)
	F.Jump = v
	if F.JumpOn and hum() then hum().JumpPower = v end
end)
toggle(PlayerTab, "♾️ Infinite Jump", function(v) F.InfiniteJump = v end)
slider(PlayerTab, "Gravidade", 0, 300, 196, function(v) workspace.Gravity = v end)
botao(PlayerTab, "🌍 Gravidade normal", function() workspace.Gravity = orig.Gravity end)
botao(PlayerTab, "🪑 Sentar / Levantar", function()
	local h = hum() if h then h.Sit = not h.Sit end
end)
botao(PlayerTab, "💀 Reset", function()
	local h = hum() if h then h.Health = 0 end
end)

tituloPagina(Visual, "Visual", "Tela, imagem e ESP")
toggle(Visual, "🖼️ Imagem de fundo viva", function(v)
	fundo.Visible = v
	sombra.Visible = v
end)
slider(Visual, "Forca da imagem", 0, 100, 55, function(v)
	fundo.ImageTransparency = 1 - v / 100
end)
toggle(Visual, "👁️ ESP Players", function(v)
	F.EspPlayers = v
	atualizarESP()
end)
toggle(Visual, "💡 Fullbright anti escuro", function(v)
	F.Fullbright = v
	aplicarFullbright(v)
end)
slider(Visual, "FOV", 50, 120, 70, function(v)
	F.FOV = v
	camera.FieldOfView = v
end)
botao(Visual, "🔭 FOV normal 70", function() camera.FieldOfView = 70 end)
botao(Visual, "🚀 FPS Boost", function()
	Lighting.GlobalShadows = false
	Lighting.FogEnd = 100000
	for _, obj in ipairs(Lighting:GetChildren()) do
		if obj:IsA("PostEffect") or obj:IsA("Atmosphere") then obj.Enabled = false end
	end
	pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
end)

tituloPagina(Teleport, "Teleport", "Ir ate um player")
local listaPlayers = Instance.new("Frame")
listaPlayers.Size = UDim2.new(1, -6, 0, 0)
listaPlayers.BackgroundTransparency = 1
listaPlayers.Parent = Teleport
local layoutLista = Instance.new("UIListLayout")
layoutLista.Padding = UDim.new(0, 8)
layoutLista.Parent = listaPlayers
local function atualizarPlayers()
	for _, obj in ipairs(listaPlayers:GetChildren()) do
		if not obj:IsA("UIListLayout") then obj:Destroy() end
	end
	local quantidade = 0
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player then
			quantidade += 1
			botao(listaPlayers, "🌀  TP -> " .. plr.Name, function()
				local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
				if hrp and root() then root().CFrame = hrp.CFrame * CFrame.new(0, 2, 4) end
			end)
		end
	end
	if quantidade == 0 then
		quantidade = 1
		botao(listaPlayers, "😴 Nenhum player no servidor", function() end)
	end
	listaPlayers.Size = UDim2.new(1, -6, 0, quantidade * 48)
end
botao(Teleport, "🔄 Atualizar lista", atualizarPlayers)
atualizarPlayers()
Players.PlayerAdded:Connect(function() task.wait(0.5) atualizarPlayers() end)
Players.PlayerRemoving:Connect(function() task.wait(0.5) atualizarPlayers() end)
task.spawn(function() while task.wait(5) do atualizarPlayers() end end)

tituloPagina(Misc, "Misc", "Coisas uteis")
toggle(Misc, "⏰ Anti AFK", function(v) F.AntiAfk = v end)
botao(Misc, "🔁 Rejoin", function() TeleportService:Teleport(game.PlaceId, player) end)
botao(Misc, "📋 Copiar JobId", function() if setclipboard then setclipboard(game.JobId) end end)
botao(Misc, "📋 Copiar meu nome", function() if setclipboard then setclipboard(player.Name) end end)

paginas["Main"].Visible = true
botoesAba["Main"].BackgroundColor3 = Roxo
botoesAba["Main"].BackgroundTransparency = 0
botoesAba["Main"].TextColor3 = Branco
end

local RunService = game:GetService("RunService")
local camera = workspace.CurrentCamera
local container
pcall(function() container = gethui() end)
container = container or game:GetService("CoreGui")
for _,v in ipairs(container:GetChildren()) do
	if v.Name=="ZzKey" then v:Destroy() end
end
local Preto=Color3.fromRGB(5,5,5)
local Branco=Color3.new(1,1,1)
local Roxo=Color3.fromRGB(200,140,255)
local Neon=Color3.fromRGB(170,80,255)
local BORDA=7
local LARG,ALT=380,230
local function arred(o,r)
	local c=Instance.new("UICorner");c.CornerRadius=UDim.new(0,r);c.Parent=o
end
local function minecraft(o)
	pcall(function() o.FontFace=Font.fromId(12187371840) end)
end
local gui=Instance.new("ScreenGui")
gui.Name="ZzKey";gui.ResetOnSpawn=false;gui.Parent=container
local janela=Instance.new("Frame")
janela.Size=UDim2.fromOffset(LARG,ALT)
janela.Position=UDim2.new(0.5,-LARG/2,0.5,-ALT/2)
janela.BackgroundColor3=Preto;janela.BorderSizePixel=0
janela.Active=true;janela.Draggable=true;janela.ClipsDescendants=true
janela.Parent=gui;arred(janela,16)
local neon=Instance.new("UIStroke")
neon.Color=Neon;neon.Thickness=2;neon.Parent=janela
local escala=Instance.new("UIScale");escala.Parent=janela
local function ajustar()
	local vp=camera.ViewportSize
	escala.Scale=math.min(1,(vp.X-16)/LARG,(vp.Y-16)/ALT)
end
ajustar()
camera:GetPropertyChangedSignal("ViewportSize"):Connect(ajustar)
local foto=Instance.new("ImageLabel")
foto.Size=UDim2.new(1,-BORDA*2,1,-BORDA*2)
foto.Position=UDim2.fromOffset(BORDA,BORDA)
foto.BackgroundTransparency=1
foto.Image="rbxassetid://110678428915896"
foto.ScaleType=Enum.ScaleType.Stretch
foto.ZIndex=2;foto.Parent=janela;arred(foto,11)
local camada=Instance.new("Frame")
camada.Size=UDim2.new(1,-BORDA*2,1,-BORDA*2)
camada.Position=UDim2.fromOffset(BORDA,BORDA)
camada.BackgroundTransparency=1;camada.BorderSizePixel=0
camada.ClipsDescendants=true;camada.ZIndex=6;camada.Parent=janela
arred(camada,11)
local gotas={}
for i=1,55 do
	local g=Instance.new("Frame")
	g.Size=UDim2.fromOffset(1,math.random(6,12))
	g.Position=UDim2.new(math.random(),0,0,math.random(0,ALT))
	g.BackgroundColor3=Color3.fromRGB(215,228,240)
	g.BackgroundTransparency=math.random(45,70)/100
	g.BorderSizePixel=0;g.Rotation=8;g.ZIndex=6;g.Parent=camada
	table.insert(gotas,{obj=g,vel=math.random(280,480)})
end
local logo=Instance.new("TextLabel")
logo.Size=UDim2.new(0,140,0,44);logo.Position=UDim2.new(0,21,0,15)
logo.BackgroundTransparency=1;logo.Text="Zz";logo.TextSize=40
logo.TextColor3=Branco;logo.TextXAlignment=Enum.TextXAlignment.Left
logo.TextStrokeTransparency=0.15;logo.ZIndex=7;logo.Parent=janela
minecraft(logo)
local sub=Instance.new("TextLabel")
sub.Size=UDim2.new(0,240,0,28);sub.Position=UDim2.new(0,22,0,59)
sub.BackgroundTransparency=1;sub.Text="UNIVERSAL";sub.TextSize=22
sub.TextColor3=Roxo;sub.TextXAlignment=Enum.TextXAlignment.Left
sub.TextStrokeTransparency=0.15;sub.ZIndex=7;sub.Parent=janela
minecraft(sub)
local fechar=Instance.new("TextButton")
fechar.Size=UDim2.fromOffset(28,28);fechar.Position=UDim2.new(1,-43,0,15)
fechar.BackgroundColor3=Preto;fechar.BackgroundTransparency=0.35
fechar.BorderSizePixel=0;fechar.Text="X";fechar.TextSize=16
fechar.TextColor3=Branco;fechar.ZIndex=8;fechar.Parent=janela
arred(fechar,9);minecraft(fechar)
fechar.MouseButton1Click:Connect(function() gui:Destroy() end)
local caixa=Instance.new("TextBox")
caixa.Size=UDim2.new(1,-98,0,42);caixa.Position=UDim2.new(0,21,1,-65)
caixa.BackgroundColor3=Preto;caixa.BackgroundTransparency=0.25
caixa.BorderSizePixel=0;caixa.PlaceholderText="key..."
caixa.PlaceholderColor3=Color3.fromRGB(180,180,180)
caixa.Text="";caixa.TextSize=20;caixa.TextColor3=Branco
caixa.TextXAlignment=Enum.TextXAlignment.Left
caixa.ClearTextOnFocus=false;caixa.ZIndex=8;caixa.Parent=janela
arred(caixa,10);minecraft(caixa)
local pad=Instance.new("UIPadding");pad.PaddingLeft=UDim.new(0,12);pad.Parent=caixa
local entrar=Instance.new("TextButton")
entrar.Size=UDim2.fromOffset(42,42);entrar.Position=UDim2.new(1,-63,1,-65)
entrar.BackgroundColor3=Branco;entrar.BorderSizePixel=0
entrar.Text=">";entrar.TextSize=26;entrar.Font=Enum.Font.GothamBlack
entrar.TextColor3=Preto;entrar.ZIndex=8;entrar.Parent=janela
arred(entrar,10)
local aviso=Instance.new("TextLabel")
aviso.Size=UDim2.new(1,-28,0,20);aviso.Position=UDim2.new(0,21,1,-91)
aviso.BackgroundTransparency=1;aviso.Text="";aviso.TextSize=16
aviso.TextColor3=Branco;aviso.TextXAlignment=Enum.TextXAlignment.Left
aviso.TextStrokeTransparency=0.15;aviso.ZIndex=8;aviso.Parent=janela
minecraft(aviso)
local function tentar()
	if caixa.Text=="1234" then
		aviso.Text="key certa, entrando..."
		task.wait(0.6);gui:Destroy();abrirMenu()
	else
		aviso.Text="key errada"
	end
end
entrar.MouseButton1Click:Connect(tentar)
caixa.FocusLost:Connect(function(enter) if enter then tentar() end end)
task.spawn(function()
	local inicio=os.clock();local ultimo=inicio
	while gui.Parent do
		local agora=os.clock();local dt=agora-ultimo;ultimo=agora
		neon.Transparency=((math.sin((agora-inicio)*2.5)+1)/2)*0.35
		for _,g in ipairs(gotas) do
			local pos=g.obj.Position
			local novoY=pos.Y.Offset+g.vel*dt
			if novoY>ALT then
				g.obj.Position=UDim2.new(math.random(),0,0,-15)
			else
				g.obj.Position=UDim2.new(pos.X.Scale,pos.X.Offset-28*dt,0,novoY)
			end
		end
		RunService.RenderStepped:Wait()
	end
end)
print("ZzKey carregou")
end)
if not ok then warn("ERRO ZZ: "..tostring(erro)) end
