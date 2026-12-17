WeedMod = WeedMod or {}

local function playSmokeEffect(player, color)
    local emitter = IsoFireManager.StartEmitter(player:getSquare(), 0, 0, 0, 0.3, 0.3, 0.3, 0.5, 1, 0.1, 0.1, 0.1, 0.2, 0.05, 0.05, 0.05, 0.1)
    if emitter then
        emitter:setColor(color.r, color.g, color.b)
        emitter:setLifeTime(60)
    end
end

function WeedMod_OnSmokeJoint(item, player, uses)
    playSmokeEffect(player, {r=0.8, g=0.7, b=0.5})
    player:playSound("LightCigarette")
    HaloTextHelper.addTextWithArrow(player, getText("UI_WeedMod_Effect_Relaxed"), true, 0.2, 0.8, 0.2)
end

function WeedMod_OnSmokeBlunt(item, player, uses)
    playSmokeEffect(player, {r=0.6, g=0.4, b=0.2})
    player:playSound("LightCigarette")
    HaloTextHelper.addTextWithArrow(player, getText("UI_WeedMod_Effect_Heavy"), true, 0.3, 0.7, 0.2)
end

function WeedMod_OnSmokeSpliff(item, player, uses)
    playSmokeEffect(player, {r=0.7, g=0.6, b=0.4})
    player:playSound("LightCigarette")
    HaloTextHelper.addTextWithArrow(player, getText("UI_WeedMod_Effect_Balanced"), true, 0.25, 0.75, 0.25)
end

function WeedMod_OnSmokeBong(item, player, uses)
    playSmokeEffect(player, {r=0.9, g=0.8, b=0.6})
    player:playSound("DrinkFromBottle")
    HaloTextHelper.addTextWithArrow(player, getText("UI_WeedMod_Effect_Intense"), true, 0.4, 0.6, 0.3)
end

function WeedMod_OnSmokePipe(item, player, uses)
    playSmokeEffect(player, {r=0.75, g=0.65, b=0.45})
    player:playSound("LightCigarette")
    HaloTextHelper.addTextWithArrow(player, getText("UI_WeedMod_Effect_Smooth"), true, 0.3, 0.7, 0.3)
end

function WeedMod_OnSmokeVape(item, player, uses)
    playSmokeEffect(player, {r=0.85, g=0.85, b=0.7})
    player:playSound("DrinkFromBottle")
    HaloTextHelper.addTextWithArrow(player, getText("UI_WeedMod_Effect_Clean"), true, 0.35, 0.65, 0.3)
end

function WeedMod_OnSmokeHash(item, player, uses)
    playSmokeEffect(player, {r=0.5, g=0.35, b=0.2})
    player:playSound("LightCigarette")
    HaloTextHelper.addTextWithArrow(player, getText("UI_WeedMod_Effect_Potent"), true, 0.45, 0.55, 0.35)
end

function WeedMod_OnSmokeRosin(item, player, uses)
    playSmokeEffect(player, {r=0.95, g=0.85, b=0.5})
    player:playSound("DrinkFromBottle")
    HaloTextHelper.addTextWithArrow(player, getText("UI_WeedMod_Effect_Flavorful"), true, 0.5, 0.5, 0.4)
end

function WeedMod_OnSmokeShatter(item, player, uses)
    playSmokeEffect(player, {r=1.0, g=0.9, b=0.6})
    player:playSound("DrinkFromBottle")
    HaloTextHelper.addTextWithArrow(player, getText("UI_WeedMod_Effect_Shatter"), true, 0.55, 0.45, 0.45)
end

function WeedMod_OnEatEdible(item, player, uses)
    player:playSound("Eating")
    HaloTextHelper.addTextWithArrow(player, getText("UI_WeedMod_Effect_Edible"), true, 0.2, 0.8, 0.4)
end

Events.OnCreatePlayer.Add(WeedModLog.safe("OnCreatePlayer", function(playerNum, player))
    player:getModData().weedMod_tolerance = 0
    player:getModData().weedMod_lastSmoke = 0
end))

Events.OnPlayerUpdate.Add(WeedModLog.safe("OnPlayerUpdate", function(player))
    local md = player:getModData()
    if md.weedMod_tolerance and md.weedMod_tolerance > 0 then
        md.weedMod_tolerance = math.max(0, md.weedMod_tolerance - 0.0001)
    end
    if md.weedMod_lastSmoke and md.weedMod_lastSmoke > 0 then
        md.weedMod_lastSmoke = md.weedMod_lastSmoke - 1
    end
end))

local function getToleranceMultiplier(player)
    return 1 - (player:getModData().weedMod_tolerance or 0) * 0.5
end

local original_applyEffects = applyEffects
function applyEffects(player, unhappy, stress, fatigue, hunger, pain, thirst)
    local mult = getToleranceMultiplier(player)
    original_applyEffects(player, 
        unhappy and unhappy * mult,
        stress and stress * mult,
        fatigue and fatigue * mult,
        hunger and hunger * mult,
        pain and pain * mult,
        thirst and thirst * mult
    )
    player:getModData().weedMod_tolerance = math.min(1, (player:getModData().weedMod_tolerance or 0) + 0.02)
    player:getModData().weedMod_lastSmoke = 1200
end