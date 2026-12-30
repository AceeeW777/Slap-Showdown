local Rules={}
function Rules.rate(rebirths,glove,petSum)
    return (1+rebirths)*(glove or 1)*(1+(petSum or 0))
end
function Rules.hit(tier,rebirths,distance,alive,inMatch,elapsed)
    if not alive or inMatch or distance>9 or elapsed<1 or tier<0 or tier>7 or rebirths<tier then return 0 end
    return 2^(tier+1)
end
return Rules
