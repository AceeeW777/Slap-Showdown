local Players=game:GetService("Players")
local shared=game.ReplicatedStorage.Showdown
local Economy=require(script.Parent.Economy)
local OWNER=7777476877
local commands={"givecash","setcash","giveglove","givefinisher","givesound","giveall","commands"}
local names={giveglove={cosmic="Nova",cosmicgauntlet="Nova",peppermint="Mitten",mitten="Mitten"},
    givefinisher={cosmicsnap="CosmicSnap",boardbreaker="Breakthrough",breakthrough="Breakthrough"},
    givesound={fahh="Fahh",fahhh="Fahh",faahhh="Fahh"}}
local all={}
for _,crate in require(shared.Crates) do
    for _,it in crate.items do
        names.giveglove[it[1]:lower()]=it[1]
        names.giveglove[it[2]:lower():gsub(" ","")]=it[1]
    end
end
for _,group in names do for _,key in group do all[key]=true end end
local help=[[Use me or an exact username in this server.
/givecash me 1000   •   /setcash me 0
/giveglove me Aurora   •   /giveall me
/givefinisher me CosmicSnap   •   /givesound me Fahhh
Gloves: Polar Ice, Evergreen, Glacier, Aurora, Asphalt, Nitro, Plasma, Solar Flare, Cosmic, Peppermint
Finishers: CosmicSnap, BoardBreaker]]
local function execute(sender,message)
    if sender.UserId~=OWNER then return end
    local cmd,target,arg=message:match("^/(%w+)%s*([^%s]*)%s*(.-)%s*$")
    if not cmd then return help end
    cmd=cmd:lower()
    if cmd=="commands" then return help end
    target=target:lower():gsub("^@","")
    local p
    for _,player in Players:GetPlayers() do
        if (target=="me" and player==sender) or (target~="me" and player.Name:lower()==target) then p=player break end
    end
    if not p then return "Player not found. Use me or an exact username in this server." end
    local amount,items,summary
    if cmd=="givecash" or cmd=="setcash" then
        if not arg:match("^%d+$") then return "Enter a nonnegative whole cash amount." end
        amount=tonumber(arg)
        if amount>9007199254740991 then return "Amount too large." end
        summary=cmd=="givecash" and "+$"..arg or "Balance set to $"..arg
    elseif cmd=="giveall" and arg=="" then
        items=all summary="All cosmetics unlocked"
    elseif names[cmd] then
        local key=names[cmd][arg:lower():gsub("%s","")]
        if not key then return "Unknown item. Use /commands for the list." end
        items={[key]=true}
        if key=="CosmicSnap" then items.Nova=true end
        summary="Unlocked "..(({Nova="Cosmic Gauntlet",Breakthrough="Board Breaker",Fahh="FAAHH",Mitten="Peppermint"})[key] or key)
    else return help end
    local ok,reason=Economy.grant(p,items,amount,cmd=="setcash")
    if not ok then return reason end
    local suffix=game:GetService("RunService"):IsStudio() and "Studio test only" or "Saved"
    return suffix.." • @"..p.Name.." • "..summary
end
return {execute=execute,aliases=commands,owner=OWNER}