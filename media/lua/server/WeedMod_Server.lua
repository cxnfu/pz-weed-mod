WeedMod = WeedMod or {}

local lootTables = {
    KitchenCounter = {
        {item = "weedmod_cxnfu.WeedSeeds", chance = 2},
        {item = "weedmod_cxnfu.WeedRollingPapers", chance = 3},
        {item = "weedmod_cxnfu.WeedLighter", chance = 4},
    },
    LivingRoomShelf = {
        {item = "weedmod_cxnfu.WeedBong", chance = 1},
        {item = "weedmod_cxnfu.WeedPipe", chance = 2},
        {item = "weedmod_cxnfu.WeedGrinder", chance = 3},
        {item = "weedmod_cxnfu.WeedStashJar", chance = 2},
    },
    BedroomDresser = {
        {item = "weedmod_cxnfu.WeedJoint", chance = 4},
        {item = "weedmod_cxnfu.WeedBlunt", chance = 2},
        {item = "weedmod_cxnfu.WeedDryBud", chance = 3},
        {item = "weedmod_cxnfu.WeedFilterTips", chance = 5},
    },
    BathroomCabinet = {
        {item = "weedmod_cxnfu.WeedGummy", chance = 4},
        {item = "weedmod_cxnfu.WeedOil", chance = 2},
        {item = "weedmod_cxnfu.WeedTea", chance = 3},
    },
    OfficeDesk = {
        {item = "weedmod_cxnfu.WeedVaporizer", chance = 2},
        {item = "weedmod_cxnfu.WeedScale", chance = 3},
        {item = "weedmod_cxnfu.WeedRollingTray", chance = 2},
    },
    GarageStorage = {
        {item = "weedmod_cxnfu.WeedGrowTent", chance = 1},
        {item = "weedmod_cxnfu.WeedGrowLight", chance = 1},
        {item = "weedmod_cxnfu.WeedFan", chance = 2},
        {item = "weedmod_cxnfu.WeedPot", chance = 3},
        {item = "weedmod_cxnfu.WeedNutrientsGrow", chance = 2},
        {item = "weedmod_cxnfu.WeedNutrientsBloom", chance = 2},
        {item = "weedmod_cxnfu.WeedPHDown", chance = 2},
        {item = "weedmod_cxnfu.WeedPHUp", chance = 2},
        {item = "weedmod_cxnfu.WeedDryingRack", chance = 1},
        {item = "weedmod_cxnfu.WeedPress", chance = 1},
        {item = "weedmod_cxnfu.WeedTrimScissors", chance = 2},
    },
    PharmacyShelf = {
        {item = "weedmod_cxnfu.WeedGummy", chance = 3},
        {item = "weedmod_cxnfu.WeedOil", chance = 2},
        {item = "weedmod_cxnfu.WeedTea", chance = 2},
        {item = "weedmod_cxnfu.WeedButter", chance = 1},
    },
    ConvenienceStore = {
        {item = "weedmod_cxnfu.WeedRollingPapers", chance = 5},
        {item = "weedmod_cxnfu.WeedBluntWraps", chance = 3},
        {item = "weedmod_cxnfu.WeedFilterTips", chance = 4},
        {item = "weedmod_cxnfu.WeedLighter", chance = 4},
    },
    RestaurantKitchen = {
        {item = "weedmod_cxnfu.WeedButter", chance = 2},
        {item = "weedmod_cxnfu.WeedOil", chance = 2},
        {item = "weedmod_cxnfu.WeedBrownie", chance = 1},
        {item = "weedmod_cxnfu.WeedCookie", chance = 2},
    },
    GasStation = {
        {item = "weedmod_cxnfu.WeedRollingPapers", chance = 4},
        {item = "weedmod_cxnfu.WeedBluntWraps", chance = 3},
        {item = "weedmod_cxnfu.WeedLighter", chance = 4},
        {item = "weedmod_cxnfu.WeedJoint", chance = 2},
    },
    PawnShop = {
        {item = "weedmod_cxnfu.WeedBong", chance = 2},
        {item = "weedmod_cxnfu.WeedPipe", chance = 3},
        {item = "weedmod_cxnfu.WeedVaporizer", chance = 1},
        {item = "weedmod_cxnfu.WeedScale", chance = 2},
        {item = "weedmod_cxnfu.WeedGrinder", chance = 2},
    },
    Dispensary = {
        {item = "weedmod_cxnfu.WeedSeeds", chance = 5},
        {item = "weedmod_cxnfu.WeedDryBud", chance = 8},
        {item = "weedmod_cxnfu.WeedJoint", chance = 6},
        {item = "weedmod_cxnfu.WeedBlunt", chance = 4},
        {item = "weedmod_cxnfu.WeedHash", chance = 3},
        {item = "weedmod_cxnfu.WeedRosin", chance = 2},
        {item = "weedmod_cxnfu.WeedShatter", chance = 1},
        {item = "weedmod_cxnfu.WeedBrownie", chance = 4},
        {item = "weedmod_cxnfu.WeedCookie", chance = 5},
        {item = "weedmod_cxnfu.WeedGummy", chance = 6},
        {item = "weedmod_cxnfu.WeedButter", chance = 3},
        {item = "weedmod_cxnfu.WeedOil", chance = 4},
        {item = "weedmod_cxnfu.WeedTea", chance = 3},
        {item = "weedmod_cxnfu.WeedBong", chance = 3},
        {item = "weedmod_cxnfu.WeedPipe", chance = 4},
        {item = "weedmod_cxnfu.WeedVaporizer", chance = 3},
        {item = "weedmod_cxnfu.WeedGrinder", chance = 4},
        {item = "weedmod_cxnfu.WeedScale", chance = 3},
        {item = "weedmod_cxnfu.WeedStashJar", chance = 5},
        {item = "weedmod_cxnfu.WeedGrowTent", chance = 2},
        {item = "weedmod_cxnfu.WeedGrowLight", chance = 2},
        {item = "weedmod_cxnfu.WeedFan", chance = 3},
        {item = "weedmod_cxnfu.WeedPot", chance = 4},
        {item = "weedmod_cxnfu.WeedNutrientsGrow", chance = 3},
        {item = "weedmod_cxnfu.WeedNutrientsBloom", chance = 3},
        {item = "weedmod_cxnfu.WeedPHDown", chance = 2},
        {item = "weedmod_cxnfu.WeedPHUp", chance = 2},
        {item = "weedmod_cxnfu.WeedDryingRack", chance = 2},
        {item = "weedmod_cxnfu.WeedPress", chance = 1},
        {item = "weedmod_cxnfu.WeedTrimScissors", chance = 3},
    },
    ZombieBuddyPointView = {
        {item = "weedmod_cxnfu.WeedSeeds", chance = 10},
        {item = "weedmod_cxnfu.WeedWetBud", chance = 8},
        {item = "weedmod_cxnfu.WeedDryBud", chance = 12},
        {item = "weedmod_cxnfu.WeedJoint", chance = 10},
        {item = "weedmod_cxnfu.WeedBlunt", chance = 6},
        {item = "weedmod_cxnfu.WeedSpliff", chance = 5},
        {item = "weedmod_cxnfu.WeedHash", chance = 4},
        {item = "weedmod_cxnfu.WeedRosin", chance = 3},
        {item = "weedmod_cxnfu.WeedShatter", chance = 2},
        {item = "weedmod_cxnfu.WeedBrownie", chance = 7},
        {item = "weedmod_cxnfu.WeedCookie", chance = 8},
        {item = "weedmod_cxnfu.WeedGummy", chance = 10},
        {item = "weedmod_cxnfu.WeedButter", chance = 5},
        {item = "weedmod_cxnfu.WeedOil", chance = 6},
        {item = "weedmod_cxnfu.WeedTea", chance = 4},
        {item = "weedmod_cxnfu.WeedBong", chance = 4},
        {item = "weedmod_cxnfu.WeedPipe", chance = 5},
        {item = "weedmod_cxnfu.WeedVaporizer", chance = 4},
        {item = "weedmod_cxnfu.WeedGrinder", chance = 6},
        {item = "weedmod_cxnfu.WeedRollingPapers", chance = 8},
        {item = "weedmod_cxnfu.WeedBluntWraps", chance = 5},
        {item = "weedmod_cxnfu.WeedFilterTips", chance = 8},
        {item = "weedmod_cxnfu.WeedRollingTray", chance = 4},
        {item = "weedmod_cxnfu.WeedLighter", chance = 8},
        {item = "weedmod_cxnfu.WeedAshtray", chance = 4},
        {item = "weedmod_cxnfu.WeedStashJar", chance = 6},
        {item = "weedmod_cxnfu.WeedScale", chance = 5},
        {item = "weedmod_cxnfu.WeedGrowTent", chance = 3},
        {item = "weedmod_cxnfu.WeedGrowLight", chance = 3},
        {item = "weedmod_cxnfu.WeedFan", chance = 4},
        {item = "weedmod_cxnfu.WeedPot", chance = 5},
        {item = "weedmod_cxnfu.WeedNutrientsGrow", chance = 4},
        {item = "weedmod_cxnfu.WeedNutrientsBloom", chance = 4},
        {item = "weedmod_cxnfu.WeedPHDown", chance = 3},
        {item = "weedmod_cxnfu.WeedPHUp", chance = 3},
        {item = "weedmod_cxnfu.WeedDryingRack", chance = 3},
        {item = "weedmod_cxnfu.WeedPress", chance = 2},
        {item = "weedmod_cxnfu.WeedTrimScissors", chance = 4},
    },
}

