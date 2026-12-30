local chat=game:GetService("TextChatService")
game.ReplicatedStorage.Showdown:WaitForChild("CommandReply").OnClientEvent:Connect(function(text)
    local channel=chat.TextChannels:FindFirstChild("RBXGeneral") or chat.TextChannels:FindFirstChild("RBXSystem")
    if channel then channel:DisplaySystemMessage(text) end
end)
