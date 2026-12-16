WeedMod = WeedMod or {}

local lootTables = {
    KitchenCounter = {
        {item = "WeedMod.WeedSeeds", chance = 2},
        {item = "WeedMod.WeedRollingPapers", chance = 3},
        {item = "WeedMod.WeedLighter", chance = 4},
    },
    LivingRoomShelf = {
        {item = "WeedMod.WeedBong", chance = 1},
        {item = "WeedMod.WeedPipe", chance = 2},
        {item = "WeedMod.WeedGrinder", chance = 3},
        {item = "WeedMod.WeedStashJar", chance = 2},
    },
    BedroomDresser = {
        {item = "WeedMod.WeedJoint", chance = 4},
        {item = "WeedMod.WeedBlunt", chance = 2},
        {item = "WeedMod.WeedDryBud", chance = 3},
        {item = "WeedMod.WeedFilterTips", chance = 5},
    },
    BathroomCabinet = {
        {item = "WeedMod.WeedGummy", chance = 4},
        {item = "WeedMod.WeedOil", chance = 2},
        {item = "WeedMod.WeedTea", chance = 3},
    },
    OfficeDesk = {
        {item = "WeedMod.WeedVaporizer", chance = 2},
        {item = "WeedMod.WeedScale", chance = 3},
        {item = "WeedMod.WeedRollingTray", chance = 2},
    },
    GarageStorage = {
        {item = "WeedMod.WeedGrowTent", chance = 1},
        {item = "WeedMod.WeedGrowLight", chance = 1},
        {item = "WeedMod.WeedFan", chance = 2},
        {item = "WeedMod.WeedPot", chance = 3},
        {item = "WeedMod.WeedNutrientsGrow", chance = 2},
        {item = "WeedMod.WeedNutrientsBloom", chance = 2},
        {item = "WeedMod.WeedPHDown", chance = 2},
        {item = "WeedMod.WeedPHUp", chance = 2},
        {item = "WeedMod.WeedDryingRack", chance = 1},
        {item = "WeedMod.WeedPress", chance = 1},
        {item = "WeedMod.WeedTrimScissors", chance = 2},
    },
    PharmacyShelf = {
        {item = "WeedMod.WeedGummy", chance = 3},
        {item = "WeedMod.WeedOil", chance = 2},
        {item = "WeedMod.WeedTea", chance = 2},
        {item = "WeedMod.WeedButter", chance = 1},
    },
    ConvenienceStore = {
        {item = "WeedMod.WeedRollingPapers", chance = 5},
        {item = "WeedMod.WeedBluntWraps", chance = 3},
        {item = "WeedMod.WeedFilterTips", chance = 4},
        {item = "WeedMod.WeedLighter", chance = 4},
    },
    RestaurantKitchen = {
        {item = "WeedMod.WeedButter", chance = 2},
        {item = "WeedMod.WeedOil", chance = 2},
        {item = "WeedMod.WeedBrownie", chance = 1},
        {item = "WeedMod.WeedCookie", chance = 2},
    },
    GasStation = {
        {item = "WeedMod.WeedRollingPapers", chance = 4},
        {item = "WeedMod.WeedBluntWraps", chance = 3},
        {item = "WeedMod.WeedLighter", chance = 4},
        {item = "WeedMod.WeedJoint", chance = 2},
    },
    PawnShop = {
        {item = "WeedMod.WeedBong", chance = 2},
        {item = "WeedMod.WeedPipe", chance = 3},
        {item = "WeedMod.WeedVaporizer", chance = 1},
        {item = "WeedMod.WeedScale", chance = 2},
        {item = "WeedMod.WeedGrinder", chance = 2},
    },
    Dispensary = {
        {item = "WeedMod.WeedSeeds", chance = 5},
        {item = "WeedMod.WeedDryBud", chance = 8},
        {item = "WeedMod.WeedJoint", chance = 6},
        {item = "WeedMod.WeedBlunt", chance = 4},
        {item = "WeedMod.WeedHash", chance = 3},
        {item = "WeedMod.WeedRosin", chance = 2},
        {item = "WeedMod.WeedShatter", chance = 1},
        {item = "WeedMod.WeedBrownie", chance = 4},
        {item = "WeedMod.WeedCookie", chance = 5},
        {item = "WeedMod.WeedGummy", chance = 6},
        {item = "WeedMod.WeedButter", chance = 3},
        {item = "WeedMod.WeedOil", chance = 4},
        {item = "WeedMod.WeedTea", chance = 3},
        {item = "WeedMod.WeedBong", chance = 3},
        {item = "WeedMod.WeedPipe", chance = 4},
        {item = "WeedMod.WeedVaporizer", chance = 3},
        {item = "WeedMod.WeedGrinder", chance = 4},
        {item = "WeedMod.WeedScale", chance = 3},
        {item = "WeedMod.WeedStashJar", chance = 5},
        {item = "WeedMod.WeedGrowTent", chance = 2},
        {item = "WeedMod.WeedGrowLight", chance = 2},
        {item = "WeedMod.WeedFan", chance = 3},
        {item = "WeedMod.WeedPot", chance = 4},
        {item = "WeedMod.WeedNutrientsGrow", chance = 3},
        {item = "WeedMod.WeedNutrientsBloom", chance = 3},
        {item = "WeedMod.WeedPHDown", chance = 2},
        {item = "WeedMod.WeedPHUp", chance = 2},
        {item = "WeedMod.WeedDryingRack", chance = 2},
        {item = "WeedMod.WeedPress", chance = 1},
        {item = "WeedMod.WeedTrimScissors", chance = 3},
    },
    ZombieBuddyPointView = {
        {item = "WeedMod.WeedSeeds", chance = 10},
        {item = "WeedMod.WeedWetBud", chance = 8},
        {item = "WeedMod.WeedDryBud", chance = 12},
        {item = "WeedMod.WeedJoint", chance = 10},
        {item = "WeedMod.WeedBlunt", chance = 6},
        {item = "WeedMod.WeedSpliff", chance = 5},
        {item = "WeedMod.WeedHash", chance = 4},
        {item = "WeedMod.WeedRosin", chance = 3},
        {item = "WeedMod.WeedShatter", chance = 2},
        {item = "WeedMod.WeedBrownie", chance = 7},
        {item = "WeedMod.WeedCookie", chance = 8},
        {item = "WeedMod.WeedGummy", chance = 10},
        {item = "WeedMod.WeedButter", chance = 5},
        {item = "WeedMod.WeedOil", chance = 6},
        {item = "WeedMod.WeedTea", chance = 4},
        {item = "WeedMod.WeedBong", chance = 4},
        {item = "WeedMod.WeedPipe", chance = 5},
        {item = "WeedMod.WeedVaporizer", chance = 4},
        {item = "WeedMod.WeedGrinder", chance = 6},
        {item = "WeedMod.WeedRollingPapers", chance = 8},
        {item = "WeedMod.WeedBluntWraps", chance = 5},
        {item = "WeedMod.WeedFilterTips", chance = 8},
        {item = "WeedMod.WeedRollingTray", chance = 4},
        {item = "WeedMod.WeedLighter", chance = 8},
        {item = "WeedMod.WeedAshtray", chance = 4},
        {item = "WeedMod.WeedStashJar", chance = 6},
        {item = "WeedMod.WeedScale", chance = 5},
        {item = "WeedMod.WeedGrowTent", chance = 3},
        {item = "WeedMod.WeedGrowLight", chance = 3},
        {item = "WeedMod.WeedFan", chance = 4},
        {item = "WeedMod.WeedPot", chance = 5},
        {item = "WeedMod.WeedNutrientsGrow", chance = 4},
        {item = "WeedMod.WeedNutrientsBloom", chance = 4},
        {item = "WeedMod.WeedPHDown", chance = 3},
        {item = "WeedMod.WeedPHUp", chance = 3},
        {item = "WeedMod.WeedDryingRack", chance = 3},
        {item = "WeedMod.WeedPress", chance = 2},
        {item = "WeedMod.WeedTrimScissors", chance = 4},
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

Events.OnFillContainer.Add(WeedMod_OnFillContainer)

local zombieLoot = {
    {item = "WeedMod.WeedJoint", chance = 8},
    {item = "WeedMod.WeedDryBud", chance = 5},
    {item = "WeedMod.WeedLighter", chance = 6},
    {item = "WeedMod.WeedRollingPapers", chance = 4},
    {item = "WeedMod.WeedGummy", chance = 3},
}

Events.OnZombieDead.Add(function(zombie)
    for _, entry in ipairs(zombieLoot) do
        if ZombRand(100) < entry.chance then
            local square = zombie:getSquare()
            if square then
                square:AddWorldInventoryItem(entry.item, 0, 0, 0)
            end
        end
    end
end)

local vehicleLoot = {
    GloveBox = {
        {item = "WeedMod.WeedJoint", chance = 5},
        {item = "WeedMod.WeedLighter", chance = 6},
        {item = "WeedMod.WeedRollingPapers", chance = 4},
    },
    Trunk = {
        {item = "WeedMod.WeedDryBud", chance = 4},
        {item = "WeedMod.WeedBong", chance = 1},
        {item = "WeedMod.WeedPipe", chance = 2},
        {item = "WeedMod.WeedStashJar", chance = 2},
    },
}

Events.OnVehicleCreated.Add(function(vehicle)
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
end)

function WeedMod_IsCompatibleWithZombieBuddy()
    return getActivatedMods():contains("ZombieBuddy") or getActivatedMods():contains("PointView")
end

Events.OnGameBoot.Add(function()
    if WeedMod_IsCompatibleWithZombieBuddy() then
        print("[WeedMod cxnfu] ZombieBuddy/PointView detectado - tablas de loot extendidas activadas")
    end
    print("[WeedMod cxnfu] Server Lua cargado - Build 41/42")
end)