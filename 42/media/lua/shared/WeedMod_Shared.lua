WeedMod = WeedMod or {}

local function applyEffects(player, unhappy, stress, fatigue, hunger, pain, thirst)
    local bodyDamage = player:getBodyDamage()
    local stats = player:getStats()
    
    if unhappy then stats:setUnhappyness(math.max(0, stats:getUnhappyness() + unhappy)) end
    if stress then stats:setStress(math.max(0, stats:getStress() + stress)) end
    if fatigue then stats:setFatigue(math.min(1, stats:getFatigue() + fatigue)) end
    if hunger then bodyDamage:setFoodLevel(math.min(100, bodyDamage:getFoodLevel() + hunger)) end
    if pain then
        for i=0, bodyDamage:getBodyParts():size()-1 do
            local bp = bodyDamage:getBodyParts():get(i)
            bp:setAdditionalPain(math.max(0, bp:getAdditionalPain() + pain))
        end
    end
    if thirst then stats:setThirst(math.max(0, stats:getThirst() + thirst)) end
end

function WeedMod_OnSmokeJoint(item, player, uses)
    applyEffects(player, -15, -30, 0.15, 8, -15, -5)
    player:Say("*fuma un porro*")
end

function WeedMod_OnSmokeBlunt(item, player, uses)
    applyEffects(player, -20, -40, 0.2, 12, -20, -8)
    player:Say("*fuma un blunt*")
end

function WeedMod_OnSmokeSpliff(item, player, uses)
    applyEffects(player, -10, -25, 0.1, 6, -10, -4)
    player:Say("*fuma un spliff*")
end

function WeedMod_OnSmokeBong(item, player, uses)
    applyEffects(player, -25, -50, 0.3, 15, -30, -10)
    player:Say("*toma una calada del bong*")
end

function WeedMod_OnSmokePipe(item, player, uses)
    applyEffects(player, -18, -35, 0.2, 10, -18, -6)
    player:Say("*fuma en pipeta*")
end

function WeedMod_OnSmokeVape(item, player, uses)
    applyEffects(player, -22, -45, 0.25, 12, -25, -5)
    player:Say("*vaporiza*")
end

function WeedMod_OnSmokeHash(item, player, uses)
    applyEffects(player, -30, -55, 0.35, 20, -40, -12)
    player:Say("*fuma hachís*")
end

function WeedMod_OnSmokeRosin(item, player, uses)
    applyEffects(player, -35, -60, 0.4, 25, -45, -15)
    player:Say("*dab de rosin*")
end

function WeedMod_OnSmokeShatter(item, player, uses)
    applyEffects(player, -40, -65, 0.45, 30, -50, -18)
    player:Say("*dab de shatter*")
end

function WeedMod_OnEatEdible(item, player, uses)
    local bd = player:getBodyDamage()
    local stats = player:getStats()
    
    local hunger = item:getHungerChange()
    local unhappy = item:getUnhappyChange()
    local stress = item:getStressChange()
    local fatigue = item:getFatigueChange()
    local pain = item:getPainReduction() or 0
    local thirst = item:getThirstChange() or 0
    
    if hunger then bd:setFoodLevel(math.min(100, bd:getFoodLevel() - hunger)) end
    if unhappy then stats:setUnhappyness(math.max(0, stats:getUnhappyness() + unhappy)) end
    if stress then stats:setStress(math.max(0, stats:getStress() + stress)) end
    if fatigue then stats:setFatigue(math.min(1, stats:getFatigue() + fatigue)) end
    if pain then
        for i=0, bd:getBodyParts():size()-1 do
            local bp = bd:getBodyParts():get(i)
            bp:setAdditionalPain(math.max(0, bp:getAdditionalPain() + pain))
        end
    end
    if thirst then stats:setThirst(math.max(0, stats:getThirst() + thirst)) end
    
    player:Say("*come " .. item:getDisplayName() .. "*")
end

function WeedMod_OnCreateButter(items, result, player)
    player:getXp():AddXP(Perks.Cooking, 5)
end

function WeedMod_OnCreateOil(items, result, player)
    player:getXp():AddXP(Perks.Cooking, 3)
end

function WeedMod_OnCreateBrownie(items, result, player)
    player:getXp():AddXP(Perks.Cooking, 8)
end

function WeedMod_OnCreateCookie(items, result, player)
    player:getXp():AddXP(Perks.Cooking, 5)
end

function WeedMod_OnCreateGummy(items, result, player)
    player:getXp():AddXP(Perks.Cooking, 4)
end

function WeedMod_OnCreateTea(items, result, player)
    player:getXp():AddXP(Perks.Cooking, 2)
end

