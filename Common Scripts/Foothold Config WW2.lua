-- Version V1.0.8
-- ** CHANGE LOG **
--
-- Added CsarPilotSpawnWithoutCreditsChance,  - V1.0.3
-- Added CasDifficulty setting Advanced settings. - V1.0.3
-- Added SeadDifficulty setting with Advanced settings. - V1.0.3
-- Added RunwayStrikeDifficulty setting Advanced settings. - V1.0.3
-- Added MH-60R. Added CSAR Restore amounts - V1.0.4.
-- Added Escort allowed plane types. Added DisableMantis option. - V1.0.5
-- Added FootholdLocale language option. - V1.0.6
-- Added load error message for the config. - V1.0.7
-- Added support for Foothold WW2.lua
-- Use Notepad++ and use compare tool to see the changes.
--
--
-- DO NOT TOUCH THIS BLOCK
--
local savePath = (lfs and lfs.writedir and (lfs.writedir() .. "Missions\\Saves")) or nil
local saveFile = "Foothold Config WW2.lua"
local externalConfigChunk = nil
-- Add new top-level config tables here so an omitted external table triggers the warning.
FootholdConfigTrackedTableNames = {
    "AdminCommandAliases",
    "CapLimitStages",
    "RedCasLimitStages",
    "RedRunwayStrikeLimitStages",
    "BlueCapSupportStages",
    "BlueCasSupportStages",
    "BlueCapPlaneEnabled",
    "BlueCasPlaneEnabled",
    "AddWeightToPlaneRed",
    "AddWeightToPlaneBlue",
    "CapCountIgnoreTypes",
    "RedCasCountIgnoreTypes",
    "BlueCasCountIgnoreTypes",
    "RedReactiveConfig",
    "MessageOfTheDay",
    "CallsignOverrides",
    "AllowedToCarrySupplies",
    "AvailableShopItems",
    "ShopPrices",
    "ShopRankRequirements",
    "RewardContribution",
    "AllowedCsar",
    "AllowedFlightTimeReward",
    "ewrs_specialPlaneTypes",
    "AllowedWW2Planes",
    "AllowedWW2RedPlanes",
}
-- Add new top-level scalar settings here so an omitted external setting triggers the warning.
FootholdConfigTrackedScalarNames = {
    "MaxRedGroundGroupsPerZone",
    "MaxBlueGroundGroupsPerZone",
    "DisableZonePatrol",
    "AdminCommands",
    "ewrs_enabled",
    "EnableWingMan",
    "WingManMaxPlayers",
    "WingManCost",
    "PlayerZoneSuppliesConsumeStock",
    "ZoneCaptureBuildSeconds",
    "NormalSupplyCapacity",
    "WarehouseSupplyCapacity",
    "ExtraRedRepairTimeLowPlayerCountPercent",
}

