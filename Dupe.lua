# --- Усиленный дуп с попыткой сохранения
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Список предметов для дюпа (сокращённый)
local Items = {
    "Harvester", "Eternal IV", "Chroma Lightbringer", "Darkbringer",
    "Icewing", "Tides", "Laser", "Slasher", "Fang", "Pixel",
    "Chroma Tides", "Chroma Seer", "Clockwork", "Eternal", "Eternal II",
    "Eternal III", "Prismatic", "Seer", "Tides", "Icewing"
}

-- Функция массовой отправки
local function MassDupe(item)
    local args = {[1] = item, [2] = LocalPlayer}
    
    for _, v in pairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteEvent") then
            pcall(function()
                -- Отправляем много раз для Race Condition
                for i = 1, 10 do
                    v:FireServer(unpack(args))
                    task.wait()
                end
            end)
        end
    end
end

-- Запуск дюпа
for _, item in pairs(Items) do
    task.spawn(function()
        MassDupe(item)
    end)
    task.wait(0.01)
end

-- Попытка принудительного сохранения
task.wait(5)
local SaveEvent = ReplicatedStorage:FindFirstChild("SaveInventory") 
    or ReplicatedStorage:FindFirstChild("SaveData")
    or ReplicatedStorage:FindFirstChild("Save")

if SaveEvent and SaveEvent:IsA("RemoteEvent") then
    pcall(function()
        SaveEvent:FireServer()
    end)
    print("Попытка сохранения выполнена")
end