function WeedMod_OnRollJoint(items, result, player)
    player:getXp():AddXP(Perks.Doctor, 1)
end

function WeedMod_OnRollBlunt(items, result, player)
    player:getXp():AddXP(Perks.Doctor, 2)
end

function WeedMod_OnRollSpliff(items, result, player)
    player:getXp():AddXP(Perks.Doctor, 1)
end

function WeedMod_OnGrindWeed(items, result, player)
    player:getXp():AddXP(Perks.Farming, 1)
end

function WeedMod_OnDryWeed(items, result, player)
    player:getXp():AddXP(Perks.Farming, 3)
end

function WeedMod_OnMakeHash(items, result, player)
    player:getXp():AddXP(Perks.Doctor, 5)
end

function WeedMod_OnPressRosin(items, result, player)
    player:getXp():AddXP(Perks.Doctor, 3)
end

function WeedMod_OnMakeShatter(items, result, player)
    player:getXp():AddXP(Perks.Doctor, 8)
end

function WeedMod_OnBuildGrowTent(items, result, player)
    player:getXp():AddXP(Perks.Woodwork, 3)
    player:getXp():AddXP(Perks.MetalWelding, 2)
end

function WeedMod_OnBuildDryingRack(items, result, player)
    player:getXp():AddXP(Perks.Woodwork, 2)
end

Events.OnGameBoot.Add(function()
    print("[WeedMod cxnfu] Cargado - Build 41/42 compatible")
end)

-- ============================================================
-- Callbacks OnCreate para Build 42 (craftRecipe)
-- En B42 el OnCreate de un craftRecipe se escribe como ruta Lua
-- con puntos (OnCreate = WeedModRecipeCode.OnCreate.<Receta>) y la
-- funcion recibe (craftRecipeData, character), a diferencia del
-- OnCreate legacy de B41, que recibe (items, result, player).
-- Las funciones legacy WeedMod_OnCreate* de arriba solo otorgan XP,
-- asi que estas envolturas las reutilizan tal cual con el personaje
-- de B42. Las recetas legacy de B41 siguen usando las originales.
-- ============================================================
WeedModRecipeCode = WeedModRecipeCode or {}
WeedModRecipeCode.OnCreate = WeedModRecipeCode.OnCreate or {}

local function WeedMod_AsB42OnCreate(legacyFn)
    return function(craftRecipeData, character)
        if character then
            legacyFn(nil, nil, character)
        end
    end
end

WeedModRecipeCode.OnCreate.MakeWeedButter = WeedMod_AsB42OnCreate(WeedMod_OnCreateButter)
WeedModRecipeCode.OnCreate.MakeWeedOil = WeedMod_AsB42OnCreate(WeedMod_OnCreateOil)
WeedModRecipeCode.OnCreate.MakeWeedBrownie = WeedMod_AsB42OnCreate(WeedMod_OnCreateBrownie)
WeedModRecipeCode.OnCreate.MakeWeedCookie = WeedMod_AsB42OnCreate(WeedMod_OnCreateCookie)
WeedModRecipeCode.OnCreate.MakeWeedGummy = WeedMod_AsB42OnCreate(WeedMod_OnCreateGummy)
WeedModRecipeCode.OnCreate.MakeWeedTea = WeedMod_AsB42OnCreate(WeedMod_OnCreateTea)
WeedModRecipeCode.OnCreate.RollJoint = WeedMod_AsB42OnCreate(WeedMod_OnRollJoint)
WeedModRecipeCode.OnCreate.RollBlunt = WeedMod_AsB42OnCreate(WeedMod_OnRollBlunt)
WeedModRecipeCode.OnCreate.RollSpliff = WeedMod_AsB42OnCreate(WeedMod_OnRollSpliff)
WeedModRecipeCode.OnCreate.GrindWeed = WeedMod_AsB42OnCreate(WeedMod_OnGrindWeed)
WeedModRecipeCode.OnCreate.DryWeed = WeedMod_AsB42OnCreate(WeedMod_OnDryWeed)
WeedModRecipeCode.OnCreate.MakeHash = WeedMod_AsB42OnCreate(WeedMod_OnMakeHash)
WeedModRecipeCode.OnCreate.PressRosin = WeedMod_AsB42OnCreate(WeedMod_OnPressRosin)
WeedModRecipeCode.OnCreate.MakeShatter = WeedMod_AsB42OnCreate(WeedMod_OnMakeShatter)
WeedModRecipeCode.OnCreate.BuildGrowTent = WeedMod_AsB42OnCreate(WeedMod_OnBuildGrowTent)
WeedModRecipeCode.OnCreate.BuildDryingRack = WeedMod_AsB42OnCreate(WeedMod_OnBuildDryingRack)