local function applyExternalConfigWithFallbackWarning()
    local internalTableDefaults = {}
    for _, tableName in ipairs(FootholdConfigTrackedTableNames) do
        internalTableDefaults[tableName] = _G[tableName]
    end
    local trackedScalarNames = FootholdConfigTrackedScalarNames

    local externalAssignments = {}
    local externalEnvironment = setmetatable({}, {
        __index = _G,
        __newindex = function(_, key, value)
            externalAssignments[key] = true
            rawset(_G, key, value)
        end,
    })
    setfenv(externalConfigChunk, externalEnvironment)
    externalConfigChunk()
    setfenv(externalConfigChunk, _G)

    local missingConfigNames = {}
    for tableName, internalDefault in pairs(internalTableDefaults) do
        if _G[tableName] == internalDefault then
            missingConfigNames[#missingConfigNames + 1] = tableName
        end
    end
    for _, settingName in ipairs(trackedScalarNames) do
        if not externalAssignments[settingName] then
            missingConfigNames[#missingConfigNames + 1] = settingName
        end
    end
    if #missingConfigNames == 0 then return end
    table.sort(missingConfigNames)

    env.warning("[FOOTHOLD_CONFIG_EXTERNAL_OUTDATED] External Foothold config is outdated. Internal defaults were applied for: " .. table.concat(missingConfigNames, ", "))

    local warningCount = 0
    SCHEDULER:New(nil, function()
        warningCount = warningCount + 1
        trigger.action.outText(FootholdLocalization:Get("FOOTHOLD_CONFIG_EXTERNAL_OUTDATED"), 9)
        if warningCount >= 12 then return false end
    end, {}, 1, 10)
end

local function reportFootholdConfigLoadError(err)
    FootholdConfigLoadError = tostring(err or "unknown error")
    env.info("Foothold config external load failed: " .. FootholdConfigLoadError)
    if not FootholdConfigLoadErrorSchedulerStarted then
        FootholdConfigLoadErrorSchedulerStarted = true
        SCHEDULER:New(nil, function()
            trigger.action.outText("FOOTHOLD CONFIG ERROR: Foothold config did not load correctly, Check syntax.", 30)
        end, {}, 1, 30)
    end
end

if savePath and not FootholdConfigLoaded and UTILS.CheckFileExists(savePath, saveFile) then
    local externalConfigPath = savePath .. "\\" .. saveFile
    local chunk, err = loadfile(externalConfigPath)
    if chunk then
        externalConfigChunk = chunk
    else
        reportFootholdConfigLoadError(err)
    end
end

if externalConfigChunk then
    FootholdConfigLoaded = true
    FootholdConfigLoadedOk = nil
end
--
-- End of do not touch
--
-- ============================================================================
-- Mission options
-- ============================================================================

-- Global language use for Foothold.
-- This does not set the menu's language as it can be changed in the players radio menu.
-- This will be the language used for on screen messages and other global text.
-- Set FootholdLocale to one of:
--   "EN"    English
--   "DE"    German / Deutsch
--   "FR"    French / Français
--   "ES"    Spanish / Español
--   "RU"    Russian / Русский
--   "PT-BR" Brazilian Portuguese / Português (Brasil)
--   "TR"    Turkish / Türkçe
--   "IT"    Italian / Italiano
--   "zh-CN" Simplified Chinese (Mainland China) / 简体中文
--   "zh-TW" Traditional Chinese (Taiwan) / 繁體中文
FootholdLocale = "EN"
if FootholdLocalization then
    FootholdLocalization:SetLocale(FootholdLocale)
end
 
-- When the mission is completed, if you want the server to restart automatically and reset everything, then set this to true.
-- If false, you will have a menu where you can choose to restart the mission. 
AutoRestart = false

-- PVE_Only is a flag where you can decide if you want to disable players from spawning in red zones.
-- This is when the player chooses Red coalition.
PVE_Only = false -- If true, players can not spawn in red coalition zones.

-- If true, when players die their coalition loses 100 credits per death.
CreditLosewhenKilled = false

-- If you want to change the amount, you can do it here.
CreditLosewhenKilledAmount = 100

-- If true, when players die they lose 100 rank credits (only if RankingSystem == true).
RankLoseWhenKilled = true

-- If you want to change the amount, you can do it here.
RankLoseWhenKilledAmount = 100

-- If true, loads enhanced bomb blast effects (may cause stutters).
SplashDamage = true -- true by default in Normandy.

ShowKills = false -- If true, show Foothold kill messages.

-- If true, limit shop purchases by personal credits earned (rank gates):
--   >  250 cost requires   100 earned
--   > 1000 cost requires  1000 earned
--   > 2000 cost requires  2000 earned
--   > 3000 cost requires  3000 earned
StoreLimit = false

-- If false, everyone can access the full shop.
RankingSystem = true

-- friendly fire ranking penalty
FriendlyFireRankPenalty = 500

-- ============================================================================
-- Difficulty
-- ============================================================================
GlobalSettings = GlobalSettings or {}
-- Foothold non-supply spawn/respawn speed scaling.
-- This multiplier affects AI attack and patrol mission timers.
-- 1.0 = normal speed
-- 0.5 = twice as fast
-- 1.5 = 50% slower
--
-- [1] = RED coalition
-- [2] = BLUE coalition
-- @gui label="AI Spawn Speed Scaling" editor="sideMultiplier" min="0.10" max="5.00" step="0.05"
GlobalSettings.difficultyScaling = { [1]=1.0, [2]=1.0 }




RedReactiveDifficulty   = "medium" -- RED reactive counterpressure difficulty.

-- ============================================================================
-- Ground Units
-- ============================================================================
-- Performance — Set a lower cap on Red ground groups per zone for a fresh Normandy campaign.
-- Each group can contain several units. Restarting with an existing save keeps its garrisons.
-- Choose 3 to 6. Each zone still rolls within its own range, so some get fewer groups.
-- @gui label="Ground Units Max Groups at Each Zone" validValues="3=3 | 4=4 | 5=5 | 6=6"
MaxRedGroundGroupsPerZone = 6

-- Performance — Set a lower cap on ground groups in newly generated Blue PvE garrisons.
-- Each group can contain several units. Restarting with an existing save keeps its garrisons.
-- Each zone keeps its own range. Raising the limit does not add groups.
-- Highest totals currently used by map (groups per zone)
-- Normandy: 4
-- Selecting 3 caps zones that can generate 4 groups at 3.
-- Fixed defenses, static structures and paid upgrades keep their normal rules. This cap applies in PvE only.
-- @gui label="Blue Ground Units Max Groups at Each Zone" validValues="1=1 | 2=2 | 3=3 | 4=4"
MaxBlueGroundGroupsPerZone = 4

-- Performance — Turn off routine ground patrols to reduce AI movement in zones.
-- Set this to true and restart the mission. It applies to existing PvE and PvP campaigns.
-- Ground groups can still receive other orders. Naval patrols and mission-completion checks continue.
-- @gui label="Disable ground patrolling groups in zone"
DisableZonePatrol = false

-- Valid: "Average", "Good", "High", "Excellent", "Random" (case-insensitive). Unknown values become "High".
RedAiGroundSkill        = "Excellent" -- AI skill used for spawned RED zone ground defenses (MOOSE SPAWN:InitSkill).

-- Valid: "Average", "Good", "High", "Excellent", "Random" (case-insensitive). Unknown values become "High".
BlueAiGroundSkill       = "Excellent" -- AI skill used for spawned BLUE zone ground defenses (MOOSE SPAWN:InitSkill).

-- ============================================================================
-- AI Flights
-- ============================================================================

-- @gui label="Red AI Plane Skill" validValues="Average=Average | Good=Good | High=High | Excellent=Excellent | Random=Random"
AiPlaneSkill            = "Random" -- AI skill used for spawned airplanes Red only (MOOSE SPAWN:InitSkill).

-- Valid values: "easy" | "medium" | "hard"
-- Here, you can adjust how many cap should spawn. medium, is the default (Balanaced)
CapDifficulty           = "medium" -- RED CAP amount.  This can be further custommized in the advance section.
CasDifficulty           = "medium" -- RED CAS amount.  This can be further custommized in the advance section.

RunwayStrikeDifficulty  = "medium" -- RED RUNWAYSTRIKE amount.  This can be further custommized in the advance section.

FriendlyCapSupport      = "medium" -- BLUE CAP support limit. This can be further custommized in the advance section.
FriendlyCasSupport      = "medium" -- BLUE CAS support limit.  This can be further custommized in the advance section.

-- ============================================================================
-- Difficulty advanced
-- ============================================================================

-- The "amount" field in the case of CAP, 1 amount equals to 1 CAP Patrol and 1 CAP Attack. so 1 amount equal 2 groups.
-- players in the table below are counted as active players if they are not in the CapCountIgnoreTypes.
-- @gui label="RED CAP Limit"
-- @gui linkedSetting="CapDifficulty"
-- @gui installPolicy="keepTable"
CapLimitStages = {
	easy = {
		{ player = 0,   amount = 0 },
		{ player = 1,   amount = 1 },
		{ player = 2,   amount = 1 },
		{ player = 3,   amount = 2 },
		{ player = 4,   amount = 3 },
		{ player = 6,   amount = 4 },
		{ player = 10,  amount = 5 },
		{ player = 999, amount = 6 },
	},
	medium = {
		{ player = 0,   amount = 1 },
		{ player = 1,   amount = 1 },
		{ player = 2, amount = 1 },
		{ player = 3, amount = 2 },
		{ player = 4, amount = 2 },
		{ player = 5, amount = 3 },
		{ player = 9,   amount = 5 },
		{ player = 10,  amount = 6 },
		{ player = 999, amount = 7 },
	},
	hard = {
		{ player = 0,   amount = 1 },
		{ player = 1,   amount = 2 },
		{ player = 2,   amount = 3 },
		{ player = 3,   amount = 4 },
		{ player = 4,   amount = 5 },
		{ player = 6,   amount = 5 },
		{ player = 9,   amount = 6 },
		{ player = 10,  amount = 7 },
		{ player = 999, amount = 8 },
	},
}

-- Advance settings for CasDifficulty.
-- Players in the table below are counted as active players if they are not in the RedCasCountIgnoreTypes.
-- The "amount" field in the table below is the amount of CAS flights that can be active at the same time.
-- @gui label="RED CAS Limit"
-- @gui linkedSetting="CasDifficulty"
-- @gui installPolicy="keepTable"
RedCasLimitStages = {
	easy = {
		{ player = 0,   amount = 0 },
		{ player = 1,   amount = 0 },
		{ player = 2,   amount = 1 },
		{ player = 3,   amount = 1 },
		{ player = 4,   amount = 2 },
		{ player = 5,   amount = 2 },
		{ player = 999, amount = 3 },
	},
	medium = {
		{ player = 0,   amount = 1 },
		{ player = 1,   amount = 1 },
		{ player = 2, amount = 1 },
		{ player = 3,   amount = 2 },
		{ player = 4,   amount = 3 },
		{ player = 5,   amount = 3 },
		{ player = 9,   amount = 4 },
		{ player = 999, amount = 4 },
	},
	hard = {
		{ player = 0,   amount = 1 },
		{ player = 1,   amount = 2 },
		{ player = 2,   amount = 2 },
		{ player = 3,   amount = 3 },
		{ player = 4,   amount = 4 },
		{ player = 5,   amount = 4 },
		{ player = 9,   amount = 6 },
		{ player = 999, amount = 7 },
	},
}

-- Advance settings for RunwayStrikeDifficulty.
-- Players in the table below are counted as active players if they are not in the RedCasCountIgnoreTypes.
-- The "amount" field in the table below is the amount of Runway Strike flights that can be active at the same time.
-- @gui label="RED Runway Strike Limit"
-- @gui linkedSetting="RunwayStrikeDifficulty"
-- @gui installPolicy="keepTable"
RedRunwayStrikeLimitStages = {
	easy = {
		{ player = 0,   amount = 0 },
		{ player = 1,   amount = 0 },
		{ player = 2,   amount = 1 },
		{ player = 3,   amount = 1 },
		{ player = 4,   amount = 2 },
		{ player = 5,   amount = 2 },
		{ player = 999, amount = 3 },
	},
	medium = {
		{ player = 0,   amount = 0 },
		{ player = 1,   amount = 0 },
		{ player = 2,   amount = 1 },
		{ player = 3,   amount = 2 },
		{ player = 4,   amount = 3 },
		{ player = 5,   amount = 3 },
		{ player = 9,   amount = 4 },
		{ player = 999, amount = 4 },
	},
	hard = {
		{ player = 0,   amount = 0 },
		{ player = 1,   amount = 1 },
		{ player = 2,   amount = 2 },
		{ player = 3,   amount = 3 },
		{ player = 4,   amount = 4 },
		{ player = 5,   amount = 4 },
		{ player = 9,   amount = 6 },
		{ player = 999, amount = 7 },
	},
}

-- Advance settings for FriendlyCapSupport.
-- Players in the table below are counted as active players if they are not in the CapCountIgnoreTypes.
-- The logic here, The less the players, the more AI will help you. The list in CapCountIgnoreTypes, is types that doesn't count as active players.
-- @gui label="BLUE CAP Support"
-- @gui linkedSetting="FriendlyCapSupport"
-- @gui installPolicy="keepTable"
BlueCapSupportStages = {
	easy = {
		{ player = 0,   amount = 2 },
		{ player = 1,   amount = 2 },
		{ player = 999, amount = 1 },
	},
	medium = {
		{ player = 0,   amount = 1 },
		{ player = 1,   amount = 1 },
		{ player = 999, amount = 0 },
	},
	hard = {
		{ player = 999, amount = 0 },
	},
}
-- Advance settings for FriendlyCasSupport.
-- Players in the table below are counted as active players if they are not in the BlueCasCountIgnoreTypes.
-- The logic here, The less the players, the more AI will help you. The list in BlueCasCountIgnoreTypes, is types that doesn't count as active players.
-- @gui label="BLUE CAS Support"
-- @gui linkedSetting="FriendlyCasSupport"
-- @gui installPolicy="keepTable"
BlueCasSupportStages = {
	easy = {
		{ player = 0,   amount = 2 },
		{ player = 1,   amount = 2 },
		{ player = 999, amount = 1 },
	},
	medium = {
		{ player = 0,   amount = 1 },
		{ player = 1,   amount = 1 },
		{ player = 999, amount = 0 },
	},
	hard = {
		{ player = 999, amount = 0 },
	},
}

-- Extra internal cargo weight added to RED WWII aircraft.
-- Tick enabled to apply extra weight, then set the weight value.
-- @gui label="RED Plane Extra Weight" editor="fieldTable" fields="enabled:Enabled:boolean | weight:Weight:number"
AddWeightToPlaneRed = {
    ["FW-190D9"] = { enabled = true, weight = 1000 },
    ["Bf-109K-4"] = { enabled = true, weight = 1750 },
    ["Ju-88A4"] = { enabled = true, weight = 1000 },
    ["C-47"] = { enabled = true, weight = 1000 },

}

-- Extra internal cargo weight added to BLUE WWII aircraft.
-- Tick enabled to apply extra weight, then set the weight value.
-- @gui label="BLUE Plane Extra Weight" editor="fieldTable" fields="enabled:Enabled:boolean | weight:Weight:number"
AddWeightToPlaneBlue = {
    ["P-51D-30-NA"] = { enabled = true, weight = 750 },
    ["SpitfireLFMkIX"] = { enabled = true, weight = 550 },
    ["P-47D-40"] = { enabled = true, weight = 500 },
    ["MosquitoFBMkVI"] = { enabled = true, weight = 650 },
    ["A-20G"] = { enabled = true, weight = 1000 },
    ["F4U-1D"] = { enabled = true, weight = 400 },
    ["C-47"] = { enabled = true, weight = 2000 },
    ["B-17G"] = { enabled = true, weight = 2000 },
}

-- Units that will NOT be counted when calculating how many players are "active"
-- (used for CAP/CAS/SEAD scaling).
-- If you set a type to true, it will not be counting that player, because C-130 for example can't fight A/A. This will make
-- the Red CAP for example not spawn a jet for that player, because it's set to true in the ignore list.
-- SAME for the CAS. For the Blue cas, you want to be ignored if your flying C-130, so Blue cas WILL help you.
-- For the red CAS, they will NOT see you as a player so they will lay back and not spawn as often.
-- removing or adding more planes here will change the amount of cap since they will
-- be counted as active players or not.

-- @gui editor="checkboxTable" installPolicy="mergeRows"
CapCountIgnoreTypes = {
}

-- @gui editor="checkboxTable" installPolicy="mergeRows"
RedCasCountIgnoreTypes = {
}

-- @gui editor="checkboxTable" installPolicy="mergeRows"
BlueCasCountIgnoreTypes = {
}

-- ============================================================================
-- Message Of The Day
-- ============================================================================

-- Shows one server message to all players, then repeats it on a timer.
MessageOfTheDay = {
    enabled = false, -- Set to true to show this message to everyone.
    durationSec = 15, -- How long the message stays on screen.
    intervalSec = 1800, -- How often the message repeats.
    text =
[[Welcome to our server.

Discord is here:
https://discord.gg/your-link

Please join us.]],
}
-- ============================================================================
-- Welcome Message Callsigns
-- ============================================================================

-- Below, you can change the callsigns in the welcome message and their IFF codes.
-- The IFF codes are only functional if you use LotATC and configure the same numbers there.
-- If IFF is not important to you, keep the numbers as-is and only change the callsigns.
-- @gui label="Welcome Message Callsigns" installPolicy="keepTable"
CallsignOverrides = {
    ["F4U.1D"] = {
        ["BlackSheep1"] = { 0, 0, 0, 0 },
    },
    ["Spitfire.LF.Mk"] = {
        ["Circus1"] = {0, 0, 0, 0},
    },
    ["Mosquito.FB.Mk"] = {
        ["Beer1"] = {0, 0, 0, 0},
    },
    ["P.47D"] = {
        ["Detroit1"] = {0, 0, 0, 0},
    },
    ["P.51D"] = {
        ["Mickey1"] = {0, 0, 0, 0},
    },
    ["Bf.109.K"] = {
        ["Schwarz1"] = {0, 0, 0, 0},
    },
    ["FW.190A.8"] = {
        ["Panther1"] = {0, 0, 0, 0},
    },
    ["FW.190D.9"] = { 
        ["Angriff1"] = {0, 0, 0, 0}, 
    },
    ["I.16"] = { 
        ["Berkut1"] = {0, 0, 0, 0},
    },
    ["Yak.52"] = {
        ["Medved1"] = {0, 0, 0, 0},
    },
    ["La.7"] = {
        ["Volk1"] = {0, 0, 0, 0},
    },
}

-- ============================================================================
-- Escort
-- ============================================================================

-- Allow each eligible Blue player group to request one fighter or attack wingman in PvE.
-- @gui label="Enable wingman"
EnableWingMan = false

-- Wingmen are available up to this many counted Blue players. Above this limit, active wingmen return to base.
-- Aircraft listed in BlueCasCountIgnoreTypes do not count.
-- @gui label="Wingman player limit" disabledWhen="EnableWingMan:false"
WingManMaxPlayers = 1

-- Coalition credits per wingman launch. Set to 0 for free wingmen.
-- @gui label="Wingman cost" disabledWhen="EnableWingMan:false"
WingManCost = 300

-- Normandy fighter template available to the player wingman.
-- @gui label="Fighter wingman aircraft" category="Escort" editor="checkboxTable" rowLabel="comment" installPolicy="replaceTable" disabledWhen="EnableWingMan:false"
BlueCapPlaneEnabled = {
    ["UKCapP51Template"] = true, -- P-51 Mustang
}

-- Normandy attack template available to the player wingman.
-- @gui label="Attack wingman aircraft" category="Escort" editor="checkboxTable" rowLabel="comment" installPolicy="replaceTable" disabledWhen="EnableWingMan:false"
BlueCasPlaneEnabled = {
    ["UKCasP47Template"] = true, -- P-47 Thunderbolt
}

-- ============================================================================
-- Logistics / Warehouse
-- ============================================================================

-- How many seconds a neutral-zone capture takes after a valid delivery arrives.
-- Set to 0 to capture immediately.
-- @gui label="Neutral Zone Capture Time" editor="seconds"
ZoneCaptureBuildSeconds = 120

-- How many ready supplies a normal zone produces before automatic production pauses.
-- Player-delivered supplies can still be stored above this amount.
-- @gui label="Normal Zone Supply Capacity" validValues="1=1 | 2=2 | 3=3"
NormalSupplyCapacity = 1

-- How many ready supplies a [WH] zone produces before automatic production pauses.
-- Player-delivered supplies can still be stored above this amount.
-- @gui label="Warehouse Supply Capacity" validValues="3=3 | 4=4 | 5=5 | 6=6"
WarehouseSupplyCapacity = 6

-- Supply mission and ready-supply production speed scaling.
-- This multiplier affects AI supply mission timers and ready-supply production times.
-- 1.0 = normal speed
-- 0.5 = twice as fast
-- 1.5 = 50% slower
--
-- [1] = RED coalition
-- [2] = BLUE coalition
-- @gui label="Supply Speed Scaling" editor="sideMultiplier" min="0.10" max="5.00" step="0.05" timePreviewRed="Normal zone:1200" timePreviewBlue="Normal zone:1200 | [WH]:600"
GlobalSettings.supplyDifficultyScaling = { [1]=1.0, [2]=1.0 }

-- Scales repair, rebuild, and installation time after supplies are available.
-- 0.5 = twice as fast
-- 1.0 = normal speed
-- 1.5 = 50% slower
--
-- Red normal speed: 1 minute per unit, 3 minutes per sensor, maximum 20 minutes.
-- Blue normal speed: 15 minute normal-zone base or 5 minute [WH] base + 2 minutes per unit or 3 minutes per sensor, maximum 20 minutes.
-- Blue has a base time because Blue zones consume supplies directly from their own storage.
-- Red has no base time here because Red must first wait for supplies delivered from another zone.
-- Player, CTLD, airdropped, zsup3, and supplies2 supplies skip the Blue base time.
-- Supply production, dispatch, and travel times are not changed by this setting.
-- @gui label="Repair Time Scaling" editor="sideMultiplier" min="0.10" max="5.00" step="0.05" timePreviewRed="Unit:60 | Sensor:180 | Maximum:1200" timePreviewBlue="Normal base:900 | [WH] base:300 | Expedited base:0 | Unit:120 | Sensor:180 | Maximum:1200"
GlobalSettings.repairDifficultyScaling = { [1]=1.0, [2]=1.0 }

-- Extra time for Red repairs and construction when fewer than 2 eligible Blue CAS players are present.
-- Uses the cached CAS player list, excluding BlueCasCountIgnoreTypes, once when the job starts.
-- Adds to the scaled starting duration; later damage-driven timer updates remain unchanged.
-- 0 disables the extra time (default). Maximum 50% extra time. Blue and supply travel times are unchanged.
-- @gui label="Extra Red Repair Time — Low Player Count %" validValues="Disabled=0 | 5%=5 | 10%=10 | 15%=15 | 20%=20 | 25%=25 | 30%=30 | 35%=35 | 40%=40 | 45%=45 | 50%=50"
ExtraRedRepairTimeLowPlayerCountPercent = 0

-- If true, player-picked Zone supplies consume one ready supply package from the campaign zone.
-- Returned or removed cargo restores that package; destroyed or delivered cargo does not.
-- Carrier and dynamic FARP pickups remain unlimited because they do not hold campaign-zone stock.
PlayerZoneSuppliesConsumeStock = true

-- If true, Blue AI will NOT deliver supplies, it will ONLY be done by the player.
NoAIBlueSupplies = false

-- This option is the legacy option. this won't be used if WarehouseLogistics = true
-- @gui installPolicy="mergeRows" editor="checkboxTable"
AllowedToCarrySupplies = {
	['P-51D-30-NA'] = true,
	['SpitfireLFMkIX'] = true,
	['MosquitoFBMkVI'] = true,
	['Bf-109K-4'] = true,
	['FW-190A8'] = true,
	['FW-190D9'] = true,
	['F4U-1D'] = true,
	['F4U-1D_CW'] = true,
	['I-16'] = true,
	['P-47D-30'] = true,
	['P-47D-30bl1'] = true,
	['P-47D-40'] = true,
	['P-51D'] = true,
	['SpitfireLFMkIXCW'] = true,
	['La-7'] = true,
}
-- ============================================================================
-- Shop / Rewards
-- ============================================================================

-- Allow players to authorize automatic CAP purchases after their flight is destroyed.
-- Replacements use coalition credits and are available for the current PvE mission only.
-- @gui label="Allow CAP Auto-buy After Loss" category="Shop / Rewards"
AllowCapAutoBuyAfterLoss = false

-- Maximum replacements a player may authorize when buying a CAP flight.
-- @gui label="Maximum Automatic CAP Replacements" category="Shop / Rewards" visibleWhen="AllowCapAutoBuyAfterLoss:true" validValues="1=1 | 2=2 | 3=3 | 4=4 | 5=5"
MaxCapAutoBuys = 1

-- Get extra reward if player keeps the same aircraft after a successful credits redeem and then another sortie with another credits redeem.
-- Percentage of extra credits. 0 disables the reward, 10 is the default, and 50 is the maximum.
-- @gui label="Same Aircraft Extra Reward %" validValues="Disabled=0 | 5%=5 | 10%=10 | 15%=15 | 20%=20 | 25%=25 | 30%=30 | 35%=35 | 40%=40 | 45%=45 | 50%=50"
TurnaroundRewardPercent = 10

-- Available NEW shop purchases. False removes an item; true keeps its existing eligibility.
-- Mode, era, national template and operator restrictions still apply. Changes take effect on restart.
-- Existing owned services and accepted purchases remain; hidden finite stock is not retained.
-- @gui label="Shop Items" installPolicy="replaceTable" editor="linkedTable" fields="self:Available:boolean|ShopPrices:Price:number|ShopRankRequirements:Rank:number" rowLabel="comment"
AvailableShopItems = {
    ["supplies2"] = true, -- Resupply friendly Zone
    ["supplies"] = true, -- Fully Upgrade Friendly Zone
    ["smoke"] = true, -- Smoke markers
    ["flare"] = true, -- Flare markers
    ["illum"] = true, -- Illumination bomb
    ["capture"] = true, -- Capture neutral zone
    ["dynamiccap"] = true, -- CAP Flight
    ["dynamiccas"] = true, -- CAS Flight
    ["dynamicbomb"] = true, -- Bomber Flight
    ["dynamicstatic"] = true, -- Static structure Flight
    ["intel"] = true, -- Satellite Intel
    ["zinf"] = true, -- Upgrade zone with infantry
    ["zsam"] = true, -- Zone SAM defense (era dependent)
    ["zlogc"] = true, -- Build Logistics Center
    -- @gui linkedKeys="ShopRankRequirements:zlogc"
    ["zwhrepair"] = true, -- Repair Logistic Center (30 min)
    ["zsup3"] = true, -- Add 3 supplies to zone
    ["zarm"] = true, -- Upgrade zone with armor
    ["gslot"] = true, -- Unlock extra upgrade slot
    ["zewr"] = true, -- Early Warning Radar
    ["ztrainrepair"] = true, -- Repair train supply route
}

-- Shop prices.
-- @gui installPolicy="replaceTable" rowLabel="comment"
ShopPrices = {
	smoke         = 20,   -- Smoke markers
    flare         = 20,   -- Flare markers
	illum         = 100,  -- Illumination bomb
	dynamiccap    = 500,  -- CAP Flight
	dynamiccas    = 1000, -- CAS Flight
	dynamicbomb   = 500,  -- Bomber Flight
	dynamicstatic = 500,  -- Static structure Flight
	supplies2     = 200,  -- Resupply friendly Zone
	supplies      = 1000, -- Fully Upgrade Friendly Zone
	capture       = 500,  -- Capture neutral zone
	intel         = 150,  -- Operational Intelligence (60 min)
	zinf          = 500,  -- Add infantry squad to zone
	zsam          = 1000, -- Add AA guns to a zone
	zewr          = 1000, -- Add Early Warning Radar to a zone
	zlogc         = 5000, -- Make a zone logistic center
	zwhrepair     = 2000, -- Repair warehouse building (30 minutes)
	ztrainrepair  = 2000, -- Repair a destroyed train route between Blue zones
	zsup3         = 750,  -- Add 3 supplies to a zone
	zarm          = 1000, -- Add armor group to a zone
	gslot         = 3000, -- Unlock extra upgrade slot
}

-- Shop ranks.
-- @gui installPolicy="replaceTable" rowLabel="comment"
ShopRankRequirements = {
	dynamiccap     = 2,  -- CAP Flight
	dynamiccas     = 5,  -- CAS Flight
	dynamicbomb    = 4,  -- Bomber Flight
	dynamicstatic  = 4,  -- Static structure Flight
	capture        = 1,  -- Capture neutral zone
	smoke          = 1,  -- Smoke markers
	flare          = 1,  -- Flare markers
	illum          = 1,  -- Illumination bomb
	intel          = 5,  -- Operational Intelligence (60 min)
	supplies2      = 1,  -- Resupply friendly Zone
	supplies       = 6,  -- Fully Upgrade Friendly Zone
	zinf           = 5,  -- Add infantry squad to zone
	zsam           = 6,  -- Add AA guns to a zone
	zewr           = 2,  -- Add Early Warning Radar to a zone
	zlogc          = 1,  -- Make a zone logistic center
	ztrainrepair   = 1,  -- Repair a destroyed train route between Blue zones
	zsup3          = 2,  -- Add 3 supplies to a zone
	zarm           = 7,  -- Add armor group to a zone
	gslot          = 9,  -- Unlock extra upgrade slot
}

-- Earning per kill by target type.
-- @gui installPolicy="mergeRows"
RewardContribution = {
	infantry         = 10,
	ground           = 10,
	sam              = 30,
	airplane         = 50,
	ship             = 200,
	helicopter       = 50,
	crate            = 100,
	rescue           = 200,
    structure        = 100,
	["Zone upgrade"] = 100,
	["Zone capture"] = 200,
    ["Warehouse delivery"] = 150,
}


-- If true, the AI attack groups will take off from ground instead of airspawn.
-- If false, AI will airspawn above friendly zone. Much faster engagements but less realistic.
AIAttackTakeoffFromGround = true
AIAttackTakeoffFromGroundExtraNM = 40 -- don't change this if you don't know what it is.

-- if false, people can not use "adminbuy:cap" or "adminbuy:capture". need to use "buy".
-- adminbuy is to bypass the rank filter and can be used from the f10 map all though not in slot.
AllowAdminBuy = true

-- If true, you can buy supplies upgrades and they will spawn right away.
-- If false, they will be delivered by helicopter.
AllowScriptedSupplies = false

-- ============================================================================
-- CSAR
-- ============================================================================

-- If 0, the CSAR menu won't appear.
-- CSAR allowed typeName: value is number of pilots that can be carried.
-- @gui label="Allowed CSAR Aircraft" installPolicy="mergeRows"
AllowedCsar = {
	['P-51D-30-NA'] = 1,
	['SpitfireLFMkIX'] = 1,
	['MosquitoFBMkVI'] = 1,
	['Bf-109K-4'] = 1,
	['FW-190A8'] = 1,
	['FW-190D9'] = 1,
	['F4U-1D'] = 1,
	['F4U-1D_CW'] = 1,
	['I-16'] = 1,
	['P-47D-30'] = 1,
	['P-47D-30bl1'] = 1,
	['P-47D-40'] = 1,
	['P-51D'] = 1,
	['P-51D-25-NA'] = 1,
	['SpitfireLFMkIXCW'] = 1,
	['La-7'] = 1,
    ['TF-51D'] = 1,
	['Yak-52'] = 1,
}

-- Chance (0-100) to spawn a downed pilot when the landing pilot has no credits. This applies both to players and AI.
CsarPilotSpawnWithoutCreditsChance = 50

-- Default pilot weight used for CSAR / this weight will be added to the helicopter.
PilotWeight = 80

-- Chance (0-100) that hostile infantry will spawn at a CSAR location.
CsarHostileInfantryChance = 25
-- ============================================================================
-- Flight Time
-- ============================================================================

-- Here you can customize flight time reward, this will reward the player for each minute they are airborne.
-- It will start counting after 5 minutes and will count the first 5 as valid flight minutes.
-- The idea is the reward the Logistics people for longer flight time.
RewardFlightTime = true
--
-- Here you can define how much credits for each minutes flown.
-- Note, when you land, you'll see  "15 + Flight time", the 15 are minutes, not credits.
FlightTimeRewardPerMinute = 2
--
-- If you want to reward all players no mater what aircraft, then set this to true, if set to false, you can choose who get the reward.
-- in the AllowedFlightTimeReward table below.
RewardAllAircraft = false


-- @gui label="Allowed Flight Time Reward" installPolicy="mergeRows" editor="checkboxTable"
AllowedFlightTimeReward = {
    ['P-51D-30-NA'] = true,
	['SpitfireLFMkIX'] = true,
	['MosquitoFBMkVI'] = true,
	['Bf-109K-4'] = true,
	['FW-190A8'] = true,
	['FW-190D9'] = true,
	['F4U-1D'] = true,
	['F4U-1D_CW'] = true,
	['I-16'] = true,
	['P-47D-30'] = true,
	['P-47D-30bl1'] = true,
	['P-47D-40'] = true,
	['P-51D'] = true,
	['SpitfireLFMkIXCW'] = true,
	['La-7'] = true,
    ['TF-51D'] = true,
}

-- ============================================================================
-- EWRS
-- ============================================================================

-- @gui label="Enable EWRS" validValues="Enabled=true | Disabled=false"
ewrs_enabled = true -- Enable EWRS reports and F10 menus. Requires mission restart; load the config before EWRS.lua.

-- @gui validValues="Style 1=1 | Style 2=2"
ewrs_defaultReportStyle = 2 -- Default EWRS report format. Style 1 keeps the current format. Style 2 uses compact separator lines. Players can change this via the F10 EWRS menu.

-- @gui validValues="Modern=modern | WWII=wwii"
ewrs_altitudeDisplayMode = "wwii" -- EWRS altitude display. Modern shows exact altitude; WWII shows Low, Medium, or High using <5000 ft, 5000-9999 ft, and 10000+ ft.

-- Maximum detection range choices shown in the player F10 EWRS menu.
-- Valid values: 10 | 20 | 40 | 60 | 80 | 100 | 150
ewrs_maxRangeKm = 150 -- Highest metric EWRS detection range option shown in the F10 menu.

-- Maximum detection range choices shown in the player F10 EWRS menu.
-- Valid values: 5 | 10 | 20 | 40 | 60 | 80 | 100
ewrs_maxRangeNm = 100 -- Highest imperial EWRS detection range option shown in the F10 menu.

ewrs_defaultAircraftRangeLimit = 60 -- Default EWRS detection range for fixed-wing aircraft, using the selected measurement units.
ewrs_defaultHelicopterRangeLimit = 20 -- Default EWRS detection range for helicopters, using the selected measurement units.

ewrs_messageUpdateInterval = 20 -- How often EWRS will update automated BRA messages (seconds).
ewrs_messageDisplayTime = 15 -- How long EWRS BRA messages will show for (seconds).
ewrs_restrictToOneReference = false -- If true, players cannot switch between own-aircraft and bullseye BRA reference.

-- Valid values: "self" | "bulls"
ewrs_defaultReference = "self" -- Default BRA reference. "self" means the player's own aircraft.

-- Valid values: "imperial" | "metric"
ewrs_defaultMeasurements = "imperial" -- Default EWRS units. Players can change this via the F10 EWRS menu.
ewrs_defaultShowTankers = false -- Show tanker contacts by default in picture reports.
ewrs_defaultShowBullseye = false -- Show bullseye positions by default in picture reports: BE on hostile contacts and your own Bulls in the header. Players can change this via the F10 EWRS menu.
ewrs_enableRedTeam = true -- Enables EWRS for red coalition players.
ewrs_enableBlueTeam = true -- Enables EWRS for blue coalition players.
ewrs_disableMessageWhenNoThreats = true -- Hides automated "no threats detected" messages. Has no effect when on-demand mode is enabled.
ewrs_onDemand = false -- If true, disables automated EWRS reports and adds F10 request options instead.
ewrs_maxThreatDisplay = 5 -- Max threats shown in picture reports. Set to 0 to show all.
ewrs_allowBogeyDope = true -- Allows pilots to request closest-threat bogey dope even when automated reports are running.
ewrs_allowFriendlyPicture = true -- Allows pilots to request a friendly aircraft picture.
ewrs_maxFriendlyDisplay = 5 -- Max friendly aircraft shown in friendly picture reports. Set to 0 to show all.
ewrs_showType = true -- If true, EWRS reports aircraft type. If false, EWRS reports Unknown.
ewrs_mergedRangeNm = 5 -- Style 2 only. Hostile contacts under this range show Merged. Set to 0 to disable.
-- @gui installPolicy="mergeRows" editor="checkboxTable"
ewrs_specialPlaneTypes = { -- Aircraft typeNames that show friendlies by default. Players can still override this in their F10 EWRS menu.
    ['P-51D-30-NA'] = true,
	['SpitfireLFMkIX'] = true,
	['MosquitoFBMkVI'] = true,
	['Bf-109K-4'] = true,
	['FW-190A8'] = true,
	['FW-190D9'] = true,
	['F4U-1D'] = true,
	['F4U-1D_CW'] = true,
	['I-16'] = true,
	['P-47D-30'] = true,
	['P-47D-30bl1'] = true,
	['P-47D-40'] = true,
	['P-51D'] = true,
	['SpitfireLFMkIXCW'] = true,
	['La-7'] = true,
    ['TF-51D'] = true,
}
-- ============================================================================
-- AIEN
-- ============================================================================

AIEN = AIEN or {}
AIEN.config = AIEN.config or {}

AIEN.config.dontInitialize = false -- set to true to disable AIEN.

AIEN.config.blueAI 		        = true -- set to false to disable reactions for the blue coalition and their messages if they get hit by enemy.
AIEN.config.redAI			    = true -- set to false to disable reactions for the red coalition and their messages if they get hit by enemy.

AIEN.config.dismount 			= true -- set to false if you want trucks, APC not to dismount troops when hit but not killed.
AIEN.config.message_feed	    = true -- set to false if you want to disable the message feed when an AI get hit.

AIEN.config.initiative			= true -- set to false if you want to disable the initiative system where AI can move to the enemy if they detect one.

-- Increase these only if you have performance issues (start with Active, then Idle).
phaseCycleTimerMin = 0.2       -- Affects initialization only. Raise to 0.3-0.5 if init is spiking.
phaseCycleTimerActive = 0.08   -- Main runtime cadence when work is pending. Try 0.06-0.08.
phaseCycleTimerIdle = 0.5      -- Relaxed cadence when idle. Raise to 0.8-1.0 if needed.


-- ============================================================================
-- Aircraft
-- ============================================================================
-- Aircraft that remain available in Blue Normandy/WW2 warehouse aircraft stocks.
-- @gui label="Allowed Blue WW2 Warehouse Aircraft" installPolicy="mergeRows" editor="bucket"
AllowedWW2Planes = {
	"Bf-109K-4",
	"F4U-1D",
	"F4U-1D_CW",
	"FW-190A8",
	"FW-190D9",
	"I-16",
	"La-7",
	"MosquitoFBMkVI",
	"P-47D-30",
	"P-47D-30bl1",
	"P-47D-40",
	"P-51D",
	"P-51D-25-NA",
	"P-51D-30-NA",
	"SpitfireLFMkIX",
	"SpitfireLFMkIXCW",
	"TF-51D",
	"Yak-52",
}

-- Aircraft that remain available in Red and neutral Normandy/WW2 warehouse aircraft stocks.
-- @gui label="Allowed Red WW2 Warehouse Aircraft" installPolicy="mergeRows" editor="bucket"
AllowedWW2RedPlanes = {
	"Bf-109K-4",
	"F4U-1D",
	"F4U-1D_CW",
	"FW-190A8",
	"FW-190D9",
	"I-16",
	"La-7",
	"MosquitoFBMkVI",
	"P-47D-30",
	"P-47D-30bl1",
	"P-47D-40",
	"P-51D",
	"P-51D-25-NA",
	"P-51D-30-NA",
	"SpitfireLFMkIX",
	"SpitfireLFMkIXCW",
	"TF-51D",
	"Yak-52",
}

-- ============================================================================
-- Admin Commands
-- ============================================================================
-- Enable this option, then enter the command words below.
-- @gui label="Enable admin commands"
AdminCommands = false

-- Enter a command word for each action. Leave a field blank to disable that action.
-- Examples show the complete format; only the entered word is saved.
-- @gui label="Command words" layout="fields" visibleWhen="AdminCommands:true"
AdminCommandAliases = {
    -- Adjust the shared Blue account within its limits.
    -- @gui label="Add Blue coalition funds" exampleFormat="{value}:500"
    addBlueFunds = "",
    -- Adjust the shared Red account within its limits.
    -- @gui label="Add Red coalition funds" exampleFormat="{value}:500"
    addRedFunds = "",
    -- Add weapons to a ready zone or CTLD/FARP warehouse. Default amount: 50.
    -- @gui label="Add weapons to zone warehouse" exampleFormat="{value}:500"
    addZoneItems = "",
    -- Enter the command alone to list shop items, or append an item ID to purchase. Cost and availability requirements still apply.
    -- @gui label="List shop / purchase without rank check" exampleFormat="{value}:<shop-id>"
    buyWithoutRank = "",
    -- Build an ordinary FARP at the marker.
    -- @gui label="Build ordinary marker FARP" exampleFormat="{value}"
    createFarp = "",
    -- Capture an eligible neutral zone for Blue.
    -- @gui label="Capture eligible neutral zone for Blue" exampleFormat="{value}"
    captureNeutralBlue = "",
    -- Capture an eligible neutral zone for Red.
    -- @gui label="Capture eligible neutral zone for Red" exampleFormat="{value}"
    captureNeutralRed = "",
    -- Remove built assets from the zone.
    -- @gui label="Clear zone built assets" exampleFormat="{value}"
    clearZone = "",
    -- Upgrade or repair the zone once for its current owner.
    -- @gui label="Upgrade or repair zone once" exampleFormat="{value}"
    upgradeZone = "",
    -- Fully upgrade an eligible active zone for its current owner.
    -- @gui label="Fully upgrade current-owner zone" exampleFormat="{value}"
    fullyUpgradeZone = "",
    -- Trigger the mission restart command using flag181; the mission/server controls subsequent loading.
    -- @gui label="Restart mission" exampleFormat="{value}"
    restartMission = "",
    -- End the mission using the campaign reset/restart flow. AutoRestart selects automatic restart or the confirmation menu.
    -- @gui label="End mission and reset campaign" exampleFormat="{value}"
    endMission = "",
}

local defaultCsar = AllowedCsar

-- Don't touch this.
if externalConfigChunk then
    applyExternalConfigWithFallbackWarning()
    if FootholdLocalization then
        FootholdLocalization:SetLocale(FootholdLocale)
    end
    SCHEDULER:New(nil, function() trigger.action.outText("Loaded " .. saveFile .. " externally.", 30) end, {}, 1)
end

-- Fill missing WW2 CSAR rows after an external override. Zero is an explicit setting.
if type(AllowedCsar) == "table" and AllowedCsar ~= defaultCsar then
    for aircraft, capacity in pairs(defaultCsar) do
        if AllowedCsar[aircraft] == nil then
            AllowedCsar[aircraft] = capacity
        end
    end
end

FootholdConfigLoadedOk = true

-- ============================================================================
-- End of Foothold Config
-- ============================================================================