function WeedMod_AddLoot(containerType, container)
    local table = lootTables[containerType]
    if not table then return end
    
    for _, entry in ipairs(table) do
        if ZombRand(100) < entry.chance then
            local count = 1
            if entry.item:find("Seeds") or entry.item:find("Papers") or entry.item:find("Wraps") or entry.item:find("Tips") then
                count = ZombRand(1, 4)
            elseif entry.item:find("Bud") or entry.item:find("Hash") or entry.item:find("Rosin") or entry.item:find("Shatter") then
                count = ZombRand(1, 3)
            end
            container:AddItems(entry.item, count)
        end
    end
end

function WeedMod_OnFillContainer(containerType, container)
    if containerType == "ZombieBuddyPointView" or containerType:find("PointView") then
        WeedMod_AddLoot("ZombieBuddyPointView", container)
    else
        WeedMod_AddLoot(containerType, container)
    end
end

Events.OnFillContainer.Add(WeedModLog.safe("OnFillContainer", WeedMod_OnFillContainer))

local zombieLoot = {
    {item = "weedmod_cxnfu.WeedJoint", chance = 8},
    {item = "weedmod_cxnfu.WeedDryBud", chance = 5},
    {item = "weedmod_cxnfu.WeedLighter", chance = 6},
    {item = "weedmod_cxnfu.WeedRollingPapers", chance = 4},
    {item = "weedmod_cxnfu.WeedGummy", chance = 3},
}

