
--## GLOBAL GENERAL AIEN CONTENT TABLE
AIEN                                	= AIEN or {}

local map = env.mission.theatre
--## USER CUSTOMIZATION VARIABLES ##
AIEN.config = AIEN.config or {}
if AIEN.config.dontInitialize == nil then AIEN.config.dontInitialize = false end                    -- if true, AIEN will not initialize; instead, you'll have to run it from your own code - it's useful when you want to override some functions/parameters before the initialization takes place

-- values expected from mission config (Foothold Config.lua)
-- coalition affected by the script
if AIEN.config.blueAI == nil then AIEN.config.blueAI = true end		                                -- true/false. If true, the AI enhancement will be applied to the blue coalition ground groups, else, no script effect will take place
if AIEN.config.redAI == nil then AIEN.config.redAI = true end		                                -- true/false. If true, the AI enhancement will be applied to the red  coalition ground groups, else, no script effect will take place
if AIEN.config.dismount == nil then AIEN.config.dismount = true end 		                        -- true/false. //BEWARE: CAN AFFECT PERFORMANCES ON LOW END SYSTEMS // Thanks to MBot's original script, if true AI ground units with infantry transport capabilities (mainly APC/IFV/Trucks) will dismount soldiers with rifle, rpg and sometimes mandpads when appropriate
if AIEN.config.message_feed == nil then AIEN.config.message_feed = true end 		                -- true/false. If true, each relevant AI action starting will also create a trigger message feedback for its coalition
if AIEN.config.zoneAttackSoundCooldown == nil then AIEN.config.zoneAttackSoundCooldown = 3600 end -- seconds. Per-zone/per-coalition cooldown for the friendly-zone attack sound; text alerts are unaffected
if AIEN.config.initiative == nil then AIEN.config.initiative = true end                             -- true/false. If true, the ground groups will take limited initiative of attack or advance if intel and terrain allow them
if AIEN.config.directorReaction == nil then AIEN.config.directorReaction = true end                 -- true/false. If true, eligible attacks can request a Director helicopter or convoy response

-- Action sets allowed (AIEN internal defaults, not exposed in Foothold Config.lua)
AIEN.config.firemissions = true         -- true/false. If true, each artillery in the coalition will fire automatically at available targets provided by other ground units and drones
AIEN.config.uavNightScan = true         -- true/false. If true, UAVs will supplement detection by scanning nearby enemies when visibility-based sensors fail (e.g. at night)
AIEN.config.reactions = true            -- true/false. If true, when a mover group gets an hit, it will react accordingly to its skills and to its situational awareness, not staying there taking hits without doing nothing
AIEN.config.suppression = true                                                                       -- true/false. If true, once a group take fire from arty or air and it's not armoured, it will be suppressed for 15-45 seconds and won't return fire. Require reactions to be set as 'true'

-- User advanced customization 
AIEN.config.AIEN_xcl_tag		= {"Testing","Hidden","hidden","supply","support","EscortGroup", "attack"} 	-- string, global, case sensitive. Can be dynamically changed by other script or triggers, since it's a global variable. used as a text format without spaces or special characters. only letters and numbers allowed. Any ground group with this 'tag' in its group name won't get AI enhancement behaviour, regardless of its coalition 
AIEN.config.AIEN_xcl_tag_delegation		= {"Red SAM"}  	                                            -- This will make the groups able to delegate attacks
AIEN.config.AIEN_blueSAM_static_tag = {"Blue SAM"}              -- Blue SAM name fragments that keep AIEN awareness and attack messages, but never receive AIEN reactions, movement or ROE changes
AIEN.config.AIEN_blueDelegation_tag = {"Blue Armor Modern", "Blue Armor Coldwar", "Blue Armor Vietnam"}                                                  -- Blue groups allowed to answer detected enemy ground attacks through delegation
AIEN.config.AIEN_zoneFilter     = ""    	                                                        -- string, global, case sensitive. Can be dynamically changed by other script or triggers, since it's a global variable. used as a text format without spaces or special characters. only letters and numbers allowed, i.e. "AIEN" will fit. If left nil, or void string like "", won't be used. Only groups inside the named trigger zone will be affected by AIEN script behaviors of reaction, dismount and suppression, and vice versa. If no trigger zone with the specific name is in the mission, then all the groups will use AIEN features.
AIEN.config.mark_on_f10_map = true                                                                  -- true/false. If true, when an artillery fire mission is ongoing, a markpoint will appear on the map of the allied coalition to show the expected impact point
AIEN.config.skill_action_const  = false                                                             -- true/false. If true, AI available reactions types will be limited by the group average skill. If not, almost 2/3 of all available actions will be always be available regardless of the group skills
AIEN.config.maxGroupInMovement  = 10                                                                -- number, used to limit the maximum number of groups that can be in movement at the same time. If more than this number are in movement, the script will not allow new movements until one of them is finished. This is useful to avoid too many groups moving at the same time and causing performance issues.    

-- User bug report: prior to report a bug, please try reproducing it with this variable set to "true"
AIEN.config.AIEN_debugProcessDetail = false

--## LOCAL HIGH LEVEL VARIABLES ##
-- changing the variable below is for fine customization, but it's not recommended cause it can change the code behaviour. 
-- If you do so, please revert to original value and retry before reporting bugs.

-- movement variables
AIEN.config.outRoadSpeed                      = 8	              -- do *3.6 for km/h, cause DCS thinks in m/s	
AIEN.config.inRoadSpeed                       = 15	              -- do *3.6 for km/h, cause DCS thinks in m/s
AIEN.config.infantrySpeed                     = 2	              -- do *3.6 for km/h, cause DCS thinks in m/s	
AIEN.config.repositionDistance				  = 1000	          -- meters, radius to a specific destination point that will be randomized between 90% and 110% of this value. Used when a group is moved upon another group position: the other group position will be the destination.
AIEN.config.rndFleeDistance		              = 1500 		      -- meters, reposition distance given to a group when a destination is not defined. The direction also will be totally random. Used, i.e., for "panic" reaction
AIEN.config.tacticalRange	                  = 4000 		      -- meters, define maximum distance allowed for each initiative movement
AIEN.config.initiativeRange                   = 4000              -- meters, define maximum distance allowed for each initiative movement when a group is engaged in combat. If the group is not engaged, the distance will be 2000 meters  
AIEN.config.maxSlope                          = 25	              -- degrees, maximum slope allowed for a group to move to a specific destination. If the slope is more than this value, the group will not move there.     


-- dismounted troops variables
AIEN.config.droppedReposition                 = 80                -- if no enemy is identified, this is the distance where dismount group will reposition themselves
AIEN.config.remountTime                       = 600               -- time after which dismounted troops will try to go back to their original vehicle for remount, if commanded
AIEN.config.infantryExtractDist               = 1000               -- max distance from vehicle to troops to allow a group extraction
AIEN.config.infantrySearchDist                = 1000              -- max distance from vehicle to troops to allow a dismount group to run toward the enemies

-- informative calls variables
AIEN.config.outAmmoLowLevel                   = 0.5		          -- factor on total amount
AIEN.config.densityRange                      = 5000              -- meters, used for the density calculation of a group. If a group is within this distance from another group, it will be considered "dense" and will not be able to perform some actions

-- reactions and tasking variables
AIEN.config.intelDbTimeout                    = 1200              -- seconds. Used to cancel intelDb entries for units (not static!), when the time of the contact gathering is more than this value
AIEN.config.artyFireLastContactThereshold     = 180               -- seconds, max amount of time since last contact to consider an arty target ok
AIEN.config.artyTargetMaxSpeed               = 0.5               -- m/s, max target speed for arty fire (<=0.5 m/s)
AIEN.config.taskTimeout                       = 480               -- seconds after which a tasked group is removed from the database
AIEN.config.underAttackTimeout                = 600               -- seconds after which a group can process new hit reactions
AIEN.config.targetedTimeout                   = 240               -- seconds after which a targeted variable in inteldb is removed from database
AIEN.config.artyTaskTimeout                   = 160               -- 160
AIEN.config.artyTaskTimeoutGuided             = 900               -- 480
AIEN.config.artyTargetedTimeout               = 140               -- 140
AIEN.config.disperseActionTime				  = 120               -- seconds
AIEN.config.counterBatteryRadarRange          = 50000             -- m, capable distance for a radar to perform counter battery calculations
AIEN.config.counterBatteryPlanDelay           = 160               -- s, will be also randomized on +-35%. Used to define the delay of the planned counter battery fire if available
AIEN.config.smoke_source_num                  = 5                 -- number, between 4 and 9. Generated smokes for each unit when smoke reaction is called in. Any number below 4 or above 9 will be converted in the nearest threshold
AIEN.config.delegationZoneLockTimeout         = 1200              -- s, zone delegation lock timeout (default 20 min)
if AIEN.config.reactionRoamChance == nil then AIEN.config.reactionRoamChance = 50 end               -- % at 0.6 NM, up to 25 points higher at close range. Zero disables it.
if AIEN.config.reactionRoamCooldown == nil then AIEN.config.reactionRoamCooldown = 30 end            -- s, cooldown within 0.6 NM of the hit after a neighbour reacts
if AIEN.config.reactionRoamGroupCooldown == nil then AIEN.config.reactionRoamGroupCooldown = 600 end -- s, before the same group can react as a neighbour again
if AIEN.config.reactionRoamStepDelay == nil then AIEN.config.reactionRoamStepDelay = 5 end           -- s, delay before the neighbour chooses its reaction

-- SA evaluation variables
AIEN.config.proxyBuildingDistance			  = 2500              -- m, if buildings are within this distance value, they are considered "close"
AIEN.config.proxyUnitsDistance                = 4500              -- m, if units are within this distance value, they are considered "close"
AIEN.config.supportDistance					  = 4000			  -- m, maximum distance for evaluating support or cover movements when under attack
AIEN.config.delegationArtyAttackRange         = 10000             -- m, max distance for delegated ground assault on a detected enemy ground attacker
AIEN.config.withrawDist                       = 3500             -- m, maximum distance for withdraw manoeuvre nearby a friendly support unit



--####################################################################################################
--###### DO NOT CHANGE CODE BELOW HERE ###############################################################
--####################################################################################################

--###### CONFIG AND VARIABLES ########################################################################

--## MAIN VARIABLES

-- DSMC version of the script check: if already there due to DSMC version, the script won't be loaded.
if AIEN.performPhaseCycle then
    env.info(("AIEN already there in another way, stopping"))
    return
end

--## LOCAL GENERAL INFORMATIONS VARIABLES (mostly used for debug log and info)
local ModuleName  						= "AIEN"
local MainVersion 						= "1"
local SubVersion 						= "2"
local Build 							= "0175"
local Date								= "2025.07.26"

--## LOCAL LOW LEVEL VARIABLES

--Debug 
local AIEN_io 					    	= _G.io  	        -- check if io  is available in mission environment, if so debug will also produce files. NOT-RECOMMENDED to have an unsanitized mission env.
local AIEN_lfs 					    	= _G.lfs		    -- check if lfs is available in mission environment, if so debug will also produce files. NOT-RECOMMENDED to have an unsanitized mission env.

-- FSM and system
local PHASE                             = "Initialization"  -- used by FSM, don't change, it won't affect anything
local phase_index                   	= nil
local phase_keys                        = {}
local scoutCleanupPending               = true
local phaseCycleTimerMin                = phaseCycleTimerMin or 0.2                 -- seconds, used by FSM during initialization and while work is pending.
local phaseCycleTimerActive             = phaseCycleTimerActive or 0.05             -- seconds, default cadence once databases are populated alongside ZoneCommander.
local phaseCycleTimerIdle               = phaseCycleTimerIdle or 0.5                -- seconds, relaxed cadence when queues are idle to limit scheduler churn.
local rndMinRT_xper                     = 1                                         -- seconds counted as minimum basic reaction time after an event (beware, reaction time also depends on group averaged skill)
local rndMacRT_xper                     = 3                                         -- seconds counted as maximum basic reaction time after an event (beware, reaction time also depends on group averaged skill)
local stupidIndex                       = 1                                         -- used to avoid infinite loops
--AI processing timers
local underAttack                       = {}                                        -- used when a group has been attacked, keeping tactical tasking off while reactions cool down
local zoneAttackSoundAt                 = {}                                        -- coalition:zone => timer.getTime() when the zone-attack sound last played
local movingGroups                      = 0                                         -- used to keep track of groups that are currently moving, so that no initiative actions can be taken if the number is more than allowed by AIEN.config.maxGroupInMovement
local delegationZoneLocks               = {}                                        -- zone name => timer.getTime() when delegation started
local reactionRoamZoneLocks             = {}                                        -- zone name => hit point => true while pending, then reaction time

-- AIEN_DELEGATED_ASSAULT_TRACKING_BEGIN
local delegatedAssaultsByAggressor      = {}                                        -- aggressor group ID => live unit IDs and delegated return functions
local delegatedAggressorByUnitId        = {}                                        -- aggressor unit ID => aggressor group ID

local function clearDelegatedAssault(aggressorId)
    local assault = delegatedAssaultsByAggressor[aggressorId]
    if not assault then return end

    for unitId in pairs(assault.unitIds) do
        if delegatedAggressorByUnitId[unitId] == aggressorId then
            delegatedAggressorByUnitId[unitId] = nil
        end
    end
    delegatedAssaultsByAggressor[aggressorId] = nil
end

local function registerDelegatedAssault(aggressorId, aggressorUnitIds, delegatedGroupId, returnFunction)
    if not aggressorId or not delegatedGroupId or type(returnFunction) ~= "function" then return false end

    local assault = delegatedAssaultsByAggressor[aggressorId]
    if not assault then
        local unitIds = {}
        for _, unitId in ipairs(aggressorUnitIds or {}) do
            if unitId then
                unitIds[unitId] = true
            end
        end
        if not next(unitIds) then return false end

        assault = {unitIds = unitIds, returnFunctions = {}}
        delegatedAssaultsByAggressor[aggressorId] = assault
        for unitId in pairs(unitIds) do
            delegatedAggressorByUnitId[unitId] = aggressorId
        end
    end

    assault.returnFunctions[delegatedGroupId] = returnFunction
    return true
end

local function unregisterDelegatedAssault(aggressorId, delegatedGroupId, returnFunction)
    local assault = delegatedAssaultsByAggressor[aggressorId]
    if not assault or assault.returnFunctions[delegatedGroupId] ~= returnFunction then return end

    assault.returnFunctions[delegatedGroupId] = nil
    if not next(assault.returnFunctions) then
        clearDelegatedAssault(aggressorId)
    end
end

local function delegatedAggressorUnitDead(unitId)
    local aggressorId = delegatedAggressorByUnitId[unitId]
    if not aggressorId then return false end

    delegatedAggressorByUnitId[unitId] = nil
    local assault = delegatedAssaultsByAggressor[aggressorId]
    if not assault or not assault.unitIds[unitId] then return false end

    assault.unitIds[unitId] = nil
    if next(assault.unitIds) then return false end

    local returnFunctions = assault.returnFunctions
    clearDelegatedAssault(aggressorId)
    for _, returnFunction in pairs(returnFunctions) do
        returnFunction()
    end
    return true
end
-- AIEN_DELEGATED_ASSAULT_TRACKING_END


--Dynamic and_or linked to other code
if not DSMC_baseGcounter then
	DSMC_baseGcounter = 20000000
end
if not DSMC_baseUcounter then
	DSMC_baseUcounter = 19000000
end

--## LOCAL DYNAMIC TABLES (DBs)

groundgroupsDb    = {} -- used for general purpose on groups command
droneunitDb       = {} -- used mostly for artillery control
intelDb           = {} -- used for any enemy assessment evaluation. The getSA function is used for populating the db
mountedDb         = {} -- used for assign infantry teams to each capable vehicle or trucks
infcarrierDb      = {} -- used for store infantry carriers informations (i.e. available space)

--## LOCAL STATIC TABLES

-- used for prioritizing arty target by class
local classPriority     = {
    ["MLRS"] = 9.5,
    ["ARTY"] = 9.5,
    ["MBT"] = 9,
    ["ATGM"] = 8,
    ["SAM"] = 9.6,
    ["SAML"]= 5,
    ["SAMC"]= 5,
    ["SHORAD"] = 9.2,
    ["IFV"] = 7,
    ["APC"] = 4,
    ["RECCE"] = 3.5,
    ["AAA"] = 9,
    ["MISSILE"] = 4.5,
    ["MANPADS"] = 7.1,
    ["LOGI"] = 2,
    ["INF"] = 1,
    ["UNKN"] = 0.5,
    ["ARBN"] = 0,    
    ["SHIP"] = 2,  
}

-- used to identify if a group is suitable for supporting others in ground battle
local supportGroundClasses  = {
    ["MLRS"] = 2.1,
    ["ARTY"] = 2.3,
    ["MBT"] = 10,
    ["ATGM"] = 9,
    ["SAM"] = 3,
    ["SAML"]= 1,
    ["SAMC"]= 1,
    ["SHORAD"] = 5,
    ["IFV"] = 7,
    ["APC"] = 5.5,
    ["RECCE"] = 3.5,
    ["AAA"] = 2,
    ["MISSILE"] = 1,
    ["MANPADS"] = 0.8,
    ["LOGI"] = 1.2,
    ["INF"] = 0.5,
    ["UNKN"] = 0.9,
    --["ARBN"] = 0,
    --["SHIP"] = 0,  
}

-- used to identify if a group is suitable for supporting others in ground battle
local supportCounterAirClasses  = {
    ["MLRS"] = 0.5,
    ["ARTY"] = 1,
    ["MBT"] = 4,
    ["ATGM"] = 5,
    ["SAM"] = 10,
    ["SAML"]= 2,
    ["SAMC"]= 2,
    ["SHORAD"] = 9,
    ["IFV"] = 4.5,
    ["APC"] = 3,
    ["RECCE"] = 2.5,
    ["AAA"] = 7,
    ["MISSILE"] = 0.2,
    ["MANPADS"] = 8,
    ["LOGI"] = 1.2,
    ["INF"] = 0.1,
    ["UNKN"] = 2,
    --["ARBN"] = 0,
    --["SHIP"] = 0,  
}

-- used in multiple part of the scripts for defining reactions, speed, and smartness of the groups
local skills = {
    ["Average"] = {aim_delay = 170, skillVal = 4},
    ["High"] = {aim_delay = 130, skillVal = 9},
    ["Good"] = {aim_delay = 150, skillVal = 6},
    ["Excellent"] = {aim_delay = 110, skillVal = 12},   
	["Random"] = {aim_delay = 140, skillVal = 8},  -- skill val is NOT used in this case, it's replaced by a randomness.
}

-- used for define infantry teams carrier capacity by attribute. BEWARE: the table key are not "classes", are actual DCS attributes enum. Don't add "casual" things, stick to them. You can find a list here: https://wiki.hoggitworld.com/view/DCS_enum_attributes 
local dismountCarriers = {
    ["Trucks"] = 9,    -- this should be handled as a 3 teams of 4 each
    ["APC"] = 4,        -- this should be handled as a 2 teams of 4 each
    ["IFV"] = 4,        -- this should be handled as a 1 teams of 4 each
}

-- used for define infantry teams composition. In the table, p is the probability from 1 to 100, c is the composition
local dismountTeamsWest = { 
    ["rifle"] = {id = "rifle", p = 55, c = {
        [1] = "Soldier M4",
        [2] = "Soldier M4",
        [3] = "Soldier M4",
        [4] = "Soldier M249",
    }},
    ["mixed"] = {id = "mixed", p = 20, c = {
        [1] = "Soldier M4",
        [2] = "Paratrooper RPG-16",
        [3] = "Soldier M4",
        [4] = "Soldier M249",
    }},-- mixed is actually 3 rifle and 1 rpg      
    ["RPGs"] = {id = "RPGs", p = 9, c = {
        [1] = "Paratrooper RPG-16",
        [2] = "Paratrooper RPG-16",
        [3] = "Soldier M4",
        [4] = "Soldier M4",
    }},              
    ["manpads"] = {id = "manpads", p = 3, c = {
        [1] = "Stinger manpad",
        [2] = "Stinger manpad",
        [3] = "Soldier M4",
    }},  
}

local dismountTeamsEast = { 
    ["rifle"] = {id = "rifle", p = 55, c = {
        [1] = map == "Normandy" and "soldier_mauser98" or "Infantry AK ver3",
        [2] = map == "Normandy" and "soldier_mauser98" or "Infantry AK ver2",
        [3] = map == "Normandy" and "soldier_mauser98" or "Infantry AK ver2",
        [4] = map == "Normandy" and "soldier_mauser98" or "Infantry AK ver3",
    }},
    ["mixed"] = {id = "mixed", p = 20, c = {
        [1] = map == "Normandy" and "soldier_mauser98" or "Infantry AK ver2",
        [2] = "Paratrooper RPG-16",
        [3] = map == "Normandy" and "soldier_mauser98" or "Infantry AK ver3",
        [4] = map == "Normandy" and "soldier_mauser98" or "Infantry AK ver3",
    }},-- mixed is actually 3 rifle and 1 rpg      
    ["RPGs"] = {id = "RPGs", p = 9, c = {
        [1] = "Paratrooper RPG-16",
        [2] = "Paratrooper RPG-16",
        [3] = map == "Normandy" and "soldier_mauser98" or "Infantry AK ver2",
        [4] = map == "Normandy" and "soldier_mauser98" or "Infantry AK ver3",
    }},               
    ["manpads"] = {id = "manpads", p = 3, c = {
        [1] = map == "Normandy" and "soldier_mauser98" or "Infantry AK ver3",
        [2] = map == "Normandy" and "soldier_mauser98" or "Infantry AK ver3",
        [3] = map == "Normandy" and "soldier_mauser98" or "Infantry AK ver3",
    }},  
}

if env.mission and env.mission.date and env.mission.date.Year then
    local y = tonumber(env.mission.date.Year)

    if AIEN.config.AIEN_debugProcessDetail == true then
        env.info(("AIEN mission date: " .. tostring(y)))
    end

    if y < 1980 then
        dismountTeamsWest["manpads"] = nil
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info(("AIEN removed stinger"))
        end
    elseif y < 1970 then
        dismountTeamsEast["manpads"] = nil
        dismountTeamsWest["manpads"] = nil
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info(("AIEN removed all manpads"))
        end
    end
end



--## LINKED TABLES (or local if not available)
local tblThreatsRange                   = nil  -- this is a foundamental table cause it holds the firing range of any units, but mostly artillery one! Since the required data aren't available in the mission env, it can be either ported by DSMC (if used) or manually prompted. For the latter, obviously, it require to be manually updated. 
if EMBD then -- just for compatibility enhancement
    tblThreatsRange                = EMBD.tblThreatsRange
    if tblThreatsRange then
        for tId, tData in pairs(tblThreatsRange) do
            tData.attr = nil
        end
    end
end

if not tblThreatsRange then
	tblThreatsRange = {
        ["S-60_Type59_Artillery"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 259,
                [5] = "AA_flak",
                [6] = "Static AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 6000,
            ["detection"] = 5000,
        }, -- end of ["S-60_Type59_Artillery"]
        ["SD10 Loadout"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 96,
                [5] = "Missile",
                [6] = "NonArmoredUnits",
                [7] = "NonAndLightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0,
        }, -- end of ["SD10 Loadout"]
        ["CHAP_T64BV"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 357,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Datalink",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 4000,
            ["irsignature"] = 0.11,
            ["detection"] = 5000,
            ["threatmin"] = 100,
        }, -- end of ["CHAP_T64BV"]
        ["Silkworm_SR"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 263,
                [5] = "DetectionByAWACS",
                [6] = "Artillery",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Ground Units Non Airdefence",
                [10] = "Armed ground units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Armed vehicles",
                [14] = "Indirect fire",
                [15] = "NonAndLightArmoredUnits",
                [16] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 200000,
            ["irsignature"] = 0.05,
        }, -- end of ["Silkworm_SR"]
        ["SKP-11"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["SKP-11"]
        ["Type_96_25mm_AA"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 376,
                [5] = "AA_flak",
                [6] = "Static AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 3500,
            ["detection"] = 10000,
            ["irsignature"] = 0.01,
        }, -- end of ["Type_96_25mm_AA"]
        ["CHAP_TorM2"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 102,
                [4] = 363,
                [5] = "AA_missile",
                [6] = "SR SAM",
                [7] = "SAM SR",
                [8] = "SAM TR",
                [9] = "RADAR_BAND1_FOR_ARM",
                [10] = "Datalink",
                [11] = "All",
                [12] = "Ground Units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "NonAndLightArmoredUnits",
                [16] = "NonArmoredUnits",
                [17] = "Air Defence",
                [18] = "SAM related",
                [19] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 16000,
            ["irsignature"] = 0.09,
            ["detection"] = 32000,
            ["threatmin"] = 1500,
        }, -- end of ["CHAP_TorM2"]
        ["BMP-1"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 104,
                [4] = 7,
                [5] = "IFV",
                [6] = "ATGM",
                [7] = "Infantry carriers",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "NonAndLightArmoredUnits",
                [18] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3000,
            ["detection"] = 0,
            ["irsignature"] = 0.085,
        }, -- end of ["BMP-1"]
        ["M-113"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 10,
                [5] = "APC",
                [6] = "Datalink",
                [7] = "Infantry carriers",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "NonAndLightArmoredUnits",
                [18] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1200,
            ["detection"] = 0,
            ["irsignature"] = 0.09,
        }, -- end of ["M-113"]
        ["Gepard"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 105,
                [4] = 38,
                [5] = "AA_flak",
                [6] = "Mobile AAA",
                [7] = "SAM SR",
                [8] = "SAM TR",
                [9] = "RADAR_BAND1_FOR_ARM",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
                [12] = "Air Defence",
                [13] = "Armed Air Defence",
                [14] = "Rocket Attack Valid AirDefence",
                [15] = "AAA",
                [16] = "All",
                [17] = "Ground Units",
                [18] = "Vehicles",
                [19] = "Ground vehicles",
                [20] = "SAM related",
                [21] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 4000,
            ["detection"] = 15000,
            ["irsignature"] = 0.1,
        }, -- end of ["Gepard"]
        ["M 818"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "Datalink",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "Ground Units Non Airdefence",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["M 818"]
        ["Soldier RPG"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 90,
                [5] = "Infantry",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 500,
            ["detection"] = 0,
            ["irsignature"] = 0.004,
        }, -- end of ["Soldier RPG"]
        ["rapier_fsa_launcher"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 260,
                [5] = "AA_missile",
                [6] = "SR SAM",
                [7] = "SAM SR",
                [8] = "SAM TR",
                [9] = "SAM LL",
                [10] = "RADAR_BAND1_FOR_ARM",
                [11] = "RADAR_BAND2_FOR_ARM",
                [12] = "All",
                [13] = "Ground Units",
                [14] = "Vehicles",
                [15] = "Ground vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "NonArmoredUnits",
                [18] = "Air Defence",
                [19] = "SAM related",
                [20] = "SAM elements",
                [21] = "Armed Air Defence",
            }, -- end of ["attr"]
            ["threat"] = 6800,
            ["detection"] = 30000,
            ["irsignature"] = 0.03,
        }, -- end of ["rapier_fsa_launcher"]
        ["Type_94_Truck"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.075,
        }, -- end of ["Type_94_Truck"]
        ["CHAP_M142_ATACMS_M48"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 27,
                [4] = 367,
                [5] = "MLRS",
                [6] = "Datalink",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Ground Units Non Airdefence",
                [10] = "Armed ground units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Armed vehicles",
                [14] = "Indirect fire",
                [15] = "NonAndLightArmoredUnits",
                [16] = "LightArmoredUnits",
                [17] = "Artillery",
            }, -- end of ["attr"]
            ["threat"] = 300000,
            ["irsignature"] = 0.075,
            ["detection"] = 0,
            ["threatmin"] = 50000,
        }, -- end of ["CHAP_M142_ATACMS_M48"]
        ["L118_Unit"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 8,
                [3] = 26,
                [4] = 349,
                [5] = "Artillery",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "Armed vehicles",
                [13] = "Indirect fire",
                [14] = "NonAndLightArmoredUnits",
                [15] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 17200,
            ["detection"] = 17500,
        }, -- end of ["L118_Unit"]
        ["S-300PS 5P85C ln"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 8,
                [5] = "AA_missile",
                [6] = "SAM LL",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Air Defence",
                [14] = "SAM related",
                [15] = "SAM elements",
                [16] = "Armed Air Defence",
            }, -- end of ["attr"]
            ["threat"] = 120000,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["S-300PS 5P85C ln"]
        ["Merkava_Mk4"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 16,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Datalink",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3500,
            ["detection"] = 0,
            ["irsignature"] = 0.12,
        }, -- end of ["Merkava_Mk4"]
        ["Patriot cp"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 36,
                [5] = "Trucks",
                [6] = "SAM CC",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "Ground Units Non Airdefence",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Unarmed vehicles",
                [15] = "Air Defence",
                [16] = "SAM related",
                [17] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.05,
        }, -- end of ["Patriot cp"]
        ["ATMZ-5"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 4,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["ATMZ-5"]
        ["5p73 s-125 ln"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 74,
                [5] = "AA_missile",
                [6] = "MR SAM",
                [7] = "SAM LL",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "SAM related",
                [16] = "SAM elements",
                [17] = "Armed Air Defence",
            }, -- end of ["attr"]
            ["threat"] = 18000,
            ["detection"] = 0,
            ["irsignature"] = 0.02,
        }, -- end of ["5p73 s-125 ln"]
        ["house2arm"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 96,
                [5] = "Fortifications",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "AntiAir Armed Vehicles",
                [11] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 800,
            ["detection"] = 0,
            ["irsignature"] = 0.007,
        }, -- end of ["house2arm"]
        ["ural_atz5_civil"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 386,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["ural_atz5_civil"]
        ["B600_drivable"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 38,
                [5] = "Cars",
                [6] = "human_vehicle",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "Ground Units Non Airdefence",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
        }, -- end of ["B600_drivable"]
        ["T-72B"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 16,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 4000,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["T-72B"]
        ["T155_Firtina"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 302,
                [5] = "Artillery",
                [6] = "Datalink",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Ground Units Non Airdefence",
                [10] = "Armed ground units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Armed vehicles",
                [14] = "Indirect fire",
                [15] = "NonAndLightArmoredUnits",
                [16] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 41000,
            ["detection"] = 0,
            ["irsignature"] = 0.11,
        }, -- end of ["T155_Firtina"]
        ["55G6 EWR"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 2,
                [5] = "EWR",
                [6] = "NonAndLightArmoredUnits",
                [7] = "NonArmoredUnits",
                [8] = "Air Defence",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Air Defence vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 400000,
            ["irsignature"] = 0.07,
        }, -- end of ["55G6 EWR"]
        ["Suidae"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 47,
                [5] = "Cars",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.004,
        }, -- end of ["Suidae"]
        ["prmg_loc_beacon"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 385,
                [5] = "PRMG_LOCALIZER",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["prmg_loc_beacon"]
        ["Predator GCS"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.05,
        }, -- end of ["Predator GCS"]
        ["hy_launcher"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 339,
                [5] = "SS_missile",
                [6] = "Artillery",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Ground Units Non Airdefence",
                [10] = "Armed ground units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Armed vehicles",
                [14] = "Indirect fire",
                [15] = "NonAndLightArmoredUnits",
                [16] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 100000,
            ["detection"] = 100000,
            ["irsignature"] = 0.01,
        }, -- end of ["hy_launcher"]
        ["P20_drivable"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 38,
                [5] = "Cars",
                [6] = "human_vehicle",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "Ground Units Non Airdefence",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
        }, -- end of ["P20_drivable"]
        ["Uragan_BM-27"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 27,
                [4] = 63,
                [5] = "MLRS",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "Armed vehicles",
                [13] = "Indirect fire",
                [14] = "NonAndLightArmoredUnits",
                [15] = "LightArmoredUnits",
                [16] = "Artillery",
            }, -- end of ["attr"]
            ["threat"] = 35800,
            ["irsignature"] = 0.08,
            ["detection"] = 0,
            ["threatmin"] = 11500,
        }, -- end of ["Uragan_BM-27"]
        ["houseA_arm"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 96,
                [5] = "Fortifications",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "AntiAir Armed Vehicles",
                [11] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 800,
            ["detection"] = 0,
            ["irsignature"] = 0.007,
        }, -- end of ["houseA_arm"]
        ["SAU Gvozdika"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 1,
                [5] = "Artillery",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "Armed vehicles",
                [13] = "Indirect fire",
                [14] = "NonAndLightArmoredUnits",
                [15] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 15000,
            ["irsignature"] = 0.09,
            ["detection"] = 0,
            ["threatmin"] = 30,
        }, -- end of ["SAU Gvozdika"]
        ["HQ-7_LN_P"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 102,
                [4] = 346,
                [5] = "AA_missile",
                [6] = "SR SAM",
                [7] = "SAM SR",
                [8] = "SAM TR",
                [9] = "SAM LL",
                [10] = "RADAR_BAND1_FOR_ARM",
                [11] = "RADAR_BAND2_FOR_ARM",
                [12] = "All",
                [13] = "Ground Units",
                [14] = "Vehicles",
                [15] = "Ground vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "NonArmoredUnits",
                [18] = "Air Defence",
                [19] = "SAM related",
                [20] = "SAM elements",
                [21] = "Armed Air Defence",
            }, -- end of ["attr"]
            ["threat"] = 15000,
            ["detection"] = 20000,
            ["irsignature"] = 0.08,
        }, -- end of ["HQ-7_LN_P"]
        ["snr s-125 tr"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 73,
                [5] = "MR SAM",
                [6] = "SAM TR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "RADAR_BAND2_FOR_ARM",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "NonAndLightArmoredUnits",
                [14] = "NonArmoredUnits",
                [15] = "Air Defence",
                [16] = "SAM related",
                [17] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 100000,
            ["irsignature"] = 0.06,
        }, -- end of ["snr s-125 tr"]
        ["Predator TrojanSpirit"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.05,
        }, -- end of ["Predator TrojanSpirit"]
        ["CHAP_T90M"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 352,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Datalink",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 5000,
            ["irsignature"] = 0.1,
            ["detection"] = 8000,
            ["threatmin"] = 100,
        }, -- end of ["CHAP_T90M"]
        ["SAU Msta"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 1,
                [5] = "Artillery",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "Armed vehicles",
                [13] = "Indirect fire",
                [14] = "NonAndLightArmoredUnits",
                [15] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 23500,
            ["irsignature"] = 0.1,
            ["detection"] = 0,
            ["threatmin"] = 30,
        }, -- end of ["SAU Msta"]
        ["Stinger comm dsr"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 59,
                [5] = "MANPADS AUX",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
                [12] = "Infantry",
                [13] = "Rocket Attack Valid AirDefence",
                [14] = "Vehicles",
                [15] = "Ground vehicles",
                [16] = "Air Defence",
                [17] = "SAM related",
                [18] = "SAM elements",
                [19] = "SAM AUX",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 5000,
            ["irsignature"] = 0.004,
        }, -- end of ["Stinger comm dsr"]
        ["Vulcan"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 105,
                [4] = 46,
                [5] = "AA_flak",
                [6] = "SAM TR",
                [7] = "Mobile AAA",
                [8] = "Datalink",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "NonAndLightArmoredUnits",
                [14] = "NonArmoredUnits",
                [15] = "Air Defence",
                [16] = "SAM related",
                [17] = "SAM elements",
                [18] = "Armed Air Defence",
                [19] = "Rocket Attack Valid AirDefence",
                [20] = "AAA",
            }, -- end of ["attr"]
            ["threat"] = 2000,
            ["detection"] = 5000,
            ["irsignature"] = 0.09,
        }, -- end of ["Vulcan"]
        ["Tankcartrinity"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 8,
                [3] = 100,
                [4] = 51,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0,
        }, -- end of ["Tankcartrinity"]
        ["2S6 Tunguska"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 103,
                [4] = 29,
                [5] = "AA_missile",
                [6] = "AA_flak",
                [7] = "Mobile AAA",
                [8] = "SR SAM",
                [9] = "SAM SR",
                [10] = "SAM TR",
                [11] = "RADAR_BAND1_FOR_ARM",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "Armed Air Defence",
                [16] = "Rocket Attack Valid AirDefence",
                [17] = "AAA",
                [18] = "All",
                [19] = "Ground Units",
                [20] = "Vehicles",
                [21] = "Ground vehicles",
                [22] = "SAM related",
                [23] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 8000,
            ["detection"] = 18000,
            ["irsignature"] = 0.1,
        }, -- end of ["2S6 Tunguska"]
        ["CHAP_IRISTSLM_LN"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 361,
                [5] = "AA_missile",
                [6] = "SAM LL",
                [7] = "Datalink",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "SAM related",
                [16] = "SAM elements",
                [17] = "Armed Air Defence",
            }, -- end of ["attr"]
            ["threat"] = 40000,
            ["irsignature"] = 0.08,
            ["detection"] = 0,
            ["threatmin"] = 1000,
        }, -- end of ["CHAP_IRISTSLM_LN"]
        ["tacr2a"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 25,
                [3] = 14,
                [4] = 340,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
        }, -- end of ["tacr2a"]
        ["S_75M_Volhov"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 380,
                [5] = "AA_missile",
                [6] = "LR SAM",
                [7] = "SAM LL",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "SAM related",
                [16] = "SAM elements",
                [17] = "Armed Air Defence",
            }, -- end of ["attr"]
            ["threat"] = 43000,
            ["irsignature"] = 0.03,
            ["detection"] = 0,
            ["threatmin"] = 7000,
        }, -- end of ["S_75M_Volhov"]
        ["BMP-2"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 104,
                [4] = 7,
                [5] = "IFV",
                [6] = "ATGM",
                [7] = "Infantry carriers",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "NonAndLightArmoredUnits",
                [18] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3000,
            ["detection"] = 0,
            ["irsignature"] = 0.09,
        }, -- end of ["BMP-2"]
        ["Leopard-2"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 299,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3500,
            ["detection"] = 0,
            ["irsignature"] = 0.12,
        }, -- end of ["Leopard-2"]
        ["generator_5i57"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 9,
                [3] = 25,
                [4] = 293,
                [5] = "AD Auxillary Equipment",
                [6] = "NonAndLightArmoredUnits",
                [7] = "NonArmoredUnits",
                [8] = "Air Defence",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Air Defence vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.07,
        }, -- end of ["generator_5i57"]
        ["VAB_Mephisto"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 104,
                [4] = 80,
                [5] = "IFV",
                [6] = "ATGM",
                [7] = "Datalink",
                [8] = "Infantry carriers",
                [9] = "Armored vehicles",
                [10] = "All",
                [11] = "Ground Units",
                [12] = "Ground Units Non Airdefence",
                [13] = "Armed ground units",
                [14] = "Vehicles",
                [15] = "Ground vehicles",
                [16] = "Armed vehicles",
                [17] = "AntiAir Armed Vehicles",
                [18] = "NonAndLightArmoredUnits",
                [19] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3800,
            ["detection"] = 0,
            ["irsignature"] = 0.085,
        }, -- end of ["VAB_Mephisto"]
        ["Strela-10M3"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 104,
                [4] = 26,
                [5] = "AA_missile",
                [6] = "SR SAM",
                [7] = "IR Guided SAM",
                [8] = "SAM TR",
                [9] = "NonAndLightArmoredUnits",
                [10] = "NonArmoredUnits",
                [11] = "Air Defence",
                [12] = "SAM related",
                [13] = "Armed Air Defence",
                [14] = "All",
                [15] = "Ground Units",
                [16] = "Vehicles",
                [17] = "Ground vehicles",
                [18] = "SAM",
                [19] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 5000,
            ["detection"] = 8000,
            ["irsignature"] = 0.085,
        }, -- end of ["Strela-10M3"]
        ["M-109"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 1,
                [5] = "Artillery",
                [6] = "Datalink",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Ground Units Non Airdefence",
                [10] = "Armed ground units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Armed vehicles",
                [14] = "Indirect fire",
                [15] = "NonAndLightArmoredUnits",
                [16] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 22000,
            ["irsignature"] = 0.11,
            ["detection"] = 0,
            ["threatmin"] = 30,
        }, -- end of ["M-109"]
        ["Wespe124"] =
        {
            ["threat"] = 10400,
            ["detection"] = 0,
            ["threatmin"] = 30,
        }, -- end of ["Wespe124"]
        ["LeFH_18-40-105"] =
        {
            ["threat"] = 10200,
            ["detection"] = 0,
            ["threatmin"] = 30,
        }, -- end of ["LeFH_18-40-105"]
        ["M2A1-105"] =
        {
            ["threat"] = 11100,
            ["detection"] = 0,
            ["threatmin"] = 30,
        }, -- end of ["M2A1-105"]
        ["LAZ Bus"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 58,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["LAZ Bus"]
        ["TZ-22_KrAZ"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 312,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.09,
        }, -- end of ["TZ-22_KrAZ"]
        ["MaxxPro_MRAP"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 347,
                [5] = "APC",
                [6] = "Datalink",
                [7] = "Infantry carriers",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "NonAndLightArmoredUnits",
                [18] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1200,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["MaxxPro_MRAP"]
        ["Paratrooper RPG-16"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 90,
                [5] = "Infantry",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 500,
            ["detection"] = 0,
            ["irsignature"] = 0.004,
        }, -- end of ["Paratrooper RPG-16"]
        ["Smerch"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 27,
                [4] = 63,
                [5] = "MLRS",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "Armed vehicles",
                [13] = "Indirect fire",
                [14] = "NonAndLightArmoredUnits",
                [15] = "LightArmoredUnits",
                [16] = "Artillery",
            }, -- end of ["attr"]
            ["threat"] = 70000,
            ["irsignature"] = 0.09,
            ["detection"] = 0,
            ["threatmin"] = 20000,
        }, -- end of ["Smerch"]
        ["M978 HEMTT Tanker"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["M978 HEMTT Tanker"]
        ["Wellcarnsc"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 8,
                [3] = 100,
                [4] = 51,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0,
        }, -- end of ["Wellcarnsc"]
        ["Marder"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 7,
                [5] = "IFV",
                [6] = "ATGM",
                [7] = "Infantry carriers",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "NonAndLightArmoredUnits",
                [18] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1500,
            ["detection"] = 0,
            ["irsignature"] = 0.085,
        }, -- end of ["Marder"]
        ["BRDM-2"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 10,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1600,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["BRDM-2"]
        ["Sd_Kfz_251"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 10,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1100,
            ["detection"] = 0,
            ["irsignature"] = 0.075,
        }, -- end of ["Sd_Kfz_251"]
        ["LiAZ Bus"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 58,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["LiAZ Bus"]
        ["Trolley bus"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 49,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.06,
        }, -- end of ["Trolley bus"]
        ["tt_KORD"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 324,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1200,
            ["detection"] = 5000,
            ["irsignature"] = 0.08,
        }, -- end of ["tt_KORD"]
        ["Tigr_233036"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 10,
                [5] = "APC",
                [6] = "human_vehicle",
                [7] = "Infantry carriers",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "NonAndLightArmoredUnits",
                [18] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.075,
        }, -- end of ["Tigr_233036"]
        ["MAZ-6303"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 70,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["MAZ-6303"]
        ["LAV-25"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 7,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 2500,
            ["detection"] = 0,
            ["irsignature"] = 0.085,
        }, -- end of ["LAV-25"]
        ["GPS_Spoofer_Red"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 382,
                [5] = "Trucks",
                [6] = "Jammer",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "Ground Units Non Airdefence",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["irsignature"] = 0.07,
        }, -- end of ["GPS_Spoofer_Red"]
        ["TugHarlan_drivable"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 38,
                [5] = "Cars",
                [6] = "human_vehicle",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "Ground Units Non Airdefence",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
        }, -- end of ["TugHarlan_drivable"]
        ["UAZ-469"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 38,
                [5] = "Cars",
                [6] = "human_vehicle",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "Ground Units Non Airdefence",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.07,
        }, -- end of ["UAZ-469"]
        ["FPS-117 Dome"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 327,
                [5] = "EWR",
                [6] = "NonAndLightArmoredUnits",
                [7] = "NonArmoredUnits",
                [8] = "Air Defence",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Air Defence vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 400000,
            ["irsignature"] = 0.07,
        }, -- end of ["FPS-117 Dome"]
        ["RD_75"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 337,
                [5] = "MR SAM",
                [6] = "SAM TR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "RADAR_BAND2_FOR_ARM",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "NonAndLightArmoredUnits",
                [14] = "NonArmoredUnits",
                [15] = "Air Defence",
                [16] = "SAM related",
                [17] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 100000,
            ["irsignature"] = 0.05,
        }, -- end of ["RD_75"]
        ["2B11 mortar"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 1,
                [5] = "Artillery",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "Armed vehicles",
                [13] = "Indirect fire",
                [14] = "NonAndLightArmoredUnits",
                [15] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 7000,
            ["irsignature"] = 0.005,
            ["detection"] = 0,
            ["threatmin"] = 30,
        }, -- end of ["2B11 mortar"]
        ["Soldier stinger"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 56,
                [5] = "MANPADS",
                [6] = "IR Guided SAM",
                [7] = "New infantry",
                [8] = "NonAndLightArmoredUnits",
                [9] = "NonArmoredUnits",
                [10] = "Air Defence",
                [11] = "SAM related",
                [12] = "Armed Air Defence",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
                [17] = "SAM",
                [18] = "Ground Units Non Airdefence",
                [19] = "Armed ground units",
                [20] = "Infantry",
                [21] = "Rocket Attack Valid AirDefence",
            }, -- end of ["attr"]
            ["threat"] = 4500,
            ["detection"] = 5000,
            ["irsignature"] = 0.004,
        }, -- end of ["Soldier stinger"]
        ["PL8 Loadout"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 96,
                [5] = "Missile",
                [6] = "NonArmoredUnits",
                [7] = "NonAndLightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0,
        }, -- end of ["PL8 Loadout"]
        ["Ural-4320T"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 75,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["Ural-4320T"]
        ["RPC_5N62V"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 313,
                [5] = "LR SAM",
                [6] = "SAM TR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "RADAR_BAND2_FOR_ARM",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "NonAndLightArmoredUnits",
                [14] = "NonArmoredUnits",
                [15] = "Air Defence",
                [16] = "SAM related",
                [17] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 400000,
        }, -- end of ["RPC_5N62V"]
        ["HL_ZU-23"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 325,
                [5] = "AA_flak",
                [6] = "Mobile AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 2500,
            ["detection"] = 5000,
            ["irsignature"] = 0.04,
        }, -- end of ["HL_ZU-23"]
        ["Infantry AK ver3"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 90,
                [5] = "Infantry",
                [6] = "New infantry",
                [7] = "Skeleton_type_A",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 500,
            ["detection"] = 0,
            ["irsignature"] = 0.004,
        }, -- end of ["Infantry AK ver3"]
        ["M-1 Abrams"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 16,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Datalink",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3500,
            ["detection"] = 0,
            ["irsignature"] = 0.15,
        }, -- end of ["M-1 Abrams"]
        ["Bedford_MWD"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.07,
        }, -- end of ["Bedford_MWD"]
        ["Kub 1S91 str"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 21,
                [5] = "MR SAM",
                [6] = "SAM SR",
                [7] = "SAM TR",
                [8] = "RADAR_BAND1_FOR_ARM",
                [9] = "RADAR_BAND2_FOR_ARM",
                [10] = "All",
                [11] = "Ground Units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "NonAndLightArmoredUnits",
                [15] = "NonArmoredUnits",
                [16] = "Air Defence",
                [17] = "SAM related",
                [18] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 70000,
            ["irsignature"] = 0.085,
        }, -- end of ["Kub 1S91 str"]
        ["CHAP_TOS1A"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = "</WSTYPE>",
                [4] = "MLRS",
                [5] = "All",
                [6] = "Ground Units",
                [7] = "Ground Units Non Airdefence",
                [8] = "Armed ground units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "Armed vehicles",
                [12] = "Indirect fire",
                [13] = "NonAndLightArmoredUnits",
                [14] = "LightArmoredUnits",
                [15] = "Artillery",
            }, -- end of ["attr"]
            ["threat"] = 6000,
            ["irsignature"] = 0.11,
            ["detection"] = 0,
            ["threatmin"] = 400,
        }, -- end of ["CHAP_TOS1A"]
        ["M1126 Stryker ICV"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 80,
                [5] = "APC",
                [6] = "Datalink",
                [7] = "Infantry carriers",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "NonAndLightArmoredUnits",
                [18] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1200,
            ["detection"] = 0,
            ["irsignature"] = 0.085,
        }, -- end of ["M1126 Stryker ICV"]
        ["GAZ-66"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 67,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["GAZ-66"]
        ["Type_98_So_Da"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 10,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["Type_98_So_Da"]
        ["HL_DSHK"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 321,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1200,
            ["detection"] = 5000,
            ["irsignature"] = 0.08,
        }, -- end of ["HL_DSHK"]
        ["Soldier AK"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 90,
                [5] = "Infantry",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 500,
            ["detection"] = 0,
            ["irsignature"] = 0.004,
        }, -- end of ["Soldier AK"]
        ["BMD-1"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 104,
                [4] = 7,
                [5] = "IFV",
                [6] = "ATGM",
                [7] = "Infantry carriers",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "NonAndLightArmoredUnits",
                [18] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3000,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["BMD-1"]
        ["Kub 2P25 ln"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 22,
                [5] = "AA_missile",
                [6] = "SAM LL",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Air Defence",
                [14] = "SAM related",
                [15] = "SAM elements",
                [16] = "Armed Air Defence",
            }, -- end of ["attr"]
            ["threat"] = 25000,
            ["detection"] = 0,
            ["irsignature"] = 0.085,
        }, -- end of ["Kub 2P25 ln"]
        ["HQ-7_STR_SP"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 278,
                [5] = "SR SAM",
                [6] = "SAM CC",
                [7] = "SAM SR",
                [8] = "RADAR_BAND1_FOR_ARM",
                [9] = "RADAR_BAND2_FOR_ARM",
                [10] = "All",
                [11] = "Ground Units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "NonAndLightArmoredUnits",
                [15] = "NonArmoredUnits",
                [16] = "Air Defence",
                [17] = "SAM related",
                [18] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 30000,
            ["irsignature"] = 0.08,
        }, -- end of ["HQ-7_STR_SP"]
        ["Cobra"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 10,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1200,
            ["detection"] = 0,
            ["irsignature"] = 0.07,
        }, -- end of ["Cobra"]
        ["MLRS FDDM"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 14,
                [5] = "APC",
                [6] = "Datalink",
                [7] = "Infantry carriers",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "NonAndLightArmoredUnits",
                [18] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1200,
            ["detection"] = 0,
            ["irsignature"] = 0.075,
        }, -- end of ["MLRS FDDM"]
        ["bofors40"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 47,
                [5] = "AA_flak",
                [6] = "Static AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 4000,
            ["detection"] = 0,
            ["irsignature"] = 0.01,
        }, -- end of ["bofors40"]
        ["ZU-23 Insurgent"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 70,
                [5] = "AA_flak",
                [6] = "Static AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 2500,
            ["detection"] = 5000,
            ["irsignature"] = 0.006,
        }, -- end of ["ZU-23 Insurgent"]
        ["Ural-4320-31"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["Ural-4320-31"]
        ["Hawk sr"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 39,
                [5] = "MR SAM",
                [6] = "SAM SR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "RADAR_BAND2_FOR_ARM",
                [9] = "Datalink",
                [10] = "All",
                [11] = "Ground Units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "NonAndLightArmoredUnits",
                [15] = "NonArmoredUnits",
                [16] = "Air Defence",
                [17] = "SAM related",
                [18] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 90000,
            ["irsignature"] = 0.06,
        }, -- end of ["Hawk sr"]
        ["TACAN_beacon"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 96,
                [5] = "Fortifications",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "AntiAir Armed Vehicles",
                [11] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.005,
        }, -- end of ["TACAN_beacon"]
        ["SNR_75V"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 256,
                [5] = "MR SAM",
                [6] = "SAM TR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "RADAR_BAND2_FOR_ARM",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "NonAndLightArmoredUnits",
                [14] = "NonArmoredUnits",
                [15] = "Air Defence",
                [16] = "SAM related",
                [17] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 100000,
            ["irsignature"] = 0.05,
        }, -- end of ["SNR_75V"]
        ["rsbn_beacon"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 383,
                [5] = "RSBN",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["rsbn_beacon"]
        ["Stinger comm"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 57,
                [5] = "MANPADS AUX",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
                [12] = "Infantry",
                [13] = "Rocket Attack Valid AirDefence",
                [14] = "Vehicles",
                [15] = "Ground vehicles",
                [16] = "Air Defence",
                [17] = "SAM related",
                [18] = "SAM elements",
                [19] = "SAM AUX",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 5000,
            ["irsignature"] = 0.004,
        }, -- end of ["Stinger comm"]
        ["outpost"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 96,
                [5] = "Fortifications",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "AntiAir Armed Vehicles",
                [11] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 800,
            ["detection"] = 0,
            ["irsignature"] = 0.007,
        }, -- end of ["outpost"]
        ["prmg_gp_beacon"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 384,
                [5] = "PRMG_GLIDEPATH",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["prmg_gp_beacon"]
        ["Ural-375"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 40,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["Ural-375"]
        ["Osa 9A33 ln"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 102,
                [4] = 23,
                [5] = "AA_missile",
                [6] = "SR SAM",
                [7] = "SAM SR",
                [8] = "SAM TR",
                [9] = "RADAR_BAND2_FOR_ARM",
                [10] = "All",
                [11] = "Ground Units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "NonAndLightArmoredUnits",
                [15] = "NonArmoredUnits",
                [16] = "Air Defence",
                [17] = "SAM related",
                [18] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 10300,
            ["detection"] = 30000,
            ["irsignature"] = 0.08,
        }, -- end of ["Osa 9A33 ln"]
        ["Paratrooper AKS-74"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 90,
                [5] = "Infantry",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 500,
            ["detection"] = 0,
            ["irsignature"] = 0.004,
        }, -- end of ["Paratrooper AKS-74"]
        ["Igla manpad INS"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 62,
                [5] = "MANPADS",
                [6] = "IR Guided SAM",
                [7] = "New infantry",
                [8] = "NonAndLightArmoredUnits",
                [9] = "NonArmoredUnits",
                [10] = "Air Defence",
                [11] = "SAM related",
                [12] = "Armed Air Defence",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
                [17] = "SAM",
                [18] = "Ground Units Non Airdefence",
                [19] = "Armed ground units",
                [20] = "Infantry",
                [21] = "Rocket Attack Valid AirDefence",
            }, -- end of ["attr"]
            ["threat"] = 5200,
            ["detection"] = 5000,
            ["irsignature"] = 0.004,
        }, -- end of ["Igla manpad INS"]
        ["M1045 HMMWV TOW"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 104,
                [4] = 14,
                [5] = "APC",
                [6] = "ATGM",
                [7] = "Datalink",
                [8] = "Infantry carriers",
                [9] = "Armored vehicles",
                [10] = "All",
                [11] = "Ground Units",
                [12] = "Ground Units Non Airdefence",
                [13] = "Armed ground units",
                [14] = "Vehicles",
                [15] = "Ground vehicles",
                [16] = "Armed vehicles",
                [17] = "AntiAir Armed Vehicles",
                [18] = "NonAndLightArmoredUnits",
                [19] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3800,
            ["detection"] = 0,
            ["irsignature"] = 0.75,
        }, -- end of ["M1045 HMMWV TOW"]
        ["CHAP_M142_GMLRS_M31"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 27,
                [4] = 365,
                [5] = "MLRS",
                [6] = "Datalink",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Ground Units Non Airdefence",
                [10] = "Armed ground units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Armed vehicles",
                [14] = "Indirect fire",
                [15] = "NonAndLightArmoredUnits",
                [16] = "LightArmoredUnits",
                [17] = "Artillery",
            }, -- end of ["attr"]
            ["threat"] = 65000,
            ["irsignature"] = 0.075,
            ["detection"] = 0,
            ["threatmin"] = 15000,
        }, -- end of ["CHAP_M142_GMLRS_M31"]
        ["HQ-7_LN_SP"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 102,
                [4] = 277,
                [5] = "AA_missile",
                [6] = "SR SAM",
                [7] = "SAM TR",
                [8] = "SAM LL",
                [9] = "RADAR_BAND1_FOR_ARM",
                [10] = "RADAR_BAND2_FOR_ARM",
                [11] = "All",
                [12] = "Ground Units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "NonAndLightArmoredUnits",
                [16] = "NonArmoredUnits",
                [17] = "Air Defence",
                [18] = "SAM related",
                [19] = "SAM elements",
                [20] = "Armed Air Defence",
            }, -- end of ["attr"]
            ["threat"] = 15000,
            ["detection"] = 20000,
            ["irsignature"] = 0.08,
        }, -- end of ["HQ-7_LN_SP"]
        ["SAU 2-C9"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 1,
                [5] = "Artillery",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "Armed vehicles",
                [13] = "Indirect fire",
                [14] = "NonAndLightArmoredUnits",
                [15] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 7000,
            ["irsignature"] = 0.09,
            ["detection"] = 0,
            ["threatmin"] = 30,
        }, -- end of ["SAU 2-C9"]
        ["SAU Akatsia"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 1,
                [5] = "Artillery",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "Armed vehicles",
                [13] = "Indirect fire",
                [14] = "NonAndLightArmoredUnits",
                [15] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 17000,
            ["irsignature"] = 0.095,
            ["detection"] = 0,
            ["threatmin"] = 30,
        }, -- end of ["SAU Akatsia"]
        ["CHAP_M142_ATACMS_M39A1"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 27,
                [4] = 366,
                [5] = "MLRS",
                [6] = "Datalink",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Ground Units Non Airdefence",
                [10] = "Armed ground units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Armed vehicles",
                [14] = "Indirect fire",
                [15] = "NonAndLightArmoredUnits",
                [16] = "LightArmoredUnits",
                [17] = "Artillery",
            }, -- end of ["attr"]
            ["threat"] = 300000,
            ["irsignature"] = 0.075,
            ["detection"] = 0,
            ["threatmin"] = 50000,
        }, -- end of ["CHAP_M142_ATACMS_M39A1"]
        ["MCV-80"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 10,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 2500,
            ["detection"] = 0,
            ["irsignature"] = 0.09,
        }, -- end of ["MCV-80"]
        ["ES44AH"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 8,
                [3] = 100,
                [4] = 48,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.15,
        }, -- end of ["ES44AH"]
        ["CHAP_MATV"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 354,
                [5] = "APC",
                [6] = "Datalink",
                [7] = "Infantry carriers",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "NonAndLightArmoredUnits",
                [18] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1200,
            ["detection"] = 0,
            ["irsignature"] = 0.085,
        }, -- end of ["CHAP_MATV"]
        ["Type_3_80mm_AA"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 374,
                [5] = "AA_flak",
                [6] = "Static AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 3200,
            ["detection"] = 10000,
            ["irsignature"] = 0.01,
        }, -- end of ["Type_3_80mm_AA"]
        ["VAZ Car"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 47,
                [5] = "Cars",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.065,
        }, -- end of ["VAZ Car"]
        ["Infantry AK Ins"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 90,
                [5] = "Infantry",
                [6] = "New infantry",
                [7] = "Skeleton_type_A",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 500,
            ["detection"] = 0,
            ["irsignature"] = 0.004,
        }, -- end of ["Infantry AK Ins"]
        ["ATZ-60_Maz"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 310,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["ATZ-60_Maz"]
        ["ZIL-4331"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 71,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["ZIL-4331"]
        ["ZIL-131 KUNG"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 79,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["ZIL-131 KUNG"]
        ["Patriot str"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 34,
                [5] = "LR SAM",
                [6] = "SAM SR",
                [7] = "SAM TR",
                [8] = "RADAR_BAND1_FOR_ARM",
                [9] = "Datalink",
                [10] = "All",
                [11] = "Ground Units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "NonAndLightArmoredUnits",
                [15] = "NonArmoredUnits",
                [16] = "Air Defence",
                [17] = "SAM related",
                [18] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 160000,
            ["irsignature"] = 0.07,
        }, -- end of ["Patriot str"]
        ["ZiL-131 APA-80"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["ZiL-131 APA-80"]
        ["BMP-3"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 104,
                [4] = 7,
                [5] = "IFV",
                [6] = "ATGM",
                [7] = "Infantry carriers",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "NonAndLightArmoredUnits",
                [18] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 4000,
            ["detection"] = 0,
            ["irsignature"] = 0.095,
        }, -- end of ["BMP-3"]
        ["rapier_fsa_blindfire_radar"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 262,
                [5] = "SR SAM",
                [6] = "SAM TR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "RADAR_BAND2_FOR_ARM",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "NonAndLightArmoredUnits",
                [14] = "NonArmoredUnits",
                [15] = "Air Defence",
                [16] = "SAM related",
                [17] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 30000,
            ["irsignature"] = 0.03,
        }, -- end of ["rapier_fsa_blindfire_radar"]
        ["Hummer"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 14,
                [5] = "APC",
                [6] = "Datalink",
                [7] = "human_vehicle",
                [8] = "Infantry carriers",
                [9] = "Armored vehicles",
                [10] = "All",
                [11] = "Ground Units",
                [12] = "Ground Units Non Airdefence",
                [13] = "Armed ground units",
                [14] = "Vehicles",
                [15] = "Ground vehicles",
                [16] = "Armed vehicles",
                [17] = "AntiAir Armed Vehicles",
                [18] = "NonAndLightArmoredUnits",
                [19] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.075,
        }, -- end of ["Hummer"]
        ["KS-19"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 334,
                [5] = "AA_flak",
                [6] = "Static AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 20000,
            ["detection"] = 0,
            ["irsignature"] = 0.01,
        }, -- end of ["KS-19"]
        ["leopard-2A4"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 300,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3500,
            ["detection"] = 0,
            ["irsignature"] = 0.12,
        }, -- end of ["leopard-2A4"]
        ["T-90"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 358,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Datalink",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 5000,
            ["irsignature"] = 0.11,
            ["detection"] = 6000,
            ["threatmin"] = 100,
        }, -- end of ["T-90"]
        ["flak18"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 314,
                [5] = "AA_flak",
                [6] = "Static AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 5000,
            ["detection"] = 0,
            ["irsignature"] = 0.01,
        }, -- end of ["flak18"]
        ["CHAP_IRISTSLM_CP"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 25,
                [4] = 362,
                [5] = "Trucks",
                [6] = "SAM CC",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "Ground Units Non Airdefence",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Unarmed vehicles",
                [15] = "Air Defence",
                [16] = "SAM related",
                [17] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["CHAP_IRISTSLM_CP"]
        ["Type_94_25mm_AA_Truck"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 377,
                [5] = "AA_flak",
                [6] = "Mobile AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 3500,
            ["detection"] = 10000,
            ["irsignature"] = 0.08,
        }, -- end of ["Type_94_25mm_AA_Truck"]
        ["S-200_Launcher"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 381,
                [5] = "AA_missile",
                [6] = "LR SAM",
                [7] = "SAM LL",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "SAM related",
                [16] = "SAM elements",
                [17] = "Armed Air Defence",
            }, -- end of ["attr"]
            ["threat"] = 255000,
            ["threatmin"] = 17000,
            ["detection"] = 0,
        }, -- end of ["S-200_Launcher"]
        ["Hawk pcp"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 25,
                [4] = 6,
                [5] = "SAM CC",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
                [12] = "Air Defence",
                [13] = "SAM related",
                [14] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.05,
        }, -- end of ["Hawk pcp"]
        ["IKARUS Bus"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 46,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["IKARUS Bus"]
        ["CHAP_FV101"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 351,
                [5] = "Tanks",
                [6] = "Datalink",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 5000,
            ["detection"] = 5000,
            ["irsignature"] = 0.06,
        }, -- end of ["CHAP_FV101"]
        ["ZU-23 Emplacement Closed"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 48,
                [5] = "AA_flak",
                [6] = "Static AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 2500,
            ["detection"] = 5000,
            ["irsignature"] = 0.006,
        }, -- end of ["ZU-23 Emplacement Closed"]
        ["ZIL-135"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 311,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["ZIL-135"]
        ["MJ-1_drivable"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 38,
                [5] = "Cars",
                [6] = "human_vehicle",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "Ground Units Non Airdefence",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
        }, -- end of ["MJ-1_drivable"]
        ["Soldier M4"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 90,
                [5] = "Infantry",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 500,
            ["detection"] = 0,
            ["irsignature"] = 0.004,
        }, -- end of ["Soldier M4"]
        ["Bunker"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 96,
                [5] = "Fortifications",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "AntiAir Armed Vehicles",
                [11] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 800,
            ["detection"] = 0,
            ["irsignature"] = 0.005,
        }, -- end of ["Bunker"]
        ["GAZ-3308"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 69,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["GAZ-3308"]
        ["SA-18 Igla comm"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 55,
                [5] = "MANPADS AUX",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
                [12] = "Infantry",
                [13] = "Rocket Attack Valid AirDefence",
                [14] = "Vehicles",
                [15] = "Ground vehicles",
                [16] = "Air Defence",
                [17] = "SAM related",
                [18] = "SAM elements",
                [19] = "SAM AUX",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 5000,
            ["irsignature"] = 0.004,
        }, -- end of ["SA-18 Igla comm"]
        ["SA-11 Buk LN 9A310M1"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 102,
                [4] = 19,
                [5] = "AA_missile",
                [6] = "MR SAM",
                [7] = "SAM TR",
                [8] = "SAM LL",
                [9] = "RADAR_BAND1_FOR_ARM",
                [10] = "RADAR_BAND2_FOR_ARM",
                [11] = "All",
                [12] = "Ground Units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "NonAndLightArmoredUnits",
                [16] = "NonArmoredUnits",
                [17] = "Air Defence",
                [18] = "SAM related",
                [19] = "SAM elements",
                [20] = "Armed Air Defence",
            }, -- end of ["attr"]
            ["threat"] = 50000,
            ["detection"] = 50000,
            ["irsignature"] = 0.095,
        }, -- end of ["SA-11 Buk LN 9A310M1"]
        ["Patriot ECS"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 25,
                [4] = 36,
                [5] = "Trucks",
                [6] = "SAM CC",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "Ground Units Non Airdefence",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Unarmed vehicles",
                [15] = "Air Defence",
                [16] = "SAM related",
                [17] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.05,
        }, -- end of ["Patriot ECS"]
        ["CHAP_T84OplotM"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 356,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Datalink",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 5000,
            ["irsignature"] = 0.08,
            ["detection"] = 8000,
            ["threatmin"] = 100,
        }, -- end of ["CHAP_T84OplotM"]
        ["tt_B8M1"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 27,
                [4] = 63,
                [5] = "</WSTYPE>",
                [6] = "MLRS",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Ground Units Non Airdefence",
                [10] = "Armed ground units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Armed vehicles",
                [14] = "Indirect fire",
                [15] = "NonAndLightArmoredUnits",
                [16] = "LightArmoredUnits",
                [17] = "Artillery",
            }, -- end of ["attr"]
            ["threat"] = 5000,
            ["detection"] = 5000,
            ["irsignature"] = 0.08,
        }, -- end of ["tt_B8M1"]
        ["SON_9"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 335,
                [5] = "SAM SR",
                [6] = "SAM TR",
                [7] = "AAA",
                [8] = "RADAR_BAND1_FOR_ARM",
                [9] = "RADAR_BAND2_FOR_ARM",
                [10] = "All",
                [11] = "Ground Units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "NonAndLightArmoredUnits",
                [15] = "NonArmoredUnits",
                [16] = "Air Defence",
                [17] = "SAM related",
                [18] = "SAM elements",
                [19] = "Armed Air Defence",
                [20] = "Rocket Attack Valid AirDefence",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 55000,
            ["irsignature"] = 0.05,
        }, -- end of ["SON_9"]
        ["CHAP_PantsirS1"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 103,
                [4] = 355,
                [5] = "AA_missile",
                [6] = "AA_flak",
                [7] = "Mobile AAA",
                [8] = "SR SAM",
                [9] = "SAM SR",
                [10] = "SAM TR",
                [11] = "RADAR_BAND1_FOR_ARM",
                [12] = "Datalink",
                [13] = "NonAndLightArmoredUnits",
                [14] = "NonArmoredUnits",
                [15] = "Air Defence",
                [16] = "Armed Air Defence",
                [17] = "Rocket Attack Valid AirDefence",
                [18] = "AAA",
                [19] = "All",
                [20] = "Ground Units",
                [21] = "Vehicles",
                [22] = "Ground vehicles",
                [23] = "SAM related",
                [24] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 20000,
            ["detection"] = 36000,
            ["irsignature"] = 0.08,
        }, -- end of ["CHAP_PantsirS1"]
        ["house1arm"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 96,
                [5] = "Fortifications",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "AntiAir Armed Vehicles",
                [11] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 800,
            ["detection"] = 0,
            ["irsignature"] = 0.007,
        }, -- end of ["house1arm"]
        ["Hawk ln"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 41,
                [5] = "AA_missile",
                [6] = "SAM LL",
                [7] = "Datalink",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "SAM related",
                [16] = "SAM elements",
                [17] = "Armed Air Defence",
            }, -- end of ["attr"]
            ["threat"] = 45000,
            ["detection"] = 0,
            ["irsignature"] = 0.05,
        }, -- end of ["Hawk ln"]
        ["BTR-80"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 10,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1600,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["BTR-80"]
        ["r11_volvo_drivable"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
        }, -- end of ["r11_volvo_drivable"]
        ["SA-11 Buk SR 9S18M1"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 18,
                [5] = "MR SAM",
                [6] = "SAM SR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "SAM related",
                [16] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 100000,
            ["irsignature"] = 0.095,
        }, -- end of ["SA-11 Buk SR 9S18M1"]
        ["AAV7"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 10,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1200,
            ["detection"] = 0,
            ["irsignature"] = 0.09,
        }, -- end of ["AAV7"]
        ["FPS-117"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 329,
                [5] = "EWR",
                [6] = "NonAndLightArmoredUnits",
                [7] = "NonArmoredUnits",
                [8] = "Air Defence",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Air Defence vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 463000,
            ["irsignature"] = 0.07,
        }, -- end of ["FPS-117"]
        ["HEMTT_C-RAM_Phalanx"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 105,
                [4] = 342,
                [5] = "AA_flak",
                [6] = "SAM TR",
                [7] = "Mobile AAA",
                [8] = "C-RAM",
                [9] = "Datalink",
                [10] = "All",
                [11] = "Ground Units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "NonAndLightArmoredUnits",
                [15] = "NonArmoredUnits",
                [16] = "Air Defence",
                [17] = "SAM related",
                [18] = "SAM elements",
                [19] = "Armed Air Defence",
                [20] = "Rocket Attack Valid AirDefence",
                [21] = "AAA",
            }, -- end of ["attr"]
            ["threat"] = 2000,
            ["detection"] = 10000,
            ["irsignature"] = 0.1,
        }, -- end of ["HEMTT_C-RAM_Phalanx"]
        ["JTAC"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 90,
                [5] = "Infantry",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.004,
        }, -- end of ["JTAC"]
        ["Patriot ln"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 37,
                [5] = "AA_missile",
                [6] = "SAM LL",
                [7] = "Datalink",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "SAM related",
                [16] = "SAM elements",
                [17] = "Armed Air Defence",
            }, -- end of ["attr"]
            ["threat"] = 100000,
            ["detection"] = 0,
            ["irsignature"] = 0.05,
        }, -- end of ["Patriot ln"]
        ["KrAZ6322"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "human_vehicle",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "Ground Units Non Airdefence",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["KrAZ6322"]
        ["tt_DSHK"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 323,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1200,
            ["detection"] = 5000,
            ["irsignature"] = 0.08,
        }, -- end of ["tt_DSHK"]
        ["GD-20"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 378,
                [5] = "Trucks",
                [6] = "Cars",
                [7] = "human_vehicle",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "Ground Units Non Airdefence",
                [13] = "NonAndLightArmoredUnits",
                [14] = "NonArmoredUnits",
                [15] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["GD-20"]
        ["FPS-117 ECS"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 328,
                [5] = "SAM CC",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
                [12] = "Air Defence",
                [13] = "SAM related",
                [14] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.05,
        }, -- end of ["FPS-117 ECS"]
        ["S-300PS 5H63C 30H6_tr"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 344,
                [5] = "LR SAM",
                [6] = "SAM TR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "SAM related",
                [16] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 120000,
            ["irsignature"] = 0.05,
        }, -- end of ["S-300PS 5H63C 30H6_tr"]
        ["HL_B8M1"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 27,
                [4] = 63,
                [5] = "</WSTYPE>",
                [6] = "MLRS",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Ground Units Non Airdefence",
                [10] = "Armed ground units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Armed vehicles",
                [14] = "Indirect fire",
                [15] = "NonAndLightArmoredUnits",
                [16] = "LightArmoredUnits",
                [17] = "Artillery",
            }, -- end of ["attr"]
            ["threat"] = 5000,
            ["detection"] = 5000,
            ["irsignature"] = 0.08,
        }, -- end of ["HL_B8M1"]
        ["NASAMS_LN_B"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 307,
                [5] = "AA_missile",
                [6] = "SAM LL",
                [7] = "Datalink",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "SAM related",
                [16] = "SAM elements",
                [17] = "Armed Air Defence",
            }, -- end of ["attr"]
            ["threat"] = 15000,
            ["detection"] = 0,
            ["irsignature"] = 0.05,
        }, -- end of ["NASAMS_LN_B"]
        ["ZU-23 Emplacement"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 47,
                [5] = "AA_flak",
                [6] = "Static AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 2500,
            ["detection"] = 5000,
            ["irsignature"] = 0.006,
        }, -- end of ["ZU-23 Emplacement"]
        ["NASAMS_LN_C"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 308,
                [5] = "AA_missile",
                [6] = "SAM LL",
                [7] = "Datalink",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "SAM related",
                [16] = "SAM elements",
                [17] = "Armed Air Defence",
            }, -- end of ["attr"]
            ["threat"] = 15000,
            ["detection"] = 0,
            ["irsignature"] = 0.05,
        }, -- end of ["NASAMS_LN_C"]
        ["SA-11 Buk CC 9S470M1"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 25,
                [4] = 17,
                [5] = "SAM CC",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
                [12] = "Air Defence",
                [13] = "SAM related",
                [14] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.095,
        }, -- end of ["SA-11 Buk CC 9S470M1"]
        ["tt_ZU-23"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 326,
                [5] = "AA_flak",
                [6] = "Mobile AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 2500,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["tt_ZU-23"]
        ["Soldier M4 GRG"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 90,
                [5] = "Infantry",
                [6] = "New infantry",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Ground Units Non Airdefence",
                [10] = "Armed ground units",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 500,
            ["detection"] = 0,
            ["irsignature"] = 0.004,
        }, -- end of ["Soldier M4 GRG"]
        ["M4_Sherman"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 16,
                [5] = "Tanks",
                [6] = "Old Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3000,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["M4_Sherman"]
        ["Ural-4320 APA-5D"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["Ural-4320 APA-5D"]
        ["S-300PS 5P85D ln"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 9,
                [5] = "AA_missile",
                [6] = "SAM LL",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Air Defence",
                [14] = "SAM related",
                [15] = "SAM elements",
                [16] = "Armed Air Defence",
            }, -- end of ["attr"]
            ["threat"] = 120000,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["S-300PS 5P85D ln"]
        ["Coach a passenger"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 8,
                [3] = 100,
                [4] = 54,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.05,
        }, -- end of ["Coach a passenger"]
        ["KAMAZ Truck"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 57,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["KAMAZ Truck"]
        ["Soldier M249"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 90,
                [5] = "Infantry",
                [6] = "Prone",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Ground Units Non Airdefence",
                [10] = "Armed ground units",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 700,
            ["detection"] = 0,
            ["irsignature"] = 0.004,
        }, -- end of ["Soldier M249"]
        ["M48 Chaparral"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 50,
                [5] = "AA_missile",
                [6] = "SR SAM",
                [7] = "IR Guided SAM",
                [8] = "Datalink",
                [9] = "NonAndLightArmoredUnits",
                [10] = "NonArmoredUnits",
                [11] = "Air Defence",
                [12] = "SAM related",
                [13] = "Armed Air Defence",
                [14] = "All",
                [15] = "Ground Units",
                [16] = "Vehicles",
                [17] = "Ground vehicles",
                [18] = "SAM",
            }, -- end of ["attr"]
            ["threat"] = 8500,
            ["detection"] = 10000,
            ["irsignature"] = 0.085,
        }, -- end of ["M48 Chaparral"]
        ["CHAP_IRISTSLM_STR"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 360,
                [5] = "MR SAM",
                [6] = "SAM SR",
                [7] = "SAM TR",
                [8] = "RADAR_BAND1_FOR_ARM",
                [9] = "RADAR_BAND2_FOR_ARM",
                [10] = "Datalink",
                [11] = "All",
                [12] = "Ground Units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "NonAndLightArmoredUnits",
                [16] = "NonArmoredUnits",
                [17] = "Air Defence",
                [18] = "SAM related",
                [19] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 250000,
            ["irsignature"] = 0.09,
        }, -- end of ["CHAP_IRISTSLM_STR"]
        ["Patriot EPP"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 36,
                [5] = "Trucks",
                [6] = "SAM CC",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "Ground Units Non Airdefence",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Unarmed vehicles",
                [15] = "Air Defence",
                [16] = "SAM related",
                [17] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.05,
        }, -- end of ["Patriot EPP"]
        ["Challenger2"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 16,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3500,
            ["detection"] = 0,
            ["irsignature"] = 0.11,
        }, -- end of ["Challenger2"]
        ["Boxcartrinity"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 8,
                [3] = 100,
                [4] = 51,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0,
        }, -- end of ["Boxcartrinity"]
        ["Roland Radar"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 32,
                [5] = "SAM SR",
                [6] = "RADAR_BAND1_FOR_ARM",
                [7] = "RADAR_BAND2_FOR_ARM",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "SAM related",
                [16] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 35000,
            ["irsignature"] = 0.085,
        }, -- end of ["Roland Radar"]
        ["Type_89_I_Go"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 16,
                [5] = "Tanks",
                [6] = "Old Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3000,
            ["detection"] = 5000,
            ["irsignature"] = 0.095,
        }, -- end of ["Type_89_I_Go"]
        ["Ural ATsP-6"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["Ural ATsP-6"]
        ["Coach a tank blue"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 8,
                [3] = 100,
                [4] = 50,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0,
        }, -- end of ["Coach a tank blue"]
        ["Type_98_Ke_Ni"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 16,
                [5] = "Tanks",
                [6] = "Old Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3000,
            ["detection"] = 5000,
            ["irsignature"] = 0.09,
        }, -- end of ["Type_98_Ke_Ni"]
        ["ZU-23 Closed Insurgent"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 71,
                [5] = "AA_flak",
                [6] = "Static AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 2500,
            ["detection"] = 5000,
            ["irsignature"] = 0.006,
        }, -- end of ["ZU-23 Closed Insurgent"]
        ["M2A1_halftrack"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 10,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1200,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["M2A1_halftrack"]
        ["1L13 EWR"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 1,
                [5] = "EWR",
                [6] = "NonAndLightArmoredUnits",
                [7] = "NonArmoredUnits",
                [8] = "Air Defence",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Air Defence vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 300000,
            ["irsignature"] = 0.07,
        }, -- end of ["1L13 EWR"]
        ["RLS_19J6"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 309,
                [5] = "LR SAM",
                [6] = "SAM SR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "RADAR_BAND2_FOR_ARM",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "NonAndLightArmoredUnits",
                [14] = "NonArmoredUnits",
                [15] = "Air Defence",
                [16] = "SAM related",
                [17] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 150000,
            ["irsignature"] = 0.08,
        }, -- end of ["RLS_19J6"]
        ["BTR_D"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 104,
                [4] = 10,
                [5] = "APC",
                [6] = "ATGM",
                [7] = "Infantry carriers",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "NonAndLightArmoredUnits",
                [18] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3000,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["BTR_D"]
        ["p-19 s-125 sr"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 75,
                [5] = "MR SAM",
                [6] = "SAM SR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "RADAR_BAND2_FOR_ARM",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "NonAndLightArmoredUnits",
                [14] = "NonArmoredUnits",
                [15] = "Air Defence",
                [16] = "SAM related",
                [17] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 160000,
            ["irsignature"] = 0.08,
        }, -- end of ["p-19 s-125 sr"]
        ["GPS_Spoofer_Blue"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 379,
                [5] = "Trucks",
                [6] = "Jammer",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "Ground Units Non Airdefence",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["irsignature"] = 0.07,
        }, -- end of ["GPS_Spoofer_Blue"]
        ["Infantry AK"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 90,
                [5] = "Infantry",
                [6] = "New infantry",
                [7] = "Skeleton_type_A",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 500,
            ["detection"] = 0,
            ["irsignature"] = 0.004,
        }, -- end of ["Infantry AK"]
        ["HEMTT TFFT"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["HEMTT TFFT"]
        ["Ural-375 ZU-23"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 49,
                [5] = "AA_flak",
                [6] = "Mobile AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 2500,
            ["detection"] = 5000,
            ["irsignature"] = 0.08,
        }, -- end of ["Ural-375 ZU-23"]
        ["Hawk tr"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 40,
                [5] = "MR SAM",
                [6] = "SAM TR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "RADAR_BAND2_FOR_ARM",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "NonAndLightArmoredUnits",
                [14] = "NonArmoredUnits",
                [15] = "Air Defence",
                [16] = "SAM related",
                [17] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 90000,
            ["irsignature"] = 0.06,
        }, -- end of ["Hawk tr"]
        ["NASAMS_Command_Post"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 25,
                [4] = 306,
                [5] = "Trucks",
                [6] = "SAM CC",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "Ground Units Non Airdefence",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Unarmed vehicles",
                [15] = "Air Defence",
                [16] = "SAM related",
                [17] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.05,
        }, -- end of ["NASAMS_Command_Post"]
        ["CHAP_9K720_Cluster"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 27,
                [4] = 369,
                [5] = "SS_missile",
                [6] = "Artillery",
                [7] = "Datalink",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "Indirect fire",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 400000,
            ["irsignature"] = 0.085,
            ["detection"] = 0,
            ["threatmin"] = 75000,
        }, -- end of ["CHAP_9K720_Cluster"]
        ["T-80UD"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 16,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 5000,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["T-80UD"]
        ["rapier_fsa_optical_tracker_unit"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 261,
                [5] = "SR SAM",
                [6] = "SAM SR",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Air Defence",
                [14] = "SAM related",
                [15] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 20000,
            ["irsignature"] = 0.03,
        }, -- end of ["rapier_fsa_optical_tracker_unit"]
        ["SA-18 Igla-S comm"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 53,
                [5] = "MANPADS AUX",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
                [12] = "Infantry",
                [13] = "Rocket Attack Valid AirDefence",
                [14] = "Vehicles",
                [15] = "Ground vehicles",
                [16] = "Air Defence",
                [17] = "SAM related",
                [18] = "SAM elements",
                [19] = "SAM AUX",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 5000,
            ["irsignature"] = 0.004,
        }, -- end of ["SA-18 Igla-S comm"]
        ["M1128 Stryker MGS"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 80,
                [5] = "IFV",
                [6] = "Tanks",
                [7] = "Modern Tanks",
                [8] = "Datalink",
                [9] = "Infantry carriers",
                [10] = "Armored vehicles",
                [11] = "All",
                [12] = "Ground Units",
                [13] = "Ground Units Non Airdefence",
                [14] = "Armed ground units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
                [17] = "Armed vehicles",
                [18] = "AntiAir Armed Vehicles",
                [19] = "NonAndLightArmoredUnits",
                [20] = "LightArmoredUnits",
                [21] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 4000,
            ["detection"] = 0,
            ["irsignature"] = 0.085,
        }, -- end of ["M1128 Stryker MGS"]
        ["ZSU-23-4 Shilka"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 105,
                [4] = 30,
                [5] = "AA_flak",
                [6] = "Mobile AAA",
                [7] = "SAM TR",
                [8] = "RADAR_BAND1_FOR_ARM",
                [9] = "NonAndLightArmoredUnits",
                [10] = "NonArmoredUnits",
                [11] = "Air Defence",
                [12] = "Armed Air Defence",
                [13] = "Rocket Attack Valid AirDefence",
                [14] = "AAA",
                [15] = "All",
                [16] = "Ground Units",
                [17] = "Vehicles",
                [18] = "Ground vehicles",
                [19] = "SAM related",
                [20] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 2500,
            ["detection"] = 5000,
            ["irsignature"] = 0.08,
        }, -- end of ["ZSU-23-4 Shilka"]
        ["TYPE-59"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 16,
                [5] = "Tanks",
                [6] = "Old Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 2500,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["TYPE-59"]
        ["BTR-82A"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 258,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 2000,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["BTR-82A"]
        ["M1043 HMMWV Armament"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 14,
                [5] = "APC",
                [6] = "Datalink",
                [7] = "Infantry carriers",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "NonAndLightArmoredUnits",
                [18] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1200,
            ["detection"] = 2000,
            ["irsignature"] = 0.075,
        }, -- end of ["M1043 HMMWV Armament"]
        ["LARC-V"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 10,
                [3] = 26,
                [4] = 333,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 500,
        }, -- end of ["LARC-V"]
        ["S_75_ZIL"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 338,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["S_75_ZIL"]
        ["kamaz_tent_civil"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 57,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["kamaz_tent_civil"]
        ["outpost_road"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 96,
                [5] = "Fortifications",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "AntiAir Armed Vehicles",
                [11] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 800,
            ["detection"] = 0,
            ["irsignature"] = 0.007,
        }, -- end of ["outpost_road"]
        ["Electric locomotive"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 8,
                [3] = 100,
                [4] = "Ground Units",
                [5] = "Trucks",
                [6] = "All",
                [7] = "Vehicles",
                [8] = "Ground vehicles",
                [9] = "Ground Units Non Airdefence",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
                [12] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["Electric locomotive"]
        ["M1A2C_SEP_V3"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 16,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Datalink",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3500,
            ["detection"] = 0,
            ["irsignature"] = 0.15,
        }, -- end of ["M1A2C_SEP_V3"]
        ["Tor 9A331"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 102,
                [4] = 28,
                [5] = "AA_missile",
                [6] = "SR SAM",
                [7] = "SAM SR",
                [8] = "SAM TR",
                [9] = "RADAR_BAND1_FOR_ARM",
                [10] = "All",
                [11] = "Ground Units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "NonAndLightArmoredUnits",
                [15] = "NonArmoredUnits",
                [16] = "Air Defence",
                [17] = "SAM related",
                [18] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 12000,
            ["detection"] = 25000,
            ["irsignature"] = 0.1,
        }, -- end of ["Tor 9A331"]
        ["Sandbox"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 96,
                [5] = "Fortifications",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "AntiAir Armed Vehicles",
                [11] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 800,
            ["detection"] = 0,
            ["irsignature"] = 0,
        }, -- end of ["Sandbox"]
        ["Hawk cwar"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 42,
                [5] = "MR SAM",
                [6] = "SAM SR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "RADAR_BAND2_FOR_ARM",
                [9] = "Datalink",
                [10] = "All",
                [11] = "Ground Units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "NonAndLightArmoredUnits",
                [15] = "NonArmoredUnits",
                [16] = "Air Defence",
                [17] = "SAM related",
                [18] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 70000,
            ["irsignature"] = 0.05,
        }, -- end of ["Hawk cwar"]
        ["S-300PS 40B6MD sr_19J6"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 345,
                [5] = "LR SAM",
                [6] = "SAM SR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "SAM related",
                [16] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 150000,
            ["irsignature"] = 0.08,
        }, -- end of ["S-300PS 40B6MD sr_19J6"]
        ["T-72B3"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 16,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 4000,
            ["detection"] = 0,
            ["irsignature"] = 0.105,
        }, -- end of ["T-72B3"]
        ["ural_4230_civil_b"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 40,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["ural_4230_civil_b"]
        ["Ural-375 ZU-23 Insurgent"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 72,
                [5] = "AA_flak",
                [6] = "Mobile AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 2500,
            ["detection"] = 5000,
            ["irsignature"] = 0.08,
        }, -- end of ["Ural-375 ZU-23 Insurgent"]
        ["Type_88_75mm_AA"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 375,
                [5] = "AA_flak",
                [6] = "Static AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 3500,
            ["detection"] = 10000,
            ["irsignature"] = 0.01,
        }, -- end of ["Type_88_75mm_AA"]
        ["S-300PS 64H6E sr"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 7,
                [5] = "LR SAM",
                [6] = "SAM SR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "SAM related",
                [16] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 160000,
            ["irsignature"] = 0.08,
        }, -- end of ["S-300PS 64H6E sr"]
        ["MTLB"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 10,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1000,
            ["detection"] = 0,
            ["irsignature"] = 0.09,
        }, -- end of ["MTLB"]
        ["ZBD04A"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 104,
                [4] = 276,
                [5] = "IFV",
                [6] = "ATGM",
                [7] = "Datalink",
                [8] = "Infantry carriers",
                [9] = "Armored vehicles",
                [10] = "All",
                [11] = "Ground Units",
                [12] = "Ground Units Non Airdefence",
                [13] = "Armed ground units",
                [14] = "Vehicles",
                [15] = "Ground vehicles",
                [16] = "Armed vehicles",
                [17] = "AntiAir Armed Vehicles",
                [18] = "NonAndLightArmoredUnits",
                [19] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 4800,
            ["detection"] = 0,
            ["irsignature"] = 0.09,
        }, -- end of ["ZBD04A"]
        ["AA8"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 295,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["AA8"]
        ["Coach cargo"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 8,
                [3] = 100,
                [4] = 51,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0,
        }, -- end of ["Coach cargo"]
        ["CHAP_M1083"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 353,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.095,
        }, -- end of ["CHAP_M1083"]
        ["NASAMS_Radar_MPQ64F1"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 305,
                [5] = "MR SAM",
                [6] = "SAM SR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "RADAR_BAND2_FOR_ARM",
                [9] = "Datalink",
                [10] = "All",
                [11] = "Ground Units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "NonAndLightArmoredUnits",
                [15] = "NonArmoredUnits",
                [16] = "Air Defence",
                [17] = "SAM related",
                [18] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 50000,
            ["irsignature"] = 0.06,
        }, -- end of ["NASAMS_Radar_MPQ64F1"]
        ["CHAP_BMPT"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 370,
                [5] = "IFV",
                [6] = "ATGM",
                [7] = "Infantry carriers",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "NonAndLightArmoredUnits",
                [18] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 6000,
            ["irsignature"] = 0.1,
            ["detection"] = 7000,
            ["threatmin"] = 800,
        }, -- end of ["CHAP_BMPT"]
        ["M1134 Stryker ATGM"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 104,
                [4] = 80,
                [5] = "IFV",
                [6] = "ATGM",
                [7] = "Datalink",
                [8] = "Infantry carriers",
                [9] = "Armored vehicles",
                [10] = "All",
                [11] = "Ground Units",
                [12] = "Ground Units Non Airdefence",
                [13] = "Armed ground units",
                [14] = "Vehicles",
                [15] = "Ground vehicles",
                [16] = "Armed vehicles",
                [17] = "AntiAir Armed Vehicles",
                [18] = "NonAndLightArmoredUnits",
                [19] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3800,
            ["detection"] = 0,
            ["irsignature"] = 0.085,
        }, -- end of ["M1134 Stryker ATGM"]
        ["Ural-375 PBU"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 41,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["Ural-375 PBU"]
        ["Smerch_HE"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 27,
                [4] = 63,
                [5] = "MLRS",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "Armed vehicles",
                [13] = "Indirect fire",
                [14] = "NonAndLightArmoredUnits",
                [15] = "LightArmoredUnits",
                [16] = "Artillery",
            }, -- end of ["attr"]
            ["threat"] = 70000,
            ["irsignature"] = 0.09,
            ["detection"] = 0,
            ["threatmin"] = 20000,
        }, -- end of ["Smerch_HE"]
        ["Land_Rover_109_S3"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.075,
        }, -- end of ["Land_Rover_109_S3"]
        ["T-55"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 16,
                [5] = "Tanks",
                [6] = "Old Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 2500,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["T-55"]
        ["Leclerc"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 16,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3500,
            ["detection"] = 0,
            ["irsignature"] = 0.12,
        }, -- end of ["Leclerc"]
        ["M6 Linebacker"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 104,
                [4] = 51,
                [5] = "AA_missile",
                [6] = "AA_flak",
                [7] = "SR SAM",
                [8] = "IR Guided SAM",
                [9] = "Datalink",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
                [12] = "Air Defence",
                [13] = "SAM related",
                [14] = "Armed Air Defence",
                [15] = "All",
                [16] = "Ground Units",
                [17] = "Vehicles",
                [18] = "Ground vehicles",
                [19] = "SAM",
            }, -- end of ["attr"]
            ["threat"] = 4500,
            ["detection"] = 8000,
            ["irsignature"] = 0.095,
        }, -- end of ["M6 Linebacker"]
        ["M1097 Avenger"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 104,
                [4] = 33,
                [5] = "AA_missile",
                [6] = "AA_flak",
                [7] = "SR SAM",
                [8] = "IR Guided SAM",
                [9] = "Datalink",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
                [12] = "Air Defence",
                [13] = "SAM related",
                [14] = "Armed Air Defence",
                [15] = "All",
                [16] = "Ground Units",
                [17] = "Vehicles",
                [18] = "Ground vehicles",
                [19] = "SAM",
            }, -- end of ["attr"]
            ["threat"] = 4500,
            ["detection"] = 5200,
            ["irsignature"] = 0.075,
        }, -- end of ["M1097 Avenger"]
        ["gaz-66_civil"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 67,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["gaz-66_civil"]
        ["GAZ-3307"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 68,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["GAZ-3307"]
        ["S-300PS 40B6M tr"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 4,
                [5] = "LR SAM",
                [6] = "SAM TR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "SAM related",
                [16] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 160000,
            ["irsignature"] = 0.08,
        }, -- end of ["S-300PS 40B6M tr"]
        ["Leopard-2A5"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 298,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3500,
            ["detection"] = 0,
            ["irsignature"] = 0.12,
        }, -- end of ["Leopard-2A5"]
        ["Coach a platform"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 8,
                [3] = 100,
                [4] = 53,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0,
        }, -- end of ["Coach a platform"]
        ["zil-131_civil"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 387,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["zil-131_civil"]
        ["CHAP_9K720_HE"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 27,
                [4] = 368,
                [5] = "SS_missile",
                [6] = "Artillery",
                [7] = "Datalink",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "Indirect fire",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 400000,
            ["irsignature"] = 0.085,
            ["detection"] = 0,
            ["threatmin"] = 75000,
        }, -- end of ["CHAP_9K720_HE"]
        ["outpost_road_l"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 96,
                [5] = "Fortifications",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "AntiAir Armed Vehicles",
                [11] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.007,
        }, -- end of ["outpost_road_l"]
        ["Leopard1A3"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 16,
                [5] = "Tanks",
                [6] = "Old Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 2500,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["Leopard1A3"]
        ["TPZ"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 10,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1000,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["TPZ"]
        ["PT_76"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 296,
                [5] = "Tanks",
                [6] = "Armored vehicles",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Ground Units Non Airdefence",
                [10] = "Armed ground units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Armed vehicles",
                [14] = "AntiAir Armed Vehicles",
                [15] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 2000,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["PT_76"]
        ["HL_KORD"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 322,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1200,
            ["detection"] = 5000,
            ["irsignature"] = 0.08,
        }, -- end of ["HL_KORD"]
        ["MLRS"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 27,
                [4] = 63,
                [5] = "MLRS",
                [6] = "Datalink",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Ground Units Non Airdefence",
                [10] = "Armed ground units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Armed vehicles",
                [14] = "Indirect fire",
                [15] = "NonAndLightArmoredUnits",
                [16] = "LightArmoredUnits",
                [17] = "Artillery",
            }, -- end of ["attr"]
            ["threat"] = 32000,
            ["irsignature"] = 0.09,
            ["detection"] = 0,
            ["threatmin"] = 10000,
        }, -- end of ["MLRS"]
        ["M-60"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 16,
                [5] = "Tanks",
                [6] = "Old Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 8000,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["M-60"]
        ["Infantry AK ver2"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 90,
                [5] = "Infantry",
                [6] = "New infantry",
                [7] = "Skeleton_type_A",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 500,
            ["detection"] = 0,
            ["irsignature"] = 0.004,
        }, -- end of ["Infantry AK ver2"]
        ["ZTZ96B"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 275,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Datalink",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 5000,
            ["detection"] = 0,
            ["irsignature"] = 0.12,
        }, -- end of ["ZTZ96B"]
        ["Grad-URAL"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 27,
                [4] = 63,
                [5] = "MLRS",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "Armed vehicles",
                [13] = "Indirect fire",
                [14] = "NonAndLightArmoredUnits",
                [15] = "LightArmoredUnits",
                [16] = "Artillery",
            }, -- end of ["attr"]
            ["threat"] = 19000,
            ["irsignature"] = 0.08,
            ["detection"] = 0,
            ["threatmin"] = 5000,
        }, -- end of ["Grad-URAL"]
        ["SA-18 Igla manpad"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 54,
                [5] = "MANPADS",
                [6] = "IR Guided SAM",
                [7] = "New infantry",
                [8] = "NonAndLightArmoredUnits",
                [9] = "NonArmoredUnits",
                [10] = "Air Defence",
                [11] = "SAM related",
                [12] = "Armed Air Defence",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
                [17] = "SAM",
                [18] = "Ground Units Non Airdefence",
                [19] = "Armed ground units",
                [20] = "Infantry",
                [21] = "Rocket Attack Valid AirDefence",
            }, -- end of ["attr"]
            ["threat"] = 5200,
            ["detection"] = 5000,
            ["irsignature"] = 0.004,
        }, -- end of ["SA-18 Igla manpad"]
        ["Strela-1 9P31"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 25,
                [5] = "AA_missile",
                [6] = "SR SAM",
                [7] = "IR Guided SAM",
                [8] = "NonAndLightArmoredUnits",
                [9] = "NonArmoredUnits",
                [10] = "Air Defence",
                [11] = "SAM related",
                [12] = "Armed Air Defence",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
                [17] = "SAM",
            }, -- end of ["attr"]
            ["threat"] = 4200,
            ["detection"] = 5000,
            ["irsignature"] = 0.08,
        }, -- end of ["Strela-1 9P31"]
        ["Coach a tank yellow"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 8,
                [3] = 100,
                [4] = 98,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0,
        }, -- end of ["Coach a tank yellow"]
        ["Chieftain_mk3"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 297,
                [5] = "Tanks",
                [6] = "Old Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3500,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["Chieftain_mk3"]
        ["ZSU_57_2"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 26,
                [4] = 257,
                [5] = "AA_flak",
                [6] = "Mobile AAA",
                [7] = "NonAndLightArmoredUnits",
                [8] = "NonArmoredUnits",
                [9] = "Air Defence",
                [10] = "Armed Air Defence",
                [11] = "Rocket Attack Valid AirDefence",
                [12] = "AAA",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
            }, -- end of ["attr"]
            ["threat"] = 7000,
            ["detection"] = 5000,
            ["irsignature"] = 0.1,
        }, -- end of ["ZSU_57_2"]
        ["Dog Ear radar"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 27,
                [5] = "SAM SR",
                [6] = "RADAR_BAND1_FOR_ARM",
                [7] = "RADAR_BAND2_FOR_ARM",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "SAM related",
                [16] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 35000,
            ["irsignature"] = 0.08,
        }, -- end of ["Dog Ear radar"]
        ["S-300PS 54K6 cp"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 25,
                [4] = 6,
                [5] = "SAM CC",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "NonAndLightArmoredUnits",
                [11] = "NonArmoredUnits",
                [12] = "Air Defence",
                [13] = "SAM related",
                [14] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.05,
        }, -- end of ["S-300PS 54K6 cp"]
        ["PLZ05"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 279,
                [5] = "Artillery",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "Armed vehicles",
                [13] = "Indirect fire",
                [14] = "NonAndLightArmoredUnits",
                [15] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 23500,
            ["irsignature"] = 0.1,
            ["detection"] = 0,
            ["threatmin"] = 60,
        }, -- end of ["PLZ05"]
        ["PL5EII Loadout"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 96,
                [5] = "Missile",
                [6] = "NonArmoredUnits",
                [7] = "NonAndLightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0,
        }, -- end of ["PL5EII Loadout"]
        ["CHAP_M142_GMLRS_M30"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 27,
                [4] = 364,
                [5] = "MLRS",
                [6] = "Datalink",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Ground Units Non Airdefence",
                [10] = "Armed ground units",
                [11] = "Vehicles",
                [12] = "Ground vehicles",
                [13] = "Armed vehicles",
                [14] = "Indirect fire",
                [15] = "NonAndLightArmoredUnits",
                [16] = "LightArmoredUnits",
                [17] = "Artillery",
            }, -- end of ["attr"]
            ["threat"] = 65000,
            ["irsignature"] = 0.075,
            ["detection"] = 0,
            ["threatmin"] = 15000,
        }, -- end of ["CHAP_M142_GMLRS_M30"]
        ["SA-18 Igla-S manpad"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 27,
                [4] = 52,
                [5] = "MANPADS",
                [6] = "IR Guided SAM",
                [7] = "New infantry",
                [8] = "NonAndLightArmoredUnits",
                [9] = "NonArmoredUnits",
                [10] = "Air Defence",
                [11] = "SAM related",
                [12] = "Armed Air Defence",
                [13] = "All",
                [14] = "Ground Units",
                [15] = "Vehicles",
                [16] = "Ground vehicles",
                [17] = "SAM",
                [18] = "Ground Units Non Airdefence",
                [19] = "Armed ground units",
                [20] = "Infantry",
                [21] = "Rocket Attack Valid AirDefence",
            }, -- end of ["attr"]
            ["threat"] = 5200,
            ["detection"] = 5000,
            ["irsignature"] = 0.004,
        }, -- end of ["SA-18 Igla-S manpad"]
        ["outpost_road_r"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 96,
                [5] = "Fortifications",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "AntiAir Armed Vehicles",
                [11] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 800,
            ["detection"] = 0,
            ["irsignature"] = 0.007,
        }, -- end of ["outpost_road_r"]
        ["CHAP_FV107"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 350,
                [5] = "APC",
                [6] = "Datalink",
                [7] = "Infantry carriers",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "NonAndLightArmoredUnits",
                [18] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 2500,
            ["detection"] = 6000,
            ["irsignature"] = 0.06,
        }, -- end of ["CHAP_FV107"]
        ["Coach cargo open"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 8,
                [3] = 100,
                [4] = 51,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0,
        }, -- end of ["Coach cargo open"]
        ["Roland ADS"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 102,
                [4] = 31,
                [5] = "AA_missile",
                [6] = "SR SAM",
                [7] = "SAM SR",
                [8] = "SAM TR",
                [9] = "SAM LL",
                [10] = "RADAR_BAND1_FOR_ARM",
                [11] = "RADAR_BAND2_FOR_ARM",
                [12] = "All",
                [13] = "Ground Units",
                [14] = "Vehicles",
                [15] = "Ground vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "NonArmoredUnits",
                [18] = "Air Defence",
                [19] = "SAM related",
                [20] = "SAM elements",
                [21] = "Armed Air Defence",
            }, -- end of ["attr"]
            ["threat"] = 8000,
            ["detection"] = 12000,
            ["irsignature"] = 0.085,
        }, -- end of ["Roland ADS"]
        ["S-300PS 40B6MD sr"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 16,
                [3] = 101,
                [4] = 5,
                [5] = "LR SAM",
                [6] = "SAM SR",
                [7] = "RADAR_BAND1_FOR_ARM",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Air Defence",
                [15] = "SAM related",
                [16] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 60000,
            ["irsignature"] = 0.08,
        }, -- end of ["S-300PS 40B6MD sr"]
        ["leopard-2A4_trs"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 301,
                [5] = "Tanks",
                [6] = "Modern Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3500,
            ["detection"] = 0,
            ["irsignature"] = 0.12,
        }, -- end of ["leopard-2A4_trs"]
        ["M-2 Bradley"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 104,
                [4] = 7,
                [5] = "IFV",
                [6] = "ATGM",
                [7] = "Datalink",
                [8] = "Infantry carriers",
                [9] = "Armored vehicles",
                [10] = "All",
                [11] = "Ground Units",
                [12] = "Ground Units Non Airdefence",
                [13] = "Armed ground units",
                [14] = "Vehicles",
                [15] = "Ground vehicles",
                [16] = "Armed vehicles",
                [17] = "AntiAir Armed Vehicles",
                [18] = "NonAndLightArmoredUnits",
                [19] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3800,
            ["detection"] = 0,
            ["irsignature"] = 0.095,
        }, -- end of ["M-2 Bradley"]
        ["SpGH_Dana"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 1,
                [5] = "Artillery",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Ground Units Non Airdefence",
                [9] = "Armed ground units",
                [10] = "Vehicles",
                [11] = "Ground vehicles",
                [12] = "Armed vehicles",
                [13] = "Indirect fire",
                [14] = "NonAndLightArmoredUnits",
                [15] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 18700,
            ["irsignature"] = 0.09,
            ["detection"] = 0,
            ["threatmin"] = 30,
        }, -- end of ["SpGH_Dana"]
        ["ATZ-5"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 294,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["ATZ-5"]
        ["Locomotive"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 8,
                [3] = 100,
                [4] = 48,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.15,
        }, -- end of ["Locomotive"]
        ["Land_Rover_101_FC"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.075,
        }, -- end of ["Land_Rover_101_FC"]
        ["Pz_IV_H"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 16,
                [5] = "Tanks",
                [6] = "Old Tanks",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "HeavyArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 3000,
            ["detection"] = 0,
            ["irsignature"] = 0.1,
        }, -- end of ["Pz_IV_H"]
        ["Grad_FDDM"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 10,
                [5] = "APC",
                [6] = "Infantry carriers",
                [7] = "Armored vehicles",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "AntiAir Armed Vehicles",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1000,
            ["detection"] = 0,
            ["irsignature"] = 0.09,
        }, -- end of ["Grad_FDDM"]
        ["CHAP_M1130"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 26,
                [4] = 359,
                [5] = "APC",
                [6] = "Datalink",
                [7] = "Infantry carriers",
                [8] = "Armored vehicles",
                [9] = "All",
                [10] = "Ground Units",
                [11] = "Ground Units Non Airdefence",
                [12] = "Armed ground units",
                [13] = "Vehicles",
                [14] = "Ground vehicles",
                [15] = "Armed vehicles",
                [16] = "AntiAir Armed Vehicles",
                [17] = "NonAndLightArmoredUnits",
                [18] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 1200,
            ["detection"] = 0,
            ["irsignature"] = 0.09,
        }, -- end of ["CHAP_M1130"]
        ["Blitz_36-6700A"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 6,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.75,
        }, -- end of ["Blitz_36-6700A"]
        ["ATZ-10"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 5,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["ATZ-10"]
        ["ural_4230_civil_t"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 75,
                [5] = "Trucks",
                [6] = "All",
                [7] = "Ground Units",
                [8] = "Vehicles",
                [9] = "Ground vehicles",
                [10] = "Ground Units Non Airdefence",
                [11] = "NonAndLightArmoredUnits",
                [12] = "NonArmoredUnits",
                [13] = "Unarmed vehicles",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.08,
        }, -- end of ["ural_4230_civil_t"]
        ["Patriot AMG"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 25,
                [4] = 36,
                [5] = "Trucks",
                [6] = "SAM CC",
                [7] = "All",
                [8] = "Ground Units",
                [9] = "Vehicles",
                [10] = "Ground vehicles",
                [11] = "Ground Units Non Airdefence",
                [12] = "NonAndLightArmoredUnits",
                [13] = "NonArmoredUnits",
                [14] = "Unarmed vehicles",
                [15] = "Air Defence",
                [16] = "SAM related",
                [17] = "SAM elements",
            }, -- end of ["attr"]
            ["threat"] = 0,
            ["detection"] = 0,
            ["irsignature"] = 0.05,
        }, -- end of ["Patriot AMG"]
        ["Scud_B"] = 
        {
            ["attr"] = 
            {
                [1] = 2,
                [2] = 17,
                [3] = 27,
                [4] = 63,
                [5] = "SS_missile",
                [6] = "Artillery",
                [7] = "Datalink",
                [8] = "All",
                [9] = "Ground Units",
                [10] = "Ground Units Non Airdefence",
                [11] = "Armed ground units",
                [12] = "Vehicles",
                [13] = "Ground vehicles",
                [14] = "Armed vehicles",
                [15] = "Indirect fire",
                [16] = "NonAndLightArmoredUnits",
                [17] = "LightArmoredUnits",
            }, -- end of ["attr"]
            ["threat"] = 285000,
            ["irsignature"] = 0.09,
            ["detection"] = 0,
            ["threatmin"] = 50000,
        }, -- end of ["Scud_B"]
    } -- end of EMBD.tblThreatsRange.lua
end

--###### UTIL FUNCTIONS ############################################################################

-- all the below functions are basically elements used in other part of the code. Many of them are basically copy or modified copy of other useful code and script, 
-- the credits list would be quite long but mostly mist, MOOSE, CTLD. When able I kept the original name even if slightly modified.

local function escape_string(str)
    local replacements = {
        ['%'] = '%%',
        ['^'] = '%^',
        ['$'] = '%$',
        ['('] = '%(',
        [')'] = '%)',
        ['%['] = '%[%]',
        ['{'] = '%{',
        ['}'] = '%}',
        ['.'] = '%.',
        ['*'] = '%*',
        ['+'] = '%+',
        ['-'] = '%-',
        ['?'] = '%?',
        ['\0'] = '%z'
    }
    
    return (str:gsub(".", replacements))
end

local function contains(haystack, needle)
    -- Effettua l'escape dei caratteri speciali nella stringa 'needle'
    local function escape_special_characters(str)
        local replacements = {
            ['%'] = '%%',
            ['^'] = '%^',
            ['$'] = '%$',
            ['('] = '%(',
            [')'] = '%)',
            ['%['] = '%[%]',
            ['{'] = '%{',
            ['}'] = '%}',
            ['.'] = '%.',
            ['*'] = '%*',
            ['+'] = '%+',
            ['-'] = '%-',
            ['?'] = '%?',
            ['\0'] = '%z'
        }
        
        return (str:gsub(".", replacements))
    end

    -- Escape della stringa 'needle'
    local escaped_needle = escape_special_characters(needle)
    
    -- Controlla se 'needle' è contenuta in 'haystack'
    return haystack:find(escaped_needle) ~= nil
end

local function vec3Check(vec3)
    if vec3 then
        if type(vec3) == 'table' then -- assuming name
            if vec3.x and vec3.y and vec3.z then			
                return vec3
            elseif vec3.x and vec3.y and vec3.z == nil then
                env.info((tostring(ModuleName) .. ", vec3Check: vector is vec2, converting to vec3"))
                local new_y = land.getHeight({x = vec3.x, y = vec3.y})
                
                if new_y then
                    local new_Vec3 = {x = vec3.x, y = new_y, z = vec3.y}
                    return new_Vec3
                else
                    env.info((tostring(ModuleName) .. ", vec3Check: vector is vec2, but no height found, returning nil"))
                    return nil
                end
            else
                env.info((tostring(ModuleName) .. ", vec3Check: wrong vector format"))
                return nil
            end
        else
            env.info((tostring(ModuleName) .. ", vec3Check: wrong variable"))
            return nil
        end
    else
        env.info((tostring(ModuleName) .. ", vec3Check: missing variable"))
        return nil
    end
end

local function getDist(point1, point2, rounded)
    local xUnit = point1.x
    local yUnit = nil
    local xZone = point2.x
    local yZone = nil	
	if point1.z then
		yUnit = point1.z
	elseif point1.y then
		yUnit = point1.y
	end
	if point2.z then
		yZone = point2.z
	elseif point2.y then
		yZone = point2.y
	end
    local xDiff = xUnit - xZone
    local yDiff = yUnit - yZone

    local dist = math.sqrt(xDiff * xDiff + yDiff * yDiff)
    if rounded == true then
        return math.floor(dist)
    else
        return dist
    end

    return math.sqrt(xDiff * xDiff + yDiff * yDiff)
end

local function groupTableCheck(group)
    if group then
        if type(group) == 'string' then -- assuming name
            local groupTable = Group.getByName(group)

            if not groupTable then
                groupTable = StaticObject.getByName(group)
            end

            if groupTable then
                return groupTable
            else
                return nil
            end
        elseif type(group) == 'table' then
            return group
        else
            env.info((tostring(ModuleName) .. ", groupTableCheck: wrong variable"))
            return nil
        end
    else
        env.info((tostring(ModuleName) .. ", groupTableCheck: missing variable"))
        return nil
    end
end

local function aie_random(firstNum, secondNum)
    local lowNum, highNum
    if not secondNum then
        highNum = firstNum
        lowNum = 1
    else
        lowNum = firstNum
        highNum = secondNum
    end
    local width = highNum - lowNum + 1
    local choiceCount = width
    if width < 50 then
        choiceCount = width * math.floor(50 / width)
    end
    -- Keep the original draw count and index mapping for the seeded sequence.
    local roll = math.random(choiceCount)
    for i = 1, 10 do
        roll = math.random(choiceCount)
    end
    return lowNum + (roll - 1) % width
end

local function round(num, idp)
    local mult = 10^(idp or 0)
    return math.floor(num * mult + 0.5) / mult
end 

local function buildWP(point, overRideForm, overRideSpeed)

    if point then 
        local wp = {}
        wp.x = point.x

        if point.z then
            wp.y = point.z
        else
            wp.y = point.y
        end
        local form, speed

        if point.speed and not overRideSpeed then
            wp.speed = point.speed
        elseif type(overRideSpeed) == 'number' then
            wp.speed = overRideSpeed
        else
            wp.speed = 18/3.6
        end

        if point.form and not overRideForm then
            form = point.form
        else
            form = overRideForm
        end

        if not form then
            wp.action = 'Off Road'
        else
            form = string.lower(form)
            if form == 'off_road' or form == 'off road' then
                wp.action = 'Off Road'
            elseif form == 'on_road' or form == 'on road' then
                wp.action = 'On Road'
            elseif form == 'rank' or form == 'line_abrest' or form == 'line abrest' or form == 'lineabrest'then
                wp.action = 'Rank'
            elseif form == 'cone' then
                wp.action = 'Cone'
            elseif form == 'diamond' then
                wp.action = 'Diamond'
            elseif form == 'vee' then
                wp.action = 'Vee'
            elseif form == 'echelon_left' or form == 'echelon left' or form == 'echelonl' then
                wp.action = 'EchelonL'
            elseif form == 'echelon_right' or form == 'echelon right' or form == 'echelonr' then
                wp.action = 'EchelonR'
            else
                wp.action = 'Off Road' -- if nothing matched
            end
        end

        wp.type = 'Turning Point'

        return wp
    else
        return false
    end
end

local function getRandPointInCircle(point, radius, innerRadius) --
    local theta = 2*math.pi*math.random()
    local rad = math.random() + math.random()
    if rad > 1 then
        rad = 2 - rad
    end

    local radMult
    if innerRadius and innerRadius <= radius then
        radMult = (radius - innerRadius)*rad + innerRadius
    else
        radMult = radius*rad
    end

    if not point.z then --might as well work with vec2/3
        point.z = point.y
    end

    local rndCoord
    if radius > 0 then
        rndCoord = {x = math.cos(theta)*radMult + point.x, y = math.sin(theta)*radMult + point.z}
    else
        rndCoord = {x = point.x, y = point.z}
    end
    return rndCoord
end 
local function getRandTerrainPointInCircleOriginal(var, radius, innerRadius, requestV3)
    local point = vec3Check(var)	
    if point and radius and innerRadius then
        for i = 1, 5 do
            local coordRun = getRandPointInCircle(point, radius, innerRadius)
            local destlandtype = land.getSurfaceType(coordRun)
            if destlandtype == 1 or destlandtype == 4 then
                if requestV3 == true then
                    local c2 = {x = coordRun.x, y = land.getHeight({x = coordRun.x, y = coordRun.y}), z = coordRun.y}
                    return c2, destlandtype
                else
                    return coordRun
                end
            end
        end
        return nil -- this means that no valid result has found
        
    end
end
local function AienPoint(p)
    local z = p.z or p.y
    return { x = p.x, y = land.getHeight({ x = p.x, y = z }), z = z }
end

local getTriggerZoneCached = getTriggerZoneCached

local customZoneLookupCache = {}

local function getCustomZoneCached(name)
    if not name then
        return nil
    end
    local cached = customZoneLookupCache[name]
    if cached ~= nil then
        if cached == false then
            return nil
        end
        return cached
    end
    local cz = CustomZone:getByName(name)
    customZoneLookupCache[name] = cz or false
    return cz
end


function rndInZone(z)
  local d = getTriggerZoneCached(z)
  if not d or not d.point or not d.radius then
    env.info("[AIEN] rndInZone: cached trigger zone lookup for " .. tostring(z) .. " returned nil")
    return nil
  end
  local center = d.point
  local baseZ = center.z or center.y or 0
  local r = d.radius * math.sqrt(math.random())
  local a = math.random() * 6.28318
  local x = center.x + r * math.cos(a)
  local z = baseZ + r * math.sin(a)
  local y = land.getHeight({ x = x, y = z })
  return { x = x, y = y, z = z }
end

local function getRandTerrainPointInCircle(var, radius, innerRadius, requestV3, knownZone)
    local point = vec3Check(var)
    if not (point and radius and innerRadius) then
        return nil
    end
    local result = knownZone
    if result == nil then result = bc:getZoneOfPoint(point) end
    local mainZoneName = result and result.zone
    local FORCE_FALLBACK = false
    if not FORCE_FALLBACK then
        local cz = result and (result._cz or getCustomZoneCached(mainZoneName))
        if cz then
            local sub = cz:getRandomUnusedSpawnZone(false)
            if not sub then
                sub = cz:getRandomSpawnZone()
            end

            if sub then
                env.info(("[AIEN] Trying subzone: %s"):format(sub))
                for _ = 1, 2 do
                    local p = rndInZone(sub)
                    if p then
                        local surf = land.getSurfaceType({ x = p.x, y = p.z })
                        if surf == 1 or surf == 4 then
                            env.info(("[AIEN]   Accepted subzone: %s"):format(sub))
                            if requestV3 then
                                return AienPoint(p)
                            else
                                return { x = p.x, y = p.z }, sub
                            end
                        else
                            env.info(("[AIEN]   Rejected subzone: %s, bad surface (%s)")
                                :format(sub, tostring(surf)))
                        end
                    else
                        env.info(("[AIEN]   rndInZone returned nil for subzone: %s")
                            :format(sub))
                    end
                end
            end
        end
    end

    -- main-zone fallback
    local mainZone = mainZoneName

    --env.info("[AIEN] All subzones failed, using GetValidCords fallback")
    local coordObj = GetValidCords(
        mainZone or "",
        { [land.SurfaceType.LAND] = true, [land.SurfaceType.ROAD] = true },
        20
    )
    if coordObj then
        --env.info("[AIEN] Fallback accepted from GetValidCords")
        local raw = coordObj:GetVec2()
        if requestV3 then
            env.info("Valid Coords came from the Fallback RequestV3")
            return AienPoint(raw)
        else
            env.info("Valid Coords came from the Fallback else")
            return { x = raw.x, y = raw.y }
        end
    end

    --env.info("[AIEN] Fallback exhausted: no valid coord found")
    return nil
end

local function deepCopy(object)
    local lookup_table = {}
    local function _copy(object)
        if type(object) ~= "table" then
            return object
        elseif lookup_table[object] then
            return lookup_table[object]
        end
        local new_table = {}
        lookup_table[object] = new_table
        for index, value in pairs(object) do
            new_table[_copy(index)] = _copy(value)
        end
        return setmetatable(new_table, getmetatable(object))
    end
    return _copy(object)
end

local getRoadPt = land.getClosestPointOnRoads
local function isRoadClose(pt,limit)
    local rx,rz = getRoadPt('roads',pt.x,pt.z)
    if not rx then return false end
    local dx, dz = pt.x-rx, pt.z-rz
    return dx*dx + dz*dz <= (limit or 1000)^2
end

-- AIEN_REACTION_ROAD_DECISION_BEGIN
local function evaluateReactionRoadPath(startPoint, destination, originZone, stayInsideZone)
    if not (startPoint and destination and startPoint.x and destination.x) then
        return false, nil
    end

    local startZ = startPoint.z or startPoint.y
    local destinationZ = destination.z or destination.y
    if not (startZ and destinationZ) then return false, nil end

    local dx = startPoint.x - destination.x
    local dz = startZ - destinationZ
    local directDistance = math.sqrt(dx * dx + dz * dz)
    if directDistance <= 0 then return false, nil end

    local zoneShape = stayInsideZone and originZone and originZone._cz or nil
    if stayInsideZone and (not zoneShape or not zoneShape:isInside({ x = destination.x, z = destinationZ })) then
        return false, nil
    end

    local key = math.floor(startPoint.x / 100) .. ':' .. math.floor(startZ / 100)
        .. ':' .. math.floor(destination.x / 100) .. ':' .. math.floor(destinationZ / 100)
    local path = PATH_CACHE[key]
    if path == nil then
        path = land.findPathOnRoads('roads', startPoint.x, startZ, destination.x, destinationZ)
        PATH_CACHE[key] = path or false
    elseif path == false then
        return false, nil
    end

    if type(path) ~= 'table' or #path == 0 then return false, nil end

    local roadDistance = 0
    local previousX, previousZ = startPoint.x, startZ
    for _, point in ipairs(path) do
        local pointZ = point.z or point.y
        if not (point.x and pointZ) then return false, path end
        if stayInsideZone and not zoneShape:isInside({ x = point.x, z = pointZ }) then
            return false, path
        end

        local roadDx = previousX - point.x
        local roadDz = previousZ - pointZ
        roadDistance = roadDistance + math.sqrt(roadDx * roadDx + roadDz * roadDz)
        if roadDistance > directDistance * 2.5 then return false, path end
        previousX, previousZ = point.x, pointZ
    end

    local finalDx = previousX - destination.x
    local finalDz = previousZ - destinationZ
    roadDistance = roadDistance + math.sqrt(finalDx * finalDx + finalDz * finalDz)
    if roadDistance > directDistance * 2.5 then return false, path end

    return true, path
end
-- AIEN_REACTION_ROAD_DECISION_END

local function multyTypeMessage(var)
    local mexType       = var[1]
    local mexText       = var[2]
    local mexDuration   = var[3]
    local mexPos        = var[4]
    local unitId        = var[5]
    local groupId       = var[6]
    local countryId     = var[7]
    local coaId         = var[8]
    local mexAuthor     = var[9]
    local voiceGender   = var[10]

    -- text message
    if mexType == "text" or mexType == "both" then
        if mexText and type(mexText) == "string" then

            local t = mexDuration
            if not t then t = 30 end

            if unitId then
                trigger.action.outTextForGroup(unitId, mexText, t)            
            elseif groupId then
                trigger.action.outTextForGroup(groupId, mexText, t)
            elseif countryId then
                trigger.action.outTextForCoalition(countryId, mexText, t)
            elseif coaId then
                trigger.action.outTextForCoalition(coaId, mexText, t)
            else
                trigger.action.outText(mexText, t)
            end

        else
            env.info((tostring(ModuleName) .. " multyTypeMessage, mexText is not a valid input"))
        end
    end

end

local function aienLocalization()
    return rawget(_G, "FH_L10N") or rawget(_G, "FootholdLocalization")
end

local function aienText(key, fallback)
    local localization = aienLocalization()
    if localization and localization.Get then
        local text = localization:Get(key)
        if text and text ~= key then return text end
    end
    return fallback or key
end

local function aienFormat(key, fallback, ...)
    local text = aienText(key, fallback)
    if select("#", ...) == 0 then return text end
    return string.format(text, ...)
end

-- AIEN_REACTION_MESSAGE_BATCH_BEGIN
local tostringLL, tostringMGRS
local reactionMessageBatches = {}

local function queueAIENGroupAttackMessage(group, ownPos, threatTxt, actionMessage, eventCat, eventCls)
    if not (group and ownPos and ownPos.x and ownPos.z) then return false end

    local coalitionId = group:getCoalition()
    local cellSize = 2000
    local cellX = math.floor(ownPos.x / cellSize)
    local cellZ = math.floor(ownPos.z / cellSize)
    local threatKey = eventCls or threatTxt or eventCat or "UNKN"
    local batchKey = table.concat({tostring(coalitionId), tostring(threatKey), tostring(cellX), tostring(cellZ)}, ":")
    local batch = reactionMessageBatches[batchKey]

    if not batch then
        batch = {
            coalitionId = coalitionId,
            threatTxt = threatTxt,
            actionMessage = actionMessage,
            mixedAction = false,
            groupIds = {},
            count = 0,
            sumX = 0,
            sumY = 0,
            sumZ = 0,
            firstGroupName = group:getName(),
            firstPosition = {x = ownPos.x, y = ownPos.y or 0, z = ownPos.z},
        }
        reactionMessageBatches[batchKey] = batch

        timer.scheduleFunction(function()
            local ready = reactionMessageBatches[batchKey]
            if not ready then return end
            reactionMessageBatches[batchKey] = nil

            local reportPosition = ready.firstPosition
            if ready.count > 1 then
                reportPosition = {
                    x = ready.sumX / ready.count,
                    y = ready.sumY / ready.count,
                    z = ready.sumZ / ready.count,
                }
            end

            local lat, lon = coord.LOtoLL(reportPosition)
            if not (lat and lon) then return end
            local MGRS = coord.LLtoMGRS(lat, lon)
            if not MGRS then return end

            local LL_string = tostringLL(lat, lon, 0, true)
            local MGRS_string = tostringMGRS(MGRS, 4)
            local txt
            if ready.count == 1 then
                if ready.threatTxt then
                    txt = aienFormat(
                        "AIEN_GROUP_UNDER_ATTACK_BY",
                        "C2, %s, report under attack by %s Coordinates: %s, %s. %s",
                        tostring(ready.firstGroupName),
                        tostring(ready.threatTxt),
                        tostring(LL_string),
                        tostring(MGRS_string),
                        tostring(ready.actionMessage)
                    )
                else
                    txt = aienFormat(
                        "AIEN_GROUP_UNDER_ATTACK",
                        "C2, %s, report under attack. Coordinates: %s, %s. %s",
                        tostring(ready.firstGroupName),
                        tostring(LL_string),
                        tostring(MGRS_string),
                        tostring(ready.actionMessage)
                    )
                end
            else
                local reactionText = ready.mixedAction
                    and aienText("AIEN_REACTION_MIXED", "Units are taking defensive action.")
                    or tostring(ready.actionMessage)
                if ready.threatTxt then
                    txt = aienFormat(
                        "AIEN_GROUPS_UNDER_ATTACK_BY",
                        "C2, %s friendly groups report under attack by %s Impact area center: %s, %s. %s",
                        tostring(ready.count),
                        tostring(ready.threatTxt),
                        tostring(LL_string),
                        tostring(MGRS_string),
                        reactionText
                    )
                else
                    txt = aienFormat(
                        "AIEN_GROUPS_UNDER_ATTACK",
                        "C2, %s friendly groups report under attack. Impact area center: %s, %s. %s",
                        tostring(ready.count),
                        tostring(LL_string),
                        tostring(MGRS_string),
                        reactionText
                    )
                end
            end

            multyTypeMessage({"text", txt, 30, nil, nil, nil, ready.coalitionId})
        end, nil, timer.getTime() + (AIEN.config.reactionMessageBatchWindow or 1.6))
    end

    local groupId = group:getID()
    if not batch.groupIds[groupId] then
        batch.groupIds[groupId] = true
        batch.count = batch.count + 1
        batch.sumX = batch.sumX + ownPos.x
        batch.sumY = batch.sumY + (ownPos.y or 0)
        batch.sumZ = batch.sumZ + ownPos.z
        if batch.actionMessage ~= actionMessage then
            batch.mixedAction = true
        end
    end
    return true
end
-- AIEN_REACTION_MESSAGE_BATCH_END

-- AIEN_ZONE_BREACH_MESSAGE_BEGIN
local function aienZoneAttackMessage(reactionZone, attackerPosition, eventCat, threatTxt, actionMessage)
    local zoneName = tostring(reactionZone.zone)
    if threatTxt then
        if reactionZone.side == coalition.side.BLUE
            and eventCat == 2
            and reactionZone._cz
            and reactionZone._cz:isInside(attackerPosition)
        then
            return aienFormat("AIEN_ZONE_BREACHED_BY", "C2, %s has been breached by %s %s", zoneName, tostring(threatTxt), tostring(actionMessage))
        end
        return aienFormat("AIEN_ZONE_UNDER_ATTACK_BY", "C2, %s is under attack by %s %s", zoneName, tostring(threatTxt), tostring(actionMessage))
    end
    return aienFormat("AIEN_ZONE_UNDER_ATTACK", "C2, %s is under attack! %s", zoneName, tostring(actionMessage))
end
-- AIEN_ZONE_BREACH_MESSAGE_END

-- AIEN_BLUE_ASSAULT_MESSAGE_BEGIN
local function announceBlueDelegatedAssault(zoneName, attackerClass, coalitionId)
    if AIEN.config.message_feed ~= true then return end

    local messageKey = "AIEN_BLUE_ASSAULT_DISPATCHED_GROUND"
    local fallback = "C2, %s dispatched an assault team against the enemy ground forces."
    if attackerClass == "ARTY" then
        messageKey = "AIEN_BLUE_ASSAULT_DISPATCHED_ARTY"
        fallback = "C2, %s dispatched an assault team against the enemy artillery."
    elseif attackerClass == "MLRS" then
        messageKey = "AIEN_BLUE_ASSAULT_DISPATCHED_MLRS"
        fallback = "C2, %s dispatched an assault team against the enemy MLRS."
    end
    local txt = aienFormat(
        messageKey,
        fallback,
        tostring(zoneName)
    )
    multyTypeMessage({"text", txt, 30, nil, nil, nil, coalitionId})
end
-- AIEN_BLUE_ASSAULT_MESSAGE_END

local AIEN_THREAT_LABEL_KEYS = {
    MBT = "AIEN_THREAT_MBT",
    IFV = "AIEN_THREAT_IFV",
    APC = "AIEN_THREAT_APC",
    AAA = "AIEN_THREAT_AAA",
    MANPADS = "AIEN_THREAT_MANPADS",
    SAM = "AIEN_THREAT_SAM",
    ARTY = "AIEN_THREAT_ARTY",
    MLRS = "AIEN_THREAT_MLRS",
    LOGI = "AIEN_THREAT_LOGI",
    INF = "AIEN_THREAT_INF",
    RECCE = "AIEN_THREAT_RECCE",
    ATGM = "AIEN_THREAT_ATGM",
    UNKN = "AIEN_THREAT_UNKN",
}

local AIEN_THREAT_LABEL_FALLBACKS = {
    MBT = "enemy tanks!",
    IFV = "enemy IFVs!",
    APC = "enemy APCs!",
    AAA = "enemy AAA!",
    MANPADS = "enemy MANPADS!",
    SAM = "enemy SAM!",
    ARTY = "enemy artillery!",
    MLRS = "enemy MLRS!",
    LOGI = "enemy logistics!",
    INF = "enemy infantry!",
    RECCE = "enemy recon!",
    ATGM = "enemy ATGM!",
    UNKN = "enemy contacts!",
}

local AIEN_REACTION_MESSAGE_KEYS = {
    ["We're trying to escape fire!!"] = "AIEN_REACTION_ESCAPE_FIRE",
    ["We're stuck here, we ask support if available"] = "AIEN_REACTION_STUCK_SUPPORT",
    ["Dropping smoke cover"] = "AIEN_REACTION_SMOKE_COVER",
    ["We're moving in safer area"] = "AIEN_REACTION_SAFER_AREA",
    ["We're going to ambush the enemy"] = "AIEN_REACTION_AMBUSH",
    ["We're moving nearby the closest urbanized area for concealment"] = "AIEN_REACTION_URBAN_CONCEALMENT",
    ["We asked for ground support, they're on the way"] = "AIEN_REACTION_GROUND_SUPPORT",
    ["Attack comes from airborne asset, we are moving within the closest air defence covered area"] = "AIEN_REACTION_AIR_DEFENCE",
    ["We got the enemy position and asked for indirect fire mission."] = "AIEN_REACTION_INDIRECT_FIRE",
}

local function aienThreatLabel(cls, category)
    if category == 0 then return aienText("AIEN_THREAT_PLANE", "enemy plane!") end
    if category == 1 then return aienText("AIEN_THREAT_HELICOPTER", "enemy helicopter!") end
    if category == 2 and (cls == "UNKN" or not AIEN_THREAT_LABEL_KEYS[cls]) then
        return aienText("AIEN_THREAT_GROUND_UNITS", "enemy ground units!")
    end
    if category == 3 then return aienText("AIEN_THREAT_SHIP", "enemy ship!") end
    if category == 4 then return aienText("AIEN_THREAT_STRUCTURE", "enemy structure!") end
    local class = tostring(cls or "UNKN")
    local key = AIEN_THREAT_LABEL_KEYS[class] or AIEN_THREAT_LABEL_KEYS.UNKN
    local fallback = AIEN_THREAT_LABEL_FALLBACKS[class] or AIEN_THREAT_LABEL_FALLBACKS.UNKN
    return aienText(key, fallback)
end

local function aienReactionMessage(actionData)
    if not actionData then return "" end
    local fallback = tostring(actionData.message or "")
    local key = AIEN_REACTION_MESSAGE_KEYS[fallback]
    if not key then return fallback end
    return aienText(key, fallback)
end

local function vecmag(vec)
	return (vec.x^2 + vec.y^2 + vec.z^2)^0.5
end


local function getNorthCorrection(gPoint)
	local point = deepCopy(gPoint)
	if not point.z then --Vec2; convert to Vec3
		point.z = point.y
		point.y = 0
	end
	local lat, lon = coord.LOtoLL(point)
	local north_posit = coord.LLtoLO(lat + 1, lon)
	return math.atan2(north_posit.z - point.z, north_posit.x - point.x)
end

local function kmphToMps(kmph)
	return kmph/3.6
end

local function pointBetween(p1, p2, d)

    local dx = p2.x - p1.x
    local dy = p2.y - p1.y
    local dz = p2.z - p1.z

    local dist = math.sqrt(dx * dx + dy * dy + dz * dz)

    if d >= dist then
        return {x = p2.x, y = p2.y, z = p2.z}
    end

    local scale = d / dist

    return {
        x = p1.x + dx * scale,
        y = p1.y + dy * scale,
        z = p1.z + dz * scale
    }
end

local function getTerrainSlopeAtPoint(p1, radius, centreHeight)
    radius = radius or 5  -- raggio in metri per campionare il terreno

    -- DCS terrain coordinates use map x and z as the two components of a Vec2.
    local sample = {x = p1.x, y = p1.z}
    local centre = centreHeight or land.getHeight(sample)
    sample.x = p1.x + radius
    local rise = math.abs(land.getHeight(sample) - centre)
    sample.x = p1.x - radius
    rise = math.max(rise, math.abs(land.getHeight(sample) - centre))
    sample.x, sample.y = p1.x, p1.z + radius
    rise = math.max(rise, math.abs(land.getHeight(sample) - centre))
    sample.y = p1.z - radius
    rise = math.max(rise, math.abs(land.getHeight(sample) - centre))
    return math.deg(math.atan(rise / radius))
end


-- revTODO the code below is not used; an error? -> Chromium: check this out -> nope will be used
local function getHeading(unit, rawHeading)
	local unitpos = unit:getPosition()
	if unitpos then
		local Heading = math.atan2(unitpos.x.z, unitpos.x.x)
		if not rawHeading then
			Heading = Heading + getNorthCorrection(unitpos.p)
		end
		if Heading < 0 then
			Heading = Heading + 2*math.pi	-- put heading in range of 0 to 2*pi
		end
		return Heading
	end
end

local function makeVec3(vec, y)
	if not vec.z then
		if vec.alt and not y then
			y = vec.alt
		elseif not y then
			y = 0
		end
		return {x = vec.x, y = y, z = vec.y}
	else
		return {x = vec.x, y = vec.y, z = vec.z}	-- it was already Vec3, actually.
	end
end

local function avgVec3(tblPos)
    local avgPoint = {x = 0, y = 0, z = 0}
    local numpoints = #tblPos

    if numpoints == 0 then
        return avgPoint
    end

    for _, punto in ipairs(tblPos) do
        avgPoint.x = avgPoint.x + punto.x
        avgPoint.y = avgPoint.y + punto.y
        avgPoint.z = avgPoint.z + punto.z
    end

    avgPoint.x = avgPoint.x / numpoints
    avgPoint.z = avgPoint.z / numpoints
    if avgPoint.x and avgPoint.z then
        avgPoint.y = land.getHeight({x = avgPoint.x, y = avgPoint.z})
        return avgPoint
    else
        return nil
    end
end

local function getGroupSpeed(group)
    local g = groupTableCheck(group)
    local lead = g and g:getUnit(1)
    if not lead or not lead:isExist() then return nil end
    local velocity = lead:getVelocity()
    return velocity and vecmag(velocity)
end

local function toDegree(angle)
	return angle*180/math.pi
end

tostringLL = function(lat, lon, acc, DMS)

	local latHemi, lonHemi
	if lat > 0 then
		latHemi = 'N'
	else
		latHemi = 'S'
	end

	if lon > 0 then
		lonHemi = 'E'
	else
		lonHemi = 'W'
	end

	lat = math.abs(lat)
	lon = math.abs(lon)

	local latDeg = math.floor(lat)
	local latMin = (lat - latDeg)*60

	local lonDeg = math.floor(lon)
	local lonMin = (lon - lonDeg)*60

	if DMS then	-- degrees, minutes, and seconds.
		local oldLatMin = latMin
		latMin = math.floor(latMin)
		local latSec = round((oldLatMin - latMin)*60, acc)

		local oldLonMin = lonMin
		lonMin = math.floor(lonMin)
		local lonSec = round((oldLonMin - lonMin)*60, acc)

		if latSec == 60 then
			latSec = 0
			latMin = latMin + 1
			if latMin == 60 then
				latMin = 0
				latDeg = latDeg + 1
			end
		end

		if lonSec == 60 then
			lonSec = 0
			lonMin = lonMin + 1
			if lonMin == 60 then
				lonMin = 0
				lonDeg = lonDeg + 1
			end
		end

		local secFrmtStr -- create the formatting string for the seconds place
		if acc <= 0 then	-- no decimal place.
			secFrmtStr = '%02d'
		else
			local width = 3 + acc	-- 01.310 - that's a width of 6, for example.
			secFrmtStr = '%0' .. width .. '.' .. acc .. 'f'
		end

		return string.format('%02d', latDeg) .. ' ' .. string.format('%02d', latMin) .. '\' ' .. string.format(secFrmtStr, latSec) .. '"' .. latHemi .. '	 '
		.. string.format('%02d', lonDeg) .. ' ' .. string.format('%02d', lonMin) .. '\' ' .. string.format(secFrmtStr, lonSec) .. '"' .. lonHemi

	else	-- degrees, decimal minutes.
		latMin = round(latMin, acc)
		lonMin = round(lonMin, acc)

		if latMin == 60 then
			latMin = 0
			latDeg = latDeg + 1
		end

		if lonMin == 60 then
			lonMin = 0
			lonDeg = lonDeg + 1
		end

		local minFrmtStr -- create the formatting string for the minutes place
		if acc <= 0 then	-- no decimal place.
			minFrmtStr = '%02d'
		else
			local width = 3 + acc	-- 01.310 - that's a width of 6, for example.
			minFrmtStr = '%0' .. width .. '.' .. acc .. 'f'
		end

		return string.format('%02d', latDeg) .. ' ' .. string.format(minFrmtStr, latMin) .. '\'' .. latHemi .. '	 '
		.. string.format('%02d', lonDeg) .. ' ' .. string.format(minFrmtStr, lonMin) .. '\'' .. lonHemi

	end
end

tostringMGRS = function(MGRS, acc)
	if acc == 0 then
		return MGRS.UTMZone .. ' ' .. MGRS.MGRSDigraph
	else
		return MGRS.UTMZone .. ' ' .. MGRS.MGRSDigraph .. ' ' .. string.format('%0' .. acc .. 'd', round(MGRS.Easting/(10^(5-acc)), 0))
		.. ' ' .. string.format('%0' .. acc .. 'd', round(MGRS.Northing/(10^(5-acc)), 0))
	end
end

local function getCurveval(x, maxVal, maxDist, curveType)

    if x < 0 then x = 0 end
    if x > maxDist then x = maxDist end

    if not curveType then
        curveType = "lin" -- default to linear if no curve type is specified
    end

    if curveType == "lin" then
        return maxVal * (1 - x / maxDist)
    elseif curveType == "sqr" then
        local ratio = math.sqrt(x / maxDist)
        return maxVal * (1 - ratio)
    end
end

local function getCirclePoints(center, num)
    local points = {}
    
    -- correct num
    if not num then
        num = 8
    elseif num < 4 then
        num = 4
    elseif num > 12 then
        num = 12
    end

    -- define range
    local range = (AIEN.config.densityRange / 2) / math.sin(math.pi / num * 2)

    for i = 1, num do 
        local angle = math.rad(i * 45) -- 360° diviso 8 = 45°
        local px = center.x + range * math.cos(angle)
        local pz = center.z + range * math.sin(angle)
        local py = center.y -- stesso livello in altezza
        
        points[#points + 1] = {p = {x = px, y = py, z = pz}}
        
    end
    return points
end


-- revTODO the code below is not used; an error? -> Chromium: check this out -> nope will be used 
local function zoneToVec3(zone)
    local new = {}
	if type(zone) == 'table' then
		if zone.point then
			new.x = zone.point.x
			new.y = zone.point.y
			new.z = zone.point.z
		elseif zone.x and zone.y and zone.z then
			return zone
		end
		return new
	elseif type(zone) == 'string' then
		zone = getTriggerZoneCached(zone)
		if zone then
			new.x = zone.point.x
			new.y = zone.point.y
			new.z = zone.point.z
			return new
		end
	end
end

local function pointInPolygon(point, poly) -- mist local copy ot f that function

	point = makeVec3(point)
	local px = point.x
	local pz = point.z
	local cn = 0
	local newpoly = deepCopy(poly)

    local polysize = #newpoly
    newpoly[#newpoly + 1] = newpoly[1]

    newpoly[1] = makeVec3(newpoly[1])

    for k = 1, polysize do
        newpoly[k+1] = makeVec3(newpoly[k+1])
        if ((newpoly[k].z <= pz) and (newpoly[k+1].z > pz)) or ((newpoly[k].z > pz) and (newpoly[k+1].z <= pz)) then
            local vt = (pz - newpoly[k].z) / (newpoly[k+1].z - newpoly[k].z)
            if (px < newpoly[k].x + vt*(newpoly[k+1].x - newpoly[k].x)) then
                cn = cn + 1
            end
        end
    end

    return cn%2 == 1
end

local function getPayload(unitName)
    -- refactor to search by groupId and allow groupId and groupName as inputs
	local unitTbl = Unit.getByName(unitName)
	local unitId = unitTbl:getID()
	local gpTbl = unitTbl:getGroup()
	local gpId = gpTbl:getID()

	if gpId and unitId then
		for coa_name, coa_data in pairs(env.mission.coalition) do
			if (coa_name == 'red' or coa_name == 'blue') and type(coa_data) == 'table' then
				if coa_data.country then --there is a country table
					for cntry_id, cntry_data in pairs(coa_data.country) do
						for obj_type_name, obj_type_data in pairs(cntry_data) do
							if obj_type_name == "helicopter" or obj_type_name == "ship" or obj_type_name == "plane" or obj_type_name == "vehicle" then	-- only these types have points
								if ((type(obj_type_data) == 'table') and obj_type_data.group and (type(obj_type_data.group) == 'table') and (#obj_type_data.group > 0)) then	--there's a group!
									for group_num, group_data in pairs(obj_type_data.group) do
										if group_data and group_data.groupId == gpId then
											for unitIndex, unitData in pairs(group_data.units) do --group index
												if unitData.unitId == unitId then
													return unitData.payload
												end
											end
										end
									end
								end
							end
						end
					end
				end
			end
		end
	else
		if AIEN.config.AIEN_debugProcessDetail then
			env.info(ModuleName .. " getPayload error, no gId or unitId")
		end	
		return false
	end
	return
end

local function ground_buildWP(point, overRideForm, overRideSpeed)

	local wp = {}
	wp.x = point.x

	if point.z then
		wp.y = point.z
	else
		wp.y = point.y
	end

    local form

	if point.speed and not overRideSpeed then
		wp.speed = point.speed
	elseif type(overRideSpeed) == 'number' then
		wp.speed = overRideSpeed
	else
		wp.speed = kmphToMps(20)
	end

	if point.form and not overRideForm then
		form = point.form
	else
		form = overRideForm
	end

	if not form then
		wp.action = 'Cone'
	else
		form = string.lower(form)
		if form == 'off_road' or form == 'off road' then
			wp.action = 'Off Road'
		elseif form == 'on_road' or form == 'on road' then
			wp.action = 'On Road'
		elseif form == 'rank' or form == 'line_abrest' or form == 'line abrest' or form == 'lineabrest'then
			wp.action = 'Rank'
		elseif form == 'cone' then
			wp.action = 'Cone'
		elseif form == 'diamond' then
			wp.action = 'Diamond'
		elseif form == 'vee' then
			wp.action = 'Vee'
		elseif form == 'echelon_left' or form == 'echelon left' or form == 'echelonl' then
			wp.action = 'EchelonL'
		elseif form == 'echelon_right' or form == 'echelon right' or form == 'echelonr' then
			wp.action = 'EchelonR'
		else
			wp.action = 'Cone' -- if nothing matched
		end
	end

	wp.type = 'Turning Point'

	return wp

end

local function dynAdd(ng)

    local newGroup = deepCopy(ng)

    local cntry = newGroup.country
	if newGroup.countryId then
		cntry = newGroup.countryId
	end

	local groupType = newGroup.category
	local newCountry = ''
	-- validate data

	for countryId, countryName in pairs(country.name) do
		if type(cntry) == 'string' then
			cntry = cntry:gsub("%s+", "_")
			if tostring(countryName) == string.upper(cntry) then
				newCountry = countryName
			end
		elseif type(cntry) == 'number' then
			if countryId == cntry then
				newCountry = countryName
			end
		end
	end

	if newCountry == '' then
		if AIEN.config.AIEN_debugProcessDetail then
			env.info(ModuleName .. " dynAdd Country not found")
		end		
		return false
	end

	local newCat = ''
	for catName, catId in pairs(Unit.Category) do
		if type(groupType) == 'string' then
			if tostring(catName) == string.upper(groupType) then
				newCat = catName
			end
		elseif type(groupType) == 'number' then
			if catId == groupType then
				newCat = catName
			end
		end

		if catName == 'GROUND_UNIT' and (string.upper(groupType) == 'VEHICLE' or string.upper(groupType) == 'GROUND') then
			newCat = 'GROUND_UNIT'
		elseif catName == 'AIRPLANE' and string.upper(groupType) == 'PLANE' then
			newCat = 'AIRPLANE'
		end
	end

	local typeName
	if newCat == 'GROUND_UNIT' then
		typeName = ' gnd '
	elseif newCat == 'AIRPLANE' then
		typeName = ' air '
	elseif newCat == 'HELICOPTER' then
		typeName = ' hel '
	elseif newCat == 'SHIP' then
		typeName = ' shp '
	elseif newCat == 'BUILDING' then
		typeName = ' bld '
	end    
	if newGroup.groupName or newGroup.name then
		if newGroup.groupName then
			newGroup.name = newGroup.groupName
		elseif newGroup.name then
			newGroup.name = newGroup.name
		end
	end

	if newGroup.clone or not newGroup.name then
		newGroup.name = tostring(newCountry .. tostring(typeName) .. string.format("%04d", tostring(stupidIndex)))
        stupidIndex = stupidIndex + 1
	end

	if not newGroup.hidden then
		newGroup.hidden = false
	end

	if not newGroup.visible then
		newGroup.visible = false
	end

	if (newGroup.start_time and type(newGroup.start_time) ~= 'number') or not newGroup.start_time then
		if newGroup.startTime then
			newGroup.start_time = round(newGroup.startTime)
		else
			newGroup.start_time = 0
		end
	end

    for unitIndex, unitData in pairs(newGroup.units) do
        local originalName = newGroup.units[unitIndex].unitName or newGroup.units[unitIndex].name
        if newGroup.units[unitIndex].unitName or newGroup.units[unitIndex].name then
            if newGroup.units[unitIndex].unitName then
                newGroup.units[unitIndex].name = newGroup.units[unitIndex].unitName
            elseif newGroup.units[unitIndex].name then
                newGroup.units[unitIndex].name = newGroup.units[unitIndex].name
            end
        end
        if newGroup.clone or not unitData.name then
            newGroup.units[unitIndex].name = tostring(newGroup.name .. ' unit' .. unitIndex)
        end

        if not unitData.skill then
            newGroup.units[unitIndex].skill = 'Random' -- provide something here
        end

        if newCat == 'AIRPLANE' or newCat == 'HELICOPTER' then
            if newGroup.units[unitIndex].alt_type and newGroup.units[unitIndex].alt_type ~= 'BARO' or not newGroup.units[unitIndex].alt_type then
                newGroup.units[unitIndex].alt_type = 'RADIO'
            end
            if not unitData.speed then
                if newCat == 'AIRPLANE' then
                    newGroup.units[unitIndex].speed = 150
                elseif newCat == 'HELICOPTER' then
                    newGroup.units[unitIndex].speed = 60
                end
            end
            if not unitData.payload then
                newGroup.units[unitIndex].payload = getPayload(originalName)
            end
            if not unitData.alt then
                if newCat == 'AIRPLANE' then
                    newGroup.units[unitIndex].alt = 2000
                    newGroup.units[unitIndex].alt_type = 'RADIO'
                    newGroup.units[unitIndex].speed = 150
                elseif newCat == 'HELICOPTER' then
                    newGroup.units[unitIndex].alt = 500
                    newGroup.units[unitIndex].alt_type = 'RADIO'
                    newGroup.units[unitIndex].speed = 60
                end
            end
            
        elseif newCat == 'GROUND_UNIT' then
            if nil == unitData.playerCanDrive then
                unitData.playerCanDrive = true
            end
        
        end
    end
    if newGroup.route then
        if newGroup.route and not newGroup.route.points then
            if newGroup.route[1] then
                local copyRoute = deepCopy(newGroup.route)
                newGroup.route = {}
                newGroup.route.points = copyRoute
            end
        end
    else -- if aircraft and no route assigned. make a quick and stupid route so AI doesnt RTB immediately
        --if newCat == 'AIRPLANE' or newCat == 'HELICOPTER' then
            newGroup.route = {}
            newGroup.route.points = {}
            newGroup.route.points[1] = {}
        --end
    end
	newGroup.country = newCountry

    -- update and verify any self tasks
    if newGroup.route and newGroup.route.points then 
        --log:warn(newGroup.route.points)
        for i, pData in pairs(newGroup.route.points) do
            if pData.task and pData.task.params and pData.task.params.tasks and #pData.task.params.tasks > 0 then
                for tIndex, tData in pairs(pData.task.params.tasks) do
                    if tData.params and tData.params.action then  
                        if tData.params.action.id == "EPLRS" then
                            tData.params.action.params.groupId = newGroup.groupId
                        elseif tData.params.action.id == "ActivateBeacon" or tData.params.action.id == "ActivateICLS" then 
                            tData.params.action.params.unitId = newGroup.units[1].unitId
                        end 
                    end
                end
            end
        
        end
    end

	-- sanitize table
	newGroup.groupName = nil
	newGroup.clone = nil
	newGroup.category = nil
	newGroup.country = nil

	newGroup.tasks = {}

	for unitIndex, unitData in pairs(newGroup.units) do
		newGroup.units[unitIndex].unitName = nil
	end

    return coalition.addGroup(country.id[newCountry], Unit.Category[newCat], newGroup)

end

local function genSmokePoints(pos, dist, n)
    local points = {}
    local angle_step = 360 / n 

    for i = 0, n - 1 do
       
        local rad = (i * angle_step) * math.pi / 180
        local x = pos.x + dist * math.cos(rad)
        local z = pos.z + dist * math.sin(rad)
        table.insert(points, {x = x, y = pos.y-50, z = z})
    end

    return points
end
local function pcallGetCategory(obj) -- done to avoid DCS errors 
    local function effectiveCheck(obj)
        if obj then
           if obj.isExist and obj:isExist() then
                if obj:getPosition() then
                    local category = Object.getCategory(obj)
                    if category then
                        return category
                    else
                        if AIEN.config.AIEN_debugProcessDetail == true then
                            env.info(("AIEN pcallGetCategory, missing category"))
                        end    
                        return nil
                    end
                else
                    if AIEN.config.AIEN_debugProcessDetail == true then
                        env.info(("AIEN pcallGetCategory, missing pos"))
                    end    
                    return nil
                end
            else
                if AIEN.config.AIEN_debugProcessDetail == true then
                    env.info(("AIEN pcallGetCategory, isExist failed"))
                end    
                return nil 
            end
        else
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info(("AIEN pcallGetCategory, missing obj"))
            end    
            return nil 
        end
    end
    local noError, errorOrResult = pcall(effectiveCheck, obj)
    if noError then
        return errorOrResult
    else
        env.info(string.format("AIEN pcallGetCategory, error returned when calling the function: %s", errorOrResult or ""))
    end
end

-- desanitized functions (if available), for logging, table printing and debug purposes

-- You should never run DCS desanitized unless specifically knowing the risks. However, if you already do that, for debug purposes AIEN will take advantages of the available io and lfs
-- to print out tables of the databases created in it.

if AIEN_io and AIEN_lfs then
	env.info(("AIEN loading desanitized additional function"))

    function IntegratedbasicSerialize(s)
        if s == nil then
            return "\"\""
        else
            if ((type(s) == 'number') or (type(s) == 'boolean') or (type(s) == 'function') or (type(s) == 'table') or (type(s) == 'userdata') ) then
                return tostring(s)
            elseif type(s) == 'string' then
                return string.format('%q', s)
            end
        end
    end
    
    function Integratedserialize(name, value, level)
        -----Based on ED's serialize_simple2
        local basicSerialize = function (o)
            if type(o) == "number" then
            return tostring(o)
            elseif type(o) == "boolean" then
            return tostring(o)
            else -- assume it is a string
            return IntegratedbasicSerialize(o)
            end
        end
    
        local serialize_to_t = function (name, value, level)
        ----Based on ED's serialize_simple2
    
            local var_str_tbl = {}
            if level == nil then level = "" end
            if level ~= "" then level = level.."  " end
    
            table.insert(var_str_tbl, level .. name .. " = ")
    
            if type(value) == "number" or type(value) == "string" or type(value) == "boolean" then
            table.insert(var_str_tbl, basicSerialize(value) ..  ",\n")
            elseif type(value) == "table" then
                table.insert(var_str_tbl, "\n"..level.."{\n")
    
                for k,v in pairs(value) do -- serialize its fields
                local key
                if type(k) == "number" then
                    key = string.format("[%s]", k)
                else
                    key = string.format("[%q]", k)
                end
    
                table.insert(var_str_tbl, Integratedserialize(key, v, level.."  "))
    
                end
                if level == "" then
                table.insert(var_str_tbl, level.."} -- end of "..name.."\n")
    
                else
                table.insert(var_str_tbl, level.."}, -- end of "..name.."\n")
    
                end
            else
            print("Cannot serialize a "..type(value))
            end
            return var_str_tbl
        end
    
        local t_str = serialize_to_t(name, value, level)
    
        return table.concat(t_str)
    end
    
    function IntegratedserializeWithCycles(name, value, saved)
        local basicSerialize = function (o)
            if type(o) == "number" then
                return tostring(o)
            elseif type(o) == "boolean" then
                return tostring(o)
            else -- assume it is a string
                return IntegratedbasicSerialize(o)
            end
        end
    
        local t_str = {}
        saved = saved or {}       -- initial value
        if ((type(value) == 'string') or (type(value) == 'number') or (type(value) == 'table') or (type(value) == 'boolean')) then
            table.insert(t_str, name .. " = ")
            if type(value) == "number" or type(value) == "string" or type(value) == "boolean" then
                table.insert(t_str, basicSerialize(value) ..  "\n")
            else
    
                if saved[value] then    -- value already saved?
                    table.insert(t_str, saved[value] .. "\n")
                else
                    saved[value] = name   -- save name for next time
                    table.insert(t_str, "{}\n")
                    for k,v in pairs(value) do      -- save its fields
                        local fieldname = string.format("%s[%s]", name, basicSerialize(k))
                        table.insert(t_str, IntegratedserializeWithCycles(fieldname, v, saved))
                    end
                end
            end
            return table.concat(t_str)
        else
            return ""
        end
    end

	function tableShow(tbl, loc, indent, tableshow_tbls)
		tableshow_tbls = tableshow_tbls or {} --create table of tables
		loc = loc or ""
		indent = indent or ""
		if type(tbl) == 'table' then --function only works for tables!
			tableshow_tbls[tbl] = loc
			
			local tbl_str = {}

			tbl_str[#tbl_str + 1] = indent .. '{\n'
			
			for ind,val in pairs(tbl) do -- serialize its fields
				if type(ind) == "number" then
					tbl_str[#tbl_str + 1] = indent 
					tbl_str[#tbl_str + 1] = loc .. '['
					tbl_str[#tbl_str + 1] = tostring(ind)
					tbl_str[#tbl_str + 1] = '] = '
				else
					tbl_str[#tbl_str + 1] = indent 
					tbl_str[#tbl_str + 1] = loc .. '['
					tbl_str[#tbl_str + 1] = IntegratedbasicSerialize(ind)
					tbl_str[#tbl_str + 1] = '] = '
				end
						
				if ((type(val) == 'number') or (type(val) == 'boolean')) then
					tbl_str[#tbl_str + 1] = tostring(val)
					tbl_str[#tbl_str + 1] = ',\n'		
				elseif type(val) == 'string' then
					tbl_str[#tbl_str + 1] = IntegratedbasicSerialize(val)
					tbl_str[#tbl_str + 1] = ',\n'
				elseif type(val) == 'nil' then -- won't ever happen, right?
					tbl_str[#tbl_str + 1] = 'nil,\n'
				elseif type(val) == 'table' then
					if tableshow_tbls[val] then
						tbl_str[#tbl_str + 1] = tostring(val) .. ' already defined: ' .. tableshow_tbls[val] .. ',\n'
					else
						tableshow_tbls[val] = loc ..  '[' .. IntegratedbasicSerialize(ind) .. ']'
						tbl_str[#tbl_str + 1] = tostring(val) .. ' '
						tbl_str[#tbl_str + 1] = tableShow(val,  loc .. '[' .. IntegratedbasicSerialize(ind).. ']', indent .. '    ', tableshow_tbls)
						tbl_str[#tbl_str + 1] = ',\n'  
					end
				elseif type(val) == 'function' then
					if debug and debug.getinfo then
						local fcnname = tostring(val)
						local info = debug.getinfo(val, "S")
						if info.what == "C" then
							tbl_str[#tbl_str + 1] = string.format('%q', fcnname .. ', C function') .. ',\n'
						else 
							if (string.sub(info.source, 1, 2) == [[./]]) then
								tbl_str[#tbl_str + 1] = string.format('%q', fcnname .. ', defined in (' .. info.linedefined .. '-' .. info.lastlinedefined .. ')' .. info.source) ..',\n'
							else
								tbl_str[#tbl_str + 1] = string.format('%q', fcnname .. ', defined in (' .. info.linedefined .. '-' .. info.lastlinedefined .. ')') ..',\n'
							end
						end
						
					else
						tbl_str[#tbl_str + 1] = 'a function,\n'	
					end
				else
					tbl_str[#tbl_str + 1] = 'unable to serialize value type ' .. IntegratedbasicSerialize(type(val)) .. ' at index ' .. tostring(ind)
				end
			end
			
			tbl_str[#tbl_str + 1] = indent .. '}'
			return table.concat(tbl_str)
		end
	end

	function dumpTableAIEN(fname, tabledata, varInt)
		
        if AIEN_lfs and AIEN_io then
            local fdir = AIEN_lfs.writedir() .. [[Logs\]] .. fname
            local f = AIEN_io.open(fdir, 'w')
            local str = nil
            if varInt then
                if varInt == "basic" then
                    str = IntegratedbasicSerialize(tabledata)
                elseif varInt == "cycles" then
                    str = IntegratedserializeWithCycles(fname, tabledata)
                elseif varInt == "int" then
                    str = Integratedserialize(fname, tabledata)
                else
                    str = IntegratedserializeWithCycles(fname, tabledata)
                end
            else
                str = IntegratedserializeWithCycles(fname, tabledata)
            end
            
            if f then
                f:write(str)
                f:close()
            end
		end
	end		

	env.info(("AIEN desanitized additional function loaded"))
end

local function round(num, idp)
    local mult = 10^(idp or 0)
    return math.floor(num * mult + 0.5) / mult
end 

local function getReactionTime(avg_skill)
    if avg_skill then -- 
        local multiplier = 10/(avg_skill/10)/4
        local min = math.floor(rndMinRT_xper*multiplier)
        local max = math.floor(rndMacRT_xper*multiplier)
        return aie_random(min, max)
    else
        return aie_random(3, 15)
    end
end

-- AIEN_CURRENT_GROUP_UNITS_BEGIN
local function getGroupUnitsData(group)
    if group and group:isExist() == true then
        local units = group:getUnits()
        if units then
            return units, #units
        end
    end
    return nil, 0
end

function AIEN.isBlueSamReactionProtected(group)
    if not group or not group:isExist() or group:getCoalition() ~= coalition.side.BLUE then return false end
    local groupName = group:getName():lower()
    for _, tag in ipairs(AIEN.config.AIEN_blueSAM_static_tag) do
        if string.find(groupName, tag:lower(), 1, true) then
            return true
        end
    end
    return false
end

function AIEN.isBlueDelegationCandidate(group)
    if not group or not group:isExist() or group:getCoalition() ~= coalition.side.BLUE then return false end
    local groupName = group:getName():lower()
    for _, tag in ipairs(AIEN.config.AIEN_blueDelegation_tag) do
        if string.find(groupName, tag:lower(), 1, true) then
            return true
        end
    end
    return false
end

-- AIEN_DELEGATED_GROUND_ATTACKER_ELIGIBILITY_BEGIN
local function isDelegatedGroundAttackerEligible(groupCoalition, shooterCategory, shooterClass)
    if shooterCategory ~= 2 then return false end
    return groupCoalition == coalition.side.BLUE or shooterClass == "ARTY" or shooterClass == "MLRS"
end
-- AIEN_DELEGATED_GROUND_ATTACKER_ELIGIBILITY_END

local function hasGroupNameTag(groupName, tags)
    -- Syria's interception convoys have scripted waypoint actions.
    if (groupName == "GroundConvoy1" or groupName == "GroundConvoy2" or groupName == "GroundConvoy3")
        and tags == AIEN.config.AIEN_xcl_tag then return true end
    for _, tag in ipairs(tags) do
        if string.find(groupName, tag, 1, true) then return true end
    end
    return false
end

local function groupAllowedForAI(group, units, count, groupName)
    if group then
        if units == nil and count == nil then
            units, count = getGroupUnitsData(group)
        end
        count = count or (units and #units) or 0
        if units and count > 0 then
            return not hasGroupNameTag(groupName or group:getName(), AIEN.config.AIEN_xcl_tag)
        end
    end
    return true
end
-- AIEN_CURRENT_GROUP_UNITS_END

local function groupHasInfantryUnits(group)
    if group and group:isExist() == true then
        local units, count = getGroupUnitsData(group)
        if units and count > 0 then
            for _, uData in pairs(units) do
                if uData and uData:hasAttribute("Infantry") then
                    return true
                end
            end
        end
    end
    return false
end

local function isDismountedGroupName(groupName)
    if type(groupName) ~= "string" then
        return false
    end
    local lowerName = string.lower(groupName)
    return string.find(lowerName, "_dismounted_", 1, true) ~= nil
        or string.find(lowerName, "dismounted", 1, true) ~= nil
end

local mobileAaaAttackGroupNames = {
    ["Red SAM AAA"] = true,
    ["Red SAM AAA 2"] = true,
    ["Red SAM AAA 5"] = true,
    ["Red SAM AAA 6"] = true,
    ["Red SAM AAA 7"] = true,
    ["Red SAM AAA 8"] = true,
    ["Red SAM AAA 9"] = true,
    ["Red SAM AAA 10"] = true,
}

local function isMobileAaaAttackGroupName(groupName)
    if type(groupName) ~= "string" then
        return false
    end

    for baseName in pairs(mobileAaaAttackGroupNames) do
        if groupName == baseName or string.find(groupName, baseName .. " #", 1, true) == 1 then
            return true
        end
    end
    return false
end

local reactionRoamGroundPrefixes = {
    "Enemy ground forces",
    "Red Armour Group",
    "Red Armor Group",
    "Red Mech group",
    "Red Special",
    "Red Arty",
    "Red SAM SHORAD",
}

local reactionRoamNavalPrefixes = {
    "Grisha #",
    "Molniya #",
    "Moskva #",
    "Neustrashimy #",
    "Rezky #",
    "SpeedBoats #",
}

local function isReactionRoamNavalGroupName(groupName)
    if type(groupName) ~= "string" then
        return false
    end

    for _, prefix in ipairs(reactionRoamNavalPrefixes) do
        if groupName:find(prefix, 1, true) == 1 then
            return true
        end
    end
    return false
end

local function isReactionRoamEligibleGroupName(groupName)
    if type(groupName) ~= "string" or isReactionRoamNavalGroupName(groupName) then
        return false
    end

    local lowerName = string.lower(groupName)
    if lowerName:find("fixed", 1, true) or lowerName:find("(p)", 1, true) then
        return false
    end

    if isMobileAaaAttackGroupName(groupName) then
        return true
    end

    for _, prefix in ipairs(reactionRoamGroundPrefixes) do
        if groupName:find(prefix, 1, true) == 1 then
            return true
        end
    end
    return false
end

local function isReactionRoamAreaLocked(locks, origin, hitTime, maxSq)
    local cutoff = hitTime - AIEN.config.reactionRoamCooldown
    for point, started in pairs(locks) do
        if started ~= true and started <= cutoff then
            locks[point] = nil
        elseif (origin.x - point.x)^2 + (origin.z - point.z)^2 <= maxSq then
            return true
        end
    end
    return false
end

local function isZoneDelegationLocked(zoneName)
    if not zoneName then
        return false
    end
    local t = delegationZoneLocks[zoneName]
    if not t then
        return false
    end
    local timeout = AIEN.config.delegationZoneLockTimeout
    if timer.getTime() - t >= timeout then
        delegationZoneLocks[zoneName] = nil
        return false
    end
    return true
end

--###### GROUP AI QUERY FUNCTIONS ##################################################################

-- Below functions has been created to query ground groups for informations about them, most of them used in the key getSA functions that
-- try to built the "situational awareness" of a group. When done, each time the FSM cycle goes to that group,  it register bunch of info 
-- so that these would be fastly accessibile during reactions or decision making.


--## CAPABILITY CHECKS -- these exist to identify some key characteristics of the group.
-- revTODO the code below is not used; an error? -> Chromium: check this out -> nope will be used
local function group_hasAttribute(group, attribute) -- group tbl, attribute string (reference on DCS attributes)
    if group then
        local units, count = getGroupUnitsData(group)
                if units and count > 0 then
                        for _, uData in pairs(units) do
                                if uData:hasAttribute(attribute) then
                                        return true
				end
			end
			return false
		else
		    if AIEN.config.AIEN_debugProcessDetail == true then
				env.info(("AIEN group_hasAttribute, no units retrievable"))
			end	
			return false
		end
	else
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info(("AIEN group_hasAttribute, missing variable"))
        end	
		return false		
    end
end

-- revTODO the code below is not used; an error? -> Chromium: check this out -> nope will be used
local function group_hasSensors(group, sensor) -- group tbl, attribute string (reference on DCS attributes)
    if group then
        local units, count = getGroupUnitsData(group)
                if units and count > 0 then
		
			--[[
			Unit.SensorType = {
			  OPTIC     = 0,
			  RADAR     = 1,
			  IRST      = 2,
			  RWR       = 3
			}
			
			Unit.OpticType = {
			  TV     = 0, --TV-sensor
			  LLTV   = 1, --Low-level TV-sensor
			  IR     = 2  --Infra-Red optic sensor
			}		

			Unit.RadarType = {
			  AS    = 0, --air search radar
			  SS    = 1 --surface/land search radar
			}		
			--]]--			
		
			local optic, ir, radar, irst
			for _, uData in pairs(units) do
				if uData:hasSensors(0) then
					optic = true
				end
				if uData:hasSensors(0, 2) then
					ir = true
				end
				if uData:hasSensors(1) then
					radar = true
				end
				if uData:hasSensors(2) then
					irst =  true
				end
			end
			
			return optic, ir, radar, irst
		else
		    if AIEN.config.AIEN_debugProcessDetail == true then
				env.info((tostring(ModuleName) .. ", hasSensors no units retrievable"))
			end	
			return false
		end
	else
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info((tostring(ModuleName) .. ", hasSensors missing variable"))
        end	
		return false		
    end
end


--## INFORMATIVE CHECKS -- these are basic informative "get" functions
local function groupStatus(group, units)
    if units or (group and group:isExist() == true) then
		units = units or group:getUnits()
		local curLife 	= 0
		if units and #units > 0 then
			for _, uData in pairs(units) do
				if uData:isExist() then
					curLife = curLife + uData:getLife()
				end
			end
		end
		return curLife
    end
end

local function groupHasTargets(group, report, tblUnits)
	if tblUnits or (group and group:isExist() == true) then
		tblUnits = tblUnits or Group.getUnits(group)

		if table.getn(tblUnits) > 0 then
			local tbltargets = {}
			local controller = group:getController()
			local tblTargets = controller:getDetectedTargets()
			if tblTargets and table.getn(tblTargets) > 0 then
				if report and report == true then
					return true
				else
					for _, targetData in pairs(tblTargets) do
                        if targetData.object and targetData.object:isExist() == true then
						    tbltargets[targetData.object.id_] = targetData
                        end
					end
				end
			end
			
			if tbltargets and next(tbltargets) ~= nil then
				return true, tbltargets
			end
			
			return false
			
		else
			env.info(("AIEN.groupHasTargets: tblUnits has 0 units"))
			return false			
		end
	else
		env.info(("AIEN.groupHasTargets: group is nil"))
		return false	
	end	
end

function AIEN._isSmokeCapable(unit)
    return unit:hasAttribute("HeavyArmoredUnits") or unit:hasAttribute("IFV")
end

local function getGroupClass(group, units, collectSmokeUnits)

	if group and group:isExist() == true then     
		units = units or group:getUnits()
		local coa = group:getCoalition()
		local cls = "none"

		if units and coa then
            local clsCount = {}
            local smokeUnits

			for uId, unit in ipairs(units) do -- first unit define group class
                if collectSmokeUnits and AIEN._isSmokeCapable(unit) then
                    smokeUnits = smokeUnits or {}
                    smokeUnits[#smokeUnits + 1] = unit
                end
				if unit:hasAttribute("Ground Units") then
					if unit:hasAttribute("Tanks") then
						if clsCount["MBT"] then
                            clsCount["MBT"] = clsCount["MBT"] + 1
                        else
                            clsCount["MBT"] = 1
                        end
                        if uId == 1 then
                            cls = "MBT"
                        end
                    elseif unit:hasAttribute("ATGM") then
						if clsCount["ATGM"] then
                            clsCount["ATGM"] = clsCount["ATGM"] + 1
                        else
                            clsCount["ATGM"] = 1
                        end
                        if uId == 1 then
                            cls = "ATGM"
                        end                        						
					elseif unit:hasAttribute("Indirect fire") and not unit:hasAttribute("SS_missile") then
						if unit:hasAttribute("MLRS") then
                            if clsCount["MLRS"] then
                                clsCount["MLRS"] = clsCount["MLRS"] + 1
                            else
                                clsCount["MLRS"] = 1
                            end
                            if uId == 1 then
                                cls = "MLRS"
                            end   
                        elseif unit:hasAttribute("Artillery") then
                            if clsCount["ARTY"] then
                                clsCount["ARTY"] = clsCount["ARTY"] + 1
                            else
                                clsCount["ARTY"] = 1
                            end
                            if uId == 1 then
                                cls = "ARTY"
                            end   
                        end						
					elseif unit:hasAttribute("SS_missile") then
                        if clsCount["MISSILE"] then
                            clsCount["MISSILE"] = clsCount["MISSILE"] + 1
                        else
                            clsCount["MISSILE"] = 1
                        end
                        if uId == 1 then
                            cls = "MISSILE"
                        end    
					elseif unit:hasAttribute("MANPADS") then
                        if clsCount["MANPADS"] then
                            clsCount["MANPADS"] = clsCount["MANPADS"] + 1
                        else
                            clsCount["MANPADS"] = 1
                        end
                        if uId == 1 then
                            cls = "MANPADS"
                        end                          
					elseif unit:hasAttribute("Air Defence vehicles") then
                        if clsCount["SHORAD"] then
                            clsCount["SHORAD"] = clsCount["SHORAD"] + 1
                        else
                            clsCount["SHORAD"] = 1
                        end
                        if uId == 1 then
                            cls = "SHORAD"
                        end  						
                    elseif unit:hasAttribute("AAA") then    
                        if clsCount["AAA"] then
                            clsCount["AAA"] = clsCount["AAA"] + 1
                        else
                            clsCount["AAA"] = 1
                        end
                        if uId == 1 then
                            cls = "AAA"
                        end                         
                    elseif unit:hasAttribute("SAM SR") or unit:hasAttribute("SAM TR") then    
                        if clsCount["SAM"] then
                            clsCount["SAM"] = clsCount["SAM"] + 1
                        else
                            clsCount["SAM"] = 1
                        end
                        if uId == 1 then
                            cls = "SAM"
                        end
                    elseif unit:hasAttribute("SAM LL") then    
                        if clsCount["SAML"] then
                            clsCount["SAML"] = clsCount["SAML"] + 1
                        else
                            clsCount["SAML"] = 1
                        end
                        if uId == 1 then
                            cls = "SAML"
                        end
                    elseif unit:hasAttribute("SAM CC") then    
                        if clsCount["SAMC"] then
                            clsCount["SAMC"] = clsCount["SAMC"] + 1
                        else
                            clsCount["SAMC"] = 1
                        end
                        if uId == 1 then
                            cls = "SAMC"
                        end
                    elseif unit:hasAttribute("Armored vehicles") then
						if unit:hasAttribute("IFV") then
                            if clsCount["IFV"] then
                                clsCount["IFV"] = clsCount["IFV"] + 1
                            else
                                clsCount["IFV"] = 1
                            end
                            if uId == 1 then
                                cls = "IFV"
                            end   
                        elseif unit:hasAttribute("APC") then
                            if clsCount["APC"] then
                                clsCount["APC"] = clsCount["APC"] + 1
                            else
                                clsCount["APC"] = 1
                            end
                            if uId == 1 then
                                cls = "APC"
                            end   
                        end
					elseif unit:hasAttribute("Armed vehicles") then
                        if clsCount["RECCE"] then
                            clsCount["RECCE"] = clsCount["RECCE"] + 1
                        else
                            clsCount["RECCE"] = 1
                        end
                        if uId == 1 then
                            cls = "RECCE"
                        end   						
					elseif unit:hasAttribute("Unarmed vehicles") and unit:hasAttribute("Trucks") then
                        if clsCount["LOGI"] then
                            clsCount["LOGI"] = clsCount["LOGI"] + 1
                        else
                            clsCount["LOGI"] = 1
                        end
                        if uId == 1 then
                            cls = "LOGI"
                        end                            
                    elseif unit:hasAttribute("Infantry") then
                        if clsCount["INF"] then
                            clsCount["INF"] = clsCount["INF"] + 1
                        else
                            clsCount["INF"] = 1
                        end
                        if uId == 1 then
                            cls = "INF"
                        end 
                    else
                        if clsCount["UNKN"] then
                            clsCount["UNKN"] = clsCount["UNKN"] + 1
                        else
                            clsCount["UNKN"] = 1
                        end
                        if uId == 1 then
                            cls = "UNKN"
                        end                     
					end
                elseif unit:hasAttribute("Air") then
                    cls = "ARBN"
                elseif unit:hasAttribute("Ships") then
                    cls = "SHIP"
				end
			end

            local mClass = nil
            local mVal = 2
            for class, num in pairs(clsCount) do
                if num > mVal then
                    mClass = class
                    mVal = num
                end
            end
            if mClass then
                cls = mClass
            end
            
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info((tostring(ModuleName) .. ", getGroupClass, group " .. tostring(group:getName()) .. " class: " .. tostring(cls)))
            end
			return cls, smokeUnits

		else
			env.info((tostring(ModuleName) .. ", getGroupClass, missing units"))
			return false
		end
	else
		env.info((tostring(ModuleName) .. ", getGroupClass, missing group"))
		return false
	end
end

local getUnitClass
do
    local function descriptorHasAttribute(attributes, name)
        return attributes[name] == true
    end

    function getUnitClass(unit, knownCoalition, knownLive, knownAttributes)

        if unit and (knownLive or unit:isExist() == true) then
            local coa = knownCoalition or unit:getCoalition()
            local cls = "none"
            local attributeSource = unit
            local hasAttribute = unit.hasAttribute
            if knownAttributes and next(knownAttributes) then
                attributeSource = knownAttributes
                hasAttribute = descriptorHasAttribute
            end

            if coa then
                if hasAttribute(attributeSource, "Air") then
                    cls = "ARBN"
                elseif hasAttribute(attributeSource, "Ships") then
                    cls = "SHIP"
                elseif hasAttribute(attributeSource, "Ground Units") then
                    if hasAttribute(attributeSource, "Tanks") then
                        cls = "MBT"
                    elseif hasAttribute(attributeSource, "Indirect fire") and not hasAttribute(attributeSource, "SS_missile") then
                        if hasAttribute(attributeSource, "MLRS") then
                            cls = "MLRS"
                        elseif hasAttribute(attributeSource, "Artillery") then
                            cls = "ARTY"
                        end
                    elseif hasAttribute(attributeSource, "SS_missile") then
                        cls = "MISSILE"
                    elseif hasAttribute(attributeSource, "MANPADS") then
                        cls = "MANPADS"
                    elseif hasAttribute(attributeSource, "Air Defence vehicles") then
                        cls = "SHORAD"
                    elseif hasAttribute(attributeSource, "AAA") then
                        cls = "AAA"
                    elseif hasAttribute(attributeSource, "SAM SR") then
                        cls = "SAM"
                    elseif hasAttribute(attributeSource, "SAM TR") then
                        cls = "SAM"
                    elseif hasAttribute(attributeSource, "SAM LL") then
                        cls = "SAML"
                    elseif hasAttribute(attributeSource, "SAM CC") then
                        cls = "SAMC"
                    elseif hasAttribute(attributeSource, "ATGM") then
                        cls = "ATGM"
                    elseif hasAttribute(attributeSource, "Armored vehicles") then
                        if hasAttribute(attributeSource, "IFV") then
                            cls = "IFV"
                        elseif hasAttribute(attributeSource, "APC") then
                            cls = "APC"
                        end
                    elseif hasAttribute(attributeSource, "Armed vehicles") then
                        cls = "RECCE"
                    elseif hasAttribute(attributeSource, "Unarmed vehicles") and hasAttribute(attributeSource, "Trucks") then
                        cls = "LOGI"
                    elseif hasAttribute(attributeSource, "Infantry") then
                        cls = "INF"
                    else
                        cls = "UNKN"
                    end
                end

                return cls

            else
                env.info((tostring(ModuleName) .. ", getUnitClass, missing coa"))
                return false
            end
        else
            env.info((tostring(ModuleName) .. ", getUnitClass, missing unit"))
            return false
        end
    end
end

local missionVehicleGroupsById = nil
local missionGroupsWithRoutes = nil

-- AIEN_MISSION_GROUP_INDEX_BEGIN
local function buildMissionVehicleGroupIndexes(mission)
    local byId = {}
    local withRoutes = {}
    for _, coalitionData in pairs(mission.coalition) do
        if type(coalitionData) == "table" and coalitionData.country then
            for _, countryData in pairs(coalitionData.country) do
                for objectTypeName, objectTypeData in pairs(countryData) do
                    if objectTypeName == "vehicle" and type(objectTypeData) == "table" and type(objectTypeData.group) == "table" then
                        for _, groupData in pairs(objectTypeData.group) do
                            if groupData and groupData.groupId then
                                byId[groupData.groupId] = groupData
                            end
                            if groupData and groupData.name and groupData.route and groupData.route.points and #groupData.route.points > 1 then
                                withRoutes[groupData.name] = true
                            end
                        end
                    end
                end
            end
        end
    end
    return byId, withRoutes
end
-- AIEN_MISSION_GROUP_INDEX_END

local function getGroupSkillNum(g) -- important: this try to create an "average skill scoring number" that will be used a lot elsewhere, i.e. for defining reaction time or even the available reactions. AIEN does not handle well the "Random" skill value (cause DCS skill is not available in real time): for best purpose, you should define the skill value of your ground units in the ME.
    local id = g:getID()
    --env.info((tostring(ModuleName) .. ", getGroupSkillNum: skLevel " .. tostring(g:getName()) ))
    if not missionVehicleGroupsById then
        missionVehicleGroupsById, missionGroupsWithRoutes = buildMissionVehicleGroupIndexes(env.mission)
    end
    local missionGroup = missionVehicleGroupsById[id]
    local group = missionGroup
    if not group then
        -- MOOSE registers the configured template under the runtime name before the birth event.
        local registeredGroup = _DATABASE.Templates.Groups[g:getName()]
        if registeredGroup and (not registeredGroup.groupId or registeredGroup.groupId == id) then
            group = registeredGroup.Template
        end
    end
    if group then
        --env.info((tostring(ModuleName) .. ", getGroupSkillNum: skLevel " .. tostring(g:getName()).. " group found" ))
        local skLevel = 0
        local unitsCount = 0

        for _, unit in pairs(group["units"]) do
            local skTbl = skills[unit.skill]
            if skTbl then
                local val = skTbl.skillVal
                if unit.skill == "Random" then
                    val = aie_random(4,12)
                end
                skLevel = skLevel + val
                unitsCount = unitsCount + 1
                --env.info((tostring(ModuleName) .. ", getGroupSkillNum: skLevel " .. tostring(skLevel) .. ", unit num " .. tostring(unitsCount) ))
            end
        end

        if skLevel > 0 then
            local k =  math.floor((skLevel/unitsCount)*10)/10
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info((tostring(ModuleName) .. ", getGroupSkillNum: skLevel " .. tostring(k)))
            end
            return k
        elseif missionGroup then
            return 3
        end
    end
    --env.info((tostring(ModuleName) .. ", getGroupSkillNum: sklevel not retournable, going random"))
    return aie_random(2,5)
end

local function getRanges(group, units)
	if group and group:isExist() == true then
		units = units or group:getUnits()
        local maxDec = 0
        local maxThr = 0
        local minThr = nil
        for _, uData in pairs(units) do
            local t = uData:getTypeName()
            if t then
                local tData = tblThreatsRange[t]
                if tData then
                    if tData.detection and tData.detection > maxDec then
                        maxDec = tData.detection
                    end
                    if tData.threat and tData.threat > maxThr then
                        maxThr = tData.threat
                    end
                    if tData.threatmin and (not minThr or tData.threatmin < minThr) then
                        minThr = tData.threatmin
                    end
                end
            end
        end

        if maxDec == 0 then
            maxDec = nil
        end
        if maxThr == 0 then
            maxThr = nil
        end

        return maxDec, maxThr, minThr
		
	else
		if AIEN.config.AIEN_debugProcessDetail then
			env.info((tostring(ModuleName) .. ", getRanges failed, group variable is nil"))
		end
		
	end
end

local function getLeadPos(group, units)

	if units or (group and group:isExist() == true) then
		units = units or group:getUnits()

		local leader = units[1]
		local leaderExists = leader and Unit.isExist(leader)
		if leader then
			if not leaderExists then	-- SHOULD be good, but if there is a bug, this code future-proofs it then.
				local lowestInd = math.huge
				for ind, unit in pairs(units) do
					if Unit.isExist(unit) and ind < lowestInd then
						lowestInd = ind
						return unit:getPosition().p
					end
				end
			end
		end
		if leaderExists then
			return leader:getPosition().p
		end
	else
		if AIEN.config.AIEN_debugProcessDetail then
			env.info((tostring(ModuleName) .. ", getLeadPos failed, group variable is nil"))
		end
		
	end
end


local function getDangerClose(vec3, coa, range)
    if vec3 and type(vec3) == "table" and coa then
        if vec3.x and vec3.y and vec3.z then
            if not range or type(range) ~= "number" then
                if AIEN.config.AIEN_debugProcessDetail == true then
                    env.info((tostring(ModuleName) .. ", getDangerClose: range missing reverted to 500 m "))
                end
                range = 500
            end

            -- check targets
            local firePoint = vec3
            local friendly = nil
            local _volume = {
                id = world.VolumeType.SPHERE,
                params = {
                    point = firePoint,
                    radius = range,
                },
            }

            local _search = function(_obj)
                if _obj ~= nil and _obj:isExist() and _obj:getCoalition() == coa then
                    if _obj:hasAttribute("Air") then return true end
                    friendly = true
                    if AIEN.config.AIEN_debugProcessDetail == true then
                        env.info((tostring(ModuleName) .. ", getDangerClose: found friendly unit " .. tostring(_obj:getName())))
                    end
                    return false
                end
                return true
            end
            world.searchObjects(Object.Category.UNIT, _volume, _search)

            if friendly == true then
                return true
            end
            return false

        end
    end
end

-- AIEN_ARTILLERY_TARGET_ZONE_CACHE_BEGIN
local artilleryTargetZoneCache = {}

local function resetArtilleryTargetZoneCache()
    artilleryTargetZoneCache = {}
end

local function getArtilleryTargetZone(objectId, point)
    local cached = artilleryTargetZoneCache[objectId]
    if cached and cached.x == point.x and cached.y == point.y and cached.z == point.z then
        return cached.zone or nil
    end
    local zone = bc:getZoneOfPoint(point)
    artilleryTargetZoneCache[objectId] = {
        x = point.x,
        y = point.y,
        z = point.z,
        zone = zone or false,
    }
    return zone
end
-- AIEN_ARTILLERY_TARGET_ZONE_CACHE_END

-- AIEN_UNGUIDED_ARTILLERY_SELECTION_BEGIN
local function selectUnguidedArtilleryCandidate(candidates, coalitionId, maxSpeed)
    table.sort(candidates, function(a, b)
        if a.pri == b.pri then
            return a.order < b.order
        end
        return a.pri > b.pri
    end)

    local movingCandidate = nil
    for _, candidate in ipairs(candidates) do
        if candidate.pri > 0 and getDangerClose(candidate.pos, coalitionId) == false then
            local object = candidate.obj
            local isMoving = maxSpeed > 0 and object and object:isExist()
                and (vecmag(object:getVelocity()) or 0) > maxSpeed
            if not movingCandidate then
                if isMoving then
                    movingCandidate = candidate
                else
                    return candidate, nil, false
                end
            elseif not isMoving then
                return candidate, movingCandidate, false
            end
        end
    end
    return nil, movingCandidate, movingCandidate ~= nil
end
-- AIEN_UNGUIDED_ARTILLERY_SELECTION_END

local function groupInZone(group, knownPoint)
    local point = knownPoint or getLeadPos(group)
    local zone = nil
    
    if point then
    
        if env.mission and env.mission.triggers and env.mission.triggers.zones and #env.mission.triggers.zones > 0 then
            for _, zData in pairs(env.mission.triggers.zones) do
                if zData.name == AIEN.config.AIEN_zoneFilter then
                    zone = zData
                    zone.center = {x = zone.x, y = land.getHeight({x = zone.x, y = zone.y}), z = zone.y}
                end
            end
        end

        if not zone then
            return true
        else
            if zone.verticies then
                if pointInPolygon(point, zone.verticies) == true then
                    return true
                else
                    return false
                end
            elseif zone.radius then
                if getDist(point, zone.center) < zone.radius then
                    return true
                else
                    return false
                end
            end

        end
    end
end

local function getDensityValueAtPoint(vec3, coa, range) -- coa is optional, range is optional
    -- return "density" value for units strenght at a specific point or each coalition or the specified one.
    -- No intel required, mimic the fact that you should know that the enemies is there even if you don't have
    -- detailed informations about it. Also used for initiative to command decision making.

    -- check coa and accept both number and string
    local c = nil
    if coa and type(coa) ~= "number" then
        c = coa
    elseif coa and type(coa) == "string" then
        if string.lower(coa) == "blue" then
            c = 2
        elseif string.lower(coa) == "red" then
            c = 1
        elseif string.lower(coa) == "neutral" then
            c = 0
        end
    end

    -- check range
    local r = range or AIEN.config.densityRange

    -- calculate density
    local d_neu, d_red, d_blue, d_tot = 0, 0, 0, 0
    local p = vec3Check(vec3)
    if p then
        local _volume = {
            id = world.VolumeType.SPHERE,
            params = {
                point = p,
                radius = r,
            },
        }

        local _search = function(_obj)
            if _obj ~= nil and _obj:isExist() then

                if c then
                    if _obj:getCoalition() ~= c then
                        return true
                    end
                end

                if _obj.getLife and _obj.getPoint then
                    local l = _obj:getLife()
                    local pz = _obj:getPoint()
                    if l and l > 0 then
                        local d = getDist(p, pz)
                        local v = getCurveval(d, l, r, "sqr")

                        d_tot = d_tot + v
                        if not c then
                            local objCoal = _obj:getCoalition()
                            if objCoal == 1 then
                                d_red = d_red + v
                            elseif objCoal == 2 then
                                d_blue = d_blue + v
                            elseif objCoal == 0 then
                                d_neu = d_neu + v
                            end
                        end
                    end
                end
            end
            return true
        end

        world.searchObjects(Object.Category.UNIT, _volume, _search)

        if c then
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info((tostring(ModuleName) .. ", getDensityValueAtPoint: found " .. tostring(d_tot) .. " d_tot"))
            end
            return d_tot
        else
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info((tostring(ModuleName) .. ", getDensityValueAtPoint: found " .. tostring(d_red) .. " red, " .. tostring(d_blue) .. " blue, " .. tostring(d_neu) .. " neutral, " .. tostring(d_tot) .. " d_tot"))
            end

            local result = {}
            result[0] = d_neu
            result[1] = d_red
            result[2] = d_blue     
            result["tot"] = d_tot   
            return result

        end
    else
        env.info((tostring(ModuleName) .. ", getDensityValueAtPoint: vec3 is nil"))
    end    

end


--## AWARENESS CONSTRUCTION FOR FSM USE -- the core of the reaction decision making behaviour: this functions use the upper ones to try to built a virtual situational awareness, and also collect for faster access some key informations.

local function getSA(group, units, dbEntry) -- built a situational awareness check
	if units or (group and group:isExist() == true) then
        dbEntry = dbEntry or groundgroupsDb[group:getID()] or droneunitDb[group:getID()]
        if dbEntry then
            units = units or group:getUnits()
            local _now = timer.getTime()
            local sa = {}
            local _, targets = groupHasTargets(group, nil, units)
            sa.targets = targets
            if sa.targets and next(sa.targets) ~= nil then
                for tId,tData in pairs(sa.targets) do
                    local o = tData.object
                    if Object.getCategory(o) ~= Object.Category.UNIT then
                        sa.targets[tId] = nil
                    end
                end
            end

            sa.pos			            = getLeadPos(group, units)
            sa.coa                      = dbEntry.coa
            sa.det                      = dbEntry["detection"]
            sa.rng                      = dbEntry["threat"]
            sa.cls                      = dbEntry["class"]
            sa.mobileAaaAttackAllowed   = dbEntry.mobileAaaAttackAllowed == true
            if sa.pos and sa.coa then
                
                -- fix potential det and range issue
                if not sa.rng then
                    if sa.cls == "ARTY" then
                        sa.rng = 15000
                    elseif sa.cls == "MLRS" then
                        sa.rng = 30000
                    elseif sa.cls == "ATGM" then
                        sa.rng = 4000
                    elseif sa.cls == "UAV" then
                        sa.rng = 8000
                    else
                        sa.rng = 2000
                    end
                end
                if not sa.det then
                    if sa.cls == "ARTY" then
                        sa.det = 2000
                    elseif sa.cls == "MLRS" then
                        sa.det = 2000
                    elseif sa.cls == "ATGM" then
                        sa.det = 4000
                    elseif sa.cls == "UAV" then
                        sa.det = 20000
                    else
                        sa.det = 2000
                    end
                end
                if sa.cls == "UAV" and AIEN.config.uavNightScan == true and sa.coa == 2 then
                    if (not sa.targets or next(sa.targets) == nil) and sa.pos then
                        local detRange = sa.det or 20000
                        if detRange and detRange > 0 then
                            local fallbackTargets = {}
                            local hasTargets = false
                            local searchVolume = {
                                id = world.VolumeType.SPHERE,
                                params = {
                                    point = sa.pos,
                                    radius = detRange,
                                },
                            }
                            local function searchTarget(_obj)
                                if _obj and Object.getCategory(_obj) == Object.Category.UNIT and _obj:isExist() then
                                    if _obj:getCoalition() ~= sa.coa and _obj:getCoalition() ~= 0 then
                                        if _obj:getCategory() == 2 then
                                            local pos = _obj:getPoint()
                                            if pos then
                                                local dist = getDist(sa.pos, pos)
                                                if dist and dist <= detRange then
                                                    fallbackTargets[_obj.id_] = {
                                                        object = _obj,
                                                        visible = true,
                                                        lastPos = pos,
                                                        lastTime = _now,
                                                        distance = dist,
                                                    }
                                                    hasTargets = true
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                            world.searchObjects(Object.Category.UNIT, searchVolume, searchTarget)
                            if hasTargets then
                                sa.targets = fallbackTargets
                            end
                        end
                    end
                end
                if sa.targets and next(sa.targets) ~= nil then
                    for _, tgtData in pairs(sa.targets) do
                        local tgt   = tgtData.object
                        local posTbl = tgt:getPosition()
                        local pos    = posTbl and posTbl.p
                        if pos then
                            local dd = getDist(sa.pos, pos)
                            local coa = tgt:getCoalition()
                            if (not sa.det or dd <= sa.det) then
                                local v = tgt:getVelocity()
                                local speed = (v and v.x and v.y and v.z) and vecmag(v) or 0
                                local t_id = tgt:getID()
                                local desc = tgt:getDesc()
                                local attributes = desc and desc.attributes or nil
                                local previous = intelDb[t_id]
                                local report = {obj = tgt,pos = pos,coa = coa,life = tgt:getLife(),record = _now,speed = speed,type = (tgt.type and tgt:getTypeName() or "unknown"),ucat = tgt:getCategory(),scat = nil,attr = attributes,cls = getUnitClass(tgt, coa, true, attributes),identifier = sa.cls}
                                if previous and previous.obj == tgt then
                                    report.targeted = previous.targeted
                                    report.targeted_by = previous.targeted_by
                                    report.artyGroupId = previous.artyGroupId
                                    report.artyTaskTime = previous.artyTaskTime
                                end
                                intelDb[t_id] = report
                            end
                        end
                    end
                end
                dbEntry.sa = sa
                return sa
            else
                return false
            end
        else
            if cfg.AIEN_debugProcessDetail then env.info((tostring(ModuleName) .. ", group not in db")) end
            return false
        end
	else
		if AIEN.config.AIEN_debugProcessDetail then env.info((tostring(ModuleName) .. ", group doesn't exist")) end
		return false
	end
end


--###### GROUP AI COMMAND FUNCTIONS ################################################################

-- Below functions has been created to give command to ground groups, from the most basic to the more advanced. 
-- These functions are the core of the things that will be done by your units.


--## BASIC STATE ACTION -- these are basic command for the group.
-- revTODO the code below is not used; an error? -> Chromium: check this out -> nope will be used
local function groupGoQuiet(group)
    if AIEN.isBlueSamReactionProtected(group) then return end
    if group and group:isExist() == true then	
        local gController = group:getController()
        gController:setOption(AI.Option.Ground.id.ALARM_STATE, 1) -- green -- Ground or GROUND?
        gController:setOption(AI.Option.Ground.id.ROE, 3) -- return fire -- Ground or GROUND?
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info(("AIEN.groupGoQuiet status quiet"))
        end			
    end
end

-- revTODO the code below is not used; an error? -> Chromium: check this out -> nope will be used
local function groupGoActive(group)
    if AIEN.isBlueSamReactionProtected(group) then return end
    if group and group:isExist() == true then
        local gController = group:getController()
        gController:setOption(AI.Option.Ground.id.ALARM_STATE, 2) -- red -- Ground or GROUND?
        gController:setOption(AI.Option.Ground.id.ROE, 3) -- return fire -- Ground or GROUND?
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info(("AIEN.groupGoActive status active and return fire"))
        end				
    end
end

local function groupGoShoot(group)
    if AIEN.isBlueSamReactionProtected(group) then return end
    if group and group:isExist() == true then		
        local gController = group:getController()
        gController:setOption(AI.Option.Ground.id.ALARM_STATE, 2) -- red -- Ground or GROUND?
        gController:setOption(AI.Option.Ground.id.ROE, 2) -- open fire -- Ground or GROUND?
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info(("AIEN.groupGoShoot status fire at will"))
        end			
    end
end

local function groupAllowDisperse(group)
    if group and group:isExist() == true then
        local gController = group:getController()
        if gController then
            gController:setOption(AI.Option.Ground.id.DISPERSE_ON_ATTACK, AIEN.config.disperseActionTime) -- Ground or GROUND?
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info(("AIEN.groupAllowDisperse will allow dispersal"))
            end
            return true
        else
            env.info(("AIEN.groupAllowDisperse, missing controller for: " .. tostring(group:getName())))
        end	
    else
        env.info(("AIEN.groupAllowDisperse, missing group"))        
    end
end

local function groupPreventDisperse(group)
    if group and group:isExist() == true then
        local gController = group:getController()
        if gController then
            gController:setOption(AI.Option.Ground.id.DISPERSE_ON_ATTACK, false) -- Ground or GROUND?
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info(("AIEN.groupPreventDisperse will prevent dispersal"))
            end		
        else
            env.info(("AIEN.groupPreventDisperse, missing controller for: " ..tostring(group:getName())))
        end
    else
        env.info(("AIEN.groupPreventDisperse, missing group"))    
    end
end

local groupSuppress
do
    local suppressionReleaseTimers = {}

    function groupSuppress(group, groupId, groupData) -- quite important: provide random "suppression" effect by enabling the ROE "hold fire" for a limited amount of time that will depend from group skill
        if AIEN.isBlueSamReactionProtected(group) then return end
        if group and group:isExist() == true then
            local c = group:getController()
            if c then
                local s = groupData and groupData.skill or getGroupSkillNum(group)
                local st = getReactionTime(s)*2

                c:setOption(AI.Option.Ground.id.ROE, 4)
                if AIEN.config.AIEN_debugProcessDetail == true then
                    env.info(("AIEN.groupSuppress group has been suppressed " .. tostring(group:getName()) ))
                end
                local previousTimer = suppressionReleaseTimers[groupId]
                if previousTimer then
                    timer.removeFunction(previousTimer)
                end
                local releaseTimer
                releaseTimer = timer.scheduleFunction(function()
                    if suppressionReleaseTimers[groupId] ~= releaseTimer then return end
                    suppressionReleaseTimers[groupId] = nil
                    if group:isExist() and (not groupData or groundgroupsDb[groupId] == groupData) then
                        c:setOption(AI.Option.Ground.id.ROE, 2)
                    end
                end, nil, timer.getTime() + st)
                suppressionReleaseTimers[groupId] = releaseTimer
            end
        end
    end
end

-- AIEN_ARTILLERY_TASK_CLEANUP_BEGIN
local fireMissionMarkers = {count = 0}
function fireMissionMarkers.clear(owner)
    local marks = owner.fireMarkers
    if not marks then return end
    owner.fireMarkers = nil
    fireMissionMarkers.count = fireMissionMarkers.count - 1
    if marks.timer then timer.removeFunction(marks.timer) end
    for i = 1, #marks do
        trigger.action.removeMark(marks[i])
    end
end

local function popArtilleryTask(group)
    if group and group:isExist() then
        local controller = group:getController()
        if controller then
            controller:popTask()
            return true
        end
    end
    return false
end

local function canRunScheduledArtilleryTask(gData, plannedTaskTime)
    return gData and (gData.tasked ~= true or gData.taskTime == plannedTaskTime)
end

local function stopArtilleryTaskForDeadTarget(unitId)
    local targetData = intelDb[unitId]
    if not targetData then return false end

    local groupId = targetData.artyGroupId
    local taskTime = targetData.artyTaskTime
    targetData.artyGroupId = nil
    targetData.artyTaskTime = nil
    if not groupId or not taskTime then return false end

    local gData = groundgroupsDb[groupId]
    if not gData or gData.tasked ~= true or gData.taskTime ~= taskTime then
        return false
    end

    popArtilleryTask(gData.group)
    gData.tasked = false
    gData.taskTime = nil
    return true
end
-- AIEN_ARTILLERY_TASK_CLEANUP_END


-- AIEN_ARTILLERY_MOVING_MESSAGE_BATCH_BEGIN
local function queueAIENArtilleryMovingTargetMessage(gData)
    local coalitionId = gData.coa
    local groupName = tostring(gData.n)
    local batchKey = "moving:coal:" .. tostring(coalitionId)
    local batchWindow = AIEN.config.artyMovingMessageBatchWindow or 5

    AIEN._msgBatch = AIEN._msgBatch or {}
    local batch = AIEN._msgBatch[batchKey]
    local newBatch = false
    if not batch then
        batch = {coal=coalitionId, groupNames={}}
        AIEN._msgBatch[batchKey] = batch
        newBatch = true
    end

    batch.groupNames[groupName] = true

    if newBatch then
        timer.scheduleFunction(function()
            local ready = AIEN._msgBatch[batchKey]
            if not ready then return end

            local groupNames = {}
            for name in pairs(ready.groupNames) do
                groupNames[#groupNames + 1] = name
            end
            table.sort(groupNames)

            local txt = aienFormat("AIEN_ARTY_TARGET_MOVING", "C2, %s, we can't fire now, target is on the move.", table.concat(groupNames, ", "))
            multyTypeMessage({"text", txt, 10, nil, nil, nil, ready.coal})
            AIEN._msgBatch[batchKey] = nil
            return
        end, {}, timer.getTime() + batchWindow)
    end
end
-- AIEN_ARTILLERY_MOVING_MESSAGE_BATCH_END


--## MISSION ACTION -- these are more advanced command for groups
local function groupfireAtPoint(var)
    local group = var[1] -- groupTableCheck(var[1])
    if AIEN.config.AIEN_debugProcessDetail == true then
        env.info((tostring(ModuleName) .. ", groupfireAtPoint group check"))
    end	
    if group and group:isExist() then
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info((tostring(ModuleName) .. ", groupfireAtPoint group name: " .. tostring(group:getName())))
        end	
        local gController = group:getController()
        local vec3 = vec3Check(var[2])
        local qty = var[3]
        local desc = var[4]
        local radi = var[5]

        if gController and vec3 then
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info((tostring(ModuleName) .. ", groupfireAtPoint controller and vec3 identified"))
            end	
            local expd = true
            
            if not var[3] then
                expd = false
                qty = nil
            end

            if not radi then
                radi = 30
            end

            local _tgtVec2 =  { x = vec3.x  , y = vec3.z} 
            local _task = { 
                id = 'FireAtPoint', 
                params = { 
                point = _tgtVec2,
                radius = 70,
                expendQty = qty,
                expendQtyEnabled = expd,
                alt_type = 1,
                }
            } 

            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info((tostring(ModuleName) .. ", groupfireAtPoint variables set"))
            end	
            gController:pushTask(_task)
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info((tostring(ModuleName) .. ", groupfireAtPoint fire mission planned"))
            end
            
            -- message feedback
            if AIEN.config.message_feed == true then
                local zTgt = bc:getZoneOfPoint(vec3)
                local zoneName = zTgt and zTgt.zone or ""
                local coal = var.owner.coa
                local groupName = var.owner.n
                local unit = group:getUnit(1)
                local shooterType = unit and unit:getTypeName() or groupName
                local batchKey = "coal:" .. tostring(coal)
                local batchWindow = AIEN.config.artyMessageBatchWindow or 1.6

                AIEN._msgBatch = AIEN._msgBatch or {}
                local b = AIEN._msgBatch[batchKey]
                if not b then
                    b = {coal=coal, zones={}, hasUnknownZone=false, shooters={}, shooterGroups={}, targets={}, scheduled=false}
                    AIEN._msgBatch[batchKey] = b
                end

                if zoneName ~= "" then
                    b.zones[zoneName] = true
                else
                    b.hasUnknownZone = true
                end

                if not b.shooterGroups[groupName] then
                    b.shooterGroups[groupName] = true
                    b.shooters[shooterType] = (b.shooters[shooterType] or 0) + 1
                end

                local t = "Target"
                if desc and type(desc) == "string" then
                    t = string.match(desc, "^Target is%s+(.+)$") or desc
                end
                local tEntry = b.targets[t] or {count=0, rounds=0}
                tEntry.count = tEntry.count + 1
                if expd and qty and type(qty) == "number" then
                    tEntry.rounds = tEntry.rounds + qty
                end
                b.targets[t] = tEntry

                if b.scheduled == false then
                    b.scheduled = true
                    timer.scheduleFunction(function()
                        local bb = AIEN._msgBatch[batchKey]; if not bb then return end
                        local txt = aienText("AIEN_FIRE_REQUEST", "C2, Artillery, request fire mission, fire for Effect.")

                        local zoneList = {}
                        for name in pairs(bb.zones) do
                            zoneList[#zoneList + 1] = name
                        end
                        table.sort(zoneList)
                        if bb.hasUnknownZone == false then
                            if #zoneList == 1 then
                                txt = txt .. "\n" .. aienFormat("AIEN_ZONE", "Zone: %s", zoneList[1])
                            elseif #zoneList > 1 then
                                txt = txt .. "\n" .. aienFormat("AIEN_ZONES", "Zones: %s", table.concat(zoneList, ", "))
                            end
                        end

                        local shooterList = {}
                        for name, count in pairs(bb.shooters) do
                            shooterList[#shooterList + 1] = {name = name, count = count}
                        end
                        table.sort(shooterList, function(a,b) return a.name < b.name end)
                        if #shooterList > 0 then
                            local parts = {}
                            for _, it in ipairs(shooterList) do
                                parts[#parts + 1] = tostring(it.count) .. "x " .. tostring(it.name)
                            end
                            txt = txt .. "\n" .. aienFormat("AIEN_SHOOTERS", "Shooters: %s", table.concat(parts, ", "))
                        end

                        local targetList = {}
                        for name, data in pairs(bb.targets) do
                            targetList[#targetList + 1] = {name = name, count = data.count or 0, rounds = data.rounds or 0}
                        end
                        table.sort(targetList, function(a,b) return a.name < b.name end)
                        if #targetList > 0 then
                            local parts = {}
                            for _, it in ipairs(targetList) do
                                local seg = tostring(it.count) .. "x " .. tostring(it.name)
                                if it.rounds and it.rounds > 0 then
                                    seg = seg .. " (" .. aienFormat("AIEN_ROUNDS", "%s rounds", tostring(it.rounds)) .. ")"
                                end
                                parts[#parts + 1] = seg
                            end
                            txt = txt .. "\n" .. aienFormat("AIEN_TARGETS", "Targets: %s", table.concat(parts, ", "))
                        end

                        txt = txt .. "\n" .. aienText("AIEN_CLEARED_FIRE", "Cleared for fire when ready")
                        local vars = {"text", txt, 20, nil, nil, nil, bb.coal}
                        multyTypeMessage(vars)
                        AIEN._msgBatch[batchKey] = nil
                        return
                    end, {}, timer.getTime() + batchWindow)
                end
            end

            -- One set of points per firing group. A guided salvo shares one expiry.
            local owner, marks = var.owner, var.marks
            if owner and not marks and owner.fireMarkers then fireMissionMarkers.clear(owner) end
            if AIEN.config.mark_on_f10_map == true then
                if not marks then
                    marks = {}
                    owner.fireMarkers = marks
                    fireMissionMarkers.count = fireMissionMarkers.count + 1
                    marks.timer = timer.scheduleFunction(function(expired)
                        if owner.fireMarkers ~= expired then return end
                        expired.timer = nil
                        fireMissionMarkers.clear(owner)
                    end, marks, owner.taskTime + 600)
                end
                local txt = owner.n .. "\n" .. aienText("AIEN_FIRE_MISSION", "Fire mission")
                local markId = UTILS.GetMarkID()
                trigger.action.markToCoalition(markId, txt, vec3, owner.coa, false, false)
                marks[#marks+1] = markId
                return marks
            end
        else
            env.info((tostring(ModuleName) .. ", groupfireAtPoint, missing controller or for: " .. tostring(group:getName())))
        end	
    else
        env.info((tostring(ModuleName) .. ", groupfireAtPoint, missing group"))        
    end
end


--## ROUTE AND PATHFINDING

local function checkValidTerrainSurface(vec3, knownSurface)
    if vec3 then
        if type(vec3) == 'table' then -- assuming name
            if vec3.x and vec3.y and vec3.z then
                local l = knownSurface or land.getSurfaceType({x = vec3.x, y = vec3.z})
                if l then
                    if l == 1 or l == 4 or l == 5 then
                        
                        -- check slope
                        local slope = getTerrainSlopeAtPoint(vec3, 20, knownSurface and vec3.y)
                        if slope and slope < AIEN.config.maxSlope then
                            return true, l
                        else
                            env.info((tostring(ModuleName) .. ", checkValidDestination: terrain slope more than max!"))
                            return false, l
                        end            

                    else
                        return false, l
                    end
                else
                    env.info((tostring(ModuleName) .. ", checkValidDestination: l not identified!"))
                    return false
                end
            else
                env.info((tostring(ModuleName) .. ", checkValidDestination: wrong vector format"))
                return false
            end
        else
            env.info((tostring(ModuleName) .. ", checkValidDestination: wrong variable"))
            return false
        end
    else
        env.info((tostring(ModuleName) .. ", checkValidDestination: missing variable"))
        return false
    end
end

local function getMEroute(group)
    -- Reaction callers only read the final waypoint. Share the indexed route.
    local entry = missionVehicleGroupsById[group:getID()]
    return entry and entry.route and entry.route.points
end

local function groupRoadOnly(group)
    if group and group:isExist() == true  then
        local units = group:getUnits()
        for _, uData in pairs(units) do
            if uData:hasAttribute("Trucks") or uData:hasAttribute("Cars") or uData:hasAttribute("Unarmed vehicles") then
                if AIEN.config.AIEN_debugProcessDetail then
                    env.info(("AIEN.groupRoadOnly found at least one road only unit!"))
                end
                return true
            end
        end
    end
    if AIEN.config.AIEN_debugProcessDetail then
        env.info(("AIEN.groupRoadOnly no road only unit found, or no group"))
    end
    
    return false
end

local function goRoute(group, path)
    if AIEN.isBlueSamReactionProtected(group) then return false end
    if group and path and group:isExist() == true then
        local misTask = {
            id = 'Mission',
            params = {
                route = {
                    points = path,
                },
            },
        }

        local groupCon = group:getController()
        if groupCon then
            groupCon:setTask(misTask)
            return true
        end
        return false
    end
end

local function moveToPoint(group, Vec3destination, destRadius, destInnerRadius, reqUseRoad, formation, haltContact, issuedByClient, clientCoa, groupSpeed,useZone,callTag,withdrawZone,knownZone,knownSurface) -- move the group to a point or, if the point is missing, to a random position at about 2 km
    if AIEN.isBlueSamReactionProtected(group) then return false end
    
    if Vec3destination then
        --env.info((tostring(ModuleName) .. ", moveToPoint Vec3destination x = " .. tostring(Vec3destination.x)))
        --env.info((tostring(ModuleName) .. ", moveToPoint Vec3destination y = " .. tostring(Vec3destination.y)))
        --env.info((tostring(ModuleName) .. ", moveToPoint Vec3destination z = " .. tostring(Vec3destination.z)))
        local vt, vv = checkValidTerrainSurface(Vec3destination, knownSurface)
        if vt == false then
            if withdrawZone then return false end
            local newX, newZ = land.getClosestPointOnRoads('roads', Vec3destination.x, Vec3destination.z)
            local newY = land.getHeight({x = newX, y = newZ})
            Vec3destination = {x = newX, y = newY, z = newZ}
            knownZone = nil
            knownSurface = nil
            env.info((tostring(ModuleName) .. ", moveToPoint Vec3destination corrected for land, was type " .. tostring(vv)))
        else
            env.info((tostring(ModuleName) .. ", moveToPoint Vec3destination is identified as land, type " .. tostring(vv)))
        end
    end
    
    if group and group:isExist() == true then

        local unit1 = group:getUnit(1)
        local curPoint = unit1 and Unit.isExist(unit1) and unit1:getPosition().p or getLeadPos(group)
        if curPoint then
            local point = Vec3destination --required
            local main, routes = knownZone, nil
            if bc.subZoneRoads and not issuedByClient and (withdrawZone or useZone == true) then
                main = withdrawZone or main or bc:getZoneOfPoint(point) or false
                if main then routes = bc.subZoneRoads[main.zone] end
            end
            local dist
            if routes == nil or AIEN.config.AIEN_debugProcessDetail then dist = getDist(point,curPoint) end

            if AIEN.config.AIEN_debugProcessDetail then
                env.info((tostring(ModuleName) .. ", moveToPoint callTag=" .. tostring(callTag) .. ", group=" .. tostring(group:getName()) .. ", issuedByClient=" .. tostring(issuedByClient) .. ", useZone=" .. tostring(useZone) .. ", reqUseRoad=" .. tostring(reqUseRoad) .. ", formation=" .. tostring(formation) .. ", destRadius=" .. tostring(destRadius) .. ", destInnerRadius=" .. tostring(destInnerRadius) .. ", groupSpeed=" .. tostring(groupSpeed) .. ", dist=" .. tostring(dist) .. ", dest=" .. tostring(point)))
            end
            
            -- start answer
            local msg = ""
            if clientCoa and issuedByClient then
                msg = msg .. tostring(tostring(group:getName()))
            end

            if clientCoa and issuedByClient then
                local latitude, longitude, elev = coord.LOtoLL(point)
                local LL_string = tostringLL(latitude, longitude, 0, true)
                msg = msg .. " move to " .. tostring(LL_string) .. "\n"
            end

            -- checking and define road routing requests
            local useRoads = false
            if issuedByClient == true then
                if not reqUseRoad or reqUseRoad == false then
                    if env.mission.weather.clouds.iprecptns > 0 then
                        useRoads= true
                        if clientCoa then
                            msg = msg .. "unable to move on open ground due to weather, will use road" .. "\n"
                        end                
                    elseif groupRoadOnly(group) == true then
                        useRoads= true
                        if clientCoa then
                            msg = msg .. "unable to move on open ground due to vehicle spec, will use roads" .. "\n"
                        end
                    elseif dist > 30000 then
                        useRoads = true
                        if clientCoa then
                            msg = msg .. "unable to move in open ground due to distance, will use road instead" .. "\n"
                        end
                    else
                        useRoads = false
                        if clientCoa then
                            msg = msg .. "will move on open ground" .. "\n"
                        end
                    end
                else
                    useRoads = true
                    if clientCoa then
                        msg = msg .. "using roads " .. "\n"
                    end
                    -- check if possible and the relative answer
                end
            elseif routes == nil then
                if not reqUseRoad or reqUseRoad == false then
                    if env.mission.weather.clouds.iprecptns > 0 then
                        useRoads= true            
                    elseif dist > 2000 or groupRoadOnly(group) == true then
                        useRoads = true
                    else
                        useRoads = false
                    end
                else
                    useRoads = true
                end                
            end        

            local rndCoord = nil
            if point == nil then
                point = getRandTerrainPointInCircle(group:getPosition().p, AIEN.config.rndFleeDistance*0.5, AIEN.config.rndFleeDistance*0.1)
                rndCoord = point
            end
        
            if point then	

                local radius = destRadius or 10
                local innerRadius = destInnerRadius or 1		
                
                -- define formation
                local form = formation or 'Offroad'
                if issuedByClient == true and clientCoa and formation then
                    if useRoads == false then
                        msg = msg .. "will deploin in " .. tostring(form) .. " formation " .. "\n"
                    else
                        msg = msg .. "when in open ground, will deploin in " .. tostring(form) .. " formation " .. "\n"
                    end
                end  

                -- define heading
                local heading = math.random()*2*math.pi
                if heading >= 2*math.pi then
                    heading = heading - 2*math.pi
                end

                -- define speed
                local speed = groupSpeed
                if not speed then
                    if useRoads == false then
                        speed = AIEN.config.outRoadSpeed
                    else
                        speed = AIEN.config.inRoadSpeed
                    end
                end

                if issuedByClient == true and clientCoa then
                    msg = msg .. "moving at " .. tostring(math.floor(speed/3.6*10)/10) .. " kmh \n"
                end                

                local path = {}
                local tripLong = routes == nil and radius > 1000 and not withdrawZone
                if tripLong and not main then main = bc:getZoneOfPoint(point) or false end
                local subz = nil
                if tripLong and main then
                    for _, cand in ipairs(ZONE_VALID_SUBZONES[main.zone] or {}) do
                        local cz = getCustomZoneCached(cand)
                        if cz and cz:isInside(point) then
                            subz = cand
                            break
                        end
                    end
                end
                useRoads = tripLong and (subz and SUBZONE_NEAR_ROAD[subz]
                    or isRoadClose(point, math.min(1000, radius * 1.5)))
                if not rndCoord then
                    if withdrawZone then
                        -- Stay close to the selected group instead of rolling a new subzone.
                        for _ = 1, 5 do
                            local candidate = getRandPointInCircle(point, radius, innerRadius)
                            if withdrawZone._cz:isInside({x = candidate.x, z = candidate.y}) then
                                local surface = land.getSurfaceType(candidate)
                                if surface == 1 or surface == 4 then
                                    rndCoord = candidate
                                    break
                                end
                            end
                        end
                    elseif useZone == true or (useZone == "outside" and not bc:getZoneOfPoint(curPoint)) then
                        env.info('UseZone is true')
                        rndCoord, subz = getRandTerrainPointInCircle(point, radius, innerRadius, nil, main)
                    elseif knownSurface and radius == 0 then
                        rndCoord = getRandPointInCircle(point, radius, innerRadius)
                    else
                        rndCoord = getRandTerrainPointInCircleOriginal(point, radius, innerRadius)
                        --env.info('AIEN.moveToPoint,:getRandTerrainPointInCircle: using zone for random point')
                    end
                end
                
                if rndCoord then

                    local offset = {}
                    local posStart = curPoint
                    if posStart then
                        local roadEntry, roadExit
                        if routes and (withdrawZone or subz) and main._cz:isInside(posStart) then
                            roadEntry, roadExit = bc:_localSubZoneRoad(main.zone, routes, posStart, rndCoord, subz)
                        elseif useRoads == true and not evaluateReactionRoadPath(posStart, rndCoord, nil, false) then
                            useRoads = false
                            if not groupSpeed then speed = AIEN.config.outRoadSpeed end
                        end
                        offset.x = round(math.sin(heading - (math.pi/2)) * 50 + rndCoord.x, 3)
                        offset.z = round(math.cos(heading + (math.pi/2)) * 50 + rndCoord.y, 3)
                        local offRoadOverride
                        if not groupSpeed and (callTag == "ac_withdraw" or callTag == "ac_coverBuildings" or callTag == "ac_coverADS") then
                            offRoadOverride = 12 -- 43.2 km/h on the outbound off-road legs only
                        end
                        local offRoadSpeed = offRoadOverride or speed
                        path[#path + 1] = buildWP(posStart, form, offRoadSpeed)

                        if roadEntry then
                            local roadSpeed = groupSpeed or AIEN.config.inRoadSpeed
                            path[#path + 1] = buildWP(roadEntry, 'on_road', roadSpeed)
                            path[#path + 1] = buildWP(roadExit, 'on_road', roadSpeed)
                        elseif useRoads == true and dist > radius * 1.3 then
                            path[#path + 1] = buildWP({x = posStart.x + 11, z = posStart.z + 11}, 'off_road', offRoadOverride or AIEN.config.outRoadSpeed)
                            path[#path + 1] = buildWP(posStart, 'on_road', speed)
                            path[#path + 1] = buildWP(offset, 'on_road', speed)
                        else
                            path[#path + 1] = buildWP({x = posStart.x + 25, z = posStart.z + 25}, form, offRoadSpeed)
                        end

                        path[#path + 1] = buildWP(offset, form, offRoadSpeed)
                        path[#path + 1] = buildWP(rndCoord, form, offRoadSpeed)

                        local issued = goRoute(group, path)
                        if issuedByClient == true and clientCoa then
                            trigger.action.outTextForCoalition(clientCoa, msg, 30)
                            if AIEN.config.AIEN_debugProcessDetail then
                                env.info(("AIEN.moveToPoint msg " .. tostring(msg)))
                            end                        
                        end                     

                        return issued == true
                    end
                else
                    env.info((tostring(ModuleName) .. ", moveToPoint failed, no valid coord available"))
                end
            else
                env.info((tostring(ModuleName) .. ", moveToPoint failed, no valid destination available"))
            end
        else
            env.info((tostring(ModuleName) .. ", moveToPoint failed, unit1 not available"))
        end
    end
    return false
end

function AIEN.isGroupReacting(groupId)
    if underAttack[groupId] then return true end
    local data = groundgroupsDb[groupId]
    if not data then return false end
    if data.neighbourReactionPending then return true end
    local started = data.neighbourReactionAt
    return started ~= nil and timer.getTime() - started < AIEN.config.reactionRoamGroupCooldown
end

-- Delegation-only groups can request help. Only the listed mobile AAA may react themselves.
function AIEN._isReactionRestricted(data)
    return data.excluded or (data.delegationOnly and not data.mobileAaaAttackAllowed)
end

function AIEN.ReactToSmoke(zoneObj, groupName, chancePercent)
    local group = Group.getByName(groupName)
    if AIEN.config.reactions ~= true or not group or not group:isExist() or group:getSize() < 1 then return false end
    if AIEN.isBlueSamReactionProtected(group) then return false end

    local groupId = group:getID()
    local groupData = groundgroupsDb[groupId]
    if not groupData or AIEN._isReactionRestricted(groupData) or groupData.tasked == true or underAttack[groupId] then return false end

    local lead = group:getUnit(1)
    local velocity = lead:getVelocity() or { x = 0, y = 0, z = 0 }
    if math.sqrt(velocity.x * velocity.x + velocity.y * velocity.y + velocity.z * velocity.z) >= 1 then return false end

    local chance = math.max(0, math.min(100, tonumber(chancePercent) or 20))
    if aie_random(1, 100) > chance then return false end

    local reactionStarted = timer.getTime()
    underAttack[groupId] = reactionStarted
    timer.scheduleFunction(function(args)
        if underAttack[args.groupId] == args.reactionStarted then
            underAttack[args.groupId] = nil
        end
        return nil
    end, {
        groupId = groupId,
        reactionStarted = reactionStarted,
    }, reactionStarted + AIEN.config.disperseActionTime)

    local delay = getReactionTime(groupData.skill)
    timer.scheduleFunction(function(args)
        local currentGroup = Group.getByName(args.groupName)
        if not currentGroup or not currentGroup:isExist() or currentGroup:getSize() < 1 then
            underAttack[args.groupId] = nil
            return nil
        end

        local currentData = groundgroupsDb[args.groupId]
        if not currentData or AIEN._isReactionRestricted(currentData) or currentData.tasked == true then
            underAttack[args.groupId] = nil
            return nil
        end

        local currentLead = currentGroup:getUnit(1)
        local currentVelocity = currentLead:getVelocity() or { x = 0, y = 0, z = 0 }
        if math.sqrt(currentVelocity.x * currentVelocity.x + currentVelocity.y * currentVelocity.y + currentVelocity.z * currentVelocity.z) >= 1 then
            underAttack[args.groupId] = nil
            return nil
        end

        local currentPos = currentLead:getPoint()
        local currentZone = bc:getZoneOfPoint(currentPos)
        if not currentZone or currentZone.zone ~= args.zoneName then
            underAttack[args.groupId] = nil
            return nil
        end

        local destination, destinationSurface
        for _ = 1, 10 do
            local candidate, surface = getRandTerrainPointInCircleOriginal(currentPos, 400, 150, true)
            local candidateZone = candidate and bc:getZoneOfPoint(candidate) or nil
            if candidateZone and candidateZone.zone == args.zoneName then
                destination, destinationSurface = candidate, surface
                break
            end
        end
        if not destination then
            underAttack[args.groupId] = nil
            return nil
        end

        if moveToPoint(currentGroup, destination, 0, 0, false, "Off Road", nil, nil, nil, AIEN.config.outRoadSpeed, nil, "smoke_reaction", nil, nil, destinationSurface) then
            currentData.reactionReturn = nil
        end
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info((tostring(ModuleName) .. ", smoke reaction moving group " .. tostring(args.groupName)))
        end
        return nil
    end, {
        groupId = groupId,
        groupName = groupName,
        zoneName = zoneObj.zone,
    }, timer.getTime() + delay)

    return true
end


--###### COUNTER BATTERY FIRE ######################################################################

local function counterBattery(hitPos, tgtPos, coa, attackerCategory, hitGroupName, attackerClass, threatTxt) -- this function emulates counter battery fire
    -- this function is not about simulating the counter battery fire process, which involves projectiles radar detection,
    -- balistic calculations and then defining a shooter position. Instead, for performance purposes, the process is "hinted" using the following method, and start only if the shooter is an "indirect fire" attributes units
    -- this way:
    -- * first, since we don't want to do calc, we took the shooter current position when the hit event occours, to use it later if allowed, called tgtPos   
    -- * second, same reason, we pre-check if a free arty is available in range for fire on shooter position.
    -- * if arty is ok, and given the hit position, we look for the presence of a suitable radar ("SAM SR", "SAM TR", "EWR" since DCS world doesn't have the right kind of unit) within 50km 
    -- * if it's there, since we don't want to do calc much, we simply apply some random math formula that depends on distance as a probabilty of trajectory calc IRL and, also, the accuracy
    -- * if the roll passes, schedule the fire mission in 60-120 seconds for helicopter hits or use counterBatteryPlanDelay +/-35%.
    if hitPos and tgtPos and coa then
        if type(hitPos) == "table" and type(tgtPos) == "table" then
            if hitPos.x and hitPos.z and tgtPos.x and tgtPos.z then

                local arty = nil
                local pickedOg = nil
                for _, og in pairs(groundgroupsDb) do
                    if og.coa == coa and og.tasked == false then
                        if og.class == "ARTY" or og.class == "MLRS" then --  or og.class == "MLRS" -- not considering MLRS as they're intended for more area or tactical fire
                            if not AIEN._isReactionRestricted(og) and og.group and og.group:isExist() == true and og.sa and og.sa.pos and og.threat then
                                local d = getDist(og.sa.pos, tgtPos)
                                if d < og.threat*0.9 then
                                    if AIEN.config.AIEN_debugProcessDetail == true then
                                        env.info((tostring(ModuleName) .. ", counterBattery artillery potentially available"))
                                    end
                                    arty = og.group
                                    pickedOg = og
                                    break
                                end
                            end
                        end
                    end
                end

                if arty then

                    -- check for near radar within 50 km, if there, return closer distance
                    local closestRange = AIEN.config.counterBatteryRadarRange
                    local _volume = {
                        id = world.VolumeType.SPHERE,
                        params = {
                            point = hitPos,
                            radius = AIEN.config.counterBatteryRadarRange,
                        },
                    }

                    local _search = function(_obj)
                        if _obj ~= nil and Object.getCategory(_obj) == 1 and _obj:isExist() and _obj:getCoalition() == coa then
                            if _obj:hasAttribute("SAM SR") or _obj:hasAttribute("SAM TR") or _obj:hasAttribute("EWR") then
                                local d = getDist(_obj:getPoint(), hitPos)
                                if d < closestRange then
                                    closestRange = d
                                end
                            end
                        end
                    end
                    world.searchObjects(Object.Category.UNIT, _volume, _search)

                    if closestRange < AIEN.config.counterBatteryRadarRange then
                        local ratio = math.min(closestRange / AIEN.config.counterBatteryRadarRange, 1)
                        local f = math.floor((1 - ratio^2) * 100)
                        local r = aie_random(1,100)
                        if f > r then
                            local a = math.floor( ((closestRange/AIEN.config.counterBatteryRadarRange)^1.5)*300)
                            local fpos = getRandTerrainPointInCircleOriginal(tgtPos, a, 1)
                            if fpos then
                                pickedOg.tasked = true
                                pickedOg.taskTime = timer.getTime()
                                pickedOg.firePoint = tgtPos
                                local counterBatteryTaskTime = pickedOg.taskTime
                                local t
                                if attackerCategory == 1 then
                                    t = aie_random(60, 120)
                                else
                                    t = aie_random(math.floor(AIEN.config.counterBatteryPlanDelay*0.65), math.floor(AIEN.config.counterBatteryPlanDelay*1.35))
                                end
                                
                                if AIEN.config.message_feed == true then
                                    local txt = aienFormat("AIEN_ZONE_UNDER_ATTACK_BY", "C2, %s is under attack by %s %s",
                                        hitGroupName, threatTxt or aienThreatLabel(attackerClass, attackerCategory),
                                        aienText("AIEN_COUNTER_BATTERY_EVALUATING", "Trying to evaluate enemy position. Please wait"))
                                    multyTypeMessage({"text", txt, 20, nil, nil, nil, coa})
                                end

                                local func = function()
                                    if not canRunScheduledArtilleryTask(pickedOg, counterBatteryTaskTime) then return end
                                    pickedOg.tasked = true
                                    pickedOg.taskTime = timer.getTime()
                                    popArtilleryTask(arty)
                                    groupfireAtPoint({arty, fpos, 20, "Counter battery fire", owner=pickedOg})
                                end
                                timer.scheduleFunction(func, nil, timer.getTime() + t)
                                return true

                            else
                                if AIEN.config.AIEN_debugProcessDetail == true then
                                    env.info((tostring(ModuleName) .. ", counterBattery failed fpos calculation"))
                                end
                                return false
                            end

                        else
                            if AIEN.config.AIEN_debugProcessDetail == true then
                                env.info((tostring(ModuleName) .. ", counterBattery f=" .. tostring(f) .. ", r=" .. tostring(r) .. " failed"))
                            end
                            return false
                        end

                    end
                    return false

                else
                    if AIEN.config.AIEN_debugProcessDetail == true then
                        env.info((tostring(ModuleName) .. ", counterBattery artillery not available"))
                    end
                    return false
                end
            else
                if AIEN.config.AIEN_debugProcessDetail == true then
                    env.info((tostring(ModuleName) .. ", counterBattery variable x and z missing"))
                end
                return false
            end
        else
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info((tostring(ModuleName) .. ", counterBattery variables wrong format"))
            end
            return false
        end

    else
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info((tostring(ModuleName) .. ", ac_fireMissionOnShooter return false due to missing variable"))
        end
        return false
    end        

end




--###### DISMOUNT FUNCTIONS ########################################################################

-- This part of the code, basically modified from CTLD ones, handle the automatic troop dismount-remount behaviour.
-- Those functions are maybe the most "delicate" of the code, so think about them at least three times before touching ;)

local function createUnit(_x, _y, _angle, _n, _t)

    local id = aie_random(1,4) -- had to do this cause random is not defined once in game
    local sk = nil
    if id == 1 then
        sk = "Average"
    elseif id == 2 then
        sk = "Good"
    elseif id == 3 then
        sk = "High"
    elseif id == 4 then
        sk = "Excellent"
    end

    local _newUnit = {
        ["y"] = _y,
        ["type"] = _t,
        ["name"] = _n,
        ["heading"] = _angle,
        ["playerCanDrive"] = true,
        ["skill"] = sk,
        ["x"] = _x,
    }

    return _newUnit
end

-- One cached geometry pass per unloading vehicle, independent rolls per squad.
local function dismountDestination(zone, point, carrierId, carrierName)
    local main = zone._cz
    local friendlyPosition, friendlyDistance
    local squadPrefix = "AIEN_dismounted_" .. carrierId .. "_"
    for _, name in pairs(zone.built) do
        if name ~= carrierName and name:find(squadPrefix, 1, true) ~= 1 then
            local group = Group.getByName(name)
            if group and group:isExist() then
                local id = group:getID()
                local entry = groundgroupsDb[id]
                local pos = entry and entry.sa and entry.sa.pos
                if id ~= carrierId and pos and entry.n == name and entry.coa == zone.side then
                    local dx, dz = pos.x - point.x, pos.z - point.z
                    local distance = dx * dx + dz * dz
                    if (not friendlyDistance or distance < friendlyDistance) and main:isInside(pos) then
                        friendlyPosition, friendlyDistance = pos, distance
                    end
                end
            end
        end
    end

    local closest, bestDistance
    local inside = false
    for _, name in ipairs(CustomZone.getNumberedSubZones(zone.zone)) do
        local sub = getCustomZoneCached(name)
        if sub then
            if sub:isInside(point) then
                inside = true
                if friendlyPosition then break end
            elseif not friendlyPosition and name ~= main.warehouseSubZone and not (main.warehouseReservedSubZones and main.warehouseReservedSubZones[name])
                and not INVALID_SPAWN_SUB_ZONES[name] and main:isInside(sub.point) then
                local dx, dz = sub.point.x - point.x, sub.point.z - point.z
                local distance = dx * dx + dz * dz
                if not bestDistance or distance < bestDistance then
                    -- The numbered list includes water. Check each potential destination only once.
                    if sub._aienDismountLand == nil then
                        local surface = land.getSurfaceType({x = sub.point.x, y = sub.point.z})
                        sub._aienDismountLand = surface == 1 or surface == 4
                    end
                    if sub._aienDismountLand then
                        closest, bestDistance = sub.point, distance
                    end
                end
            end
        end
    end
    return friendlyPosition or closest, inside
end

local function getEnemyStrInrange(_side, _point, _searchDistance)

    local _enemySide = nil
    if _side == 1 then
        _enemySide = 2
    elseif _side == 2 then
        _enemySide = 1
    end

    local volS = {
    id = world.VolumeType.SPHERE,
    params = {
        point = _point,
        radius = _searchDistance
        }
    }
    
    local _count = 0
    local _search = function(_obj)
        pcall(function()
            if _obj then
                if _obj:getLife() > 0 and _obj:getCoalition() == _enemySide then
                    _count = _count + _obj:getLife()
                end
            end
        end)
        return true
    end
    world.searchObjects(Object.Category.UNIT, volS, _search)     

    return _count

end

local function getAliveGroup(_group)
    if _group and _group:isExist() == true then
        local units, count = getGroupUnitsData(_group)
        if units and count > 0 then
            return _group
        end
    end
    return nil
end

local function orderInfantryToMoveToPoint(_group, _destination)
    local start = getLeadPos(_group)
    if not start then return end
    local _path = {
        ground_buildWP(start, 'Off Road', AIEN.config.infantrySpeed),
        ground_buildWP(_destination, 'Off Road', AIEN.config.infantrySpeed),
    }

    local _mission = {
        id = 'Mission',
        params = {
            route = {
                points =_path
            },
        },
    }

    timer.scheduleFunction(function(_arg)
        local _grp = getAliveGroup(_arg[1])

        if _grp ~= nil then
            local _controller = _grp:getController();
            Controller.setOption(_controller, AI.Option.Ground.id.ALARM_STATE, AI.Option.Ground.val.ALARM_STATE.AUTO)
            Controller.setOption(_controller, AI.Option.Ground.id.ROE, AI.Option.Ground.val.ROE.OPEN_FIRE)
            _controller:setTask(_arg[2])
        end
    end
        , {_group, _mission}, timer.getTime() + 2)
end

local function defineTroopsNumber(unit)
    if unit and unit:isExist() then
        local num = 0
        for dId, dNum in pairs(dismountCarriers) do
            if unit:hasAttribute(dId) then
                if num < dNum then
                    num = dNum
                end
            end
        end
        if num and num > 0 then
            return num
        end
    end
    return 0
end

local function dismountParent(group)
    if not group or not group:isExist() then return end
    local groupId = group:getID()
    local parent = groundgroupsDb[groupId]
    if not parent or parent.excluded or parent.delegationOnly or parent.coa ~= coalition.side.RED
        or (parent.dismountedTeams or 0) >= 2 then return end
    return parent, groupId
end

local function deployTroops(unit, unitId, onboard, groupId, parent, manual)
    local count = parent.dismountedTeams or 0
    if not onboard or not unit:isExist() then
        return false
    end
    local _point = unit:getPoint()
    local zoneCom = bc:getZoneOfPoint(_point)
    if not zoneCom or zoneCom.side ~= coalition.side.RED then return false end

    if manual ~= true then
        local hitTime = underAttack[groupId]
        local allowed = parent.dismountAllowed
        if not hitTime or parent.dismountRollAt ~= hitTime then
            allowed = aie_random(1, 100) <= 50
            if hitTime then
                parent.dismountRollAt = hitTime
                parent.dismountAllowed = allowed
            end
        end
        if not allowed then return false end
    end

    local countryId = unit:getCountry()
    local function deploy(team, num)
        if team then
            local isMortar = false
            local _groupName = "AIEN_dismounted_" .. groupId .. "_" .. stupidIndex
            stupidIndex = stupidIndex + 1
            local _group = {
                ["visible"] = false,
                ["hidden"] = false,
                ["units"] = {},
                ["name"] = _groupName,
                ["task"] = {},
            }

            local _pos = _point
            for _i, _soldier in ipairs(team) do
                if contains(_soldier, "mortar") then
                    isMortar = true
                end            

                local _angle = math.pi * 2 * (_i - 1) / #team
                local _xOffset = math.cos(_angle) * 15 + num
                local _yOffset = math.sin(_angle) * 15 + num
                local _name = _groupName .. "_".. tostring(_i)

                _group.units[_i] = createUnit(_pos.x + _xOffset, _pos.z + _yOffset, _angle, _name, _soldier)
            end


            _group.category = Group.Category.GROUND;
            _group.country = countryId

            local spawned = dynAdd(_group)
            if spawned and spawned:isExist() then
                table.insert(zoneCom.built, _groupName)
                return spawned, isMortar
            end
        end
    end

    local deployed = false
    local index = 1
    local destination, inside
    while onboard[index] and count < 2 do
        local team = onboard[index]
        local spawned, stationary = deploy(team, count + 1)
        if spawned then
            table.remove(onboard, index)
            infcarrierDb[unitId] = infcarrierDb[unitId] + #team
            count = count + 1
            parent.dismountedTeams = count
            deployed = true
            if not stationary then
                if inside == nil then
                    destination, inside = dismountDestination(zoneCom, _point, groupId, parent.n)
                end
                if destination and (not inside or math.random(1, 2) == 1) then
                    orderInfantryToMoveToPoint(spawned, destination)
                end
            end
        else
            index = index + 1
        end
    end
    if #onboard == 0 then mountedDb[unitId] = nil end
    return deployed
end

local function extractTroops(unit)

    if unit and unit:isExist() then
        if unit:hasAttribute("IFV") or unit:hasAttribute("APC") or unit:hasAttribute("Trucks") then
            local people = infcarrierDb[unit:getID()]
            if not people then
                infcarrierDb[unit:getID()] = defineTroopsNumber(unit)
            end
            local uCoa = unit:getCoalition()
            if people and people > 0 then

                local foundAnything = true    
                local done = {}

                local function loadTeam()
                    
                    local mindistance = AIEN.config.infantryExtractDist

                    local volS = {
                    id = world.VolumeType.SPHERE,
                    params = {
                        point = unit:getPoint(),
                        radius = AIEN.config.infantryExtractDist
                        }
                    }

                    local nearestU = nil
                    local ifFound = function(foundItem, val)
                        if foundItem:getCoalition() == uCoa then
                            local fgId = foundItem:getGroup():getID()
                            if not done[fgId] then
                                if foundItem:hasAttribute("Infantry") then
                                    local posu = foundItem:getPoint()
                                    local dist = getDist(posu, unit:getPoint())
                                    if dist < mindistance then
                                        mindistance = dist
                                        nearestU = foundItem
                                    end
                                end
                            end
                        end
                    end
                    world.searchObjects(Object.Category.UNIT, volS, ifFound)

                    local typ = nil
                    local gtbl = nil
                    if nearestU then
                        local foundg = nearestU:getGroup()
                        if foundg then
                            if not done[foundg:getID()] then
                                local units = foundg:getUnits()
                                if units and #units > 0 then
                                    local tot = 0
                                    local inf = 0
                                    for _, u in pairs(units) do
                                        if u:hasAttribute("Infantry") then
                                            inf = inf + 1
                                            if not typ then
                                                typ = {}
                                            end
                                            typ[#typ+1] = u:getTypeName()
                                        end
                                        tot = tot + 1
                                    end

                                    if inf == tot and inf <= people then
                                        people = people - inf
                                        gtbl = foundg
                                    end
                                end    
                            end
                        end    
                    end

                    if typ and gtbl then
                        infcarrierDb[unit:getID()] = people
                        local loadedGroups = mountedDb[unit:getID()] or {}
                        loadedGroups[#loadedGroups+1] = typ
                        mountedDb[unit:getID()] = loadedGroups
                        if AIEN.config.AIEN_debugProcessDetail == true then
                            env.info(("AIEN.groupExtractTroop unit " .. tostring(unit:getName()) ..  ", extracted " .. tostring(gtbl:getName()) .. ", people: " .. tostring(people) ))
                        end	
                        done[gtbl:getID()] = true
                        gtbl:destroy()
                    else
                        if AIEN.config.AIEN_debugProcessDetail == true then
                            env.info(("AIEN.groupExtractTroop extraction found anything" ))
                        end	
                        foundAnything = false
                    end
                end

                while people >= 4 and foundAnything == true do
                    if AIEN.config.AIEN_debugProcessDetail == true then
                        env.info(("AIEN.groupExtractTroop unit " .. tostring(unit:getName()) ..  ", launching loadTeam, people " .. tostring(people) ))
                    end	
                    loadTeam()
                end

                if AIEN.config.AIEN_debugProcessDetail and AIEN_io and AIEN_lfs then
                    dumpTableAIEN("infcarrierDb.lua", infcarrierDb, "int")
                    dumpTableAIEN("mountedDb.lua", mountedDb, "int")
                end

            end
        end
    end

end

local function groupExtractTroop(group)

    if group and group:isExist() == true then
        local units, count = getGroupUnitsData(group)
        if units and count > 0 then
            for _, uData in pairs(units) do
                if mountedDb[uData:getID()] == nil then
                    if AIEN.config.AIEN_debugProcessDetail == true then
                        env.info(("AIEN.groupExtractTroop units extracting troops " .. tostring(uData:getName())))
                    end
                    extractTroops(uData)
                end
            end
        end
    end
    return nil
end

local function groupCarryInfantry(group) -- needed?
    if group and group:isExist() == true then
        local units, count = getGroupUnitsData(group)
        if units and count > 0 then
            local isCarrying = false
            for _, uData in pairs(units) do
                if mountedDb[uData:getID()] then
                    isCarrying = true
                    break
                end
            end
            return isCarrying
        end
    end
end

local function groupDeployTroop(group, manual)
    local parent, groupId = dismountParent(group)
    if not parent then return end
    local units = group:getUnits()
    if units and #units > 0 then
        for _, unit in ipairs(units) do
            local id = unit:getID()
            local onboard = mountedDb[id]
            if onboard then
                return deployTroops(unit, id, onboard, groupId, parent, manual)
            end
        end
    end
    return nil
end

-- ## externally access command, by script

function AIEN_groupDeploy(gName, noremount) -- Legacy argument retained. Foothold squads stay dismounted.
    if gName and type(gName) == "string" then
        local g = Group.getByName(gName)
        if g then
            groupDeployTroop(g, true)
        end
    end
end

function AIEN.seedArtillerySA()
    for _,g in pairs(groundgroupsDb or {}) do
        if (g.class=="ARTY" or g.class=="MLRS") and g.coa==2 and g.group and g.group:isExist() and not (g.sa and g.sa.pos) then
            local u=g.group:getUnit(1)
            if u then g.sa=g.sa or {}; g.sa.pos=u:getPoint() end
        end
    end
end


function AIEN.primeBlueArtySA()
    for _,g in pairs(groundgroupsDb or {}) do
        if g and g.coa == 2 and (g.class == "ARTY" or g.class == "MLRS") and g.group and g.group:isExist() then
            if not (g.sa and g.sa.pos) then
                local u = g.group:getUnit(1)
                if u then g.sa = g.sa or {}; g.sa.pos = u:getPoint() end
            end
            if g.tasked == nil then g.tasked = false end
        end
    end
end


function AIEN.JTAC9line_isActive(zoneName, side)
    local info = jtacZones and jtacZones[zoneName]
    if not info then return false end
    local gr = Group.getByName(info.drone)
    if not gr or not gr:isExist() then return false end
    if side and gr:getCoalition() ~= side then return false end
    if Utils.isGroupActive then return Utils.isGroupActive(gr) end
    return true
end

function AIEN.isScoutActiveForZone(zoneName, side)
    local z = CustomZone:getByName(zoneName); if not z then return false end
    for name,_ in pairs(AIEN.scoutGroups or {}) do
        local g = Group.getByName(name)
        if g and g:isExist() and g:getCoalition() == side then
            local u = g:getUnit(1)
            if u and z:isInside(u:getPoint()) then return true end
        end
    end
    return false
end


--###### MISSION REACTIONS #########################################################################

--[[ Reactions is probably the most important behaviour change you will notice using this scripts. Reactions are (currently) triggered only by an hit event on one of the group unit. 
    Obvioulsy optimizable, the code structure basically works this way:
    1. when the hit event happen, some info are gathered in the event function event_hit that will launch executeReactions
    2. the function executeReactions basically will "try" to execute each of the below actions, in a priority order defined in the event_hit
    3. before defining priorities, all these functions are "filtered" by group skills (less skilleg group won't have the most refined solutions) and prioritized by conditions and available informations
    4. the first function that return as a "success" is then executed, and the behaviour take place.

    Side note: suppression, dismount (of all or only manpads) effect are NOT dependand to the scoring model and will take place in parallel.
--]]--


local function ac_accelerate(group, ownPos, tgtPos, resume, sa, skill) -- self-explanatory
    if AIEN.isBlueSamReactionProtected(group) then return false end
    if AIEN.config.AIEN_debugProcessDetail then
        env.info((tostring(ModuleName) .. ", ac_accelerate launched"))
    end

    if group then
        local speed = getGroupSpeed(group)
        if not speed or speed < 1 then
            if AIEN.config.AIEN_debugProcessDetail then
                env.info((tostring(ModuleName) .. ", ac_accelerate skipped, lead vehicle stationary or unavailable"))
            end
            return false
        end

        local c = group:getController()
        if c then
            c:setSpeed(30, true) -- 30 m/s = 108 km/h
            return true
        else
            if AIEN.config.AIEN_debugProcessDetail then
                env.info((tostring(ModuleName) .. ", ac_accelerate controller not found"))
            end
            return false
        end
    end
    return false
end

local function ac_disperse(group, ownPos, tgtPos, resume, sa, skill, neighbourCurrent) -- basically simply allow for dispersion
    if AIEN.isBlueSamReactionProtected(group) then return false end
    -- group is the group subject of the action
    -- pos is, when needed, the reference position for the actions, or own position
    -- resume is a boolean. If true, after some time the group will resume it's previous condition, else no.
    -- sa is the SA table passed from the group DB, which hold some useful information for addressing the action 
    if AIEN.config.AIEN_debugProcessDetail then
        env.info((tostring(ModuleName) .. ", ac_disperse launched, move randomly"))
    end    
    
    if group then
        local dispersed = groupAllowDisperse(group)
        return not neighbourCurrent or dispersed == true
    else
        return false
    end
end

function AIEN._prepareMovementSmoke(owner)
    local candidates = owner and owner.smokeUnits
    if not candidates or math.random(100) > 50 then return end

    return function()
        for _, unit in ipairs(candidates) do
            if unit:isExist() and unit:getLife() > 0 then
                local position = unit:getPosition()
                for offset = -12, 12, 24 do
                    local x = position.p.x + position.x.x * offset
                    local z = position.p.z + position.x.z * offset
                    trigger.action.smoke({x = x, y = land.getHeight({x = x, y = z}), z = z}, 2)
                end
                return
            end
        end
    end
end

local function ac_panic(group, ownPos, tgtPos, resume, sa, skill, neighbourCurrent, _, owner, neighbourSchedule) -- this will make the group to run away randomly.. that mean sometimes even toward the enemy.
    if AIEN.isBlueSamReactionProtected(group) then return false end
    -- group is the group subject of the action
    -- pos is, when needed, the reference position for the actions, or own position
    -- resume is a boolean. If true, after some time the group will resume it's previous condition, else no.
    -- sa is the SA table passed from the group DB, which hold some useful information for addressing the action 
    if AIEN.config.AIEN_debugProcessDetail then
        env.info((tostring(ModuleName) .. ", ac_panic launched, move randomly"))
    end    
    


    if group and group:isExist() and ownPos then

        local deployed
        if AIEN.config.dismount == true then
            deployed = groupDeployTroop(group, false)
        end

        local smoke = AIEN._prepareMovementSmoke(owner)
        local funcSetParameters = function()
            if neighbourCurrent and not neighbourCurrent() then return end
            if group:isExist() then
                local c = group:getController()
                if c then
                    c:setSpeed(30, true) -- 30 m/s = 108 km/h
                end
            end
        end

        local funcDoAction = function()
            if neighbourCurrent and not neighbourCurrent() then return end
            if group:isExist() then
                local main = bc:getZoneOfPoint(ownPos)
                local np
                if main then
                    np = getRandTerrainPointInCircle(ownPos, 2000, 500, true, main)
                else
                    np = getRandTerrainPointInCircleOriginal(ownPos, 2000, 500, true)
                end
                if np and not np.z then
                    np = { x = np.x, y = land.getHeight({x = np.x, y = np.y}), z = np.y }
                end
                if np then
                    local directD   = ((ownPos.x - np.x)^2 + (ownPos.z - np.z)^2)^0.5
                    local useRd = false
                    if main and directD > 700 then
                        local subz
                        for _, cand in ipairs(ZONE_VALID_SUBZONES[main.zone] or {}) do
                            local cz = getCustomZoneCached(cand)
                            if cz and cz:isInside(ownPos) then subz = cand break end
                        end

                        local roadRadius = math.min(1000, directD * 0.8) * 1.5
                        if (subz and SUBZONE_NEAR_ROAD[subz]) or isRoadClose(ownPos, roadRadius) or isRoadClose(np, roadRadius) then
                            useRd = evaluateReactionRoadPath(ownPos, np, main, true)
                        end
                    end
                    local form      = useRd and "On Road" or "Off Road"

                    env.info('Panic function is calling moveToPoint')
                    if moveToPoint(group, np, 50, 5, nil, form, nil, nil, nil, nil, nil, "ac_panic") then
                        if smoke then smoke() end
                        timer.scheduleFunction(funcSetParameters, nil, timer.getTime() + 5)
                        if neighbourSchedule then return true end
                    end
                end
            end 
        end

        local delay = getReactionTime(skill)
        local when = timer.getTime() + delay
        if neighbourSchedule then
            neighbourSchedule(funcDoAction, nil, when, deployed == true)
        else
            timer.scheduleFunction(funcDoAction, nil, when)
        end

        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info((tostring(ModuleName) .. ", ac_panic group planned reaction"))
        end

        return true
    end
    return false
end

local function ac_dropSmoke(group, ownPos, tgtPos, resume, sa, skill, neighbourCurrent, _, owner, knownUnits, neighbourSchedule) -- basically spawn smokes around the vehicle and move it for 20-30 meters, trying to hide from enemies
    -- group is the group subject of the action
    -- pos is, when needed, the reference position for the actions, or own position
    -- resume is a boolean. If true, after some time the group will resume it's previous condition, else no.
    -- sa is the SA table passed from the group DB, which hold some useful information for addressing the action 
    if AIEN.config.AIEN_debugProcessDetail then
        env.info((tostring(ModuleName) .. ", ac_dropSmoke launched"))
    end    
    
    if group and group:isExist() and ownPos and sa then

        local smokeUnits = owner and owner.smokeUnits
        if not smokeUnits then return false end

        local numTot = knownUnits and #knownUnits or group:getSize()
        local numSmk = 0
        if #smokeUnits * 2 >= numTot then
            for _, unit in ipairs(smokeUnits) do
                if unit:isExist() and unit:getLife() > 0 then
                    numSmk = numSmk + 1
                    if numSmk * 2 >= numTot then break end
                end
            end
        end
        if numSmk == 0 or numSmk * 2 < numTot then
            if AIEN.config.AIEN_debugProcessDetail then
                env.info((tostring(ModuleName) .. ", ac_dropSmoke dropped cause less than 50% units can do that"))
            end
            return false
        end

        local schedule = neighbourSchedule or timer.scheduleFunction
        local funcDoAction = function()
            if neighbourCurrent and not neighbourCurrent() then return end
            if group:isExist() then

                if AIEN.config.smoke_source_num > 9 then
                    AIEN.config.smoke_source_num = 9
                elseif AIEN.config.smoke_source_num < 4 then
                    AIEN.config.smoke_source_num = 4
                end
                
                local smoked = false
                for _, unit in ipairs(smokeUnits) do
                    if unit:isExist() and unit:getLife() > 0 then
                        local points = genSmokePoints(unit:getPoint(), aie_random(15, 30), AIEN.config.smoke_source_num)
                        if points and #points > 0 then
                            if AIEN.config.AIEN_debugProcessDetail then
                                env.info((tostring(ModuleName) .. ", ac_dropSmoke points " .. tostring(#points)))
                            end
                            for _, pPos in pairs(points) do
                                local f = function()
                                    if neighbourCurrent and not neighbourCurrent() then return end
                                    trigger.action.smoke(pPos, 2)
                                    if neighbourSchedule then return true end
                                end
                                schedule(f, nil, timer.getTime() + aie_random(1, 5))
                            end
                            smoked = true
                        elseif AIEN.config.AIEN_debugProcessDetail then
                            env.info((tostring(ModuleName) .. ", ac_dropSmoke unable to define smoke points"))
                        end
                    end
                end

                if smoked == true then
                    local moved = moveToPoint(group, ownPos, 5, 14, nil, nil, nil, nil, nil, nil, nil, "ac_dropSmoke") -- 5,14
                    if AIEN.config.AIEN_debugProcessDetail == true then
                        env.info((tostring(ModuleName) .. ", ac_dropSmoke group planned reaction"))
                    end
                    if neighbourSchedule then return moved == true or "waitingForSmoke" end
                end
            end
        end

        local delay = getReactionTime(skill)
        schedule(funcDoAction, nil, timer.getTime() + delay)
        return true  
        
    else
        if AIEN.config.AIEN_debugProcessDetail then
            env.info((tostring(ModuleName) .. ", ac_dropSmoke missing variables"))
        end  
        return false
    end
end

local function ac_withdraw(group, ownPos, tgtPos, resume, sa, skill, neighbourCurrent, knownZone, owner, neighbourSchedule) -- this will make the group to run away to the nearest allied ground group
    if map == "Kola" then return false end    
    -- group is the group subject of the action
    -- pos is, when needed, the reference position for the actions, or own position
    -- resume is a boolean. If true, after some time the group will resume it's previous condition, else no.
    -- sa is the SA table passed from the group DB, which hold some useful information for addressing the action 
    if AIEN.config.AIEN_debugProcessDetail then
        env.info((tostring(ModuleName) .. ", ac_withdraw launched, withdraw"))
    end    
    
    if group and ownPos then
        
        local zoneCom = knownZone
        if zoneCom == nil then zoneCom = bc:getZoneOfPoint(ownPos) end
        local bestGroup, bestPosition
        local bestName= nil
        local maxDist = AIEN.config.withrawDist
        local startZone = zoneCom and zoneCom.zone
        if zoneCom then
            local side, name = group:getCoalition(), group:getName()
            for _, gName in pairs(zoneCom.built or {}) do
                local gObj = Group.getByName(gName)
                if gObj and gObj:isExist() then
                    local og = groundgroupsDb[gObj:getID()]
                    if og and og.sa and og.sa.pos
                       and og.coa == side and og.n == gName and gName ~= name
                       and zoneCom._cz:isInside(og.sa.pos) then

                        local d = getDist(og.sa.pos, ownPos)
                        if AIEN.config.AIEN_debugProcessDetail then
                            env.info(ModuleName .. ", ac_withdraw d " .. tostring(d))
                        end

                        if d and d < maxDist and d > 1000 then
                            bestGroup = gObj
                            bestPosition = og.sa.pos
                            bestName = og.n
                            maxDist  = d
                        end
                    end
                end
            end
        end


        if bestGroup then
            if AIEN.config.AIEN_debugProcessDetail then
            env.info(ModuleName .. ", ac_withdraw best group " .. tostring(bestName) .. " at " .. tostring(maxDist))
            end
            local groupId = group:getID()
            local savedPosition = {x = bestPosition.x, y = bestPosition.y, z = bestPosition.z}
            local withdrew = false
            local funcresumeRoute
            local smoke = AIEN._prepareMovementSmoke(owner)
            local funcDoAction = function()
                if neighbourCurrent and not neighbourCurrent() then return end
                if group:isExist() then
                    local pos = getLeadPos(bestGroup)
                    if not pos and groundgroupsDb[groupId] == owner and not owner.tasked
                        and (not funcresumeRoute or owner.reactionReturn == funcresumeRoute)
                        and zoneCom.active and not zoneCom.suspended and zoneCom.side == owner.coa then
                        pos = savedPosition
                    end
                    if pos and zoneCom._cz:isInside(pos) then
                        withdrew = moveToPoint(group, pos, 150, 40, nil, nil, nil, nil, nil, nil, nil, "ac_withdraw", zoneCom)
                        if withdrew and smoke then smoke() end
                        if neighbourSchedule then return withdrew end
                    end
                end
            end
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info((tostring(ModuleName) .. ", ac_withdraw group planned reaction"))
            end
            local delay = getReactionTime(skill)
            local schedule = neighbourSchedule or timer.scheduleFunction
            schedule(funcDoAction, nil, timer.getTime() + delay)

            if resume then
                -- check if there's a route to be followed once action end
                if group:isExist() then
                    local missionGroup = missionVehicleGroupsById[groupId]
                    local points = missionGroup and missionGroup.route and missionGroup.route.points
                    local destination = ownPos
                    if points and #points > 1 then
                        local last = points[#points]
                        local data = last.point or last
                        destination = { x = data.x, y = land.getHeight({x = data.x, y = data.y}), z = data.y }
                    end
                    funcresumeRoute = function()
                        -- The hit cooldown may expire before this return is due.
                        if owner.reactionReturn ~= funcresumeRoute then return end
                        owner.reactionReturn = nil
                        if not withdrew then return end
                        if neighbourCurrent then
                            if not neighbourCurrent() then return end
                        elseif groundgroupsDb[groupId] ~= owner or owner.tasked or owner.neighbourReactionAt then
                            return
                        end
                        if group:isExist() then
                            env.info('ac_withdraw is calling moveToPoint')
                            local dZone = bc:getZoneOfPoint(destination)
                            local useZone = startZone and dZone and startZone == dZone.zone
                            moveToPoint(group, destination, 200, 10, nil, nil, nil, nil, nil, nil, useZone, "ac_withdraw_resume", nil, dZone)
                        end
                    end
                    if AIEN.config.AIEN_debugProcessDetail == true then
                        env.info((tostring(ModuleName) .. ", ac_withdraw group planning coming back"))
                    end
                    owner.reactionReturn = funcresumeRoute
                    timer.scheduleFunction(funcresumeRoute, nil, timer.getTime() + aie_random(600, 900))
                end
            end

            return true
        else
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info((tostring(ModuleName) .. ", ac_withdraw return false due to missing widraw opportunities"))
            end
            return false
        end
    else
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info((tostring(ModuleName) .. ", ac_withdraw return false due to missing variable"))
        end
        return false
    end
end


local function ac_attack(group, ownPos, tgtPos, resume, sa, skill, returnToZone, zoneLockName, aggressorGroup, attackerCategory, neighbourCurrent, owner, neighbourSchedule) -- this will make the group to run toward the shooting enemy and open fire
    -- group is the group subject of the action
    -- pos is, when needed, the reference position for the actions, or own position
    -- resume is a boolean. If true, after some time the group will resume it's previous condition, else no.
    -- sa is the SA table passed from the group DB, which hold some useful information for addressing the action 
    if AIEN.config.AIEN_debugProcessDetail then
        env.info((tostring(ModuleName) .. ", ac_attack launched, move toward enemy"))
    end    
    
    if group and tgtPos then
        if sa and (sa.cls=="SAM" or sa.cls=="SHORAD"
                or (sa.cls=="AAA" and sa.mobileAaaAttackAllowed ~= true) or sa.cls=="ARTY"
                or sa.cls=="MLRS") then
        return false
        end

        local aggressorUnitIds = nil
        if aggressorGroup then
            if not resume or not aggressorGroup:isExist() then return false end

            aggressorUnitIds = {}
            for _, aggressorUnit in ipairs(aggressorGroup:getUnits() or {}) do
                if aggressorUnit and aggressorUnit:isExist() then
                    aggressorUnitIds[#aggressorUnitIds+1] = aggressorUnit:getID()
                end
            end
            if #aggressorUnitIds == 0 then return false end
        end

        -- check for enemies nearby
        local enemyForce = getEnemyStrInrange(group:getCoalition(), tgtPos, 8000)
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info((tostring(ModuleName) .. ", ac_attack enemyForce " .. tostring(enemyForce)))
        end

        if enemyForce and enemyForce > 20 then
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info((tostring(ModuleName) .. ", ac_attack enemy seems too strong for 1 group, abort action"))
            end
            return false
        end

        local delegatedAggressorId = nil
        local delegatedGroupId = nil
        local returnIssued = false
        local funcresumeRoute, returnDelegatedGroup
        if aggressorGroup then
            delegatedAggressorId = aggressorGroup:getID()
            delegatedGroupId = group:getID()
            returnDelegatedGroup = function()
                if funcresumeRoute then
                    funcresumeRoute()
                end
            end
            if not registerDelegatedAssault(delegatedAggressorId, aggressorUnitIds, delegatedGroupId, returnDelegatedGroup) then
                return false
            end
        end

        local funcDoAction = function()
            if neighbourCurrent and not neighbourCurrent() then return end
            if not returnIssued and group:isExist() then
                local speed = 10
                local deployed
                if AIEN.config.dismount == true and attackerCategory ~= 1 then
                    deployed = groupDeployTroop(group, false, tgtPos)
                    if deployed == true then
                        speed = 4
                    end
                end
                env.info('ac_attack is calling moveToPoint')
                local issued = moveToPoint(group, tgtPos, 300, 500, false, "cone", nil, nil, nil, speed, nil, "ac_attack")
                if issued == false and funcresumeRoute then funcresumeRoute(true) end
                if neighbourSchedule then return issued == true or deployed == true end
            end
        end
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info((tostring(ModuleName) .. ", ac_attack group planned reaction"))
        end
        local delay = getReactionTime(skill)
        local schedule = neighbourSchedule or timer.scheduleFunction
        schedule(funcDoAction, nil, timer.getTime() + delay)
        groupGoShoot(group)

        if resume then
            -- check if there's a route to be followed once action end
            local destination = nil
            if not returnToZone then
                -- when returning to zone, skip ME route and fall back to ownPos
                local points = getMEroute(group)
                if points and #points > 1 then
                    local last = #points
                    local data = points[last].point or points[last]
                    if data and type(data) == "table" then
                        destination = { x = data.x, y = land.getHeight({x = data.x, y = data.y}), z = data.y}
                    end
                end
            end
            if not destination then
                destination = ownPos
            end            
            local started = timer.getTime()
            funcresumeRoute = function(cancelled)
                if returnIssued then return end
                returnIssued = true
                if delegatedAggressorId then
                    unregisterDelegatedAssault(delegatedAggressorId, delegatedGroupId, returnDelegatedGroup)
                end
                if zoneLockName and delegationZoneLocks[zoneLockName] == started then
                    delegationZoneLocks[zoneLockName] = nil
                end
                if owner then
                    if owner.reactionReturn ~= funcresumeRoute then return end
                    owner.reactionReturn = nil
                    if owner.neighbourReactionAt and owner.neighbourReactionAt > started then return end
                    if owner.tasked and (not returnToZone or owner.taskTime ~= started) then return end
                end
                if cancelled or (neighbourCurrent and not neighbourCurrent()) then return end
                if group:isExist() and (not owner or groundgroupsDb[group:getID()] == owner) then
                    local useZone = nil
                    if returnToZone == true then
                        useZone = true
                    end
                    moveToPoint(group, destination, 200, 10, false, nil, nil, nil, nil, nil, useZone, "ac_attack_resume")
                end
            end
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info((tostring(ModuleName) .. ", ac_attack group planning coming back"))
            end
            if owner then owner.reactionReturn = funcresumeRoute end
            local function waitThenReturn()
                if returnIssued then return end
                if (owner and owner.reactionReturn ~= funcresumeRoute) or not group:isExist()
                    or (neighbourCurrent and not neighbourCurrent()) then
                    funcresumeRoute(true)
                    return
                end
                local p = getLeadPos(group)
                if p and getDist(p, tgtPos) < 300 then
                    timer.scheduleFunction(funcresumeRoute, nil, timer.getTime() + 120)
                    return
                end
                if timer.getTime() - started > 600 then
                    timer.scheduleFunction(funcresumeRoute, nil, timer.getTime() + 120)
                    return
                end
                return timer.getTime() + 5
            end
            timer.scheduleFunction(waitThenReturn, nil, timer.getTime() + 5)
        end

        return true

    else
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info((tostring(ModuleName) .. ", ac_attack return false due to missing variable"))
        end
        return false
    end
end

local function ac_coverBuildings(group, ownPos, tgtPos, resume, sa, skill, owner, knownZone)
    if map == "Kola" then return false end    
    if AIEN.config.AIEN_debugProcessDetail then
        env.info((tostring(ModuleName) .. ", ac_coverBuildings launched"))
    end    

    if group and ownPos and sa then
        local z1 = knownZone
        if z1 == nil then z1 = bc:getZoneOfPoint(ownPos) end
        if not z1 then
            if AIEN.config.AIEN_debugProcessDetail then
                env.info(ModuleName .. ", ac_coverBuildings: ownPos not in BC zone - abort")
            end
            return false
        end
        local cZone = getCustomZoneCached(z1.zone)
        if not cZone then
            if AIEN.config.AIEN_debugProcessDetail then
                env.info(ModuleName .. ", ac_coverBuildings: CustomZone not found - abort")
            end
            return false
        end

        local pN1 = ownPos
        local pN2 = ownPos
        local pN3 = ownPos
        local pN4 = ownPos
        local pos1, pos2, pos3, pos4
        local gCoa = group:getCoalition()
        local allBld = cZone:getZoneBuildings()

        if pN1 and pN2 and pN3 and pN4 then
            pos1 = {x = pN1.x, y = pN1.y, z = pN1.z + AIEN.config.proxyBuildingDistance}
            pos2 = {x = pN2.x, y = pN2.y, z = pN2.z - AIEN.config.proxyBuildingDistance}
            pos3 = {x = pN3.x + AIEN.config.proxyBuildingDistance, y = pN3.y, z = pN3.z}
            pos4 = {x = pN4.x - AIEN.config.proxyBuildingDistance, y = pN4.y, z = pN4.z}

            local function countBld(p)
                if not cZone:isInside(p) then return end
                local count = 0
                local tblPos = {}
                for _, bp in ipairs(allBld) do
                    if getDist(bp, p) < AIEN.config.proxyBuildingDistance then
                        count = count + 1
                        tblPos[#tblPos+1] = bp
                    end
                end
                if count < 4 then return end
                local enemies = false
                local _volume = {
                    id = world.VolumeType.SPHERE,
                    params = { point = p, radius = AIEN.config.proxyBuildingDistance }
                }
                world.searchObjects(Object.Category.UNIT, _volume, function(_obj)
                    if _obj and _obj:getCoalition() ~= gCoa then enemies = true end
                end)
                if enemies then return end
                return count, avgVec3(tblPos)
            end

            local _, p1 = countBld(pos1)
            local _, p2 = countBld(pos2)
            local _, p3 = countBld(pos3)
            local _, p4 = countBld(pos4)

            local function findNearestPoint(p0, ...)
                local points = {...}
                local nearestPoint = nil
                local minDist = nil
                for _, point in ipairs(points) do
                    if point then
                        local dist = getDist(p0, point)
                        if not minDist or dist < minDist then
                            minDist = dist
                            nearestPoint = point
                        end
                    end
                end
                return nearestPoint
            end

            local dest = findNearestPoint(ownPos, p1, p2, p3, p4)

            if dest then
                local moved
                local funcDoAction = function()
                    if group:isExist() then
                        moved = moveToPoint(group, dest, AIEN.config.repositionDistance, AIEN.config.repositionDistance*0.2,nil,nil,nil,nil,nil,nil,true, "ac_coverBuildings")
                    end
                end
                if AIEN.config.AIEN_debugProcessDetail then
                    env.info((tostring(ModuleName) .. ", ac_coverBuildings group planned reaction"))
                end
                local delay = getReactionTime(skill)
                timer.scheduleFunction(funcDoAction, nil, timer.getTime() + delay)    

                if resume then
                    local destination = nil
                    local points = getMEroute(group)
                    if points and #points > 1 then
                        local last = #points
                        local data = points[last].point or points[last]
                        if data and type(data) == "table" then
                            destination = { x = data.x, y = land.getHeight({x = data.x, y = data.y}), z = data.y}
                        end
                    end
                    if not destination then
                        destination = ownPos
                    end
                    if cZone:isInside(destination) then
                        local function funcresumeRoute()
                            if owner.reactionReturn ~= funcresumeRoute then return end
                            owner.reactionReturn = nil
                            if not moved or owner.tasked or owner.neighbourReactionAt then return end
                            if group:isExist() and groundgroupsDb[group:getID()] == owner then
                                env.info('ac_coverBuildings is calling moveToPoint ac_coverBuildings')
                                moveToPoint(group, destination, 200, 10,nil, nil, nil, nil, nil, nil, false, "ac_coverBuildings_resume")
                            end
                        end
                        owner.reactionReturn = funcresumeRoute
                        timer.scheduleFunction(funcresumeRoute, nil, timer.getTime() + aie_random(420, 900))
                    end
                end                    
                return true
            else
                return false
            end
        end
    end
    return false
end

local function ac_groundSupport(group, ownPos, tgtPos, resume, sa, skill, _, knownZone) -- this will make another ground group to come in support
    if map == "Kola" then return false end    
    -- group is the group subject of the action
    -- pos is, when needed, the reference position for the actions, or own position
    -- resume is a boolean. If true, after some time the group will resume it's previous condition, else no.
    -- sa is the SA table passed from the group DB, which hold some useful information for addressing the action 
    if AIEN.config.AIEN_debugProcessDetail then
        env.info((tostring(ModuleName) .. ", ac_groundSupport launched, move randomly"))
    end    
    
    if group and ownPos and sa then
        local bestVal = 0
        local bestTd  = 1000 
        local AllyGroup = nil
        local bestName = nil
        local z1 = knownZone
        if z1 == nil then z1 = bc:getZoneOfPoint(ownPos) end
        if not z1 or not z1.active or z1.suspended then return false end
        local builtList = z1.built                                   -- NEW
        if not builtList or not next(builtList) then                     -- NEW
            if AIEN.config.AIEN_debugProcessDetail then
                env.info(ModuleName .. ", ac_groundSupport: zone built list empty - letting other reactions decide")
            end
            return false
        end   
        local bestId, bestData, bestSlot
        local side, ownName, zoneSide = group:getCoalition(), group:getName(), z1.side
        local now = timer.getTime()
        local cooldownCutoff = now - AIEN.config.reactionRoamGroupCooldown
        local function available(data, id)
            return not data.excluded and not data.delegationOnly and not data.tasked and not underAttack[id]
                and (not data.neighbourReactionAt or data.neighbourReactionAt <= cooldownCutoff)
        end
        for slot, gName in pairs(builtList) do
            local gObj = gName ~= ownName and Group.getByName(gName)
            if gObj and gObj:isExist() and gObj:getCoalition() == side
               and not AIEN.isBlueSamReactionProtected(gObj) then

                local id = gObj:getID()
                local gData = groundgroupsDb[id]
                if gData and gData.n == gName and gData.sa and gData.sa.pos and not gData.neighbourReactionPending
                    and available(gData, id) and gData.class ~= "INF" and gData.class ~= "MANPADS"
                    and not isDismountedGroupName(gName) then
                    local cls   = gData.class
                    local score = supportGroundClasses[cls] or 0     -- weighting table
                    if score > bestVal then
                        bestVal  = score
                        bestTd   = gData.threat or bestTd
                        AllyGroup = gObj
                        bestName = gName
                        bestId, bestData, bestSlot = id, gData, slot
                    end
                end
            end
        end

        if AllyGroup and bestTd then 
            bestData.neighbourReactionPending = true
            local funcDoAction = function()
                bestData.neighbourReactionPending = nil
                if not z1.active or z1.suspended or z1.side ~= zoneSide or z1.built[bestSlot] ~= bestName then return end
                if groundgroupsDb[bestId] ~= bestData or not available(bestData, bestId) then return end
                if not AllyGroup:isExist() or AllyGroup:getName() ~= bestName or AllyGroup:getCoalition() ~= side then return end
                env.info('ac_groundSupport is calling moveToPoint')
                if moveToPoint(AllyGroup, ownPos, 150, 40, nil, nil, nil, nil, nil, nil, "outside", "ac_groundSupport", nil, z1) then
                    bestData.reactionReturn = nil
                end
            end
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info(ModuleName .. ", ac_groundSupport: calling support from " .. tostring(bestName)) -- NEW
            end
            local delay = getReactionTime(skill)
            timer.scheduleFunction(funcDoAction, nil, now + delay)
 
            return true
        else
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info((tostring(ModuleName) .. ", ac_groundSupport return false due to missing widraw opportunities"))
            end
            return false
        end
    else
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info((tostring(ModuleName) .. ", ac_groundSupport return false due to missing variable"))
        end
        return false
    end
end

local function ac_coverADS(group, ownPos, tgtPos, resume, sa, skill, neighbourCurrent, knownZone, neighbourSchedule) -- this will make the group to run into the effective range of an allied air defence group
    if map == "Kola" then return false end    
    -- group is the group subject of the action
    -- pos is, when needed, the reference position for the actions, or own position
    -- resume is a boolean. If true, after some time the group will resume it's previous condition, else no.
    -- sa is the SA table passed from the group DB, which hold some useful information for addressing the action 
    if AIEN.config.AIEN_debugProcessDetail then
        env.info((tostring(ModuleName) .. ", ac_coverADS launched"))
    end    
    
    if group and ownPos and sa then
        local bestPos = nil
        local bestVal = 0
        local bestTd  = 3000 
        local bestName = nil                                         -- NEW ➊
        local z1 = knownZone
        if z1 == nil then z1 = bc:getZoneOfPoint(ownPos) end
        if not z1 then
            if AIEN.config.AIEN_debugProcessDetail then
                env.info(ModuleName .. ", ac_coverADS: ownPos not in a BC zone - aborting")
            end
            return false
        end

        local builtList = z1.built                                   -- NEW 
        if not builtList or not next(builtList) then                     -- NEW
            if AIEN.config.AIEN_debugProcessDetail then
                env.info(ModuleName .. ", ac_coverADS: zone built list empty - letting other reactions decide")
            end
            return false
        end                                                          -- END NEW

        for _, gName in pairs(builtList) do                         -- CHG ➍
            local gObj = Group.getByName(gName)
            if gObj and gObj:isExist() and gObj:getCoalition() == group:getCoalition() and gObj:getName() ~= group:getName() then
                local gData = groundgroupsDb[gObj:getID()]
                if gData and gData.sa and gData.sa.pos then
                    local cls = gData.class
                    local score = supportCounterAirClasses[cls] or 0
                    if score > bestVal then
                        bestVal = score
                        bestPos = gData.sa.pos
                        bestTd  = gData.threat or bestTd
                        bestName = gObj:getName()                    -- NEW ➎
                    end
                end
            end
        end

        if bestPos and bestTd then 
            if getDist(ownPos, bestPos) < bestTd then
                return false
            end
            local funcDoAction = function()
                if neighbourCurrent and not neighbourCurrent() then return end
                if group:isExist() then
                    env.info('ac_coverADS is calling moveToPoint')
                    local destZone = bc:getZoneOfPoint(bestPos)
                    local useZone = not (destZone and z1 and destZone.zone == z1.zone) or nil
                    local moved = moveToPoint(group, bestPos, 100,30, nil, nil, nil, nil, nil, nil, useZone, "ac_coverADS")
                    if neighbourSchedule then return moved end
                end
            end
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info((tostring(ModuleName) .. ", ac_coverADS: moving to cover " .. tostring(bestName)))  -- NEW ➏
            end
            local delay = getReactionTime(skill)
            local schedule = neighbourSchedule or timer.scheduleFunction
            schedule(funcDoAction, nil, timer.getTime() + delay)

            if resume then
                local destination = nil
                local points = getMEroute(group)
                if points and #points > 1 then
                    local last = #points
                    local data = points[last].point or points[last]
                    if data and type(data) == "table" then
                        destination = { x = data.x, y = land.getHeight({x = data.x, y = data.y}), z = data.y}
                    end
                end
                if not destination then
                    destination = ownPos
                end            
                local funcresumeRoute = function()
                    if neighbourCurrent and not neighbourCurrent() then return end
                    if group:isExist() then
                        env.info('ac_coverADS is calling moveToPoint funcresumeRoute')
                        moveToPoint(group, destination, 200, 10, false, nil, nil, nil, nil, nil, false, "ac_coverADS_resume")
                    end
                end
                if AIEN.config.AIEN_debugProcessDetail == true then
                    env.info((tostring(ModuleName) .. ", ac_coverADS group planning coming back"))
                end
                timer.scheduleFunction(funcresumeRoute, nil, timer.getTime() + aie_random(900, 1200))     
            end
 
            return true
        else
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info((tostring(ModuleName) .. ", ac_coverADS return false due to missing widraw opportunities"))
            end
            return false
        end
    else
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info((tostring(ModuleName) .. ", ac_coverADS return false due to missing variable"))
        end
        return false
    end
end


local function ac_fireMissionOnShooter(group, ownPos, tgtPos, resume, sa, skill) -- this will make an allied artillery in range to fire at enemy shooter position
    -- group is the group subject of the action
    -- pos is, when needed, the reference position for the actions, or own position
    -- resume is a boolean. If true, after some time the group will resume it's previous condition, else no.
    -- sa is the SA table passed from the group DB, which hold some useful information for addressing the action 
    if AIEN.config.AIEN_debugProcessDetail then
        env.info((tostring(ModuleName) .. ", ac_fireMissionOnShooter launched, planning"))
    end    
    
    if tgtPos then
        for _, og in pairs(groundgroupsDb) do
            if og.coa and og.coa == group:getCoalition() and og.tasked == false then
                if og.class and og.class == "ARTY" then --  or og.class == "MLRS" -- not considering MLRS as they're intended for more area or tactical fire
                    if not AIEN._isReactionRestricted(og) and og.group and og.group:isExist() == true then
                        if og.sa and og.sa.pos and og.threat then
                            local d = getDist(og.sa.pos, tgtPos)
                            if d < og.threat*0.8 then
                                og.tasked = true
                                og.taskTime = timer.getTime()
                                og.firePoint = tgtPos
                                popArtilleryTask(og.group)
                                groupfireAtPoint({og.group, tgtPos, 20, "Immediate suppression", owner=og})
                                if AIEN.config.AIEN_debugProcessDetail == true then
                                    env.info((tostring(ModuleName) .. ", ac_fireMissionOnShooter return true, planning the fire mission"))
                                end

                                return true
                            end
                        end
                    end
                end
            end
        end
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info((tostring(ModuleName) .. ", ac_fireMissionOnShooter return false being unable to plan the fire mission"))
        end
        return false
    else
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info((tostring(ModuleName) .. ", ac_fireMissionOnShooter return false due to missing variable"))
        end
        return false
    end
end
-- summary tablem holds the "scoring model points" for each condition. This can be seen as a decision matrix for evaluate best reaction available.
-- used for fast-filtering actions availability based on group leader skill. 
-- It basically is an array, where the actions are listed in order of complexity. 
-- This way, the skill could be converted into a number, and that number will became the maximum index available.
-- The higher the skill, the higher the index, the higher the actions that could be evaluated
local reactionsDb = {
	[1] 	= { -- ac_accelerate
        ["name"] = "ac_accelerate",
        ["ac_function"] = ac_accelerate,
        ["message"] = "",
        ["resume"] = true,
        ["w_cat"] = { -- weapon category
            [0] = 1, -- shell
            [1] = 1, -- missile
            [2] = 0.8, -- rocket
            [3] = 1, -- bomb
        }, 				
        ["s_cat"] = { -- unit category
            [0] = 1, -- airplane
            [1] = 1, -- helicopter
            [2] = 2, -- ground unit
            [3] = 1, -- ship
            [4] = 0, -- structure
        }, 				
        ["s_indirect"] = { -- unit category
            [0] = 1, -- not an indirect fire unit
            [1] = 0, -- is an indirect fire unit
        }, 			
        ["s_close"] = { -- shooter is within wpn range
            [0] = 1, -- not so close
            [1] = 0, -- close
        }, 	     	      
        ["s_fireMis"] = { -- shooter position and speed
            [0] = 1.5, -- detailed shooter position not known
            [1] = 0, -- detailed shooter position known
        },     
        ["o_cls"] = { 
            ["MBT"] = 2,
            ["ATGM"] = 1,
            ["MLRS"] = 0,
            ["ARTY"] = 0,
            ["MISSILE"] = 0,
            ["MANPADS"] = 0,
            ["SHORAD"] = 3,
            ["AAA"] = 3,
            ["SAM"] = 1,
            ["SAML"]= 1,
            ["SAMC"]= 1,
            ["IFV"] = 0,
            ["APC"] = 0,
            ["RECCE"] = 0,
            ["LOGI"] = 0,
            ["INF"] = 0,
            ["UNKN"] = 0,
        },  
        ["s_cls"] = { 
            ["MBT"] = 0.2,
            ["ATGM"] = 0.4,
            ["MLRS"] = 2.1,
            ["ARTY"] = 1.5,
            ["MISSILE"] = 3.1,
            ["MANPADS"] = 2,
            ["SHORAD"] = 2.2,
            ["AAA"] = 2.8,
            ["SAM"] = 2.3,
            ["SAML"]= 1,
            ["SAMC"]= 1,
            ["IFV"] = 0.4,
            ["APC"] = 0.9,
            ["RECCE"] = 1.2,
            ["LOGI"] = 1.9,
            ["INF"] = 0.8,
            ["UNKN"] = 1,
            ["ARBN"] = 1.4,
        },         
    }, 
	[2] 	= { -- ac_panic
        ["name"] = "ac_panic",
        ["ac_function"] = ac_panic,
        ["message"] = "We're trying to escape fire!!",
        ["resume"] = true,
        ["w_cat"] = { -- weapon category
            [0] = 0.45, -- shell
            [1] = 1.5, -- missile
            [2] = 0.75, -- rocket
            [3] = 1.3, -- bomb
        }, 				
        ["s_cat"] = { -- unit category
            [0] = 1.2, -- airplane
            [1] = 1.2, -- helicopter
            [2] = 1, -- ground unit
            [3] = 1.5, -- ship
            [4] = 0, -- structure
        }, 				
        ["s_indirect"] = { -- unit category
            [0] = 0.5, -- not an indirect fire unit
            [1] = 0.5, -- is an indirect fire unit
        }, 			
        ["s_close"] = { -- shooter is within wpn range
            [0] = 0.8, -- not so close
            [1] = 0, -- close
        }, 	     	      
        ["s_fireMis"] = { -- shooter position and speed
            [0] = 1.2, -- detailed shooter position not known
            [1] = 0, -- detailed shooter position known
        },     
        ["o_cls"] = {
            ["MBT"] = 1.5,
            ["ATGM"] = 1.3,
            ["MLRS"] = 1,
            ["ARTY"] = 1,
            ["MISSILE"] = 2,
            ["MANPADS"] = 2,
            ["SHORAD"] = 0,
            ["AAA"] = 0,
            ["SAML"]= 0,
            ["SAMC"]= 0,
            ["SAM"] = 0,
            ["IFV"] = 0.7,
            ["APC"] = 0.5,
            ["RECCE"] = 0,
            ["LOGI"] = 0.2,
            ["INF"] = 0,
            ["UNKN"] = 0.1,
        },  
        ["s_cls"] = { 
            ["MBT"] = 1.7,
            ["ATGM"] = 1.6,
            ["MLRS"] = 1.3,
            ["ARTY"] = 1,
            ["MISSILE"] = 0.5,
            ["MANPADS"] = 0,
            ["SHORAD"] = 0,
            ["AAA"] = 0,
            ["SAM"] = 0,
            ["SAML"]= 0,
            ["SAMC"]= 0,
            ["IFV"] = 1.4,
            ["APC"] = 0.9,
            ["RECCE"] = 0.3,
            ["LOGI"] = 0.2,
            ["INF"] = 0.1,
            ["UNKN"] = 1,
            ["ARBN"] = 1.8,
        },            
    },     
	[3] 	= { -- ac_disperse
        ["name"] = "ac_disperse",
        ["ac_function"] = ac_disperse,
        ["message"] = "We're stuck here, we ask support if available",
        ["resume"] = true,
        ["w_cat"] = { -- weapon category
            [0] = 1, -- shell
            [1] = 1, -- missile
            [2] = 1, -- rocket
            [3] = 2, -- bomb
        }, 				
        ["s_cat"] = { -- unit category
            [0] = 2, -- airplane
            [1] = 2, -- helicopter
            [2] = 2, -- ground unit
            [3] = 3, -- ship
            [4] = 0, -- structure
        }, 				
        ["s_indirect"] = { -- unit category
            [0] = 0, -- not an indirect fire unit
            [1] = 1.2, -- is an indirect fire unit
        }, 			
        ["s_close"] = { -- shooter is within wpn range
            [0] = 1, -- not so close
            [1] = 0, -- close
        }, 	     	      
        ["s_fireMis"] = { -- shooter position and speed
            [0] = 0, -- detailed shooter position not known
            [1] = 0, -- detailed shooter position known
        },     
        ["o_cls"] = { 
            ["MBT"] = 1.2,
            ["ATGM"] = 1.3,
            ["MLRS"] = 1,
            ["ARTY"] = 1,
            ["MISSILE"] = 2,
            ["MANPADS"] = 2,
            ["SHORAD"] = 1.3,
            ["AAA"] = 1.3,
            ["SAM"] = 1.2,
            ["SAML"]= 0,
            ["SAMC"]= 0,
            ["IFV"] = 0.7,
            ["APC"] = 0.5,
            ["RECCE"] = 0,
            ["LOGI"] = 0.2,
            ["INF"] = 0,
            ["UNKN"] = 0.1,
        }, 
        ["s_cls"] = { 
            ["MBT"] = 1,
            ["ATGM"] = 1.2,
            ["MLRS"] = 1.5,
            ["ARTY"] = 1.5,
            ["MISSILE"] = 2.8,
            ["MANPADS"] = 0.3,
            ["SHORAD"] = 1.5,
            ["AAA"] = 0.6,
            ["SAM"] = 0.6,
            ["SAML"]= 0.3,
            ["SAMC"]= 0.3,
            ["IFV"] = 0.8,
            ["APC"] = 0.7,
            ["RECCE"] = 0.3,
            ["LOGI"] = 0.2,
            ["INF"] = 0.1,
            ["UNKN"] = 1,
            ["ARBN"] = 1.2,
        },          
    },     
	[4] 	= { -- ac_dropSmoke
        ["name"] = "ac_dropSmoke",
        ["ac_function"] = ac_dropSmoke,
        ["message"] = "Dropping smoke cover",
        ["resume"] = true,
        ["w_cat"] = { -- weapon category
            [0] = 0, -- shell
            [1] = 1.4, -- missile
            [2] = 0.9, -- rocket
            [3] = 1.4, -- bomb
        }, 				
        ["s_cat"] = { -- unit category
            [0] = 1.2, -- airplane
            [1] = 1.4, -- helicopter
            [2] = 1, -- ground unit
            [3] = 0, -- ship
            [4] = 0, -- structure
        }, 				
        ["s_indirect"] = { -- unit category
            [0] = 1, -- not an indirect fire unit
            [1] = 0.4, -- is an indirect fire unit
        }, 			
        ["s_close"] = { -- shooter is within wpn range
            [0] = 0, -- not so close
            [1] = 0.8, -- close
        }, 	     	      
        ["s_fireMis"] = { -- shooter position and speed
            [0] = 0.5, -- detailed shooter position not known
            [1] = 0, -- detailed shooter position known
        },     
        ["o_cls"] = { 
            ["MBT"] = 1.5,
            ["ATGM"] = 2,
            ["MLRS"] = 0,
            ["ARTY"] = 0,
            ["MISSILE"] = 0,
            ["MANPADS"] = 0,
            ["SHORAD"] = 0,
            ["AAA"] = 0,
            ["SAM"] = 0,
            ["SAML"]= 0,
            ["SAMC"]= 0,
            ["IFV"] = 2,
            ["APC"] = 1.1,
            ["RECCE"] = 0,
            ["LOGI"] = 0,
            ["INF"] = 0,
            ["UNKN"] = 0,
        }, 
        ["s_cls"] = { 
            ["MBT"] = 2.1,
            ["ATGM"] = 1.8,
            ["MLRS"] = 0,
            ["ARTY"] = 0,
            ["MISSILE"] = 0,
            ["MANPADS"] = 0,
            ["SHORAD"] = 0,
            ["AAA"] = 0,
            ["SAML"]= 0,
            ["SAMC"]= 0,
            ["SAM"] = 0,
            ["IFV"] = 2,
            ["APC"] = 2.3,
            ["RECCE"] = 0,
            ["LOGI"] = 0,
            ["INF"] = 0,
            ["UNKN"] = 0,
            ["ARBN"] = 1.6,
        },          
    },     
	[5] 	= { -- ac_withdraw
        ["name"] = "ac_withdraw",
        ["ac_function"] = ac_withdraw,
        ["message"] = "We're moving in safer area",
        ["resume"] = true,
        ["w_cat"] = { -- weapon category
            [0] = 3, -- shell
            [1] = 1.5, -- missile
            [2] = 0.9, -- rocket
            [3] = 1.4, -- bomb
        }, 				
        ["s_cat"] = { -- unit category
            [0] = 0.9, -- airplane
            [1] = 1, -- helicopter
            [2] = 2, -- ground unit
            [3] = 2, -- ship
            [4] = 1, -- structure
        }, 				
        ["s_indirect"] = { -- unit category
            [0] = 0, -- not an indirect fire unit
            [1] = 1, -- is an indirect fire unit
        }, 			
        ["s_close"] = { -- shooter is within wpn range
            [0] = 2, -- not so close
            [1] = 0, -- close
        }, 	     	      
        ["s_fireMis"] = { -- shooter position and speed
            [0] = 1, -- detailed shooter position not known
            [1] = 3, -- detailed shooter position known
        },     
        ["o_cls"] = { 
            ["MBT"] = 0,
            ["ATGM"] = 0,
            ["MLRS"] = 0,
            ["ARTY"] = 1,
            ["MISSILE"] = 1,
            ["MANPADS"] = 1,
            ["SHORAD"] = 2,
            ["AAA"] = 2,
            ["SAM"] = 0,
            ["SAML"]= 0,
            ["SAMC"]= 0,
            ["IFV"] = 0,
            ["APC"] = 0,
            ["RECCE"] = 0,
            ["LOGI"] = 3,
            ["INF"] = 3,
            ["UNKN"] = 1,
        }, 
        ["s_cls"] = { 
            ["MBT"] = 0,
            ["ATGM"] = 1.8,
            ["MLRS"] = 0.6,
            ["ARTY"] = 0.4,
            ["MISSILE"] = 0.5,
            ["MANPADS"] = 0.1,
            ["SHORAD"] = 0.3,
            ["AAA"] = 0.2,
            ["SAM"] = 0.2,
            ["SAML"]= 0.1,
            ["SAMC"]= 0.1,
            ["IFV"] = 1.5,
            ["APC"] = 0.7,
            ["RECCE"] = 0.3,
            ["LOGI"] = 0.2,
            ["INF"] = 0.1,
            ["UNKN"] = 1,
            ["ARBN"] = 0.7,
        },         
    },     
    [6] 	= { -- ac_attack
        ["name"] = "ac_attack",
        ["ac_function"] = ac_attack,
        ["message"] = "We're going to ambush the enemy",
        ["resume"] = true,
        ["w_cat"] = { -- weapon category
            [0] = 1.5, -- shell
            [1] = 2, -- missile
            [2] = 1, -- rocket
            [3] = 0, -- bomb
        }, 				
        ["s_cat"] = { -- unit category
            [0] = 0, -- airplane
            [1] = 4, -- helicopter
            [2] = 2, -- ground unit
            [3] = 0, -- ship
            [4] = 2, -- structure
        }, 				
        ["s_indirect"] = { -- unit category
            [0] = 2, -- not an indirect fire unit
            [1] = 0, -- is an indirect fire unit
        }, 			
        ["s_close"] = { -- shooter is within wpn range
            [0] = 1, -- not so close
            [1] = 2, -- close
        }, 	     	      
        ["s_fireMis"] = { -- shooter position and speed
            [0] = 2, -- detailed shooter position not known
            [1] = 0, -- detailed shooter position known
        },     
        ["o_cls"] = {
            ["MBT"] = 1.2,
            ["ATGM"] = 1.5,
            ["MLRS"] = 0,
            ["ARTY"] = 0,
            ["MISSILE"] = 0,
            ["MANPADS"] = 0,
            ["SHORAD"] = 0,
            ["AAA"] = 1.5,
            ["SAM"] = 0,
            ["SAML"]= 0,
            ["SAMC"]= 0,
            ["IFV"] = 1,
            ["APC"] = 1,
            ["RECCE"] = 0,
            ["LOGI"] = 0,
            ["INF"] = 0,
            ["UNKN"] = 0,
        },  
        ["s_cls"] = { 
            ["MBT"] = 0,
            ["ATGM"] = 0,
            ["MLRS"] = 2,
            ["ARTY"] = 2,
            ["MISSILE"] = 3,
            ["MANPADS"] = 3,
            ["SHORAD"] = 1.3,
            ["AAA"] = 2.2,
            ["SAM"] = 2.2,
            ["SAML"]= 1,
            ["SAMC"]= 1,
            ["IFV"] = 0.6,
            ["APC"] = 0.9,
            ["RECCE"] = 1.7,
            ["LOGI"] = 4,
            ["INF"] = 2.4,
            ["UNKN"] = 1,
            ["ARBN"] = 0,
        },          
    },    
    [7] 	= { -- ac_coverBuildings
        ["name"] = "ac_coverBuildings",
        ["ac_function"] = ac_coverBuildings,
        ["message"] = "We're moving nearby the closest urbanized area for concealment",
        ["resume"] = true,
        ["w_cat"] = { -- weapon category
            [0] = 2, -- shell
            [1] = 1.6, -- missile
            [2] = 1, -- rocket
            [3] = 1.2, -- bomb
        }, 				
        ["s_cat"] = { -- unit category
            [0] = 1.2, -- airplane
            [1] = 1.4, -- helicopter
            [2] = 1, -- ground unit
            [3] = 2, -- ship
            [4] = 0, -- structure
        }, 				
        ["s_indirect"] = { -- unit category
            [0] = 2, -- not an indirect fire unit
            [1] = 0.4, -- is an indirect fire unit
        }, 			
        ["s_close"] = { -- shooter is within wpn range
            [0] = 1, -- not so close
            [1] = 1, -- close
        }, 	     	      
        ["s_fireMis"] = { -- shooter position and speed
            [0] = 0.5, -- detailed shooter position not known
            [1] = 2, -- detailed shooter position known
        },     
        ["o_cls"] = { 
            ["MBT"] = 0,
            ["ATGM"] = 1,
            ["MLRS"] = 2,
            ["ARTY"] = 1,
            ["MISSILE"] = 0,
            ["MANPADS"] = 3,
            ["SHORAD"] = 3,
            ["AAA"] = 1.5,
            ["SAM"] = 0,
            ["SAML"]= 0,
            ["SAMC"]= 0,
            ["IFV"] = 2,
            ["APC"] = 3,
            ["RECCE"] = 3,
            ["LOGI"] = 3,
            ["INF"] = 3,
            ["UNKN"] = 3,
        },  
        ["s_cls"] = { 
            ["MBT"] = 1.3,
            ["ATGM"] = 1.8,
            ["MLRS"] = 2,
            ["ARTY"] = 2,
            ["MISSILE"] = 0.5,
            ["MANPADS"] = 0.1,
            ["SHORAD"] = 0.3,
            ["AAA"] = 0.2,
            ["SAM"] = 0.2,
            ["SAML"]= 0.1,
            ["SAMC"]= 0.1,
            ["IFV"] = 1.4,
            ["APC"] = 1,
            ["RECCE"] = 0.3,
            ["LOGI"] = 0.2,
            ["INF"] = 0.1,
            ["UNKN"] = 1,
            ["ARBN"] = 1.6,
        },         
    },
    [8] 	= { -- ac_groundSupport
        ["name"] = "ac_groundSupport",
        ["ac_function"] = ac_groundSupport,
        ["message"] = "We asked for ground support, they're on the way",
        ["resume"] = true,
        ["w_cat"] = { -- weapon category
            [0] = 0, -- shell
            [1] = 0.8, -- missile
            [2] = 0.5, -- rocket
            [3] = 0, -- bomb
        }, 				
        ["s_cat"] = { -- unit category
            [0] = 0, -- airplane
            [1] = 2, -- helicopter
            [2] = 4, -- ground unit
            [3] = 0, -- ship
            [4] = 2, -- structure
        }, 				
        ["s_indirect"] = { -- unit category
            [0] = 1, -- not an indirect fire unit
            [1] = 0.4, -- is an indirect fire unit
        }, 			
        ["s_close"] = { -- shooter is within wpn range
            [0] = 0, -- not so close
            [1] = 1.6, -- close
        }, 	     	      
        ["s_fireMis"] = { -- shooter position and speed
            [0] = 0.3, -- detailed shooter position not known
            [1] = 0, -- detailed shooter position known
        },     
        ["o_cls"] = { 
            ["MBT"] = 1,
            ["ATGM"] = 1.1,
            ["MLRS"] = 2,
            ["ARTY"] = 2,
            ["MISSILE"] = 3,
            ["MANPADS"] = 2,
            ["SHORAD"] = 2,
            ["AAA"] = 2,
            ["SAM"] = 2,
            ["SAML"]= 1,
            ["SAMC"]= 1,
            ["IFV"] = 3.4,
            ["APC"] = 3.5,
            ["RECCE"] = 1,
            ["LOGI"] = 4,
            ["INF"] = 3,
            ["UNKN"] = 1,
        }, 
        ["s_cls"] = { 
            ["MBT"] = 1.8,
            ["ATGM"] = 1.4,
            ["MLRS"] = 3,
            ["ARTY"] = 2.5,
            ["MISSILE"] = 3,
            ["MANPADS"] = 3,
            ["SHORAD"] = 1.3,
            ["AAA"] = 1,
            ["SAML"]= 0.5,
            ["SAMC"]= 0.5,
            ["SAM"] = 0.9,
            ["IFV"] = 2,
            ["APC"] = 2.2,
            ["RECCE"] = 1.7,
            ["LOGI"] = 1.1,
            ["INF"] = 0.4,
            ["UNKN"] = 1,
            ["ARBN"] = 1.2,
        },         
    },
    [9] 	= { -- ac_coverADS
        ["name"] = "ac_coverADS",
        ["ac_function"] = ac_coverADS,
        ["resume"] = false,
        ["message"] = "Attack comes from airborne asset, we are moving within the closest air defence covered area",
        ["w_cat"] = { -- weapon category
            [0] = 0, -- shell
            [1] = 2, -- missile
            [2] = 2, -- rocket
            [3] = 2, -- bomb
        }, 				
        ["s_cat"] = { -- unit category
            [0] = 2, -- airplane
            [1] = 2, -- helicopter
            [2] = 0, -- ground unit
            [3] = 0, -- ship
            [4] = 0, -- structure
        }, 				
        ["s_indirect"] = { -- unit category
            [0] = 0, -- not an indirect fire unit
            [1] = 2, -- is an indirect fire unit
        }, 			
        ["s_close"] = { -- shooter is within wpn range
            [0] = 1, -- not so close
            [1] = 0, -- close
        }, 	     	      
        ["s_fireMis"] = { -- shooter position and speed
            [0] = 0.5, -- detailed shooter position not known
            [1] = 0, -- detailed shooter position known
        },     
        ["o_cls"] = { 
            ["MBT"] = 1,
            ["ATGM"] = 2,
            ["MLRS"] = 0,
            ["ARTY"] = 0,
            ["MISSILE"] = 0,
            ["MANPADS"] = 0,
            ["SHORAD"] = 0,
            ["AAA"] = 1.5,
            ["SAM"] = 0,
            ["SAML"]= 0,
            ["SAMC"]= 0,
            ["IFV"] = 1,
            ["APC"] = 1,
            ["RECCE"] = 0,
            ["LOGI"] = 2,
            ["INF"] = 0,
            ["UNKN"] = 3,
        },  
        ["s_cls"] = { 
            ["MBT"] = 0,
            ["ATGM"] = 0,
            ["MLRS"] = 0,
            ["ARTY"] = 0,
            ["MISSILE"] = 0,
            ["MANPADS"] = 0,
            ["SHORAD"] = 0,
            ["AAA"] = 0,
            ["SAM"] = 0,
            ["SAML"]= 0,
            ["SAMC"]= 0,
            ["IFV"] = 0,
            ["APC"] = 0,
            ["RECCE"] = 0,
            ["LOGI"] = 0,
            ["INF"] = 0,
            ["UNKN"] = 0,
            ["ARBN"] = 2,
        },         
    },
    [10] 	= { -- ac_fireMissionOnShooter
        ["name"] = "ac_fireMissionOnShooter",
        ["ac_function"] = ac_fireMissionOnShooter,
        ["resume"] = true,
        ["message"] = "We got the enemy position and asked for indirect fire mission.",
        ["w_cat"] = { -- weapon category
            [0] = 3, -- shell
            [1] = 2, -- missile
            [2] = 3, -- rocket
            [3] = 2, -- bomb
        }, 				
        ["s_cat"] = { -- unit category
            [0] = 1, -- airplane
            [1] = 3, -- helicopter
            [2] = 2, -- ground unit
            [3] = 3, -- ship
            [4] = 2, -- structure
        }, 				
        ["s_indirect"] = { -- unit category
            [0] = 1, -- not an indirect fire unit
            [1] = 0, -- is an indirect fire unit
        }, 			
        ["s_close"] = { -- shooter is within wpn range
            [0] = 3, -- not so close
            [1] = 0, -- close
        }, 	     	      
        ["s_fireMis"] = { -- shooter position and speed
            [0] = 0, -- detailed shooter position not known
            [1] = 3, -- detailed shooter position known
        },     
        ["o_cls"] = { 
            ["MBT"] = 0,
            ["ATGM"] = 1,
            ["MLRS"] = 3,
            ["ARTY"] = 3,
            ["MISSILE"] = 1,
            ["MANPADS"] = 2,
            ["SHORAD"] = 1,
            ["AAA"] = 1,
            ["SAM"] = 1,
            ["SAML"]= 0.5,
            ["SAMC"]= 0.5,
            ["IFV"] = 1,
            ["APC"] = 1,
            ["RECCE"] = 1,
            ["LOGI"] = 1,
            ["INF"] = 1,
            ["UNKN"] = 2,
            ["ARBN"] = 1,
        },  
        ["s_cls"] = { 
            ["MBT"] = 1.8,
            ["ATGM"] = 1.4,
            ["MLRS"] = 3,
            ["ARTY"] = 2.5,
            ["MISSILE"] = 3,
            ["MANPADS"] = 3,
            ["SHORAD"] = 1.3,
            ["AAA"] = 1,
            ["SAML"]= 0.3,
            ["SAMC"]= 0.3,
            ["SAM"] = 0.9,
            ["IFV"] = 2,
            ["APC"] = 2.2,
            ["RECCE"] = 1.7,
            ["LOGI"] = 1.1,
            ["INF"] = 0.4,
            ["UNKN"] = 1,
            ["ARBN"] = 3,
        },          
    },
    -- revTODO interesting, does this mean that you planned the "call for air support" feature? -> Chromium: check this out -> yes, it will be added as a client request
    --[[
    [11] 	= {
        ["name"] = "ac_airSupport",
        ["ac_function"] = ac_airSupport,
        ["w_cat"] = { -- weapon category
            [0] = 2, -- shell
            [1] = 2, -- missile
            [2] = 2, -- rocket
            [3] = 2, -- bomb
        }, 				
        ["s_cat"] = { -- unit category
            [0] = 0, -- airplane
            [1] = 2, -- helicopter
            [2] = 4, -- ground unit
            [3] = 0, -- ship
            [4] = 3, -- structure
        }, 				
        ["s_indirect"] = { -- unit category
            [0] = 1, -- not an indirect fire unit
            [1] = 1, -- is an indirect fire unit
        }, 			
        ["s_close"] = { -- shooter is within wpn range
            [0] = 2, -- not so close
            [1] = 3, -- close
        }, 	     	      
        ["s_fireMis"] = { -- shooter position and speed
            [0] = 0, -- detailed shooter position not known
            [1] = 5, -- detailed shooter position known
        },     
        ["o_cls"] = { 
            ["MBT"] = 2,
            ["ATGM"] = 2,
            ["MLRS"] = 2,
            ["ARTY"] = 2,
            ["MISSILE"] = 2,
            ["MANPADS"] = 1,
            ["SHORAD"] = 2,
            ["AAA"] = 2,
            ["SAM"] = 2,
            ["IFV"] = 2,
            ["APC"] = 2,
            ["RECCE"] = 2,
            ["LOGI"] = 1,
            ["INF"] = 1,
            ["UNKN"] = 0,
        },  
        ["o_cls"] = { 
            ["MBT"] = 3,
            ["ATGM"] = 3,
            ["MLRS"] = 3,
            ["ARTY"] = 3,
            ["MISSILE"] = 3,
            ["MANPADS"] = 0.4,
            ["SHORAD"] = 0.2,
            ["AAA"] = 0.4,
            ["SAM"] = 0,
            ["IFV"] = 2.8,
            ["APC"] = 2,
            ["RECCE"] = 2,
            ["LOGI"] = 1,
            ["INF"] = 1,
            ["UNKN"] = 0,
            ["ARBN"] = 1.9,
        },          
    },
    --]]--
}

-- AIEN_ENEMY_POSITION_RESPONSE_POLICY_BEGIN
local AIEN_ENEMY_POSITION_RESPONSE_CHANCE = 30
local AIEN_ENEMY_POSITION_RESPONSE_PLAYER_HELO_MAX_METERS = 5 * 1852
local AIEN_ENEMY_POSITION_RESPONSE_ARTILLERY_MAX_METERS = 10 * 1852

local function enemyPositionResponseEnabled()
    return AIEN.config.directorReaction == true and map ~= "Normandy"
end

local function enemyPositionResponseZoneEligible(zoneObj)
    return zoneObj
        and zoneObj.active == true
        and zoneObj.suspended ~= true
        and zoneObj.isHidden ~= true
        and zoneObj.side == coalition.side.RED
        and zoneObj.facility == "airbase"
        and zoneObj.isPlaneSpawn == true
        and zoneObj._advanceCaptureThresholdArmed == true
        and zoneObj._advanceCaptureEligibleForMenu ~= true
        or false
end

local function enemyPositionResponseAttackerKind(shooterKnown, detected, category, indirect, shooterClass, playerName, distanceMeters, terrainValid)
    if shooterKnown ~= true or detected ~= true or terrainValid ~= true or not distanceMeters then return nil end
    if category == 1 then
        if type(playerName) == "string" and playerName ~= ""
            and distanceMeters <= AIEN_ENEMY_POSITION_RESPONSE_PLAYER_HELO_MAX_METERS
        then
            return "player-helicopter"
        end
        return nil
    end
    if category == 2 and (indirect == 1 or shooterClass == "ARTY" or shooterClass == "MLRS")
        and distanceMeters <= AIEN_ENEMY_POSITION_RESPONSE_ARTILLERY_MAX_METERS
    then
        return "artillery"
    end
    return nil
end
-- AIEN_ENEMY_POSITION_RESPONSE_POLICY_END

-- the functions that handles the reactions, using priorities
local function executeReactions(gr, ownPos, tgtPos, actTbl, saTbl, skill, eventCat, eventCls, airSupportAttackerType, airSupportPlayerName, neighbourCurrent, knownZone, owner, knownUnits, neighbourSchedule)
    if gr and gr:isExist() and ownPos and tgtPos and actTbl and skill then
        if actTbl and #actTbl>0 then
            for _, aData in ipairs(actTbl) do
                local f = aData.ac_function
                if f then
                    local success
                    if f == ac_attack then
                        success = f(gr, ownPos, tgtPos, aData.resume, saTbl, skill, nil, nil, nil, eventCat, neighbourCurrent, owner, neighbourSchedule)
                    elseif f == ac_coverBuildings then
                        success = f(gr, ownPos, tgtPos, aData.resume, saTbl, skill, owner, knownZone)
                    elseif f == ac_panic or f == ac_withdraw then
                        success = f(gr, ownPos, tgtPos, aData.resume, saTbl, skill, neighbourCurrent, knownZone, owner, neighbourSchedule)
                    elseif f == ac_dropSmoke then
                        success = f(gr, ownPos, tgtPos, aData.resume, saTbl, skill, neighbourCurrent, knownZone, owner, knownUnits, neighbourSchedule)
                    elseif f == ac_coverADS then
                        success = f(gr, ownPos, tgtPos, aData.resume, saTbl, skill, neighbourCurrent, knownZone, neighbourSchedule)
                    elseif neighbourCurrent or f == ac_groundSupport then
                        success = f(gr, ownPos, tgtPos, aData.resume, saTbl, skill, neighbourCurrent, knownZone)
                    else
                        success = f(gr, ownPos, tgtPos, aData.resume, saTbl, skill)
                    end
                    if AIEN.config.AIEN_debugProcessDetail == true then
                        env.info(("AIEN.executeReactions, action success = " .. tostring(success)))
                    end
                     if success and success == true then
                        if neighbourCurrent then return aData.name end
                        if aData.resume == true and not AIEN.isBlueSamReactionProtected(gr) then trigger.action.groupContinueMoving(gr) end
                        local reactionZone, threatTxt
                        if AIEN.config.message_feed == true or airSupportAttackerType then
                            reactionZone = knownZone
                            if reactionZone == nil then reactionZone = bc:getZoneOfPoint(ownPos) end
                        end
                        if airSupportAttackerType and reactionZone and reactionZone.zone
                            and gr:getCoalition() == coalition.side.RED
                        then
                            bc:reportAIENAirSupportAttack(reactionZone, eventCat, airSupportAttackerType, airSupportPlayerName)
                        end
                        if AIEN.config.message_feed == true then
                            -- An unrelated contact cannot override the attacker identified by this hit.
                            if eventCat ~= nil then
                                threatTxt = aienThreatLabel(eventCls, eventCat)
                            else
                                local contactCategory
                                for _, s in pairs((saTbl and saTbl.targets) or {}) do
                                    local cat = s.category or s.cat or s.objCat or s.ucat
                                    if type(cat) ~= "number" then
                                        local o = s.object or s.obj
                                        if o and o.isExist and o:isExist() then
                                            local d = o.getDesc and o:getDesc()
                                            cat = (d and d.category) or (o.getCategory and o:getCategory())
                                        end
                                    end
                                    if type(cat) == "number" and cat >= 0 and cat <= 4 then
                                        contactCategory = cat
                                        break
                                    end
                                end
                                if not contactCategory or contactCategory == 2 then
                                    local cls = eventCls or (saTbl and saTbl.lastHitCls)
                                    if not cls then
                                        for _, s in pairs((saTbl and saTbl.targets) or {}) do
                                            cls = s.cls or s.class
                                            if cls then break end
                                        end
                                    end
                                    if contactCategory or AIEN_THREAT_LABEL_KEYS[cls] then threatTxt = aienThreatLabel(cls, contactCategory) end
                                else
                                    threatTxt = aienThreatLabel(nil, contactCategory)
                                end
                            end
                            local z = reactionZone
                            local actionMessage = aienReactionMessage(aData)
                            if z and z.zone and z.side == gr:getCoalition() then
                                if gr:getCoalition() == coalition.side.BLUE then
                                    bc:startZoneAttackFlash(z, 60)
                                end
                                local txt = aienZoneAttackMessage(z, tgtPos, eventCat, threatTxt, actionMessage)
                                local vars = {"text", txt, 30, nil, nil, nil, gr:getCoalition()}
                                multyTypeMessage(vars)
                                local zoneAttackSound = "Friendly zone is under attack.ogg"
                                if z.side == coalition.side.BLUE
                                    and eventCat == 2
                                    and z._cz
                                    and z._cz:isInside(tgtPos)
                                then
                                    zoneAttackSound = "Enemy breach.ogg"
                                elseif threatTxt == aienThreatLabel("ARTY") then
                                    zoneAttackSound = "We are under attack by enemy artillery.ogg"
                                end
                                local zoneAttackSoundKey = tostring(z.side) .. ":" .. z.zone
                                local zoneAttackSoundNow = timer.getTime()
                                local lastZoneAttackSoundAt = zoneAttackSoundAt[zoneAttackSoundKey]
                                if not lastZoneAttackSoundAt
                                    or (zoneAttackSoundNow - lastZoneAttackSoundAt) >= AIEN.config.zoneAttackSoundCooldown
                                then
                                    zoneAttackSoundAt[zoneAttackSoundKey] = zoneAttackSoundNow
                                    trigger.action.outSoundForCoalition(gr:getCoalition(), zoneAttackSound)
                                end
                            else
                                queueAIENGroupAttackMessage(gr, ownPos, threatTxt, actionMessage, eventCat, eventCls)
                            end
                        end
                        return aData.name, threatTxt
                    end
                end
            end
        else
            if AIEN.config.AIEN_debugProcessDetail == true then
                env.info(("AIEN.executeReactions, actTbl missing or void"))
            end
            return false
        end
    else
        if AIEN.config.AIEN_debugProcessDetail == true then
            env.info(("AIEN.executeReactions error, missing one or more variables:"))
            env.info(("AIEN.executeReactions error: " .. tostring(gr)))
            env.info(("AIEN.executeReactions error: " .. tostring(ownPos)))
            env.info(("AIEN.executeReactions error: " .. tostring(tgtPos)))
            env.info(("AIEN.executeReactions error: " .. tostring(actTbl)))
            env.info(("AIEN.executeReactions error: " .. tostring(saTbl)))
            env.info(("AIEN.executeReactions error: " .. tostring(skill)))
        end
        return false
    end
end

local reportOnlyReaction = {{
    name = "ac_reportOnly",
    ac_function = function() return true end,
    message = "",
    resume = false,
}}


-- this 'global' test function let you test a specific reaction of your choice, using the group name and the reaction name to execute. 
-- for those action where the shooter is required for evaluation, the test function will look for the nearest target within 20 km.
-- if data are not gathered, it will print an advice 

function AIEN_testReactions(groupName, actionName)
    
    if groupName and type(groupName) == "string" and actionName and type(actionName) == "string" then
        --local gr = Group.getByName(groupName)

        -- get group info
        local gr, owner
        local saTbl 		= nil
        local ownPos 		= nil
        local skill 		= nil
		local coa 			= nil
        for _, gData in pairs(groundgroupsDb) do
            if groupName == gData.n then
				gr, owner = gData.group, gData
				saTbl 	= gData.sa
				ownPos	= gData.sa.pos
				skill	= gData.skill
				coa		= gData.coa
            end
        end

        -- get action info
		local actionFunc	= nil
		local actionResume	= nil
		local actionMess	= nil
        for _, aData in pairs(reactionsDb) do
            if actionName == aData.name then
				actionFunc = aData.ac_function
				actionResume = aData.resume
				actionMess	 = aienReactionMessage(aData)
            end
        end

		-- filter conditions
		if gr and saTbl and ownPos and skill and coa and actionFunc then

			-- get nearest enemy
			local tgtPos = nil
			local maxDist = 20000
			local _volume = {
				id = world.VolumeType.SPHERE,
				params = {
					point = ownPos,
					radius = 20000,
				},
			}

			local _search = function(_obj)
				pcall(function()
					if _obj ~= nil and Object.getCategory(_obj) == 1 and _obj:isExist() and _obj:getCoalition() ~= coa then
						local _objPos = _obj:getPoint()
						if _objPos then
							local d = getDist(_objPos, ownPos)
							if d and d < maxDist then
								maxDist = d
								tgtPos = _objPos
							end
						end
					end
				end)
			end
			world.searchObjects(Object.Category.UNIT, _volume, _search)		
			
			-- tgtPos might be unnecessary, therefore I don't check it.
			local success
			if actionFunc == ac_attack then
				success = actionFunc(gr, ownPos, tgtPos, actionResume, saTbl, skill, nil, nil, nil, nil, nil, owner)
			elseif actionFunc == ac_coverBuildings then
				success = actionFunc(gr, ownPos, tgtPos, actionResume, saTbl, skill, owner)
			elseif actionFunc == ac_panic or actionFunc == ac_withdraw or actionFunc == ac_dropSmoke then
				success = actionFunc(gr, ownPos, tgtPos, actionResume, saTbl, skill, nil, nil, owner)
			else
				success = actionFunc(gr, ownPos, tgtPos, actionResume, saTbl, skill)
			end
			if AIEN.config.AIEN_debugProcessDetail == true then
                env.info(("AIEN.AIEN_testReactions, result " .. tostring(success)))
            end
			if success and success == true then
				-- message feedback
				if AIEN.config.message_feed == true then

					local lat, lon = coord.LOtoLL(ownPos)
					if lat and lon then

						local LL_string = tostringLL(lat, lon, 0, true)

						local txt = ""
						local txt = txt .. aienFormat("AIEN_TEST_UNDER_ATTACK", "C2, %s, report under attack. Coordinates: %s.%s", tostring(gr:getName()), tostring(LL_string), tostring(actionMess))
						local vars = {"text", txt, 20, nil, nil, nil, gr:getCoalition()}

						multyTypeMessage(vars)

					end
				end

				return actionName
			end
			
		end
		return nil

    end
end


--###### MISSION TACTICAL ACTIONS ##################################################################

--[[ Tactical actions are tasks that are issued by C2, given intel and own forces informations, in real time, to reposition ground units at medium ranges (up to 15 km unless you change AIEN.config.tacticalRange) 
    While initiative is up to the single group with only it's own informations and targets detected, tactical actions are issued by C2 to reposition MBT, IFV, APC and ATGM groups in a more effective way, using the information available to the coalition

    While optimizable, the code structure basically works this way:
    1. For each non-tasked and not under attack group entry, it looks for intel contact within the tactical range, choosing the closest 5 of them. On each, it will evaluate them as units assemblies (not DCS groups) by proximity of 1 km each. For each assembly, it will consider units type total strenght.
    2. After evaluation, different solutions are considered if enemies are within 8 km range:
        - If an enemy units assemblies is significantly stronger than the group, it won't intervene or, if own group is arty, it will consider repositioning away from them (80% threat range or 15 km, the lesser).
        - If an enemy units assemblies is significantly weaker than the group or non-threatening type (i.e. arty, air defences), and the group is a mover, it will plan a route to attack them and exploit the weakness.
        - If an enemy units assemblies is similar in strength and the group is a mover or recce and the enemy is in arty range (but not suitable target), it will reposition to have a direct LOS on enemy.
        These actions are executed by the executeReactions function..
    
    3. if enemies are from 8 to 15 km away: 
        - If an enemy units assemblies is significantly weaker or similar strenght than the group or non-threatening type (i.e. arty, air defences), and the group is a mover, it will get closer up to 6 km.

    4. in any case where enemies are not attacked or engaged, C2 will open a task in the F10 menù for clients with relevant informations: target position, number & type, enemy known air defences within 50 km (bearing and range from tgt)

--]]--

-- QUIIIIIIIIIIII



--###### DB CONSTRUCTION & HANDLING ################################################################

--[[ DB structure
    each db element is added as this: [objectID] = {group = Group Object, class = Result of getGroupClass function, i = index in table}
    They're not array to speed up the object calls when needed, cause you can simply do a referencedDB[objectID] call w/o coding for table loop
    when a db is referred to a unit, to skip units loop in the group (i.e. droneunitDb), the "group" key is replaced by "unit"

    DBs are used mostly for FSM loops, that are needed to keep a low impact on the process (FSM 1st level will loop db's, while FSM 2nd level will loop each entry using the adaptive phase cycle timer (0.2-0.5 seconds)).
    Not all the DBs are used in loops, some are only event-related like the ones used for dismount options.

]]--

-- Capacity also records an empty vehicle, so a repeated birth cannot refill it.
local function loadCarrierTeams(unit, side)
    if side == coalition.side.BLUE and GlobalSettings.pvpEnabled ~= true then return end
    local capacity
    if unit:hasAttribute("Trucks") then
        capacity = dismountCarriers.Trucks
    elseif unit:hasAttribute("IFV") then
        capacity = dismountCarriers.IFV
    else
        return
    end

    local id = unit:getID()
    if infcarrierDb[id] ~= nil then return end
    local templates = side == 1 and dismountTeamsEast or dismountTeamsWest
    local free = capacity
    local teams
    for _ = 1, math.floor(capacity / 4) do
        if free < 4 then break end
        local roll = aie_random(1, 100)
        local team, limit = nil, 0
        for _, entry in pairs(templates) do
            if roll > entry.p and entry.p > limit then
                team, limit = entry.c, entry.p
            end
        end
        if team then
            teams = teams or {}
            teams[#teams + 1] = team
            free = free - #team
        end
    end
    mountedDb[id] = teams
    infcarrierDb[id] = free
end

local function populate_Db() -- this one is launched once at mission start and collect everything relevant that is already there.

    AIEN._groundPhaseKeys = nil
	-- only ground groups
	groundgroupsDb = {}
	missionVehicleGroupsById, missionGroupsWithRoutes = buildMissionVehicleGroupIndexes(env.mission)
	local groupsWithMissionRoutes = missionGroupsWithRoutes
	for i = 0, 2 do
		for _, gp in pairs(coalition.getGroups(i,2)) do -- ground only
			if gp:isExist() and IsGroupActive(gp:getName()) then
                local units, count = getGroupUnitsData(gp)
                local c, smokeUnits = getGroupClass(gp, units, true)
                local gpcoa = gp:getCoalition()
                local groupName = gp:getName()
                -- classes reminder from getGroupClass:
                -- MBT
                -- ATGM
                -- IFV
                -- APC
                -- RECCE
                -- LOGI
                -- MLRS
                -- ARTY
                -- MISSILE
                -- MANPADS
                -- SHORAD
                -- AAA
                -- SAM
                -- INF
                -- UNKN
                
                local s = getGroupSkillNum(gp)
                --env.info((tostring(ModuleName) .. ", populate_Db: s " .. tostring(s)))
                local det, thr, thrmin = getRanges(gp, units)
                local hasRoute = groupsWithMissionRoutes[groupName] == true

                if c then
                    local foundGuidance = 0
                    if c == "MLRS" then                        
                        for _, uData in pairs(units) do
                            local ammoTbl = uData:getAmmo()
                            if ammoTbl then
                                for aId, aData in pairs(ammoTbl) do 
                                    if aData.desc then
                                        if aData.desc.guidance then
                                            foundGuidance = aData.desc.guidance
                                            env.info((tostring(ModuleName) .. ", populate_Db: adding to groundgroupsDb " .. tostring(gp:getName() .. ", can shoot MLRS with guidance" )))
                                        end
                                    end
                                end
                            end
                        end    

                        --env.info((tostring(ModuleName) .. ", populate_Db: MLRS guidance " .. tostring(gp:getName() .. ", class " .. tostring(foundGuidance) )))
                    end
                    local excluded = hasGroupNameTag(groupName, AIEN.config.AIEN_xcl_tag)
                    local delegationOnly = false
                    for _, tag in ipairs(AIEN.config.AIEN_xcl_tag_delegation) do
                        if string.find(groupName, tag, 1, true) then
                            delegationOnly = true
                            break
                        end
                    end
                    local mobileAaaAttackAllowed = isMobileAaaAttackGroupName(groupName)
                    --local r = getMEroute(gp)
                    groundgroupsDb[gp:getID()] = {group = gp, class = c, n = groupName, coa = gpcoa, detection = det, threat = thr, threatmin = thrmin, tasked = false, skill = s, hasMeRoute = hasRoute, artyWpnGuidance = foundGuidance, excluded = excluded, delegationOnly = delegationOnly, mobileAaaAttackAllowed = mobileAaaAttackAllowed,
                        smokeUnits = smokeUnits, smokeRosterIncomplete = count < gp:getInitialSize() or nil}  --, route = r
                    --env.info((tostring(ModuleName) .. ", populate_Db: adding to groundgroupsDb " .. tostring(gp:getName() .. ", class " .. tostring(c) )))
                else
                    env.info((tostring(ModuleName) .. ", populate_Db: skipping group due to unable to identify class " .. tostring(gp:getName() )))
                end

                -- dismount dbs
                if AIEN.config.dismount == true and units and count > 0 then
                    for _, un in pairs(units) do
                        loadCarrierTeams(un, gpcoa)
                    end
                end
            

                -- set prevent disperse
                groupPreventDisperse(gp)
    
			end
		end
	end
	
	-- only drone units
	droneunitDb = {}	
	for i = 0, 2 do
		for _, gp in pairs(coalition.getGroups(i,0)) do -- airplane only
			if gp:isExist() then
                local c = nil
                local units, count = getGroupUnitsData(gp)
                if units and count > 0 then
                    for _, un in pairs(units) do
                        if un:hasAttribute("UAVs") then -- drone only
                            c = "UAV"
                        end
                    end
                end
                if c then
                    --env.info((tostring(ModuleName) .. ", populate_Db: adding to droneunitDb " .. tostring(gp:getName() )))
                    droneunitDb[gp:getID()] = {group = gp, class = c, n = gp:getName(), coa = gp:getCoalition(), sa = {},}
                end				
			end
		end
	end


    if AIEN.config.AIEN_debugProcessDetail and AIEN_io and AIEN_lfs then
        dumpTableAIEN("groundgroupsDb.lua", groundgroupsDb, "int")
        dumpTableAIEN("droneunitDb.lua", droneunitDb, "int")
        dumpTableAIEN("infcarrierDb.lua", infcarrierDb, "int")
        dumpTableAIEN("mountedDb.lua", mountedDb, "int")
    end
	
end




--###### FINITE STATE MACHINE LOOP #################################################################

--[[ FSM is the key element that allow this script to be as lightweight as possibile (for my low skills), cause basically make all the recurring functions to run each every "n" time instead of all-together at once every second.
    There are 2 levels of FSM:
    - 1st level is the "bigger" one that is divided in phases: each phase update a DB table, plus a fourth one that handle the artillery groups fire missions.
    - 2nd level is the "group cycle", that handle each database entry update.

    Each time a 2nd level cycle is complete, the subsequent 1st level start and at the end it will simply re-start from the first. Check AIEN.performPhaseCycle() for 1st level cycle.

]]--

-- utils
local function markPhaseActivity()
    if timer and timer.getTime then
        AIEN._phaseCycleBusyUntil = timer.getTime() + 5
    else
        AIEN._phaseCycleBusyUntil = nil
    end
end

local function phaseQueuesBusy()
    local now = timer and timer.getTime and timer.getTime() or 0
    if AIEN._phaseCycleBusyUntil and now < AIEN._phaseCycleBusyUntil then
        return true
    end
    if phase_index then
        return true
    end
    return false
end

local function getPhaseCycleDelay()
    if PHASE == "Initialization" then
        return phaseCycleTimerMin
    end
    if phaseQueuesBusy() then
        return phaseCycleTimerActive
    end
    return phaseCycleTimerIdle
end

local function scheduleNextPhaseCycle(override)
    local delay = override or getPhaseCycleDelay()
    timer.scheduleFunction(AIEN.performPhaseCycle, {}, timer.getTime() + delay)
end

local function createIterator(t)
    local ground = t == groundgroupsDb
    local cached = AIEN._groundPhaseKeys
    if ground and cached then return cached end

    local keys = {}
    for key in pairs(t) do
        keys[#keys + 1] = key
    end
    table.sort(keys)
    keys._index = {}
    for i, key in ipairs(keys) do
        keys._index[key] = i
    end
    if ground then AIEN._groundPhaseKeys = keys end
    return keys
end

local function getNextKey(keys, currentKey)
    local i = keys and keys._index and keys._index[currentKey]
    if i then
        return keys[i + 1]
    end
    return nil
end

-- 2ND LEVEL CYCLE FUNCTIONS

local function update_GROUND()
    if PHASE == "A" then -- confirm correct PHASE of performPhaseCycle
        if groundgroupsDb and next(groundgroupsDb) ~= nil then -- check that table exist and that it's not void
            if scoutCleanupPending and AIEN.scoutGroups then
                for name,_ in pairs(AIEN.scoutGroups) do
                    if not IsGroupActive(name) then AIEN.scoutGroups[name] = nil end
                end
            end
            scoutCleanupPending = false
            if not phase_index then -- escape condition from the 2nd loop!
                AIEN.changePhase()
                scheduleNextPhaseCycle()
                -- debug steps
                if AIEN.config.AIEN_debugProcessDetail and AIEN_io and AIEN_lfs then
                    dumpTableAIEN("groundgroupsDb.lua", groundgroupsDb, "int")
                end
                if AIEN.config.AIEN_debugProcessDetail then
                    env.info((tostring(ModuleName) .. ", update_GROUND: phase A completed"))
                end
            else

                local gData = groundgroupsDb[phase_index]
                if not gData then
                    phase_index = getNextKey(phase_keys, phase_index)
                    scheduleNextPhaseCycle()
                    return
                end
                local units, count = getGroupUnitsData(gData.group)
                if not groupAllowedForAI(gData.group, units, count, gData.n) then
                    phase_index = getNextKey(phase_keys, phase_index)
                    scheduleNextPhaseCycle()
                    return
                end
                local now = timer.getTime()
                local remove = false
                if gData.group then
                    if units and count > 0 then
                        markPhaseActivity()
                        -- filter under attack, SA already gained and need to focus on reactions
                        if not underAttack[phase_index] then
                            -- update/create sa
                            gData.sa = getSA(gData.group, units, gData)
                            -- check tasked
                            if gData.tasked == true and gData.taskTime then
                                local _t=AIEN.config.taskTimeout;if gData.class=="ARTY" or gData.class=="MLRS" then local base=AIEN.config.artyTaskTimeout or 0; if gData.artyWpnGuidance and gData.artyWpnGuidance>0 then _t=AIEN.config.artyTaskTimeoutGuided or base else _t=AIEN.config.artyTaskTimeoutUnguided or base end end;if now-gData.taskTime>=_t then
                                    if AIEN.config.AIEN_debugProcessDetail then
                                        env.info((tostring(ModuleName) .. ", update_GROUND, group name " .. tostring(gData.n) .. " is still tasked. Removing it"))
                                    end
                                    gData.tasked = false
                                    gData.taskTime = nil
                                end
                            end
                        else
                            local t = now - underAttack[phase_index]
                            if t > AIEN.config.underAttackTimeout then
                                underAttack[phase_index] = nil
                                if AIEN.config.AIEN_debugProcessDetail then
                                    env.info((tostring(ModuleName) .. ", update_GROUND, group name " .. tostring(gData.n) .. " removed from the under attack table"))
                                end
                            else
                                if AIEN.config.AIEN_debugProcessDetail then
                                    env.info((tostring(ModuleName) .. ", update_GROUND, group name " .. tostring(gData.n) .. " is still under attack"))
                                end
                            end
                        end
                    else
                        if AIEN.config.AIEN_debugProcessDetail then
                            env.info((tostring(ModuleName) .. ", update_GROUND, group name " .. tostring(gData.n) .. " other variables does not exist, remove true"))
                        end
                        remove = true
                    end
                else
                    if AIEN.config.AIEN_debugProcessDetail then
                        env.info((tostring(ModuleName) .. ", update_GROUND, group name " .. tostring(gData.n) .. " gData.group does not exist, remove true"))
                    end
                    remove = true
                end
                if remove == true then
                    markPhaseActivity()
                    if AIEN.config.AIEN_debugProcessDetail then
                        env.info((tostring(ModuleName) .. ", update_GROUND, group name " .. tostring(gData.n) .. " missing. Removing it"))
                    end
                    -- A despawn or a late death event can leave no live unit to resolve.
                    if gData.fireMarkers then fireMissionMarkers.clear(gData) end
                    groundgroupsDb[phase_index] = nil
                    -- Keep this phase's snapshot and rebuild it at the next boundary.
                    AIEN._groundPhaseKeys = nil
                    underAttack[phase_index] = nil
                end
                phase_index = getNextKey(phase_keys, phase_index)
                scheduleNextPhaseCycle()
            end
        else
            PHASE = "Initialization"
            if AIEN.config.AIEN_debugProcessDetail then
                env.info((tostring(ModuleName) .. ", update_GROUND, reinizializzazione dei DB, poiché groundgroupsDb sembra vuoto o inesistente!"))
            end
            scheduleNextPhaseCycle()
        end
    end
end
-- ISR update, PHASE "B"
function update_ISR() -- basically clean old ISR data
    if PHASE == "B" then -- confirm correct PHASE of performPhaseCycle
        if intelDb and next(intelDb) ~= nil then -- check that table exist and that it's not void
            if not phase_index then -- escape condition from the 2nd loop!
                AIEN.changePhase()
                scheduleNextPhaseCycle()
                -- debug steps
                if AIEN.config.AIEN_debugProcessDetail then
                    env.info((tostring(ModuleName) .. ", update_ISR: fase B completed"))
                end

            else
                local tData = intelDb[phase_index]
                if tData then
                    local now = timer.getTime()
                    markPhaseActivity()
                    --local remove = false
                    if not tData.obj or tData.obj:isExist() == false
                        or (tData.obj.isActive and tData.obj:isActive() == false)
                        or (tData.obj:getLife() or 0) <= 0 then
                        if AIEN.config.AIEN_debugProcessDetail then
                            env.info((tostring(ModuleName) .. ", update_ISR, target id " .. tostring(phase_index) .. " missing. Removing it"))
                        end
                        intelDb[phase_index] = nil
                    else
                        if tData.targeted then
                            if type(tData.targeted) == "number" then
                                local ttl = AIEN.config.targetedTimeout             -- default
                                    if tData.targeted_by == "ARTY" then                 -- see note below
                                    ttl = AIEN.config.artyTargetedTimeout           -- shorter for arty
                                    elseif tData.targeted_by == "ARTY_MOVE" then
                                    ttl = AIEN.config.artyFireLastContactThereshold or AIEN.config.artyTargetedTimeout or ttl
                                    end

                                    if now - tData.targeted >= ttl then
                                    if AIEN.config.AIEN_debugProcessDetail then
                                        env.info((tostring(ModuleName) .. ", update_ISR, target id " .. tostring(phase_index) .. " is still targeted. Removing it"))
                                    end
                                    intelDb[phase_index].targeted = nil
                                    intelDb[phase_index].targeted_by = nil
                                end
                            end
                        end
                    end
                end
                phase_index = getNextKey(phase_keys, phase_index)
                scheduleNextPhaseCycle()
            end
        else
            AIEN.changePhase()
            scheduleNextPhaseCycle()

            if AIEN.config.AIEN_debugProcessDetail then
                env.info((tostring(ModuleName) .. ", update_ISR: fase B skipped"))
            end            
        end
    end
end
-- DRONE update, PHASE "C" 
local function update_DRONE()
    if PHASE == "C" then -- confirm correct PHASE of performPhaseCycle
        if droneunitDb and next(droneunitDb) ~= nil then -- check that table exist and that it's not void
            if not phase_index then -- escape condition from the 2nd loop!
                AIEN.changePhase()
                scheduleNextPhaseCycle()
                -- debug steps
                if AIEN.config.AIEN_debugProcessDetail then
                    env.info((tostring(ModuleName) .. ", update_DRONE: fase B complete"))
                end
            else
                local dData = droneunitDb[phase_index]
                if not dData then
                    phase_index = getNextKey(phase_keys, phase_index)
                    scheduleNextPhaseCycle()
                    return
                end
                local units, count = getGroupUnitsData(dData.group)
                if not groupAllowedForAI(dData.group, units, count, dData.n) then
                    phase_index = getNextKey(phase_keys, phase_index)
                    scheduleNextPhaseCycle()
                    return
                end
                local remove = false
                if dData.group then
                    if dData.group and dData.group:isExist() == true then
                        markPhaseActivity()
                        -- update/create sa
                        if AIEN.config.AIEN_debugProcessDetail then
                            env.info((tostring(ModuleName) .. ", update_DRONE, add SA " .. tostring(dData.n)))
                        end
                        dData.sa = getSA(dData.group, units, dData)
                    else
                        remove = true
                    end
                else
                    remove = true
                end
                if remove == true then
                    markPhaseActivity()
                    if AIEN.config.AIEN_debugProcessDetail then
                        env.info((tostring(ModuleName) .. ", update_DRONE, group name " .. tostring(dData.n) .. " missing. Removing it"))
                    end
                    droneunitDb[phase_index] = nil
                end
                phase_index = getNextKey(phase_keys, phase_index)
                scheduleNextPhaseCycle()
            end
        else
            if AIEN.config.AIEN_debugProcessDetail then
                env.info((tostring(ModuleName) .. ", update_DRONE, no drone available!"))
            end
            AIEN.changePhase()
            scheduleNextPhaseCycle()
            if AIEN.config.AIEN_debugProcessDetail then
                env.info((tostring(ModuleName) .. ", update_DRONE: fase B completata"))
            end
        end
    end
end

function buildJTACFallbackReport(obj, zone, gData, now, point, life, coa, id)
    if not jtacQueue or not obj or not gData or not zone then
        return nil
    end
    if gData.coa ~= 2 then
        return nil
    end
    if life == nil then
        if not obj:isExist() then
            return nil
        end
        life = obj:getLife()
    end
    if not life or life <= 0 then
        return nil
    end
    local group = obj:getGroup()
    coa = coa or (group and group:getCoalition())
    if not group or coa == gData.coa then
        return nil
    end
    local gName = group:getName()
    if not gName then
        return nil
    end
    for _, jtac in ipairs(jtacQueue) do
        if jtac and jtac.side == gData.coa and jtac.tgtzone and jtac.tgtzone.zone == zone.zone then
            local built = jtac.tgtzone.built
            if built then
                for _, builtName in ipairs(built) do
                    if builtName == gName then
                        local cls = getGroupClass(group) or "UNKN"
                        if cls == "none" then
                            cls = "UNKN"
                        end
                        return {
                            pos = point or obj:getPoint(),
                            cls = cls,
                            record = now,
                            speed = 0,
                            life = life,
                            jtacFallback = true,
                            obj = obj,
                            coa = coa,
                            id = id or obj:getID(),
                        }
                    end
                end
            end
        end
    end
end

local function artillerySupportZoneInRange(zone, point, minRangeSq, maxRangeSq)
    local dx = math.max(zone.minX - point.x, 0, point.x - zone.maxX)
    local dz = math.max(zone.minZ - point.z, 0, point.z - zone.maxZ)
    if dx * dx + dz * dz > maxRangeSq then return false end
    local farX = math.max(math.abs(zone.minX - point.x), math.abs(zone.maxX - point.x))
    local farZ = math.max(math.abs(zone.minZ - point.z), math.abs(zone.maxZ - point.z))
    return farX * farX + farZ * farZ >= minRangeSq
end

local function hasArtillerySupportInRange(gData, now, intelCache, jtacQueueCache, jtac9Cache)
    local maxRange = gData.threat * 0.85
    local minRange = gData.threatmin and gData.threatmin * 1.05 or 0
    local minRangeSq, maxRangeSq = minRange * minRange, maxRange * maxRange
    for _, observer in ipairs(jtacQueue or {}) do
        if observer.side == gData.coa and observer.tgtzone then
            jtacQueueCache[observer.tgtzone.zone] = true
            if artillerySupportZoneInRange(observer.tgtzone._cz, gData.sa.pos, minRangeSq, maxRangeSq) then
                return true
            end
        end
    end
    for zoneName in pairs(intelActiveZones[gData.coa] or {}) do
        local active = _zoneIntelIsActive(zoneName, gData.coa, now)
        intelCache[zoneName] = active
        if active and artillerySupportZoneInRange(getCustomZoneCached(zoneName), gData.sa.pos, minRangeSq, maxRangeSq) then
            return true
        end
    end
    for zoneName in pairs(jtacZones or {}) do
        if artillerySupportZoneInRange(getCustomZoneCached(zoneName), gData.sa.pos, minRangeSq, maxRangeSq) then
            local active = AIEN.JTAC9line_isActive(zoneName, gData.coa)
            jtac9Cache[zoneName] = active
            if active then return true end
        end
    end
    for name in pairs(AIEN.scoutGroups or {}) do
        local group = Group.getByName(name)
        if group and group:isExist() and group:getCoalition() == gData.coa and group:getUnit(1) then
            return true
        end
    end
    return false
end

-- ARTY update, PHASE "D"
    function update_ARTY()
        if PHASE == "D" then -- confirm correct PHASE of performPhaseCycle
            if groundgroupsDb and next(groundgroupsDb) ~= nil then -- check that table exist and that it's not void
                if not phase_index or AIEN.config.firemissions == false then -- escape condition from the 2nd loop!
                    AIEN.changePhase()
                    scheduleNextPhaseCycle()
                    if AIEN.config.AIEN_debugProcessDetail then
                        env.info((tostring(ModuleName) .. ", update_ARTY: phase D completed or skipped"))
                    end
                else
                    if not underAttack[phase_index] then
                        local gData = groundgroupsDb[phase_index]
                        if not gData then
                            phase_index = getNextKey(phase_keys, phase_index)
                            scheduleNextPhaseCycle()
                            return
                        end
                        local now = timer.getTime()
                        local needsSupport = gData.coa == 2 or GlobalSettings.pvpEnabled == true
                        local AI_consent = true
                        if gData.coa == 2 and AIEN.config.blueAI == false then
                            AI_consent = false
                        end
                        if gData.coa == 1 and AIEN.config.redAI == false then
                            AI_consent = false
                        end
                        local remove = false

                        if AI_consent == true then
                            if gData.tasked and gData.n:find("^CTLD_") then
                                local base = AIEN.config.artyTaskTimeout or 0
                                local timeout = base
                                if (gData.class == "ARTY" or gData.class == "MLRS") then
                                    if gData.artyWpnGuidance and gData.artyWpnGuidance > 0 then
                                        timeout = AIEN.config.artyTaskTimeoutGuided or base
                                    else
                                        timeout = AIEN.config.artyTaskTimeoutUnguided or base
                                    end
                                end
                                if timeout > 0 then
                                    local age = now - (gData.taskTime or 0)
                                    if age >= timeout then
                                        gData.tasked = false
                                        gData.taskTime = nil
                                        if AIEN.config.AIEN_debugProcessDetail then
                                            env.info("ARTY_RESET "..gData.n)
                                        end
                                    end
                                end
                            end
                            if gData.tasked == false and (gData.class == "MLRS" or gData.class == "ARTY") then
                                local units, count = getGroupUnitsData(gData.group)
                                if not groupAllowedForAI(gData.group, units, count, gData.n) then
                                    phase_index = getNextKey(phase_keys, phase_index)
                                    scheduleNextPhaseCycle()
                                    return
                                end
                                -- if AIEN.config.AIEN_debugProcessDetail then
                                --     env.info("ARTY_ELIG "..gData.n.." cls="..gData.class.." thr="..tostring(gData.threat))
                                -- end
                                if gData.group and gData.group:isExist() == true and gData.threat then
                                    if not (gData.sa and gData.sa.pos) then
                                        gData.sa = getSA(gData.group, units, gData) or gData.sa
                                        if not (gData.sa and gData.sa.pos) then
                                            local u = gData.group:getUnit(1)
                                            if u then gData.sa = gData.sa or {}; gData.sa.pos = u:getPoint() end
                                        end
                                    end
                                    if gData.sa and gData.sa.pos then
                                    markPhaseActivity()
                                    local cycleTime = timer.getTime()
                                    -- check ammo
                                    local ammoAvail = 0
                                    for _, uData in pairs(units) do
                                        local ammoTbl = uData:getAmmo()
                                        if ammoTbl then
                                            local aData = ammoTbl[1]
                                            if aData ~= nil then
                                                ammoAvail = ammoAvail + aData.count
                                            end
                                        end
                                    end
                                    local roundsToFire = ammoAvail > 30 and 30 or ammoAvail

                                    if roundsToFire > 0 then
                                        -- check targets
                                        local firePoint = nil
                                        local targetId  = nil
                                        local bestReport = nil
                                        local candidates = {}
                                        local guided = (gData.artyWpnGuidance or 0) > 0
                                        local _volume = {
                                            id = world.VolumeType.SPHERE,
                                            params = {
                                                point = gData.sa.pos,
                                                radius = gData.threat*0.85,
                                            },
                                        }

                                        local curPri = 0
                                        local scoutCache = {}
                                        local intelCache = {}
                                        local jtac9Cache = {}
                                        local jtacQueueCache = {}
                                        local queueGroupClassCache = {}
                                        local _search = function(_obj)
                                            if _obj ~= nil and _obj:isExist() then
                                                local objCoalition = _obj:getCoalition()
                                                if objCoalition == gData.coa then return end
                                                if _obj.isActive and _obj:isActive() == false then
                                                    local objId = _obj:getID()
                                                    if objId and intelDb[objId] then
                                                        intelDb[objId] = nil
                                                    end
                                                    return
                                                end
                                                local life = _obj:getLife()
                                                if not life or life <= 0 then
                                                    local objId = _obj:getID()
                                                    if intelDb[objId] then
                                                        intelDb[objId] = nil
                                                    end
                                                    return
                                                end
                                                local p = _obj:getPoint()
                                                local distance = getDist(gData.sa.pos, p)
                                                if distance > gData.threat * 0.85 then
                                                    return
                                                end
                                                if gData.threatmin and distance < gData.threatmin * 1.05 then
                                                    return
                                                end 

                                                local objId = _obj:getID()
                                                local report = intelDb[objId]
                                                local zTgt   = getArtilleryTargetZone(objId, p)
                                                local jtacOK = false
                                                local jtacSrc = nil
                                                local scoutActive = false
                                                local jtac9Active = false
                                                --if report and (report.cls == "ARTY" or report.cls == "SAM") then
                                                    --jtacOK = true
                                                    --jtacSrc = "cls"
                                               -- else
                                                    if zTgt then
                                                        local queueCached = jtacQueueCache[zTgt.zone]
                                                        if queueCached == nil then
                                                            queueCached = false
                                                            if jtacQueue then
                                                                for _,d in ipairs(jtacQueue) do
                                                                    if (not needsSupport or d.side == gData.coa) and d.tgtzone and d.tgtzone.zone == zTgt.zone then
                                                                        queueCached = true
                                                                        break
                                                                    end
                                                                end
                                                            end
                                                            jtacQueueCache[zTgt.zone] = queueCached
                                                        end
                                                        if queueCached then
                                                            jtacOK = true
                                                            jtacSrc = "queue"
                                                        end
                                                    end
                                                    if zTgt and not jtacOK then
                                                        local scoutCached = scoutCache[zTgt.zone]
                                                        if scoutCached == nil then
                                                            scoutCached = AIEN.isScoutActiveForZone(zTgt.zone, gData.coa)
                                                            scoutCache[zTgt.zone] = scoutCached
                                                        end
                                                        scoutActive = scoutCached
                                                        local cached = jtac9Cache[zTgt.zone]
                                                        if cached == nil then
                                                            cached = AIEN.JTAC9line_isActive(zTgt.zone, gData.coa)
                                                            jtac9Cache[zTgt.zone] = cached
                                                        end
                                                        jtac9Active = cached
                                                    end
                                                    if not jtacOK and jtac9Active then jtacOK = true jtacSrc = "9line" end
                                                    if not jtacOK and scoutActive then jtacOK = true jtacSrc = "scout" end
                                                    if needsSupport and not jtacOK and zTgt then
                                                        local intelActive = intelCache[zTgt.zone]
                                                        if intelActive == nil then
                                                            intelActive = _zoneIntelIsActive(zTgt.zone, gData.coa, now)
                                                            intelCache[zTgt.zone] = intelActive
                                                        end
                                                        if intelActive then
                                                            jtacOK = true
                                                            jtacSrc = "intel"
                                                        end
                                                    end
                                                --end
                                                if scoutActive and jtacSrc ~= "queue" then
                                                    if report then
                                                        report.pos = p
                                                        report.record = now
                                                        report.life = life
                                                        report.speed = 0
                                                        report.obj = _obj
                                                        report.coa = objCoalition
                                                        report.id = objId
                                                        report.jtacFallback = false
                                                    else
                                                        local grp = _obj:getGroup()
                                                        local cls = grp and queueGroupClassCache[grp.id_]
                                                        if grp and cls == nil then
                                                            cls = getGroupClass(grp) or false
                                                            queueGroupClassCache[grp.id_] = cls
                                                        end
                                                        cls = cls or getUnitClass(_obj) or "UNKN"
                                                        if cls == "none" then cls = "UNKN" end
                                                        report = { pos = p, cls = cls, record = now, speed = 0, life = life, jtacFallback = false, obj = _obj, coa = objCoalition, id = objId }
                                                    end
                                                    intelDb[objId] = report
                                                    if AIEN.config.AIEN_debugProcessDetail then
                                                        env.info("ARTY_JTAC "..gData.n.." seeded/refresh ".._obj:getName().." via scout")
                                                    end
                                                end
                                                if jtac9Active and not scoutActive and jtacSrc ~= "queue" then
                                                    if report then
                                                        report.pos = p
                                                        report.record = now
                                                        report.life = life
                                                        report.speed = 0
                                                        report.obj = _obj
                                                        report.coa = objCoalition
                                                        report.id = objId
                                                        report.jtacFallback = false
                                                    else
                                                        local grp = _obj:getGroup()
                                                        local cls = grp and queueGroupClassCache[grp.id_]
                                                        if grp and cls == nil then
                                                            cls = getGroupClass(grp) or false
                                                            queueGroupClassCache[grp.id_] = cls
                                                        end
                                                        cls = cls or getUnitClass(_obj) or "UNKN"
                                                        if cls == "none" then cls = "UNKN" end
                                                        report = { pos = p, cls = cls, record = now, speed = 0, life = life, jtacFallback = false, obj = _obj, coa = objCoalition, id = objId }
                                                    end
                                                    intelDb[objId] = report
                                                    if AIEN.config.AIEN_debugProcessDetail then
                                                        env.info("ARTY_JTAC "..gData.n.." seeded/refresh ".._obj:getName().." via 9line")
                                                    end
                                                end
                                                if (not report) and jtacOK and jtacSrc == "scout" then
                                                    local grp = _obj:getGroup()
                                                    local cls = grp and queueGroupClassCache[grp.id_]
                                                    if grp and cls == nil then
                                                        cls = getGroupClass(grp) or false
                                                        queueGroupClassCache[grp.id_] = cls
                                                    end
                                                    cls = cls or getUnitClass(_obj) or "UNKN"
                                                    if cls == "none" then cls = "UNKN" end
                                                    report = { pos = p, cls = cls, record = now, speed = 0, life = life, jtacFallback = false, obj = _obj, coa = objCoalition, id = objId }
                                                    intelDb[objId] = report
                                                    if AIEN.config.AIEN_debugProcessDetail then
                                                        env.info("ARTY_JTAC "..gData.n.." seeded ".._obj:getName().." via scout")
                                                    end
                                                end
                                                if jtacSrc == "queue" or jtacSrc == "intel" then
                                                    local grp = _obj:getGroup()
                                                    local gName = grp and grp:getName()
                                                    local inBuilt = false
                                                    if zTgt and zTgt.built and gName then
                                                        for _, builtName in pairs(zTgt.built) do
                                                            if builtName == gName then
                                                                inBuilt = true
                                                                break
                                                            end
                                                        end
                                                    end
                                                    if not inBuilt then
                                                        if jtacSrc == "queue" then intelDb[objId] = nil end
                                                        return
                                                    end
                                                    local cls = queueGroupClassCache[grp.id_]
                                                    if cls == nil then
                                                        cls = getGroupClass(grp) or false
                                                        queueGroupClassCache[grp.id_] = cls
                                                    end
                                                    cls = cls or getUnitClass(_obj) or "UNKN"
                                                    if cls == "none" then cls = "UNKN" end
                                                    report = report or {}
                                                    report.pos = p
                                                    report.cls = cls
                                                    report.record = now
                                                    report.speed = 0
                                                    report.life = life
                                                    report.jtacFallback = true
                                                    report.obj = _obj
                                                    report.coa = objCoalition
                                                    report.id = objId
                                                    intelDb[objId] = report
                                                end
                                                if report and report.targeted == nil and (not needsSupport or jtacOK) then
                                                    local lastContact = now - (report.record or now)
                                                    if lastContact < AIEN.config.artyFireLastContactThereshold then
                                                        local timeFactor = (AIEN.config.artyFireLastContactThereshold-lastContact)/AIEN.config.artyFireLastContactThereshold
                                                        local pri = (classPriority[report.cls] or 0.5) * timeFactor
                                                        local candidate = {pos = report.pos, pri = pri, order = #candidates + 1, report = report, obj = report.obj, cls = report.cls}
                                                        if guided then
                                                            if getDangerClose(report.pos, gData.coa) == false then
                                                                if pri > curPri then
                                                                    curPri   = pri
                                                                    firePoint = report.pos
                                                                    targetId  = report.cls
                                                                    bestReport = report
                                                                end
                                                                candidates[#candidates+1] = candidate
                                                            elseif AIEN.config.AIEN_debugProcessDetail then
                                                                env.info((tostring(ModuleName) .. ", update_ARTY, target skipped for danger close"))
                                                            end
                                                        else
                                                            candidates[#candidates+1] = candidate
                                                        end
                                                    end
                                                    if AIEN.config.AIEN_debugProcessDetail then
                                                        env.info("ARTY_SCAN "..gData.n.." sees ".._obj:getName()..
                                                        " cls="..tostring((report and report.cls) or "nil")..
                                                        " pri="..string.format("%.2f",curPri))
                                                    end
                                                end
                                            end
                                        end
                                        if not needsSupport or hasArtillerySupportInRange(gData, now, intelCache, jtacQueueCache, jtac9Cache) then
                                            world.searchObjects(Object.Category.UNIT, _volume, _search)
                                        end
                                        local movingSkip = false
                                        local movingReport = nil
                                        local candidatesSorted = false
                                        local maxSpeed = AIEN.config.artyTargetMaxSpeed or 0
                                        if not guided then
                                            local selected, movingCandidate
                                            selected, movingCandidate, movingSkip = selectUnguidedArtilleryCandidate(candidates, gData.coa, maxSpeed)
                                            if movingCandidate then
                                                movingReport = movingCandidate.report
                                                movingReport.targeted = cycleTime
                                                movingReport.targeted_by = "ARTY_MOVE"
                                                movingReport.record = now
                                            end
                                            if selected then
                                                curPri = selected.pri
                                                firePoint = selected.pos
                                                targetId = selected.cls
                                                bestReport = selected.report
                                            end
                                        else
                                            if firePoint and bestReport and bestReport.obj and bestReport.obj:isExist() and maxSpeed > 0 then
                                                local v = vecmag(bestReport.obj:getVelocity()) or 0
                                                if v > maxSpeed then
                                                    movingSkip = true
                                                    movingReport = bestReport
                                                    firePoint = nil
                                                    bestReport.targeted = cycleTime
                                                    bestReport.targeted_by = "ARTY_MOVE"
                                                    bestReport.record = now
                                                end
                                            end
                                            if movingSkip and candidates and #candidates > 0 then
                                                table.sort(candidates, function(a,b) return a.pri > b.pri end)
                                                candidatesSorted = true
                                                for _, c in ipairs(candidates) do
                                                    local rep = c.report
                                                    if rep and rep ~= movingReport then
                                                        local robj = c.obj
                                                        if not (maxSpeed > 0 and robj and robj:isExist() and (vecmag(robj:getVelocity()) or 0) > maxSpeed) then
                                                            firePoint = c.pos
                                                            bestReport = rep
                                                            targetId = c.cls
                                                            movingSkip = false
                                                            break
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                        if firePoint and bestReport then
                                            bestReport.targeted = cycleTime
                                            bestReport.targeted_by = "ARTY"
                                        end
                                        if movingSkip and AIEN.config.message_feed then
                                            local cooldown = AIEN.config.artyFireLastContactThereshold or 180
                                            if not gData.lastMoveSkipMsg or (cycleTime - gData.lastMoveSkipMsg) >= cooldown then
                                                queueAIENArtilleryMovingTargetMessage(gData)
                                                gData.lastMoveSkipMsg = cycleTime
                                            end
                                        end
                                        -- issuing mission
                                        if firePoint then
                                            if AIEN.config.AIEN_debugProcessDetail then
                                                env.info((tostring(ModuleName) .. ", update_ARTY, suitable target found for : " .. tostring(gData.n) .. ": " .. tostring(targetId) .. " via=" .. tostring((bestReport and bestReport.jtacFallback) and "zoneBuilt" or "intel") .. ", will fire " .. tostring(roundsToFire) .. " rounds"))
                                            end
                                            gData.tasked   = true
                                            gData.taskTime = cycleTime
                                            local description = targetId and ("Target is " .. targetId) or nil
                                            local isSAM = (targetId == "SAM" or targetId == "MANPADS" or targetId == "AAA")
                                            local qty    = guided and 1 or (isSAM and 10 or roundsToFire)
                                            local radius = isSAM and 10 or nil
                                            bestReport.artyGroupId = nil
                                            bestReport.artyTaskTime = nil
                                            if guided and #candidates > 0 then
                                                if candidatesSorted then
                                                    for i = 2, #candidates do
                                                        if candidates[i - 1].pri == candidates[i].pri then
                                                            candidatesSorted = false
                                                            break
                                                        end
                                                    end
                                                end
                                                if not candidatesSorted then
                                                    table.sort(candidates, function(a,b) return a.pri > b.pri end)
                                                end
                                                local k = math.min(6, math.max(1, roundsToFire), #candidates)
                                                local ctrl = gData.group and gData.group:getController(); if ctrl then for j=1,math.min(6, roundsToFire) do ctrl:popTask() end end
                                                local missionMarks
                                                for i = 1, k do
                                                    candidates[i].report.targeted = cycleTime
                                                    candidates[i].report.targeted_by = "ARTY"
                                                    missionMarks = groupfireAtPoint({gData.group, candidates[i].pos, 1, description, radius, owner=gData, marks=missionMarks}) or missionMarks
                                                end
                                            else
                                                bestReport.artyGroupId = gData.group:getID()
                                                bestReport.artyTaskTime = cycleTime
                                                popArtilleryTask(gData.group)
                                                groupfireAtPoint({gData.group, firePoint, qty, description, radius, owner=gData})
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                phase_index = getNextKey(phase_keys, phase_index)
                scheduleNextPhaseCycle()
            end
        else
            PHASE = "Initialization"
            if AIEN.config.AIEN_debugProcessDetail then
                env.info((tostring(ModuleName) .. ", update_ARTY, reinizializzazione dei DB, poiché groundgroupsDb sembra vuoto o inesistente!"))
            end
            scheduleNextPhaseCycle()
        end
    end
end

-- INITIATIVE update, PHASE "E"
local function update_TACTICAL()
    if PHASE == "E" then -- confirm correct PHASE of performPhaseCycle
        AIEN.changePhase()
        scheduleNextPhaseCycle()
        -- if AIEN.config.AIEN_debugProcessDetail then
        --     env.info((tostring(ModuleName) .. ", update_INITIATIVE: phase E completed or skipped. movingGroups: " .. tostring(movingGroups) .. ", max allowed: " .. tostring(AIEN.config.maxGroupInMovement)))
        -- end       
    end
end

-- INITIATIVE update, PHASE "F"
local function update_INITIATIVE()
    if map == "Kola" then AIEN.changePhase() scheduleNextPhaseCycle() return end
    if PHASE == "F" then -- confirm correct PHASE of performPhaseCycle
        if groundgroupsDb and next(groundgroupsDb) ~= nil then -- check that table exist and that it's not void
            if not phase_index or AIEN.config.initiative == false or movingGroups >= AIEN.config.maxGroupInMovement then -- escape condition from the 2nd loop!
                if AIEN.config.AIEN_debugProcessDetail then
                    env.info((tostring(ModuleName) .. ", update_INITIATIVE: phase F completed or skipped. movingGroups: " .. tostring(movingGroups) .. ", max allowed: " .. tostring(AIEN.config.maxGroupInMovement)))
                end                
                AIEN.changePhase()
                scheduleNextPhaseCycle()
            else
                if not underAttack[phase_index] then -- skip if group is under attack
                    local gData = groundgroupsDb[phase_index]
                    if gData and gData.hasMeRoute == false
                    and (gData.class == "MBT" or gData.class == "ATGM" or gData.class == "IFV" or gData.class == "APC" or gData.class == "RECCE")
                    and not AIEN.isBlueSamReactionProtected(gData.group) then

                        local otherCoa = nil
                        local AI_consent = true
                        if gData.coa == 2 and AIEN.config.blueAI == false then
                            AI_consent = false
                            otherCoa = 1
                        end
                        if gData.coa == 1 and AIEN.config.redAI == false then
                            AI_consent = false
                            otherCoa = 2
                        end                
                        local remove = false
                        
                        if AI_consent == true and not gData.excluded and not gData.delegationOnly then -- both coalition AI should be on and group exclusion tag shouldn't be there
                            if gData.group then
                                if gData.group and gData.group:isExist() == true then
                                    markPhaseActivity()
                                    if gData.sa and gData.sa.pos then
                                        if gData.tasked == false then
                                            if gData.class == "MBT" or gData.class == "ATGM" or gData.class == "IFV" or gData.class == "APC" or gData.class == "RECCE" then -- find another way for indirect fire groups?
                                                --if AIEN.config.AIEN_debugProcessDetail then
                                                --    env.info((tostring(ModuleName) .. ", update_INITIATIVE: group " .. tostring(gData.n) .. " is in contact with enemy, evaluating direct threat"))
                                                --end  

                                                local currentStrength = nil
                                                if gData.sa and gData.sa.targets and next(gData.sa.targets) ~= nil then
                                                    local currentUnits, currentCount = getGroupUnitsData(gData.group)
                                                    if currentUnits and currentCount > 0 then
                                                        currentStrength = groupStatus(gData.group, currentUnits)
                                                    end
                                                end
                                                if currentStrength and currentStrength > 3 then
                                                    if gData.sa.targets and next(gData.sa.targets) ~= nil then

                                                        if gData.n == "Blue_MBT_2" then
                                                            dumpTableAIEN("Blue_MBT_2_targets.lua", gData.sa.targets, "int")
                                                        end

                                                        local nearestDist = AIEN.config.initiativeRange or 10000 -- default value
                                                        local nearest       = nil -- data of the group in groundgroupsDb, not the object

                                                        for tId, tData in pairs(gData.sa.targets) do

                                                            -- if AIEN.config.AIEN_debugProcessDetail then
                                                            --     env.info((tostring(ModuleName) .. ", update_INITIATIVE: group " .. tostring(gData.n) .. "  check target: " .. tostring(tData.object:getName())))
                                                            -- end  

                                                            if tData.object and tData.object:isExist() == true then
                                                                local g = tData.object:getGroup()
                                                                local g_id = g:getID()
                                                                local e = groundgroupsDb[g_id]

                                                                if e and e.sa and e.sa.pos then
                                                                    local d = getDist(gData.sa.pos, e.sa.pos)
                                                                    if AIEN.config.AIEN_debugProcessDetail then
                                                                        env.info((tostring(ModuleName) .. ", update_INITIATIVE: tgt distance " .. tostring(math.floor(d)) .. " meters"))
                                                                    end                                                                      

                                                                    if d < nearestDist then
                                                                        nearest         = e
                                                                        nearestDist     = d
                                                                        -- if AIEN.config.AIEN_debugProcessDetail then
                                                                        --     env.info((tostring(ModuleName) .. ", update_INITIATIVE: defined as nearest"))
                                                                        -- end                                                                             
                                                                    end
                                                                end
                                                            end
                                                        end

                                                        if nearest then
                                                            local nearestUnits, nearestCount = getGroupUnitsData(nearest.group)
                                                            local en_str = 5 -- default value
                                                            if nearestUnits and nearestCount > 0 then
                                                                en_str = groupStatus(nearest.group, nearestUnits)
                                                            end
                                                            local ow_str = currentStrength
                                                            
                                                            if AIEN.config.AIEN_debugProcessDetail then
                                                                env.info((tostring(ModuleName) .. ", update_INITIATIVE: group " .. tostring(gData.n) .. ":  nearest enemy group " ..  tostring(nearest.n) .. " strength: " .. tostring(en_str) .. ", own strength: " .. tostring(ow_str)))
                                                            end

                                                            if ow_str > en_str then
                                                                local vec3 = pointBetween(gData.sa.pos, nearest.sa.pos, 5000)
                                                                if AIEN.config.AIEN_debugProcessDetail then
                                                                    env.info((tostring(ModuleName) .. ", update_INITIATIVE: group " .. tostring(gData.n) .. "  found suitable destination for movement"))
                                                                end         
                                                                
                                                                local issued = moveToPoint(gData.group, vec3, 300, 100, false, "cone", true, false, false, nil, nil, "update_INITIATIVE_engage")
                                                                if issued == false then
                                                                    phase_index = getNextKey(phase_keys, phase_index)
                                                                    scheduleNextPhaseCycle()
                                                                    return
                                                                end

                                                                -- message feedback
                                                                if AIEN.config.message_feed == true then

                                                                    local lat, lon = coord.LOtoLL(vec3)
                                                                    local MGRS = coord.LLtoMGRS(coord.LOtoLL(vec3))
                                                                    if lat and lon then

                                                                        local LL_string = tostringLL(lat, lon, 0, true)
																		local MGRS_string = tostringMGRS(MGRS ,4)

																		local txt = ""
                                                                        txt = txt .. aienFormat("AIEN_INITIATIVE_MOVING_ENGAGE", "%s, C2, , we're moving to engage hasty targets, coordinates:", tostring(gData.n))
																		txt = txt .. "\n" .. tostring(MGRS_string) .. "\n" .. tostring(LL_string)
																		txt = txt .. "\n" .. aienFormat("AIEN_TARGET_IS", "target is %s", tostring(nearest.class))
                                                                        
                                                                        local vars = {"text", txt, 20, nil, nil, nil, gData.coa}

                                                                        multyTypeMessage(vars)

                                                                    end
                                                                end

                                                                local groupId, started = phase_index, timer.getTime()
                                                                gData.tasked = true
                                                                gData.taskTime = started
                                                                movingGroups = movingGroups + 1
                                                            
                                                                local originPos = { x = gData.sa.pos.x, y = gData.sa.pos.y, z = gData.sa.pos.z }
                                                                local function funcReturnToPost()
                                                                    if groundgroupsDb[groupId] ~= gData then return end
                                                                    local current = gData.reactionReturn == funcReturnToPost
                                                                    if current then gData.reactionReturn = nil end
                                                                    if gData.tasked and gData.taskTime ~= started then return end
                                                                    gData.tasked = false
                                                                    gData.taskTime = nil
                                                                    if current and not underAttack[groupId] and not gData.excluded and not gData.delegationOnly
                                                                        and gData.group:isExist() then
                                                                        moveToPoint(gData.group, originPos, 200, 10, false, nil, nil, false, false, nil, nil, "update_INITIATIVE_return")
                                                                    end
                                                                end
                                                                gData.reactionReturn = funcReturnToPost
                                                                timer.scheduleFunction(funcReturnToPost, nil, started + 480)
                                                            else
                                                                if AIEN.config.AIEN_debugProcessDetail then
                                                                    env.info((tostring(ModuleName) .. ", update_INITIATIVE: group " .. tostring(gData.n) .. " is weaker than the nearest enemy, skip initiative"))
                                                                end                                                            
                                                            end
                                                        else
                                                            if AIEN.config.AIEN_debugProcessDetail then
                                                                env.info((tostring(ModuleName) .. ", update_INITIATIVE: group " .. tostring(gData.n) .. " no suitable enemy within " .. tostring(AIEN.config.initiativeRange/1000) .. " km, skip initiative"))
                                                            end                                                      
                                                        end
                                                    else
                                                        -- if AIEN.config.AIEN_debugProcessDetail then
                                                        --     env.info((tostring(ModuleName) .. ", update_INITIATIVE: group " .. tostring(gData.n) .. " no targets identified in targets table, skip initiative"))
                                                        -- end                                                      
                                                    end
                                                else
                                                    -- if AIEN.config.AIEN_debugProcessDetail then
                                                    --     env.info((tostring(ModuleName) .. ", update_INITIATIVE: group " .. tostring(gData.n) .. " gData sa not available or strenght not available, skip initiative"))
                                                    -- end  
                                                end
                                            end
                                        else
                                            if AIEN.config.AIEN_debugProcessDetail then
                                                env.info((tostring(ModuleName) .. ", update_INITIATIVE: group " .. tostring(gData.n) .. " is already tasked, skip initiative"))
                                            end  
                                        end                                            
                                    else
                                        if AIEN.config.AIEN_debugProcessDetail then
                                            env.info((tostring(ModuleName) .. ", update_INITIATIVE: group " .. tostring(gData.n) .. " SA not available"))
                                        end                                        
                                    end
                                else
                                    if AIEN.config.AIEN_debugProcessDetail then
                                        env.info((tostring(ModuleName) .. ", update_INITIATIVE: group " .. tostring(gData.n) .. " not available"))
                                    end
                                end
                            end
                        end
                    end
                else
                    if AIEN.config.AIEN_debugProcessDetail then
                        env.info((tostring(ModuleName) .. ", update_INITIATIVE: group is under attack, skip initiative"))
                    end                      
                end
                phase_index = getNextKey(phase_keys, phase_index)
                scheduleNextPhaseCycle()
            end
        else
            PHASE = "Initialization"
            if AIEN.config.AIEN_debugProcessDetail then
                env.info((tostring(ModuleName) .. ", update_ARTY, reinizializzazione dei DB, poiché groundgroupsDb sembra vuoto o inesistente!"))
            end
            scheduleNextPhaseCycle()
        end
    end
end

-- 1ST LEVEL CYCLE FUNCTIONS

function AIEN.changePhase()
    if PHASE == "Initialization" then -- udpate terrain data
        PHASE = "A"
        scoutCleanupPending = true
        if AIEN.config.AIEN_debugProcessDetail then
            env.info((tostring(ModuleName) .. ", AIEN.changePhase, new PHASE: " .. tostring(PHASE)))
        end    

    elseif PHASE == "A" then -- udpate terrain data
        PHASE = "B"
        phase_keys = nil
        phase_keys = createIterator(intelDb) -- focus phase_keys on intelDb
        phase_index = phase_keys[1]
        if AIEN.config.AIEN_debugProcessDetail then
            env.info((tostring(ModuleName) .. ", AIEN.changePhase, new PHASE: " .. tostring(PHASE)))
        end

    elseif PHASE == "B" then
        PHASE = "C"
        phase_keys = nil
        phase_keys = createIterator(droneunitDb) -- focus phase_keys on droneunitDb
        phase_index = phase_keys[1]
        if AIEN.config.AIEN_debugProcessDetail then
            env.info((tostring(ModuleName) .. ", AIEN.changePhase, new PHASE: " .. tostring(PHASE)))
        end

    elseif PHASE == "C" then
        PHASE = "D"
        resetArtilleryTargetZoneCache()
        phase_keys = nil
        phase_keys = createIterator(groundgroupsDb) -- focus phase_keys on groundgroupsDb
        phase_index = phase_keys[1]
        if AIEN.config.AIEN_debugProcessDetail then
            env.info((tostring(ModuleName) .. ", AIEN.changePhase, new PHASE: " .. tostring(PHASE)))
        end
        
    elseif PHASE == "D" then
        PHASE = "E"
        resetArtilleryTargetZoneCache()
        phase_keys = nil
        phase_index = 0 -- phase E has no iterator; keep the active scheduler cadence until phase F
        if AIEN.config.AIEN_debugProcessDetail then
            env.info((tostring(ModuleName) .. ", AIEN.changePhase, new PHASE: " .. tostring(PHASE)))
        end          

    elseif PHASE == "E" then
        PHASE = "F"
        phase_keys = nil
        phase_keys = createIterator(groundgroupsDb) -- focus phase_keys on groundgroupsDb
        phase_index = phase_keys[1]
        if AIEN.config.AIEN_debugProcessDetail then
            env.info((tostring(ModuleName) .. ", AIEN.changePhase, new PHASE: " .. tostring(PHASE)))
        end           
    
    elseif PHASE == "F" then
        PHASE = "Z" -- LAST STEP
        AIEN.changePhase()

    elseif PHASE == "Z" then

        if AIEN.config.AIEN_debugProcessDetail then
            env.info((tostring(ModuleName) .. ", AIEN.changePhase: movingGroups reset. Value was: " .. tostring(movingGroups) .. ", max allowed: " .. tostring(AIEN.config.maxGroupInMovement)))
        end        
        movingGroups = 0 -- reset movingGroups counter        

        PHASE = "A"
        scoutCleanupPending = true
        phase_keys = nil
        phase_keys = createIterator(groundgroupsDb) -- focus phase_keys on groundgroupsDb
        phase_index = phase_keys[1]
        if AIEN.config.AIEN_debugProcessDetail then
            env.info((tostring(ModuleName) .. ", AIEN.changePhase, new PHASE: " .. tostring(PHASE)))
        end


    end
end

function AIEN.performPhaseCycle()

    if PHASE == "Initialization" then
        populate_Db()
        phase_keys = nil
        phase_keys = createIterator(groundgroupsDb) -- focus phase_keys on groundgroupsDb
        phase_index = phase_keys[1]        
        AIEN.changePhase()
        scheduleNextPhaseCycle()

    elseif PHASE == "A" then
        update_GROUND()

    elseif PHASE == "B" then
        update_ISR()

    elseif PHASE == "C" then
        update_DRONE()

    elseif PHASE == "D" then
        update_ARTY()

    elseif PHASE == "E" then
        update_TACTICAL()      

    elseif PHASE == "F" then
        update_INITIATIVE()   

    end
end

--###### EVENT HANDLER FUNCTIONS ###################################################################

local function reactionProximity(data, position, attackerPos)
    local range = data.sa.rng or 1500
    if data.class == "ARTY" or data.class == "MLRS" then
        range = data.threatmin or range
    end
    return getDist(attackerPos, position) < range and 1 or 0
end

local reactionRoamRange = 0.6 * 1852

local function reactionNeighbourAllowed(lead, name)
    -- The lead stands in for a directly hit vehicle. Tags can change after registration.
    return lead:isActive() and lead:hasAttribute("Vehicles")
        and not hasGroupNameTag(name, AIEN.config.AIEN_xcl_tag)
        and not hasGroupNameTag(name, AIEN.config.AIEN_xcl_tag_delegation)
end

local function getReactionRoamCandidate(zoneObj, excludeGroupName, side, origin, hitTime, maxSq)
    local best, bestId, bestSlot, bestSq
    local cooldownCutoff = hitTime - AIEN.config.reactionRoamGroupCooldown
    local checkZoneFilter = AIEN.config.AIEN_zoneFilter and AIEN.config.AIEN_zoneFilter ~= ""
    local templates = _DATABASE.Templates.Groups
    for slot, name in pairs(zoneObj.built) do
        if name ~= excludeGroupName then
            -- A template may be missing or stale after a group is replaced.
            local row = templates[name]
            local id = row and row.Template and row.Template.groupId
            local data = id and groundgroupsDb[id]
            if not data or data.n ~= name or not data.group:isExist() or data.group:getName() ~= name then
                local group = Group.getByName(name)
                id = group and group:isExist() and group:getID()
                data = id and groundgroupsDb[id]
            end

            if data and data.n == name and data.coa == side and data.tasked == false and not underAttack[id]
                and not data.excluded and not data.delegationOnly and data.sa and data.sa.pos
                and not data.neighbourReactionPending and (not data.neighbourReactionAt or data.neighbourReactionAt <= cooldownCutoff)
                and data.class ~= "SAM" and data.class ~= "SAML" and data.class ~= "SAMC"
                and data.class ~= "SHORAD" and data.class ~= "AAA" then
                -- Names are stable for the lifetime of the group record. Positions can change between SA updates.
                if data.neighbourNameEligible == nil then
                    data.neighbourNameEligible = isReactionRoamEligibleGroupName(name) and not isDismountedGroupName(name)
                end
                local lead = data.neighbourNameEligible and data.group:getUnit(1)
                if lead and lead:isExist() and lead:getLife() > 0 then
                    local pos = lead:getPoint()
                    local distSq = (origin.x - pos.x)^2 + (origin.z - pos.z)^2
                    if distSq <= maxSq and (not bestSq or distSq < bestSq or (distSq == bestSq and name < best.n))
                        and UTILS.VecNorm(lead:getVelocity() or {x = 0, y = 0, z = 0}) < 1
                        and reactionNeighbourAllowed(lead, name)
                        and bc:getZoneOfPoint(pos) == zoneObj and (not checkZoneFilter or groupInZone(data.group, pos)) then
                        best, bestId, bestSlot, bestSq = data, id, slot, distSq
                    end
                end
            end
        end
    end
    return best, bestId, bestSlot, bestSq
end

local function maybeReactionRoamZone(zone, hitName, side, origin, shooter, attackerPos, category, rankReactions, hitTime)
    if not zone or not zone.built or not zone.active or zone.suspended or zone.side ~= side or not zone.zone then return end
    local edgeChance = AIEN.config.reactionRoamChance
    if edgeChance <= 0 then return end
    local maxSq = reactionRoamRange * reactionRoamRange
    local locks = reactionRoamZoneLocks[zone.zone]
    if locks and isReactionRoamAreaLocked(locks, origin, hitTime, maxSq) then return end
    local bonus = 25
    local roll = math.random(1, 100)
    if roll > edgeChance + bonus then return end

    local data, id, slot, distSq = getReactionRoamCandidate(zone, hitName, side, origin, hitTime, maxSq)
    if not data then return end
    if roll > edgeChance then
        local chance = edgeChance + bonus * (1 - math.sqrt(distSq) / reactionRoamRange)
        if roll > math.floor(chance + 0.5) then return end
    end

    local group = data.group
    if not locks then
        locks = {}
        reactionRoamZoneLocks[zone.zone] = locks
    end
    -- Distant hits can still share a nearest group while their reaction areas overlap.
    locks[origin] = true
    data.neighbourReactionPending = origin
    timer.scheduleFunction(function()
        locks[origin] = nil
        if data.neighbourReactionPending ~= origin then return end
        data.neighbourReactionPending = nil
        if AIEN.config.reactions ~= true or AIEN.config.redAI == false then return end
        if not zone.active or zone.suspended or zone.side ~= side or zone.built[slot] ~= data.n then return end
        if groundgroupsDb[id] ~= data or not data.sa or not data.sa.pos or data.tasked or underAttack[id] or data.excluded or data.delegationOnly then return end
        if not group:isExist() or group:getName() ~= data.n or group:getCoalition() ~= side then return end
        local lead = group:getUnit(1)
        if not lead or not lead:isExist() or lead:getLife() <= 0 or not reactionNeighbourAllowed(lead, data.n) then return end
        if UTILS.VecNorm(lead:getVelocity() or {x = 0, y = 0, z = 0}) >= 1 then return end
        local pos = lead:getPoint()
        if (pos.x - origin.x)^2 + (pos.z - origin.z)^2 > maxSq or bc:getZoneOfPoint(pos) ~= zone then return end
        if AIEN.config.AIEN_zoneFilter and AIEN.config.AIEN_zoneFilter ~= "" and not groupInZone(group, pos) then return end

        local controller = group:getController()
        if not controller then return end
        local detected = shooter and shooter:isExist() and controller:isTargetDetected(shooter)
        local close = shooter and attackerPos and reactionProximity(data, pos, attackerPos) or 0
        local actions = rankReactions(data, data.n, data.sa.cls or data.class, lead:hasAttribute("Armored vehicles"), detected, close, 0, true)

        locks[origin] = true
        data.neighbourReactionPending = origin
        local started
        local function neighbourCurrent()
            local ownsReaction = started and data.neighbourReactionAt == started or data.neighbourReactionPending == origin
            return ownsReaction and groundgroupsDb[id] == data and not data.tasked and not underAttack[id]
                and not data.excluded and not data.delegationOnly and group:isExist()
                and zone.active and not zone.suspended and zone.side == side and zone.built[slot] == data.n
                and AIEN.config.reactions == true and AIEN.config.redAI ~= false
                and lead:isExist() and reactionNeighbourAllowed(lead, data.n)
        end
        local function complete(reacted)
            if locks[origin] ~= true then return end
            if reacted and data.neighbourReactionPending == origin and groundgroupsDb[id] == data and not underAttack[id] then
                started = timer.getTime()
                data.neighbourReactionAt = started
                locks[origin] = started
            else
                locks[origin] = nil
            end
            if data.neighbourReactionPending == origin then data.neighbourReactionPending = nil end
        end

        local scheduled = false
        local function schedule(action, _, when, alreadyReacted)
            scheduled = true
            if alreadyReacted then complete(true) end
            timer.scheduleFunction(function()
                local outcome = action()
                if outcome ~= "waitingForSmoke" then complete(outcome == true) end
            end, nil, when)
        end
        local chosen = executeReactions(group, pos, attackerPos, actions, data.sa, data.skill, category, nil, nil, nil, neighbourCurrent, zone, data, nil, schedule)
        if not scheduled then complete(chosen ~= nil and chosen ~= false) end
    end, nil, hitTime + AIEN.config.reactionRoamStepDelay)
end

-- I believe this is self explanatory. Still, the event_hit function holds a lot on reactions and decision making. I'm sorry if it appear confuse, but currently it fits my condition XD.

    local function event_hit(unit, shooter, weapon) -- this functions run eacht time a unit gets an hit. Unit only, no statics. That's basically the core for reactions
        if not unit and not shooter then
            env.info("AIEN.event_hit: both unit and shooter nil")
            return
        end
        if AIEN.config.reactions == true then
    
            local ugrp = nil
            local unitCat = nil
            
            if unit then
                local ok, g = pcall(Unit.getGroup, unit)
                if ok and g and g:isExist() then
                    ugrp = g
                    --env.info("AIEN.event_hit: group from unit -> "..g:getName())
                end
            end
            
            if ugrp then
                local ok, c = pcall(Object.getCategory, unit)
                if ok and c then
                    --env.info("AIEN.event_hit: category from unit -> "..tostring(c))
                    unitCat = c
                end
            end
    
            if not unitCat then
                return
            end
    
            local shooterCat = pcallGetCategory(shooter)
            local shooterKnown = shooter and shooterCat == 1
            local allowUnknownShooter = SplashDamage == true and not shooterKnown
            if unitCat == 1 and (shooterKnown or allowUnknownShooter) then
    
                local vehicle       = unit:hasAttribute("Vehicles")
    
                local ground_unit   = nil
                local delegationOnly = nil
                if vehicle == true then --  or infantry == true
                    ground_unit = true
                end
    
                if ground_unit then
                    local group = ugrp
                    local groupCoalition = group:getCoalition()
                    if shooterKnown and shooter:getCoalition() == groupCoalition then return end

                    local groupName = group:getName()
                    local units = group:getUnits()
                    if groupAllowedForAI(group, units, units and #units or 0, groupName) then

                        local groupId = group:getID()
                        local AI_consent = true
                        local db_group = groundgroupsDb[groupId]
                        local allowMobileAaaReaction = db_group and db_group.mobileAaaAttackAllowed == true
                        if db_group and db_group.delegationOnly == true then
                            delegationOnly = true
                            if AIEN.config.AIEN_debugProcessDetail == true then
                                env.info(("AIEN.event_hit, S_EVENT_HIT, group delegationOnly enabled: " .. tostring(groupName) ))
                            end
                        end

    
                        -- filter for coalition
                        if groupCoalition == 2 and AIEN.config.blueAI == false then
                            AI_consent = false
                        end
                        if groupCoalition == 1 and AIEN.config.redAI == false then
                            AI_consent = false
                        end  
    
                        if AIEN.config.AIEN_debugProcessDetail == true then
                            env.info(("AIEN.event_hit, S_EVENT_HIT, coalition check return AI_consent " .. tostring(AI_consent) ))
                        end	
    
                        if AI_consent == true then
                            if AIEN.config.AIEN_zoneFilter and AIEN.config.AIEN_zoneFilter ~= "" then
                                AI_consent = groupInZone(group)
                                if AIEN.config.AIEN_debugProcessDetail == true then
                                    env.info(("AIEN.event_hit, S_EVENT_HIT, group zone check return AI_consent " .. tostring(AI_consent) ))
                                end	
                            end
                        end
                        
                        if AI_consent == true then

                            local armoured = unit:hasAttribute("Armored vehicles")
                            local position = unit:getPoint()
                            local blueSamProtected = AIEN.isBlueSamReactionProtected(group)
                            local firstHit = not underAttack[groupId]
                            local reportOnly = blueSamProtected or (db_group and AIEN._isReactionRestricted(db_group))
                            if blueSamProtected or (reportOnly and not db_group.sa) then
                                if firstHit then
                                    local attackerPos = position
                                    local attackerCategory = nil
                                    if shooterKnown then
                                        attackerPos = shooter:getPoint()
                                        local _, category = shooter:getCategory()
                                        attackerCategory = category
                                    end
                                    underAttack[groupId] = timer.getTime()
                                    executeReactions(
                                        group, position, attackerPos, reportOnlyReaction,
                                        db_group and db_group.sa, (db_group and db_group.skill) or 1,
                                        attackerCategory
                                    )
                                end
                            end
    
                            -- suppression part

                            if not blueSamProtected and shooterKnown and AIEN.config.suppression == true and armoured and not delegationOnly then
                                local suppressEffects = false
                                if shooter:hasAttribute("Air") or shooter:hasAttribute("Ships") or shooter:hasAttribute("Indirect fire") then
                                    suppressEffects = true
                                end
                                if suppressEffects == true then
                                    if AIEN.config.AIEN_debugProcessDetail == true then
                                        env.info(("AIEN.event_hit, S_EVENT_HIT, group is suppressed: " .. tostring(groupName) ))
                                    end		
                                    groupSuppress(group, groupId, db_group)
                                end
                            end
    
                            -- dismount part
                            if not blueSamProtected and shooterKnown and AIEN.config.dismount == true and not delegationOnly
                                and (groupCoalition ~= coalition.side.BLUE or GlobalSettings.pvpEnabled == true) then
                                if firstHit and (not db_group or (db_group.dismountedTeams or 0) < 2) then
                                    if shooter:hasAttribute("Ground Units") then
                                        local d = AIEN.config.infantrySearchDist
                                        local dist = getDist(shooter:getPoint(), position)
                                        if dist < d then
                                            timer.scheduleFunction(groupDeployTroop, group, timer.getTime() + aie_random(8, 15))
                                            if AIEN.config.AIEN_debugProcessDetail == true then
                                                env.info(("AIEN.event_hit, S_EVENT_HIT, distance is close, infantry dismount happens"))
                                            end	    
                                        end                            
                                    end
                                end
                            end
    
                            -- reaction part
                            local choosenAct, reportedThreat
                            if firstHit then -- if a group has already been identified as "attacked", it won't repeat all the whole process every time or it could became a freaking mess in case of multiple hits

                                if AIEN.config.AIEN_debugProcessDetail == true then
                                    env.info(("AIEN.event_hit, S_EVENT_HIT, group " .. tostring(groupName) ))
                                end					
    
                                -- retrieve SA & Controller
                                local con = group:getController()
                                if con and db_group and db_group.sa then
                                    -- Only stop a group when this first hit can run its reaction.
                                    if not reportOnly then trigger.action.groupStopMoving(group) end
    
                                    -- define if the attacker is known and and with what details
                                    local s_detected, s_visible, s_lastTime, s_type, s_distance, s_lastPos, s_lastVel, s_cat, w_cat, o_cat, s_indirect, s_close, s_fireMis, a_pos, o_cls, s_cls, o_pos
                                    w_cat       = 0
                                    s_cat       = nil
                                    s_indirect  = 0
                                    s_close     = 0
                                    s_fireMis   = 0
                                    o_cls       = db_group.sa.cls
                                    s_cls       = "UNKN"
                                    o_pos       = position
                                    
                                    -- define weapon info, used to identify arty attack
                                    if weapon and weapon:isExist() then
                                        w_cat = weapon:getDesc().category
                                        --[[-- 
                                            Weapon.Category
                                            SHELL     0
                                            MISSILE   1
                                            ROCKET    2
                                            BOMB      3
                                        --]]--
                                        if AIEN.config.AIEN_debugProcessDetail == true then
                                            env.info(("AIEN.event_hit, S_EVENT_HIT, group " .. tostring(groupName) .. ", w_cat: " .. tostring(w_cat) ))
                                        end								
                                    end
    
                                    if shooterKnown and con then
                                        if AIEN.config.AIEN_debugProcessDetail == true then
                                            env.info(("AIEN.event_hit, S_EVENT_HIT, shooter known"))
                                        end	
    
                                        -- revise a_pos
                                        a_pos = shooter:getPoint()
    
                                        -- parameters identification
                                        s_detected , s_visible , s_lastTime , s_type , s_distance , s_lastPos , s_lastVel = con:isTargetDetected(shooter)
    
                                        o_cat, s_cat = shooter:getCategory()
                                        s_cls = getUnitClass(shooter)
    
    
                                        --[[ o_cat: 
                                            UNIT    1
                                            WEAPON  2
                                            STATIC  3
                                            BASE    4
                                            SCENERY 5
                                            Cargo   6
                                        --]]--                                        
                                        
                                        --[[ s_cat: 
                                            AIRPLANE      = 0,
                                            HELICOPTER    = 1,
                                            GROUND_UNIT   = 2,
                                            SHIP          = 3,
                                            STRUCTURE     = 4
                                        --]]--
                                        
                                        -- shooter is indirect fire
                                        if shooter:hasAttribute("Indirect fire") then
                                            s_indirect = 1
                                        end
    
                                        -- shooter is close
                                        if a_pos and position then
                                            s_close = reactionProximity(db_group, position, a_pos)
                                        end      
    
                                        -- position and speed
                                        --[[ removed cause of issues with isTargetDetected function returned variables
                                        if a_pos and s_lastVel and s_lastTime then
                                            if timer.getTime() - s_lastTime < 30 and s_lastVel < 1 then
                                                s_fireMis = 1
                                            end
                                        end
                                        --]]--
                                        local rnd = math.random(1,100)
                                        if rnd > 70 then
                                            s_fireMis = 1
                                        end
    
    
                                    else -- try to address things when the shooter is unknown, based on weapon and effects
                                        if AIEN.config.AIEN_debugProcessDetail == true then
                                            env.info(("AIEN.event_hit, S_EVENT_HIT, shooter unknown"))
                                        end
                                        a_pos = position
    
                                        if w_cat then
                                            --[[-- 
                                                Weapon.Category
                                                SHELL     0
                                                MISSILE   1
                                                ROCKET    2
                                                BOMB      3
                                            --]]--
                                            if w_cat == 0 or w_cat == 2 then -- shooter is unknown, and the weapon is a shell or a rocket: artillery is possibile
                                                s_indirect = 1
                                                if AIEN.config.AIEN_debugProcessDetail == true then
                                                    env.info(("AIEN.event_hit, S_EVENT_HIT, shooter unknown but arty fire possibile"))
                                                end	 
                                            elseif w_cat == 1 or w_cat == 3 then -- shooter is unknown, and the weapon is a missile or a bomb: airborne threat is possibile
                                                s_cls = "ARBN"
                                                if AIEN.config.AIEN_debugProcessDetail == true then
                                                    env.info(("AIEN.event_hit, S_EVENT_HIT, shooter unknown but airborne fire possibile"))
                                                end	 
                                            end
    
                                        end
                                    end
    
                                    if AIEN.config.AIEN_debugProcessDetail == true then
                                        env.info(("AIEN.event_hit, S_EVENT_HIT, group " .. tostring(groupName) .. ", w_cat: " .. tostring(w_cat) ))
                                        env.info(("AIEN.event_hit, S_EVENT_HIT, group " .. tostring(groupName) .. ", s_cat: " .. tostring(s_cat) ))
                                        env.info(("AIEN.event_hit, S_EVENT_HIT, group " .. tostring(groupName) .. ", s_indirect: " .. tostring(s_indirect) ))
                                        env.info(("AIEN.event_hit, S_EVENT_HIT, group " .. tostring(groupName) .. ", s_close: " .. tostring(s_close) ))
                                        env.info(("AIEN.event_hit, S_EVENT_HIT, group " .. tostring(groupName) .. ", s_fireMis: " .. tostring(s_fireMis) ))
                                        env.info(("AIEN.event_hit, S_EVENT_HIT, group " .. tostring(groupName) .. ", o_cls: " .. tostring(o_cls) ))
                                        env.info(("AIEN.event_hit, S_EVENT_HIT, group " .. tostring(groupName) .. ", s_cls: " .. tostring(s_cls) ))
                                        env.info(("AIEN.event_hit, S_EVENT_HIT, group " .. tostring(groupName) .. ", a_pos: " .. tostring(a_pos) ))
                                    end	
    
                                    -- record the attack, for preventing phases to act for 10 mins
                                    local hitTime = timer.getTime()
                                    underAttack[groupId] = hitTime
                                    db_group.neighbourReactionAt = nil
                                    if type(db_group.neighbourReactionPending) == "table" then db_group.neighbourReactionPending = nil end
                                    if db_group.reactionReturn then db_group.reactionReturn = nil end

                                    local function rankReactions(db_group, groupName, o_cls, armoured, s_detected, s_close, s_fireMis, isNeighbour)
                                        local av_ac = {}
                                        for i, action in pairs(reactionsDb) do
                                            av_ac[i] = action
                                        end
                                        if isNeighbour then
                                            av_ac[1] = nil -- The lead was just checked and is below 1 m/s.
                                            -- Only the witness reacts. Avoid urban searches and requests for other groups.
                                            av_ac[7] = nil
                                            av_ac[8] = nil
                                            av_ac[10] = nil
                                        end

                                        -- remove not doable actions due to missin informations
                                        if s_fireMis < 1 or AI_consent == false then -- shooter position is not sufficiently recent
                                        if AIEN.config.AIEN_debugProcessDetail == true then
                                                env.info(("AIEN.event_hit, S_EVENT_HIT, s_fireMis is 0, won't be able to call fire support"))
                                            end
                                            av_ac[8] = nil
                                        end
                                        if db_group.class == "ARTY" or db_group.class == "MISSILE" or db_group.class == "MLRS" then -- group is an arty or mlrs
                                            if AIEN.config.AIEN_debugProcessDetail == true then
                                                env.info(("AIEN.event_hit, S_EVENT_HIT, ally is an arty or mlrs, won't be able to move toward the enemy"))
                                            end
                                            av_ac[5] = nil
                                        end
                                        if not a_pos or not s_detected then -- enemy position unknown
                                            if AIEN.config.AIEN_debugProcessDetail == true then
                                                env.info(("AIEN.event_hit, S_EVENT_HIT, enemy not detected, won't be able to move toward the enemy"))
                                            end
                                            av_ac[6] = nil
                                            av_ac[8] = nil
                                            av_ac[10] = nil
                                        end
                                        if not shooterKnown or not s_detected or (s_cat ~= 1 and s_cat ~= 2) then
                                            av_ac[10] = nil
                                        end
                                        if s_cat == 1 then -- shooter is helicopter
                                            if AIEN.config.AIEN_debugProcessDetail == true then
                                                env.info(("AIEN.event_hit, S_EVENT_HIT, shooter is Helo, removing less sensed decision"))
                                            end
                                            av_ac[8] = nil -- remove ground support
                                            av_ac[3] = nil -- remove disperse

                                        end
                                        if s_cat == 0 then -- shooter is airborne
                                        if AIEN.config.AIEN_debugProcessDetail == true then
                                                env.info(("AIEN.event_hit, S_EVENT_HIT, shooter is plane, removing less sensed decision"))
                                            end
                                            av_ac[6] = nil -- remove attack
                                            av_ac[8] = nil -- remove ground support
                                            av_ac[3] = nil -- remove disperse
                                            av_ac[10] = nil -- remove fire
                                        end
                                        if s_cls ~= "ARBN" then -- shooter is not airborne
                                            av_ac[9] = nil -- remove counter ADS
                                        end
                                        if not armoured then
                                            av_ac[4] = nil -- remove drop smoke
                                        end
                                        if AIEN.config.AIEN_debugProcessDetail then
                                            env.info( string.format(
                                                "%s, skill level for %s = %d",ModuleName,groupName,db_group.skill or -1))
                                        end
                                        -- filter available actions by skill
                                         local filter = db_group.skill
                                         if AIEN.config.skill_action_const == false then
                                             filter = filter * 2
                                           end
                                             for aSk, action in pairs(av_ac) do
                                             if aSk > filter then
                                                 av_ac[aSk] = nil
                                             end
                                        end
                                        if AIEN.config.AIEN_debugProcessDetail == true then
                                            local availableActions = 0
                                            for _ in pairs(av_ac) do
                                                availableActions = availableActions + 1
                                            end
                                            env.info(("AIEN.event_hit, S_EVENT_HIT, available actions " .. tostring(availableActions) ))
                                        end

                                        -- calculate points for each remaining actions
                                        local bc_ac = {}
                                        for _, aData in pairs(av_ac) do
                                            local points = 0
                                            local px1 = aData["w_cat"][w_cat] or 0
                                            local px2 = aData["s_cat"][s_cat] or 0
                                            local px3 = aData["s_indirect"][s_indirect] or 0
                                            local px4 = aData["s_close"][s_close] or 0
                                            local px5 = aData["s_fireMis"][s_fireMis] or 0
                                            local px6 = aData["o_cls"][o_cls] or 0
                                            local px7 = aData["s_cls"][s_cls] or 0

                                            points = px1 + px2 + px3 + px4 + px5 + px6 + px7
                                            if AIEN.config.AIEN_debugProcessDetail == true then
                                                --env.info(("AIEN.event_hit, S_EVENT_HIT," .. tostring(aData.name) ..  ", points for w_cat: " .. tostring(aData["w_cat"][w_cat])))
                                                --env.info(("AIEN.event_hit, S_EVENT_HIT," .. tostring(aData.name) ..  ", points for s_cat: " .. tostring(aData["s_cat"][s_cat])))
                                                --env.info(("AIEN.event_hit, S_EVENT_HIT," .. tostring(aData.name) ..  ", points for s_indirect: " .. tostring(aData["s_indirect"][s_indirect])))
                                                --env.info(("AIEN.event_hit, S_EVENT_HIT," .. tostring(aData.name) ..  ", points for s_close: " .. tostring(aData["s_close"][s_close])))
                                                --env.info(("AIEN.event_hit, S_EVENT_HIT," .. tostring(aData.name) ..  ", points for s_fireMis: " .. tostring(aData["s_fireMis"][s_fireMis])))
                                                --env.info(("AIEN.event_hit, S_EVENT_HIT," .. tostring(aData.name) ..  ", points for o_cls: " .. tostring(aData["o_cls"][o_cls])))
                                                --env.info(("AIEN.event_hit, S_EVENT_HIT," .. tostring(aData.name) ..  ", points for s_cls: " .. tostring(aData["s_cls"][s_cls])))
                                                env.info(("AIEN.event_hit, S_EVENT_HIT," .. tostring(aData.name) ..  ", points total: " .. tostring(points)))
                                            end

                                            bc_ac[#bc_ac+1] = {name = aData.name, action = aData.action, ac_function = aData.ac_function, resume = aData.resume, message = aData.message, rank = points}
                                        end
                                        table.sort(bc_ac, function(a,b)
                                            if a.rank and b.rank then
                                                return a.rank > b.rank
                                            end
                                        end)
                                        return bc_ac
                                    end

                                    local reactionRoamZone = bc:getZoneOfPoint(o_pos) or false
                                    if not reportOnly then
                                        local bc_ac = rankReactions(db_group, groupName, o_cls, armoured, s_detected, s_close, s_fireMis, false)
                                        local airSupportAttackerType = nil
                                        local airSupportPlayerName = nil
                                        if groupCoalition == coalition.side.RED and shooterKnown and s_cat == 0 then
                                            airSupportPlayerName = shooter:getPlayerName()
                                            if airSupportPlayerName then airSupportAttackerType = shooter:getTypeName() end
                                        end
                                        choosenAct, reportedThreat = executeReactions(
                                            group, o_pos, a_pos, bc_ac, db_group.sa, db_group.skill, s_cat, s_cls,
                                            airSupportAttackerType, airSupportPlayerName, nil, reactionRoamZone, db_group, units
                                        )
                                    elseif not blueSamProtected then
                                        executeReactions(
                                            group, o_pos, a_pos, reportOnlyReaction, db_group.sa, db_group.skill,
                                            s_cat, s_cls, nil, nil, nil, reactionRoamZone
                                        )
                                    end

                                    local counterBatteryDone = false
                                    if not blueSamProtected and choosenAct ~= "ac_fireMissionOnShooter" then
                                        if AIEN.config.firemissions == true then
                                            if shooterKnown and a_pos and position then
                                                if s_cat ~= 0 then
                                                    counterBatteryDone = counterBattery(position, a_pos, groupCoalition, s_cat, groupName, s_cls, reportedThreat) == true
                                                elseif AIEN.config.AIEN_debugProcessDetail == true then
                                                    env.info(("AIEN.event_hit, skipping counterBattery for airplane shooter"))
                                                end
                                            end
                                        end
                                    end

                                    local delegationTasked = false
                                    local directorResponseTasked = false

                                    if enemyPositionResponseEnabled() and groupCoalition == coalition.side.RED and shooterKnown and a_pos and s_detected
                                        and enemyPositionResponseZoneEligible(reactionRoamZone)
                                        and reactionRoamZone._aienEnemyPositionResponseAttempted ~= true then
                                        local attackerPlayerName = s_cat == 1 and shooter:getPlayerName() or nil
                                        local terrainValid = checkValidTerrainSurface(a_pos) == true
                                        local responseKind = enemyPositionResponseAttackerKind(
                                            shooterKnown,
                                            s_detected,
                                            s_cat,
                                            s_indirect,
                                            s_cls,
                                            attackerPlayerName,
                                            getDist(o_pos, a_pos),
                                            terrainValid
                                        )
                                        if responseKind then
                                            reactionRoamZone._aienEnemyPositionResponseAttempted = true
                                            if math.random(1, 100) <= AIEN_ENEMY_POSITION_RESPONSE_CHANCE then
                                                directorResponseTasked = bc:reportAIENEnemyPositionAttack(reactionRoamZone, a_pos, responseKind) == true
                                            end
                                        end
                                    end

                                    if (groupCoalition == coalition.side.RED or groupCoalition == coalition.side.BLUE) and shooterKnown and a_pos and s_detected and not counterBatteryDone and not directorResponseTasked then
                                        local delegated = false
                                        if groupCoalition == coalition.side.RED and s_cat == 1 and (o_cls == "SAM" or o_cls == "SHORAD" or o_cls == "ARTY" or o_cls == "MLRS" or (o_cls == "AAA" and allowMobileAaaReaction)) then
                                            delegated = true
                                            if AIEN.config.AIEN_debugProcessDetail == true then
                                                env.info(("AIEN.event_hit, delegation eligible, hit cls " .. tostring(o_cls)))
                                            end

                                            local z1 = reactionRoamZone
                                            if z1 and z1.built and #z1.built > 0 then
                                                if isZoneDelegationLocked(z1.zone) then
                                                    if AIEN.config.AIEN_debugProcessDetail == true then
                                                        env.info(("AIEN.event_hit, delegation skipped, zone locked: " .. tostring(z1.zone)))
                                                    end
                                                else
                                                local bestGroup1
                                                local bestGroup2
                                                local bestScore1
                                                local bestScore2
                                                local secondCandidates = {}

                                                for _, gName in ipairs(z1.built) do
                                                    local gObj = Group.getByName(gName)
                                                    if gObj and gObj:isExist() and gObj:getCoalition() == groupCoalition
                                                        and (groupCoalition ~= coalition.side.BLUE or AIEN.isBlueDelegationCandidate(gObj)) then
                                                        local candidateName = gObj:getName()
                                                        if candidateName ~= groupName and not isDismountedGroupName(candidateName) and not groupHasInfantryUnits(gObj) then
                                                            local gid = gObj:getID()
                                                            if not underAttack[gid] then
                                                                local gData = groundgroupsDb[gid]
                                                                if gData and gData.tasked == false and not AIEN._isReactionRestricted(gData) and gData.class ~= "INF" and gData.class ~= "MANPADS" and gData.sa and gData.sa.pos and gData.sa.cls and gData.sa.cls ~= "SAM" and gData.sa.cls ~= "SHORAD" and gData.sa.cls ~= "ARTY" and gData.sa.cls ~= "MLRS" and (gData.sa.cls ~= "AAA" or gData.mobileAaaAttackAllowed == true) then
                                                                    local dist = getDist(gData.sa.pos, o_pos)
                                                                    if dist < AIEN.config.supportDistance then
                                                                        local base = supportCounterAirClasses[gData.class] or 0
                                                                        if base > 0 then
                                                                            local score = base * 10000 - dist
                                                                            if gData.mobileAaaAttackAllowed == true then
                                                                                secondCandidates[#secondCandidates+1] = {group = gObj, data = gData, score = score}
                                                                            else
                                                                                if not bestScore1 or score > bestScore1 then
                                                                                    bestGroup2, bestScore2 = bestGroup1, bestScore1
                                                                                    bestGroup1, bestScore1 = gObj, score
                                                                                elseif not bestScore2 or score > bestScore2 then
                                                                                    if not bestGroup1 or gObj:getName() ~= bestGroup1:getName() then
                                                                                        bestGroup2, bestScore2 = gObj, score
                                                                                    end
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end

                                                if bestGroup1 then
                                                    local gid1 = bestGroup1:getID()
                                                    local gData1 = groundgroupsDb[gid1]
                                                    local attack1 = ac_attack(bestGroup1, gData1.sa.pos, a_pos, true, gData1.sa, gData1.skill or 1, true, z1.zone, nil, s_cat, nil, gData1)

                                                    if attack1 == true then
                                                        delegationTasked = true
                                                        delegationZoneLocks[z1.zone] = timer.getTime()
                                                        gData1.tasked = true
                                                        gData1.taskTime = timer.getTime()
                                                        underAttack[gid1] = timer.getTime()

                                                        if AIEN.config.AIEN_debugProcessDetail == true then
                                                            env.info(("AIEN.event_hit, delegation task 1: " .. tostring(bestGroup1:getName())))
                                                        end

                                                        if bestGroup2 then
                                                            local gid2 = bestGroup2:getID()
                                                            secondCandidates[#secondCandidates+1] = {group = bestGroup2, data = groundgroupsDb[gid2], score = bestScore2}
                                                        end

                                                        if #secondCandidates > 0 and math.random(1,100) <= 25 then
                                                            local picked = secondCandidates[math.random(1, #secondCandidates)]
                                                            local group2 = picked.group
                                                            local gData2 = picked.data
                                                            local gid2 = group2:getID()
                                                            local attack2 = ac_attack(group2, gData2.sa.pos, a_pos, true, gData2.sa, gData2.skill or 1, true, z1.zone, nil, s_cat, nil, gData2)

                                                            if attack2 == true then
                                                                gData2.tasked = true
                                                                gData2.taskTime = timer.getTime()
                                                                underAttack[gid2] = timer.getTime()

                                                                if AIEN.config.AIEN_debugProcessDetail == true then
                                                                    env.info(("AIEN.event_hit, delegation task 2: " .. tostring(group2:getName())))
                                                                end
                                                            elseif AIEN.config.AIEN_debugProcessDetail == true then
                                                                env.info(("AIEN.event_hit, delegation task 2 failed: " .. tostring(group2:getName())))
                                                            end
                                                        else
                                                            if AIEN.config.AIEN_debugProcessDetail == true then
                                                                env.info(("AIEN.event_hit, delegation task 2: no"))
                                                            end
                                                        end
                                                    elseif AIEN.config.AIEN_debugProcessDetail == true then
                                                        env.info(("AIEN.event_hit, delegation task 1 failed: " .. tostring(bestGroup1:getName())))
                                                    end
                                                else
                                                    if AIEN.config.AIEN_debugProcessDetail == true then
                                                        env.info(("AIEN.event_hit, delegation: no eligible groups in zone"))
                                                    end
                                                end
                                                end
                                            else
                                                if AIEN.config.AIEN_debugProcessDetail == true then
                                                    env.info(("AIEN.event_hit, delegation: no zone built list"))
                                                end
                                            end
                                        elseif isDelegatedGroundAttackerEligible(groupCoalition, s_cat, s_cls) then
                                            delegated = true
                                            if AIEN.config.AIEN_debugProcessDetail == true then
                                                env.info(("AIEN.event_hit, delegation eligible, shooter cls " .. tostring(s_cls)))
                                            end

                                            local blueDelegation = groupCoalition == coalition.side.BLUE
                                            local aggressorGroup = nil
                                            if blueDelegation then
                                                aggressorGroup = shooter:getGroup()
                                            end

                                            local z1 = reactionRoamZone
                                            if z1 and z1.built and #z1.built > 0 then
                                                if isZoneDelegationLocked(z1.zone) then
                                                    if AIEN.config.AIEN_debugProcessDetail == true then
                                                        env.info(("AIEN.event_hit, ground delegation skipped, zone locked: " .. tostring(z1.zone)))
                                                    end
                                                else
                                                local bestGroup1
                                                local bestGroup2
                                                local bestScore1
                                                local bestScore2
                                                local maxRange = AIEN.config.delegationArtyAttackRange

                                                for _, gName in ipairs(z1.built) do
                                                    local gObj = Group.getByName(gName)
                                                    if gObj and gObj:isExist() and gObj:getCoalition() == groupCoalition
                                                        and (groupCoalition ~= coalition.side.BLUE or AIEN.isBlueDelegationCandidate(gObj)) then
                                                        local candidateName = gObj:getName()
                                                        if candidateName ~= groupName and not isDismountedGroupName(candidateName) and not groupHasInfantryUnits(gObj) then
                                                            local gid = gObj:getID()
                                                            if not underAttack[gid] then
                                                                local gData = groundgroupsDb[gid]
                                                                if gData and gData.tasked == false and not AIEN._isReactionRestricted(gData) and gData.class ~= "INF" and gData.class ~= "MANPADS" and gData.sa and gData.sa.pos and gData.sa.cls and gData.sa.cls ~= "SAM" and gData.sa.cls ~= "SHORAD" and gData.sa.cls ~= "ARTY" and gData.sa.cls ~= "MLRS" then
                                                                    local dist = getDist(gData.sa.pos, a_pos)
                                                                    if dist < maxRange then
                                                                        local base = supportGroundClasses[gData.class] or 0
                                                                        if base > 0 then
                                                                            local score = base * 10000 - dist
                                                                            if not bestScore1 or score > bestScore1 then
                                                                                bestGroup2, bestScore2 = bestGroup1, bestScore1
                                                                                bestGroup1, bestScore1 = gObj, score
                                                                            elseif not bestScore2 or score > bestScore2 then
                                                                                if not bestGroup1 or gObj:getName() ~= bestGroup1:getName() then
                                                                                    bestGroup2, bestScore2 = gObj, score
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end

                                                if bestGroup1 then
                                                    local gid1 = bestGroup1:getID()
                                                    local gData1 = groundgroupsDb[gid1]
                                                    if not blueDelegation then
                                                        delegationZoneLocks[z1.zone] = timer.getTime()
                                                        gData1.tasked = true
                                                        gData1.taskTime = timer.getTime()
                                                        underAttack[gid1] = timer.getTime()
                                                    end

                                                    local attack1 = false
                                                    if blueDelegation then
                                                        if aggressorGroup then
                                                            attack1 = ac_attack(bestGroup1, gData1.sa.pos, a_pos, true, gData1.sa, gData1.skill or 1, true, z1.zone, aggressorGroup, nil, nil, gData1)
                                                        end
                                                    else
                                                        attack1 = ac_attack(bestGroup1, gData1.sa.pos, a_pos, true, gData1.sa, gData1.skill or 1, true, z1.zone, nil, nil, nil, gData1)
                                                    end
                                                    if attack1 == true then
                                                        delegationTasked = true
                                                        if blueDelegation then
                                                            delegationZoneLocks[z1.zone] = timer.getTime()
                                                            gData1.tasked = true
                                                            gData1.taskTime = timer.getTime()
                                                            underAttack[gid1] = timer.getTime()
                                                        end
                                                    end

                                                    if AIEN.config.AIEN_debugProcessDetail == true then
                                                        env.info(("AIEN.event_hit, ground delegation task 1: " .. tostring(bestGroup1:getName())))
                                                    end

                                                    if bestGroup2 and math.random(1,100) <= 25 then
                                                        local gid2 = bestGroup2:getID()
                                                        local gData2 = groundgroupsDb[gid2]
                                                        if not blueDelegation then
                                                            gData2.tasked = true
                                                            gData2.taskTime = timer.getTime()
                                                            underAttack[gid2] = timer.getTime()
                                                        end

                                                        local attack2 = false
                                                        if blueDelegation then
                                                            if aggressorGroup then
                                                                attack2 = ac_attack(bestGroup2, gData2.sa.pos, a_pos, true, gData2.sa, gData2.skill or 1, true, z1.zone, aggressorGroup, nil, nil, gData2)
                                                            end
                                                        else
                                                            attack2 = ac_attack(bestGroup2, gData2.sa.pos, a_pos, true, gData2.sa, gData2.skill or 1, true, z1.zone, nil, nil, nil, gData2)
                                                        end
                                                        if attack2 == true then
                                                            delegationTasked = true
                                                            if blueDelegation then
                                                                delegationZoneLocks[z1.zone] = timer.getTime()
                                                                gData2.tasked = true
                                                                gData2.taskTime = timer.getTime()
                                                                underAttack[gid2] = timer.getTime()
                                                            end
                                                        end

                                                        if AIEN.config.AIEN_debugProcessDetail == true then
                                                            env.info(("AIEN.event_hit, ground delegation task 2: " .. tostring(bestGroup2:getName())))
                                                        end
                                                    else
                                                        if AIEN.config.AIEN_debugProcessDetail == true then
                                                            env.info(("AIEN.event_hit, ground delegation task 2: no"))
                                                        end
                                                    end

                                                    if blueDelegation and delegationTasked then
                                                        announceBlueDelegatedAssault(z1.zone, s_cls, groupCoalition)
                                                    end
                                                else
                                                    if AIEN.config.AIEN_debugProcessDetail == true then
                                                        env.info(("AIEN.event_hit, ground delegation: no eligible groups in range"))
                                                    end
                                                end
                                                end
                                            else
                                                if AIEN.config.AIEN_debugProcessDetail == true then
                                                    env.info(("AIEN.event_hit, arty delegation: no zone built list"))
                                                end
                                            end
                                        end

                                        if not delegated then
                                            if AIEN.config.AIEN_debugProcessDetail == true then
                                                env.info(("AIEN.event_hit, delegation skipped, shooterAir " .. tostring(shooterKnown and shooter:hasAttribute("Air")) .. ", hit cls " .. tostring(o_cls) .. ", shooter cls " .. tostring(s_cls)))
                                            end
                                        end
                                    else
                                        if AIEN.config.AIEN_debugProcessDetail == true then
                                            if counterBatteryDone then
                                                env.info(("AIEN.event_hit, delegation skipped, counter battery already planned"))
                                            else
                                                env.info(("AIEN.event_hit, delegation skipped, shooter not detected or position missing"))
                                            end
                                        end
                                    end

                                    -- Counter-battery and delegation already mark their own responders as busy.
                                    if groupCoalition == coalition.side.RED and directorResponseTasked ~= true then
                                        maybeReactionRoamZone(reactionRoamZone, groupName, groupCoalition, o_pos,
                                            shooterKnown and shooter, a_pos, s_cat, rankReactions, hitTime)
                                    end

                                end

                            end
    
                        else
                            if AIEN.config.AIEN_debugProcessDetail == true then
                                env.info(("AIEN.event_hit, S_EVENT_HIT, AI consent is false"))
                            end	
                        end
                    end
                else
                    if AIEN.config.AIEN_debugProcessDetail == true then
                        env.info(("AIEN.event_hit, missing unit"))
                    end	                
                end
            else
                if AIEN.config.AIEN_debugProcessDetail == true then
                    env.info(("AIEN.event_hit, either shooter or unit are not valid units"))
                end	                
            end
        end
    
    end

local function event_birth(initiator)
    
    local objCat = nil
    local subCat = nil
    objCat, subCat = initiator:getCategory()
    local coalition = initiator:getCoalition()
    if objCat == 1 and subCat == 2 then -- unit, ground unit
        local gp = initiator:getGroup()
        local gpName  = gp:getName()
        if gp and gpName and string.find(gpName, "^CTLD_CARGO_Scout") then
            local det, thr, thrmin = getRanges(gp)
                droneunitDb[gp:getID()] = {group = gp, class = "UAV", n = gpName, coa = coalition,detection = det, threat = thr, threatmin = thrmin, tasked = false, sa = {}}
            env.info('AIEN.event_birth: adding scout drone ' .. gpName)
                AIEN.scoutGroups = AIEN.scoutGroups or {}
                AIEN.scoutGroups[gpName] = true
            return
        end    
        if not initiator:hasAttribute("Infantry") then
            if gp then
                if AIEN.config.dismount == true then
                    loadCarrierTeams(initiator, coalition)
                end
                local groupId = gp:getID()
                local registered = groundgroupsDb[groupId]
                if not registered then -- since event is launched for each unit, this prevent re-adding the same group multiple times
                    local units, count = getGroupUnitsData(gp)
                    local c, smokeUnits = getGroupClass(gp, units, true)
                    local det, thr, thrmin = getRanges(gp, units)
                    local s = getGroupSkillNum(gp)
                    groupPreventDisperse(gp)
                    
                    --env.info((tostring(ModuleName) .. ", event_birth: s " .. tostring(s)))
                    local foundGuidance = 0
                    if c == "MLRS" and units then
                        for _, uData in pairs(units) do
                            local ammoTbl = uData:getAmmo()
                            if ammoTbl then
                                for _, aData in pairs(ammoTbl) do
                                    if aData.desc and aData.desc.guidance then foundGuidance = aData.desc.guidance end
                                end
                            end
                        end
                    end
                    local excluded = hasGroupNameTag(gpName, AIEN.config.AIEN_xcl_tag)
                    local delegationOnly = false
                    for _, tag in ipairs(AIEN.config.AIEN_xcl_tag_delegation) do
                        if string.find(gpName, tag, 1, true) then
                            delegationOnly = true
                            break
                        end
                    end
                    local mobileAaaAttackAllowed = isMobileAaaAttackGroupName(gpName)
                    groundgroupsDb[groupId] = {group = gp, class = c, n = gpName, coa = coalition, detection = det, threat = thr, threatmin = thrmin, tasked = false, skill = s, hasMeRoute = missionGroupsWithRoutes[gpName] == true, sa = {}, artyWpnGuidance = foundGuidance, excluded = excluded, delegationOnly = delegationOnly, mobileAaaAttackAllowed = mobileAaaAttackAllowed,
                        smokeUnits = smokeUnits, smokeRosterIncomplete = count < gp:getInitialSize() or nil}
                    AIEN._groundPhaseKeys = nil
                    if c == "ARTY" or c == "MLRS" then
                        if coalition == 2 then
                            AIEN.primeBlueArtySA()
                        end
                    end
                elseif registered.smokeRosterIncomplete and registered.group == gp and AIEN._isSmokeCapable(initiator) then
                    -- The first unit birth may have arrived before the full roster was visible.
                    local smokeUnits = registered.smokeUnits or {}
                    for _, unit in ipairs(smokeUnits) do
                        if unit == initiator then return end
                    end
                    smokeUnits[#smokeUnits + 1] = initiator
                    registered.smokeUnits = smokeUnits
                end
            end
        end
    elseif objCat == 1 and subCat == 0 then -- unit, plane unit (drone)
        local gp = initiator:getGroup()
        local gpName = gp:getName()
        if gp then
            local c = nil
            local units, count = getGroupUnitsData(gp)
            if gpName == "jtacDroneColdwar1" or gpName == "jtacDroneColdwar2"
            or gpName == "JTAC9lineamColdwar" or gpName == "JTAC9linefmColdwar"
            or gpName == "JTAC9lineam" or gpName == "JTAC9linefm" then
                c = "UAV"
            else
                if units and count > 0 then
                    for _, un in pairs(units) do
                        if un:hasAttribute("UAVs") then c = "UAV" end
                    end
                end
            end
            if c then
                if AIEN.config.AIEN_debugProcessDetail == true then
                    env.info((tostring(ModuleName) .. ", event_birth: adding to droneunitDb " .. tostring(gp:getName() )))
                end
                local droneData = { group = gp, class = c, n = gpName, coa = coalition, sa = {} }
                droneunitDb[gp:getID()] = droneData
                local sa0 = getSA(gp, units, droneData) or {}
                AIEN.primeBlueArtySA()
                droneunitDb[gp:getID()].sa = sa0
            end
        end
    end

end

local function event_dead(initiator)
    if not initiator then return end

    local objCat, subCat = nil, nil
    local ok, c1, c2 = pcall(Object.getCategory, initiator)
    if ok then
        objCat, subCat = c1, c2
    else
        env.info("AIEN.event_dead: getCategory failed -> "..tostring(c1))
    end

    if objCat == 1 and subCat == 2 then
        local unitId = initiator:getID()
        stopArtilleryTaskForDeadTarget(unitId)
        mountedDb[unitId]   = nil
        infcarrierDb[unitId] = nil
        delegatedAggressorUnitDead(unitId)
        if fireMissionMarkers.count > 0 and initiator:isExist() then
            local group = initiator:getGroup()
            local owner = group and group:isExist() and groundgroupsDb[group:getID()]
            if owner and owner.fireMarkers then
                local remaining = group:getSize()
                local last = remaining == 1 and group:getUnit(1)
                if remaining == 0 or (last and last:getID() == unitId) then
                    fireMissionMarkers.clear(owner)
                end
            end
        end
    end
end


--## EVENTS HANDLING CALLS

AIEN.eventHandler = {} -- define event based real time unit reactions. I prefer to have 1 single handler that then will route itself on the right directions event based.
function AIEN.eventHandler:onEvent(event)	

    if event.id == world.event.S_EVENT_HIT then 
        local u = event.target
        local s = event.initiator
		local w	= event.weapon 

        event_hit(u, s, w)

    elseif event.id == world.event.S_EVENT_BIRTH then 
        local i = event.initiator
        if i then
            event_birth(i)
        end

    elseif event.id == world.event.S_EVENT_DEAD or event.id == world.event.S_EVENT_UNIT_LOST then 
        local i = event.initiator
        if i then
            event_dead(i)
        end

    end
end
world.addEventHandler(AIEN.eventHandler)



--## INIT SCRIPT
if AIEN.config.dontInitialize then
	env.info((ModuleName .. ": Loaded (BUT NOT INITIALIZED) " .. MainVersion .. "." .. SubVersion .. "." .. Build .. ", released " .. Date))
else
	AIEN.performPhaseCycle()
	env.info((ModuleName .. ": Loaded " .. MainVersion .. "." .. SubVersion .. "." .. Build .. ", released " .. Date))
end


--~=
