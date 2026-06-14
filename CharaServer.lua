-- SERVER SCRIPT - Place this in ServerScriptService
local RemoteEvent = Instance.new("RemoteEvent")
RemoteEvent.Name = "CharaAnimationEvent"
RemoteEvent.Parent = game:GetService("ReplicatedStorage")

RemoteEvent.OnServerEvent:Connect(function(player, character, isSpecial)
    if character and character.Parent then
        -- Replicate to ALL clients
        RemoteEvent:FireAllClients(character, isSpecial)
    end
end)

print("Chara Server Script Loaded - RemoteEvent ready")
