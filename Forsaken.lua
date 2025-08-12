-- Força o WalkSpeed em 30 constantemente
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Espera o personagem carregar
LocalPlayer.CharacterAdded:Connect(function(char)
local humanoid = char:WaitForChild("Humanoid")
humanoid.WalkSpeed = 30

-- Loop para manter a velocidade  
humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()  
    if humanoid.WalkSpeed ~= 30 then  
        humanoid.WalkSpeed = 30  
    end  
end)

end)

-- Caso o personagem já esteja carregado
if LocalPlayer.Character then
local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
if humanoid then
humanoid.WalkSpeed = 30
humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
if humanoid.WalkSpeed ~= 30 then
humanoid.WalkSpeed = 30
end
end)
end
end