Events.OnZombieDead.Add(WeedModLog.safe("OnZombieDead", function(zombie))
    for _, entry in ipairs(zombieLoot) do
        if ZombRand(100) < entry.chance then
            local square = zombie:getSquare()
            if square then
                square:AddWorldInventoryItem(entry.item, 0, 0, 0)
            end
        end
    end
end))

local vehicleLoot = {
    GloveBox = {
        {item = "weedmod_cxnfu.WeedJoint", chance = 5},
        {item = "weedmod_cxnfu.WeedLighter", chance = 6},
        {item = "weedmod_cxnfu.WeedRollingPapers", chance = 4},
    },
    Trunk = {
        {item = "weedmod_cxnfu.WeedDryBud", chance = 4},
        {item = "weedmod_cxnfu.WeedBong", chance = 1},
        {item = "weedmod_cxnfu.WeedPipe", chance = 2},
        {item = "weedmod_cxnfu.WeedStashJar", chance = 2},
    },
}

Events.OnVehicleCreated.Add(WeedModLog.safe("OnVehicleCreated", function(vehicle))
    local script = vehicle:getScript()
    if not script then return end
    local name = script:getName()
    
    local container = vehicle:getPartById("GloveBox")
    if container and container:getContainer() then
        WeedMod_AddLoot("GloveBox", container:getContainer())
    end
    container = vehicle:getPartById("Trunk")
    if container and container:getContainer() then
        WeedMod_AddLoot("Trunk", container:getContainer())
    end
end))

function WeedMod_IsCompatibleWithZombieBuddy()
    return getActivatedMods():contains("ZombieBuddy") or getActivatedMods():contains("PointView")
end

Events.OnGameBoot.Add(function()
    if WeedMod_IsCompatibleWithZombieBuddy() then
        print("[WeedMod cxnfu] ZombieBuddy/PointView detectado - tablas de loot extendidas activadas")
    end
    print("[WeedMod cxnfu] Server Lua cargado - Build 41/42")
end)