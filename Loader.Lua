-- Loader.lua
-- Coin Farm Hub por Yurex

local ALLOWED_USERID = nil -- nil permite qualquer usuário

local ok, Rayfield = pcall(function()
    return loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
end)

if not ok or not Rayfield then
    warn("Rayfield não pôde ser carregado.")
    return
end

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
if ALLOWED_USERID and type(ALLOWED_USERID) == "number" then
    if not LocalPlayer or LocalPlayer.UserId ~= ALLOWED_USERID then
        return
    end
end

local Window = Rayfield:CreateWindow({
    Name = "Coin Farm Hub",
    LoadingTitle = "Carregando...",
    LoadingSubtitle = "Por Yurex",
    Theme = "Default",
    ToggleUIKeybind = "K",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "CoinFarmHub",
        FileName = "Config"
    },
    KeySystem = false
})

local MainTab = Window:CreateTab("Funções", 4483362458)

MainTab:CreateButton({
    Name = "Ativar Farm",
    Info = "Teleporta para todas as moedas automaticamente",
    Callback = function()
        local player = Players.LocalPlayer
        local character = player.Character or player.CharacterAdded:Wait()
        local hrp = character:WaitForChild("HumanoidRootPart")

        local coins = {}
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj.Name == "Coin" or obj.Name == "CoinTemplate" then
                table.insert(coins, obj)
            end
        end

        for i, coin in ipairs(coins) do
            if coin and coin:IsA("BasePart") then
                hrp.CFrame = coin.CFrame + Vector3.new(0, 5, 0)
                task.wait(0,5)
            end
        end
    end
})
