local Players = game:GetService("Players")

local checkpoint = workspace:WaitForChild("Checkpoint")

checkpoint.Touched:Connect(function(hit)
    local character = hit.Parent
    local player = Players:GetPlayerFromCharacter(character)

    if player then
        player.RespawnLocation = checkpoint
        print(player.Name .. " reached the checkpoint!")
    end
end)
