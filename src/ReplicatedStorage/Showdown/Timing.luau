local Rules = {}
function Rules.position(elapsed, period)
    return 1-math.abs(2*(elapsed/period%1)-1)
end
function Rules.layout(rng,width)
    local yellowStart=rng:NextInteger(2,28)
    local greenStart=yellowStart+rng:NextInteger(2,68-math.round((width or .10)*100))
    return yellowStart/100,greenStart/100
end
function Rules.score(x,yellowStart,greenStart,width)
    if x==nil then return "Miss",0 end
    if x>=greenStart and x<greenStart+(width or .10) then return "Perfect",30 end
    if x>=yellowStart and x<yellowStart+.70 then return "Good",20 end
    return "Weak",10
end
function Rules.block(x,y,g,width,damage)
    local grade=Rules.score(x,y,g,width)
    local fraction=grade=="Perfect" and .5 or grade=="Good" and .2 or 0
    return grade,math.round(damage*fraction)
end
return Rules