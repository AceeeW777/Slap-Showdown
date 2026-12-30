local Chat=game:GetService("TextChatService")
local Players=game:GetService("Players")
local api=require(script.Parent.OwnerCommands)
local reply=game.ReplicatedStorage.Showdown.CommandReply
for _,alias in api.aliases do
    local command=Instance.new("TextChatCommand")
    command.Name="Owner_"..alias
    command.PrimaryAlias="/"..alias
    command.AutocompleteVisible=false
    command.Triggered:Connect(function(source,message)
        if not source or source.UserId~=api.owner then return end
        local p=Players:GetPlayerByUserId(source.UserId)
        if not p then return end
        local text=api.execute(p,message)
        if text and p.Parent then reply:FireClient(p,text) end
    end)
    command.Parent=Chat
end