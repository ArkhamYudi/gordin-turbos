--// SERVIÇOS
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local TextChatService = game:GetService("TextChatService")

--// GUI BASE
local gui = Instance.new("ScreenGui")
gui.Name = "PainelComandos"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

--// BOTÃO PRINCIPAL 🚗 GORDIN TURBOS (VERMELHO ESTILOSO)
local icon = Instance.new("TextButton")
icon.Size = UDim2.new(0, 75, 0, 50)
icon.Position = UDim2.new(0.05, 0, 0.4, 0)
icon.BackgroundColor3 = Color3.fromRGB(160, 0, 0)
icon.Text = "🚗\nGordin\nTurbos\n\nDesenvolvido por: ArkhamYudi 💻"
icon.TextScaled = true
icon.Font = Enum.Font.GothamBold
icon.Parent = gui
icon.Active = true
icon.Draggable = true
icon.BorderSizePixel = 2
icon.BorderColor3 = Color3.fromRGB(255, 50, 50)
icon.BackgroundTransparency = 0.05

--// PAINEL DE COMANDOS
local panel = Instance.new("Frame")
panel.Size = UDim2.new(0, 115, 0, 0)
panel.Position = UDim2.new(0, 37, 0, 0)
panel.BackgroundColor3 = Color3.fromRGB(15, 0, 0)
panel.Visible = false
panel.Parent = icon
panel.BorderSizePixel = 2
panel.BorderColor3 = Color3.fromRGB(255, 0, 0)
panel.BackgroundTransparency = 0.05

--// COMANDOS
local comandos = {
    "/ ' Instalar Turbo. 🚗",
    "/ ' Aplicar Blindagem + Reforçar Vidros. 🚗",
    "/ ' Limpar. 🚗",
    "/ ' Ajustar Suspensão. 🚗",
    "/ ' Trocar Pneus. 🚗",
    "/ ' Revisão Completa. 🚗",
    "/ ' Pintura Personalizada. 🚗",
    "/ ' Reparo de Freios. 🚗",
    "/ ' Reparo de Motor. 🚗",
    "/ ' Passar Sabão + Enxaguar. 🚗"
}

--// FUNÇÃO DE ENVIAR CHAT
local function enviarChat(texto)
    if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
        TextChatService.TextChannels.RBXGeneral:SendAsync(texto)
    else
        game.ReplicatedStorage.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(texto, "All")
    end
end

--// CRIAR BOTÕES
local alturaTotal = 0

for _, cmd in ipairs(comandos) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -8, 0, 25)
    btn.Position = UDim2.new(0, 4, 0, alturaTotal + 4)
    btn.BackgroundColor3 = Color3.fromRGB(80, 0, 0)
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamSemibold
    btn.Text = cmd
    btn.Parent = panel
    btn.BorderSizePixel = 1
    btn.BorderColor3 = Color3.fromRGB(120, 0, 0)

    btn.MouseButton1Click:Connect(function()
        enviarChat(cmd)
    end)

    alturaTotal = alturaTotal + 27
end

--// TAMANHO FINAL
panel.Size = UDim2.new(0, 115, 0, alturaTotal + 4)

--// ABRIR / FECHAR
icon.MouseButton1Click:Connect(function()
    panel.Visible = not panel.Visible
end)
