env.info("Mission Setup : is loading.")

local L10N = FH_L10N
local function LT(T) return T or L10N end
local function LTGet(key) return L10N:DeferredGet(key) end
local function LTFormat(key, ...) return L10N:DeferredFormat(key, ...) end
local ColdWarTechEra = (Era == 'Coldwar' or Era == 'Vietnam')

BlueUpgradeTemplateMigration = {
	['bluePD'] = 'Blue SAM HAWK',
	['BluePD'] = 'Blue SAM HAWK',
	['bluePD_CW'] = 'Blue SAM HAWK',
	['bluePD Coldwar'] = 'Blue SAM HAWK',
	['bluePD Coldwar-1'] = 'Blue SAM HAWK',
	['bluePD 2'] = 'Blue SAM HAWK',
	['bluePD 2 Coldwar'] = 'Blue SAM HAWK',
	['blueHAWK'] = 'Blue SAM HAWK',
	['blueHAWK_CW'] = 'Blue SAM HAWK',
	['blueHAWK Coldwar'] = 'Blue SAM HAWK',
	['blueHAWK-Coldwar'] = 'Blue SAM HAWK',
	['bluePD1'] = ColdWarTechEra and 'Blue SAM HAWK' or 'Blue SAM NASAMS',
	['bluePATRIOT'] = 'Blue SAM PATRIOT',
	['bluePATRIOT-Coldwar'] = 'Blue SAM PATRIOT',
	['bSamIR'] = 'Blue SAM SHORAD Avenger',
	['bluePD2'] = 'Blue SAM AAA Gepard',
	['bluePD2 Coldwar'] = 'Blue SAM AAA Gepard',
	['bluePD2-Coldwar'] = 'Blue SAM AAA Gepard',
	['Blue SAM Fixed Voujarvi NASAMS'] = ColdWarTechEra and 'Blue SAM HAWK' or 'Blue SAM NASAMS',
	['blueArmor'] = 'Blue Armor Modern',
	['blueArmor_Cw'] = 'Blue Armor Coldwar',
	['blueArmor_cw'] = 'Blue Armor Coldwar',
	['blueArmor_CW'] = 'Blue Armor Coldwar',
	['blueArmor-Coldwar'] = 'Blue Armor Coldwar',
	['blueArmor Coldwar'] = 'Blue Armor Coldwar',
	['blueArmor-VT'] = 'Blue Armor Vietnam',
}
if ColdWarTechEra then
	BlueUpgradeTemplateMigration['Blue SAM NASAMS'] = 'Blue SAM HAWK'
	BlueUpgradeTemplateMigration['Blue SAM AAA C-RAM'] = 'Blue SAM AAA Vulcan'
end

local function localizedHeadingLabel(headingName, T)
	return L10N:DynamicHeadingLabel(headingName, T)
end

local function localizedLegLabel(legName, T)
	return L10N:DynamicLegLabel(legName, T)
end

function merge(tbls)
    local res = {}
    for i,v in ipairs(tbls) do
        for i2,v2 in ipairs(v) do
            table.insert(res,v2)
        end
    end
    
    return res
end

function allExcept(tbls, except)
    local tomerge = {}
    for i,v in pairs(tbls) do
        if i~=except then
            table.insert(tomerge, v)
        end
    end
    return merge(tomerge)
end

local function BuildEnabledTemplateList(masterList, ...)
    local result = {}
    local enabledMaps = {...}

    for _, template in ipairs(masterList) do
        for _, enabled in ipairs(enabledMaps) do
            if enabled[template] == true then
                table.insert(result, template)
                break
            end
        end
    end

    return result
end

--supplypenalty will be calculated when evaluating the zone flags
supplypenalty = 0
--spawnfactor will decide how good the supply is- if you get rid of supplies then the spawn will be delayed
spawnfactor = 0
spawnfactor_patrol = 0

upgrades = {
    redships = {
        blue = {'blueShip', 'blueShip', 'blueShip'},
        red = {'redShipS', 'redShipS-2', 'redShipS-1', 'redShipM', 'redShipM-1', 'redShipM-2', 'redShipL-1', 'redShipL', 'redShipL-2', 'redShipXL'}
    },
    blueships = {
        blue = {'blueShip'},
        red = {'redShipXL'}
    },
    farp1 = {
        blue = {'Blue Armor Modern', 'Blue SAM NASAMS'},
        red = {'Enemy ground forces', 'Red Armour Group', 'Red SAM SHORAD SA-8', 'Red Armour Group 4'}
    },
    farp2 = {
        blue = {'Blue Armor Modern', 'Blue SAM NASAMS'},
        red = {'Enemy ground forces', 'Red Armour Group', 'Red SAM SHORAD SA-19','Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
    },
    farp3 = {
        blue = {'Blue Armor Modern', 'Blue SAM AAA Gepard'},
        red = {'Red Armour Group 4', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-19','Enemy ground forces'}
    },
    farp4 = {
        blue = {'Blue Armor Modern', 'Blue SAM AAA Gepard'},
        red = {'Red Armour Group 4', 'Red SAM SHORAD SA-8','Enemy ground forces'}
    },
    skogsfarp = {
        blue = {'Blue SAM AAA Gepard'},
        red = {'Enemy ground forces', 'Red Armour Group 3', 'Red SAM SHORAD SA-8'}
    },
    
    JokkmokkFixed = {
        blue = {'blueInfantry', 'Blue Armor Modern'},
        red = {}
    },
    
    kola = {
        blue = {'blueInfantry'},
        red = {'Enemy ground forces'}
    },
    
    andoyaspawn = {
        blue = {{ n = 'Blue SAM NASAMS', p = true }},
        red = {'Enemy ground forces'}
    },
    
    bodospawn = {
        blue = {{ n = 'Blue SAM NASAMS', p = true }},
        red = {'Enemy ground forces'}
    },
    
    kallaxspawn = {
        blue = {'Blue SAM NASAMS'},
        red = {'Enemy ground forces', 'Red SAM SHORAD SA-15', 'Red SAM SA-11'}
    },
    
    vidselspawn = {
        blue = {'Blue SAM NASAMS'},
        red = {'Enemy ground forces', 'Red SAM SA-6'}
    },
    
    jokkmokkspawn = {
        blue = {'Blue SAM NASAMS','Blue Armor Modern'},
        red = {'Enemy ground forces', 'Red SAM SHORAD SA-15', 'Red SAM SA-11'}
    },
    
    kemitorniospawn = {
        blue = {'Blue SAM AAA Gepard'},
        red = {'Enemy ground forces', 'Red SAM SHORAD SA-15', 'Red SAM SA-11'}
    },
    
    rovaniemispawn = {
        blue = {'Blue SAM AAA Gepard'},
        red = {'Enemy ground forces', 'Red SAM SA-10', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD Pantsir S1'}
    },
    kittilaspawn = {
        blue = { 'Blue SAM AAA Gepard'},
        red = {'Enemy ground forces', 'Red SAM SA-10', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15','Red SAM SHORAD SA-8','Red Armour Group 4'}
    },
    
    kirunaspawn = {
        blue = {'Blue Armor Modern'},
        red = {'Enemy ground forces', 'Red SAM SHORAD SA-15'}
    },  
    
    kalixforsspawn = {
        blue = {'blueInfantry','Blue SAM AAA Gepard'},
        red = {'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15','Red Armour Group 2','Enemy ground forces'}
    },

    kirkenesspawn = {
        blue = {'Blue SAM AAA Gepard'},
        red = {'Red SAM SHORAD SA-15', 'Red SAM SA-11','Red Armour Group 4','Enemy ground forces'}
    },  
    
    banakspawn = {
        blue = {'Blue SAM NASAMS'},
        red = {'Enemy ground forces', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD Pantsir S1','Red Armour Group 4'}
    },
    altaspawn = {
        blue = {'Blue Armor Modern'},
        red = {}
    },  
    
    bardufossspawn = {
        blue = {'Blue Armor Modern'},
        red = {'Red SAM SA-6','Enemy ground forces'}
    },
    
    vuojarvispawn = {
        blue = {{ n = 'Blue SAM NASAMS', p = true }},
        red = {'Red SAM SHORAD SA-15', 'Red SAM SA-11','Enemy ground forces'}
    },
    
    samalvikspawn = {
        blue = {'Blue SAM NASAMS'},
        red = {'Enemy ground forces', 'Red SAM SA-10'}
    },
    
    monchegorskspawn = {
        blue = {'Blue SAM NASAMS'},
        red = {'Enemy ground forces', 'Red SAM SA-10'}
    },
    
    murmanskinternationalspawn = {
        blue = {'Blue SAM NASAMS'},
        red = {'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
    },
    
    olenyaspawn = {
        blue = {'Blue SAM NASAMS'},
        red = {'Red SAM SHORAD SA-15', 'Red Armour Group'}
    },
    
    severomorsk1spawn = {
        blue = {'Blue SAM NASAMS'},
        red = {'Red SAM SHORAD SA-15', 'Red SAM SA-11', 'Enemy ground forces'}
    },
    
    severomorsk3spawn = {
        blue = {'Blue SAM NASAMS'},
        red = {'Red SAM SHORAD SA-15', 'Red SAM SA-11' }
    },
    
    kuusamospawn = {
        blue = {'Blue SAM NASAMS'},
        red = {'Enemy ground forces','Red SAM SA-6','Red SAM AAA','Red SAM SHORAD SA-19'}
    },
    
    ivalospawn = {
        blue = {'Blue SAM NASAMS'},
        red = {'Enemy ground forces', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15','Red Armour Group 4'}
    },

    alakourttispawn = {
        blue = {'Blue SAM NASAMS'},
        red = {'Red SAM SA-10','Enemy ground forces','Red SAM AAA','Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15', 'Red Armour Group 4'}
    },
    
    prirechnyispawn = {
        blue = {'blueInfantry', 'Blue SAM AAA Gepard'},
        red = {'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15','Red SAM AAA','Red Armour Group 3'}
    },
    
    kelloselkacenterspawn = {
        blue = {'blueInfantry', 'Blue SAM AAA Gepard'},
        red = {'Red Armour Group','Red SAM AAA','Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}--,'Red Armour Group 3'}
    },
    
    buolbmatcenterspawn = {
        blue = {'blueInfantry', 'Blue SAM AAA Gepard'},
        red = {'Red Armour Group','Red SAM AAA','Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15','Red Armour Group 4'}--,'Red Armour Group 3'}
    },
    
    maaninkavaaracenterspawn = {
        blue = {'blueInfantry', 'Blue SAM AAA Gepard'},
        red = {'Red Armour Group','Red SAM AAA','Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}--,'Red Armour Group 3'}
    },
    
    savukoskispawn = {
        blue = {'blueInfantry', 'Blue SAM AAA Gepard'},
        red = {'Red Armour Group','Red SAM AAA','Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}--,'Red Armour Group 3'}
    },
    
    laplandiyaspawn = {
        blue = {'blueInfantry'},
        red = {'Red SAM AAA','Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
    },
    
    zelenoborskijyaspawn = {
        blue = {'blueInfantry'},
        red = {'Red SAM AAA','Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
    },
    
    gadzhiyevospawn = {
        blue = {'blueInfantry'},
        red = {'Red SAM AAA','Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15','Gadzhiyevo workshop','Gadzhiyevo ammo depot'}
    },
    
    lovozerocccspawn = {
        blue = {'blueInfantry'},
        red = {'Red SAM AAA','Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
    },
    
    koashvaspawn = {
        blue = {'blueInfantry'},
        red = {'KoashvaAmmo1','KoashvaAmmo2','KoashvaTank1','KoashvaTank2','KoashvaRailwayStation'}
    },
    
    afrikandaspawn = {
        blue = {'blueInfantry'},
        red = {'Afrikanda ammo depot 1','Afrikanda ammo depot 2'}
    },
    
    kilpyavrspawn = {
        blue = {'blueInfantry'},
        red = {'Kilp yavr ammo depot 1'}
    },
    
    pyaozerskspawn = {
        blue = {'blueInfantry'},
        red = {'Pyaozersky RailwayStation','Pyaozersky ammo depot 1','Pyaozersky ammo depot 2'}
    },
     
    hiddenOlenyaEWRspawn = {
        blue = {},
        red = {'Red SAM SA-11'}
    },
    
    hiddenKemiRoadblockGroup = {
        blue = {},
        red = {'Enemy ground forces'}
    },
    
    hiddenForestguardGroup = {
        blue = {},
        red = {'Enemy ground forces'}
    },
    
    hiddenRanuaGuardGroup = {
        blue = {},
        red = {'Enemy ground forces'}
    },

    hiddenPosioGuardGroup = {
        blue = {},
        red = {'Red SAM AAA'}
    },
    
   
    hiddenVesivoimalaGroup = {
        blue = {},
        red = {'Enemy ground forces'}
    },
    
    hiddenKandalakshaGroup = {
        blue = {},
        red = {'Red SAM SHORAD SA-15', 'Red SAM SA-11'}
    },
    
    hiddenLoukhiGroup = {
        blue = {},
        red = {'Red SAM SHORAD SA-15', 'Red SAM SA-11'}
    },
    
    hiddenTungozeroGroup = {
        blue = {},
        red = {'Red SAM SHORAD SA-15', 'Red SAM SA-11'}
    },
    
    hiddenMurmanskNavalGroup = {
        blue = {},
        red = {'Murmansk-naval-group-Fixed-red','Severomorsk-naval-group-Fixed-red'}
    },
    
    HiddenScatteredEWR = {
        blue = {},
        red = {'Red EWR Scattered Fixed 1','Red EWR Scattered Fixed 2','Red EWR Scattered Fixed 3','Red EWR Scattered Fixed 4','Red EWR Scattered Fixed 5','Red EWR Scattered Fixed 6'}
    }
}

local cwSwap = {
	['Blue SAM AAA C-RAM'] = 'Blue SAM AAA Vulcan',
    ['Red Armour Group 3']   = 'Red Armor Group6',
    ['Red Armour Group 2']   = 'Red Armor Group7',
    ['Red Armour Group 4']   = 'Red Armor Group9',
    ['Red Armour Group']  = 'Red Armor Group8',
    ['Murmansk-naval-group-Fixed-red'] = 'Murmansk-naval-group-Fixed-red-Coldwar',
    ['Severomorsk-naval-group-Fixed-red'] = 'Severomorsk-naval-group-Fixed-red-coldwar',
    ['bluePD1']  = 'blueHAWK-Coldwar',
    ['Blue SAM NASAMS'] = 'Blue SAM HAWK',
    ['bluePD']  = 'bluePD_CW',
    ['bluePD 2']  = 'blueHAWK-Coldwar',
    ['blueHAWK']  = 'blueHAWK-Coldwar',
    ['Blue Armor Modern']  = 'Blue Armor Coldwar',
}

local vnSwap = {
    ['Blue Armor Coldwar'] = 'Blue Armor Vietnam',
    ['Enemy Task forces'] = 'Enemy task forces Vietnam',
    ['Enemy ground forces'] = 'Enemy ground forces Vietnam',
    ['Molniya'] = 'MissileBoat',
    ['Rezky'] = 'MissileBoat',
    ['Neustrashimy'] = 'MissileBoat',
    ['Grisha'] = 'FacLa',
    ['Murmansk-naval-group-Fixed-red'] = 'Murmansk-naval-group-Fixed-red-Vietnam',
    ['Murmansk-naval-group-Fixed-red-Coldwar'] = 'Murmansk-naval-group-Fixed-red-Vietnam',
    ['Severomorsk-naval-group-Fixed-red'] = 'Severomorsk-naval-group-Fixed-red-Vietnam',
    ['Severomorsk-naval-group-Fixed-red-coldwar'] = 'Severomorsk-naval-group-Fixed-red-Vietnam',
    ['Red Armour Group'] = 'Red Armor Group Vietnam 1',
    ['Red Armour Group 2'] = 'Red Armor Group Vietnam 2',
    ['Red Armour Group 3'] = 'Red Armor Group Vietnam 3',
    ['Red Armour Group 4'] = 'Red Armor Group Vietnam 4',
    ['Red Armor Group'] = 'Red Armor Group Vietnam 1',
    ['Red Armor Group6'] = 'Red Armor Group Vietnam 3',
    ['Red Armor Group7'] = 'Red Armor Group Vietnam 2',
    ['Red Armor Group8'] = 'Red Armor Group Vietnam 1',
    ['Red Armor Group9'] = 'Red Armor Group Vietnam 4',
    ['Red Mech group 1'] = 'Red Mech group Vietnam 1',
    ['Red Mech group 2'] = 'Red Mech group Vietnam 2',
    ['Red Mech group 3'] = 'Red Mech group Vietnam 3',
    ['Red Mech group 4'] = 'Red Mech group Vietnam 4',
    ['Red Mech group 5'] = 'Red Mech group Vietnam 1',
    ['Red Mech group 6'] = 'Red Mech group Vietnam 2',
    ['Red Special 1'] = 'Red Special Vietnam 1',
    ['Red Special 2'] = 'Red Special Vietnam 2',
    ['Red Special 3'] = 'Red Special Vietnam 1',
    ['Red Arty'] = 'Red Arty Vietnam 1',
    ['Red Arty 1'] = 'Red Arty Vietnam 1',
    ['Red Arty 2'] = 'Red Arty Vietnam 2',
    ['Red Arty 3'] = 'Red Arty Vietnam 3',
    ['Red Arty 4'] = 'Red Arty Vietnam 4',
    ['Red Arty 5'] = 'Red Arty Vietnam 1',
    ['Red Arty 6'] = 'Red Arty Vietnam 2',
    ['Red Arty 7'] = 'Red Arty Vietnam 3',
    ['Red Arty 8'] = 'Red Arty Vietnam 4',
    ['Red Arty 9'] = 'Red Arty Vietnam 1',
    ['Red SAM AAA'] = 'Red SAM AAA Vietnam 1',
    ['Red SAM AAA 2'] = 'Red SAM AAA Vietnam 1',
}

local function deepSwap(t,s)
    for k,v in pairs(t) do
        if type(v)=='table' then
            deepSwap(v,s)
        else
            local sub = s[v]
            if sub ~= nil then
                if sub == '' then
                    t[k] = nil
                elseif type(sub)=='table' then
                    local mode = sub.mode
                    local list = sub.list
                    if type(list)=='table' then
                        if mode == 'random' then
                            if #list > 0 then
                                t[k] = list[math.random(1,#list)]
                            else
                                t[k] = nil
                            end
                        else
                            t[k] = list[1]
                            for i=2,#list do
                                table.insert(t,list[i])
                            end
                        end
                    else
                        t[k] = sub[1]
                        for i=2,#sub do
                            table.insert(t,sub[i])
                        end
                    end
                else
                    t[k] = sub
                end
            end
        end
    end
end

if ColdWarTechEra then
    deepSwap(upgrades,cwSwap)
end

if Era == 'Vietnam' then
    deepSwap(upgrades,vnSwap)
end

-- Randomized upgrade pools/templates (fresh start only)
RandomRedPool = {
    -- SAM
    "Red SAM SA-10",
    "Red SAM SA-11",
    "Red SAM SA-6",
    "Red SAM SA-2",
    "Red SAM SA-3",
    -- SHORAD
    "Red SAM SHORAD Pantsir S1",
    "Red SAM SHORAD SA-15",
    "Red SAM SHORAD SA-19",
    "Red SAM SHORAD SA-8",
    "Red SAM SHORAD SA-13",
    "Red SAM SHORAD SA-9",
    "Red SAM SHORAD Tor M2",
    -- AAA
    "Red SAM AAA",
    "Red SAM AAA 2",
    "Red SAM AAA 3",
    "Red SAM AAA 4",
    "Red SAM AAA 5",
    "Red SAM AAA 6",
    "Red SAM AAA 7",
    "Red SAM AAA 8",
    "Red SAM AAA 9",
    "Red SAM AAA 10",

    -- Ground
    "Enemy Task forces",
    "Enemy ground forces",
    -- Armor
    "Red Armour Group",
    "Red Armour Group 2",
    "Red Armour Group 3",
    "Red Armour Group 4",

    -- Mech
    "Red Mech group 1",
    "Red Mech group 2",
    "Red Mech group 3",
    "Red Mech group 4",
    "Red Mech group 5",
    "Red Mech group 6",

    -- Special
    "Red Special 1",
    "Red Special 2",
    "Red Special 3",

    -- Arty
    "Red Arty",
    "Red Arty 1",
    "Red Arty 2",
    "Red Arty 3",
    "Red Arty 4",
    "Red Arty 5",
    "Red Arty 6",
    "Red Arty 7",
    "Red Arty 8",
}

if Era ~= 'Vietnam' then
    RandomRedPool[#RandomRedPool + 1] = "Enemy Ground-Light-1"
    RandomRedPool[#RandomRedPool + 1] = "Enemy Ground-Light-2"
    RandomRedPool[#RandomRedPool + 1] = "Enemy Ground-Light-3"
    RandomRedPool[#RandomRedPool + 1] = "Enemy Ground-Light-4"
    RandomRedPool[#RandomRedPool + 1] = "Enemy Ground-Light-5"
    RandomRedPool[#RandomRedPool + 1] = "Enemy Ground-Light-6"
end

if Era == 'Modern' then
    RandomRedPool[#RandomRedPool + 1] = "Enemy Ground-Light-Modern-1"
    RandomRedPool[#RandomRedPool + 1] = "Enemy Ground-Light-Modern-2"
    RandomRedPool[#RandomRedPool + 1] = "Enemy Ground-Light-Modern-3"
end

RandomBluePool = {
    "blueInfantry",
    "Blue Armor Modern",
    "Blue SAM SHORAD Avenger",
    "Blue SAM HAWK",
    "Blue SAM NASAMS",
    "Blue SAM AAA Gepard",
    "Blue SAM SHORAD Roland",
    "Blue SAM AAA Vulcan",
    "Blue SAM AAA C-RAM",
}
if Era == 'Modern' and GlobalSettings.pvpEnabled ~= true and hasGroupTemplate('Blue SAM IRIS-T SLM') then
    RandomBluePool[#RandomBluePool + 1] = 'Blue SAM IRIS-T SLM'
end
if Era == 'Modern' and hasGroupTemplate('Red SAM HQ-7') then
    RandomRedPool[#RandomRedPool + 1] = 'Red SAM HQ-7'
end

if ColdWarTechEra then
    deepSwap(RandomRedPool, cwSwap)
    deepSwap(RandomBluePool, cwSwap)
end

if Era == 'Vietnam' then
    deepSwap(RandomRedPool, vnSwap)
    deepSwap(RandomBluePool, vnSwap)
end

ZoneSizeExclusions = {
    small = { "pantsir","tor m2" },
    medium = { "sa-10", "sa-11","pantsir"},
}

RandomUpgradeTemplates = {
    small = { sam = 0, shorad = {0,2}, aaa = {0,2}, ground = {0,3}, armor = {0,2}, arty = {0,2}, total = {3,6}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 20, ["Red SAM SHORAD Tor M2"] = 20 } },
    smallsam = { sam = 1, shorad = {0,2}, aaa = {0,2}, ground = {0,3}, armor = {0,3}, arty = {0,2}, total = {4,6}, flakChance = 12, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 20, ["Red SAM SHORAD Tor M2"] = 20 } },
    smallmedium = { sam = 0, shorad = {0,3}, aaa = {0,2}, ground = {0,3}, armor = {0,3}, arty = {0,2}, total = {4,7}, flakChance = 12, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 30, ["Red SAM SHORAD Tor M2"] = 30 } },
    medium = { sam = {0,1}, shorad = {0,3}, aaa = {0,3}, ground = {0,3}, armor = {0,3}, arty = {0,3}, total = {4,9}, flakChance = 15, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 40, ["Red SAM SHORAD Tor M2"] = 40 } },
    mediumsam = { sam = 1, shorad = {0,3}, aaa = {0,3}, ground = {0,3}, armor = {0,3}, arty = {0,3}, total = {5,9}, flakChance = 15, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 50, ["Red SAM SHORAD Tor M2"] = 50 } },
    mediumbig = { sam = {0,1}, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 30, flakSecondChance = 5, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 50, ["Red SAM SHORAD Tor M2"] = 50 } },
    big = { sam = {0,1}, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 35, flakSecondChance = 8, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
    bigsam = { sam = 1, shorad = {0,4}, aaa = {0,3}, ground = {0,2}, armor = {0,2}, arty = {0,2}, total = {5,9}, flakChance = 35, flakSecondChance = 8, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 60, ["Red SAM SHORAD Tor M2"] = 60 } },
    bignosam = { sam = 0, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 35, flakSecondChance = 8, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
    extrabig = { sam = {1,2}, shorad = {0,5}, aaa = {0,4}, ground = {0,4}, armor = {0,4}, arty = {0,4}, total = {7,12}, flakChance = 50, flakSecondChance = 20, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 100, ["Red SAM SHORAD Tor M2"] = 100 } },
    sam = { sam = 1, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {3,5}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 60, ["Red SAM SHORAD Tor M2"] = 60 } },
    shorad = { sam = 0, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {2,4}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 0, ["Red SAM SHORAD Tor M2"] = 0 } },
    shoradsmall = { sam = 0, shorad = 2, aaa = 0, ground = 0, armor = 0, arty = 0, total = 2, flakChance = 10, flakSecondChance = 0, flakMax = 1 },
    armor4 = { sam = 0, shorad = 0, aaa = 0, ground = 0, armor = 4, arty = 0, total = 4, flakChance = 0, flakSecondChance = 0, flakMax = 0 },
    armor3shorad1 = { sam = 0, shorad = 1, aaa = 0, ground = 0, armor = 3, arty = 0, total = 4, flakChance = 0, flakSecondChance = 0, flakMax = 0, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 0, ["Red SAM SHORAD Tor M2"] = 0 } },
    HiddenVesivoimala = { sam = 0, shorad = 0, aaa = 1, ground = 0, armor = {1,2}, arty = 0, total = {2,3}, flakChance = 0, flakSecondChance = 0, flakMax = 0 },
    sam2 = { sam = 1, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = {0,1}, arty = 0, total = {3,6}, flakChance = 10, flakSecondChance = 0, flakMax = 1 },
    samspecial = { sam = {2,3}, shorad = {0,4}, aaa = {0,3}, ground = 0, armor = 0, arty = 0, total = {5,9}, flakChance = 25, flakSecondChance = 8, flakMax = 2 },
    HiddenTungozero = { sam = 1, shorad = {1,2}, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 0, ["Red SAM SHORAD Tor M2"] = 0 } },
}

RandomUpgradeTemplatesBlue = {
    small = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = 2 },
    smallsam = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = 2 },
    smallmedium = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = 2 },
    bigsam = { sam = {0,1}, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
    medium = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {2,3} },
    mediumsam = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {2,3} },
    mediumbig = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {2,3} },
    big = { sam = {0,1}, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
    extrabig = { sam = {0,1}, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
    bignosam = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
    shorad = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = 3 },
    sam = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = 3 },
    sam2 = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = 3 },
    samspecial = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = 3 },
    shoradsmall = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = 2 },
}

RandomGroundGroups = true
RandomBlueGroups = true

WaypointList = {
    Bodo                    = ' (1)',
    Andoya                  = ' (2)',
    Silsand                 = ' (3)',
    Evenes                  = ' (4)',
    Abisko                  = ' (5)',
    Bardufoss               = ' (6)',
    Tromso                  = ' (7)',
    Alta                    = ' (8)',
    Banak                   = ' (9)',
    Buolbmat                = ' (10)',
    Kirkenes                = ' (11)',
    Karasjok                = ' (12)',
    Maze                    = ' (13)',
    Guovdageaidnu           = ' (14)',
    Enontekio               = ' (15)',
    Luspa                   = ' (16)',
    Soppero                 = ' (17)',
    Kiruna                  = ' (18)',
    Kalixfors               = ' (19)',
    Skogsbasen              = ' (20)',
    BergsBasen              = ' (21)',
    Kvikkjokk               = ' (22)',
    Gallivare               = ' (23)',
    Jokkmokk                = ' (24)',
    Storsand                = ' (25)',
    Vidsel                  = ' (26)',
    Hemavan                 = ' (27)',
    Arvidsjaur              = ' (28)',
    Kallax                  = ' (29)',
    Boden                   = ' (30)',
    Tore                    = ' (31)',
    Kalix                   = ' (32)',
    KemiTornio              = ' (33)',
    Tervola                 = ' (34)',
    Rovaniemi               = ' (35)',
    Vuojarvi                = ' (36)',
    Sodankyla               = ' (37)',
    Savukoski               = ' (38)',
    Kelloselka              = ' (39)',
    Maaninkavaara           = ' (40)',
    Kuusamo                 = ' (41)',
    Kittila                 = ' (42)',
    Ivalontie               = ' (43)',
    Inari                   = ' (44)',
    Ivalo                   = ' (45)',
    Zapolyarnyy             = ' (46)',
    Severomorsk1            = ' (47)',
    Severomorsk3            = ' (48)',
    MurmanskInternational   = ' (49)',
    Prirechnyi              = ' (50)',
    Olenya                  = ' (51)',
    Monchegorsk             = ' (52)',
    Apatity                 = ' (53)',
    Kovdor                  = ' (54)',
    Alakourtti              = ' (55)',
    SkogsFARP1              = '',
    SkogsFARP2              = ''
}

flavor = {
    --redcarrier = 'Enemy carrier zone',
    --bluecarrier = 'WPT \nStart zone',
    
    bodo                  = L10N:Get("KOLA_FLAVOR_BODO"),
    andoya                = L10N:Get("KOLA_FLAVOR_ANDOYA"),
    bardufoss             = L10N:Get("KOLA_FLAVOR_BARDUFOSS"),
    alta                  = L10N:Get("KOLA_FLAVOR_ALTA"),
    banak                 = L10N:Get("KOLA_FLAVOR_BANAK"),
    buolbmat              = L10N:Get("KOLA_FLAVOR_BUOLBMAT"),
    kirkenes              = L10N:Get("KOLA_FLAVOR_KIRKENES"),
    karasjok              = L10N:Get("KOLA_FLAVOR_KARASJOK"),
    guovdageaidnu         = L10N:Get("KOLA_FLAVOR_GUOVDAGEAIDNU"),
    luspa                 = L10N:Get("KOLA_FLAVOR_LUSPA"),
    kiruna                = L10N:Get("KOLA_FLAVOR_KIRUNA"),
    kalixfors             = L10N:Get("KOLA_FLAVOR_KALIXFORS"),
    skogsbasen            = L10N:Get("KOLA_FLAVOR_SKOGSBASEN"),
    bergsbasen            = L10N:Get("KOLA_FLAVOR_BERGSBASEN"),
    kvikkjokk             = L10N:Get("KOLA_FLAVOR_KVIKKJOKK"),
    gallivare             = L10N:Get("KOLA_FLAVOR_GALLIVARE"),
    jokkmokk              = L10N:Get("KOLA_FLAVOR_JOKKMOKK"),
    vidsel                = L10N:Get("KOLA_FLAVOR_VIDSEL"),
    kallax                = L10N:Get("KOLA_FLAVOR_KALLAX"),
    kalix                 = L10N:Get("KOLA_FLAVOR_KALIX"),
    kemiTornio            = L10N:Get("KOLA_FLAVOR_KEMI_TORNIO"),
    tervola               = L10N:Get("KOLA_FLAVOR_TERVOLA"),
    rovaniemi             = L10N:Get("KOLA_FLAVOR_ROVANIEMI"),
    vuojarvi              = L10N:Get("KOLA_FLAVOR_VUOJARVI"),
    savukoski             = L10N:Get("KOLA_FLAVOR_SAVUKOSKI"),
    kelloselka            = L10N:Get("KOLA_FLAVOR_KELLOSELKA"),
    maaninkavaara         = L10N:Get("KOLA_FLAVOR_MAANINKAVAARA"),
    kuusamo               = L10N:Get("KOLA_FLAVOR_KUUSAMO"),
    kittila               = L10N:Get("KOLA_FLAVOR_KITTILA"),
    ivalo                 = L10N:Get("KOLA_FLAVOR_IVALO"),
    zapolyarnyy           = L10N:Get("KOLA_FLAVOR_ZAPOLYARNYY"),
    severomorsk1          = L10N:Get("KOLA_FLAVOR_SEVEROMORSK1"),
    severomorsk3          = L10N:Get("KOLA_FLAVOR_SEVEROMORSK3"),
    murmanskinternational = L10N:Get("KOLA_FLAVOR_MURMANSK_INTERNATIONAL"),
    prirechnyi            = L10N:Get("KOLA_FLAVOR_PRIRECHNYI"),
    olenya                = L10N:Get("KOLA_FLAVOR_OLENYA"),
    monchegorsk           = L10N:Get("KOLA_FLAVOR_MONCHEGORSK"),
    apatity               = L10N:Get("KOLA_FLAVOR_APATITY"),
    kovdor                = L10N:Get("KOLA_FLAVOR_KOVDOR"),
    alakourtti            = L10N:Get("KOLA_FLAVOR_ALAKOURTTI"),
    samalvik              = L10N:Get("KOLA_FLAVOR_SAMALVIK"),
    skogsfarp1            = L10N:Get("KOLA_FLAVOR_SKOGSFARP_ROUTE_KUUSAMO"),
    skogsfarp2            = L10N:Get("KOLA_FLAVOR_SKOGSFARP_ROUTE_KUUSAMO"),
    skogsfarp3            = L10N:Get("KOLA_FLAVOR_SKOGSFARP_ROUTE_KUUSAMO"),
    skogsfarp4            = L10N:Get("KOLA_FLAVOR_SKOGSFARP_ROUTE_KUUSAMO"),
    laplandiya            = L10N:Get("KOLA_FLAVOR_LAPLANDIYA"),
    zelenoborskij         = L10N:Get("KOLA_FLAVOR_ZELENOBORSKIJ"),
    LovozeroCCC           = L10N:Get("KOLA_FLAVOR_LOVOZERO_CCC"),
    hidden1               = L10N:Get("KOLA_FLAVOR_HIDDEN1"),
    storage               = L10N:Get("KOLA_FLAVOR_STORAGE"),
    shipyard              = L10N:Get("KOLA_FLAVOR_SHIPYARD")
}   

local footholdSaveEraBaseName = (Era == 'Vietnam') and 'FootHold_KO_Vietnam_v0.4' or ((Era == 'Coldwar') and 'FootHold_KO_ColdWar_v0.4' or 'FootHold_KO_Modern_v0.4')
FootholdSaveBaseName = footholdSaveEraBaseName .. ((CustomFlags['DynCampaign'] == true) and '_mission' or '')

local filepath = FootholdSaveBaseName .. '.lua'
if lfs then 
	FootholdSavePath = FootholdSavePath or (lfs.writedir()..'Missions/Saves')
	lfs.mkdir(FootholdSavePath)
	filepath = FootholdSavePath .. '/' .. (FootholdSaveBaseName .. '.lua')
	env.info('Foothold - Save file path: '..filepath)
end


local sideSE      = 2
local sideNO      = 2
local sideFIN     = 2
local sideFIN_SE  = 2
local scenarioNORMAL      = 1
local scenarioFINLAND_SE  = 2
local scenarioFINLAND     = 3
local scenarioALLOUT      = 4

--scenario will be one of the following:
--1: Russia red, Finland, Sweden and Norway are blue
--2: Invasion in Finland, Russia occupies the southeastern part of the finnish part of the map
--3: Finland occupied, Sweden and Norway are blue
--4: Finland, Sweden and Norway occupied, only small parts of Sweden and Norway remaining

if not CustomFlags["StartScenario"] then
  CustomFlags["StartScenario"] = 1
end
--if not CustomFlags['DynCampaign'] then
--CustomFlags['DynCampaign'] = true
--end

scenario = CustomFlags["StartScenario"]  --save this in the startfile for diagnosistics, will also be used later for deactivating

neutralFARP_SE = true
neutralFARP_NO = true
neutralFARP_RU = false
startlevel_SE  = 3
startlevel_NO  = 2
startlevel_FIN = 2
startlevel_RU  = 4

if (scenario == scenarioFINLAND) then
  sideFIN    = 1
  sideFIN_SE = 1
  sideSE     = 2
  sideNO     = 2
  --startlevel_SE = 1
  --startlevel_NO = 1
  --startlevel_FIN = 1
  --startlevel_RU = 0
  neutralFARP_SE = false
  neutralFARP_NO = false
  neutralFARP_RU = true
end

if (scenario == scenarioFINLAND_SE) then
  sideFIN    = 2
  sideFIN_SE = 1
  sideSE     = 2
  sideNO     = 2
  --startlevel_SE = 1
  --startlevel_NO = 1
  --startlevel_FIN = 1
  --startlevel_RU = 0
  neutralFARP_SE = false
  neutralFARP_NO = false
  neutralFARP_RU = true
end

if (scenario == scenarioALLOUT) then
  sideFIN    = 1
  sideFIN_SE = 1
  sideSE     = 1
  sideNO     = 1
  --startlevel_SE = 1
  --startlevel_NO = 1
  --startlevel_FIN = 1
  --startlevel_RU = 0
  neutralFARP_SE = false
  neutralFARP_NO = false
  neutralFARP_RU = true
end

neutralFARP_NO = false
neutralFARP_RU = false
neutralFARP_SE = false
AllowScriptedSupplies = AllowScriptedSupplies ~= false

bc = BattleCommander:new(filepath, 10, 60)

-- BEGIN MEASURED SUBZONE ROADS
bc.subZoneRoads = {
    ["Abisko"] = false,
    ["AfrikandaStorage"] = false,
    ["Alakourtti"] = {
        [1] = { [5] = 3, [6] = 3, [8] = 1, [9] = 1 },
        [2] = { [6] = 1, [8] = 1, [9] = 1 },
        [4] = { [5] = 3, [6] = 1 },
        [5] = { [1] = 3, [2] = 1, [4] = 3, [7] = 3, [8] = 1, [9] = 3 },
        [6] = { [1] = 3, [2] = 1, [8] = 1, [9] = 3 },
        [7] = { [5] = 3 },
        [8] = { [1] = 1, [2] = 1, [9] = 3 },
        [9] = { [1] = 1, [2] = 1, [5] = 3, [6] = 3, [8] = 3 },
    },
    ["Alta"] = {
        [1] = { [3] = 1, [4] = 1 },
        [3] = { [1] = 1, [5] = 3, [6] = 3 },
        [4] = { [1] = 1, [5] = 3, [6] = 3 },
        [5] = { [3] = 3, [4] = 3, [6] = 3 },
        [6] = { [3] = 3, [4] = 3, [5] = 3 },
    },
    ["Andoya"] = {
        [1] = { [3] = 1, [4] = 3 },
        [3] = { [1] = 1, [4] = 3 },
        [4] = { [1] = 3, [3] = 3 },
    },
    ["Apatity"] = {
        [1] = { [3] = 1, [5] = 3, [6] = 3, [8] = 1, [9] = 3 },
        [2] = { [3] = 1, [9] = 3 },
        [3] = { [1] = 1, [2] = 1, [5] = 3, [6] = 1, [7] = 1, [9] = 3 },
        [4] = { [3] = 1, [5] = 3, [9] = 3 },
        [5] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [6] = 3, [9] = 3 },
        [6] = { [1] = 3, [3] = 1, [4] = 1, [5] = 3, [9] = 3 },
        [7] = { [3] = 1 },
        [8] = { [1] = 1 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3 },
    },
    ["Arvidsjaur"] = {
        [1] = { [3] = 3 },
        [2] = { [3] = 3 },
        [3] = { [1] = 3, [2] = 3 },
        [5] = { [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [6] = { [5] = 3, [7] = 1 },
        [7] = { [5] = 3, [6] = 1, [8] = 1 },
        [8] = { [5] = 3, [7] = 1, [9] = 1 },
        [9] = { [5] = 3, [8] = 1 },
    },
    ["Banak"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 3, [5] = 1, [6] = 1, [8] = 3, [9] = 1 },
        [2] = { [1] = 1, [3] = 1, [4] = 3, [5] = 1, [6] = 1, [7] = 1, [8] = 3, [9] = 1 },
        [3] = { [1] = 1, [2] = 1, [4] = 3, [5] = 1, [7] = 3, [8] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3 },
        [5] = { [1] = 1, [2] = 1, [3] = 1, [4] = 3, [7] = 3, [8] = 3 },
        [6] = { [1] = 1, [2] = 1, [4] = 3, [7] = 3, [8] = 3 },
        [7] = { [2] = 1, [3] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3 },
        [9] = { [1] = 1, [2] = 1, [4] = 3, [7] = 3, [8] = 3 },
    },
    ["Bardufoss"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [2] = { [1] = 3, [6] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [3] = { [1] = 3, [6] = 1, [7] = 1, [8] = 3, [11] = 3 },
        [4] = { [1] = 3, [6] = 1, [7] = 1, [8] = 3, [10] = 1, [11] = 3 },
        [5] = { [1] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [6] = { [1] = 3, [2] = 1, [3] = 1, [4] = 1, [5] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 1 },
        [7] = { [1] = 3, [3] = 1, [4] = 1, [5] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 1 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [9] = { [1] = 3, [2] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3 },
        [10] = { [1] = 3, [2] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 3 },
    },
    ["BergsBasen"] = false,
    ["Boden"] = {
        [1] = { [5] = 1 },
        [2] = { [3] = 3, [4] = 1, [5] = 3 },
        [3] = { [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3 },
        [4] = { [2] = 1, [3] = 3, [5] = 3, [6] = 3 },
        [5] = { [1] = 1, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3 },
        [6] = { [3] = 3, [4] = 3, [5] = 3 },
        [7] = { [3] = 3, [5] = 3 },
    },
    ["Bodo"] = {
        [1] = { [2] = 3, [3] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3 },
        [4] = { [2] = 3, [3] = 3 },
    },
    ["Buolbmat"] = {
        [1] = { [2] = 1, [5] = 1, [6] = 1, [8] = 1 },
        [2] = { [5] = 1 },
        [3] = { [5] = 1 },
        [4] = { [2] = 1, [3] = 1, [5] = 1, [8] = 1 },
        [5] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [6] = 1, [7] = 1, [8] = 1 },
        [6] = { [1] = 1, [2] = 1, [3] = 1, [5] = 1, [7] = 1 },
        [7] = { [5] = 1 },
        [8] = { [5] = 1 },
    },
    ["Enontekio"] = {
        [1] = { [2] = 1, [3] = 3, [4] = 3 },
        [2] = { [1] = 1, [3] = 3, [4] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3 },
        [5] = { [7] = 1 },
        [7] = { [5] = 1 },
    },
    ["Evenes"] = {
        [1] = { [5] = 1, [6] = 3, [9] = 3, [10] = 1 },
        [2] = { [4] = 1 },
        [3] = { [4] = 3 },
        [4] = { [2] = 1, [3] = 3, [7] = 3, [8] = 3 },
        [5] = { [1] = 1, [6] = 1, [9] = 3, [11] = 1 },
        [6] = { [1] = 3, [5] = 1, [9] = 3, [10] = 3, [11] = 3 },
        [7] = { [4] = 3 },
        [8] = { [4] = 3 },
        [9] = { [1] = 3, [5] = 3, [6] = 3, [10] = 3, [11] = 3 },
        [10] = { [1] = 1, [6] = 3, [9] = 3 },
        [11] = { [5] = 1, [6] = 3, [9] = 3 },
    },
    ["GadzhiyevoShipYard"] = {
        [1] = { [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3 },
        [2] = { [1] = 3, [3] = 1, [4] = 3, [6] = 1, [7] = 3 },
        [3] = { [1] = 3, [2] = 1, [4] = 3, [5] = 3, [7] = 3 },
        [4] = { [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3 },
        [5] = { [1] = 3, [3] = 3, [4] = 3, [6] = 1, [7] = 3 },
        [6] = { [1] = 3, [2] = 1, [4] = 3, [5] = 1, [7] = 1 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 1 },
    },
    ["Gallivare"] = {
        [1] = { [2] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [2] = { [1] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [3] = { [1] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 1, [9] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [6] = { [1] = 3, [2] = 1, [4] = 1, [5] = 3, [7] = 1, [9] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 1, [8] = 1, [9] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 1, [4] = 3, [5] = 3, [7] = 1, [9] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
    },
    ["Guovdageaidnu"] = {
        [1] = { [2] = 1, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [2] = { [6] = 3, [7] = 3, [8] = 1, [9] = 1, [11] = 1 },
        [3] = { [1] = 1, [2] = 1, [4] = 3, [5] = 1, [9] = 3, [10] = 3, [11] = 1 },
        [4] = { [1] = 3, [2] = 1, [3] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [5] = { [3] = 1 },
        [6] = { [1] = 3, [2] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [7] = { [1] = 3, [2] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [8] = { [1] = 3, [2] = 1, [6] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [9] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3 },
        [10] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3 },
        [11] = { [1] = 3, [2] = 1, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
    },
    ["Hemavan"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3 },
        [2] = { [1] = 3, [4] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [10] = 3 },
        [3] = { [1] = 3, [4] = 3, [8] = 3, [9] = 1, [10] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [10] = 3 },
        [5] = { [1] = 3, [2] = 1, [4] = 1, [6] = 1, [8] = 1, [10] = 3 },
        [6] = { [1] = 3, [2] = 3, [5] = 1, [7] = 1, [8] = 1, [10] = 3 },
        [7] = { [1] = 3, [2] = 3, [6] = 1, [8] = 1, [10] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [6] = 1, [7] = 1, [10] = 3 },
        [9] = { [3] = 1 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
    },
    ["Inari"] = {
        [1] = { [2] = 3, [4] = 1, [5] = 3, [8] = 3, [10] = 3 },
        [2] = { [1] = 3, [4] = 1, [5] = 3, [8] = 3, [9] = 3 },
        [3] = { [4] = 1, [6] = 1, [7] = 3, [9] = 1 },
        [4] = { [1] = 1, [2] = 1, [3] = 1, [5] = 3, [8] = 3, [9] = 1, [10] = 1 },
        [5] = { [1] = 3, [2] = 3, [4] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [6] = { [3] = 1, [7] = 1 },
        [7] = { [3] = 3, [6] = 1 },
        [8] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [9] = 3, [10] = 3 },
        [9] = { [2] = 3, [3] = 1, [4] = 1, [5] = 3, [8] = 3, [10] = 3 },
        [10] = { [1] = 3, [4] = 1, [5] = 3, [8] = 3, [9] = 3 },
    },
    ["Ivalo"] = {
        [1] = { [5] = 3, [6] = 1, [7] = 3, [8] = 3 },
        [2] = { [3] = 3, [4] = 3, [9] = 1, [10] = 1 },
        [3] = { [2] = 3 },
        [4] = { [2] = 3, [6] = 3 },
        [5] = { [1] = 3, [8] = 1 },
        [6] = { [1] = 1, [3] = 1, [4] = 3, [9] = 3, [10] = 3 },
        [7] = { [1] = 3, [8] = 1 },
        [8] = { [1] = 3, [5] = 1, [7] = 1 },
        [9] = { [2] = 1, [6] = 3, [10] = 3 },
        [10] = { [2] = 1, [6] = 3, [9] = 3 },
    },
    ["Ivalontie"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 1 },
        [2] = { [1] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 1, [7] = 1, [8] = 1, [11] = 3 },
        [3] = { [1] = 3, [2] = 1, [5] = 1, [9] = 1, [11] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 1, [6] = 1, [7] = 3, [8] = 1, [9] = 3, [10] = 1, [11] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 1, [6] = 1, [7] = 3, [8] = 1, [9] = 3, [10] = 1, [11] = 3 },
        [6] = { [1] = 3, [2] = 1, [4] = 1, [5] = 1, [7] = 1, [9] = 1, [11] = 3 },
        [7] = { [1] = 3, [2] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 1, [8] = 1, [9] = 1, [11] = 3 },
        [8] = { [1] = 3, [2] = 1, [7] = 1, [9] = 1, [11] = 3 },
        [9] = { [1] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 1, [7] = 1, [8] = 1, [10] = 1, [11] = 3 },
        [10] = { [1] = 3, [3] = 1, [4] = 1, [5] = 1, [9] = 1, [11] = 3 },
        [11] = { [1] = 1, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
    },
    ["Jokkmokk"] = {
        [1] = { [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 1 },
        [2] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [3] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [4] = { [2] = 3, [3] = 3, [5] = 1, [6] = 1 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [6] = 3, [7] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [5] = 3, [7] = 3 },
        [7] = { [1] = 1, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [8] = 1 },
        [8] = { [2] = 3, [3] = 3, [7] = 1 },
    },
    ["Kalix"] = {
        [2] = { [3] = 1, [4] = 1, [5] = 1 },
        [3] = { [2] = 1, [4] = 1 },
        [4] = { [2] = 1, [3] = 1, [5] = 1 },
        [5] = { [2] = 1, [4] = 1 },
    },
    ["Kalixfors"] = {
        [1] = { [4] = 1, [8] = 3 },
        [2] = { [3] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3 },
        [3] = { [2] = 3, [5] = 1, [6] = 3, [7] = 1, [9] = 3, [10] = 3 },
        [4] = { [1] = 1, [8] = 1 },
        [5] = { [2] = 3, [3] = 1, [6] = 3, [7] = 1, [9] = 3, [10] = 3 },
        [6] = { [2] = 3, [3] = 3, [5] = 3, [7] = 3, [9] = 3, [10] = 3 },
        [7] = { [2] = 3, [3] = 1, [5] = 1, [6] = 3, [9] = 3, [10] = 3 },
        [8] = { [1] = 3, [4] = 1 },
        [9] = { [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3 },
        [10] = { [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3 },
    },
    ["Kallax"] = {
        [1] = { [2] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [2] = { [1] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 3 },
        [4] = { [2] = 1, [6] = 3, [8] = 1, [9] = 1, [10] = 3 },
        [5] = { [1] = 3, [2] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 1 },
        [6] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 1 },
        [7] = { [2] = 1, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 1, [4] = 1, [5] = 1, [6] = 3, [7] = 3, [10] = 3 },
        [9] = { [1] = 3, [2] = 3, [4] = 1, [5] = 1, [6] = 3, [7] = 3, [10] = 3 },
        [10] = { [1] = 3, [2] = 3, [4] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3 },
    },
    ["Karasjok"] = {
        [1] = { [3] = 1, [4] = 1, [5] = 1, [6] = 3 },
        [2] = { [3] = 3, [4] = 1, [6] = 3, [7] = 3 },
        [3] = { [1] = 1, [2] = 3, [5] = 1, [6] = 3 },
        [4] = { [1] = 1, [2] = 1, [5] = 1, [6] = 3 },
        [5] = { [1] = 1, [3] = 1, [4] = 1, [7] = 1 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [7] = 3 },
        [7] = { [2] = 3, [5] = 1, [6] = 3 },
    },
    ["Kelloselka"] = {
        [1] = { [3] = 3, [4] = 3, [5] = 3, [6] = 1, [7] = 1 },
        [3] = { [1] = 3, [4] = 3, [5] = 3, [6] = 1 },
        [4] = { [1] = 3, [3] = 3, [5] = 1, [7] = 1, [8] = 1 },
        [5] = { [1] = 3, [3] = 3, [4] = 1, [6] = 1, [7] = 1 },
        [6] = { [3] = 1, [5] = 1, [7] = 1, [8] = 1 },
        [7] = { [1] = 1, [4] = 1, [5] = 1, [6] = 1 },
        [8] = { [4] = 1, [6] = 1 },
    },
    ["KemiTornio"] = {
        [1] = { [2] = 3, [3] = 1, [5] = 3, [6] = 3, [9] = 3, [10] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 1, [5] = 3, [6] = 3, [9] = 1, [10] = 3 },
        [3] = { [1] = 1, [2] = 3, [5] = 1, [9] = 3 },
        [4] = { [2] = 1, [9] = 1 },
        [5] = { [1] = 3, [2] = 3, [3] = 1, [6] = 3, [9] = 3, [10] = 3 },
        [6] = { [1] = 3, [2] = 3, [5] = 3, [9] = 1, [10] = 3 },
        [7] = { [8] = 1 },
        [8] = { [7] = 1, [10] = 3 },
        [9] = { [1] = 3, [2] = 1, [3] = 3, [4] = 1, [5] = 3, [10] = 3 },
        [10] = { [1] = 3, [2] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 3 },
    },
    ["KilpYavrStorage"] = false,
    ["Kirkenes"] = {
        [1] = { [2] = 1, [10] = 1 },
        [2] = { [1] = 1, [6] = 1, [9] = 1, [10] = 1 },
        [3] = { [4] = 3, [9] = 3 },
        [4] = { [3] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [5] = { [6] = 1, [10] = 1 },
        [6] = { [2] = 1, [5] = 1 },
        [7] = { [4] = 3, [8] = 1, [9] = 3 },
        [8] = { [4] = 3, [7] = 1, [9] = 3 },
        [9] = { [2] = 1, [3] = 3, [4] = 3, [7] = 3, [8] = 3 },
        [10] = { [1] = 1, [2] = 1, [5] = 1 },
    },
    ["Kiruna"] = {
        [1] = { [2] = 1, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [10] = 1 },
        [2] = { [1] = 1 },
        [3] = { [1] = 3, [4] = 1, [5] = 3, [10] = 3 },
        [4] = { [1] = 3, [3] = 1, [5] = 3, [7] = 1, [10] = 3 },
        [5] = { [1] = 3, [3] = 3, [4] = 3, [7] = 3, [10] = 3 },
        [6] = { [8] = 1 },
        [7] = { [1] = 3, [4] = 1, [5] = 3, [10] = 3 },
        [8] = { [6] = 1, [9] = 1 },
        [9] = { [8] = 1 },
        [10] = { [1] = 1, [3] = 3, [4] = 3, [5] = 3, [7] = 3 },
    },
    ["Kittila"] = {
        [1] = { [2] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [9] = 3 },
        [2] = { [1] = 3, [4] = 1, [5] = 1, [6] = 3, [9] = 3, [10] = 3 },
        [3] = { [1] = 1, [6] = 1, [7] = 1, [8] = 1 },
        [4] = { [1] = 3, [2] = 1, [5] = 1, [10] = 3 },
        [5] = { [1] = 3, [4] = 1, [10] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 1, [5] = 1, [8] = 1, [9] = 1, [10] = 3 },
        [7] = { [3] = 1, [8] = 3, [10] = 1 },
        [8] = { [3] = 1, [5] = 1, [6] = 1, [7] = 3, [9] = 1 },
        [9] = { [1] = 3, [2] = 3, [5] = 1, [6] = 1, [8] = 1, [10] = 3 },
        [10] = { [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [9] = 3 },
    },
    ["KoashvaStorage"] = false,
    ["Kovdor"] = {
        [1] = { [2] = 1, [3] = 3, [4] = 1, [7] = 1 },
        [2] = { [1] = 1, [3] = 1, [4] = 1, [7] = 3 },
        [3] = { [1] = 3, [2] = 1, [4] = 3, [7] = 3 },
        [4] = { [1] = 1, [2] = 1, [3] = 3, [7] = 1 },
        [7] = { [1] = 1, [2] = 3, [3] = 3, [4] = 1 },
    },
    ["Kuusamo"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 1, [9] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 1, [5] = 3, [9] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [9] = 3 },
        [4] = { [1] = 1, [2] = 1, [3] = 3, [5] = 1 },
        [5] = { [2] = 3, [3] = 3, [4] = 1, [6] = 1 },
        [6] = { [5] = 1, [7] = 3, [8] = 3 },
        [7] = { [6] = 3, [8] = 3 },
        [8] = { [3] = 1, [6] = 3, [7] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [5] = 1 },
    },
    ["Kvikkjokk"] = {
        [1] = { [2] = 1, [4] = 1, [6] = 1, [8] = 1, [9] = 1 },
        [2] = { [1] = 1, [3] = 1, [4] = 1, [5] = 3, [8] = 1, [9] = 1 },
        [4] = { [1] = 1, [2] = 1, [3] = 1, [5] = 3, [6] = 1, [7] = 1, [9] = 3 },
        [5] = { [1] = 1, [2] = 3, [3] = 1, [4] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 1 },
        [6] = { [5] = 3, [9] = 1 },
        [7] = { [9] = 1 },
        [8] = { [5] = 3, [9] = 3 },
        [9] = { [1] = 1, [2] = 1, [3] = 1, [4] = 3, [5] = 1, [6] = 1, [7] = 1, [8] = 3 },
    },
    ["LaplandiyaStorage"] = {
        [1] = { [3] = 1, [5] = 1 },
        [2] = { [3] = 1, [4] = 1, [5] = 1 },
        [3] = { [1] = 1, [2] = 1, [4] = 1 },
        [4] = { [2] = 1, [3] = 1 },
        [5] = { [1] = 1, [2] = 1 },
    },
    ["LovozeroCCC"] = false,
    ["Luspa"] = {
        [1] = { [2] = 1, [4] = 1 },
        [2] = { [1] = 1, [3] = 1, [4] = 1, [5] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 1 },
        [3] = { [1] = 1, [2] = 1, [5] = 1, [6] = 1, [7] = 1, [9] = 1, [10] = 1 },
        [4] = { [1] = 1, [2] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 1 },
        [5] = { [2] = 1, [4] = 1 },
        [6] = { [3] = 1, [4] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 1 },
        [7] = { [2] = 1, [4] = 1 },
        [8] = { [2] = 1, [4] = 1 },
        [9] = { [2] = 1, [4] = 1 },
        [10] = { [2] = 1, [4] = 1 },
    },
    ["Maaninkavaara"] = {
        [1] = { [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 1 },
        [2] = { [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [3] = { [1] = 1, [2] = 1, [4] = 3, [6] = 3, [8] = 1 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 1, [4] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3 },
        [7] = { [1] = 1, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3 },
        [8] = { [1] = 1, [2] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3 },
    },
    ["Maze"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 1 },
        [2] = { [1] = 3, [4] = 3, [9] = 1, [10] = 1, [11] = 3 },
        [3] = { [1] = 3, [4] = 3, [5] = 1, [6] = 3, [7] = 1, [9] = 3, [10] = 3, [11] = 3 },
        [4] = { [1] = 1, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 1, [10] = 3 },
        [5] = { [1] = 3, [3] = 1, [4] = 3, [6] = 1, [9] = 1, [11] = 3 },
        [6] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [5] = 1, [7] = 3, [8] = 1, [9] = 3, [10] = 3, [11] = 3 },
        [7] = { [1] = 3, [3] = 1, [4] = 3, [6] = 3, [9] = 3, [10] = 1, [11] = 3 },
        [8] = { [1] = 3, [4] = 1, [10] = 1, [11] = 3 },
        [9] = { [1] = 1, [2] = 1, [3] = 3, [4] = 1, [5] = 1, [6] = 3, [7] = 3, [8] = 1, [10] = 3, [11] = 1 },
        [10] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [5] = 1, [6] = 3, [7] = 1, [8] = 1, [9] = 3, [11] = 3 },
        [11] = { [1] = 1, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 3 },
    },
    ["Monchegorsk"] = {
        [1] = { [4] = 1, [5] = 3, [8] = 3 },
        [2] = { [9] = 3 },
        [3] = { [4] = 1, [8] = 3 },
        [4] = { [1] = 1, [3] = 1, [5] = 1, [8] = 3 },
        [5] = { [1] = 3, [4] = 1, [8] = 1 },
        [6] = { [7] = 3, [8] = 1 },
        [7] = { [6] = 3 },
        [8] = { [1] = 3, [3] = 3, [4] = 3, [5] = 1, [6] = 1 },
        [9] = { [2] = 3 },
    },
    ["MurmanskInternational"] = {
        [1] = { [7] = 1, [8] = 3, [9] = 3, [10] = 3 },
        [2] = { [8] = 3, [9] = 3, [10] = 3 },
        [3] = { [4] = 1, [5] = 1, [11] = 3 },
        [4] = { [3] = 1, [5] = 3, [11] = 3 },
        [5] = { [3] = 1, [4] = 3, [6] = 1, [11] = 3 },
        [6] = { [5] = 1, [7] = 1 },
        [7] = { [1] = 1, [6] = 1 },
        [8] = { [1] = 3, [2] = 3, [9] = 3, [10] = 3 },
        [9] = { [1] = 3, [2] = 3, [8] = 3, [10] = 1 },
        [10] = { [1] = 3, [2] = 3, [8] = 3, [9] = 1 },
        [11] = { [3] = 3, [4] = 3, [5] = 3 },
    },
    ["Olenya"] = {
        [1] = { [4] = 1, [6] = 1, [7] = 1 },
        [2] = { [3] = 3, [4] = 3, [5] = 1, [8] = 1, [9] = 1, [10] = 3 },
        [3] = { [2] = 3, [4] = 3, [8] = 1, [9] = 3, [10] = 3 },
        [4] = { [1] = 1, [2] = 3, [3] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [5] = { [2] = 1, [9] = 1 },
        [6] = { [1] = 1, [7] = 1 },
        [7] = { [4] = 3, [6] = 1 },
        [8] = { [3] = 1, [4] = 3, [9] = 3, [10] = 3 },
        [9] = { [2] = 1, [3] = 3, [4] = 3, [5] = 1, [8] = 3, [10] = 3 },
        [10] = { [2] = 3, [3] = 3, [4] = 3, [7] = 1, [8] = 3, [9] = 3 },
    },
    ["Prirechnyi"] = false,
    ["PyaozerskyStorage"] = false,
    ["Rovaniemi"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [10] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [10] = 3 },
        [3] = { [1] = 3, [2] = 3, [5] = 3, [6] = 1, [7] = 3, [10] = 3 },
        [4] = { [1] = 3, [2] = 3, [5] = 3, [7] = 3, [10] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 1, [7] = 1, [9] = 3, [10] = 3 },
        [6] = { [1] = 3, [2] = 3, [5] = 1, [7] = 1, [9] = 1, [10] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [6] = 1, [10] = 1 },
        [9] = { [5] = 3, [6] = 1, [7] = 1 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1 },
    },
    ["SAMAlvik"] = {
        [1] = { [2] = 3 },
        [2] = { [1] = 3, [3] = 3 },
        [3] = { [2] = 3 },
    },
    ["Savukoski"] = {
        [1] = { [2] = 3, [3] = 1, [4] = 3, [6] = 3, [7] = 3 },
        [2] = { [1] = 3, [5] = 3, [6] = 3, [7] = 3 },
        [3] = { [1] = 1, [5] = 1, [6] = 1, [7] = 3 },
        [4] = { [1] = 3, [5] = 3, [7] = 3 },
        [5] = { [2] = 3, [3] = 1, [4] = 3, [7] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 1, [7] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 1 },
        [8] = { [7] = 1, [9] = 1 },
        [9] = { [8] = 1 },
    },
    ["Severomorsk1"] = {
        [2] = { [3] = 1 },
        [3] = { [2] = 1, [4] = 1, [5] = 3, [7] = 1, [9] = 3 },
        [4] = { [3] = 1, [5] = 3, [7] = 1, [9] = 3 },
        [5] = { [3] = 3, [4] = 3, [7] = 3, [9] = 1 },
        [6] = { [8] = 1 },
        [7] = { [3] = 1, [4] = 1, [5] = 3, [9] = 3, [10] = 3 },
        [8] = { [6] = 1 },
        [9] = { [3] = 3, [4] = 3, [5] = 1, [7] = 3 },
        [10] = { [7] = 3, [8] = 1 },
    },
    ["Severomorsk3"] = {
        [1] = { [4] = 1, [7] = 1, [8] = 1, [10] = 1 },
        [2] = { [3] = 1, [5] = 1, [9] = 3 },
        [4] = { [10] = 1 },
        [5] = { [2] = 1 },
        [6] = { [9] = 1 },
        [7] = { [10] = 1 },
        [8] = { [1] = 1, [7] = 1, [10] = 1 },
        [9] = { [2] = 3, [6] = 1 },
        [10] = { [1] = 1, [4] = 1, [7] = 1, [8] = 1 },
    },
    ["Silsand"] = {
        [1] = { [2] = 1, [8] = 1, [9] = 1 },
        [2] = { [1] = 1, [8] = 1, [9] = 1 },
        [3] = { [4] = 1, [5] = 3, [6] = 3, [7] = 1 },
        [4] = { [5] = 1, [7] = 1, [8] = 1 },
        [5] = { [3] = 3, [4] = 1, [6] = 1, [7] = 1, [8] = 1 },
        [6] = { [3] = 3, [4] = 1, [5] = 1, [7] = 1 },
        [7] = { [3] = 1, [4] = 1, [5] = 1, [6] = 1 },
        [8] = { [1] = 1, [2] = 1, [4] = 1, [5] = 1, [9] = 1 },
        [9] = { [1] = 1, [2] = 1, [8] = 1 },
    },
    ["SkogsFARP1"] = {
        [1] = { [2] = 1, [3] = 1, [5] = 1 },
        [2] = { [1] = 1, [3] = 1, [4] = 3, [5] = 3 },
        [3] = { [1] = 1, [2] = 1, [4] = 1, [5] = 1 },
        [4] = { [2] = 3, [3] = 1, [5] = 3 },
        [5] = { [1] = 1, [2] = 3, [3] = 1, [4] = 3 },
    },
    ["SkogsFARP2"] = {
        [1] = { [2] = 3, [4] = 3, [5] = 3, [6] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 1 },
        [3] = { [2] = 3, [4] = 3, [5] = 3, [6] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3 },
        [5] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [6] = 1 },
        [6] = { [1] = 3, [3] = 3, [4] = 3, [5] = 1 },
    },
    ["SkogsFARP3"] = {
        [1] = { [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3 },
        [2] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3 },
        [3] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3 },
        [4] = { [2] = 3, [3] = 3, [6] = 3, [7] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3 },
    },
    ["SkogsFARP4"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 1, [6] = 3, [7] = 3 },
        [2] = { [1] = 3, [3] = 1, [4] = 1, [5] = 3, [6] = 3, [7] = 1 },
        [3] = { [1] = 3, [2] = 1, [4] = 1, [5] = 3, [7] = 1 },
        [4] = { [1] = 3, [2] = 1, [3] = 1, [5] = 3, [7] = 1 },
        [5] = { [1] = 1, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3 },
        [6] = { [1] = 3, [2] = 3, [4] = 1, [5] = 3, [7] = 1 },
        [7] = { [1] = 3, [2] = 1, [3] = 1, [4] = 1, [5] = 3, [6] = 1 },
    },
    ["Skogsbasen"] = false,
    ["Sodankyla"] = {
        [1] = { [6] = 3, [7] = 3 },
        [2] = { [5] = 1, [6] = 1 },
        [3] = { [4] = 3, [5] = 1, [6] = 1, [8] = 1 },
        [4] = { [3] = 3, [5] = 1 },
        [5] = { [2] = 1, [3] = 1, [4] = 1, [6] = 1, [7] = 1, [8] = 1 },
        [6] = { [1] = 3, [2] = 1, [3] = 1, [5] = 1, [8] = 1 },
        [7] = { [1] = 3, [5] = 1, [8] = 1 },
        [8] = { [3] = 1, [5] = 1, [6] = 1, [7] = 1 },
    },
    ["Soppero"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 3, [7] = 1, [8] = 1, [9] = 3, [10] = 1, [11] = 1 },
        [2] = { [1] = 1, [4] = 1, [6] = 3, [9] = 3 },
        [3] = { [1] = 1, [4] = 3, [6] = 1, [9] = 3 },
        [4] = { [1] = 1, [2] = 1, [3] = 3, [5] = 1, [6] = 3, [7] = 1, [8] = 1, [9] = 3, [10] = 3, [11] = 1 },
        [5] = { [1] = 1, [4] = 1, [6] = 1, [9] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 1, [4] = 3, [5] = 1, [7] = 1, [8] = 1, [9] = 3, [10] = 1, [11] = 3 },
        [7] = { [1] = 1, [4] = 1, [6] = 1, [9] = 3 },
        [8] = { [1] = 1, [4] = 1, [6] = 1, [9] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3 },
        [10] = { [1] = 1, [4] = 3, [6] = 1, [9] = 3 },
        [11] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 3, [7] = 1, [8] = 1, [9] = 3, [10] = 1 },
    },
    ["Storsand"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 1, [7] = 1, [8] = 1 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [5] = { [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [6] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [7] = 1, [8] = 1 },
        [7] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [9] = 1 },
        [8] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [9] = 1 },
        [9] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 1, [7] = 1, [8] = 1 },
    },
    ["Tervola"] = {
        [2] = { [1] = 1, [3] = 1, [7] = 1, [9] = 1 },
        [8] = { [3] = 1 },
    },
    ["Tore"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 1, [5] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3 },
        [4] = { [1] = 3, [3] = 3, [5] = 1 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [6] = 3 },
        [6] = { [1] = 3, [3] = 3, [4] = 1, [5] = 3 },
    },
    ["Tromso"] = {
        [1] = { [2] = 3, [3] = 1, [7] = 1 },
        [2] = { [1] = 3, [3] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [3] = { [1] = 1, [2] = 3, [7] = 1, [8] = 1, [9] = 3 },
        [4] = { [5] = 1, [6] = 1, [10] = 3, [11] = 3 },
        [5] = { [4] = 1, [6] = 3, [10] = 3 },
        [6] = { [4] = 1, [5] = 3, [10] = 3, [11] = 1 },
        [7] = { [1] = 1, [2] = 3, [3] = 1, [9] = 1 },
        [8] = { [2] = 3, [3] = 1 },
        [9] = { [2] = 3, [3] = 3, [7] = 1 },
        [10] = { [4] = 3, [5] = 3, [6] = 3, [11] = 3 },
        [11] = { [4] = 3, [6] = 1, [10] = 3 },
    },
    ["Vidsel"] = {
        [1] = { [5] = 1 },
        [2] = { [7] = 1, [8] = 1 },
        [3] = { [4] = 1, [6] = 1, [7] = 1, [8] = 1, [9] = 3, [10] = 3 },
        [4] = { [3] = 1, [6] = 1, [9] = 1 },
        [5] = { [1] = 1 },
        [6] = { [3] = 1, [4] = 1, [7] = 1 },
        [7] = { [2] = 1, [3] = 1, [6] = 1, [8] = 1, [9] = 3, [10] = 3 },
        [8] = { [2] = 1, [3] = 1, [7] = 1, [9] = 3, [10] = 3 },
        [9] = { [3] = 3, [4] = 1, [7] = 3, [8] = 3 },
        [10] = { [3] = 3, [7] = 3, [8] = 3 },
    },
    ["Vuojarvi"] = {
        [1] = { [7] = 1 },
        [2] = { [4] = 1 },
        [3] = { [2] = 1 },
        [4] = { [2] = 1 },
        [5] = { [7] = 3 },
        [6] = { [1] = 1, [5] = 1, [7] = 3 },
        [7] = { [1] = 1, [5] = 3, [6] = 3 },
    },
    ["Zapolyarnyy"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3 },
        [4] = { [1] = 1, [2] = 1, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 1, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 1, [9] = 1 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1 },
    },
    ["ZelenoborskijStorage"] = false,
}
bc.zoneHasRoad = {
    ["Abisko"] = false,
    ["AfrikandaStorage"] = true,
    ["Alakourtti"] = true,
    ["Alta"] = true,
    ["Andoya"] = true,
    ["Apatity"] = true,
    ["Arvidsjaur"] = true,
    ["Banak"] = true,
    ["Bardufoss"] = true,
    ["BergsBasen"] = false,
    ["Boden"] = true,
    ["Bodo"] = true,
    ["Buolbmat"] = false,
    ["Enontekio"] = true,
    ["Evenes"] = true,
    ["GadzhiyevoShipYard"] = true,
    ["Gallivare"] = true,
    ["Guovdageaidnu"] = true,
    ["Hemavan"] = true,
    ["Inari"] = true,
    ["Ivalo"] = true,
    ["Ivalontie"] = true,
    ["Jokkmokk"] = true,
    ["Kalix"] = true,
    ["Kalixfors"] = true,
    ["Kallax"] = true,
    ["Karasjok"] = true,
    ["Kelloselka"] = true,
    ["KemiTornio"] = true,
    ["KilpYavrStorage"] = true,
    ["Kirkenes"] = true,
    ["Kiruna"] = true,
    ["Kittila"] = true,
    ["KoashvaStorage"] = false,
    ["Kovdor"] = true,
    ["Kuusamo"] = true,
    ["Kvikkjokk"] = true,
    ["LaplandiyaStorage"] = true,
    ["LovozeroCCC"] = true,
    ["Luspa"] = false,
    ["Maaninkavaara"] = true,
    ["Maze"] = true,
    ["Monchegorsk"] = true,
    ["MurmanskInternational"] = true,
    ["Olenya"] = true,
    ["Prirechnyi"] = false,
    ["PyaozerskyStorage"] = false,
    ["Rovaniemi"] = true,
    ["SAMAlvik"] = true,
    ["Savukoski"] = true,
    ["Severomorsk1"] = true,
    ["Severomorsk3"] = true,
    ["Silsand"] = true,
    ["SkogsFARP1"] = true,
    ["SkogsFARP2"] = true,
    ["SkogsFARP3"] = true,
    ["SkogsFARP4"] = true,
    ["Skogsbasen"] = false,
    ["Sodankyla"] = true,
    ["Soppero"] = true,
    ["Storsand"] = true,
    ["Tervola"] = false,
    ["Tore"] = true,
    ["Tromso"] = true,
    ["Vidsel"] = true,
    ["Vuojarvi"] = true,
    ["Zapolyarnyy"] = true,
    ["ZelenoborskijStorage"] = true,
}
bc.subZoneRoadPoints = {
    ["Alakourtti-4"] = { x = -84090.602495080995, z = 345416.55206093, distance = 466.38084379119545 },
    ["Alakourtti-5"] = { x = -84403.009969506995, z = 345577.60745652003, distance = 252.08632967467733 },
    ["Alakourtti-6"] = { x = -84186.956517129001, z = 344074.85616954003, distance = 765.87694870446876 },
    ["Alakourtti-7"] = { x = -84098.113374641005, z = 345447.25693357998, distance = 270.83113381250166 },
    ["Alakourtti-8"] = { x = -84020.700303859005, z = 343795.26494109997, distance = 1324.0922671633023 },
    ["Alakourtti-9"] = { x = -83578.252771063999, z = 342779.72841394, distance = 144.87166946662211 },
    ["Banak-2"] = { x = 235310.66103339, z = 87438.360040070998, distance = 1079.3958907324168 },
    ["GadzhiyevoShipYard-7"] = { x = 188867.40107533999, z = 420986.20435027999, distance = 1462.7932701654879 },
    ["Guovdageaidnu-2"] = { x = 113601.73832073, z = 21320.879405510001, distance = 1145.5114839586665 },
    ["Hemavan-8"] = { x = -232155.59620676, z = -331891.12629668001, distance = 1003.6264389650673 },
    ["Inari-10"] = { x = 116357.67963992999, z = 167716.10058761001, distance = 1091.8344021136293 },
    ["Inari-2"] = { x = 116436.24468973999, z = 167706.82748944999, distance = 1199.7430492376384 },
    ["Ivalontie-10"] = { x = 4815.7421239345003, z = 183403.88899109, distance = 1116.773937092918 },
    ["Ivalontie-3"] = { x = 5299.8744505283003, z = 182709.06294209001, distance = 1721.67686475502 },
    ["Ivalontie-6"] = { x = 4956.9933692074001, z = 183201.16538604, distance = 1532.3604747300176 },
    ["Ivalontie-8"] = { x = 5313.4180538286, z = 182689.62518070001, distance = 1290.8703643624387 },
    ["Jokkmokk-2"] = { x = -169451.98966498999, z = -98055.016647668002, distance = 1257.8700013723569 },
    ["Kittila-2"] = { x = -27777.348447329001, z = 100066.75690738999, distance = 1044.2741514725249 },
    ["Kittila-5"] = { x = -29230.363999533001, z = 101212.99995786999, distance = 1166.1177886052064 },
    ["Kovdor-4"] = { x = -20442.652665131998, z = 338100.19930121, distance = 1511.4996115088675 },
    ["Kvikkjokk-2"] = { x = -113526.68394693, z = -205855.22824908001, distance = 1176.4848009149071 },
    ["Kvikkjokk-4"] = { x = -113526.68394693, z = -205855.22824908001, distance = 1046.7331296755747 },
    ["Kvikkjokk-6"] = { x = -113526.68394693, z = -205855.22824908001, distance = 1849.6330972028654 },
    ["Kvikkjokk-8"] = { x = -113526.68394693, z = -205855.22824908001, distance = 1541.5089786210331 },
    ["Maaninkavaara-3"] = { x = -155356.59986208001, z = 270002.69198305003, distance = 1111.2825960185555 },
    ["Maze-2"] = { x = 161524.31051211001, z = 40537.316323017003, distance = 1095.8858904026583 },
    ["Maze-5"] = { x = 162898.42379877, z = 41331.526092093001, distance = 1410.9905850751898 },
    ["Maze-8"] = { x = 161479.23165264999, z = 40470.190899185996, distance = 1840.2990568664084 },
    ["Maze-9"] = { x = 164111.56377779, z = 41294.044194429996, distance = 1164.5158901292855 },
    ["Olenya-7"] = { x = 69244.389019487993, z = 450680.68422279001, distance = 1082.9778163378126 },
    ["Olenya-8"] = { x = 66772.906487029002, z = 449800.87440674001, distance = 1002.3819962871011 },
    ["Severomorsk1-7"] = { x = 165082.97420503999, z = 430589.73653161002, distance = 2242.2684171562441 },
    ["SkogsFARP4-4"] = { x = -194080.56455049, z = 272913.91497814999, distance = 1121.2278833682888 },
    ["Soppero-10"] = { x = 9693.5294622182992, z = -33569.018338679998, distance = 2448.7997046303171 },
    ["Soppero-11"] = { x = 8939.9697099154, z = -33179.716447772997, distance = 1344.2626028208822 },
    ["Soppero-2"] = { x = 9039.2326795934005, z = -33297.874155974001, distance = 2657.4742973989373 },
    ["Soppero-3"] = { x = 10170.350509644, z = -33637.312988758, distance = 1990.2508832603962 },
    ["Soppero-5"] = { x = 9142.0349940297001, z = -33357.992339192999, distance = 2780.9077661973333 },
    ["Soppero-7"] = { x = 9547.6606821793994, z = -33528.175347224002, distance = 2890.2070189444948 },
    ["Soppero-8"] = { x = 9066.8185100555002, z = -33316.800759076999, distance = 3065.2463215591451 },
    ["Storsand-6"] = { x = -192356.04019601, z = -70726.859347046004, distance = 1118.8280351734668 },
    ["Storsand-7"] = { x = -192161.67409519001, z = -70776.217262057995, distance = 2098.530463228803 },
    ["Storsand-8"] = { x = -191511.82968115999, z = -70946.133473572001, distance = 2186.3144940978386 },
    ["Tore-4"] = { x = -233170.52332390001, z = 11610.330995648999, distance = 1692.4070647998462 },
    ["Vuojarvi-5"] = { x = -90510.209918139997, z = 178292.65863441001, distance = 1695.7095079075982 },
    ["Vuojarvi-6"] = { x = -91893.780258319995, z = 179840.33829714, distance = 1271.1730325895371 },
}
-- END MEASURED SUBZONE ROADS
if RankingSystem then
bc.rankFile = (lfs and (lfs.writedir()..'Missions/Saves/Foothold_Ranks.lua')) or 'Foothold_Ranks.lua'
env.info('Foothold - Rank file path: '..bc.rankFile)
end
Hunt = true

zones = {
    --redcarrier          = ZoneCommander:new({                                                         zone='Red Carrier',           side=1,           level=10,                           upgrades=upgrades.redships,                   crates={}, flavorText=flavor.redcarrier}),
    --bluecarrier         = ZoneCommander:new({                                                         zone='Blue Carrier',          side=2,           level=1,                            upgrades=upgrades.blueships,                  crates={}, flavorText=flavor.bluecarrier}),
    
    ---Sweden
    kiruna                = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Kiruna',                side=sideSE,      level=99, size='big',               upgrades=upgrades.kirunaspawn,                crates={}, flavorText=flavor.kiruna, income=0.1}),
    jokkmokk              = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Jokkmokk', ForceHeloFromGround=true,              side=sideSE,      level=99, size='mediumsam',         upgrades=upgrades.jokkmokkspawn,              crates={}, flavorText=flavor.jokkmokk}),
    luspa                 = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Luspa',                 side=sideSE,      level=99, size='small',             upgrades=upgrades.farp2,                      crates={}, flavorText=flavor.luspa}),
    vidsel                = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Vidsel',                side=sideSE,      level=99, size='medium',            upgrades=upgrades.vidselspawn,                crates={}, flavorText=flavor.vidsel}),
    kallax                = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Kallax',                side=sideSE,      level=99, size='mediumsam',         upgrades=upgrades.kallaxspawn,                crates={}, flavorText=flavor.kallax, income=0.1}),
    samalvik              = ZoneCommander:new({facility='none',                                         zone='SAMAlvik',              side=sideSE,      level=99, size='sam',               upgrades=upgrades.samalvikspawn,              crates={}, flavorText=flavor.samalvik}),
    kvikkjokk             = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Kvikkjokk',             side=sideSE,      level=99, size='smallmedium',       upgrades=upgrades.farp4,                      crates={}, flavorText=flavor.kvikkjokk}),
    skogsbasen            = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Skogsbasen',            side=sideSE,      level=99, size='small',             upgrades=upgrades.farp1,                      crates={}, flavorText=flavor.skogsbasen}),
    gallivare             = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Gallivare',             side=sideSE,      level=99, size='small',             upgrades=upgrades.farp4,                      crates={}, flavorText=flavor.gallivare}), ---NOTE! This will be a city in one of the next patches!
    kalixfors             = ZoneCommander:new({facility='airbase',                    isHeloSpawn=true, zone='Kalixfors',             side=sideSE,      level=99, size='smallmedium',       upgrades=upgrades.kalixforsspawn,             crates={}, flavorText=flavor.kalixfors}),
    kalix                 = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Kalix',                 side=sideSE,      level=99, size='smallmedium',       upgrades=upgrades.farp4,                      crates={}, flavorText=flavor.kalix}),
    abisko                = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Abisko',                side=sideSE,      level=99, size='bigsam',            upgrades=upgrades.farp1,                      crates={}}),
    arvidsjaur            = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Arvidsjaur',            side=sideSE,      level=99, size='mediumsam',         upgrades=upgrades.kola,                       crates={}}),
    hemavan               = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Hemavan',               side=0,           level=99, size='small',             upgrades=upgrades.kola,                       crates={}, NeutralAtStart=true}),
    boden                 = ZoneCommander:new({facility='airbase',                    isHeloSpawn=true, zone='Boden',                 side=sideSE,      level=99, size='small',             upgrades=upgrades.kola,                       crates={}}),
    soppero               = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Soppero',               side=sideSE,      level=99, size='bigsam',            upgrades=upgrades.farp1,                      crates={}}),
    storsand              = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Storsand',              side=sideSE,      level=99, size='smallmedium',       upgrades=upgrades.farp1,                      crates={}}),
    tore                  = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Tore',                  side=sideSE,      level=99, size='small',             upgrades=upgrades.farp1,                      crates={}}),
                                                                                           
    ---Norway                                                                              
    andoya                = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Andoya',                side=2,           level=99, size='sam',               upgrades=upgrades.andoyaspawn,                crates={}, flavorText=flavor.andoya}),
    bodo                  = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Bodo',                  side=2,           level=99, size='sam',               upgrades=upgrades.bodospawn,                  crates={}, flavorText=flavor.bodo, income=0.2}),
    kirkenes              = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Kirkenes',              side=sideNO,      level=99, size='smallsam',          upgrades=upgrades.kirkenesspawn,              crates={}, flavorText=flavor.Kirkenes}),
    banak                 = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Banak',                 side=sideNO,      level=99, size='mediumsam',         upgrades=upgrades.banakspawn,                 crates={}, flavorText=flavor.banak, income=0.1}),
    alta                  = ZoneCommander:new({facility='airbase',                    isHeloSpawn=true, zone='Alta',                  side=0,           level=99, size='small',             upgrades=upgrades.altaspawn,                  crates={}, flavorText=flavor.alta,NeutralAtStart=true}),
    karasjok              = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Karasjok',              side=sideNO,      level=99, size='smallmedium',       upgrades=upgrades.farp3,                      crates={}, flavorText=flavor.karasjok}),
    guovdageaidnu         = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Guovdageaidnu',         side=sideNO,      level=99, size='medium',            upgrades=upgrades.farp4,                      crates={}, flavorText=flavor.guovdageaidnu}),
    silsand               = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Silsand',               side=sideNO,      level=99, size='smallmedium',       upgrades=upgrades.farp1,                      crates={}}),
    maze                  = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Maze',                  side=sideNO,      level=99, size='bigsam',            upgrades=upgrades.farp1,                      crates={}}),
    evenes                = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Evenes',                side=sideNO,      level=99, size='bignosam',          upgrades=upgrades.kola,                       crates={}}),
    tromso                = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Tromso',                side=sideNO,      level=99, size='bignosam',          upgrades=upgrades.kola,                       crates={}}),
    bergsbasen            = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='BergsBasen',            side=sideNO,      level=99, size='shorad',            upgrades=upgrades.farp1,                      crates={}, flavorText=flavor.farpalpha}),
    bardufoss             = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Bardufoss',             side=sideNO,      level=99, size='medium',            upgrades=upgrades.bardufossspawn,             crates={}, flavorText=flavor.bardufoss}),
                                                                                           
    ---Finland                                                                             
    kemitornio            = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='KemiTornio',            side=sideFIN,     level=99, size='extrabig',          upgrades=upgrades.kemitorniospawn,            crates={}, flavorText=flavor.kemitornio, income=0.1}),
    rovaniemi             = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Rovaniemi',             side=sideFIN,     level=99, size='extrabig',          upgrades=upgrades.rovaniemispawn,             crates={}, flavorText=flavor.rovaniemi, income=0.2}),
    vuojarvi              = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Vuojarvi',              side=sideFIN,     level=99, size='sam',               upgrades=upgrades.vuojarvispawn,              crates={}, flavorText=flavor.vuojarvi}),
    kuusamo               = ZoneCommander:new({facility='airbase',                    isHeloSpawn=true, zone='Kuusamo',               side=sideFIN_SE,  level=99, size='medium',            upgrades=upgrades.kuusamospawn,               crates={}, flavorText=flavor.kuusamo}),
    savukoski             = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Savukoski',             side=1,           level=99, size='medium',            upgrades=upgrades.farp3,                      crates={}, flavorText=flavor.savukoski}),
    ivalo                 = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Ivalo',                 side=sideFIN,     level=99, size='bigsam',            upgrades=upgrades.ivalospawn,                 crates={}, flavorText=flavor.ivalo, income=0.1}),
    inari                 = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Inari',                 side=sideFIN,     level=99, size='bigsam',            upgrades=upgrades.farp1,                      crates={}}),
    ivalontie             = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Ivalontie',             side=sideFIN,     level=99, size='bigsam',            upgrades=upgrades.farp1,                      crates={}}),
    enontekio             = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Enontekio',             side=sideFIN,     level=99, size='mediumsam',         upgrades=upgrades.kola,                       crates={}}),
    sodankyla             = ZoneCommander:new({facility='airbase',                    isHeloSpawn=true, zone='Sodankyla',             side=sideFIN,     level=99, size='mediumsam',         upgrades=upgrades.kola,                       crates={}}),
    kittila               = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Kittila',               side=sideFIN,     level=99, size='bigsam',            upgrades=upgrades.kittilaspawn,               crates={}, flavorText=flavor.kittila}),
    tervola               = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Tervola',               side=1,           level=99, size='shorad',            upgrades=upgrades.farp1,                      crates={}, flavorText=flavor.tervola}),
    kelloselka            = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Kelloselka',            side=1,           level=99, size='shorad',            upgrades=upgrades.kelloselkacenterspawn,      crates={}, flavorText=flavor.kelloselka}),
    buolbmat              = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Buolbmat',              side=sideFIN,     level=99, size='small',             upgrades=upgrades.buolbmatcenterspawn,        crates={}, flavorText=flavor.buolbmat}),
    maaninkavaara         = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Maaninkavaara',         side=1,           level=99, size='smallsam',          upgrades=upgrades.maaninkavaaracenterspawn,   crates={}, flavorText=flavor.maaninkavaara}),
    skogsfarp1            = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='SkogsFARP1',            side=1,           level=99, size='small',             upgrades=upgrades.skogsfarp,                  crates={}, flavorText=flavor.skogsfarp1}),
    skogsfarp2            = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='SkogsFARP2',            side=1,           level=99, size='small',             upgrades=upgrades.skogsfarp,                  crates={}, flavorText=flavor.skogsfarp2}),
    skogsfarp3            = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='SkogsFARP3',            side=1,           level=99, size='small',             upgrades=upgrades.skogsfarp,                  crates={}, flavorText=flavor.skogsfarp3}),
    skogsfarp4            = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='SkogsFARP4',            side=1,           level=99, size='small',             upgrades=upgrades.skogsfarp,                  crates={}, flavorText=flavor.skogsfarp4}),
                                                                                           
    ---russia                                                                    
    apatity               = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Apatity',               side=1,           level=99, size='smallmedium',       upgrades=upgrades.farp2,                      crates={}, flavorText=flavor.apatity}),
    zapolyarnyy           = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Zapolyarnyy',           side=1,           level=99,                           upgrades=upgrades.farp4,                      crates={}, flavorText=flavor.zapolyarnyy}),
    alakourtti            = ZoneCommander:new({facility='airbase',                    isHeloSpawn=true, zone='Alakourtti',            side=1,           level=99, size='bigsam',            upgrades=upgrades.alakourttispawn,            crates={}, flavorText=flavor.alakourtti}),
    prirechnyi            = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Prirechnyi',            side=1,           level=99, size='small',             upgrades=upgrades.prirechnyispawn,            crates={}, flavorText=flavor.prirechnyi}),
    olenya                = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Olenya',                side=1,           level=99, size='big',               upgrades=upgrades.olenyaspawn,                crates={}, flavorText=flavor.olenya, income=0.2}),
    murmanskinternational = ZoneCommander:new({facility='airbase',                    isHeloSpawn=true, zone='MurmanskInternational', side=1,           level=99, size='mediumsam',         upgrades=upgrades.murmanskinternationalspawn, crates={}, flavorText=flavor.murmanskinternational, income=0.2}),
    severomorsk3          = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Severomorsk3',          side=1,           level=99, size='bigsam',            upgrades=upgrades.severomorsk3spawn,          crates={}, flavorText=flavor.severomorsk3}),
    severomorsk1          = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Severomorsk1',          side=1,           level=99, size='bigsam',            upgrades=upgrades.severomorsk1spawn,          crates={}, flavorText=flavor.severomorsk1}),
    kovdor                = ZoneCommander:new({facility='farp',                       isHeloSpawn=true, zone='Kovdor',                side=1,           level=99, size='small',             upgrades=upgrades.farp1,                      crates={}, flavorText=flavor.kovdor}),
    monchegorsk           = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Monchegorsk',           side=1,           level=99, size='bigsam',            upgrades=upgrades.monchegorskspawn,           crates={}, flavorText=flavor.monchegorsk, income=0.1}),
    laplandiya            = ZoneCommander:new({facility='none',                                         zone='LaplandiyaStorage',     side=1,           level=99,                           upgrades=upgrades.laplandiyaspawn,            crates={}, flavorText=flavor.laplandiya}), --always active, strike target, never supplied
    zelenoborskij         = ZoneCommander:new({facility='none',                                         zone='ZelenoborskijStorage',  side=1,           level=99,                           upgrades=upgrades.zelenoborskijyaspawn,       crates={}, flavorText=flavor.zelenoborskij}), --always active, strike target, never supplied
    lovozeroCCC           = ZoneCommander:new({facility='none',                                         zone='LovozeroCCC',           side=1,           level=99,                           upgrades=upgrades.lovozerocccspawn,           crates={}, flavorText=flavor.LovozeroCCC}), --always active, strike target, never supplied
    gadzhiyevoshipyard    = ZoneCommander:new({facility='none',                                         zone='GadzhiyevoShipYard',    side=1,           level=99, size='small',             upgrades=upgrades.gadzhiyevospawn,            crates={}, flavorText=flavor.shipyard}),  --always active, strike target, never supplied
    
    --special strike target zones
    koashvastorage        = ZoneCommander:new({facility='none',                                         zone='KoashvaStorage',        side=1,           level=99,                           upgrades=upgrades.koashvaspawn,               crates={}, flavorText=flavor.storage}),  --always active, strike target, never supplied
    afrikandastorage      = ZoneCommander:new({facility='none',                                         zone='AfrikandaStorage',      side=1,           level=99,                           upgrades=upgrades.afrikandaspawn,             crates={}, flavorText=flavor.storage}),  --always active, strike target, never supplied
    kilpyavrstorage       = ZoneCommander:new({facility='none',                                         zone='KilpYavrStorage',       side=1,           level=99,                           upgrades=upgrades.kilpyavrspawn,              crates={}, flavorText=flavor.storage}),  --always active, strike target, never supplied
    pyaozerskystorage     = ZoneCommander:new({facility='none',                                         zone='PyaozerskyStorage',     side=1,           level=99,                           upgrades=upgrades.pyaozerskspawn,             crates={}, flavorText=flavor.storage}),  --always active, strike target, never supplied

    --FN
    hiddenKemiRoadblock   = ZoneCommander:new({facility='none',                                         zone='Hidden_KemiRoadblock',  side=0,           level=99, size='armor4',            upgrades=upgrades.hiddenKemiRoadblockGroup,   crates={}, flavorText=flavor.hidden1,NeutralAtStart=true}),
    hiddenForestguard     = ZoneCommander:new({facility='none',                                         zone='Hidden_Forestguard',    side=0,           level=99, size='armor4',            upgrades=upgrades.hiddenForestguardGroup,     crates={}, flavorText=flavor.hidden1,NeutralAtStart=true}),
    hiddenRanuaGuard      = ZoneCommander:new({facility='none',                                         zone='Hidden_RanuaRB',        side=0,           level=99, size='armor3shorad1',     upgrades=upgrades.hiddenRanuaGuardGroup,      crates={}, flavorText=flavor.hidden1,NeutralAtStart=true}),
    hiddenPosioGuard      = ZoneCommander:new({facility='none',                                         zone='Hidden_PosioRB',        side=0,           level=99, size='armor4',            upgrades=upgrades.hiddenPosioGuardGroup,      crates={}, flavorText=flavor.hidden1,NeutralAtStart=true}),
    hiddenVesivoimala     = ZoneCommander:new({facility='none',                                         zone='Hidden_Vesivoimala',    side=1,           level=99, size='HiddenVesivoimala', upgrades=upgrades.hiddenVesivoimalaGroup,     crates={}, flavorText=flavor.hidden1 }),
    --RU
    --those will always be active (until the units are destroyed, they will never get supplies)
    hiddenKandalaksha     = ZoneCommander:new({facility='none',                                         zone='HiddenKandalaksha',     side=1,           level=99, size='HiddenTungozero',   upgrades=upgrades.hiddenKandalakshaGroup,     crates={}, flavorText=flavor.hidden1}),  --always active, strike target
    hiddenLoukhi          = ZoneCommander:new({facility='none',                                         zone='HiddenLoukhi',          side=1,           level=99, size='sam',               upgrades=upgrades.hiddenLoukhiGroup,          crates={}, flavorText=flavor.hidden1}),  --always active, strike target
    hiddenTungozero       = ZoneCommander:new({facility='none',                                         zone='HiddenTungozero',       side=1,           level=99, size='HiddenTungozero',   upgrades=upgrades.hiddenTungozeroGroup,       crates={}, flavorText=flavor.hidden1}),  --always active, strike target
    hiddenMurmanskSea     = ZoneCommander:new({facility='none',                                         zone='HiddenMurmanskSea',     side=1,           level=99,                           upgrades=upgrades.hiddenMurmanskNavalGroup,   crates={}, flavorText=flavor.hidden1}),  --always active, ships
    hiddenOlenyaEWR       = ZoneCommander:new({facility='none',                                         zone='HiddenOlenyaEWR',       side=1,           level=99, size='sam',               upgrades=upgrades.hiddenOlenyaEWRspawn,       crates={}, flavorText=flavor.hidden1}),  --always active, EWR
    hiddenewr             = ZoneCommander:new({facility='none',                                         zone='HiddenEWRScattered',    side=1,           level=99,                           upgrades=upgrades.HiddenScatteredEWR,         crates={}, flavorText=flavor.hiddenewr}),  --EWR Scattered
    
}

if ColdWarTechEra then

    CapPlaneTemplate = {
        'RED_MIG29A_Load1',
        'RED_MIG29A_Load2',
        'RED_SU27_EW',
        'RED_MIG21Bis_Load1',
        'RED_MIG21Bis_Load2',
        'RED_MIG23MLD',
        'RED_MIG25PD',
        'BLUE_HORNET_CW',
        'BLUE_F15C_CW',
        'BLUE_F14A',
    }
    CasPlaneTemplate = {
		'RED_SU25_OneShip_Load1',
		'RED_SU25_OneShip_Load2',
		'RED_SU25_OneShip_Load3',
        'RED_SU25_TwoShip_Load1',
		'RED_SU25_TwoShip_Load2',
		'RED_SU25_TwoShip_Load3',
        'RED_Mirage_F1BQ_Load1',
        'RED_Mirage_F1BQ_Load2',
        'BLUE_F4E_Load1',
        'BLUE_F4E_Load2',
    }
    SeadPlaneTemplate = {
        'RED_SU-24M_TWOSHIP',
        'RED_SU-24M_ONESHIP',
    }
    CasHeloTemplate = {
        'RED_Mi-24V_ONESHIP',
        'RED_Mi-24V_TWOSHIP',
        'BLUE_UH-1H_CAS',
        'BLUE_UH-1H_CAS_TwoShip',
    }
    HeloSupplyTemplate = {
        'RED_MI-8',
        'RED_MI-8_2',
        'BLUE_CH-47',
        'BLUE_CH-47_2',
        'BLUE_UH-60A',
        'BLUE_UH-1H',    
    }
    AttackConvoy = {
        "AttackConvoy CW 1",
        "AttackConvoy CW 2",
        "AttackConvoy CW 3",
        "AttackConvoy CW 4",
    }
    GroundAttackConvoy = {
        "GroundAttackConvoy CW 1",
        "GroundAttackConvoy CW 2",
    }
    if Era == 'Vietnam' then
        AttackConvoy = {
            "AttackConvoy CW 2",
            "AttackConvoy CW 3",
        }
        GroundAttackConvoy = {
            "GroundAttackConvoy VT 1",
        }
    end
	RunwayStrikePlaneTemplate = {
        "RED_MIG-27K_RUNWAY",
        "RED_MIRAGE_F1_RUNWAY",
    }
else

    CapPlaneTemplate = {
        'RED_MIG29S_Load1',
		'RED_MIG29S_Load2',
        'RED_MIG29A_Load1',
        'RED_MIG29A_Load2',
        'RED_SU27_Load1',
        'RED_SU27_Load2',
        'RED_MIG21Bis_Load1',
        'RED_MIG21Bis_Load2',
        'RED_MIG23MLD',
        'RED_MIG31',
        'BLUE_HORNET',
        'BLUE_F15C',
        'BLUE_F16C',
        'BLUE_F14B',
        'BLUE_M-2000C',
    }
    HeloSupplyTemplate = {
        'RED_MI-8',
        'RED_MI-8_2',
        'BLUE_CH-47',
        'BLUE_CH-47_2',
        'BLUE_UH-60A',
    }
    CasPlaneTemplate = {
		'RED_SU25_OneShip_Load1',
		'RED_SU25_OneShip_Load2',
		'RED_SU25_OneShip_Load3',
        'RED_SU25_TwoShip_Load1',
		'RED_SU25_TwoShip_Load2',
		'RED_SU25_TwoShip_Load3',
		'RED_SU25T_OneShip_Load1',
		'RED_SU25T_OneShip_Load2',
		'RED_SU25T_OneShip_Load3',
		'RED_SU25T_TwoShip_Load1',
		'RED_SU25T_TwoShip_Load2',
		'RED_SU25T_TwoShip_Load3',
        'RED_Mirage_F1BQ_Load1',
        'RED_Mirage_F1BQ_Load2',
        'RED_MIG21_BIS_ONE_SHIP',
        'RED_MIG21_BIS_TWO_SHIP',
        'BLUE_F4E_Load1',
        'BLUE_F4E_Load2',
    }
    SeadPlaneTemplate = {
        'RED_JF17_ONESHIP_SEAD',
        'RED_JF17_TWOSHIP_SEAD',
        'RED_SU25T_ONESHIP_SEAD',
        'RED_SU25T_TWOSHIP_SEAD',
        'RED_SU-34_ONESHIP_Load1',
        'RED_SU-34_ONESHIP_Load2',
        'RED_SU-34_TWOSHIP_Load1',
        'RED_SU-34_TWOSHIP_Load2',
        'RED_SU-24M_TWOSHIP',
        'RED_SU-24M_ONESHIP',
    }
    CasHeloTemplate ={
        'RED_Mi-24P_ONESHIP',
        'RED_Mi-24P_TWOSHIP',
        'RED_M-28N_ONESHIP_Load1',
        'RED_M-28N_ONESHIP_Load2',
        'RED_M-28N_TWOSHIP_Load1',
        'RED_M-28N_TWOSHIP_Load2',
        'BLUE_AH-64D_ONESHIP',
        'BLUE_AH-64D_TWOSHIP',
        'BLUE_AH-64D_TwoShip_Load2',
        'BLUE_AH-1W',
        'BLUE_SA342M',
        'BLUE_SA342M_TwoShip',
        'OH_58D',
        'OH_58D_TwoShip',
    }
    AttackConvoy = {
        "AttackConvoy 1",
        "AttackConvoy 2",
        "AttackConvoy 3",
        "AttackConvoy 4",
    }
    GroundAttackConvoy = {
        "GroundAttackConvoy 1",
        "GroundAttackConvoy 2",
        "GroundAttackConvoy 3",
    }
	RunwayStrikePlaneTemplate = {
        "RED_MIG-27K_RUNWAY",
        "RED_SU-33_RUNWAY",
        "RED_MIRAGE_F1_RUNWAY",
    }
end

-- Build final AI air template sets from Foothold Config.lua.
AllCapPlaneTemplates = {
	'RED_JF17_CAP_SD10x4_PL5Ex2',
	'RED_MIG15BIS_CAP_GUNS_TANKS',
	'RED_MIG19P_CAP_K13A',
	'RED_MIRAGE_F1CE_CAP_S530Fx2_MAGIC2x2',
	'RED_MIRAGE_F1CE_CAP_R530F_EMx2_MAGIC2x2',
	'RED_MIRAGE_F1EE_CAP_S530Fx2_MAGIC2x2_ECM',
	'RED_MIG29S_CAP_R77x3_R27ET_R73x2',
	'RED_MIG29S_CAP_R77x2_R73x2_TANKSx3',
	'RED_J-11A_CAP_PL12x6_R27ETx2_ECM',
	'RED_J-11A_CAP_R77x4_R27ETx2_R-73x2_ECM',
	'RED_SU30_CAP_R77x6_R27ETx2_ECM',
	'RED_MIG29A_CAP_R73x4_R27R2x',
	'RED_MIG29A_CAP_R73x4_R27ER2X',
	'RED_SU27_CAP_R27Rx4_R27ER_R73x3_ECM',
	'RED_SU27_CAP_R27ERx6_R73x2_ECM',
	'RED_MIG21BIS_CAP_R3Rx4',
	'RED_MIG21BIS_CAP_R3Rx2_R3Sx2',
	'RED_MIG21BIS_CAP_R3Rx2_R35x2',
	'RED_MIG23MLD_CAP_R24Rx2_R60Mx2',
	'RED_MIG31_CAP_R33x4_R40Tx2',
	'RED_SU27_CAP_R27ERx5_R73x3_ECM',
	'RED_MIG25PD_CAP_R40Rx2_R60Mx2',
	'RED_L39C_CAP_R3S2X',
	'BLUE_F86F_CAP_GAR8x2',
	'BLUE_F100D_CAP_AIM9Ex2',
	'BLUE_F5E3_CAP_AIM9Bx2',
	'BLUE_FA18C_CAP_AIM120Cx6_AIM9Xx2',
	'BLUE_F15C_CAP_AIM120Bx3_AIM120Cx5',
	'BLUE_F16C_CAP_AIM120Bx4_AIM120C_AIM9M',
	'BLUE_F16_CAP_AIM120Cx5_AIM9Xx1',
	'BLUE_F14B_CAP_AIM54A_MK47x4_AIM7Mx2_AIM9Mx2_TANKSx2',
	'BLUE_F14B_CAP_AIM54C_MK47x4_AIM7Mx2_AIM9Mx2_TANKSx2',
	'BLUE_F14B_CAP_AIM54C_MK60x4_AIM7Mx2_AIM9Mx2_TANKSx2',
	'BLUE_M2000C_CAP_S530Dx2_MAGIC2x2',
	'BLUE_F4E_CAP_AIM7E2x4_AIM9Jx4_TANKSx3_ALE40',
	'BLUE_FA18C_CAP_AIM7Mx6_AIM9Mx2',
	'BLUE_F15C_CAP_AIM7Mx4_AIM9Mx4',
	'BLUE_F14A_CAP_AIM54A_MK47x6_AIM9Mx2_TANKSx2',
	'BLUE_F14A_CAP_AIM54A_MK47x2_AIM7Fx3_AIM9Lx2_TANKSx2',
}

AllCasPlaneTemplates = {
	'RED_SU25_CAS_KH25ML_S25Lx2_FAB500M62x2_B8x2_SPPU_1SHIP',
	'RED_SU25_CAS_FAB250x2_FAB500M62x2_B8x2_S24Bx2_1SHIP',
	'RED_SU25_CAS_KH25MLx2_S25Lx2_FAB500M62x2_B13x2_1SHIP',
	'RED_SU25_CAS_KH25ML_S25Lx2_FAB500M62x2_B8x2_SPPU_2SHIP',
	'RED_SU25_CAS_FAB250x2_FAB500M62x2_B8x2_S24Bx2_2SHIP',
	'RED_SU25_CAS_KH25MLx2_S25Lx2_FAB500M62x2_B13x2_2SHIP',
	'RED_SU25T_CAS_KH25MPx2_VIKHRx2_KH29Tx2_1SHIP',
	'RED_SU25T_CAS_KH25MLx4_KH29Tx2_1SHIP',
	'RED_SU25T_CAS_VIKHRx2_FAB500M62x2_KH29Tx2_1SHIP',
	'RED_SU25T_CAS_KH25MPx2_VIKHRx2_KH29Tx2_2SHIP',
	'RED_SU25T_CAS_KH25MLx4_KH29Tx2_2SHIP',
	'RED_SU25T_CAS_VIKHRx2_FAB500M62x2_KH29Tx2_2SHIP',
	'RED_MIRAGE_F1BQ_CAS_SAMP400x2_SAMP250x2_2SHIP',
	'RED_MIRAGE_F1BQ_CAS_MIXED_SNEB_SAMP_2SHIP',
	'RED_MIG21BIS_CAS_RBK250x2_UB32x2_1SHIP',
	'RED_MIG21BIS_CAS_RBK250x2_UB32x2_2SHIP',
	'RED_MIG21BIS_CAS_S24Bx4_1SHIP',
	'RED_MIG21BIS_CAS_S24Bx4_2SHIP',
	'RED_MIG21BIS_CAS_KH66x2_FAB250x2_1SHIP',
	'RED_MIG21BIS_CAS_KH66x2_FAB250x2_2SHIP',
	'RED_MIG15BIS_CAS_FAB100Mx2_1SHIP',
	'RED_MIG15BIS_CAS_FAB100Mx2_2SHIP',
	'RED_MIG19P_CAS_K13Ax2_ORO57Kx2_PTB760x2_1SHIP',
	'RED_MIG19P_CAS_K13Ax2_ORO57Kx2_PTB760x2_2SHIP',
	'RED_MIG19P_CAS_K13Ax2_FAB250x2_ORO57Kx2_1SHIP',
	'RED_MIG19P_CAS_K13Ax2_FAB250x2_ORO57Kx2_2SHIP',
	'RED_L39C_CAS_S5M2XHE_1SHIP',
	'RED_L39C_CAS_S5M2XHE_2SHIP',
	'RED_L39C_CAS_FAB100Mx2_1SHIP',
	'RED_L39C_CAS_FAB100Mx2_2SHIP',
	'BLUE_F4E_CAS_WALLEYEIIx2_GBU12x2_PAVESPIKE_2SHIP',
	'BLUE_F4E_CAS_AGM65Dx6_GBU12x2_PAVESPIKE_2SHIP',
	'BLUE_F16_CAS_AGM65Dx4_GBU12x2_PAVESPIKE_2SHIP',
	'BLUE_F4E_CAS_M117x12_AIM7E2x3_TANKSx2_ALQ131',
	'BLUE_F4E_CAS_AGM12Bx2_AIM7E2x3_TANK600_ALQ131',
	'BLUE_F4E_CAS_WALLEYEIx4_TANK600_ALQ131',
	'BLUE_F4E_CAS_WALLEYEIx2_AGM65Ax4_TANK600_ALQ131',
	'BLUE_F100D_CAS_MK82x8_TANKSx2_2SHIP',
	'BLUE_F100D_CAS_M117x6_TANKSx2_2SHIP',
	'BLUE_F5E3_CAS_MK82LDx4_AIM9Bx2_TANK275_2SHIP',
	'BLUE_F5E3_CAS_MK82SEx4_AIM9Bx2_TANK275_2SHIP',
	'BLUE_F86F_CAS_AIM9Bx2_HVARx8_TANKSx2_2SHIP',
	'BLUE_F86F_CAS_AIM9Bx2_M117x2_2SHIP',
}

AllSeadPlaneTemplates = {
	'RED_JF17_SEAD_LD10x2_PL5EIIx2_SPJ_TANKSx2_1SHIP',
	'RED_JF17_SEAD_LD10x2_PL5EIIx2_SPJ_TANKSx2_2SHIP',
	'RED_SU25T_SEAD_KH58Ux2_KH25MPU_S24B_B13x2_R73x2_1SHIP',
	'RED_SU25T_SEAD_KH58Ux2_KH25MPU_S24B_B13x2_R73x2_2SHIP',
	'RED_SU34_SEAD_KH31Px4_R77x2_R27Rx2_R73x2_1SHIP',
	'RED_SU34_SEAD_KH31Px2_KH58Ux2_BETAB500SHP_R27ERx2_R27R_R73x2_1SHIP',
	'RED_SU34_SEAD_KH31Px4_R77x2_R27Rx2_R73x2_2SHIP',
	'RED_SU34_SEAD_KH31Px2_KH58Ux2_BETAB500SHP_R27ERx2_R27R_R73x2_2SHIP',
	'RED_SU24M_SEAD_KH58x2_FAB1500M54_L081_R60Mx4_2SHIP',
	'RED_SU24M_SEAD_KH31Px2_KH25MLx2_FAB1500M54_L081_1SHIP',
	'RED_SU17M4_SEAD_KH25MRx4_R60x2_TANKSx2_1SHIP',
	'RED_SU17M4_SEAD_KH25MRx4_R60x2_TANKSx2_2SHIP',
	'BLUE_F100D_SEAD_AGM45Ax2_CBU7x2_TANKSx2_2SHIP',
	'BLUE_F4E_SEAD_AGM45Ax4_AIM7E2x3_TANK600_ALQ131',
	'BLUE_F16_SEAD_AGM88Cx4_AIM120Cx2_AIM9Xx2',
	'BLUE_F18_SEAD_AGM88Cx2_ADM141Ax6_AIM120Cx1_AIM9Xx2',
	'BLUE_F18_SEAD_AGM88Cx2_AGM154CAx4_AIM120Cx1_AIM9Xx2',
}

AllRunwayStrikePlaneTemplates = {
	'RED_MIG27K_RUNWAY_BETAB500x2_FAB250x2_R60Mx4_3SHIP',
	'RED_SU33_RUNWAY_BETAB500x4_R27ERx4_R73x2_3SHIP',
	'RED_MIRAGE_F1EE_RUNWAY_DURANDALx6_S530Fx2_AIM9JULIx2_3SHIP',
	'RED_MIG21BIS_RUNWAY_BETAB500x2_R3Rx2_TANK490_3SHIP',
}

AllCasHeloTemplates = {
	'RED_MI8_CAS_FAB100x4_UPK23x2_KORD_PKT_1SHIP',
	'RED_MI8_CAS_FAB100x4_UPK23x2_KORD_PKT_2SHIP',
	'RED_MI8_CAS_GUV_YAKB_GSHPx2_KORD_PKT_1SHIP',
	'RED_MI8_CAS_GUV_YAKB_GSHPx2_KORD_PKT_2SHIP',
	'RED_MI24P_CAS_9M114x8_B8x2_1SHIP',
	'RED_MI24P_CAS_9M114x8_B8x2_2SHIP',
	'RED_MI24P_CAS_B13Lx2_B8x2_1SHIP',
	'RED_MI24P_CAS_B13Lx2_B8x2_2SHIP',
	'RED_MI28N_CAS_9M120x8_9M120Fx8_B13x2_1SHIP',
	'RED_MI28N_CAS_9M114x8_B8x2_1SHIP',
	'RED_MI28N_CAS_9M114x8_B8x2_2SHIP',
	'RED_MI28N_CAS_9M120x8_9M120Fx8_B13x2_2SHIP',
	'RED_MI24V_CAS_B8x2_B13x2_1SHIP',
	'RED_MI24V_CAS_B8x2_B13x2_2SHIP',
	'BLUE_AH64D_CAS_AGM114Kx4_AGM114Lx4_M261x2_FCR_1SHIP',
	'BLUE_AH64D_CAS_AGM114Kx4_AGM114Lx4_M261x2_FCR_2SHIP',
	'BLUE_AH64D_CAS_AGM114Kx8_M261x2_1SHIP',
	'BLUE_AH64D_CAS_AGM114Kx8_M261x2_2SHIP',
	'BLUE_AH1W_CAS_AGM114Kx8_M260x2_1SHIP',
	'BLUE_SA342M_CAS_HOT3x4_1SHIP',
	'BLUE_SA342M_CAS_HOT3x4_2SHIP',
	'BLUE_OH58D_CAS_AGM114x2_APKWS_1SHIP',
	'BLUE_OH58D_CAS_AGM114x2_APKWS_2SHIP',
	'BLUE_UH1H_CAS_XM158x2_M134x3_M60_1SHIP',
	'BLUE_UH1H_CAS_XM158x2_M134x3_M60_2SHIP',
}

AllSupplyHeloTemplates = {
	'RED_MI8_SUPPLY_KORD',
	'RED_MI8_SUPPLY_KORD_PKT',
	'BLUE_CH47_SUPPLY_M240Hx2',
	'BLUE_CH47_SUPPLY_M60Dx3',
	'BLUE_UH60A_SUPPLY_UNARMED',
	'BLUE_UH1H_SUPPLY_UNARMED',
}

CapPlaneTemplate = BuildEnabledTemplateList(AllCapPlaneTemplates, RedCapPlaneEnabled, BlueCapPlaneEnabled)
CasPlaneTemplate = BuildEnabledTemplateList(AllCasPlaneTemplates, RedCasPlaneEnabled, BlueCasPlaneEnabled)
SeadPlaneTemplate = BuildEnabledTemplateList(AllSeadPlaneTemplates, RedSeadPlaneEnabled, BlueSeadPlaneEnabled)
RunwayStrikePlaneTemplate = BuildEnabledTemplateList(AllRunwayStrikePlaneTemplates, RedRunwayStrikePlaneEnabled)
CasHeloTemplate = BuildEnabledTemplateList(AllCasHeloTemplates, RedCasHeloEnabled, BlueCasHeloEnabled)
HeloSupplyTemplate = BuildEnabledTemplateList(AllSupplyHeloTemplates, RedSupplyHeloEnabled, BlueSupplyHeloEnabled)

ArtilleryConvoyLong = {
		"ArtilleryConvoyLong 1",
	}
ArtilleryConvoyShort = {
		"ArtilleryConvoyShort 1",
	}
	if Era == 'Vietnam' then
		ArtilleryConvoyShort = {
			"ArtilleryConvoyShort VT 1",
		}
	end
	SupplyConvoy = {
		"SupplyConvoy 1",
		"SupplyConvoy 2",
		"SupplyConvoy 3",
		"SupplyConvoy_Blue 1",
	}
	PlaneSupplyTemplate = {
		"IL-76MD",
		"C-130J-30",
		"AN-30M",
	}
	InsurgentConvoy = {
    
    "InsurgentConvoy 1",
    "InsurgentConvoy 2",
	}

function CasAltitude() return math.random(15,25)*1000 end
function CapAltitude() return math.random(22,32)*1000 end
function SeadAltitude() return math.random(25,33)*1000 end
function RunwayStrikeAltitude() return math.random(23,28)*1000 end

zones.bodo:addGroups({
    DirectorCapability:new({name='Bodo-supply-Hemavan', mission='supply',template='HeloSupplyTemplate', targetzone='Hemavan'}),
    DirectorCapability:new({name='Bodo-attack-Hemavan-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Hemavan'}),
    DirectorCapability:new({name='Bodo-supply-Kvikkjokk', mission='supply',template='HeloSupplyTemplate', targetzone='Kvikkjokk'}),
    DirectorCapability:new({name='Bodo-supply-Bergsbasen', mission='supply',template='HeloSupplyTemplate', targetzone='BergsBasen'}),
    DirectorCapability:new({name='Bodo-supply-Skogsbasen', mission='supply',template='HeloSupplyTemplate', targetzone='Skogsbasen'}),
    DirectorCapability:new({name='Bodo-supply-Andoya', mission='supply',template='PlaneSupplyTemplate', targetzone='Andoya'}),
    DirectorCapability:new({name='Bodo-supply-Kiruna', mission='supply',template='PlaneSupplyTemplate', targetzone='Kiruna'}),
    DirectorCapability:new({name='Bodo-supply-Vidsel', mission='supply',template='PlaneSupplyTemplate', targetzone='Vidsel'}),
    DirectorCapability:new({name='Bodo-supply-Kallax', mission='supply',template='PlaneSupplyTemplate', targetzone='Kallax'}),
    DirectorCapability:new({name='Bodo-patrol-Kiruna-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Kiruna', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Bodo-patrol-BergsBasen-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='BergsBasen', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Bodo-attack-BergsBasen-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Skogsbasen', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Bodo-patrol-Kittila-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Kittila', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Bodo-attack-BergsBasen-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='BergsBasen'}),
})

zones.andoya:addGroups({
    DirectorCapability:new({name='Andoya-supply-Bardufoss', mission='supply',template='PlaneSupplyTemplate', targetzone='Bardufoss'}),
    DirectorCapability:new({name='Andoya-supply-Bodo', mission='supply',template='PlaneSupplyTemplate', targetzone='Bodo'}),
    DirectorCapability:new({name='Andoya-supply-Banak', mission='supply',template='PlaneSupplyTemplate', targetzone='Banak'}),
    DirectorCapability:new({name='Andoya-supply-Ivalo', mission='supply',template='PlaneSupplyTemplate', targetzone='Ivalo'}),
    DirectorCapability:new({name='Andoya-supply-Kirkenes', mission='supply',template='PlaneSupplyTemplate', targetzone='Kirkenes'}),
    DirectorCapability:new({name='Andoya-supply-Silsand', mission='supply',template='HeloSupplyTemplate', targetzone='Silsand'}),
    DirectorCapability:new({name='Andoya-supply-Evenes', mission='supply',template='HeloSupplyTemplate', targetzone='Evenes'}),
    DirectorCapability:new({name='Andoya-patrol-Banak-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Banak', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Andoya-patrol-Ivalo-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Ivalo', Altitude = CapAltitude()})
})

zones.bergsbasen:addGroups({
    DirectorCapability:new({name='Bergsbasen-supply-Kvikkjokk', mission='supply',template='HeloSupplyTemplate', targetzone='Kvikkjokk'}),
    DirectorCapability:new({name='Bergsbasen-supply-Skogsbasen', mission='supply',template='HeloSupplyTemplate', targetzone='Skogsbasen'})
})

zones.kvikkjokk:addGroups({
    DirectorCapability:new({name='Kvikkjokk-supply-Skogsbasen', mission='supply',template='HeloSupplyTemplate', targetzone='Skogsbasen'}),
    DirectorCapability:new({name='Kvikkjokk-supply-Jokkmokk', mission='supply',template='HeloSupplyTemplate', targetzone='Jokkmokk'}),
})

zones.skogsbasen:addGroups({
    DirectorCapability:new({name='Skogsbasen-supply-Kvikkjokk', mission='supply',template='HeloSupplyTemplate', targetzone='Kvikkjokk'}),
    DirectorCapability:new({name='Skogsbasen-supply-Gallivare', mission='supply',template='HeloSupplyTemplate', targetzone='Gallivare'}),
})

zones.gallivare:addGroups({
    DirectorCapability:new({name='Gallivare-supply-Skogsbasen', mission='supply',template='HeloSupplyTemplate', targetzone='Skogsbasen'}),
    DirectorCapability:new({name='Gallivare-supply-Jokkmokk', mission='supply',template='HeloSupplyTemplate', targetzone='Jokkmokk'}),
})

zones.bardufoss:addGroups({
    DirectorCapability:new({name='Bardufoss-supply-Evenes', mission='supply',template='HeloSupplyTemplate', targetzone='Evenes'}),
    DirectorCapability:new({name='Bardufoss-attack-Evenes-Cas', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Evenes', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Bardufoss-supply-Tromso', mission='supply',template='HeloSupplyTemplate', targetzone='Tromso'}),
    DirectorCapability:new({name='Bardufoss-attack-Silsand-surface', mission='attack',template='AttackConvoy', targetzone='Silsand', type='surface'}),
    DirectorCapability:new({name='Bardufoss-supply-Silsand-surface', mission='supply',template='SupplyConvoy', targetzone='Silsand', type='surface'}),
    DirectorCapability:new({name='Bardufoss-patrol-Bardufoss-Cap', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='Bardufoss', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Bardufoss-patrol-Kiruna-Cap', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='Kiruna', Altitude = CapAltitude()}),

})

zones.vidsel:addGroups({
    DirectorCapability:new({name='Vidsel-supply-Hemavan', mission='supply',template='HeloSupplyTemplate', targetzone='Hemavan'}),
    DirectorCapability:new({name='Vidsel-supply-Gallivare', mission='supply',template='HeloSupplyTemplate', targetzone='Gallivare'}),
    DirectorCapability:new({name='Vidsel-supply-Jokkmokk', mission='supply',template='HeloSupplyTemplate', targetzone='Jokkmokk'}),
    DirectorCapability:new({name='Vidsel-supply-Kallax', mission='supply',template='HeloSupplyTemplate', targetzone='Kallax'}),
    DirectorCapability:new({name='Vidsel-supply-Arvidsjaur', mission='supply',template='HeloSupplyTemplate', targetzone='Arvidsjaur'}),
    DirectorCapability:new({name='Vidsel-attack-Arvidsjaur-surface', mission='attack',template='AttackConvoy', targetzone='Arvidsjaur', type='surface'}),
    DirectorCapability:new({name='Vidsel-supply-Arvidsjaur-surface', mission='supply',template='SupplyConvoy', targetzone='Arvidsjaur', type='surface'}),
    DirectorCapability:new({name='Vidsel-patrol-Rovaniemi-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Rovaniemi', Altitude = CapAltitude()})
})

zones.kallax:addGroups({
    DirectorCapability:new({name='Kallax-supply-Arvidsjaur', mission='supply',template='HeloSupplyTemplate', targetzone='Arvidsjaur'}),
    DirectorCapability:new({name='Kallax-supply-Kalix', mission='supply',template='HeloSupplyTemplate', targetzone='Kalix'}),
    DirectorCapability:new({name='Kallax-supply-Boden', mission='supply',template='HeloSupplyTemplate', targetzone='Boden'}),
    DirectorCapability:new({name='Kallax-attack-Boden-surface', mission='attack',template='AttackConvoy', targetzone='Boden', type='surface'}),
    DirectorCapability:new({name='Kallax-supply-Boden-surface', mission='supply',template='SupplyConvoy', targetzone='Boden', type='surface'}),
    DirectorCapability:new({name='Kallax-supply-SAMAlvik', mission='supply',template='SupplyConvoy', targetzone='SAMAlvik', type ='surface'}),
    DirectorCapability:new({name='Kallax-supply-KemiTornio', mission='supply',template='PlaneSupplyTemplate', targetzone='KemiTornio'}),
    DirectorCapability:new({name='Kallax-patrol-Jokkmokk-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Jokkmokk', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Kallax-attack-Jokkmokk-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Jokkmokk', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Kallax-attack-Vidsel', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Vidsel'}),
    DirectorCapability:new({name='Kallax-patrol-kvikkjokk', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Kvikkjokk', Altitude = CapAltitude()}),
    --GroupCommander:new({name='Kallax-AWACS', mission='patrol',targetzone='Vidsel'})
})

zones.banak:addGroups({
    DirectorCapability:new({name='Banak-supply-Guovdageaidnu', mission='supply',template='HeloSupplyTemplate', targetzone='Guovdageaidnu'}),
    DirectorCapability:new({name='Banak-supply-Buolbmat', mission='supply',template='HeloSupplyTemplate', targetzone='Buolbmat'}),
    DirectorCapability:new({name='Banak-supply-Karasjok', mission='supply',template='HeloSupplyTemplate', targetzone='Karasjok'}),
    DirectorCapability:new({name='Banak-supply-Ivalo', mission='supply',template='PlaneSupplyTemplate', targetzone='Ivalo'}),
    DirectorCapability:new({name='Banak-supply-Kirkenes', mission='supply',template='PlaneSupplyTemplate', targetzone='Kirkenes'}),
    DirectorCapability:new({name='Banak-attack-Bardufoss-Cap', mission='attack',template='CapPlaneTemplate',MissionType='CAP', targetzone='Kirkenes', Altitude = CapAltitude()}),
})

zones.alta:addGroups({
    DirectorCapability:new({name='Alta-supply-Banak', mission='supply',template='HeloSupplyTemplate', targetzone='Banak'}),
})

zones.kirkenes:addGroups({
    DirectorCapability:new({name='Kirkenes-supply-Murmansk', mission='supply',template='PlaneSupplyTemplate', targetzone='MurmanskInternational'}),
    DirectorCapability:new({name='Kirkenes-supply-Prirechnyi', mission='supply',template='HeloSupplyTemplate', targetzone='Prirechnyi'}),
    DirectorCapability:new({name='Kirkenes-supply-Zapolyaryy', mission='supply',template='HeloSupplyTemplate', targetzone='Zapolyarnyy'}),
    DirectorCapability:new({name='Kirkenes-attack-Zapolyarnyy-surface', mission='attack',template='AttackConvoy', targetzone='Zapolyarnyy', type='surface'}),
    DirectorCapability:new({name='Kirkenes-supply-Zapolyarnyy-surface', mission='supply',template='SupplyConvoy', targetzone='Zapolyarnyy', type='surface'}),
    DirectorCapability:new({name='Kirkenes-supply-Buolbmat', mission='supply',template='HeloSupplyTemplate', targetzone='Buolbmat'}),
    DirectorCapability:new({name='Kirkenes-supply-Severosmorsk1', mission='supply',template='PlaneSupplyTemplate', targetzone='Severomorsk1'}),
    DirectorCapability:new({name='Kirkenes-supply-Ivalo', mission='supply',template='PlaneSupplyTemplate', targetzone='Ivalo'}),
    --GroupCommander:new({name='Kirkenes-AWACS', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Ivalo', Altitude = CapAltitude()})
})

zones.zapolyarnyy:addGroups({
    DirectorCapability:new({name='Zapolyarnyy-supply-Prirechnyi', mission='supply',template='HeloSupplyTemplate', targetzone='Prirechnyi'}),
    DirectorCapability:new({name='Zapolyarnyy-attack-Kirkenes-surface', mission='attack',template='AttackConvoy', targetzone='Kirkenes', type='surface'}),
    DirectorCapability:new({name='Zapolyarnyy-supply-Kirkenes-surface', mission='supply',template='SupplyConvoy', targetzone='Kirkenes', type='surface'})
})

zones.prirechnyi:addGroups({
    DirectorCapability:new({name='Prirechnyi-supply-Zapolyarnyy', mission='supply',template='HeloSupplyTemplate', targetzone='Zapolyarnyy'}),
})

zones.kittila:addGroups({
    DirectorCapability:new({name='Kittila-supply-Vuojarvi', mission='supply',template='HeloSupplyTemplate', targetzone='Vuojarvi'}),
    DirectorCapability:new({name='Kittila-attack-Kiruna-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Kiruna', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Kittila-attack-Kiruna-Cap', mission='attack',template='CapPlaneTemplate',MissionType='CAP', targetzone='Kiruna', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Kittila-attack-Kiruna-Runway', mission='attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone='Kiruna', Altitude = RunwayStrikeAltitude()}),
})

zones.ivalo:addGroups({
    DirectorCapability:new({name='Ivalo-supply-Karasjok', mission='supply',template='HeloSupplyTemplate', targetzone='Karasjok'}),
    DirectorCapability:new({name='Ivalo-supply-Luspa', mission='supply',template='HeloSupplyTemplate', targetzone='Luspa'}),
    DirectorCapability:new({name='Ivalo-supply-Guovdageaidnu', mission='supply',template='HeloSupplyTemplate', targetzone='Guovdageaidnu'}),
    DirectorCapability:new({name='Ivalo-supply-Inari', mission='supply',template='HeloSupplyTemplate', targetzone='Inari'}),
    DirectorCapability:new({name='Ivalo-supply-Ivalontie', mission='supply',template='HeloSupplyTemplate', targetzone='Ivalontie'}),
    DirectorCapability:new({name='Ivalo-attack-Inari-surface', mission='attack',template='AttackConvoy', targetzone='Inari', type='surface'}),
    DirectorCapability:new({name='Ivalo-supply-Inari-surface', mission='supply',template='SupplyConvoy', targetzone='Inari', type='surface'}),
    DirectorCapability:new({name='Ivalo-Patrol-Karasjok-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Karasjok', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Ivalo-Patrol-Gallivare-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Gallivare', Altitude = CapAltitude()})
})

zones.severomorsk1:addGroups({
    DirectorCapability:new({name='Severomorsk1-supply-Murmansk', mission='supply',template='PlaneSupplyTemplate', targetzone='MurmanskInternational'}),
    DirectorCapability:new({name='Severomorsk1-supply-Severomorsk3', mission='supply',template='HeloSupplyTemplate', targetzone='Severomorsk3'}),
    DirectorCapability:new({name='Severomorsk1-attack-Severomorsk3-surface', mission='attack',template='AttackConvoy', targetzone='Severomorsk3', type='surface'}),
    DirectorCapability:new({name='Severomorsk1-supply-Severomorsk3-surface', mission='supply',template='SupplyConvoy', targetzone='Severomorsk3', type='surface'}),
    DirectorCapability:new({name='Severomorsk1-supply-Prirechnyi', mission='supply',template='HeloSupplyTemplate', targetzone='Prirechnyi'}),
    DirectorCapability:new({name='Severomorsk1-supply-Zapolyarnyy', mission='supply',template='HeloSupplyTemplate', targetzone='Zapolyarnyy'}),
    DirectorCapability:new({name='Severosmorsk1-supply-Monchegorsk', mission='supply',template='PlaneSupplyTemplate', targetzone='Monchegorsk'}),
    DirectorCapability:new({name='Severosmorsk1-supply-Olenya', mission='supply',template='PlaneSupplyTemplate', targetzone='Olenya'}),
    DirectorCapability:new({name='Severomorsk-1-Patrol-Alakourtti-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Alakourtti', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk-1-Patrol-Rovaniemi-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Rovaniemi', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk-1-Patrol-Zapolyarnyy-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Zapolyarnyy', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk-1-Patrol-Kiruna-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Kiruna', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk-1-Patrol-Ivalo-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Ivalo', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk-1-Patrol-Kittila-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Kittila', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk-1-Patrol-Banak-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Banak', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk1-attack-Kiruna-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Kiruna', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk1-attack-Kirkenes-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Kirkenes', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk1-attack-Banak-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Banak', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk1-attack-Ivalo-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Ivalo', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk1-attack-Kittila-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Kittila', Altitude = CapAltitude()})
})


zones.severomorsk3:addGroups({
    DirectorCapability:new({name='Severomorsk3-attack-Severomorsk1-surface', mission='attack',template='AttackConvoy', targetzone='Severomorsk1', type='surface'}),
    DirectorCapability:new({name='Severomorsk3-supply-Severomorsk1-surface', mission='supply',template='SupplyConvoy', targetzone='Severomorsk1', type='surface'}),
    DirectorCapability:new({name='Severomorsk3-attack-MurmanskInternational-surface', mission='attack',template='AttackConvoy', targetzone='MurmanskInternational', type='surface'}),
    DirectorCapability:new({name='Severomorsk3-supply-MurmanskInternational-surface', mission='supply',template='SupplyConvoy', targetzone='MurmanskInternational', type='surface'}),
    DirectorCapability:new({name='Severomorsk-3-Sweep-Sweden', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Kiruna', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk-3-Sweep-Sweden2', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Kiruna', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk-3-Sweep-Sweden3', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Kiruna', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk-3-Sweep-Finland', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Rovaniemi', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk-3-Sweep-Finland2', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Rovaniemi', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk-3-Sweep-Russia', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Olenya', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk-3-Sweep2-Russia', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Olenya', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Severomorsk3-Intercept', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Severomorsk1', Altitude = CapAltitude()})
})

zones.murmanskinternational:addGroups({
    DirectorCapability:new({name='MurmanskInternational-attack-Severomorsk3-surface', mission='attack',template='AttackConvoy', targetzone='Severomorsk3', type='surface'}),
    DirectorCapability:new({name='MurmanskInternational-supply-Severomorsk3-surface', mission='supply',template='SupplyConvoy', targetzone='Severomorsk3', type='surface'})
})

zones.olenya:addGroups({
    DirectorCapability:new({name='Olenya-supply-Monchegorsk', mission='supply',template='PlaneSupplyTemplate', targetzone='Monchegorsk'}),
    DirectorCapability:new({name='Olenya-supply-LaplandiaStorage', mission='supply',template='HeloSupplyTemplate', targetzone='LaplandiyaStorage'}),
    DirectorCapability:new({name='Olenya-supply-Lovozero', mission='supply',template='HeloSupplyTemplate', targetzone='LovozeroCCC'}),
    DirectorCapability:new({name='Olenya-supply-Banak', mission='supply',template='PlaneSupplyTemplate', targetzone='Banak'}),
    DirectorCapability:new({name='Olenya-supply-Murmansk', mission='supply',template='PlaneSupplyTemplate', targetzone='MurmanskInternational'}),
    DirectorCapability:new({name='Olenya-supply-Severomorsk1', mission='supply',template='PlaneSupplyTemplate', targetzone='Severomorsk1'}),
    DirectorCapability:new({name='Olenya-supply-Severomorsk3', mission='supply',template='PlaneSupplyTemplate', targetzone='Severomorsk3'}),
    DirectorCapability:new({name='Olenya-supply-Alakourtti', mission='supply',template='PlaneSupplyTemplate', targetzone='Alakourtti'}),
    DirectorCapability:new({name='Olenya-supply-Ivalo', mission='supply',template='PlaneSupplyTemplate', targetzone='Ivalo'}),
    DirectorCapability:new({name='Olenya-supply-Rovaniemi', mission='supply',template='PlaneSupplyTemplate', targetzone='Rovaniemi'}),
    DirectorCapability:new({name='Olenya-supply-Kuusamo', mission='supply',template='HeloSupplyTemplate', targetzone='Kuusamo'}),
    DirectorCapability:new({name='Olenya-supply-Kirkenes', mission='supply',template='PlaneSupplyTemplate', targetzone='Kirkenes'}),
    DirectorCapability:new({name='Olenya-supply-KemiTornio', mission='supply',template='PlaneSupplyTemplate', targetzone='KemiTornio'}),
    DirectorCapability:new({name='Olenya-supply-Kiruna', mission='supply',template='PlaneSupplyTemplate', targetzone='Kiruna'}),
    DirectorCapability:new({name='Olenya-supply-OlenyaEWR', mission='supply',template='HeloSupplyTemplate', targetzone='HiddenOlenyaEWR'}),
    DirectorCapability:new({name='Olenya-CAP-Severomorsk-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Severomorsk3', Altitude = CapAltitude()}),
    --GroupCommander:new({name='Red EWR Awacs', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='MurmanskInternational', Altitude = CapAltitude()})
})

zones.monchegorsk:addGroups({
    DirectorCapability:new({name='Monchegorsk-supply-Apatity', mission='supply',template='HeloSupplyTemplate', targetzone='Apatity'}),
    DirectorCapability:new({name='Monchegorsk-supply-Kovdor', mission='supply',template='HeloSupplyTemplate', targetzone='Kovdor'}),
    DirectorCapability:new({name='Monchegorsk-supply-Zelenoborskij', mission='supply',template='HeloSupplyTemplate', targetzone='ZelenoborskijStorage'}),
    DirectorCapability:new({name='Monchegorsk-supply-Olenya', mission='supply',template='HeloSupplyTemplate', targetzone='Olenya'}),
    DirectorCapability:new({name='Monchegorsk-Patrol-Kovdor-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Kovdor', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Monchegorsk-Patrol-Rovaniemi-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Rovaniemi', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Monchegorsk-attack-Rovaniemi-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Rovaniemi', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Monchegorsk-attack-Kittila-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Kittila', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Monchegorsk-attack-Kiruna-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Kiruna', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Monchegorsk-attack-Kallax-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Kallax', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Monchegorsk-attack-Kallax-runway', mission='attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone='Kallax', Altitude = RunwayStrikeAltitude()}),
    DirectorCapability:new({name='Monchegorsk-attack-Ivalo-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Ivalo', Altitude = CasAltitude()})
})

zones.alakourtti:addGroups({
    DirectorCapability:new({name='Alakourtti-supply-Kuusamo', mission='supply',template='HeloSupplyTemplate', targetzone='Kuusamo'}),
    DirectorCapability:new({name='Alakourtti-supply-Kovdor', mission='supply',template='HeloSupplyTemplate', targetzone='Kovdor'}),
    DirectorCapability:new({name='Alarkourtti-supply-Kelloselka', mission='supply',template='HeloSupplyTemplate', targetzone='Kelloselka'}),
    DirectorCapability:new({name='Alarkourtti-supply-Savukoski', mission='supply',template='HeloSupplyTemplate', targetzone='Savukoski'})
})

zones.kelloselka:addGroups({
    DirectorCapability:new({name='Kelloselka-supply-Alakourtti', mission='supply',template='HeloSupplyTemplate', targetzone='Alakourtti'}),
    DirectorCapability:new({name='Kelloselka-supply-Maaninkavaara', mission='supply',template='HeloSupplyTemplate', targetzone='Maaninkavaara'}),
    DirectorCapability:new({name='Kelloselka-attack-Savukoski-surface', mission='attack',template='AttackConvoy', targetzone='Savukoski', type='surface'}),
    DirectorCapability:new({name='Kelloselka-supply-Savukoski-surface', mission='supply',template='SupplyConvoy', targetzone='Savukoski', type='surface'})
})

zones.kuusamo:addGroups({
    DirectorCapability:new({name='Kuusamo-supply-Alakourtti', mission='supply',template='HeloSupplyTemplate', targetzone='Alakourtti'}),
    DirectorCapability:new({name='Kuusamo-supply-SkogsFARP4', mission='supply',template='HeloSupplyTemplate', targetzone='SkogsFARP4'}),
    DirectorCapability:new({name='Kuusamo-attack-SkogsFARP4-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='SkogsFARP4'}),
    DirectorCapability:new({name='Kuusamo-supply-Maaninkavaara', mission='supply',template='HeloSupplyTemplate', targetzone='Maaninkavaara'}),
    DirectorCapability:new({name='Kuusamo-attack-SkogsFARP4-surface', mission='attack',template='AttackConvoy', targetzone='SkogsFARP4', type='surface'}),
    DirectorCapability:new({name='Kuusamo-supply-SkogsFARP4-surface', mission='supply',template='SupplyConvoy', targetzone='SkogsFARP4', type='surface'})
})

zones.skogsfarp1:addGroups({
    DirectorCapability:new({name='SkogsFARP1-supply-KemiTornio', mission='supply',template='HeloSupplyTemplate', targetzone='KemiTornio'}),
    DirectorCapability:new({name='SkogsFARP1-attack-KemiTornio-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='KemiTornio'}),
    DirectorCapability:new({name='SkogsFARP1-supply-SkogsFARP2', mission='supply',template='HeloSupplyTemplate', targetzone='SkogsFARP2'}),
    DirectorCapability:new({name='SkogsFARP1-attack-SkogsFARP2-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='SkogsFARP2'})
})

zones.skogsfarp2:addGroups({
    DirectorCapability:new({name='SkogsFARP2-supply-SkogsFARP1', mission='supply',template='HeloSupplyTemplate', targetzone='SkogsFARP1'}),
    DirectorCapability:new({name='SkogsFARP2-attack-SkogsFARP1-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='SkogsFARP1'}),
    DirectorCapability:new({name='SkogsFARP2-supply-SkogsFARP3', mission='supply',template='HeloSupplyTemplate', targetzone='SkogsFARP3'}),
    DirectorCapability:new({name='SkogsFARP2-attack-SkogsFARP3-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='SkogsFARP3'})
})

zones.skogsfarp3:addGroups({
    DirectorCapability:new({name='SkogsFARP3-supply-SkogsFARP2', mission='supply',template='HeloSupplyTemplate', targetzone='SkogsFARP2'}),
    DirectorCapability:new({name='SkogsFARP3-attack-SkogsFARP2-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='SkogsFARP2'}),
    DirectorCapability:new({name='SkogsFARP3-supply-SkogsFARP4', mission='supply',template='HeloSupplyTemplate', targetzone='SkogsFARP4'}),
    DirectorCapability:new({name='SkogsFARP3-attack-SkogsFARP4-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='SkogsFARP4'})
})

zones.skogsfarp4:addGroups({
    DirectorCapability:new({name='SkogsFARP4-supply-SkogsFARP3', mission='supply',template='HeloSupplyTemplate', targetzone='SkogsFARP3'}),
    DirectorCapability:new({name='SkogsFARP4-attack-SkogsFARP3-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='SkogsFARP3'}),
    DirectorCapability:new({name='SkogsFARP4-supply-Kuusamo', mission='supply',template='HeloSupplyTemplate', targetzone='Kuusamo'}),
    DirectorCapability:new({name='SkogsFARP4-attack-Kuusamo-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Kuusamo'}),
    DirectorCapability:new({name='SkogsFARP4-attack-Kuusamo-surface', mission='attack',template='AttackConvoy', targetzone='Kuusamo', type='surface'}),
    DirectorCapability:new({name='SkogsFARP4-supply-Kuusamo-surface', mission='supply',template='SupplyConvoy', targetzone='Kuusamo', type='surface'})
})

zones.maaninkavaara:addGroups({
    DirectorCapability:new({name='Maaninkavaara-supply-Kuusamo', mission='supply',template='HeloSupplyTemplate', targetzone='Kuusamo'})
})

zones.savukoski:addGroups({
    DirectorCapability:new({name='Savukoski-supply-Kovdor', mission='supply',template='HeloSupplyTemplate', targetzone='Kovdor'}),
    DirectorCapability:new({name='Savukoski-supply-Kelloselka', mission='supply',template='HeloSupplyTemplate', targetzone='Kelloselka'}),
    DirectorCapability:new({name='Savukoski-supply-Voujarvi', mission='supply',template='HeloSupplyTemplate', targetzone='Vuojarvi'}),
    DirectorCapability:new({name='Savukoski-attack-Sodankyla-surface', mission='attack',template='AttackConvoy', targetzone='Sodankyla', type='surface'}),
    DirectorCapability:new({name='Savukoski-supply-Sodankyla-surface', mission='supply',template='SupplyConvoy', targetzone='Sodankyla', type='surface'}),
    DirectorCapability:new({name='Savukoski-attack-Kelloselka-surface', mission='attack',template='AttackConvoy', targetzone='Kelloselka', type='surface'}),
    DirectorCapability:new({name='Savukoski-supply-Kelloselka-surface', mission='supply',template='SupplyConvoy', targetzone='Kelloselka', type='surface'})
})

zones.rovaniemi:addGroups({
    DirectorCapability:new({name='Rovaniemi-supply-Tervola', mission='supply',template='HeloSupplyTemplate', targetzone='Tervola'}),
    DirectorCapability:new({name='Rovaniemi-supply-Voujarvi', mission='supply',template='HeloSupplyTemplate', targetzone='Vuojarvi'}),
    DirectorCapability:new({name='Rovaniemi-patrol-KemiTornio-Cap', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='KemiTornio', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Rovaniemi-attack-Kallax-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Kallax', Altitude = CasAltitude()}),
})

zones.vuojarvi:addGroups({
    DirectorCapability:new({name='Voujarvi-supply-Kelloselka', mission='supply',template='HeloSupplyTemplate', targetzone='Kelloselka'}),
    DirectorCapability:new({name='Voujarvi-supply-Savukoski', mission='supply',template='HeloSupplyTemplate', targetzone='Savukoski'}),
    DirectorCapability:new({name='Vuojarvi-supply-Sodankyla', mission='supply',template='HeloSupplyTemplate', targetzone='Sodankyla'}),
    DirectorCapability:new({name='Vuojarvi-attack-Sodankyla-surface', mission='attack',template='AttackConvoy', targetzone='Sodankyla', type='surface'}),
    DirectorCapability:new({name='Vuojarvi-supply-Sodankyla-surface', mission='supply',template='SupplyConvoy', targetzone='Sodankyla', type='surface'}),
    DirectorCapability:new({name='Voujarvi-supply-Kittila', mission='supply',template='PlaneSupplyTemplate', targetzone='Kittila'})
})

zones.tervola:addGroups({
    DirectorCapability:new({name='tervola-attack-kemitornio-Cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='KemiTornio'}),
})

zones.kemitornio:addGroups({
    DirectorCapability:new({name='KemiTornio-supply-SkogsFARP1', mission='supply',template='HeloSupplyTemplate', targetzone='SkogsFARP1'}),
    DirectorCapability:new({name='KemiTornio-attack-SkogsFARP1-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='SkogsFARP1'}),
    DirectorCapability:new({name='KemiTornio-supply-Tervola', mission='supply',template='HeloSupplyTemplate', targetzone='Tervola'}),
    DirectorCapability:new({name='KemiTornio-supply-Kalix', mission='supply',template='HeloSupplyTemplate', targetzone='Kalix', Bluecondition = function(self) return true end}),
    DirectorCapability:new({name='KemiTornio-attack-Kalix-surface', mission='attack',template='AttackConvoy', targetzone='Kalix', type='surface'}),
    DirectorCapability:new({name='KemiTornio-supply-Kalix-surface', mission='supply',template='SupplyConvoy', targetzone='Kalix', type='surface'}),
    DirectorCapability:new({name='KemiTornio-supply-Rovaniemi', mission='supply',template='PlaneSupplyTemplate', targetzone='Rovaniemi'}),
    DirectorCapability:new({name='KemiTornio-supply-Kuusamo', mission='supply',template='HeloSupplyTemplate', targetzone='Kuusamo'}),
    DirectorCapability:new({name='KemiTornio-attack-Kalix-Cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Kalix'}),
    DirectorCapability:new({name='KemiTornio-patrol-KemiTornio', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='KemiTornio', Altitude = CapAltitude()}),
})

zones.kiruna:addGroups({
    DirectorCapability:new({name='Kiruna-supply-Guovdageaidnu', mission='supply',template='HeloSupplyTemplate', targetzone='Guovdageaidnu'}),
    DirectorCapability:new({name='Kiruna-supply-Abisko', mission='supply',template='HeloSupplyTemplate', targetzone='Abisko'}),
    DirectorCapability:new({name='Kiruna-supply-Kalixfors', mission='supply',template='SupplyConvoy', targetzone='Kalixfors', type='surface'}),
    DirectorCapability:new({name='Kiruna-supply-Gallivare', mission='supply',template='HeloSupplyTemplate', targetzone='Gallivare'}),
    DirectorCapability:new({name='Kiruna-supply-Luspa', mission='supply',template='HeloSupplyTemplate', targetzone='Luspa', ForceFromGround = true}),
    DirectorCapability:new({name='Kiruna-supply-Kittila', mission='supply',template='HeloSupplyTemplate', targetzone='Kittila'}),
    DirectorCapability:new({name='Kiruna-supply-Jokkmokk', mission='supply',template='HeloSupplyTemplate', targetzone='Jokkmokk'}),
    DirectorCapability:new({name='Kiruna-supply-Kvikkjokk', mission='supply',template='HeloSupplyTemplate', targetzone='Kvikkjokk'}),
    DirectorCapability:new({name='Kiruna-supply-Bergsbasen', mission='supply',template='HeloSupplyTemplate', targetzone='BergsBasen'}),
    DirectorCapability:new({name='Kiruna-supply-Skogsbasen', mission='supply',template='HeloSupplyTemplate', targetzone='Skogsbasen'}),
    --GroupCommander:new({name='Kiruna-supply-Bardufoss', mission='supply',template='HeloSupplyTemplate', targetzone='Bardufoss'}),
    DirectorCapability:new({name='Kiruna-attack-Kittila-cap', mission='attack',template='CapPlaneTemplate',MissionType='CAP', targetzone='Kittila', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Kiruna-attack-Ivalo-cap', mission='attack',template='CapPlaneTemplate',MissionType='CAP', targetzone='Ivalo', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Kiruna-patrol-Kvikkjokk-cap', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='Kvikkjokk', Altitude = CapAltitude()}),
    --GroupCommander:new({name='Kiruna-AWACS-blue', mission='patrol', targetzone='Kittila'})
})
zones.jokkmokk:addGroups({
    DirectorCapability:new({name='Jokkmokk-supply-Kvikkjokk', mission='supply',template='HeloSupplyTemplate', targetzone='Kvikkjokk'}),
    DirectorCapability:new({name='Jokkmokk-supply-Gallivare', mission='supply',template='HeloSupplyTemplate', targetzone='Gallivare'}),
    DirectorCapability:new({name='Jokkmokk-supply-Vidsel', mission='supply',template='HeloSupplyTemplate', targetzone='Vidsel', ForceFromGround = true}),
    DirectorCapability:new({name='Jokkmokk-supply-Storsand', mission='supply',template='HeloSupplyTemplate', targetzone='Storsand'}),
    DirectorCapability:new({name='Jokkmokk-attack-Storsand-surface', mission='attack',template='AttackConvoy', targetzone='Storsand', type='surface'}),
    DirectorCapability:new({name='Jokkmokk-supply-Storsand-surface', mission='supply',template='SupplyConvoy', targetzone='Storsand', type='surface'}),
    DirectorCapability:new({name='Jokkmokk-attack-Gallivare', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Gallivare'}),
    DirectorCapability:new({name='Jokkmokk-attack-Vidsel', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Vidsel'}),
    DirectorCapability:new({name='Jokkmokk-patrol-Kvikkjokk', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='Kvikkjokk', Altitude = CapAltitude()})
})
zones.kalix:addGroups({
    DirectorCapability:new({name='Kalix-attack-Tore-surface', mission='attack',template='AttackConvoy', targetzone='Tore', type='surface'}),
    DirectorCapability:new({name='Kalix-supply-Tore-surface', mission='supply',template='SupplyConvoy', targetzone='Tore', type='surface'}),
    DirectorCapability:new({name='Kalix-attack-KemiTornio-surface', mission='attack',template='AttackConvoy', targetzone='KemiTornio', type='surface'}),
    DirectorCapability:new({name='Kalix-supply-KemiTornio-surface', mission='supply',template='SupplyConvoy', targetzone='KemiTornio', type='surface', Redcondition=function(self) return true end}),
    DirectorCapability:new({name='Kalix-attack-Kallax', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Kallax'}),
    DirectorCapability:new({name='Kalix-attack-KemiTornio', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='KemiTornio'})
})

zones.luspa:addGroups({
    DirectorCapability:new({name='Luspa-supply-Guovdageaidnu', mission='supply',template='HeloSupplyTemplate', targetzone='Guovdageaidnu'}),
    DirectorCapability:new({name='Luspa-supply-Soppero', mission='supply',template='HeloSupplyTemplate', targetzone='Soppero'}),
    DirectorCapability:new({name='Luspa-supply-Enontekio', mission='supply',template='HeloSupplyTemplate', targetzone='Enontekio'})
})

zones.guovdageaidnu:addGroups({
    DirectorCapability:new({name='Guovdageaidnu-supply-Luspa', mission='supply',template='HeloSupplyTemplate', targetzone='Luspa'}),
    DirectorCapability:new({name='Guovdageaidnu-supply-Karasjok', mission='supply',template='HeloSupplyTemplate', targetzone='Karasjok'}),
    DirectorCapability:new({name='Guovdageaidnu-supply-Maze', mission='supply',template='HeloSupplyTemplate', targetzone='Maze'})
})

zones.karasjok:addGroups({
    DirectorCapability:new({name='Karasjok-supply-Guovdageaidnu', mission='supply',template='HeloSupplyTemplate', targetzone='Guovdageaidnu'}),
    DirectorCapability:new({name='Karasjok-supply-Inari', mission='supply',template='HeloSupplyTemplate', targetzone='Inari'}),
})

zones.abisko:addGroups({
    DirectorCapability:new({name='Abisko-supply-Evenes', mission='supply',template='HeloSupplyTemplate', targetzone='Evenes'}),
    DirectorCapability:new({name='Abisko-supply-Kiruna', mission='supply',template='HeloSupplyTemplate', targetzone='Kiruna'}),
    DirectorCapability:new({name='Abisko-attack-Kiruna-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Kiruna'})
})
zones.arvidsjaur:addGroups({
    DirectorCapability:new({name='Arvidsjaur-supply-Hemavan', mission='supply',template='HeloSupplyTemplate', targetzone='Hemavan'}),
    DirectorCapability:new({name='Arvidsjaur-attack-Hemavan-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Hemavan'}),
    DirectorCapability:new({name='Arvidsjaur-supply-Vidsel', mission='supply',template='HeloSupplyTemplate', targetzone='Vidsel'}),
    DirectorCapability:new({name='Arvidsjaur-attack-Vidsel-surface', mission='attack',template='AttackConvoy', targetzone='Vidsel', type='surface'}),
    DirectorCapability:new({name='Arvidsjaur-supply-Vidsel-surface', mission='supply',template='SupplyConvoy', targetzone='Vidsel', type='surface'}),
    DirectorCapability:new({name='Arvidsjaur-patrol-Arvidsjaur-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Arvidsjaur', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Arvidsjaur-attack-Hemavan-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Hemavan', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Arvidsjaur-attack-Hemavan-cas', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Hemavan', Altitude = CasAltitude()})
})
zones.hemavan:addGroups({
    DirectorCapability:new({name='Hemavan-supply-Vidsel', mission='supply',template='HeloSupplyTemplate', targetzone='Vidsel'}),
    DirectorCapability:new({name='Hemavan-supply-Bodo', mission='supply',template='HeloSupplyTemplate', targetzone='Bodo'}),
    DirectorCapability:new({name='Hemavan-attack-Bodo-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Bodo'}),
    DirectorCapability:new({name='Hemavan-supply-Arvidsjaur', mission='supply',template='HeloSupplyTemplate', targetzone='Arvidsjaur'}),
    DirectorCapability:new({name='Hemavan-attack-Arvidsjaur-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Arvidsjaur'}),
    DirectorCapability:new({name='Hemavan-patrol-Hemavan-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Hemavan', Altitude = CapAltitude()})
})
zones.boden:addGroups({
    DirectorCapability:new({name='Boden-supply-Kallax', mission='supply',template='HeloSupplyTemplate', targetzone='Kallax', ForceFromGround = true, Bluecondition = function(self) return true end}),
    DirectorCapability:new({name='Boden-supply-Tore', mission='supply',template='HeloSupplyTemplate', targetzone='Tore', ForceFromGround = true, Bluecondition = function(self) return true end}),
    DirectorCapability:new({name='Boden-attack-Kallax-surface', mission='attack',template='AttackConvoy', targetzone='Kallax', type='surface'}),
    DirectorCapability:new({name='Boden-supply-Kallax-surface', mission='supply',template='SupplyConvoy', targetzone='Kallax', type='surface', Redcondition = function(self) return true end}),
    DirectorCapability:new({name='Boden-attack-Tore-surface', mission='attack',template='AttackConvoy', targetzone='Tore', type='surface'}),
    DirectorCapability:new({name='Boden-supply-Tore-surface', mission='supply',template='SupplyConvoy', targetzone='Tore', type='surface', Redcondition = function(self) return true end}),
    DirectorCapability:new({name='Boden-attack-Kallax-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Kallax'})
})
zones.soppero:addGroups({
    DirectorCapability:new({name='Soppero-supply-Luspa', mission='supply',template='HeloSupplyTemplate', targetzone='Luspa'}),
    DirectorCapability:new({name='Soppero-attack-Luspa-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Luspa'})
})
zones.storsand:addGroups({
    DirectorCapability:new({name='Storsand-supply-Jokkmokk', mission='supply',template='HeloSupplyTemplate', targetzone='Jokkmokk'}),
    DirectorCapability:new({name='Storsand-attack-Jokkmokk-surface', mission='attack',template='AttackConvoy', targetzone='Jokkmokk', type='surface'}),
    DirectorCapability:new({name='Storsand-supply-Jokkmokk-surface', mission='supply',template='SupplyConvoy', targetzone='Jokkmokk', type='surface'}),
    DirectorCapability:new({name='Storsand-attack-Jokkmokk-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Jokkmokk'})
})
zones.tore:addGroups({
    DirectorCapability:new({name='Tore-supply-Kalix', mission='supply',template='HeloSupplyTemplate', targetzone='Kalix'}),
    DirectorCapability:new({name='Tore-attack-Boden-surface', mission='attack',template='AttackConvoy', targetzone='Boden', type='surface'}),
    DirectorCapability:new({name='Tore-supply-Boden-surface', mission='supply',template='SupplyConvoy', targetzone='Boden', type='surface'}),
    DirectorCapability:new({name='Tore-attack-Kalix-surface', mission='attack',template='AttackConvoy', targetzone='Kalix', type='surface'}),
    DirectorCapability:new({name='Tore-supply-Kalix-surface', mission='supply',template='SupplyConvoy', targetzone='Kalix', type='surface'}),
    DirectorCapability:new({name='Tore-attack-Kalix-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Kalix'})
})

zones.silsand:addGroups({
    DirectorCapability:new({name='Silsand-supply-Bardufoss', mission='supply',template='HeloSupplyTemplate', targetzone='Bardufoss'}),
    DirectorCapability:new({name='Silsand-attack-Bardufoss-surface', mission='attack',template='AttackConvoy', targetzone='Bardufoss', type='surface'}),
    DirectorCapability:new({name='Silsand-supply-Bardufoss-surface', mission='supply',template='SupplyConvoy', targetzone='Bardufoss', type='surface'}),
    DirectorCapability:new({name='Silsand-attack-Bardufoss-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Bardufoss'})
})
zones.maze:addGroups({
    DirectorCapability:new({name='Maze-supply-Guovdageaidnu', mission='supply',template='HeloSupplyTemplate', targetzone='Guovdageaidnu'}),
    DirectorCapability:new({name='Maze-attack-Guovdageaidnu-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Guovdageaidnu'})
})
zones.evenes:addGroups({
    DirectorCapability:new({name='Evenes-supply-Abisko', mission='supply',template='HeloSupplyTemplate', targetzone='Abisko'}),
    DirectorCapability:new({name='Evenes-supply-Bardufoss', mission='supply',template='HeloSupplyTemplate', targetzone='Bardufoss'}),
    DirectorCapability:new({name='Evenes-attack-Bardufoss-Cas', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Bardufoss', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Evenes-supply-Andoya', mission='supply',template='HeloSupplyTemplate', targetzone='Andoya'}),
    DirectorCapability:new({name='Evenes-patrol-Evenes-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Evenes', Altitude = CapAltitude()})
})
zones.tromso:addGroups({
    DirectorCapability:new({name='Tromso-supply-Andoya', mission='supply',template='HeloSupplyTemplate', targetzone='Andoya'}),
    DirectorCapability:new({name='Tromso-supply-Alta', mission='supply',template='HeloSupplyTemplate', targetzone='Alta'}),
    DirectorCapability:new({name='Tromso-patrol-Tromso-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Tromso', Altitude = CapAltitude()})
})

zones.inari:addGroups({
    DirectorCapability:new({name='Inari-supply-Karasjok', mission='supply',template='HeloSupplyTemplate', targetzone='Karasjok'}),
    DirectorCapability:new({name='Inari-supply-Ivalo', mission='supply',template='HeloSupplyTemplate', targetzone='Ivalo'}),
    DirectorCapability:new({name='Inari-attack-Ivalo-surface', mission='attack',template='AttackConvoy', targetzone='Ivalo', type='surface'}),
    DirectorCapability:new({name='Inari-supply-Ivalo-surface', mission='supply',template='SupplyConvoy', targetzone='Ivalo', type='surface'}),
    DirectorCapability:new({name='Inari-attack-Ivalo-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Ivalo'})
})
zones.ivalontie:addGroups({
    DirectorCapability:new({name='Ivalontie-supply-Sodankyla', mission='supply',template='HeloSupplyTemplate', targetzone='Sodankyla'}),
    DirectorCapability:new({name='Ivalontie-supply-Ivalo', mission='supply',template='HeloSupplyTemplate', targetzone='Ivalo'}),
    DirectorCapability:new({name='Ivalontie-attack-Ivalo-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Ivalo'})
})
zones.enontekio:addGroups({
    DirectorCapability:new({name='Enontekio-supply-Luspa', mission='supply',template='HeloSupplyTemplate', targetzone='Luspa'}),
    DirectorCapability:new({name='Enontekio-patrol-Enontekio-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Enontekio', Altitude = CapAltitude()})
})
zones.sodankyla:addGroups({
    DirectorCapability:new({name='Sodankyla-supply-Ivalontie', mission='supply',template='HeloSupplyTemplate', targetzone='Ivalontie'}),
    DirectorCapability:new({name='Sodankyla-supply-Vuojarvi', mission='supply',template='HeloSupplyTemplate', targetzone='Vuojarvi'}),
    DirectorCapability:new({name='Sodankyla-attack-Vuojarvi-surface', mission='attack',template='AttackConvoy', targetzone='Vuojarvi', type='surface'}),
    DirectorCapability:new({name='Sodankyla-supply-Vuojarvi-surface', mission='supply',template='SupplyConvoy', targetzone='Vuojarvi', type='surface'}),
    DirectorCapability:new({name='Sodankyla-attack-Savukoski-surface', mission='attack',template='AttackConvoy', targetzone='Savukoski', type='surface'}),
    DirectorCapability:new({name='Sodankyla-supply-Savukoski-surface', mission='supply',template='SupplyConvoy', targetzone='Savukoski', type='surface'}),
    DirectorCapability:new({name='Sodankyla-attack-Vuojarvi-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Vuojarvi'})
})

for i,v in pairs(zones) do
    bc:addZone(v)
end

missions = {
    SkogsFARP1 = {	
        zone = "SkogsFARP1",
        missionGroup = "SkogsFarpGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Mission"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Mission"),
        TargetZone = "SkogsFARP2",
        MissionType = "Escort",
		radius = 2500,
		flag = 101,
        ActivateZone = "hiddenForestguard"
    },
    SkogsFARP2 = {	
        zone = "SkogsFARP2",
        missionGroup = "SkogsFarp2Group",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Mission"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Mission"),
        TargetZone = "SkogsFARP3",
        MissionType = "Escort",
		radius = 2500,
		flag = 111,
        ActivateZone = "hiddenRanuaGuard"
    },
    SkogsFARP3 = {	
        zone = "SkogsFARP3",
        missionGroup = "SkogsFarp3Group",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Mission"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Mission"),
        TargetZone = "SkogsFARP4",
        MissionType = "Escort",
		radius = 2500,
		flag = 121,
        ActivateZone = "hiddenPosioGuard"
    }
}


--------------- HELO SPAWN ---------------------


zones.bodo.LogisticCenter = true

zones.andoya.LogisticCenter = true

--zones.kandalaksha.airbaseName = 'Kandalaksha'
--zones.loukhi.airbaseName = 'Loukhi'

---------------- AIRBASE NAMES ----------------
-- alla flygplatser måste fyllas här också. då tar man namnet som finns i editorn. Case sensitive
-- utkommenterande är inte inlagda ännu som zoner, men farps är klara. Måste även läggas in som Zones I WelcomeMessage 
--Leka--
zones.bodo.airbaseName = 'Bodo'
zones.andoya.airbaseName = 'Andoya'
zones.luspa.airbaseName = 'Luspa'
zones.kvikkjokk.airbaseName = 'Kvikkjokk'
zones.bergsbasen.airbaseName = 'BergsBasen'
zones.skogsbasen.airbaseName = 'Skogsbasen'
zones.guovdageaidnu.airbaseName = 'Guovdageaidnu'
zones.kalix.airbaseName = 'Kalix'
zones.tervola.airbaseName = 'Tervola'
zones.kelloselka.airbaseName = 'Kelloselka'
zones.buolbmat.airbaseName = 'Buolbmat'
zones.savukoski.airbaseName = 'Savukoski'
zones.skogsfarp1.airbaseName = 'SkogsFARP1'
zones.skogsfarp2.airbaseName = 'SkogsFARP2'
zones.skogsfarp3.airbaseName = 'SkogsFARP3'
zones.skogsfarp4.airbaseName = 'SkogsFARP4'
zones.maaninkavaara.airbaseName = 'Maaninkavaara'
zones.gallivare.airbaseName = 'Gallivare'
--zones.kandalaksha.airbaseName = 'Kandalaksha'
zones.apatity.airbaseName = 'Apatity'
--zones.loukhi.airbaseName = 'Loukhi'
zones.kovdor.airbaseName = 'Kovdor'
zones.zapolyarnyy.airbaseName = 'Zapolyarnyy'
zones.karasjok.airbaseName = 'Karasjok'
zones.kalixfors.airbaseName = 'Kalixfors'
zones.kiruna.airbaseName = 'Kiruna'
zones.banak.airbaseName = 'Banak'
zones.alta.airbaseName = 'Alta'
zones.alta.c130DeliveryOrigin = "fixed"
zones.ivalo.airbaseName = 'Ivalo'
zones.bardufoss.airbaseName = 'Bardufoss'
zones.bardufoss.c130DeliveryOrigin = "dynamic"
zones.kemitornio.airbaseName = 'Kemi Tornio'
zones.kemitornio.c130DeliveryOrigin = "fixed"
zones.kirkenes.airbaseName = 'Kirkenes'
zones.kirkenes.c130DeliveryOrigin = "dynamic"
zones.vuojarvi.airbaseName = 'Vuojarvi'
zones.murmanskinternational.airbaseName ='Murmansk International'
zones.jokkmokk.airbaseName ='Jokkmokk'
zones.jokkmokk.c130DeliveryOrigin = "fixed"
zones.vidsel.airbaseName ='Vidsel'
zones.vidsel.c130DeliveryOrigin = "dynamic"
zones.kallax.airbaseName ='Kallax'
zones.rovaniemi.airbaseName ='Rovaniemi'
zones.rovaniemi.c130DeliveryOrigin = "dynamic"
zones.kuusamo.airbaseName ='Kuusamo'
zones.kittila.airbaseName ='Kittila'
zones.kittila.c130DeliveryOrigin = "fixed"
zones.severomorsk1.airbaseName ='Severomorsk-1'
zones.severomorsk1.c130DeliveryOrigin = "dynamic"
zones.severomorsk3.airbaseName ='Severomorsk-3'
zones.monchegorsk.airbaseName ='Monchegorsk'
zones.olenya.airbaseName ='Olenya'
zones.olenya.c130DeliveryOrigin = "dynamic"
zones.alakourtti.airbaseName ='Alakurtti'
zones.abisko.airbaseName = 'Abisko'
zones.arvidsjaur.airbaseName = 'Arvidsjaur'
zones.arvidsjaur.c130DeliveryOrigin = "dynamic"
zones.hemavan.airbaseName = 'Hemavan'
zones.hemavan.c130DeliveryOrigin = "fixed"
zones.boden.airbaseName = 'Boden Heli Base'
zones.soppero.airbaseName = 'Soppero'
zones.storsand.airbaseName = 'Storsand'
zones.tore.airbaseName = 'Tore'
zones.silsand.airbaseName = 'Silsand'
zones.maze.airbaseName = 'Maze'
zones.evenes.airbaseName = 'Evenes'
zones.evenes.c130DeliveryOrigin = "dynamic"
zones.tromso.airbaseName = 'Tromso'
zones.tromso.c130DeliveryOrigin = "dynamic"
zones.inari.airbaseName = 'Inari'
zones.ivalontie.airbaseName = 'Ivalontie'
zones.enontekio.airbaseName = 'Enontekio'
zones.sodankyla.airbaseName = 'Sodankyla'



--[[ AirbaseBelonging = AirbaseBelonging or {}
AirbaseBelonging["Lar"]     = AirbaseBelonging["Lar"]     or {"Shiraz Intl"}
AirbaseBelonging["Samathe"] = AirbaseBelonging["Samathe"] or {"Jiroft","Kerman"}
 ]]

 
--zones.ivalofarp.airbaseName = 'Ivalo FARP'

bc:addConnection("Bodo","BergsBasen")
bc:addConnection("Bodo","Andoya")
bc:addConnection("Bodo","Vidsel")
bc:addConnection("Bodo","Kiruna")
bc:addConnection("Bodo","Hemavan")
bc:addConnection("Hemavan","Arvidsjaur")
bc:addConnection("Hemavan","Vidsel")
bc:addConnection("Andoya","Tromso")
bc:addConnection("Tromso","Alta")
bc:addConnection("Alta","Banak")
--bc:addConnection("Andoya","Ivalo")
bc:addConnection("Banak","Buolbmat")
--bc:addConnection("Andoya","Kirkenes")
bc:addConnection("Andoya","Silsand")
bc:addConnection("Bardufoss","Tromso")
bc:addConnection("Kiruna","Kittila")
bc:addConnection("Kittila","Vuojarvi")
bc:addConnection("BergsBasen","Kvikkjokk")
bc:addConnection("Kvikkjokk","Skogsbasen")
bc:addConnection("Kvikkjokk","Jokkmokk")
bc:addConnection("Skogsbasen","Kiruna")
bc:addConnection("Skogsbasen","Gallivare")
bc:addConnection("Gallivare","Kiruna")
bc:addConnection("Gallivare","Jokkmokk")
bc:addConnection("Jokkmokk","Vidsel")
bc:addConnection("Vidsel","Kallax")
bc:addConnection("Kallax","Kalix")
bc:addConnection("Kalix","KemiTornio")
bc:addConnection("Kallax","SAMAlvik")
bc:addHiddenConnection("Kuusamo","KemiTornio")
bc:addConnection("KemiTornio","SkogsFARP1")
bc:addConnection("SkogsFARP1","SkogsFARP2")
bc:addConnection("SkogsFARP2","SkogsFARP3")
bc:addConnection("SkogsFARP3","SkogsFARP4")
bc:addConnection("SkogsFARP4","Kuusamo")
bc:addConnection("KemiTornio","Tervola")
bc:addConnection("Rovaniemi","Tervola")
bc:addConnection("Rovaniemi","Vuojarvi")
bc:addConnection("Vuojarvi","Savukoski")
bc:addConnection("Kelloselka","Savukoski")
bc:addConnection("Savukoski","Kovdor")
bc:addConnection("Apatity","Monchegorsk")
bc:addConnection("MurmanskInternational","Severomorsk3")
bc:addConnection("Severomorsk3","Severomorsk1")
bc:addConnection("Zapolyarnyy","Severomorsk1")
bc:addConnection("Kirkenes","Zapolyarnyy")
bc:addConnection("Kirkenes","Buolbmat")
bc:addConnection("Kiruna","Luspa")
bc:addConnection("Kiruna","Kalixfors")
bc:addConnection("Luspa","Guovdageaidnu")
bc:addConnection("Karasjok","Guovdageaidnu")
bc:addConnection("Karasjok","Banak")
bc:addConnection("Karasjok","Inari")
bc:addConnection("Prirechnyi","Severomorsk1")
bc:addConnection("Ivalontie","Sodankyla")
bc:addConnection("Ivalo","Guovdageaidnu")
bc:addConnection("Luspa","Ivalo")
bc:addConnection("Kelloselka","Alakourtti")
bc:addConnection("Kuusamo","Alakourtti")
bc:addConnection("Maaninkavaara","Kuusamo")
bc:addConnection("Kelloselka","Maaninkavaara")
bc:addConnection("Zapolyarnyy","Prirechnyi")
bc:addConnection("Monchegorsk","ZelenoborskijStorage")
--Olenya logistics hub
bc:addConnection("Monchegorsk","Olenya")
--bc:addConnection("Kiruna","Olenya")
--bc:addConnection("Kirkenes","Olenya")
--bc:addConnection("Banak","Olenya")
--bc:addConnection("Olenya","MurmanskInternational")
--bc:addConnection("Severomorsk1","Olenya")
bc:addConnection("Severomorsk3","Olenya")
--bc:addConnection("Alakourtti","Olenya")
--bc:addConnection("Vuojarvi","Olenya")
--bc:addConnection("Rovaniemi","Olenya")
bc:addConnection("Ivalo","Olenya")
bc:addConnection("Abisko","Kiruna")
bc:addConnection("Evenes","Abisko")
bc:addConnection("Arvidsjaur","Vidsel")
bc:addConnection("Boden","Kallax")
bc:addConnection("Enontekio","Luspa")
bc:addConnection("Evenes","Andoya")
bc:addConnection("Evenes","Bardufoss")
bc:addConnection("Inari","Ivalo")
bc:addConnection("Ivalontie","Ivalo")
bc:addConnection("Maze","Guovdageaidnu")
bc:addConnection("Silsand","Bardufoss")
bc:addConnection("Sodankyla","Vuojarvi")
bc:addConnection("Soppero","Luspa")
bc:addConnection("Jokkmokk","Storsand")
bc:addConnection("Tore","Kalix")
bc:addHiddenConnection("Banak","Kiruna")
bc:addHiddenConnection("Andoya","Banak")
--bc:addConnection("Kuusamo","Olenya")
--bc:addConnection("LaplandiyaStorage","Olenya")
--bc:addConnection("LovozeroCCC","Olenya")

TheaterInfrastructure = {
	{
		id = "olenya_laplandiya_supply",
		flag = "laplandiyaStorage",
		effect = "regional_supply",
		side = coalition.side.RED,
		scope = "source",
		sourceZone = "Olenya",
	},
	{
		id = "monchegorsk_zelenoborskij_supply",
		flag = "ZelenoborskijStorage",
		effect = "regional_supply",
		side = coalition.side.RED,
		scope = "source",
		sourceZone = "Monchegorsk",
	},
}

TheaterRegions = {
	{
		id = "norwegian_coast",
		kind = "coastal_air_network",
		name = "Norwegian Coast Central",
		zones = {
			{ name = "Andoya", role = "foothold" },
			{ name = "Bardufoss", role = "core" },
			{ name = "Evenes", role = "member" },
			{ name = "Silsand", role = "member" },
			{ name = "Tromso", role = "member" },
		},
	},
	{
		id = "norwegian_coast_south",
		kind = "coastal_air_network",
		name = "Norwegian Coast South",
		zones = {
			{ name = "Bodo", role = "core" },
			{ name = "BergsBasen", role = "member" },
		},
	},
	{
		id = "norwegian_coast_north",
		kind = "coastal_air_network",
		name = "Norwegian Coast North",
		zones = {
			{ name = "Alta", role = "member" },
			{ name = "Banak", role = "core" },
			{ name = "Buolbmat", role = "member" },
		},
	},
	{
		id = "western_lapland",
		kind = "strategic_corridor",
		name = "Kiruna District",
		zones = {
			{ name = "Kiruna", role = "core" },
			{ name = "Abisko", role = "foothold" },
			{ name = "Luspa", role = "member" },
			{ name = "Skogsbasen", role = "member" },
			{ name = "Kalixfors", role = "member" },
			{ name = "Soppero", role = "member" },
		},
	},
	{
		id = "western_lapland_north",
		kind = "strategic_corridor",
		name = "Northern Inland",
		zones = {
			{ name = "Guovdageaidnu", role = "member" },
			{ name = "Karasjok", role = "core" },
			{ name = "Maze", role = "member" },
		},
	},
	{
		id = "western_lapland_central",
		kind = "strategic_corridor",
		name = "Gallivare-Jokkmokk",
		zones = {
			{ name = "Kvikkjokk", role = "foothold" },
			{ name = "Gallivare", role = "core" },
			{ name = "Jokkmokk", role = "member" },
		},
	},
	{
		id = "western_lapland_south",
		kind = "strategic_corridor",
		name = "Vidsel-Arvidsjaur",
		zones = {
			{ name = "Vidsel", role = "core" },
			{ name = "Storsand", role = "member" },
			{ name = "Arvidsjaur", role = "member" },
		},
	},
	{
		id = "western_lapland_hemavan",
		kind = "strategic_corridor",
		name = "Hemavan",
		zones = {
			{ name = "Hemavan", role = "core" },
		},
	},
	{
		id = "bothnian_corridor",
		kind = "air_network",
		name = "Bothnian Coast",
		zones = {
			{ name = "Kallax", role = "foothold" },
			{ name = "SAMAlvik", role = "defence" },
			{ name = "Boden", role = "member" },
			{ name = "Tore", role = "member" },
			{ name = "Kalix", role = "member" },
			{ name = "KemiTornio", role = "core" },
			{ name = "Tervola", role = "member" },
		},
	},
	{
		id = "bothnian_inland",
		kind = "air_network",
		name = "Rovaniemi",
		zones = {
			{ name = "Rovaniemi", role = "core" },
		},
	},
	{
		id = "finnish_lapland",
		kind = "air_network",
		name = "Finnish Lapland North",
		zones = {
			{ name = "Ivalo", role = "core" },
			{ name = "Inari", role = "member" },
			{ name = "Ivalontie", role = "member" },
		},
	},
	{
		id = "finnish_lapland_northwest",
		kind = "air_network",
		name = "Finnish Lapland Northwest",
		zones = {
			{ name = "Kittila", role = "core" },
			{ name = "Enontekio", role = "foothold" },
		},
	},
	{
		id = "finnish_lapland_central",
		kind = "air_network",
		name = "Finnish Lapland Central",
		zones = {
			{ name = "Vuojarvi", role = "member" },
			{ name = "Savukoski", role = "member" },
			{ name = "Sodankyla", role = "core" },
		},
	},
	{
		id = "eastern_finland_border",
		kind = "strategic_corridor",
		name = "Eastern Finland Border",
		zones = {
			{ name = "Kuusamo", role = "foothold" },
			{ name = "Maaninkavaara", role = "member" },
			{ name = "Kelloselka", role = "foothold" },
			{ name = "Alakourtti", role = "core" },
			{ name = "Kovdor", role = "member" },
		},
	},
	{
		id = "murmansk_border",
		kind = "strategic_corridor",
		name = "Murmansk Border",
		zones = {
			{ name = "Kirkenes", role = "foothold" },
			{ name = "Zapolyarnyy", role = "member" },
			{ name = "Prirechnyi", role = "member" },
			{ name = "Severomorsk1", role = "core" },
		},
	},
	{
		id = "kola_air_network",
		kind = "air_network",
		name = "Kola Air Network",
		zones = {
			{ name = "Severomorsk3", role = "foothold" },
			{ name = "MurmanskInternational", role = "member" },
			{ name = "Olenya", role = "core" },
			{ name = "Monchegorsk", role = "member" },
			{ name = "Apatity", role = "foothold" },
		},
		infrastructure = {
			{
				flag = "laplandiyaStorage",
				effect = "regional_supply",
				side = coalition.side.RED,
				sourceZone = "LaplandiyaStorage",
				affects = { "Severomorsk3", "MurmanskInternational", "Olenya", "Monchegorsk", "Apatity" },
			},
			{
				flag = "ZelenoborskijStorage",
				effect = "regional_supply",
				side = coalition.side.RED,
				sourceZone = "ZelenoborskijStorage",
				affects = { "Severomorsk3", "MurmanskInternational", "Olenya", "Monchegorsk", "Apatity" },
			},
			{
				flag = "KoashvaStorage",
				effect = "regional_supply",
				side = coalition.side.RED,
				sourceZone = "KoashvaStorage",
				affects = { "Severomorsk3", "MurmanskInternational", "Olenya", "Monchegorsk", "Apatity" },
			},
			{
				flag = "KilpYavrStorage",
				effect = "regional_supply",
				side = coalition.side.RED,
				sourceZone = "KilpYavrStorage",
				affects = { "Severomorsk3", "MurmanskInternational", "Olenya", "Monchegorsk", "Apatity" },
			},
			{
				flag = "AfrikandaStorage",
				effect = "regional_supply",
				side = coalition.side.RED,
				sourceZone = "AfrikandaStorage",
				affects = { "Severomorsk3", "MurmanskInternational", "Olenya", "Monchegorsk", "Apatity" },
			},
		},
	},
}

TheaterAreas = {
	{
		id = "norwegian_coast",
		kind = "coastal_air_network",
		name = "Norwegian Coast",
		regions = { "norwegian_coast", "norwegian_coast_south", "norwegian_coast_north" },
		zones = {
			{ name = "Evenes", role = "hub" },
			{ name = "Silsand", role = "gateway" },
			{ name = "Tromso", role = "hub" },
			{ name = "Bodo", role = "hub" },
			{ name = "Andoya", role = "hub" },
			{ name = "Bardufoss", role = "hub" },
			{ name = "Alta", role = "approach" },
			{ name = "Banak", role = "gateway" },
			{ name = "Buolbmat", role = "gateway" },
			{ name = "BergsBasen", role = "support" },
		},
	},
	{
		id = "western_lapland",
		kind = "strategic_corridor",
		name = "Western Lapland",
		regions = { "western_lapland", "western_lapland_north", "western_lapland_central", "western_lapland_south", "western_lapland_hemavan" },
		zones = {
			{ name = "Abisko", role = "gateway" },
			{ name = "Soppero", role = "support" },
			{ name = "Storsand", role = "support" },
			{ name = "Arvidsjaur", role = "hub" },
			{ name = "Hemavan", role = "gateway" },
			{ name = "Maze", role = "support" },
			{ name = "Kiruna", role = "hub" },
			{ name = "Luspa", role = "support" },
			{ name = "Guovdageaidnu", role = "gateway" },
			{ name = "Karasjok", role = "gateway" },
			{ name = "Kvikkjokk", role = "approach" },
			{ name = "Skogsbasen", role = "support" },
			{ name = "Gallivare", role = "gateway" },
			{ name = "Kalixfors", role = "support" },
			{ name = "Jokkmokk", role = "hub" },
			{ name = "Vidsel", role = "hub" },
		},
	},
	{
		id = "bothnian_corridor",
		kind = "air_network",
		name = "Bothnian Corridor",
		regions = { "bothnian_corridor", "bothnian_inland" },
		zones = {
			{ name = "Boden", role = "support" },
			{ name = "Tore", role = "gateway" },
			{ name = "Kallax", role = "hub" },
			{ name = "SAMAlvik", role = "defence" },
			{ name = "Kalix", role = "gateway" },
			{ name = "KemiTornio", role = "hub" },
			{ name = "Tervola", role = "gateway" },
			{ name = "Rovaniemi", role = "hub" },
		},
	},
	{
		id = "finnish_lapland",
		kind = "air_network",
		name = "Finnish Lapland",
		regions = { "finnish_lapland", "finnish_lapland_northwest", "finnish_lapland_central" },
		zones = {
			{ name = "Enontekio", role = "hub" },
			{ name = "Inari", role = "support" },
			{ name = "Ivalontie", role = "support" },
			{ name = "Sodankyla", role = "gateway" },
			{ name = "Kittila", role = "hub" },
			{ name = "Vuojarvi", role = "gateway" },
			{ name = "Ivalo", role = "hub" },
			{ name = "Savukoski", role = "gateway" },
		},
	},
	{
		id = "eastern_finland_border",
		kind = "strategic_corridor",
		name = "Eastern Finland Border",
		regions = { "eastern_finland_border" },
		zones = {
			{ name = "Kuusamo", role = "hub" },
			{ name = "SkogsFARP1", role = "support" },
			{ name = "SkogsFARP2", role = "support" },
			{ name = "SkogsFARP3", role = "support" },
			{ name = "SkogsFARP4", role = "support" },
			{ name = "Maaninkavaara", role = "gateway" },
			{ name = "Kelloselka", role = "approach" },
			{ name = "Alakourtti", role = "hub" },
			{ name = "Kovdor", role = "gateway" },
		},
	},
	{
		id = "murmansk_border",
		kind = "strategic_corridor",
		name = "Murmansk Border",
		regions = { "murmansk_border" },
		zones = {
			{ name = "Kirkenes", role = "hub" },
			{ name = "Zapolyarnyy", role = "gateway" },
			{ name = "Prirechnyi", role = "support" },
			{ name = "Severomorsk1", role = "hub" },
		},
	},
	{
		id = "kola_air_network",
		kind = "air_network",
		name = "Kola Air Network",
		regions = { "kola_air_network" },
		zones = {
			{ name = "Severomorsk3", role = "gateway" },
			{ name = "MurmanskInternational", role = "hub" },
			{ name = "Olenya", role = "hub" },
			{ name = "Monchegorsk", role = "hub" },
			{ name = "Apatity", role = "gateway" },
			{ name = "LaplandiyaStorage", role = "resource" },
			{ name = "ZelenoborskijStorage", role = "resource" },
			{ name = "LovozeroCCC", role = "resource" },
			{ name = "GadzhiyevoShipYard", role = "resource" },
			{ name = "KoashvaStorage", role = "resource" },
			{ name = "AfrikandaStorage", role = "resource" },
			{ name = "KilpYavrStorage", role = "resource" },
			{ name = "PyaozerskyStorage", role = "resource" },
		},
	},
}


supplyZones = {
    'Hemavan',
    'Kiruna',   
    'Jokkmokk', 
    'Luspa',    
    'Vidsel',   
    'Kallax',   
    'SAMAlvik', 
    'Kvikkjokk',
    'Skogsbasen',
    'Gallivare',
    'Kalixfors',
    'Kiruna', 
    'Andoya',
    'Kittila',
    'Bardufoss',
    'Bodo',                 
    'Kirkenes',             
    'Banak',                
    'Alta',                
    'Karasjok',             
    'Guovdageaidnu',        
    'BergsBasen', 
    'KemiTornio',           
    'Rovaniemi',            
    'Vuojarvi',             
    'Kuusamo',              
    'Savukoski',            
    'Ivalo',                
    'Kalix',                
    'Tervola',              
    'Kelloselka',           
    'Buolbmat',             
    'Maaninkavaara',
    'Apatity',              
    'Zapolyarnyy',          
    'Alakourtti',           
    'Prirechnyi',       
    'Olenya',               
    'MurmanskInternational',
    'Severomorsk3',         
    'Severomorsk1',         
    'Kovdor',               
    'Monchegorsk',
    'SkogsFARP1',
    'SkogsFARP2',
    'SkogsFARP3',
    'SkogsFARP4',

}
----------------------end of asset spawn---------------------------------




env.info("Mission Setup : is completed!")


--bc:addFunds(2,5000)

function checkAndDisableFriendlyZones()
end

timer.scheduleFunction(checkAndDisableFriendlyZones, {}, timer.getTime() + 5)


local missionCompleted = false
local missionCheckReady = false
local checkMissionComplete = function(event, sender)
	if missionCompleted then return end
	-- The scheduled startup check runs after saved ownership is restored.
	if event == nil then missionCheckReady = true end
	local missionFailed = missionCheckReady and GlobalSettings.pvpEnabled ~= true
	local done = true
	for _, v in ipairs(bc:getZones()) do
		local side = v.side
		if (done and side == 1 or missionFailed and side == 2) and not v.zone:lower():find("hidden") then
			if side == 1 then done = false else missionFailed = false end
			if not done and not missionFailed then return end
		end
	end
	if missionFailed and trigger.misc.getUserFlag(180) ~= 0 then return end
	if done or missionFailed then
		missionCompleted = true
		trigger.action.setUserFlag(180, true)

		if not missionFailed then
			timer.scheduleFunction(function()
				trigger.action.outSoundForCoalition(2, "BH.ogg")
			end, {}, timer.getTime() + 2)
		end
		if missionFailed or AutoRestart then
			trigger.action.outText(missionFailed and "Mission failed, Server restarting..." or L10N:Get("MISSION_COMPLETE_AUTORESTART"), 120)
			bc._persistenceResetPending = true
			Utils.saveTable(bc.saveFile, 'zonePersistance', {})
			if resetSaveFileAndFarp then
			resetSaveFileAndFarp()
			end
			timer.scheduleFunction(function()
				trigger.action.setUserFlag(181, true)
			end, {}, timer.getTime() + 5)
		else
				trigger.action.outText(L10N:Get("MISSION_COMPLETE_MANUAL_RESTART"), 120)
				local subMenu = missionCommands.addSubMenuForCoalition(2, L10N:Get("MENU_RESTART_AND_RESET"), nil)
				missionCommands.addCommandForCoalition(2, L10N:Get("COMMON_YES"), subMenu, function()
						bc._persistenceResetPending = true
						Utils.saveTable(bc.saveFile, 'zonePersistance', {})
						if resetSaveFileAndFarp then
						resetSaveFileAndFarp()
						end
					trigger.action.outText(L10N:Get("MISSION_RESTARTING_NOW"), 120)
					timer.scheduleFunction(function()
						trigger.action.setUserFlag(181, true)
					end, {}, timer.getTime() + 5)
				end)
				missionCommands.addCommandForCoalition(2, L10N:Get("COMMON_NO"), subMenu, function()
			end)
		end
	end
end

for i,v in ipairs(bc:getZones()) do
	v:registerTrigger('lost', checkMissionComplete, 'missioncompleted')
	v:registerTrigger('destroyed', checkMissionComplete, 'missioncompleted')
end

timer.scheduleFunction(function()
	checkMissionComplete(nil, nil)
	if GlobalSettings.pvpEnabled == true then
		if not DisableZonePatrol then bc:roamGroupsToLocalSubZone({
			"^Blue Armor Modern #",
			"^Blue Armor Coldwar #",
			"^Blue Armor Vietnam #",
			"^Blue SAM AAA Gepard #",
			"^Blue SAM AAA Vulcan #",
			"^Blue SAM SHORAD Avenger #",
		}, 30, nil, { groupMin = 10, groupMax = 45, zoneMin = 120, zoneMax = 360, cycleMin = 420, cycleMax = 720 }) end
	end
end, {}, timer.getTime() +10)

local SHOP_PRICE_DEFAULTS = {
  smoke         = 20,
  flare         = 20,
  illum         = 100,
  dynamiccap    = 500,
  dynamicarco   = 1000,
  dynamictexaco = 1000,
  dynamiccas    = 1000,
  dynamicdecoy  = 300,
  dynamicsead   = 500,
  dynamicbomb   = 500,
  dynamicrunway = 500,
  strategicbomber = 1500,
  groundattack  = 1000,
  dynamicstatic = 500,
  cruisemsl     = 800,
  supplies2     = 200,
  supplies      = 1000,
  jtac          = 500,
  ["9lineam"]   = 0,
  ["9linefm"]   = 0,
  armor         = 100,
  artillery     = 100,
  recon         = 50,
  airdef        = 150,
  calav         = 100,
  camgs         = 100,
  cadragoon     = 100,
  capture       = 500,
  advancecapture = 500,
  intel         = 150,
  zinf          = 500,
  zhawk         = 2000, -- HAWK zone upgrade
  zavenger      = 1000, -- Avenger zone upgrade
  zroland       = 1000, -- Roland zone upgrade
  zgepard       = 750, -- Gepard zone upgrade
  zvulcan       = 500, -- Vulcan zone upgrade
  zcram         = 1500, -- C-RAM zone upgrade
  ziristpve     = 2500,
  zsam          = 2000,
  zhimars       = 2500,
  zlogc         = 2000,
  zwhrepair     = 2000,
  zsup3         = 750,
  zwh50         = 500,
  zarm          = 1000,
  zpat          = 5000,
  zgci          = 500,
  gslot         = 3000,
  farphere      = 1000,
}

local SHOP_RANK_DEFAULTS = {
  jtac           = 2,
  dynamiccap     = 2,
  dynamiccas     = 5,
  dynamicbomb    = 4,
  dynamicrunway  = 2,
  strategicbomber = 6,
  dynamicsead    = 4,
  dynamicdecoy   = 1,
  dynamicstatic  = 4,
  groundattack   = 5,
  dynamicarco    = 3,
  dynamictexaco  = 3,
  farphere       = 4,
  capture        = 1,
  advancecapture = 1,
  smoke          = 1,
  flare          = 1,
  illum          = 1,
  intel          = 5,
  supplies2      = 1,
  supplies       = 6,
  zinf           = 5,
  zarm           = 7,
  zhawk         = 6, -- HAWK zone upgrade
  zavenger      = 5, -- Avenger zone upgrade
  zroland       = 5, -- Roland zone upgrade
  zgepard       = 4, -- Gepard zone upgrade
  zvulcan       = 3, -- Vulcan zone upgrade
  zcram         = 6, -- C-RAM zone upgrade
  ziristpve     = 4,
  zsam          = 6,
  zhimars        = 8,
  zlogc          = 1,
  zsup3          = 2,
  zwh50          = 2,
  gslot          = 9,
  zpat           = 8,
  zgci           = 8,
  armor          = 3,
  artillery      = 3,
  recon          = 3,
  airdef         = 3,
  calav          = 3,
  camgs          = 3,
  cadragoon      = 3,
  ["9lineam"]    = 1,
  ["9linefm"]    = 1,
  cruisemsl      = 10,
}

local function mergeDefaults(defaults, overrides)
  local out = {}
  for k, v in pairs(defaults) do out[k] = v end
  for k, v in pairs(overrides or {}) do out[k] = v end
  return out
end

ShopPrices = mergeDefaults(SHOP_PRICE_DEFAULTS, ShopPrices)
ShopRankRequirements = mergeDefaults(SHOP_RANK_DEFAULTS, ShopRankRequirements)

Group.getByName('jtacDrone1'):destroy()
Group.getByName('jtacDrone2'):destroy()
local jtacTargetMenu = nil
local function formatVietnamJtac(key, ...)
	local message = L10N:Get(key):gsub("Tomcat", "F-4E"):gsub("F%-14「雄貓」", "F-4E")
	return string.format(message, ...)
end
local jtacDrones
if Era == 'Vietnam' then
	Group.getByName('jtacDroneVietnam1'):destroy()
	Group.getByName('jtacDroneVietnam2'):destroy()
	jtacDrones = {JTAC:new({name = 'jtacDroneVietnam1'}), JTAC:new({name = 'jtacDroneVietnam2'})}
else
	jtacDrones = {JTAC:new({name = 'jtacDrone1'}),JTAC:new({name = 'jtacDrone2'})}
end
bc:registerShopItem('jtac',Era == 'Vietnam' and 'F-4E JTAC' or LTGet("SYRIA_SHOP_ITEM_JTAC_MQ9"),ShopPrices.jtac,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,function(sender,params)
	if params.zone and params.zone.side == 1 and not params.zone.suspended then
		local dr
		if bc.pveKillableJtac then dr = JTAC.selectPveShopDrone(jtacDrones) end
		for _,v in ipairs(jtacQueue) do
			if v.tgtzone and v.tgtzone.zone == params.zone.zone then
				return LTFormat("SYRIA_SHOP_JTAC_ALREADY_ACTIVE", params.zone.zone)
			end
		end
		if not bc.pveKillableJtac then
			if #jtacQueue == 2 then
				local old = table.remove(jtacQueue,1)
				local gr  = Group.getByName(old.name)
				if gr then gr:destroy() end
			end
			dr = jtacDrones[1]
			for i,v in ipairs(jtacDrones) do
				if not Utils.isGroupActive(Group.getByName(v.name)) then dr = v break end
			end
		end
		if dr:deployAtZone(params.zone) == false then return false end
		dr:showMenu()
		table.insert(jtacQueue,dr)
		if Era == 'Vietnam' then
			trigger.action.outTextForCoalition(2,formatVietnamJtac("SYRIA_SHOP_JTAC_TOMCAT_ACTIVE", params.zone.zone, #jtacQueue),15)
		else
			trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SHOP_JTAC_REAPER_ACTIVE", params.zone.zone, #jtacQueue),15)
		end
	else
		return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
	end
end)
bc.shopItems['jtac'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	extraPredicate = function(zoneObj)
		for _, v in ipairs(jtacQueue) do
			if v.tgtzone and v.tgtzone.zone == zoneObj.zone then
				return false
			end
		end
		return true
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}


------------------------------------ START own 9 line jtac AM START ----------------------------------
jtacZones = {}
Group.getByName('JTAC9lineam'):destroy()
local jtacTargetMenu2 = nil
local droneAM
if Era == 'Vietnam' then
	Group.getByName('JTAC9lineamVietnam'):destroy()
	droneAM = JTAC9line:new({name = 'JTAC9lineamVietnam'})
else
	droneAM = JTAC9line:new({name = 'JTAC9lineam'})
end
bc:registerShopItem('9lineam', LTGet("SYRIA_SHOP_ITEM_JTAC_9LINE_AM"), ShopPrices["9lineam"], function(sender)
    return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
    if params.zone and params.zone.side == 1 and not params.zone.suspended then
        if droneAM:deployAtZone(params.zone) == false then return false end
        if not bc.pveKillableJtac then jtacZones[params.zone.zone] = {drone = droneAM.name} end
        if Era == 'Vietnam' then
        	trigger.action.outTextForCoalition(2, formatVietnamJtac("SYRIA_SHOP_JTAC_TOMCAT_AM", params.zone.zone), 30)
        else
	        trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_JTAC_REAPER_AM", params.zone.zone), 30)
        end
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
    end
end)
bc.shopItems['9lineam'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}

  ------------------------------ END 9 line jtac AM END ----------------------------------
  ----------------------------- START 9 line jtac fm START ---------------------------

Group.getByName('JTAC9linefm'):destroy()
local jtacTargetMenu3 = nil
local droneFM
if Era == 'Vietnam' then
	Group.getByName('JTAC9linefmVietnam'):destroy()
	droneFM = JTAC9linefmr:new({name = 'JTAC9linefmVietnam'})
else
	droneFM = JTAC9linefmr:new({name = 'JTAC9linefm'})
end
bc:registerShopItem('9linefm', LTGet("SYRIA_SHOP_ITEM_JTAC_9LINE_FM"), ShopPrices["9linefm"], function(sender)
    return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
    if params.zone and params.zone.side == 1 and not params.zone.suspended then
        if droneFM:deployAtZone(params.zone) == false then return false end
        if not bc.pveKillableJtac then jtacZones[params.zone.zone] = {drone = droneFM.name} end
        if Era == 'Vietnam' then
        	trigger.action.outTextForCoalition(2, formatVietnamJtac("SYRIA_SHOP_JTAC_TOMCAT_FM", params.zone.zone), 30)
        else
	        trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_JTAC_REAPER_FM", params.zone.zone), 30)
        end
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
    end
end)
bc.shopItems['9linefm'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}


function CheckJtacStatus()
	if bc.pveKillableJtac then return JTAC9line.checkPveAssignments() end
     if jtacZones == nil then
            return false
        end

    local jtacFound = false
    
    for zoneName, jtacInfo in pairs(jtacZones) do
        local jtacGroup = Group.getByName(jtacInfo.drone)
        if jtacGroup and Utils.isGroupActive(jtacGroup) then
            local zone = bc:getZoneByName(zoneName)
            if zone and (zone.side ~= 1 or not zone.active) then
                jtacGroup:destroy()
                jtacZones[zoneName] = nil
                jtacFound = true
            end
        else
            jtacZones[zoneName] = nil
        end
    end

    return jtacFound
end
  -------------------------- END 9 line jtac FM END ----------------------------------

local smokeTargetMenu = nil
bc:registerShopItem('smoke', LTGet("SYRIA_SHOP_ITEM_SMOKE_MARKERS"), ShopPrices.smoke, function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
	if params.zone and params.zone.side == 1 and not params.zone.suspended then
		bc:smokeTargets(params.zone)
		trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_TARGETS_RED_SMOKE", params.zone.zone), 15)
	else
		return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
	end
end)
bc.shopItems['smoke'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}

local flareTargetMenu = nil
bc:registerShopItem('flare', LTGet("SYRIA_SHOP_ITEM_FLARE_MARKERS"), ShopPrices.flare, function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
	if params.zone and params.zone.side == 1 and not params.zone.suspended then
		bc:flareTargets(params.zone)
		trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_TARGETS_RED_FLARE", params.zone.zone), 15)
	else
		return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
	end
end)
bc.shopItems['flare'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}

local illumTargetMenu = nil
bc:registerShopItem('illum', LTGet("SYRIA_SHOP_ITEM_ILLUMINATION"), ShopPrices.illum, function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
	if params.zone and params.zone.side == 1 and not params.zone.suspended then
		bc:illumTargets(params.zone)
		trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_TARGETS_ILLUMINATED", params.zone.zone), 15)
	else
		return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
	end
end)
bc.shopItems['illum'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}

-----------------------------------------------DYNAMIC SHOP ------------------------------------------


bc:registerShopItem('dynamiccap', LTGet("SYRIA_SHOP_ITEM_CAP_FLIGHT"), ShopPrices.dynamiccap, function(sender)
    if capActive then
        return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "CAP")
    end
		if capParentMenu then
		return LTGet("SYRIA_SHOP_CHOOSE_SPAWN_ZONE")
	end
    buildCapMenu()
	trigger.action.outTextForCoalition(2, L10N:Get("SYRIA_SHOP_CAP_REQUESTED"), 10)
    return
end,
function (sender, params)
    if capActive then
        return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "CAP")
    end
    if params and params.zone then
        if params.zone.side ~= 2 or params.zone.suspended then
            return LTGet("SYRIA_SHOP_CAN_ONLY_SPAWN_FRIENDLY")
        end
        spawnCapAt(params.zone.zone, tonumber(params.heading) or 45, tonumber(params.leg) or 0)
        return
    end
    buildCapMenu()

	trigger.action.outTextForCoalition(2, L10N:Get("SYRIA_SHOP_CAP_REQUESTED"), 10)
    return
end)
bc.shopItems['dynamiccap'].groupZoneSelector = {
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle)
		local function remember(handle)
			if rememberHandle then
				return rememberHandle(handle)
			end
			if handle then
				track[#track + 1] = handle
			end
			return handle
		end

		local zoneMenu = remember(missionCommands.addSubMenuForGroup(groupId, label, parentMenu))
		local T = L10N:ForGroup(groupId)
		for _, headingName in ipairs({ "Orbit", "Hot 360", "Hot 045", "Hot 090", "Hot 135", "Hot 180", "Hot 225", "Hot 270", "Hot 315" }) do
			if headingName == "Orbit" then
				remember(missionCommands.addCommandForGroup(groupId, localizedHeadingLabel(headingName, T), zoneMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
					zone = zoneObj,
					heading = 45,
					leg = 0,
				}, groupId, groupObj))
			else
				local headingVal = capHeadings[headingName]
				local headingMenu = remember(missionCommands.addSubMenuForGroup(groupId, localizedHeadingLabel(headingName, T), zoneMenu))
				for _, legName in ipairs({ "10 NM Leg", "20 NM Leg", "30 NM Leg", "40 NM Leg", "50 NM Leg" }) do
					local legVal = capLegs[legName]
					remember(missionCommands.addCommandForGroup(groupId, localizedLegLabel(legName, T), headingMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
						zone = zoneObj,
						heading = headingVal,
						leg = legVal,
					}, groupId, groupObj))
				end
			end
		end
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_FRIENDLY_ZONES"),
}

bc:registerShopItem('dynamicarco', LTGet("SYRIA_SHOP_ITEM_TANKER_DROGUE"), ShopPrices.dynamicarco, function(sender)
    if ArcoActive then
        return LTFormat("SYRIA_SHOP_AIRCRAFT_STILL_AIRBORNE", "Arco")
    end
		if ArcoParentMenu then
		return LTGet("SYRIA_SHOP_CHOOSE_SPAWN_ZONE")
	end
    buildArcoMenu()
	trigger.action.outTextForCoalition(2, L10N:Get("SYRIA_SHOP_TANKER_DROGUE_UNLOCKED"), 20)
    return
end,
function (sender, params, delayMenuRefresh)
    if ArcoActive then
        return LTFormat("SYRIA_SHOP_AIRCRAFT_STILL_AIRBORNE", "Arco")
    end
    if params and params.zone then
        if params.zone.side ~= 2 then
            return LTGet("SYRIA_SHOP_CAN_ONLY_SPAWN_FRIENDLY")
        end
        spawnArcoAt(params.zone.zone, tonumber(params.heading) or 45, tonumber(params.leg) or 0, nil, nil, delayMenuRefresh)
        return
    end
    buildArcoMenu()

	trigger.action.outTextForCoalition(2, L10N:Get("SYRIA_SHOP_TANKER_DROGUE_UNLOCKED"), 20)
    return
end)
bc.shopItems['dynamicarco'].groupZoneSelector = {
	targetzoneside = 2,
	includeSuspended = true,
	sortPolicy = 'friendly_frontline',
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle)
		local function remember(handle)
			if rememberHandle then
				return rememberHandle(handle)
			end
			if handle then
				track[#track + 1] = handle
			end
			return handle
		end

		local zoneMenu = remember(missionCommands.addSubMenuForGroup(groupId, label, parentMenu))
		local T = L10N:ForGroup(groupId)
		for _, headingName in ipairs({ "Orbit", "Hot 360", "Hot 045", "Hot 090", "Hot 135", "Hot 180", "Hot 225", "Hot 270", "Hot 315" }) do
			if headingName == "Orbit" then
				remember(missionCommands.addCommandForGroup(groupId, localizedHeadingLabel(headingName, T), zoneMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
					zone = zoneObj,
					heading = 45,
					leg = 0,
				}, groupId, groupObj))
			else
				local headingVal = capHeadings[headingName]
				local headingMenu = remember(missionCommands.addSubMenuForGroup(groupId, localizedHeadingLabel(headingName, T), zoneMenu))
				for _, legName in ipairs({ "10 NM Leg", "20 NM Leg", "30 NM Leg", "40 NM Leg", "50 NM Leg" }) do
					local legVal = capLegs[legName]
					remember(missionCommands.addCommandForGroup(groupId, localizedLegLabel(legName, T), headingMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
						zone = zoneObj,
						heading = headingVal,
						leg = legVal,
					}, groupId, groupObj))
				end
			end
		end
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_FRIENDLY_ZONES"),
}

bc:registerShopItem('dynamictexaco', LTGet("SYRIA_SHOP_ITEM_TANKER_BOOM"), ShopPrices.dynamictexaco, function(sender)
    if TexacoActive then
        return LTFormat("SYRIA_SHOP_AIRCRAFT_STILL_AIRBORNE", "Texaco")
    end
		if TexacoParentMenu then
		return LTGet("SYRIA_SHOP_CHOOSE_SPAWN_ZONE")
	end
    buildTexacoMenu()
	trigger.action.outTextForCoalition(2, L10N:Get("SYRIA_SHOP_TANKER_BOOM_UNLOCKED"), 20)
    return
end,
function (sender, params, delayMenuRefresh)
    if TexacoActive then
        return LTFormat("SYRIA_SHOP_AIRCRAFT_STILL_AIRBORNE", "Texaco")
    end
    if params and params.zone then
        if params.zone.side ~= 2 then
            return LTGet("SYRIA_SHOP_CAN_ONLY_SPAWN_FRIENDLY")
        end
        spawnTexacoAt(params.zone.zone, tonumber(params.heading) or 45, tonumber(params.leg) or 0, nil, nil, delayMenuRefresh)
        return
    end
    buildTexacoMenu()

	trigger.action.outTextForCoalition(2, L10N:Get("SYRIA_SHOP_TANKER_BOOM_UNLOCKED"), 20)
    return
end)
bc.shopItems['dynamictexaco'].groupZoneSelector = {
	targetzoneside = 2,
	includeSuspended = true,
	sortPolicy = 'friendly_frontline',
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle)
		local function remember(handle)
			if rememberHandle then
				return rememberHandle(handle)
			end
			if handle then
				track[#track + 1] = handle
			end
			return handle
		end

		local zoneMenu = remember(missionCommands.addSubMenuForGroup(groupId, label, parentMenu))
		local T = L10N:ForGroup(groupId)
		for _, headingName in ipairs({ "Orbit", "Hot 360", "Hot 045", "Hot 090", "Hot 135", "Hot 180", "Hot 225", "Hot 270", "Hot 315" }) do
			if headingName == "Orbit" then
				remember(missionCommands.addCommandForGroup(groupId, localizedHeadingLabel(headingName, T), zoneMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
					zone = zoneObj,
					heading = 45,
					leg = 0,
				}, groupId, groupObj))
			else
				local headingVal = capHeadings[headingName]
				local headingMenu = remember(missionCommands.addSubMenuForGroup(groupId, localizedHeadingLabel(headingName, T), zoneMenu))
				for _, legName in ipairs({ "10 NM Leg", "20 NM Leg", "30 NM Leg", "40 NM Leg", "50 NM Leg" }) do
					local legVal = capLegs[legName]
					remember(missionCommands.addCommandForGroup(groupId, localizedLegLabel(legName, T), headingMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
						zone = zoneObj,
						heading = headingVal,
						leg = legVal,
					}, groupId, groupObj))
				end
			end
		end
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_FRIENDLY_ZONES"),
}

bc:registerShopItem('dynamiccas', LTGet("SYRIA_SHOP_ITEM_CAS_FLIGHT"), ShopPrices.dynamiccas,
function(sender)
    if casActive then return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "CAS") end
    return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
    if params.zone and params.zone.side == 1 and not params.zone.suspended then
        if casActive then return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "CAS") end
        local minNM = 25
        local closestBlue, dist = findClosestBlueZoneOutside(params.zone.zone, minNM)
        if not closestBlue then
            return LTFormat("SYRIA_SHOP_NO_FRIENDLY_SPAWN", "CAS")
        end
        local offset = (dist and dist < minNM) and (minNM - dist) or 0
        spawnCasAt(closestBlue, params.zone.zone, offset)
        return
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
    end
end)
bc.shopItems['dynamiccas'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	allow = function(zoneObj)
		return zoneObj.side == 1
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}

bc:registerShopItem('dynamicdecoy', LTGet("SYRIA_SHOP_ITEM_TALD_DECOY"), ShopPrices.dynamicdecoy,
function(sender)
    if decoyActive then
        return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "Decoy")
    end
    return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
    if params.zone and params.zone.side == 1 and not params.zone.suspended then
        if decoyActive then
            return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "Decoy")
        end
        local minNM, attackOffsetNM = getMinNMForZone(params.zone.zone)
        local closestBlue, dist = findClosestBlueZoneOutside(params.zone.zone, minNM)
        if not closestBlue then
            return LTFormat("SYRIA_SHOP_NO_FRIENDLY_SPAWN", "Decoy")
        end
        local offset = (dist and dist < minNM) and (minNM - dist) or 0
        spawnDecoyAt(closestBlue, params.zone.zone, offset, nil, params.pushMode, attackOffsetNM)
        return
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
    end
end)
bc.shopItems['dynamicdecoy'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle)
		local function remember(handle)
			if rememberHandle then
				return rememberHandle(handle)
			end
			if handle then
				track[#track + 1] = handle
			end
			return handle
		end

		local zoneMenu = remember(missionCommands.addSubMenuForGroup(groupId, label, parentMenu))
		local T = L10N:ForGroup(groupId)
		local autoPushLabel = AIAttackTakeoffFromGround == true
			and "SYRIA_SHOP_DECOY_PUSH_WHEN_READY"
			or "SYRIA_SHOP_DECOY_PUSH_NOW"
		remember(missionCommands.addCommandForGroup(groupId, T:Get(autoPushLabel), zoneMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
			zone = zoneObj,
			pushMode = "auto",
		}, groupId, groupObj))
		remember(missionCommands.addCommandForGroup(groupId, T:Get("SYRIA_SHOP_DECOY_PUSH_ON_COMMAND"), zoneMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
			zone = zoneObj,
			pushMode = "command",
		}, groupId, groupObj))
	end,
	allow = function(zoneObj)
		return zoneObj.side == 1
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}


bc:registerShopItem('dynamicsead', LTGet("SYRIA_SHOP_ITEM_SEAD_FLIGHT"), ShopPrices.dynamicsead,
function(sender)
    if seadActive then
        return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "SEAD")
    end
    return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
    if params.zone and params.zone.side == 1 and not params.zone.suspended then
        if seadActive then
            return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "SEAD")
        end
        local groundMinNM, attackOffsetNM = getSeadDistancesForZone(params.zone.zone, 25)
        local minNM = AIAttackTakeoffFromGround == true and groundMinNM or attackOffsetNM
        local closestBlue, dist = findClosestBlueZoneOutside(params.zone.zone, minNM)
        if not closestBlue then
            return LTFormat("SYRIA_SHOP_NO_FRIENDLY_SPAWN", "SEAD")
        end
        local offset = (dist and dist < minNM) and (minNM - dist) or 0
        spawnSeadAt(closestBlue, params.zone.zone, offset, nil, params.pushMode, attackOffsetNM)
        return
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
    end
end)
bc.shopItems['dynamicsead'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle)
		local function remember(handle)
			if rememberHandle then
				return rememberHandle(handle)
			end
			if handle then
				track[#track + 1] = handle
			end
			return handle
		end

		local zoneMenu = remember(missionCommands.addSubMenuForGroup(groupId, label, parentMenu))
		local T = L10N:ForGroup(groupId)
		local autoPushLabel = AIAttackTakeoffFromGround == true
			and "SYRIA_SHOP_SEAD_PUSH_WHEN_READY"
			or "SYRIA_SHOP_SEAD_PUSH_NOW"
		remember(missionCommands.addCommandForGroup(groupId, T:Get(autoPushLabel), zoneMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
			zone = zoneObj,
			pushMode = "auto",
		}, groupId, groupObj))
		remember(missionCommands.addCommandForGroup(groupId, T:Get("SYRIA_SHOP_SEAD_PUSH_ON_COMMAND"), zoneMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
			zone = zoneObj,
			pushMode = "command",
		}, groupId, groupObj))
	end,
	allow = function(zoneObj)
		return zoneObj.side == 1
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}

bc:registerShopItem('dynamicbomb', LTGet("SYRIA_SHOP_ITEM_BOMBER_FLIGHT"), ShopPrices.dynamicbomb,
function(sender)
    if bomberActive then
        return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "Bomb")
    end
    return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
    if params.zone and params.zone.side == 1 and not params.zone.suspended then
        if bomberActive then
            return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "Bomb run")
        end
        local minNM = 25
        local closestBlue, dist = findClosestBlueZoneOutside(params.zone.zone, minNM)
        if not closestBlue then
            return LTFormat("SYRIA_SHOP_NO_FRIENDLY_SPAWN", "bomb run")
        end
        local offset = (dist and dist < minNM) and (minNM - dist) or 0
        spawnBomberAt(closestBlue, params.zone.zone, offset)
        return
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
    end
end)
bc.shopItems['dynamicbomb'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	allow = function(zoneObj)
		return zoneObj.side == 1
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}

if GlobalSettings.pvpEnabled ~= true then
	bc:registerShopItem('dynamicrunway', "AI Runway Attack", ShopPrices.dynamicrunway,
		function()
			if bomberActive then
				return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "AI Runway Attack")
			end
			return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
		end,
		function(_, params)
			if bomberActive then
				return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "AI Runway Attack")
			end
			local target = params and params.zone
			local airbase = bc:_getShopRunwayTarget(target, true)
			if not airbase then
				if target and bc:isRunwayPlaneSpawnBlocked(target.zone) and bc:_getShopRunwayTarget(target) then
					return string.format("The runway at %s is already closed.", target.zone)
				end
				return LTGet("SYRIA_SHOP_NO_ELIGIBLE_AIRBASE_ZONES")
			end

			local minNM = 25
			local originName, distance = findClosestBlueZoneOutside(target.zone, minNM)
			if not originName then
				return LTFormat("SYRIA_SHOP_NO_FRIENDLY_SPAWN", "AI Runway Attack")
			end
			local offset = (distance and distance < minNM) and (minNM - distance) or 0
			return spawnBomberAt(originName, target.zone, offset, nil, nil, nil, nil, target, airbase)
		end)
	bc.shopItems.dynamicrunway.groupZoneSelector = {
		targetzoneside = 1,
		includeSuspended = false,
		sortPolicy = 'enemy_frontline',
		candidateBucket = 'enemy_unsuspended',
		refreshTags = { 'enemy_targets' },
		extraPredicate = function(zone)
			return bc:_getShopRunwayTarget(zone) ~= nil
		end,
		emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_AIRBASE_ZONES"),
	}
end

Group.getByName('RedBomberEvent'):destroy()
Group.getByName('RedBomberEvent_CW'):destroy()
Group.getByName('BlueBomberEvent'):destroy()
Group.getByName('BlueBomberEvent_CW'):destroy()

StrategicBomber.Configure({
	[1] = {
		template = ColdWarTechEra and 'RedBomberEvent_CW' or 'RedBomberEvent',
		escortTemplates = BuildEnabledTemplateList(AllCapPlaneTemplates, RedCapPlaneEnabled),
		displayNameKey = "STRATEGIC_BOMBER_NAME_RED",
		missionId = "bomb",
		targetSide = 2,
		routeAltitudeFt = 25000,
		attackAltitudeFt = 25000,
		weaponExpend = AI.Task.WeaponExpend.HALF,
		holdSpeedKt = 300,
		toIngressSpeedKt = 380,
		afterIngressSpeedKt = 350,
		escortAltitudeFt = 27000,
		pickOptions = {
			weaponExpend = AI.Task.WeaponExpend.HALF,
			attackAltitudeFt = 25000,
			minTargetSpawnNm = 80,
			minPlayerSpawnNm = 80,
			avoidPlayerCoalition = "blue",
			allowSuspendedSpawn = true,
			preferNonSuspendedSpawn = true,
			randomCandidateLimit = 5
		},
		ingressDistanceNm = 25,
		rtbApproachDistanceNm = 30
	},
	[2] = {
		template = ColdWarTechEra and 'BlueBomberEvent_CW' or 'BlueBomberEvent',
		escortTemplates = BuildEnabledTemplateList(AllCapPlaneTemplates, BlueCapPlaneEnabled),
		displayNameKey = ColdWarTechEra and "STRATEGIC_BOMBER_NAME_BLUE_CW" or "STRATEGIC_BOMBER_NAME_BLUE",
		missionId = "bombBlue",
		targetSide = 1,
		routeAltitudeFt = 25000,
		attackAltitudeFt = ColdWarTechEra and 12000 or 25000,
		weaponExpend = AI.Task.WeaponExpend.TWO,
		holdSpeedKt = 300,
		toIngressSpeedKt = 380,
		ingressSpeedKt = 550,
		afterIngressSpeedKt = 350,
		escortAltitudeFt = 27000,
		interceptorTemplates = BuildEnabledTemplateList(AllCapPlaneTemplates, RedCapPlaneEnabled),
		interceptorAltitudeFt = 25000,
		minTargetSpawnNm = 60,
		ingressDistanceNm = 25,
		rtbApproachDistanceNm = 30,
		recoveryZones = {
			'Bodo',
			'Andoya',
			'Kiruna',
			'Kallax',
			'Bardufoss',
			'Banak',
			'KemiTornio',
			'Rovaniemi',
			'Ivalo',
			'Kittila',
			'Kuusamo',
			'MurmanskInternational',
			'Severomorsk1',
			'Severomorsk3',
			'Monchegorsk',
			'Olenya',
		},
		recoveryMinRunwayLengthMeters = 1957,
		playerEscortReward = 1000,
		lossPenaltyCredits = 500
	}
})

local strategicBomberShopName = function(T)
	return LT(T):Get("STRATEGIC_BOMBER_SHOP_NAME")
end

bc:registerShopItem('strategicbomber', strategicBomberShopName, ShopPrices.strategicbomber,
function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
	if params and params.targetZone and params.originZone then
		return StrategicBomber.LaunchBlue(params)
	end

	local targetZone = params and params.zone
	if type(targetZone) == "string" then
		targetZone = bc:getZoneByName(targetZone)
	end
	if not StrategicBomber.BlueTargetAllowed(targetZone) then
		return LTGet("STRATEGIC_BOMBER_INVALID_TARGET")
	end

	local bestOrigin = nil
	local bestDist = math.huge
	for _, originZone in ipairs(bc:getZones()) do
		if StrategicBomber.BlueOriginAllowed(originZone, targetZone) then
			local dist = DynamicBomber.ZoneDistanceMeters(originZone.zone, targetZone.zone)
			if dist < bestDist then
				bestDist = dist
				bestOrigin = originZone
			end
		end
	end

	if not bestOrigin then
		return LTGet("STRATEGIC_BOMBER_NO_VALID_ORIGIN")
	end

	return StrategicBomber.LaunchBlue({
		targetZone = targetZone,
		originZone = bestOrigin,
		escortMode = "ai"
	})
end)
bc.shopItems['strategicbomber'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	strategicOriginRows = true,
	extraPredicate = function(zoneObj)
		if not StrategicBomber.BlueTargetAllowed(zoneObj) then return false end
		local origins = StrategicBomber.GetBlueOriginCandidates(zoneObj)
		return #origins > 0, origins
	end,
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, ownerSide, origins, knownT)
		return StrategicBomber.BuildBlueShopMenu(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, ownerSide, origins, knownT)
	end,
	emptyLabel = LTGet("STRATEGIC_BOMBER_NO_VALID_TARGETS"),
}

bc:registerShopItem('groundattack', LTGet("SYRIA_SHOP_ITEM_GROUND_ATTACK"), ShopPrices.groundattack,
function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
	if params.zone and params.zone.side == 1 and not params.zone.suspended and not isCarrierZoneName(params.zone.zone) then
		return bc:launchPlayerGroundAttack(params.zone, params.allowFarp)
	end
	return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
end)
bc.shopItems['groundattack'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	allow = function(zoneObj)
		return zoneObj.side == 1
	end,
	extraPredicate = function(zoneObj)
		return not isCarrierZoneName(zoneObj.zone)
	end,
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle)
		local function remember(handle)
			if rememberHandle then
				return rememberHandle(handle)
			end
			if handle then
				track[#track + 1] = handle
			end
			return handle
		end

		local hasFriendlyDynamicFarp = false
		local farps = bcRef.dynamicFarpsBySide and bcRef.dynamicFarpsBySide[2] or nil
		if farps then
			for i = 1, #farps do
				local farpAb = AIRBASE:FindByName(farps[i].name)
				if farpAb and farpAb:GetCoalition() == 2 then
					hasFriendlyDynamicFarp = true
					break
				end
			end
		end
		if hasFriendlyDynamicFarp then
			local zoneMenu = remember(missionCommands.addSubMenuForGroup(groupId, label, parentMenu))
			local T = L10N:ForGroup(groupId)
			remember(missionCommands.addCommandForGroup(groupId, T:Get("SYRIA_SHOP_DEPLOY_FROM_FARP"), zoneMenu, function() end))
			remember(missionCommands.addCommandForGroup(groupId, T:Get("COMMON_YES"), zoneMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
				zone = zoneObj,
				allowFarp = true,
			}, groupId, groupObj))
			remember(missionCommands.addCommandForGroup(groupId, T:Get("COMMON_NO"), zoneMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
				zone = zoneObj,
				allowFarp = false,
			}, groupId, groupObj))
			return
		end

		remember(missionCommands.addCommandForGroup(groupId, label, parentMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
			zone = zoneObj,
		}, groupId, groupObj))
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}

---------------------------------------------END DYNAMIC SHOP ------------------------------------------
tanksMenu = nil
bc:registerShopItem('armor', LTGet("SYRIA_SHOP_ITEM_DEPLOY_ARMOR"), ShopPrices.armor, function(sender)
    return LTGet("SYRIA_SHOP_CHOOSE_DEPLOY_ZONE")
end,
function(sender, params)
    if params.zone and params.zone.side == 2 and not params.zone.suspended then
        
        local zn = CustomZone:getByName(params.zone.zone)
        if not zn:spawnGroup(ColdWarTechEra and 'ca-tanks-Coldwar' or 'ca-tanks') then return false end
        trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_FRIENDLY_ARMOR_DEPLOYED", params.zone.zone), 15)
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_DEPLOY_FRIENDLY")
    end
end)
bc.shopItems['armor'].groupZoneSelector = {
	candidateOrderGroup = 'land_deployment',
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj)
		return not isCarrierZoneName(zoneObj.zone)
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_FRIENDLY_ZONES"),
}
Group.getByName('ca-arty'):destroy()
artyMenu = nil
bc:registerShopItem('artillery', LTGet("SYRIA_SHOP_ITEM_DEPLOY_ARTILLERY"), ShopPrices.artillery, function(sender)
    return LTGet("SYRIA_SHOP_CHOOSE_DEPLOY_ZONE")
end,
function(sender, params)
    if params.zone and params.zone.side == 2 and not params.zone.suspended then
        
        local zn = CustomZone:getByName(params.zone.zone)
        if not zn:spawnGroup('ca-arty') then return false end
        trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_FRIENDLY_ARTY_DEPLOYED", params.zone.zone), 15)
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_DEPLOY_FRIENDLY")
    end
end)
bc.shopItems['artillery'].groupZoneSelector = {
	candidateOrderGroup = 'land_deployment',
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj)
		return not isCarrierZoneName(zoneObj.zone)
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_FRIENDLY_ZONES"),
}
Group.getByName('ca-recon'):destroy()
reconMenu = nil
bc:registerShopItem('recon', LTGet("SYRIA_SHOP_ITEM_DEPLOY_RECON"), ShopPrices.recon, function(sender)
    return LTGet("SYRIA_SHOP_CHOOSE_DEPLOY_ZONE")
end,
function(sender, params)
    if params.zone and params.zone.side == 2 then
        
        local zn = CustomZone:getByName(params.zone.zone)
        if not zn:spawnGroup('ca-recon') then return false end
        trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_FRIENDLY_RECON_DEPLOYED", params.zone.zone), 15)
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_DEPLOY_FRIENDLY")
    end
end)
bc.shopItems['recon'].groupZoneSelector = {
	candidateOrderGroup = 'land_deployment',
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj)
		return not isCarrierZoneName(zoneObj.zone)
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_FRIENDLY_ZONES"),
}
Group.getByName('ca-airdef'):destroy()
airdefMenu = nil
bc:registerShopItem('airdef', LTGet("SYRIA_SHOP_ITEM_DEPLOY_AIRDEF"), ShopPrices.airdef, function(sender)
    return LTGet("SYRIA_SHOP_CHOOSE_DEPLOY_ZONE")
end,
function(sender, params)
    if params.zone and params.zone.side == 2 then
        
        local zn = CustomZone:getByName(params.zone.zone)
        if not zn:spawnGroup('ca-airdef') then return false end
        trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_FRIENDLY_AIRDEF_DEPLOYED", params.zone.zone), 15)
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_DEPLOY_FRIENDLY")
    end
end)
bc.shopItems['airdef'].groupZoneSelector = {
	candidateOrderGroup = 'land_deployment',
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj)
		return not isCarrierZoneName(zoneObj.zone)
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_FRIENDLY_ZONES"),
}

Group.getByName('CA-CW-Hunter_Killer_LAV'):destroy()
bc:registerShopItem('calav', LTGet("SYRIA_SHOP_ITEM_DEPLOY_LAV"), ShopPrices.calav, function(sender)
    return LTGet("SYRIA_SHOP_CHOOSE_DEPLOY_ZONE")
end,
function(sender, params)
    if params.zone and params.zone.side == 2 and not params.zone.suspended then
        local zn = CustomZone:getByName(params.zone.zone)
        if not zn:spawnGroup('CA-CW-Hunter_Killer_LAV') then return false end
        trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_FRIENDLY_LAV_DEPLOYED", params.zone.zone), 15)
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_DEPLOY_FRIENDLY")
    end
end)
bc.shopItems['calav'].groupZoneSelector = {
	candidateOrderGroup = 'land_deployment',
    targetzoneside = 2,
    includeSuspended = false,
    sortPolicy = 'friendly_frontline',
    extraPredicate = function(zoneObj)
        return not isCarrierZoneName(zoneObj.zone)
    end,
    emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_FRIENDLY_ZONES"),
}

Group.getByName('CA-Modern-Hunter_Killer_MGS'):destroy()
bc:registerShopItem('camgs', LTGet("SYRIA_SHOP_ITEM_DEPLOY_MGS"), ShopPrices.camgs, function(sender)
    return LTGet("SYRIA_SHOP_CHOOSE_DEPLOY_ZONE")
end,
function(sender, params)
    if params.zone and params.zone.side == 2 and not params.zone.suspended then
        local zn = CustomZone:getByName(params.zone.zone)
        if not zn:spawnGroup('CA-Modern-Hunter_Killer_MGS') then return false end
        trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_FRIENDLY_MGS_DEPLOYED", params.zone.zone), 15)
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_DEPLOY_FRIENDLY")
    end
end)
bc.shopItems['camgs'].groupZoneSelector = {
	candidateOrderGroup = 'land_deployment',
    targetzoneside = 2,
    includeSuspended = false,
    sortPolicy = 'friendly_frontline',
    extraPredicate = function(zoneObj)
        return not isCarrierZoneName(zoneObj.zone)
    end,
    emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_FRIENDLY_ZONES"),
}

Group.getByName('CA-Modern-Hunter_Killer_Dragoon'):destroy()
bc:registerShopItem('cadragoon', LTGet("SYRIA_SHOP_ITEM_DEPLOY_DRAGOON"), ShopPrices.cadragoon, function(sender)
    return LTGet("SYRIA_SHOP_CHOOSE_DEPLOY_ZONE")
end,
function(sender, params)
    if params.zone and params.zone.side == 2 and not params.zone.suspended then
        local zn = CustomZone:getByName(params.zone.zone)
        if not zn:spawnGroup('CA-Modern-Hunter_Killer_Dragoon') then return false end
        trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_FRIENDLY_DRAGOON_DEPLOYED", params.zone.zone), 15)
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_DEPLOY_FRIENDLY")
    end
end)
bc.shopItems['cadragoon'].groupZoneSelector = {
	candidateOrderGroup = 'land_deployment',
    targetzoneside = 2,
    includeSuspended = false,
    sortPolicy = 'friendly_frontline',
    extraPredicate = function(zoneObj)
        return not isCarrierZoneName(zoneObj.zone)
    end,
    emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_FRIENDLY_ZONES"),
}

----------------------- end of decoy menu -----------------------

local upgradeMenu = nil
local function clearFriendlySupplyMenu()
    if upgradeMenu then
        missionCommands.removeItemForCoalition(2, upgradeMenu)
        upgradeMenu = nil
    end
end

bc:registerShopItem('supplies2', LTGet("SYRIA_SHOP_ITEM_RESUPPLY_ZONE"), ShopPrices.supplies2, function(sender)
    if not AllowScriptedSupplies --[[ and NoAIBlueSupplies == true  ]]then
        return LTGet("SYRIA_SHOP_BLUE_AI_SUPPLIES_DISABLED")
    end
    return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender, params)
    local carrierSupplyTarget = params and params.zone and isCarrierZoneName(params.zone.zone)
    local useScriptedSupply = AllowScriptedSupplies or carrierSupplyTarget

    if not useScriptedSupply then
--[[         if NoAIBlueSupplies == true then
            return LTGet("SYRIA_SHOP_BLUE_AI_SUPPLIES_DISABLED")
        end ]]
        if params.zone then
            return bc:requestFriendlySupplyMission(params.zone, params)
        end
        return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_FRIENDLY")
    elseif params.zone and params.zone.side == 2 and not params.zone.suspended then
        local supplied
        if carrierSupplyTarget then
            supplied = params.zone:upgrade()
        else
            supplied = params.zone:_addExpeditedRegularSupplyStock(1, timer.getAbsTime())
        end
        if not supplied then
            return LTGet("SYRIA_SHOP_ZONE_NO_RESUPPLY")
        end
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_FRIENDLY")
    end
end)
bc.shopItems['supplies2'].groupZoneSelector = {
	targetzoneside = 2,
	showUpgradeStatus = true,
	includeSuspended = false,
	extraPredicate = function(zoneObj)
		return zoneObj.active and zoneObj.side == 2 and not zoneObj.suspended and zoneObj._needsSupplyForMenu == true
	end,
	resupplyFarpOption = function(bcRef, zoneObj, knownOwnerSide)
		if not AllowScriptedSupplies and not isCarrierZoneName(zoneObj.zone) then
			local farps = bcRef.dynamicFarpsBySide and bcRef.dynamicFarpsBySide[2] or nil
			if not farps or #farps == 0 then return false end
			local bestCommander = select(1, findNearestAvailableSupplyCommander(zoneObj))
			local canUseFarp = bestCommander and (bestCommander.type == 'surface' or bestCommander.unitCategory == Unit.Category.HELICOPTER)
			local hasFriendlyDynamicFarp = false
			local hasNearbyFriendlyDynamicFarp = false
			for i = 1, #farps do
				local farpAb = AIRBASE:FindByName(farps[i].name)
				if farpAb and farpAb:GetCoalition() == 2 then
					hasFriendlyDynamicFarp = true
					local distMeters = bcRef:_getDynamicFarpZoneDistance(farps[i], zoneObj.zone)
					if distMeters and distMeters <= (30 * 1852) then
						hasNearbyFriendlyDynamicFarp = true
					end
				end
			end
			local hasDynamicShopSupplyFarp = bcRef:_hasDynamicShopSupplyFarpOption(zoneObj)
			local hasFallbackHeloFarp = (not bestCommander) and hasNearbyFriendlyDynamicFarp and (findNearestAvailableSupplyHeliCommander(zoneObj) ~= nil)
			return ((canUseFarp and hasFriendlyDynamicFarp) or hasFallbackHeloFarp or hasDynamicShopSupplyFarp) and true or false
		end
		return false
	end,
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, knownOwnerSide, knownFarpOption, knownT)
		local function remember(handle)
			if rememberHandle then
				return rememberHandle(handle)
			end
			if handle then
				track[#track + 1] = handle
			end
			return handle
		end

		if knownFarpOption == nil then
			knownFarpOption = bcRef.shopItems[itemInfo.id].groupZoneSelector.resupplyFarpOption(bcRef, zoneObj, knownOwnerSide)
		end
		if knownFarpOption then
			local zoneMenu = remember(missionCommands.addSubMenuForGroup(groupId, label, parentMenu))
			local T = knownT or L10N:ForGroup(groupId)
			remember(missionCommands.addCommandForGroup(groupId, T:Get("SYRIA_SHOP_DEPLOY_FROM_FARP"), zoneMenu, function() end))
			remember(missionCommands.addCommandForGroup(groupId, T:Get("COMMON_YES"), zoneMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
				zone = zoneObj,
				allowFarp = true,
			}, groupId, groupObj))
			remember(missionCommands.addCommandForGroup(groupId, T:Get("COMMON_NO"), zoneMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
				zone = zoneObj,
				allowFarp = false,
			}, groupId, groupObj))
			return
		end

		remember(missionCommands.addCommandForGroup(groupId, label, parentMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
			zone = zoneObj,
		}, groupId, groupObj))
	end,
	sortPolicy = 'friendly_frontline',
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_FRIENDLY_ZONES"),
}

if AllowScriptedSupplies then
local fullyUpgradeMenu=nil
bc:registerShopItem('supplies',LTGet("SYRIA_SHOP_ITEM_FULLY_UPGRADE_ZONE"),ShopPrices.supplies,
function(sender)
    return LTGet("SYRIA_SHOP_CHOOSE_ZONE_FULLY_UPGRADE")
end,
function(sender,params)
    if params.zone and params.zone.side==2 and not params.zone.suspended then
        local zn=params.zone
        if not zn:UpgradeUntilComplete(function()
            trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SHOP_ZONE_FULLY_UPGRADED", params.zone.zone),15)
        end) then
            trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SHOP_ZONE_FULLY_UPGRADED", params.zone.zone),15)
            return false
        end
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_FRIENDLY")
    end
end)
bc.shopItems['supplies'].groupZoneSelector = {
	targetzoneside = 2,
	showUpgradeStatus = true,
	includeSuspended = false,
	extraPredicate = function(zoneObj)
		local dormant = zoneObj._idleSuspended
		local demand = dormant and zoneObj._regularSupplyDemandSnapshot
		return zoneObj.active and zoneObj.side == 2 and (not zoneObj.suspended or zoneObj._idleSuspended)
		    and ((dormant and demand and demand.side == zoneObj.side and demand.demand > 0)
		        or (not dormant and zoneObj._needsSupplyForMenu == true))
	end,
	sortPolicy = 'friendly_frontline',
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_FRIENDLY_ZONES"),
}
end
-- new menu
local supplyMenu=nil
bc:registerShopItem('capture',LTGet("SYRIA_SHOP_ITEM_CAPTURE_NEUTRAL"),ShopPrices.capture,
function(sender)
--[[ 	if NoAIBlueSupplies == true then
		return LTGet("SYRIA_SHOP_BLUE_AI_SUPPLIES_DISABLED")
	end ]]
	return LTGet("SYRIA_SHOP_CHOOSE_NEUTRAL_ZONE")
end,
function(sender,params)
    if not params.zone or params.zone.side~=0 then
        return LTGet("SYRIA_SHOP_ZONE_NOT_NEUTRAL")
    end
    local chosenZone=bc:getZoneByName(params.zone.zone)
    return bc:requestCaptureMission(chosenZone, params)
end)
bc.shopItems['capture'].groupZoneSelector = {
	targetzoneside = 0,
	includeSuspended = true,
	extraPredicate = function(zoneObj)
		return zoneObj.active and (not zoneObj.NeutralAtStart or zoneObj.firstCaptureByRed)
	end,
	captureFarpOption = function(bcRef, zoneObj, knownOwnerSide, itemId)
		local farps = bcRef.dynamicFarpsBySide and bcRef.dynamicFarpsBySide[2] or nil
		if not farps or #farps == 0 then return false end
		local advanceCaptureMenu = itemId == 'advancecapture'
		local bestCommander = select(1, findNearestAvailableSupplyCommander(zoneObj, advanceCaptureMenu and { heloOnly = true } or nil))
		local canUseFarp = bestCommander and ((not advanceCaptureMenu and bestCommander.type == 'surface') or bestCommander.unitCategory == Unit.Category.HELICOPTER)
		local hasFriendlyDynamicFarp = false
		local hasNearbyFriendlyDynamicFarp = false
		for i = 1, #farps do
			local farpAb = AIRBASE:FindByName(farps[i].name)
			if farpAb and farpAb:GetCoalition() == 2 then
				hasFriendlyDynamicFarp = true
				local distMeters = bcRef:_getDynamicFarpZoneDistance(farps[i], zoneObj.zone)
				if distMeters and distMeters <= (30 * 1852) then
					hasNearbyFriendlyDynamicFarp = true
				end
			end
		end
		local hasDynamicShopSupplyFarp = bcRef:_hasDynamicShopSupplyFarpOption(zoneObj)
		local hasFallbackHeloFarp = (not bestCommander) and hasNearbyFriendlyDynamicFarp and (findNearestAvailableSupplyHeliCommander(zoneObj) ~= nil)
		return ((canUseFarp and hasFriendlyDynamicFarp) or hasFallbackHeloFarp or hasDynamicShopSupplyFarp) and true or false
	end,
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, knownOwnerSide, knownFarpOption, knownT)
		local function remember(handle)
			if rememberHandle then
				return rememberHandle(handle)
			end
			if handle then
				track[#track + 1] = handle
			end
			return handle
		end

		if knownFarpOption == nil then
			knownFarpOption = bcRef.shopItems[itemInfo.id].groupZoneSelector.captureFarpOption(bcRef, zoneObj, knownOwnerSide, itemInfo.id)
		end
		if knownFarpOption then
			local zoneMenu = remember(missionCommands.addSubMenuForGroup(groupId, label, parentMenu))
			local T = knownT or L10N:ForGroup(groupId)
			remember(missionCommands.addCommandForGroup(groupId, T:Get("SYRIA_SHOP_DEPLOY_FROM_FARP"), zoneMenu, function() end))
			remember(missionCommands.addCommandForGroup(groupId, T:Get("COMMON_YES"), zoneMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
				zone = zoneObj,
				allowFarp = true,
			}, groupId, groupObj))
			remember(missionCommands.addCommandForGroup(groupId, T:Get("COMMON_NO"), zoneMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
				zone = zoneObj,
				allowFarp = false,
			}, groupId, groupObj))
			return
		end

		remember(missionCommands.addCommandForGroup(groupId, label, parentMenu, bcRef.buyShopItem, bcRef, 2, itemInfo.id, {
			zone = zoneObj,
		}, groupId, groupObj))
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_NEUTRAL_ZONES"),
}

bc:registerShopItem('advancecapture',LTGet("SYRIA_SHOP_ITEM_ADVANCE_CAPTURE"),ShopPrices.advancecapture,
function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ADVANCE_CAPTURE_ZONE")
end,
function(sender,params)
    if not params.zone then
        return LTGet("SYRIA_SHOP_ADVANCE_CAPTURE_NOT_ELIGIBLE")
    end
    if not params.zone:canAdvanceCapture() then
        return LTGet("SYRIA_SHOP_ADVANCE_CAPTURE_NOT_ELIGIBLE")
    end
    params.advanceCapture = true
    local chosenZone=bc:getZoneByName(params.zone.zone)
    return bc:requestCaptureMission(chosenZone, params)
end)
bc.shopItems['advancecapture'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	extraPredicate = function(zoneObj)
		return zoneObj:canAdvanceCapture()
	end,
	captureFarpOption = bc.shopItems['capture'].groupZoneSelector.captureFarpOption,
	zoneMenuBuilder = bc.shopItems['capture'].groupZoneSelector.zoneMenuBuilder,
	sortPolicy = 'enemy_frontline',
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_ADVANCE_CAPTURE_ZONES"),
}

local intelMenu=nil
bc:registerShopItem('intel',LTGet("SYRIA_SHOP_ITEM_INTEL_ENEMY"),ShopPrices.intel,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
	local intelSide = params.coalition or 2
	local enemySide = intelSide == 1 and 2 or 1
	if params.zone and params.zone.side == enemySide and not params.zone.suspended then
		startZoneIntel(params.zone.zone, nil, intelSide)
		trigger.action.outTextForCoalition(intelSide, L10N:Format("SYRIA_SHOP_GATHERING_INTEL", params.zone.zone), 10)
	else
		return LTGet("SYRIA_SHOP_MUST_PICK_ENEMY_ZONE")
	end
end)
bc.shopItems['intel'].groupZoneSelector = {
	targetzoneside = 1,
	targetzonesideByCoalition = {
		[1] = 2,
		[2] = 1,
	},
	candidateBucketByCoalition = {
		[1] = 'blue_unsuspended',
		[2] = 'enemy_unsuspended',
	},
	paramsBuilder = function(bcRef, zoneObj, groupId, groupObj, itemInfo)
		return {
			zone = zoneObj,
			coalition = groupObj:getCoalition(),
		}
	end,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}

------------------------------------------- Zone upgrades --------------------------------------------
-- red Shop
local RED_ZONE_UPGRADE_ID = "redzoneupgrade"
local RED_ZONE_UPGRADE_COST = 3000

bc:registerShopItem(RED_ZONE_UPGRADE_ID, LTGet("SYRIA_SHOP_ITEM_RED_ZONE_UPGRADE"), RED_ZONE_UPGRADE_COST, function(sender)
	return bc:redZoneUpgradeAction()
end,
function(sender, params)
	return bc:redZoneUpgradeAction(params)
end)

local RED_MASS_ATTACK_ID = "redmassattack"
local RED_MASS_ATTACK_COST = 2500

local function redMassAttackAction()
	if not bc.triggerRedMassAttack then
		return LTGet("SYRIA_SHOP_MASS_ATTACK_UNAVAILABLE")
	end
	return bc:triggerRedMassAttack()
end

bc:registerShopItem(RED_MASS_ATTACK_ID, LTGet("SYRIA_SHOP_ITEM_RED_MASS_ATTACK"), RED_MASS_ATTACK_COST, redMassAttackAction)

local RED_STRATEGIC_BOMBER_ID = "strategicbomberRed"

bc:registerShopItem(RED_STRATEGIC_BOMBER_ID, strategicBomberShopName, ShopPrices.strategicbomber, function(sender)
	return StrategicBomber.LaunchRed()
end, nil, 50)
-- end red shop

local infMenu=nil
local redWarehouseMenu = nil
bc:registerShopItem('redwarehouse', LTGet("WAREHOUSE_SHOP_RED_CREATE"), 3000, function(sender)
	if redWarehouseMenu then
		missionCommands.removeItemForCoalition(1, redWarehouseMenu)
		redWarehouseMenu = nil
	end
	local zoneChoices = {}
	for _, zoneObj in ipairs(bc:getZones()) do
		if zoneObj.side == 1 and zoneObj.active and (not zoneObj.suspended or zoneObj._idleSuspended) and not zoneObj.isHidden
			and zoneObj.airbaseName and zoneObj.airbaseName ~= '' and not zoneObj.warehouseFacility
			and not isCarrierZoneName(zoneObj.zone) then
			zoneChoices[zoneObj.zone] = zoneObj
		end
	end
	if not next(zoneChoices) then return LTGet("SYRIA_SHOP_NO_ELIGIBLE_AIRBASE_ZONES") end
	redWarehouseMenu = bc:showTargetZoneMenu(1, LTGet("WAREHOUSE_SHOP_RED_CREATE"), function(zoneName, menu)
		local zoneObj = zoneChoices[zoneName]
		bc:buyShopItem(1, 'redwarehouse', {zone = zoneObj})
		if zoneObj.warehouseFacility then
			missionCommands.removeItemForCoalition(1, menu)
			redWarehouseMenu = nil
		end
		return true -- Keep the selector on failure; successful purchases close it above.
	end, 1, false, zoneChoices, true)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end, function(sender, params)
	return bc:applyRedWarehouseUpgrade(params.zone, params.placement, params.now)
end)
bc:registerShopItem('redwhrepair', LTGet("WAREHOUSE_SHOP_REPAIR"), 2000, function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end, function(sender, params)
	return bc:applyWarehouseRepair(params.zone, 1, params.now)
end)

bc:registerShopItem('zinf',LTGet("SYRIA_SHOP_ITEM_UPGRADE_INFANTRY"),ShopPrices.zinf,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params)
	if params.zone and params.zone.side==2 then
		local max = 2 + (bc.globalExtraUnlock and 1 or 0)
		if params.zone.upgradesUsed >= max then
			if not bc.globalExtraUnlock then
				return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED_EXTRA")
			end
			return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED")
		end
		params.zone:addExtraSlot('blueInfantry')
		bc:refreshZoneLabel(params.zone.zone)
		if bc.globalExtraUnlock or params.zone.upgradesUsed < max then
		trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SHOP_UPGRADE_ADDED", L10N:Get("SYRIA_SHOP_LABEL_INFANTRY"), params.zone.zone, tostring(ShopPrices.zinf)),10)
		else
		trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SHOP_UPGRADE_ADDED_EXTRA", L10N:Get("SYRIA_SHOP_LABEL_INFANTRY"), params.zone.zone, tostring(ShopPrices.zinf)),30)
		end
	else
		return LTGet("SYRIA_SHOP_MUST_PICK_FRIENDLY_ZONE")
	end
end)
bc.shopItems['zinf'].groupZoneSelector = {
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj) return bc:isEligibleBlueZoneUpgradeTarget(zoneObj) end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_ZONE"),
}
local samLabel = LTGet("SYRIA_SHOP_ITEM_UPGRADE_NASAMS")
local samMenu=nil
bc:registerShopItem('zsam',samLabel,ShopPrices.zsam,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params)
	if params.zone and params.zone.side==2 and not params.zone.suspended then
		local max = 2 + (bc.globalExtraUnlock and 1 or 0)
		if params.zone.upgradesUsed >= max then
			if not bc.globalExtraUnlock then
				return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED_EXTRA")
			end
			return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED")
		end
		params.zone:addExtraSlot(sender.upgradeTemplate)
		bc:refreshZoneLabel(params.zone.zone)
		local sys = sender.upgradeLabel
        if bc.globalExtraUnlock or params.zone.upgradesUsed < max then
            trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SHOP_UPGRADE_ADDED", sys, params.zone.zone, tostring(sender.cost)),10)
        else
            trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SHOP_UPGRADE_ADDED_EXTRA", sys, params.zone.zone, tostring(sender.cost)),30)
        end
	else
		return LTGet("SYRIA_SHOP_MUST_PICK_FRIENDLY_ZONE")
	end
end)
bc.shopItems['zsam'].groupZoneSelector = {
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj) return bc:isEligibleBlueZoneUpgradeTarget(zoneObj) end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_ZONE"),
}
local samItem = bc.shopItems['zsam']
samItem.upgradeTemplate = 'Blue SAM NASAMS'
samItem.upgradeLabel = 'NASAMS'

-- Each defense choice reuses the same purchase action and zone selector.
for _, defense in ipairs({
	{ id = 'zhawk', labelKey = 'SYRIA_SHOP_ITEM_UPGRADE_HAWK', template = 'Blue SAM HAWK', label = 'HAWK' },
	{ id = 'zavenger', labelKey = 'SYRIA_SHOP_ITEM_UPGRADE_AVENGER', template = 'Blue SAM SHORAD Avenger', label = 'Avenger' },
	{ id = 'zroland', labelKey = 'SYRIA_SHOP_ITEM_UPGRADE_ROLAND', template = 'Blue SAM SHORAD Roland', label = 'Roland' },
	{ id = 'zgepard', labelKey = 'SYRIA_SHOP_ITEM_UPGRADE_GEPARD', template = 'Blue SAM AAA Gepard', label = 'Gepard' },
	{ id = 'zvulcan', labelKey = 'SYRIA_SHOP_ITEM_UPGRADE_VULCAN', template = 'Blue SAM AAA Vulcan', label = 'Vulcan' },
	{ id = 'zcram', labelKey = 'SYRIA_SHOP_ITEM_UPGRADE_CRAM', template = 'Blue SAM AAA C-RAM', label = 'C-RAM' },
}) do
	bc:registerShopItem(defense.id, LTGet(defense.labelKey), ShopPrices[defense.id], samItem.action, samItem.altAction)
	local item = bc.shopItems[defense.id]
	item.upgradeTemplate = defense.template
	item.upgradeLabel = defense.label
	item.groupZoneSelector = samItem.groupZoneSelector
end

if Era == 'Modern' and GlobalSettings.pvpEnabled ~= true and hasGroupTemplate('Blue SAM IRIS-T SLM') then
	local label = LTGet("ZONE_UPGRADE_NAME_IRIS_T_SLM")
	bc:registerShopItem('ziristpve',label,ShopPrices.ziristpve,samItem.action,samItem.altAction)
	local item = bc.shopItems['ziristpve']
	item.upgradeTemplate = 'Blue SAM IRIS-T SLM'
	item.upgradeLabel = L10N:Get("ZONE_UPGRADE_NAME_IRIS_T_SLM")
end

local himarsMenu=nil
bc:registerShopItem('zhimars',LTGet("SYRIA_SHOP_ITEM_UPGRADE_HIMARS"),ShopPrices.zhimars,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params)
	if params.zone and params.zone.side==2 then
		local max = 2 + (bc.globalExtraUnlock and 1 or 0)
		if params.zone.upgradesUsed >= max then
			if not bc.globalExtraUnlock then
				return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED_EXTRA")
			end
			return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED")
		end
		params.zone:addExtraSlot('HiMars')
		bc:refreshZoneLabel(params.zone.zone)
		if bc.globalExtraUnlock or params.zone.upgradesUsed < max then
			trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SHOP_UPGRADE_ADDED", "HIMARS", params.zone.zone, tostring(ShopPrices.zhimars)),10)
		else
			trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SHOP_UPGRADE_ADDED_EXTRA", "HIMARS", params.zone.zone, tostring(ShopPrices.zhimars)),30)
		end
	else
		return LTGet("SYRIA_SHOP_MUST_PICK_FRIENDLY_ZONE")
	end
end)
bc.shopItems['zhimars'].groupZoneSelector = {
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj) return bc:isEligibleBlueZoneUpgradeTarget(zoneObj) end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_ZONE"),
}

bc:registerShopItem('zlogc',LTGet("SYRIA_SHOP_ITEM_LOGISTIC_CENTER"),ShopPrices.zlogc,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params)
	if params.zone then
		return bc:applyLogisticCenterUpgrade(params.zone)
	end
	return LTGet("SYRIA_SHOP_MUST_PICK_FRIENDLY_ZONE")
end)
bc.shopItems['zlogc'].groupZoneSelector = {
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj)
		return not zoneObj.LogisticCenter and not zoneObj.warehouseFacility and not isCarrierZoneName(zoneObj.zone)
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_AIRBASE_ZONES"),
}

bc:registerShopItem('zwhrepair', LTGet("WAREHOUSE_SHOP_REPAIR"), ShopPrices.zwhrepair, function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end, function(sender, params)
	return bc:applyWarehouseRepair(params.zone, 2, timer.getAbsTime())
end)
bc.shopItems['zwhrepair'].groupZoneSelector = {
	targetzoneside = 2,
	includeSuspended = true,
	sortPolicy = 'friendly_frontline',
	candidateBucket = 'blue_visible',
	refreshTags = { 'warehouse_targets' },
	extraPredicate = function(zoneObj)
		return zoneObj.warehouseFacility ~= nil and zoneObj.warehouseFacility.state == 'destroyed'
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_AIRBASE_ZONES"),
}

local warehouseMenu=nil
bc:registerShopItem('zsup3',LTGet("SYRIA_SHOP_ITEM_ADD_THREE_SUPPLIES"),ShopPrices.zsup3,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params)
	if params.zone then
		return bc:applyZoneSupplyStockAdd(params.zone, 3)
	end
	return LTGet("SYRIA_SHOP_MUST_PICK_FRIENDLY_ZONE")
end)
bc.shopItems['zsup3'].groupZoneSelector = {
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	candidateBucket = 'zone_supply_targets',
	extraPredicate = function(zoneObj) return bc:canAddZoneSupplyStock(zoneObj) end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_SUPPLY_ZONES"),
	refreshTags = { 'friendly_targets', 'warehouse_targets', 'zsup3' },
}

bc:registerShopItem('zwh50',LTGet("SYRIA_SHOP_ITEM_WAREHOUSE_50"),ShopPrices.zwh50,function(sender)
	if not WarehouseLogistics then
		return LTGet("WAREHOUSE_LOGISTICS_DISABLED")
	end
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params)
	if params.zone then
		return bc:applyWarehouseResupply(params.zone)
	end
	return LTGet("SYRIA_SHOP_MUST_PICK_FRIENDLY_ZONE")
end)
bc.shopItems['zwh50'].groupZoneSelector = {
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	candidatesBuilder = function()
		return bc:buildWarehouseResupplyCandidates()
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_AIRBASE_ZONES"),
}

bc.shopItems['smoke'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['smoke'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['flare'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['flare'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['illum'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['illum'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['dynamiccap'].groupZoneSelector.candidateBucket = 'blue_visible'
bc.shopItems['dynamiccap'].groupZoneSelector.includeSuspended = true
bc.shopItems['dynamiccap'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['dynamicarco'].groupZoneSelector.candidateBucket = 'blue_visible'
bc.shopItems['dynamicarco'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['dynamictexaco'].groupZoneSelector.candidateBucket = 'blue_visible'
bc.shopItems['dynamictexaco'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['dynamiccas'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['dynamiccas'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['dynamicdecoy'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['dynamicdecoy'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['dynamicsead'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['dynamicsead'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['dynamicbomb'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['dynamicbomb'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['strategicbomber'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['strategicbomber'].groupZoneSelector.refreshTags = { 'enemy_targets', 'friendly_targets' }
bc.shopItems['groundattack'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['groundattack'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['supplies2'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['supplies2'].groupZoneSelector.refreshTags = { 'friendly_targets' }
if bc.shopItems['supplies'] and bc.shopItems['supplies'].groupZoneSelector then
	bc.shopItems['supplies'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
	bc.shopItems['supplies'].groupZoneSelector.refreshTags = { 'friendly_targets' }
end
bc.shopItems['jtac'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['jtac'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['9lineam'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['9lineam'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['9linefm'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['9linefm'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['armor'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['armor'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['artillery'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['artillery'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['recon'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['recon'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['airdef'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['airdef'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['calav'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['calav'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['camgs'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['camgs'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['cadragoon'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['cadragoon'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['zinf'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['zinf'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['zsam'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['zsam'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['zhimars'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['zhimars'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['capture'].groupZoneSelector.candidateBucket = 'neutral_capture_targets'
bc.shopItems['capture'].groupZoneSelector.refreshTags = { 'neutral_capture_targets' }
bc.shopItems['advancecapture'].groupZoneSelector.candidateBucket = 'advance_capture_targets'
bc.shopItems['advancecapture'].groupZoneSelector.refreshTags = { 'advance_capture_targets' }
bc.shopItems['intel'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['intel'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['intel'].groupZoneSelector.refreshTagsByCoalition = {
	[1] = { 'friendly_targets' },
	[2] = { 'enemy_targets' },
}
bc.shopItems['zlogc'].groupZoneSelector.candidateBucket = 'blue_airbase_unsuspended'
bc.shopItems['zlogc'].groupZoneSelector.refreshTags = { 'warehouse_targets' }
bc.shopItems['zwh50'].groupZoneSelector.candidateBucket = 'warehouse_targets'
bc.shopItems['zwh50'].groupZoneSelector.refreshTags = { 'warehouse_targets' }

local armMenu=nil
bc:registerShopItem('zarm',LTGet("SYRIA_SHOP_ITEM_UPGRADE_ARMOR"),ShopPrices.zarm,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params)
	if params.zone and params.zone.side==2 then
		local max = 2 + (bc.globalExtraUnlock and 1 or 0)
		if params.zone.upgradesUsed >= max then
			if not bc.globalExtraUnlock then
				return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED_EXTRA")
			end
			return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED")
		end
		local slotID = Era == 'Vietnam' and 'Blue Armor Vietnam'
			or (Era == 'Coldwar' and 'Blue Armor Coldwar' or 'Blue Armor Modern')
		params.zone:addExtraSlot(slotID)
		bc:refreshZoneLabel(params.zone.zone)
		if bc.globalExtraUnlock or params.zone.upgradesUsed < max then
			trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SHOP_UPGRADE_ADDED", L10N:Get("SYRIA_SHOP_LABEL_ARMOR"), params.zone.zone, tostring(ShopPrices.zarm)),10)
		else
			trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SHOP_UPGRADE_ADDED_EXTRA_LINE", L10N:Get("SYRIA_SHOP_LABEL_ARMOR"), params.zone.zone, tostring(ShopPrices.zarm)),30)
		end
	else
		return LTGet("SYRIA_SHOP_MUST_PICK_FRIENDLY_ZONE")
	end
end)
bc.shopItems['zarm'].groupZoneSelector = {
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj) return bc:isEligibleBlueZoneUpgradeTarget(zoneObj) end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_ZONE"),
}
bc.shopItems['zarm'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['zarm'].groupZoneSelector.refreshTags = { 'friendly_targets' }

bc:registerShopItem('gslot',LTGet("SYRIA_SHOP_ITEM_EXTRA_SLOT"),ShopPrices.gslot,function(sender)
    if bc.globalExtraUnlock then
        return LTGet("SYRIA_SHOP_ALREADY_UNLOCKED")
    end
    bc.globalExtraUnlock = true
    trigger.action.outTextForCoalition(2,L10N:Get("SYRIA_SHOP_ALL_ZONES_SECOND_UPGRADE"),15)
	bc:removeShopItem(2, 'gslot')
	return nil
end)

Group.getByName('Blue SAM PATRIOT'):destroy()
local patMenu=nil
bc:registerShopItem('zpat', LTGet("SYRIA_SHOP_ITEM_UPGRADE_PATRIOT"), ShopPrices.zpat, samItem.action, samItem.altAction)
local patItem = bc.shopItems['zpat']
patItem.upgradeTemplate = 'Blue SAM PATRIOT'
patItem.upgradeLabel = 'PATRIOT'
patItem.groupZoneSelector = samItem.groupZoneSelector
bc.shopItems['zpat'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['zpat'].groupZoneSelector.refreshTags = { 'friendly_targets' }

Group.getByName('BlueGCI'):destroy()
bc:registerShopItem('zgci',LTGet("SYRIA_SHOP_ITEM_UPGRADE_GCI"),ShopPrices.zgci,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params)
	if params.zone and params.zone.side==2 and not params.zone.suspended then
		local max = 2 + (bc.globalExtraUnlock and 1 or 0)
		if params.zone.upgradesUsed >= max then
			if not bc.globalExtraUnlock then
				return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED_EXTRA")
			end
			return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED")
		end
		params.zone:addExtraSlot('BlueGCI')
		bc:refreshZoneLabel(params.zone.zone)
		bc:requestShopSelectorRefreshForCoalition(2, { 'zgci' })
		if bc.globalExtraUnlock or params.zone.upgradesUsed < max then
			trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SHOP_UPGRADE_ADDED", L10N:Get("SYRIA_SHOP_LABEL_GCI"), params.zone.zone, tostring(ShopPrices.zgci)),10)
		else
			trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SHOP_UPGRADE_ADDED_EXTRA", L10N:Get("SYRIA_SHOP_LABEL_GCI"), params.zone.zone, tostring(ShopPrices.zgci)),30)
		end
	else
		return LTGet("SYRIA_SHOP_MUST_PICK_FRIENDLY_ZONE")
	end
end)
bc.shopItems['zgci'].groupZoneSelector = {
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj) return bc:isEligibleBlueZoneUpgradeTarget(zoneObj) end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_ZONE"),
}
bc.shopItems['zgci'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['zgci'].groupZoneSelector.refreshTags = { 'friendly_targets' }

bc:registerShopItem('farphere',LTGet("SYRIA_SHOP_ITEM_DEPLOY_FARP"),ShopPrices.farphere,function(sender)
        return LTGet("SYRIA_SHOP_FARP_MARKER_HELP")
end,function(_, params)
        return bc:processMapFarpPurchase(params)
end)
------------------------------------------- End of Zone upgrades ----------------------------------------

ShopPrices = ShopPrices or {
	smoke         = 20,   -- Smoke markers
	flare         = 20,   -- Flare markers
	illum         = 100,  -- Illumination bomb
	dynamiccap    = 500,  -- Dynamic CAP
	dynamicarco   = 1000,  -- Dynamic Tanker (Drogue)
	dynamictexaco = 1000,  -- Dynamic Tanker (Boom)
	dynamiccas    = 1000, -- Dynamic CAS
	dynamicdecoy  = 300,  -- Dynamic Decoy
	dynamicsead   = 500,  -- Dynamic SEAD
	dynamicbomb   = 500,  -- Dynamic Bomb run
	strategicbomber = 1500, -- Strategic Bomber
	dynamicstatic = 500,  -- Dynamic building Strike
	cruisemsl     = 800,  -- Cruise Missile Strike
	supplies2     = 200,  -- Resupply friendly Zone
	supplies      = 1000, -- Fully Upgrade Friendly Zone
	jtac          = 500,  -- MQ-9 Reaper JTAC mission
	["9lineam"]   = 0,    -- Jtac 9line AM
	["9linefm"]   = 0,    -- Jtac 9line FM
	armor         = 100,  -- Deploy armor (for combined arms)
	artillery     = 100,  -- Deploy artillery (for combined arms)
	recon         = 50,   -- Deploy recon group (for combined arms)
	airdef        = 150,  -- Deploy air defence (for combined arms)
	capture       = 500,  -- Emergency capture zone
	advancecapture = 500, -- Advance capture pressured enemy zone
	intel         = 150,  -- Intel on enemy zone
	zinf          = 500,  -- Upgrade zone with infantry
	zhawk         = 2000, -- HAWK zone upgrade
	zavenger      = 1000, -- Avenger zone upgrade
	zroland       = 1000, -- Roland zone upgrade
	zgepard       = 750, -- Gepard zone upgrade
	zvulcan       = 500, -- Vulcan zone upgrade
	zcram         = 1500, -- C-RAM zone upgrade
	zsam          = 2000, -- Upgrade zone with NASAMS
	zhimars       = 2500, -- Upgrade zone with HIMARS
	zlogc         = 2000, -- Upgrade zone to logistic center
	zwhrepair     = 2000, -- Repair the destroyed warehouse building
	zsup3         = 750,  -- Add 3 supplies to a zone
	zwh50         = 500,  -- Resupply warehouse with 50
	zarm          = 1000, -- Upgrade zone with armor
	zpat          = 5000, -- Upgrade zone with Patriot
	gslot         = 3000, -- Unlock extra upgrade slot
	farphere      = 1000, -- Deploy FARP
}

ShopRankRequirements = ShopRankRequirements or {
	jtac           = 2,  -- MQ-9 Reaper JTAC mission
	dynamiccap     = 2,  -- Dynamic CAP
	dynamiccas     = 5,  -- Dynamic CAS
	dynamicbomb    = 4,  -- Dynamic Bomb run
	strategicbomber = 6, -- Strategic Bomber
	dynamicsead    = 4,  -- Dynamic SEAD
	dynamicdecoy   = 1,  -- Dynamic Decoy
	dynamicstatic  = 4,  -- Dynamic building Strike
	dynamicarco    = 3,  -- Dynamic Tanker (Drogue)
	dynamictexaco  = 3,  -- Dynamic Tanker (Boom)
	farphere       = 4,  -- Deploy FARP
	capture        = 1,  -- Emergency capture zone
	advancecapture = 1,  -- Advance capture pressured enemy zone
	smoke          = 1,  -- Smoke markers
	flare          = 1,  -- Flare markers
	illum          = 1,  -- Illumination bomb
	intel          = 5,  -- Intel on enemy zone
	supplies2      = 1,  -- Resupply friendly Zone
	supplies       = 6,  -- Fully Upgrade Friendly Zone
	zinf           = 5,  -- Upgrade zone with infantry
	zarm           = 7,  -- Upgrade zone with armor
	zhawk         = 6, -- HAWK zone upgrade
	zavenger      = 5, -- Avenger zone upgrade
	zroland       = 5, -- Roland zone upgrade
	zgepard       = 4, -- Gepard zone upgrade
	zvulcan       = 3, -- Vulcan zone upgrade
	zcram         = 6, -- C-RAM zone upgrade
	zsam          = 6,  -- Upgrade zone with NASAMS
	zhimars        = 8,  -- Upgrade zone with HIMARS
	zlogc          = 1,  -- Upgrade zone to logistic center
	zsup3          = 2,  -- Add 3 supplies to a zone
	zwh50          = 2,  -- Resupply warehouse with 50
	gslot          = 9,  -- Unlock extra upgrade slot
	zpat           = 8,  -- Upgrade zone with Patriot
	armor          = 3,  -- Deploy armor (for combined arms)
	artillery      = 3,  -- Deploy artillery (for combined arms)
	recon          = 3,  -- Deploy recon group (for combined arms)
	airdef         = 3,  -- Deploy air defence (for combined arms)
	["9lineam"]    = 1,  -- Jtac 9line AM
	["9linefm"]    = 1,  -- Jtac 9line FM
	cruisemsl      = 10, -- Cruise Missile Strike
}

-- first value below is how much in stock, the second number value is the ranking in the shop menu list, the third is the new ranking system.

bc:addShopItem(1, 'redzoneupgrade', -1, 1) -- red AI zone upgrade
bc:addShopItem(1, 'redmassattack', -1, 1) -- red AI mass airbase attack
bc:addShopItem(1, 'redwarehouse', -1, 3) -- red AI rear supply depot
bc:addShopItem(1, 'redwhrepair', -1, 4) -- red AI warehouse repair
if Era ~= 'Vietnam' then
bc:addShopItem(1, 'strategicbomberRed', -1, 2) -- red AI strategic bomber
end

ShopCategoryLabels = ShopCategoryLabels or {}
local ShopCats = ShopCategoryLabels

ShopCats.AIAttack = ShopCats.AIAttack or LTGet("SYRIA_SHOP_CAT_AI_ATTACK")
ShopCats.ZoneUpgrades = ShopCats.ZoneUpgrades or LTGet("SYRIA_SHOP_CAT_ZONE_UPGRADES")
ShopCats.JTACIntel = ShopCats.JTACIntel or LTGet("SYRIA_SHOP_CAT_JTAC_INTEL")
ShopCats.MarkingTools = ShopCats.MarkingTools or LTGet("SYRIA_SHOP_CAT_MARKING_TOOLS")
ShopCats.CombinedArms = ShopCats.CombinedArms or LTGet("SYRIA_SHOP_CAT_COMBINED_ARMS")
ShopCats.LogisticsStrategic = ShopCats.LogisticsStrategic or LTGet("SYRIA_SHOP_CAT_LOGISTICS")
ShopCats.OtherSupport = ShopCats.OtherSupport or LTGet("SYRIA_SHOP_CAT_OTHER_SUPPORT")

ShopCats.Order = ShopCats.Order or {
    ShopCats.AIAttack,
    ShopCats.ZoneUpgrades,
    ShopCats.JTACIntel,
    ShopCats.MarkingTools,
    ShopCats.CombinedArms,
    ShopCats.LogisticsStrategic,
    ShopCats.OtherSupport,
}

-- AI Attack
bc:addShopItem(2, 'dynamiccap', -1, 1, ShopRankRequirements.dynamiccap, ShopCats.AIAttack) -- CAP Flight
bc:addShopItem(2, 'dynamiccas', -1, 2, ShopRankRequirements.dynamiccas, ShopCats.AIAttack) -- CAS Flight
bc:addShopItem(2, 'dynamicbomb', -1, 3, ShopRankRequirements.dynamicbomb, ShopCats.AIAttack) -- Bomber Flight
if GlobalSettings.pvpEnabled ~= true then
	bc:addShopItem(2, 'dynamicrunway', -1, 3.1, ShopRankRequirements.dynamicrunway, ShopCats.AIAttack)
end
bc:addShopItem(2, 'dynamicsead', -1, 4, ShopRankRequirements.dynamicsead, ShopCats.AIAttack) -- SEAD Flight
if Era ~= 'Vietnam' or (AvailableShopItems and AvailableShopItems.dynamicdecoy) then
bc:addShopItem(2, 'dynamicdecoy', -1, 5, ShopRankRequirements.dynamicdecoy, ShopCats.AIAttack) -- TALD DECOY Flight
end
if UseStatics == true then
    bc:addShopItem(2, 'dynamicstatic', -1, 6, ShopRankRequirements.dynamicstatic, ShopCats.AIAttack) -- Static structure Flight
end
bc:addShopItem(2, 'cruisemsl', 12, 7, ShopRankRequirements.cruisemsl, ShopCats.AIAttack) -- Cruise missiles
bc:addShopItem(2, 'groundattack', -1, 8, ShopRankRequirements.groundattack, ShopCats.AIAttack) -- Ground attack convoy
bc:addShopItem(2, 'strategicbomber', -1, 9, ShopRankRequirements.strategicbomber, ShopCats.AIAttack) -- Strategic Bomber

-- Zone Upgrades
bc:addShopItem(2, 'zinf', -1, 1, ShopRankRequirements.zinf, ShopCats.ZoneUpgrades) -- add infantry to a zone
bc:addShopItem(2, 'zarm', -1, 2, ShopRankRequirements.zarm, ShopCats.ZoneUpgrades) -- add armour group to a zone
bc:addShopItem(2, 'zhawk', -1, 3, ShopRankRequirements.zhawk, ShopCats.ZoneUpgrades) -- HAWK system
if bc.shopItems['ziristpve'] then
	local selector = UTILS.DeepCopy(bc.shopItems['zsam'].groupZoneSelector)
	-- The PvE extra-slot refresh includes HAWK for every Blue zone upgrade.
	selector.refreshTags = { 'friendly_targets', 'zhawk' }
	bc.shopItems['ziristpve'].groupZoneSelector = selector
	bc:addShopItem(2, 'ziristpve', -1, 4.5, ShopRankRequirements.ziristpve, ShopCats.ZoneUpgrades)
end
if Era == 'Modern' or (AvailableShopItems and AvailableShopItems.zsam) then
	bc:addShopItem(2, 'zsam', -1, 4, ShopRankRequirements.zsam, ShopCats.ZoneUpgrades) -- NASAMS system
end
if Era == 'Modern' or (AvailableShopItems and AvailableShopItems.zcram) then
	bc:addShopItem(2, 'zcram', -1, 10, ShopRankRequirements.zcram, ShopCats.ZoneUpgrades) -- C-RAM
end
bc:addShopItem(2, 'zavenger', -1, 6, ShopRankRequirements.zavenger, ShopCats.ZoneUpgrades) -- Avenger
bc:addShopItem(2, 'zroland', -1, 7, ShopRankRequirements.zroland, ShopCats.ZoneUpgrades) -- Roland
bc:addShopItem(2, 'zgepard', -1, 8, ShopRankRequirements.zgepard, ShopCats.ZoneUpgrades) -- Gepard
bc:addShopItem(2, 'zvulcan', -1, 9, ShopRankRequirements.zvulcan, ShopCats.ZoneUpgrades) -- Vulcan
bc:addShopItem(2, 'gslot', 1, 14, ShopRankRequirements.gslot, ShopCats.ZoneUpgrades) -- add another slot for upgrade
if Era == 'Modern' or (AvailableShopItems and AvailableShopItems.zhimars) then
    bc:addShopItem(2, 'zhimars', -1, 11, ShopRankRequirements.zhimars, ShopCats.ZoneUpgrades) -- add HIMARS to a zone
end
if Era ~= 'Vietnam' or (AvailableShopItems and AvailableShopItems.zpat) then
    bc:addShopItem(2, 'zpat', -1, 5, ShopRankRequirements.zpat, ShopCats.ZoneUpgrades) -- Patriot system.
end
if Era ~= 'Vietnam' or (AvailableShopItems and AvailableShopItems.zgci) then
    bc:addShopItem(2, 'zgci', -1, 12, ShopRankRequirements.zgci, ShopCats.ZoneUpgrades) -- GCI station.
end

-- JTAC & Intel
bc:addShopItem(2, 'jtac', -1, 1, ShopRankRequirements.jtac, ShopCats.JTACIntel) -- Airborne JTAC mission
bc:addShopItem(2, 'smoke', -1, 2, ShopRankRequirements.smoke, ShopCats.JTACIntel) -- smoke on target
bc:addShopItem(2, 'flare', -1, 3, ShopRankRequirements.flare, ShopCats.JTACIntel) -- flare on target
bc:addShopItem(2, 'illum', -1, 4, ShopRankRequirements.illum, ShopCats.JTACIntel) -- illumination bomb
bc:addShopItem(2, 'intel', -1, 5, ShopRankRequirements.intel, ShopCats.JTACIntel) -- Intel
bc:addShopItem(2, '9lineam', -1, 6, ShopRankRequirements['9lineam'], ShopCats.JTACIntel) -- free jtac
bc:addShopItem(2, '9linefm', -1, 7, ShopRankRequirements['9linefm'], ShopCats.JTACIntel) -- free jtac

-- Combined Arms
bc:addShopItem(2, 'armor', -1, 1, ShopRankRequirements.armor, ShopCats.CombinedArms) -- combined arms
bc:addShopItem(2, 'artillery', -1, 2, ShopRankRequirements.artillery, ShopCats.CombinedArms) -- combined arms
bc:addShopItem(2, 'recon', -1, 3, ShopRankRequirements.recon, ShopCats.CombinedArms) -- combined arms
bc:addShopItem(2, 'airdef', -1, 4, ShopRankRequirements.airdef, ShopCats.CombinedArms) -- combined arms
if Era ~= 'Vietnam' or (AvailableShopItems and AvailableShopItems.calav) then
    bc:addShopItem(2, 'calav', -1, 5, ShopRankRequirements.calav, ShopCats.CombinedArms)
end
if Era == 'Modern' or (AvailableShopItems and AvailableShopItems.camgs) then
    bc:addShopItem(2, 'camgs', -1, 6, ShopRankRequirements.camgs, ShopCats.CombinedArms)
end
if Era == 'Modern' or (AvailableShopItems and AvailableShopItems.cadragoon) then
    bc:addShopItem(2, 'cadragoon', -1, 7, ShopRankRequirements.cadragoon, ShopCats.CombinedArms)
end

-- Logistics & Strategic
bc:addShopItem(2, 'capture', -1, 1, ShopRankRequirements.capture, ShopCats.LogisticsStrategic) -- emergency capture
bc:addShopItem(2, 'advancecapture', -1, 2, ShopRankRequirements.advancecapture, ShopCats.LogisticsStrategic) -- advance capture
bc:addShopItem(2, 'supplies2', -1, 3, ShopRankRequirements.supplies2, ShopCats.LogisticsStrategic) -- upgrade friendly zone
if AllowScriptedSupplies then
    bc:addShopItem(2, 'supplies', -1, 4, ShopRankRequirements.supplies, ShopCats.LogisticsStrategic) -- fully upgrade friendly zone
end
bc:addShopItem(2, 'zlogc', -1, 5, ShopRankRequirements.zlogc, ShopCats.LogisticsStrategic) -- upgrade zone to logistic center
bc:addShopItem(2, 'zwhrepair', -1, 5.5, ShopRankRequirements.zlogc, ShopCats.LogisticsStrategic) -- repair warehouse
bc:addShopItem(2, 'zsup3', -1, 6, ShopRankRequirements.zsup3, ShopCats.LogisticsStrategic) -- add 3 supplies to a zone
if WarehouseLogistics then
    bc:addShopItem(2, 'zwh50', -1, 7, ShopRankRequirements.zwh50, ShopCats.LogisticsStrategic) -- resupply warehouse with 50
end

-- Other Support
bc:addShopItem(2, 'dynamicarco', 1, 1, ShopRankRequirements.dynamicarco, ShopCats.OtherSupport) -- Navy tanker
bc:addShopItem(2, 'dynamictexaco', 1, 2, ShopRankRequirements.dynamictexaco, ShopCats.OtherSupport) -- Airforce tanker
bc:addShopItem(2, 'farphere', -1, 3, ShopRankRequirements.farphere, ShopCats.OtherSupport) -- deploy FARP
-----------------------------------------------

TerritoryOverlayOuterDrawPushMeters = 500000


lc = LogisticCommander:new({battleCommander = bc, supplyZones = supplyZones})
bc:initRunwayMissions()
bc:initCasMissions()
bc:initDeadMissions()
bc:initSeadMissions()
bc:initReconMissions()
bc.seadMissionRegularSlots = bc.seadMissionMaxSlots
bc.seadMissionDefenceReserveSlot = bc.seadMissionRegularSlots + 1
bc.seadMissionMaxSlots = bc.seadMissionDefenceReserveSlot
bc:resetSeadMissionSlot(bc.seadMissionDefenceReserveSlot)
lc:init()

bc:loadFromDisk() --will load and overwrite default zone levels, sides, funds and available shop items
-- Defense shop era availability also applies to restored shop entries.
if not bc.shopItems['ziristpve'] then bc:removeShopItem(2, 'ziristpve') end
if Era ~= 'Modern' then
	if not (AvailableShopItems and AvailableShopItems.zsam) then bc:removeShopItem(2, 'zsam') end
	if not (AvailableShopItems and AvailableShopItems.zcram) then bc:removeShopItem(2, 'zcram') end
end
if Era == 'Vietnam' then
	if not (AvailableShopItems and AvailableShopItems.zpat) then bc:removeShopItem(2, 'zpat') end
end

if not bc.saveLoaded then
    applyRandomRedUpgrades()
    applyRandomBlueUpgrades()
else
    applyRandomUpgradesForNewZonesOnly()
end


bc:init()
RewardContribution = RewardContribution or {infantry = 10, ground = 10, sam = 30, airplane = 50, ship = 200, helicopter=50, crate=100, rescue = 300, enemyPilotCapture = 200, ['Zone upgrade'] = 100, ['Zone capture'] = 200, ['Warehouse delivery'] = 150, structure = 100}
RewardContribution.ctldGround = RewardContribution.ctldGround or 10
RewardContribution.ctldAir = RewardContribution.ctldAir or 20
RewardContribution.enemyPilotCapture = RewardContribution.enemyPilotCapture or 200
bc:startRewardPlayerContribution(15,RewardContribution)
HercCargoDropSupply.init(bc)
buildTemplateCache()
bc:buildZoneDistanceCache()
buildSubZoneRoadCache()
bc:buildConnectionMap()
DynamicConvoy.InitTargetTails(15)
DynamicConvoy.InitRoadPathCacheFromCommanders(GroupCommanders)
PrecomputeLandingSpots()
BuildAirbaseParkingClusterCache()
Frontline.BuildFromZones(bc.indexedZones)
Frontline.ReindexZoneCalcs()
bc:buildCapSpawnBuckets()
if Era == 'Vietnam' then
    destroyGroupIfActive('CVN-72')
end
local HuntNumber = SplashDamage and math.random(8,15) or math.random(6,15)
local AirHuntNumber = math.random(4,8)
bc:initHunter(HuntNumber, AirHuntNumber)
startWarehousePersistence()
SCHEDULER:New(nil, function() bc:_buildHunterBaseList() end, {}, 1)

SCHEDULER:New(nil, function() spawnAwacs(1,nil,10) end, {}, 5)
SCHEDULER:New(nil, function() spawnAwacs(2,nil,10) end, {}, 6)

AWACS_CFG = {
    [1] = { alt=30000, speed=350, hdg=270, leg=15, sep=200 }, -- red
    [2] = { alt=30000, speed=350, hdg=270, leg=15, sep=60 }   -- blue
}

GlobalSettings.autoSuspendNmBlue = 100   		-- suspend blue zones deeper than this nm
GlobalSettings.autoSuspendNmRed = 140   		-- suspend red zones deeper than this nm
evc = EventCommander:new({ decissionFrequency=15*60, decissionVariance=10*60, skipChance = 15, strikeFrequency=5*60})
evc:init()
mc = MissionCommander:new({side = 2, battleCommander = bc, checkFrequency = 60})

DynamicHybridConfig = DynamicHybridConfig or {
	enabled = true,
	runOnce = true,
	enablePatrol = false,
	airMaxNm = 150,
	heloCasMaxNm = 40,
	minGroundAttackNm = 10,
	surfaceMaxNm = 40,
	minTargetNm = 10,
	filterDelaySec = 5,
	minCapAttackNm = 35,
	minSeadAttackNm = 40,
	minLongRangeSeadAttackNm = 60,
	minPlaneAttackNm = 25,
	minHeloAttackNm = 15,
	log = true,
}
bc:startDynamicHybridFiller(DynamicHybridConfig)

redDirector = Director:new({ battleCommander = bc, side = coalition.side.RED })
redDirector:init()
blueDirector = Director:new({ battleCommander = bc, side = coalition.side.BLUE })
blueDirector:init()

if RedReactiveConfig.enabled then
	bc:startRedReactiveCounterpressure(RedReactiveConfig)
end

zones.laplandiya:addCriticalObject('LaplandiyaAmmo1')
zones.laplandiya:addCriticalObject('LaplandiyaAmmo2')
zones.laplandiya:addCriticalObject('LaplandiyaTank1')
zones.laplandiya:addCriticalObject('LaplandiyaTank2')
zones.laplandiya:addCriticalObject('LaplandiyaRailwayStation')


zones.afrikandastorage:addCriticalObject('Afrikanda ammo depot 2')
zones.afrikandastorage:addCriticalObject('Afrikanda ammo depot 1')

zones.koashvastorage:addCriticalObject('KoashvaAmmo1')
zones.koashvastorage:addCriticalObject('KoashvaAmmo2')
zones.koashvastorage:addCriticalObject('KoashvaTank1')
zones.koashvastorage:addCriticalObject('KoashvaTank2')
zones.koashvastorage:addCriticalObject('KoashvaRailwayStation')

zones.kilpyavrstorage:addCriticalObject('Kilp yavr ammo depot 1')

zones.zelenoborskij:addCriticalObject('ZelenoborskijAmmo1')
zones.zelenoborskij:addCriticalObject('ZelenoborskijAmmo2')
zones.zelenoborskij:addCriticalObject('ZelenoborskijTank1')
zones.zelenoborskij:addCriticalObject('ZelenoborskijTank2')
zones.zelenoborskij:addCriticalObject('ZelenoborskijRailwayStation')


zones.pyaozerskystorage:addCriticalObject('Pyaozersky ammo depot 1')
zones.pyaozerskystorage:addCriticalObject('Pyaozersky ammo depot 2')
zones.pyaozerskystorage:addCriticalObject('Pyaozersky RailwayStation')


zones.lovozeroCCC:addCriticalObject('LovozeroCCCbunker')

------------------------------------------------ Bomber event ---------------------------------------------
mc:trackMission({
	title = LTGet("SYRIA_MISSION_INTERCEPT_BOMBERS_TITLE"),
	description = function(T)
		local desc = LT(T):Get("SYRIA_MISSION_INTERCEPT_BOMBERS_DESC")
		local st = StrategicBomber.GetState(1)
		if st and st.spawnZone and st.targetZone then
			desc = desc .. "\n\n" .. LT(T):Format("SYRIA_MISSION_INTERCEPT_BOMBERS_DESC_DETAIL", st.spawnZone, st.targetZone)
		end
		return desc
	end,
	messageStart = function(T)
		local msg = LT(T):Get("SYRIA_MISSION_INTERCEPT_BOMBERS_START")
		local st = StrategicBomber.GetState(1)
		if st and st.spawnZone and st.targetZone then
			msg = msg .. "\n\n" .. LT(T):Format("SYRIA_MISSION_INTERCEPT_BOMBERS_START_DETAIL", st.spawnZone, st.targetZone)
		end
		return msg
	end,
	messageEnd=function(T)
		StrategicBomber.Clear(1)
		return LT(T):Get("SYRIA_MISSION_INTERCEPT_BOMBERS_END")
	end,
	startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('bomb', 2)
	end,
	isActive = function()
		return StrategicBomber.IsMissionActive(1)
	end
})

-------------------------------------------- End of Bomber event ------------------------------------------

local airstrike_COOLDOWN = 1800
local enemyStrikeGroups = BuildEnabledTemplateList(
	ColdWarTechEra and {'evt-attackcw'} or {'evt-attack', 'evt-attackcw', 'evt-attack-option 2'},
	RedEnemyStrikePlaneEnabled
)
local modernStrikeGroups = #enemyStrikeGroups > 1 and RedEnemyStrikePlaneEnabled['evt-attackcw'] == true
	and BuildEnabledTemplateList({'evt-attack', 'evt-attack-option 2'}, RedEnemyStrikePlaneEnabled)
local attackGrp = enemyStrikeGroups[1] or 'evt-attack'
local airstrikeAltitudeFt = 20000
local airstrikePickOptions = {
	requireSeadTargets = true,
	minTargetSpawnNm = 80,
	preferredTargetSpawnNm = 100,
	minPlayerSpawnNm = 80,
	avoidPlayerCoalition = 'blue',
	allowSuspendedSpawn = true,
	preferNonSuspendedSpawn = true,
	randomCandidateLimit = 3,
	attackAltitudeFt = airstrikeAltitudeFt,
}

Group.getByName('evt-attack'):destroy()
Group.getByName('evt-attackcw'):destroy()
Group.getByName('evt-attack-option 2'):destroy()
local tacticalAirstrikeEvent = evc:addTacticalAirstrikeEvent(redDirector, mc, {
	pickOptions = airstrikePickOptions,
	groups = enemyStrikeGroups,
	cooldown = airstrike_COOLDOWN,
	currentGroupName = function() return attackGrp end,
	spawnGroup = function(spawnPoint, heading)
		local groups = enemyStrikeGroups
		if modernStrikeGroups and GlobalSettings.pvpEnabled ~= true then
			local target = redDirector.tacticalAirstrikeEvent.selection.targetZone
			local facts = target._seadThreatSnapshot
			if not facts or not facts.complete then
				bc:HasSeadTargets(target.zone, true, false, target)
				facts = bc._seadTargetsCache[target.zone]
			end
			if facts.threatFamilies.PATRIOT then groups = modernStrikeGroups end
		end
		attackGrp = groups[math.random(1, #groups)]
		local spawned = Respawn.SpawnAtPoint(attackGrp, spawnPoint, heading, 5, airstrikeAltitudeFt, nil, true)
		return spawned, attackGrp
	end,
	registerTarget = function(groupName)
		RegisterGroupTarget(groupName,250,L10N:Get("SYRIA_MISSION_INTERCEPT_AIRSTRIKE_TITLE"),'cas')
	end,
})

mc:trackMission({
	title = LTGet("SYRIA_MISSION_INTERCEPT_AIRSTRIKE_TITLE"),
	idleAttackEvent = tacticalAirstrikeEvent,
	description = function(T)
		local desc = LT(T):Get("PG_MISSION_INTERCEPT_AIRSTRIKE_WEST_SE_DESC")
		local director = Director:getForSide(coalition.side.RED)
		if Group.getByName(attackGrp)
			and director.tacticalAirstrikeLastSpawnZone
			and director.tacticalAirstrikeLastTarget
		then
			desc = desc .. "\n\n" .. LT(T):Format(
				"PG_MISSION_INTERCEPT_AIRSTRIKE_DETAIL",
				director.tacticalAirstrikeLastSpawnZone,
				director.tacticalAirstrikeLastTarget
			)
		end
		return desc
	end,
	messageStart = function(T)
		local msg = LT(T):Get("SYRIA_MISSION_INTERCEPT_AIRSTRIKE_START")
		local director = Director:getForSide(coalition.side.RED)
		if Group.getByName(attackGrp)
			and director.tacticalAirstrikeLastSpawnZone
			and director.tacticalAirstrikeLastTarget
		then
			msg = msg .. "\n\n" .. LT(T):Format(
				"PG_MISSION_INTERCEPT_AIRSTRIKE_DETAIL",
				director.tacticalAirstrikeLastSpawnZone,
				director.tacticalAirstrikeLastTarget
			)
		end
		return msg
	end,
	messageEnd = function(T)
		Director:getForSide(coalition.side.RED):onTacticalAirstrikeEnded(airstrike_COOLDOWN)
		return LT(T):Get("SYRIA_MISSION_INTERCEPT_AIRSTRIKE_END")
	end,
	startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            -- trigger.action.outSoundForCoalition(2, "ding.ogg")
            trigger.action.outSoundForCoalition(2, "Enemy airstrike detected intercept them before they reach their target..ogg")
        end
    end,
    endAction = function()
        if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('cas', 2)
    end,
    isActive = function()
		if not ActiveMission['cas'] then return false end
		local gr = Group.getByName(attackGrp)
		if gr then return true end
		ActiveMission['cas'] = nil
		return false
    end
})
local CargoIntercept_COOLDOWN = 3600
local lastCargoIntercept_COOLDOWN  = -CargoIntercept_COOLDOWN
Group.getByName('evt-cargointercept1'):destroy()
Group.getByName('evt-cargointercept2'):destroy()
Group.getByName('evt-cargointercept3'):destroy()
evc:addEvent({
	id='cargointercept',
	StrikeMission = true,
	action = function()
		local planes
		local olenya = bc.indexedZones['Olenya']
		local ivalo = bc.indexedZones['Ivalo']
		local kuusamo = bc.indexedZones['Kuusamo']
		if olenya.side == 1 and (not olenya.suspended or olenya._idleSuspended) then
		  planes = {'evt-cargointercept1'}
		elseif ivalo.side == 1 and (not ivalo.suspended or ivalo._idleSuspended) then
		  planes = {'evt-cargointercept2'}
		elseif kuusamo.side == 1 and (not kuusamo.suspended or kuusamo._idleSuspended) then
		  planes = {'evt-cargointercept3'}
		else
			return
		end
        RespawnGroup(planes[1])
        local g = Group.getByName(planes[1])
        if g then
        local u = g:getUnit(1)
        if u then RegisterUnitTarget(u:getName(),250,L10N:Get("SYRIA_MISSION_INTERCEPT_CARGO_TITLE"),'cargointercept') end
        end
	end,
	canExecute = function()
        if ActiveMission['cargointercept'] then return false end
        if timer.getTime() - lastCargoIntercept_COOLDOWN < CargoIntercept_COOLDOWN then return false end
		if math.random(1,100) < 70 then return false end
        if CustomFlags['DynCampaign'] then return false end
        local olenya = bc:getZoneByName('Olenya')
        local ivalo = bc:getZoneByName('Ivalo')
        local kuusamo = bc:getZoneByName('Kuusamo')
		if olenya.side == 2 and ivalo.side == 2 and
		kuusamo.side == 2 and not (kuusamo.suspended and not kuusamo._idleSuspended
        and olenya.suspended and not olenya._idleSuspended and ivalo.suspended and not ivalo._idleSuspended)
        then return false end
		if Group.getByName('evt-cargointercept1') then return false end
		if Group.getByName('evt-cargointercept2') then return false end
		if Group.getByName('evt-cargointercept3') then return false end
		return true
	end
})
mc:trackMission({
    title = LTGet("SYRIA_MISSION_INTERCEPT_CARGO_TITLE"),
    description = function(T)
		if Group.getByName('evt-cargointercept1') then
			return LT(T):Get("KOLA_MISSION_INTERCEPT_CARGO_DESC_OLENYA")
		elseif Group.getByName('evt-cargointercept2') then
			return LT(T):Get("KOLA_MISSION_INTERCEPT_CARGO_DESC_IVALO")
		elseif Group.getByName('evt-cargointercept3') then
			return LT(T):Get("KOLA_MISSION_INTERCEPT_CARGO_DESC_KUUSAMO")
		else
			return LT(T):Get("PG_MISSION_INTERCEPT_CARGO_INACTIVE")
		end
	end,
    messageStart = LTGet("SYRIA_MISSION_INTERCEPT_CARGO_START"),
    messageEnd =function(T) lastCargoIntercept_COOLDOWN=timer.getTime() return LT(T):Get("SYRIA_MISSION_INTERCEPT_CARGO_END") end,
    startAction = function() 
        if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
    end,
    isActive = function()
        if not ActiveMission['cargointercept'] then return false end
        if Group.getByName('evt-cargointercept1') then return true end
        if Group.getByName('evt-cargointercept2') then return true end
        if Group.getByName('evt-cargointercept3') then return true end
        ActiveMission['cargointercept'] = nil
        return false
    end
})

Group.getByName('Zapolyarnyy-Scuds'):destroy()
local zapolyarnyyScudEvent = {
	id='scuds2',
	StrikeMission = true,
	action = function(event)
        RespawnGroup('Zapolyarnyy-Scuds')
		RegisterGroupTarget('Zapolyarnyy-Scuds',100,L10N:Get("KOLA_TARGET_DESTROY_SCUDS"),'scuds2')
		timer.scheduleFunction(function(param, time)
			local launcher = Group.getByName('Zapolyarnyy-Scuds')
			if launcher then
				local tgts = {
					'Banak',
					'Ivalo',
					'Kirkenes',
					'Buolbmat',
					'Karasjok'
				}
				
				local validtgts = {}
				for _,v in ipairs(tgts) do
					local zone = bc:getZoneByName(v)
					if zone.side == 2 and (not zone.suspended or zone._idleSuspended) then
						table.insert(validtgts, zone)
					end
				end
				
				if #validtgts == 0 then return time+(10*60) end
				
				local die = math.random(1,#validtgts)
				local choice = validtgts[die]
				local nativeLauncher = launcher
				local owner = {side=1, idleAttackIsActive=function()
					return nativeLauncher:isExist() and nativeLauncher:getSize() > 0
				end}
				mc:launchIdleAttack(event, owner, choice, function()
					if not nativeLauncher:isExist() or nativeLauncher:getSize() == 0 then return false end
					if bc:_fireAtResolvedZone(choice, nativeLauncher, false, 8) then return false end
					choice._idleAttackHold = true
				trigger.action.outTextForCoalition(2, L10N:Format("KOLA_EVENT_SCUDS_ZAPOLYARNYY_LAUNCHING", choice.zone), 15)
					return true
				end, {nativeLauncher:getUnit(1):getPoint(), choice._cz.point})
			end
		end, {}, timer.getTime()+(20*60))
	end,
	canExecute = function(event)
		if event._idleAttackPendingLaunch then return false end
        if ActiveMission['scuds2'] then return false end
		local gr = Group.getByName('Zapolyarnyy-Scuds')
		if gr then return false end
        if CustomFlags['DynCampaign'] then return false end
		if math.random(100) > 20 then return false end
		local zapolyarnyy = bc:getZoneByName('Zapolyarnyy')
		if zapolyarnyy.side ~= 1 or (zapolyarnyy.suspended and not zapolyarnyy._idleSuspended) then return false end
		
		local triggers = {'Banak', 'Ivalo', 'Kirkenes', 'Karasjok', 'Buolbmat'}
		for _,v in ipairs(triggers) do
			local zone = bc:getZoneByName(v)
			if zone.side == 2 and (not zone.suspended or zone._idleSuspended) then
				return true
			end
		end
		
		return false
	end
}
evc:addEvent(zapolyarnyyScudEvent)
mc:trackMission({
	idleAttackEvent = zapolyarnyyScudEvent,
	title = LTGet("KOLA_MISSION_SCUDS_ZAPOLYARNYY_TITLE"),
	description = LTGet("KOLA_MISSION_SCUDS_ZAPOLYARNYY_DESC"),
	messageStart = LTGet("KOLA_MISSION_SCUDS_ZAPOLYARNYY_START"),
	messageEnd = LTGet("KOLA_MISSION_SCUDS_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelGroupTargetMission('scuds2', 2)
    end,
	isActive = function()
        if not ActiveMission['scuds2'] then return false end
		if Group.getByName('Zapolyarnyy-Scuds') then return true end
        ActiveMission['scuds2'] = nil
		return false
	end
})
Group.getByName('Kittila-Scuds'):destroy()
local kittilaScudEvent = {
	id='scuds1',
	StrikeMission = true,
	action = function(event)

    RespawnGroup('Kittila-Scuds')  
		RegisterGroupTarget('Kittila-Scuds',100,L10N:Get("KOLA_TARGET_DESTROY_SCUDS"),'scuds1')
		timer.scheduleFunction(function(param, time)
			local launcher = Group.getByName('Kittila-Scuds')
			if launcher then
				local tgts = {
					'Kiruna',
					'Gallivare',
					'Jokkmokk',
					'Vidsel',
					'Kalixfors',
                    'Kallax',   
                    'KemiTornio'
				}
				
				local validtgts = {}
				for _,v in ipairs(tgts) do
					local zone = bc:getZoneByName(v)
					if zone.side == 2 and (not zone.suspended or zone._idleSuspended) then
						table.insert(validtgts, zone)
					end
				end
				
				if #validtgts == 0 then return time+(10*60) end
				
				local die = math.random(1,#validtgts)
				local choice = validtgts[die]
				local nativeLauncher = launcher
				local owner = {side=1, idleAttackIsActive=function()
					return nativeLauncher:isExist() and nativeLauncher:getSize() > 0
				end}
				mc:launchIdleAttack(event, owner, choice, function()
					if not nativeLauncher:isExist() or nativeLauncher:getSize() == 0 then return false end
					if bc:_fireAtResolvedZone(choice, nativeLauncher, false, 8) then return false end
					choice._idleAttackHold = true
				trigger.action.outTextForCoalition(2, L10N:Format("KOLA_EVENT_SCUDS_KITTILA_LAUNCHING", choice.zone), 15)
					return true
				end, {nativeLauncher:getUnit(1):getPoint(), choice._cz.point})
			end
		end, {}, timer.getTime()+(20*60))
	end,
	canExecute = function(event)
		if event._idleAttackPendingLaunch then return false end
        if ActiveMission['scuds1'] then return false end
		local gr = Group.getByName('Kittila-Scuds')
		if gr then return false end
        if CustomFlags['DynCampaign'] then return false end
		if math.random(100) > 20 then return false end
		local kittila = bc:getZoneByName('Kittila')
		if kittila.side ~= 1 or (kittila.suspended and not kittila._idleSuspended) then return false end
		
		local triggers = {'Kiruna', 'Kalixfors', 'Gallivare', 'Kallax', 'KemiTornio'}
		for _,v in ipairs(triggers) do
			local zone = bc:getZoneByName(v)
			if zone.side == 2 and (not zone.suspended or zone._idleSuspended) then
				return true
			end
		end
		
		return false
	end
}
evc:addEvent(kittilaScudEvent)
mc:trackMission({
	idleAttackEvent = kittilaScudEvent,
	title = LTGet("KOLA_MISSION_SCUDS_KITTILA_TITLE"),
	description = LTGet("KOLA_MISSION_SCUDS_KITTILA_DESC"),
	messageStart = LTGet("KOLA_MISSION_SCUDS_KITTILA_START"),
	messageEnd = LTGet("KOLA_MISSION_SCUDS_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelGroupTargetMission('scuds1', 2)
    end,
	isActive = function()
        if not ActiveMission['scuds1'] then return false end
		if Group.getByName('Kittila-Scuds') then return true end
        ActiveMission['scuds1'] = nil
		return false
	end
})

attackTarget1 = nil
attackTarget2 = nil
attackTarget3 = nil
attackTarget3Started = nil
resupplyTarget1 = nil
resupplyTarget2 = nil
attackCombinedStart1 = nil
attackCombinedStart2 = nil
attackSuppressStart2 = nil
resupplyCombinedStart1 = nil
resupplyCombinedStart2 = nil
resupplySuppressStart2 = nil







mc:trackMission({
	title = function(T)
		local wp = WaypointList[resupplyTarget1] or ""
		return LT(T):Format("SYRIA_DYNAMIC_RESUPPLY_TITLE", resupplyTarget1, wp)
	end,
	description = function(T)
		return LT(T):Format("SYRIA_DYNAMIC_RESUPPLY_DESC", resupplyTarget1)
	end,
	messageStart = nil,
	messageEnd = function()
		return L10N:Format("SYRIA_DYNAMIC_RESUPPLY_END", resupplyTarget1)
	end,
	startAction = function()
		local MissionType = "Resupply"
		bc:addMissionTag(resupplyTarget1, MissionType)
		bc:refreshZoneLabel(resupplyTarget1)
		local wp = WaypointList[resupplyTarget1] or ""
		if resupplyCombinedStart1 == resupplyTarget1 and resupplyCombinedStart2 == resupplyTarget2 and resupplyTarget2 then
			local wp2 = WaypointList[resupplyTarget2] or ""
			trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_DYNAMIC_RESUPPLY_START_TWO", resupplyTarget1, wp, resupplyTarget2, wp2), 30)
			resupplySuppressStart2 = resupplyTarget2
			resupplyCombinedStart1 = nil
			resupplyCombinedStart2 = nil
		else
			trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_DYNAMIC_RESUPPLY_START_ONE", resupplyTarget1, wp), 30)
		end
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		local MissionType = "Resupply"
		bc:removeMissionTag(resupplyTarget1, MissionType)
		bc:refreshZoneLabel(resupplyTarget1)
		resupplyTarget1 = nil
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
	end,
	isActive = function(mission)
		if not resupplyTarget1 then return false end
		local targetzn = bc:getZoneByName(resupplyTarget1)
		local active = targetzn and bc:_playerSupplyTargetNeedsSupply(targetzn, {})
		if not active and not mission.isRunning then
			resupplyTarget1 = nil
			resupplyCombinedStart1 = nil
		end
		return active
	end
})

mc:trackMission({
	title = function(T)
		local wp = WaypointList[resupplyTarget2] or ""
		return LT(T):Format("SYRIA_DYNAMIC_RESUPPLY_TITLE", resupplyTarget2, wp)
	end,
	description = function(T)
		return LT(T):Format("SYRIA_DYNAMIC_RESUPPLY_DESC", resupplyTarget2)
	end,
	messageStart = nil,
	messageEnd = function()
		return L10N:Format("SYRIA_DYNAMIC_RESUPPLY_END", resupplyTarget2)
	end,
	startAction = function()
		local MissionType = "Resupply"
		bc:addMissionTag(resupplyTarget2, MissionType)
		bc:refreshZoneLabel(resupplyTarget2)
		resupplyCombinedStart1 = nil
		resupplyCombinedStart2 = nil
		if resupplySuppressStart2 == resupplyTarget2 then
			resupplySuppressStart2 = nil
		else
			local wp = WaypointList[resupplyTarget2] or ""
			trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_DYNAMIC_RESUPPLY_START_ONE", resupplyTarget2, wp), 30)
			if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
				trigger.action.outSoundForCoalition(2, "ding.ogg")
			end
		end
	end,
	endAction = function()
		local MissionType = "Resupply"
		bc:removeMissionTag(resupplyTarget2, MissionType)
		bc:refreshZoneLabel(resupplyTarget2)
		resupplyTarget2 = nil
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
	end,
	isActive = function(mission)
		if not resupplyTarget2 then return false end
		local targetzn = bc:getZoneByName(resupplyTarget2)
		local active = targetzn and bc:_playerSupplyTargetNeedsSupply(targetzn, {})
		if not active and not mission.isRunning then
			if resupplySuppressStart2 == resupplyTarget2 then resupplySuppressStart2 = nil end
			resupplyTarget2 = nil
			resupplyCombinedStart2 = nil
		end
		return active
	end
})

mc:trackMission({
	title = function(T)
		local wp = WaypointList[attackTarget1] or ""
		return LT(T):Format("SYRIA_DYNAMIC_ATTACK_TITLE", attackTarget1, wp)
	end,
	description = function(T)
		return LT(T):Format("SYRIA_DYNAMIC_ATTACK_DESC", attackTarget1)
	end,
	messageStart = nil,
	messageEnd = function()
		return L10N:Format("SYRIA_DYNAMIC_ATTACK_END", attackTarget1)
	end,
	startAction = function()
		bc:addMissionTag(attackTarget1, "Attack")
		bc:refreshZoneLabel(attackTarget1)
		local wp = WaypointList[attackTarget1] or ""
		if attackCombinedStart1 == attackTarget1 and attackCombinedStart2 == attackTarget2 and attackTarget2 then
			local wp2 = WaypointList[attackTarget2] or ""
			trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_DYNAMIC_ATTACK_START_TWO", attackTarget1, wp, attackTarget2, wp2), 30)
			attackSuppressStart2 = attackTarget2
			attackCombinedStart1 = nil
			attackCombinedStart2 = nil
		else
			trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_DYNAMIC_ATTACK_START_ONE", attackTarget1, wp), 30)
		end
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cas.ogg")
		end
	end,
	endAction = function()
		bc:removeMissionTag(attackTarget1, "Attack")
		bc:refreshZoneLabel(attackTarget1)
		attackTarget1 = nil
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
	end,
	isActive = function(mission)
		if not attackTarget1 then return false end
		local targetzn = bc:getZoneByName(attackTarget1)
		local active = targetzn and targetzn.zone and targetzn.side == 1 and not targetzn.suspended or false
		if not active and not mission.isRunning then
			if attackCombinedStart1 == attackTarget1 then
				attackCombinedStart1 = nil
				attackCombinedStart2 = nil
			end
			attackTarget1 = nil
		end
		return active
	end
})

mc:trackMission({
	title = function(T)
		local wp = WaypointList[attackTarget2] or ""
		return LT(T):Format("SYRIA_DYNAMIC_ATTACK_TITLE", attackTarget2, wp)
	end,
	description = function(T)
		return LT(T):Format("SYRIA_DYNAMIC_ATTACK_DESC", attackTarget2)
	end,
	messageStart = nil,
	messageEnd = function()
		return L10N:Format("SYRIA_DYNAMIC_ATTACK_END", attackTarget2)
	end,
	startAction = function()
		bc:addMissionTag(attackTarget2, "Attack")
		bc:refreshZoneLabel(attackTarget2)
		attackCombinedStart1 = nil
		attackCombinedStart2 = nil
		if attackSuppressStart2 == attackTarget2 then
			attackSuppressStart2 = nil
		else
			local wp = WaypointList[attackTarget2] or ""
			trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_DYNAMIC_ATTACK_START_ONE", attackTarget2, wp), 30)
			if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
				trigger.action.outSoundForCoalition(2, "cas.ogg")
			end
		end
	end,
	endAction = function()
		bc:removeMissionTag(attackTarget2, "Attack")
		bc:refreshZoneLabel(attackTarget2)
		attackTarget2 = nil
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
	end,
	isActive = function(mission)
		if not attackTarget2 then return false end
		local targetzn = bc:getZoneByName(attackTarget2)
		local active = targetzn and targetzn.zone and targetzn.side == 1 and not targetzn.suspended or false
		if not active and not mission.isRunning then
			if attackCombinedStart2 == attackTarget2 then
				attackCombinedStart1 = nil
				attackCombinedStart2 = nil
			end
			if attackSuppressStart2 == attackTarget2 then attackSuppressStart2 = nil end
			attackTarget2 = nil
		end
		return active
	end
})
mc:trackMission({
	title = function(T)
		local wp = WaypointList[attackTarget3] or ""
		return LT(T):Format("SYRIA_DYNAMIC_ATTACK_TITLE", attackTarget3, wp)
	end,
	description = function(T)
		return LT(T):Format("SYRIA_DYNAMIC_ATTACK_DESC", attackTarget3)
	end,
	messageStart = nil,
	messageEnd = function() return L10N:Format("SYRIA_DYNAMIC_ATTACK_END", attackTarget3Started or attackTarget3) end,
	startAction = function()
		attackTarget3Started = attackTarget3
		bc:addMissionTag(attackTarget3, "Attack")
		bc:refreshZoneLabel(attackTarget3)
		local wp = WaypointList[attackTarget3] or ""
		trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_DYNAMIC_ATTACK_START_ONE", attackTarget3, wp), 30)
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cas.ogg")
		end
	end,
	endAction = function()
		local endedTarget = attackTarget3Started or attackTarget3
		bc:removeMissionTag(endedTarget, "Attack")
		bc:refreshZoneLabel(endedTarget)
		attackTarget3Started = nil
		attackTarget3 = nil
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
	end,
	isActive = function(mission)
		if not attackTarget3 then return false end
		local targetzn = bc:getZoneByName(attackTarget3)
		local active = targetzn and targetzn.zone and targetzn.side == 1 and not targetzn.suspended or false
		if not active and not mission.isRunning then
			attackTarget3Started = nil
			attackTarget3 = nil
		end
		return active
	end
})
captureTarget = nil
mc:trackMission({
    title = function(T)
        local wp = WaypointList[captureTarget] or ""
        return LT(T):Format("SYRIA_DYNAMIC_CAPTURE_TITLE", captureTarget, wp)
    end,
    description = function(T)
        return LT(T):Format("SYRIA_DYNAMIC_CAPTURE_DESC", captureTarget) end,
    messageStart = function()
        local wp = WaypointList[captureTarget] or ""
        return L10N:Format("SYRIA_DYNAMIC_CAPTURE_START", captureTarget, wp)
    end,
    messageEnd = function()
        local targetzn = captureTarget and bc:getZoneByName(captureTarget) or nil
        if targetzn and (targetzn.pendingCapture or targetzn._pendingCaptureRestore) then
            return nil
        end
        return L10N:Format("SYRIA_DYNAMIC_CAPTURE_END", captureTarget) end,
    startAction = function()
        local MissionType = "Capture"
        bc:addMissionTag(captureTarget, MissionType)
        bc:refreshZoneLabel(captureTarget)
        if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
        local MissionType = "Capture"
        local targetzn = captureTarget and bc:getZoneByName(captureTarget) or nil
        local capturePending = targetzn and (targetzn.pendingCapture ~= nil or targetzn._pendingCaptureRestore ~= nil)
        bc:removeMissionTag(captureTarget, MissionType)
        bc:refreshZoneLabel(captureTarget)
        captureTarget = nil
        if not missionCompleted and not capturePending then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
    end,
    isActive = function(mission)
        if not captureTarget then return false end
        local targetzn = bc:getZoneByName(captureTarget)
        local active = targetzn.side == 0 and targetzn.active
            and not targetzn.pendingCapture and not targetzn._pendingCaptureRestore
        if not active and not mission.isRunning then captureTarget = nil end
        return active
    end
})
---------------------------------- GeneralsHouse -----------------------------------------------
-- klar
local sceneryList = {
  ["KandalakshaAluminium"] = {SCENERY:FindByZoneName("KandalakshaAluminium")},
  ["RussiansHideOut"] = {SCENERY:FindByZoneName("RussiansHideOut")},
  ["GeneralsHouse"] = {SCENERY:FindByZoneName("GeneralsHouse")},
  ["Loukhi_Storage"] = {SCENERY:FindByZoneName("Loukhi_Storage")},
  ["Kandalaksha_car_bridge1"] = {SCENERY:FindByZoneName("Kandalaksha_car_bridge1")}, -- not used
  ["Kandalaksha_car_bridge2"] = {SCENERY:FindByZoneName("Kandalaksha_car_bridge2")}, -- not used
  ["Kandalaksha_rw_bridge_2line"] = {SCENERY:FindByZoneName("Kandalaksha_rw_bridge_2line")}, -- not used
 
}

timer.scheduleFunction(function()
do
  local missing = {}
  for name, arr in pairs(sceneryList) do
    local sc = arr and arr[1]
    if not sc then
      sc = SCENERY:FindByZoneName(name)
      if sc then
        sceneryList[name][1] = sc
      else
        missing[#missing + 1] = name
      end
    end
  end
  for _, name in ipairs(missing) do
    trigger.action.outText(L10N:Format("KOLA_SETUP_OBJECT_MISSING", name), 30)
  end
end
end, {}, timer.getTime() + 1)

evc:addEvent({
	id='RussiansHideOut',
	StrikeMission = true,
	action = function()
	ActiveMission['RussiansHideOut'] = true
	local tgt = SCENERY:FindByZoneName('RussiansHideOut')
	if not tgt then
		trigger.action.outText(L10N:Format("KOLA_SETUP_OBJECT_MISSING", "RussiansHideOut"),30)
		return
	end
		RegisterScoreTarget('RussiansHideOut',tgt,500,L10N:Get("KOLA_TARGET_RUSSIAN_HIDEOUT"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("KOLA_MARK_RUSSIAN_HIDEOUT"),p,2,false,false)
			MissionMarks['RussiansHideOut'] = missionMarkId
		end
	end,
	canExecute = function()
		if CustomFlags['DynCampaign'] then return false end
		if ActiveMission['RussiansHideOut'] then return false end
        if CustomFlags["RussiansHideOut"] then return false end
        local jokkmokk = bc:getZoneByName('Jokkmokk')
        if jokkmokk.side ~= 1 or (jokkmokk.suspended and not jokkmokk._idleSuspended) then return false end
		return true
	end
})
mc:trackMission({
	title = LTGet("KOLA_MISSION_RUSSIAN_HIDEOUT_TITLE"),
	description = LTGet("KOLA_MISSION_RUSSIAN_HIDEOUT_DESC"),
	messageStart = LTGet("KOLA_MISSION_RUSSIAN_HIDEOUT_START"),
	messageEnd = LTGet("KOLA_MISSION_RUSSIAN_HIDEOUT_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
	if CustomFlags["RussiansHideOut"] then return false end
    if ActiveMission['RussiansHideOut'] then return true end
	  return false
	end,
})

evc:addEvent({
	id='GeneralsHouse',
	StrikeMission = true,
	action = function()
	ActiveMission['GeneralsHouse'] = true
	local tgt = SCENERY:FindByZoneName('GeneralsHouse')
	if not tgt then
		trigger.action.outText(L10N:Format("KOLA_SETUP_OBJECT_MISSING", "GeneralsHouse"),30)
		return
	end
		RegisterScoreTarget('GeneralsHouse',tgt,500,L10N:Get("KOLA_TARGET_HIGH_VALUE"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("KOLA_MARK_HIGH_VALUE"),p,2,false,false)
			MissionMarks['GeneralsHouse'] = missionMarkId
		end
	end,
	canExecute = function()
		if CustomFlags['DynCampaign'] then return false end
		if ActiveMission['GeneralsHouse'] then return false end
        if CustomFlags["GeneralsHouse"] then return false end
        local kovdor = bc:getZoneByName('Kovdor')
        if kovdor.side ~= 1 or (kovdor.suspended and not kovdor._idleSuspended) then return false end
        if bc:getZoneByName('Ivalo').side ~= 2 or bc:getZoneByName('Kittila').side ~= 2 then return false end
		return true
	end
})
mc:trackMission({
	title = LTGet("KOLA_MISSION_HIGH_VALUE_TITLE"),
	description = LTGet("KOLA_MISSION_HIGH_VALUE_DESC"),
	messageStart = LTGet("KOLA_MISSION_HIGH_VALUE_START"),
	messageEnd = LTGet("KOLA_MISSION_HIGH_VALUE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
	if CustomFlags["GeneralsHouse"] then return false end
    if ActiveMission['GeneralsHouse'] then return true end
	  return false
	end,
})
---------------------------------- END GeneralsHouse -----------------------------------------------

---------------------------------- Loukhi Storage -----------------------------------------------
evc:addEvent({
	id = 'Loukhi_Storage',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['Loukhi_Storage'][1] or SCENERY:FindByZoneName('Loukhi_Storage')
		if not tgt then
			trigger.action.outText(L10N:Format("KOLA_SETUP_OBJECT_MISSING", "Loukhi_Storage"), 30)
			return
		end
		RegisterScoreTarget('Loukhi_Storage', tgt, 500, L10N:Get("KOLA_TARGET_LOUKHI_STORAGE"), true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId, L10N:Get("KOLA_MARK_LOUKHI_STORAGE"), p, 2, false, false)
			MissionMarks['Loukhi_Storage'] = missionMarkId
		end
	end,
	canExecute = function()
		if ActiveMission['Loukhi_Storage'] then return false end
		if CustomFlags['Loukhi_Storage'] then return false end
		local z = bc:getZoneByName('HiddenLoukhi')
		if z.side ~= 1 or z.suspended then return false end
		return (bc:_minEnemyDistanceNm(z) or math.huge) <= 120
	end
})

mc:trackMission({
	title = LTGet("KOLA_MISSION_LOUKHI_STORAGE_TITLE"),
	description = LTGet("KOLA_MISSION_LOUKHI_STORAGE_DESC"),
	messageStart = LTGet("KOLA_MISSION_LOUKHI_STORAGE_START"),
	messageEnd = LTGet("KOLA_MISSION_LOUKHI_STORAGE_END"),
	startAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
		bc:cancelScoreTargetMission('Loukhi_Storage')
	end,
	isActive = function()
		if CustomFlags['Loukhi_Storage'] then return false end
		if ActiveMission['Loukhi_Storage'] then return true end
		return false
	end
})
---------------------------------- END Loukhi Storage -----------------------------------------------

---------------------------------- Kandalaksha Aluminium -----------------------------------------------
evc:addEvent({
	id = 'KandalakshaAluminium',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['KandalakshaAluminium'][1] or SCENERY:FindByZoneName('KandalakshaAluminium')
		if not tgt then
			trigger.action.outText(L10N:Format("KOLA_SETUP_OBJECT_MISSING", "KandalakshaAluminium"), 30)
			return
		end
		RegisterScoreTarget('KandalakshaAluminium', tgt, 500, L10N:Get("KOLA_TARGET_KANDALAKSHA_ALUMINIUM"), true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId, L10N:Get("KOLA_MARK_KANDALAKSHA_ALUMINIUM"), p, 2, false, false)
			MissionMarks['KandalakshaAluminium'] = missionMarkId
		end
	end,
	canExecute = function()
		if ActiveMission['KandalakshaAluminium'] then return false end
		if CustomFlags['KandalakshaAluminium'] then return false end
		local triggerZones = {'Alakourtti', 'Kuusamo', 'Kittila'}
		for _, zoneName in ipairs(triggerZones) do
			if bc:getZoneByName(zoneName).side == 2 then return true end
		end
		return false
	end
})

mc:trackMission({
	title = LTGet("KOLA_MISSION_KANDALAKSHA_ALUMINIUM_TITLE"),
	description = LTGet("KOLA_MISSION_KANDALAKSHA_ALUMINIUM_DESC"),
	messageStart = LTGet("KOLA_MISSION_KANDALAKSHA_ALUMINIUM_START"),
	messageEnd = LTGet("KOLA_MISSION_KANDALAKSHA_ALUMINIUM_END"),
	startAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
		bc:cancelScoreTargetMission('KandalakshaAluminium')
	end,
	isActive = function()
		if CustomFlags['KandalakshaAluminium'] then return false end
		if ActiveMission['KandalakshaAluminium'] then return true end
		return false
	end
})
---------------------------------- END Kandalaksha Aluminium -----------------------------------------------

---------------------------------- Beloye More Pumping Station -----------------------------------------------
Group.getByName('BeloyeMorePumpingStationBoy'):destroy()
evc:addEvent({
	id = 'BeloyeMorePumpingStation',
	StrikeMission = true,
	action = function()
		RespawnGroup('BeloyeMorePumpingStationBoy')
		RegisterGroupTarget('BeloyeMorePumpingStationBoy', 500, L10N:Get("KOLA_TARGET_BELOYE_MORE_PUMPING_STATION"), 'BeloyeMorePumpingStation', true)
	end,
	canExecute = function()
		if ActiveMission['BeloyeMorePumpingStation'] then return false end
		if CustomFlags['BeloyeMorePumpingStation'] then return false end
		if Group.getByName('BeloyeMorePumpingStationBoy') then return false end
		local triggerZones = {'Alakourtti', 'Kuusamo', 'Kittila'}
		for _, zoneName in ipairs(triggerZones) do
			if bc:getZoneByName(zoneName).side == 2 then return true end
		end
		return false
	end
})

mc:trackMission({
	title = LTGet("KOLA_MISSION_BELOYE_MORE_PUMPING_STATION_TITLE"),
	description = LTGet("KOLA_MISSION_BELOYE_MORE_PUMPING_STATION_DESC"),
	messageStart = LTGet("KOLA_MISSION_BELOYE_MORE_PUMPING_STATION_START"),
	messageEnd = LTGet("KOLA_MISSION_BELOYE_MORE_PUMPING_STATION_END"),
	startAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
		bc:cancelGroupTargetMission('BeloyeMorePumpingStation')
	end,
	isActive = function()
		if CustomFlags['BeloyeMorePumpingStation'] then return false end
		if not ActiveMission['BeloyeMorePumpingStation'] then return false end
		if Group.getByName('BeloyeMorePumpingStationBoy') then return true end
		ActiveMission['BeloyeMorePumpingStation'] = nil
		return false
	end
})
---------------------------------- END Beloye More Pumping Station -----------------------------------------------

---------------------------------- Beloye More Bridge -----------------------------------------------
Group.getByName('Bridgeboy'):destroy()
evc:addEvent({
	id = 'Bridgeboy',
	StrikeMission = true,
	action = function()
		RespawnGroup('Bridgeboy')
		RegisterGroupTarget('Bridgeboy', 500, L10N:Get("KOLA_TARGET_BELOYE_MORE_BRIDGE"), 'Bridgeboy', true)
	end,
	canExecute = function()
		if ActiveMission['Bridgeboy'] then return false end
		if CustomFlags['Bridgeboy'] then return false end
		if Group.getByName('Bridgeboy') then return false end
		local triggerZones = {'Alakourtti', 'Kuusamo', 'Kittila'}
		for _, zoneName in ipairs(triggerZones) do
			if bc:getZoneByName(zoneName).side == 2 then return true end
		end
		return false
	end
})

mc:trackMission({
	title = LTGet("KOLA_MISSION_BELOYE_MORE_BRIDGE_TITLE"),
	description = LTGet("KOLA_MISSION_BELOYE_MORE_BRIDGE_DESC"),
	messageStart = LTGet("KOLA_MISSION_BELOYE_MORE_BRIDGE_START"),
	messageEnd = LTGet("KOLA_MISSION_BELOYE_MORE_BRIDGE_END"),
	startAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
		bc:cancelGroupTargetMission('Bridgeboy')
	end,
	isActive = function()
		if CustomFlags['Bridgeboy'] then return false end
		if not ActiveMission['Bridgeboy'] then return false end
		if Group.getByName('Bridgeboy') then return true end
		ActiveMission['Bridgeboy'] = nil
		return false
	end
})
---------------------------------- END Beloye More Bridge -----------------------------------------------

-- klar
-- PapasSon Strike Target 0
Group.getByName('PapasSon'):destroy()
Group.getByName('Red SAM SA-3 Fixed PapasSon'):destroy()
evc:addEvent({
	id='PapasSon',
	StrikeMission = true,
	action = function()
        RespawnGroup('PapasSon')
		RegisterGroupTarget('PapasSon',500,L10N:Get("KOLA_TARGET_RIGHT_HAND_MAN"),'PapasSon',true)
	end,
	canExecute = function()
        if ActiveMission['PapasSon'] then return false end
        if CustomFlags['DynCampaign'] then return false end
		local banak = bc:getZoneByName('Banak')
		local karasjok = bc:getZoneByName('Karasjok')
		if banak.side ~= 2 or karasjok.side ~= 2 then return false end
        if (banak.suspended and not banak._idleSuspended) or (karasjok.suspended and not karasjok._idleSuspended) then return false end
		if CustomFlags["PapasSon"] then return false end
		if Group.getByName('PapasSon') then return false end
		return true
	end
})

mc:trackMission({
	title = LTGet("KOLA_MISSION_RIGHT_HAND_MAN_TITLE"),
description = LTGet("KOLA_MISSION_RIGHT_HAND_MAN_DESC"),

	messageStart = LTGet("KOLA_MISSION_RIGHT_HAND_MAN_START"),
	messageEnd = LTGet("KOLA_MISSION_RIGHT_HAND_MAN_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelGroupTargetMission('PapasSon')
        if isRedTemplateEnabled("SA-3") then
            RespawnGroup('Red SAM SA-3 Fixed PapasSon')
        end
	end,
	isActive = function()
		if CustomFlags["PapasSon"] then return false end
		if Group.getByName('PapasSon') then return true end
		return false
	end
})
------------------------end of PapasSon mission----------------------------------
----------------------- laplandiya statics mission --------------------------------
evc:addEvent({
	id = 'laplandiyaStorage',
	StrikeMission = true,
		action = function()
		local z = zones.laplandiya
		if not z then return end
		RegisterStaticGroup('laplandiyaStorage', z, 1250, L10N:Get("KOLA_TARGET_LAPLANDIYA_STORAGE"), 'laplandiyaStorage', true)
		ActiveMission['laplandiyaStorage'] = true
	end,
	canExecute = function()
		if ActiveMission['laplandiyaStorage'] then return false end
		if CustomFlags['laplandiyaStorage'] then return false end
		local laplandiya = bc:getZoneByName('LaplandiyaStorage')
		if laplandiya.side ~= 1 or (laplandiya.suspended and not laplandiya._idleSuspended) then return false end
        local Ivalo = bc:getZoneByName('Ivalo')
        local Kittila = bc:getZoneByName('Kittila')
        if (Ivalo.side == 2 and (not Ivalo.suspended or Ivalo._idleSuspended)) or (Kittila.side == 2 and (not Kittila.suspended or Kittila._idleSuspended)) then return true end
        return false
	end,
})

mc:trackMission({
	title = LTGet("KOLA_MISSION_LAPLANDIYA_STORAGE_TITLE"),
	description = LTGet("KOLA_MISSION_LAPLANDIYA_STORAGE_DESC"),
	messageStart = LTGet("KOLA_MISSION_LAPLANDIYA_STORAGE_START"),
	messageEnd = LTGet("KOLA_MISSION_LAPLANDIYA_STORAGE_END"),
	startAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
	end,
	isActive = function()
		if CustomFlags['laplandiyaStorage'] then return false end
		if ActiveMission['laplandiyaStorage'] then return true end
		return false
	end
})
------------------------ end of laplandiya statics mission ------------------------

------------------------ zelenoborskij statics mission ------------------------

evc:addEvent({
	id = 'ZelenoborskijStorage',
	StrikeMission = true,
		action = function()
		local z = zones.zelenoborskij
		if not z then return end
		RegisterStaticGroup('ZelenoborskijStorage', z, 1250, L10N:Get("KOLA_TARGET_ZELENOBORSKIJ_STORAGE"), 'ZelenoborskijStorage', true)
		ActiveMission['ZelenoborskijStorage'] = true
	end,
	canExecute = function()
		if ActiveMission['ZelenoborskijStorage'] then return false end
		if CustomFlags['ZelenoborskijStorage'] then return false end
		local zelenoborskij = bc:getZoneByName('ZelenoborskijStorage')
		if zelenoborskij.side ~= 1 or (zelenoborskij.suspended and not zelenoborskij._idleSuspended) then return false end
        local Alakourtti = bc:getZoneByName('Alakourtti')
        local Kuusamo = bc:getZoneByName('Kuusamo')
        if (Alakourtti.side == 2 and (not Alakourtti.suspended or Alakourtti._idleSuspended)) or (Kuusamo.side == 2 and (not Kuusamo.suspended or Kuusamo._idleSuspended)) then return true end
        return false
	end,
})

mc:trackMission({
	title = LTGet("KOLA_MISSION_ZELENOBORSKIJ_STORAGE_TITLE"),
	description = LTGet("KOLA_MISSION_ZELENOBORSKIJ_STORAGE_DESC"),
	messageStart = LTGet("KOLA_MISSION_ZELENOBORSKIJ_STORAGE_START"),
	messageEnd = LTGet("KOLA_MISSION_ZELENOBORSKIJ_STORAGE_END"),
	startAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
	end,
	isActive = function()
		if CustomFlags['ZelenoborskijStorage'] then return false end
		if ActiveMission['ZelenoborskijStorage'] then return true end
		return false
	end
})
------------------------ end of zelenoborskij statics mission ------------------------
------------------------ Pyaozersky statics mission ------------------------
--PyaozerskyStorage
evc:addEvent({
	id = 'PyaozerskyStorage',
	StrikeMission = true,
		action = function()
		local z = zones.pyaozerskystorage
		if not z then return end
		RegisterStaticGroup('PyaozerskyStorage', z, 1000, L10N:Get("KOLA_TARGET_PYAOZERSKY_STORAGE"), 'PyaozerskyStorage', true)
		ActiveMission['PyaozerskyStorage'] = true
	end,
	canExecute = function()
		if ActiveMission['PyaozerskyStorage'] then return false end
		if CustomFlags['PyaozerskyStorage'] then return false end
		local pyaozersky = bc:getZoneByName('PyaozerskyStorage')
		if pyaozersky.side ~= 1 or (pyaozersky.suspended and not pyaozersky._idleSuspended) then return false end
        local Alakourtti = bc:getZoneByName('Alakourtti')
        local Kuusamo = bc:getZoneByName('Kuusamo')
        if (Alakourtti.side == 2 and (not Alakourtti.suspended or Alakourtti._idleSuspended)) or (Kuusamo.side == 2 and (not Kuusamo.suspended or Kuusamo._idleSuspended)) then return true end
        return false
	end,
})

mc:trackMission({
	title = LTGet("KOLA_MISSION_PYAOZERSKY_STORAGE_TITLE"),
	description = LTGet("KOLA_MISSION_PYAOZERSKY_STORAGE_DESC"),
	messageStart = LTGet("KOLA_MISSION_PYAOZERSKY_STORAGE_START"),
	messageEnd = LTGet("KOLA_MISSION_PYAOZERSKY_STORAGE_END"),
	startAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
	end,
	isActive = function()
		if CustomFlags['PyaozerskyStorage'] then return false end
		if ActiveMission['PyaozerskyStorage'] then return true end
		return false
	end
})
------------------------ end of PyaozerskyStorage mission ------------------------

------------------------ Koashva statics mission ------------------------
evc:addEvent({
	id = 'KoashvaStorage',
	StrikeMission = true,
	action = function()
		local z = zones.koashvastorage
		if not z then return end
		RegisterStaticGroup('KoashvaStorage', z, 1250, L10N:Get("KOLA_TARGET_KOASHVA_STORAGE"), 'KoashvaStorage', true)
		ActiveMission['KoashvaStorage'] = true
	end,
	canExecute = function()
		if ActiveMission['KoashvaStorage'] then return false end
		if CustomFlags['KoashvaStorage'] then return false end
		if zones.koashvastorage.suspended and not zones.koashvastorage._idleSuspended then return false end
		return true
	end,
})

mc:trackMission({
	title = LTGet("KOLA_MISSION_KOASHVA_STORAGE_TITLE"),
	description = LTGet("KOLA_MISSION_KOASHVA_STORAGE_DESC"),
	messageStart = LTGet("KOLA_MISSION_KOASHVA_STORAGE_START"),
	messageEnd = LTGet("KOLA_MISSION_KOASHVA_STORAGE_END"),
	startAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
	end,
	isActive = function()
		if CustomFlags['KoashvaStorage'] then return false end
		if ActiveMission['KoashvaStorage'] then return true end
		return false
	end
})
------------------------ end of KoashvaStorage mission ------------------------

------------------------ Kilp Yavr statics mission ------------------------
evc:addEvent({
	id = 'KilpYavrStorage',
	StrikeMission = true,
	action = function()
		local z = zones.kilpyavrstorage
		if not z then return end
		RegisterStaticGroup('KilpYavrStorage', z, 500, L10N:Get("KOLA_TARGET_KILP_YAVR_STORAGE"), 'KilpYavrStorage', true)
		ActiveMission['KilpYavrStorage'] = true
	end,
	canExecute = function()
		if ActiveMission['KilpYavrStorage'] then return false end
		if CustomFlags['KilpYavrStorage'] then return false end
		if zones.kilpyavrstorage.suspended and not zones.kilpyavrstorage._idleSuspended then return false end
		return true
	end,
})

mc:trackMission({
	title = LTGet("KOLA_MISSION_KILP_YAVR_STORAGE_TITLE"),
	description = LTGet("KOLA_MISSION_KILP_YAVR_STORAGE_DESC"),
	messageStart = LTGet("KOLA_MISSION_KILP_YAVR_STORAGE_START"),
	messageEnd = LTGet("KOLA_MISSION_KILP_YAVR_STORAGE_END"),
	startAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
	end,
	isActive = function()
		if CustomFlags['KilpYavrStorage'] then return false end
		if ActiveMission['KilpYavrStorage'] then return true end
		return false
	end
})
------------------------ end of KilpYavrStorage mission ------------------------

------------------------ Afrikanda statics mission ------------------------
evc:addEvent({
	id = 'AfrikandaStorage',
	StrikeMission = true,
	action = function()
		local z = zones.afrikandastorage
		if not z then return end
		RegisterStaticGroup('AfrikandaStorage', z, 1000, L10N:Get("KOLA_TARGET_AFRIKANDA_STORAGE"), 'AfrikandaStorage', true)
	end,
	canExecute = function()
		if ActiveMission['AfrikandaStorage'] then return false end
		if CustomFlags['AfrikandaStorage'] then return false end
		local z = bc:getZoneByName('AfrikandaStorage')
		if z.side ~= 1 or (z.suspended and not z._idleSuspended) then return false end
		return (bc:_minEnemyDistanceNm(z) or math.huge) <= 120
	end,
})

mc:trackMission({
	title = LTGet("KOLA_MISSION_AFRIKANDA_STORAGE_TITLE"),
	description = LTGet("KOLA_MISSION_AFRIKANDA_STORAGE_DESC"),
	messageStart = LTGet("KOLA_MISSION_AFRIKANDA_STORAGE_START"),
	messageEnd = LTGet("KOLA_MISSION_AFRIKANDA_STORAGE_END"),
	startAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
		bc:cancelGroupTargetMission('AfrikandaStorage')
	end,
	isActive = function()
		if CustomFlags['AfrikandaStorage'] then return false end
		if ActiveMission['AfrikandaStorage'] then return true end
		return false
	end
})
------------------------ end of Afrikanda statics mission ------------------------

------------------------ lovozeroCCC statics mission ------------------------

evc:addEvent({
	id = 'lovozeroCCCBunker',
	StrikeMission = true,
		action = function()
		local z = zones.lovozeroCCC
		if not z then return end
		RegisterStaticGroup('lovozeroCCCBunker', z, 1000, L10N:Get("KOLA_TARGET_LOVOZERO_CCC"), 'lovozeroCCCBunker', true)
		ActiveMission['lovozeroCCCBunker'] = true
	end,
	canExecute = function()
		if ActiveMission['lovozeroCCCBunker'] then return false end
		if CustomFlags['lovozeroCCCBunker'] then return false end
		local lovozero = bc:getZoneByName('LovozeroCCC')
		if lovozero.side ~= 1 or (lovozero.suspended and not lovozero._idleSuspended) then return false end
        local Olenya = bc:getZoneByName('Olenya')
        if (Olenya.side == 2 and (not Olenya.suspended or Olenya._idleSuspended)) then return true end
        return false
	end,
})

mc:trackMission({
	title = LTGet("KOLA_MISSION_LOVOZERO_CCC_TITLE"),
	description = LTGet("KOLA_MISSION_LOVOZERO_CCC_DESC"),
	messageStart = LTGet("KOLA_MISSION_LOVOZERO_CCC_START"),
	messageEnd = LTGet("KOLA_MISSION_LOVOZERO_CCC_END"),
	startAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
	end,
	isActive = function()
		if CustomFlags['lovozeroCCCBunker'] then return false end
		if ActiveMission['lovozeroCCCBunker'] then return true end
		return false
	end
})
------------------------ end of lovozeroCCC statics mission ------------------------






---------------------------------------------------------------------
--                          CAP MISSION                            --

capMissionTarget = nil
capKillsByPlayer = {}
capTargetPlanes = 0
capWinner = nil
capMissionCooldownUntil = 0

mc:trackMission({
    title = function(T) return LT(T):Get("MISSION_CAP_TITLE") end,
    description = function(T)
        if not next(capKillsByPlayer) then
            return LT(T):Format("MISSION_CAP_DESCRIPTION_EMPTY", capTargetPlanes)
        else
            local scoreboard = LT(T):Get("MISSION_CAP_SCOREBOARD_HEADER")
            for playerName, kills in pairs(capKillsByPlayer) do
                scoreboard = scoreboard .. string.format("%s: %d\n", playerName, kills)
            end
            return LT(T):Format("MISSION_CAP_DESCRIPTION_WITH_SCORE", capTargetPlanes, scoreboard)
        end
    end,
    messageStart = function()
        return L10N:Format("MISSION_CAP_START", capTargetPlanes) end,
    messageEnd = function() return L10N:Get("MISSION_CAP_END") end,
    startAction = function()
        if not missionCompleted then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
	endAction = function()
        if capWinner then
            local reward = capTargetPlanes * 100
            local pname  = capWinner
            local jp = bc:awardJointMissionReward(pname, 2, reward, 'CAP mission')
            if jp then
                trigger.action.outTextForCoalition(2,L10N:Format("MISSION_CAP_COMPLETED_JOINT", pname, jp, reward),20)
            else
                trigger.action.outTextForCoalition(2,L10N:Format("MISSION_CAP_COMPLETED_SOLO", pname, reward),20)
            end
            capMissionCooldownUntil = timer.getTime() + 900
        end
        capMissionTarget = nil
        capKillsByPlayer = {}
        capWinner        = nil
        capTargetPlanes  = 0
        if not missionCompleted then
            trigger.action.outSoundForCoalition(2,"cancel.ogg")
        end
	end,
    isActive = function()
        if not capMissionTarget then return false end
        return true
    end
})



--                    End of CAP MISSION                           --
---------------------------------------------------------------------

---------------------------------------------------------------------
--                          CAS MISSION                            --
function RegisterDirectorCasMission(slotIndex)
	mc:trackMission({
		title = function(T)
			local slot = bc.casMissions.slots[slotIndex]
			return LT(T):Format("MISSION_CAS_TITLE", slot.targetZone)
		end,
		description = function(T)
			T = LT(T)
			local slot = bc.casMissions.slots[slotIndex]
			if not next(slot.killsByPlayer) then
				return T:Format("MISSION_CAS_DESCRIPTION_EMPTY", slot.targetZone, slot.totalKills, slot.targetKills)
			else
				local scoreboard = T:Get("MISSION_CAP_SCOREBOARD_HEADER")
				for playerName, kills in pairs(slot.killsByPlayer) do
					scoreboard = scoreboard..string.format('%s: %d\n', playerName, kills)
				end
				return T:Format("MISSION_CAS_DESCRIPTION_WITH_SCORE", slot.targetZone, slot.totalKills, slot.targetKills, scoreboard)
			end
		end,
		messageStart = function(T)
			local slot = bc.casMissions.slots[slotIndex]
			return LT(T):Format("MISSION_CAS_START", slot.targetZone, slot.targetKills)
		end,
		messageEnd = function() return L10N:Get("MISSION_CAS_END") end,
		startAction = function()
			local slot = bc.casMissions.slots[slotIndex]
			slot.started = true
			if not slot.completed and not missionCompleted then trigger.action.outSoundForCoalition(2,'ding.ogg') end
		end,
		endAction = function()
			local slot = bc.casMissions.slots[slotIndex]
			if slot.completed then
				local participantNames, rewards = bc:buildCasMissionRewards(slotIndex)
				for _, playerName in ipairs(participantNames) do
					local reward = rewards[playerName]
					bc:addContribution(playerName, 2, reward, {playerName})
					bc:addTempStat(playerName,'CAS mission',1)
					bc:scheduleRewardClaimIfLanded(playerName)
				end
				if #participantNames == 0 then
				elseif #participantNames == 1 then
					local playerName = participantNames[1]
					trigger.action.outTextForCoalition(2,L10N:Format("MISSION_CAS_COMPLETED_SOLO", playerName, rewards[playerName]),20)
				else
					local rewardLines = {}
					for _, playerName in ipairs(participantNames) do
						rewardLines[#rewardLines + 1] = L10N:Format("MISSION_CAS_REWARD_LINE", playerName, rewards[playerName])
					end
					trigger.action.outTextForCoalition(2,L10N:Format("MISSION_CAS_COMPLETED_GROUP", table.concat(rewardLines, '\n')),20)
				end
				slot.cooldownUntil = timer.getTime()+900
			end
			bc:resetCasMissionSlot(slotIndex)
			if not missionCompleted then trigger.action.outSoundForCoalition(2,'cancel.ogg') end
		end,
		isActive = function()
			local slot = bc.casMissions.slots[slotIndex]
			if slot.completed and not slot.started then return true end
			if not slot.active then return false end
			if not slot.started then
				local targetZone = bc:getZoneByName(slot.targetZone)
				if targetZone.side ~= 1 or not targetZone.active or targetZone.suspended then
					bc:resetCasMissionSlot(slotIndex)
					return false
				end
				return true
			end
			return bc:isCasMissionSlotContinuing(slotIndex)
		end
	})
end

for slotIndex = 1, bc.casMissionMaxSlots do
	RegisterDirectorCasMission(slotIndex)
end
--                    End of CAS MISSION                           --
---------------------------------------------------------------------

---------------------------------------------------------------------
--                     		ESCORT MISSION                         --

function generateEscortMission(zoneName, groupName, groupID, group, mission)
    local mission = mission or missions[zoneName]
    if not mission then return false end

    missionGroupIDs[zoneName] = missionGroupIDs[zoneName] or {}
    missionGroupIDs[zoneName][groupID] = {
        groupID = groupID,
        groupName = groupName,
        group = group
    }
	if not mission._escortTargetCaptureCleanupRegistered then
		mission._escortTargetCaptureCleanupRegistered = true
		bc:getZoneByName(mission.TargetZone):registerTrigger('captured', function(_, targetZone)
			if targetZone.side ~= 2 or IsGroupActive(mission.missionGroup) then return end
			if missionGroupIDs[mission.zone] then
				for _, data in pairs(missionGroupIDs[mission.zone]) do
					removeMissionMenuForAll(mission.zone, data.groupID)
					if trackedGroups[data.groupName] then
						trackedGroups[data.groupName] = nil
					end
				end
				missionGroupIDs[mission.zone] = nil
			end
			mc.missionFlags[mission.zone] = nil
		end, mission.missionGroup .. 'targetcaptured')
	end
	if IsGroupActive(mission.missionGroup) then
		trigger.action.outSoundForGroup(groupID, "ding.ogg")
		trigger.action.outTextForGroup(groupID, L10N:FormatForGroup(groupID, "SYRIA_ESCORT_ACTIVE_PENDING", mission.zone, mission.TargetZone), 30)
        return
    end
	if mc.missionFlags[zoneName] then
			trigger.action.outSoundForGroup(groupID, "ding.ogg")
			trigger.action.outTextForGroup(groupID, L10N:FormatForGroup(groupID, "MISSION_ESCORT_SPECIAL_AVAILABLE", mission.zone, mission.TargetZone), 30)
		return 
	end

    mc:trackMission({
        MainTitle = function(T) return LT(T):Get("MISSION_ESCORT_TITLE") end,
        title = function(T) return LT(T):Get("MISSION_ESCORT_TITLE") end,
		titleBefore = function(self)
			self.notified = true
			trigger.action.outSoundForGroup(groupID, "ding.ogg")
			trigger.action.outTextForGroup(groupID, L10N:FormatForGroup(groupID, "MISSION_ESCORT_SPECIAL_AVAILABLE", mission.zone, mission.TargetZone), 30)
		 end,
        description = function(T) return LT(T):Format("MISSION_ESCORT_DESCRIPTION", mission.TargetZone) end,
        isEscortMission = true,
        accept = false,
        missionGroup = mission.missionGroup,
        zoneName = zoneName,
        messageStart = function() return L10N:Format("MISSION_ESCORT_START", mission.TargetZone) end,
		missionFail = function(self)
		if not IsGroupActive(mission.missionGroup) then
			self.accept = false
			mc.missionFlags[zoneName] = nil
			if missionGroupIDs[zoneName] and next(missionGroupIDs[zoneName]) then
				for _, data in pairs(missionGroupIDs[zoneName]) do
					local groupID = data.groupID
					local groupName = data.groupName
					local group = data.group
					trigger.action.outSoundForGroup(groupID, "cancel.ogg")
					trigger.action.outTextForGroup(groupID, L10N:GetForGroup(groupID, "SYRIA_ESCORT_FAILED_RETRY"), 30)
					removeMissionMenuForAll(mission.zone, groupID)
					if trackedGroups[groupName] then
						trackedGroups[groupName] = nil
						--handleMission(zoneName, groupName, groupID, group)
					end
				end
			else
				trigger.action.outSoundForCoalition(2, "cancel.ogg")
				trigger.action.outTextForCoalition(2, L10N:Get("SYRIA_ESCORT_FAILED"), 30)
				removeMissionMenuForAll(mission.zone, nil, true)
				destroyGroupIfActive(mission.missionGroup)
			end
			return true
		end
		return false
		end,
		startOver = function(self)
			timer.scheduleFunction(function()
		if missionGroupIDs[zoneName] then
			for _, data in pairs(missionGroupIDs[zoneName]) do
				local groupID = data.groupID
				local groupName = data.groupName
				local group = data.group
				handleMission(zoneName, groupName, groupID, group)
				return nil
			end
		end	
			end, nil, timer.getTime() + 10)
		end,
        startAction = function() return IsGroupActive(mission.missionGroup) end,
		endAction = function()
			local targetZone = bc:getZoneByName(mission.TargetZone)
			if targetZone.side == 2 and targetZone.active then
				local reward   = 1000
				local playlist = {}
				if missionGroupIDs[zoneName] then
					for _, data in pairs(missionGroupIDs[zoneName]) do
						local grp = data.group
						if grp and grp:isExist() then
							for _, u in pairs(grp:getUnits()) do
								local pl = u:getPlayerName()
								if pl and pl ~= "" then
									playlist[pl] = true
								end
							end
						end
					end
				end
				local cnt   = 0
				local names = {}
				for pl in pairs(playlist) do
					cnt = cnt + 1
					names[#names + 1] = pl
				end
				local share = cnt > 0 and math.floor(reward / cnt) or reward
				if cnt > 0 then
					for pl in pairs(playlist) do
						if bc.playerContributions[2][pl] ~= nil then
							bc:addContribution(pl, 2, share)
							bc:addTempStat(pl,'Escort Mission',1)
						end
					end
				else
					bc:addFunds(2, reward)
				end
				if missionGroupIDs[zoneName] then
					for _, data in pairs(missionGroupIDs[zoneName]) do
						local groupID = data.groupID
						local groupName = data.groupName
						local grp     = data.group
						if grp and grp:isExist() then
							removeMissionMenuForAll(mission.zone, groupID)
						end
						if trackedGroups[groupName] then
							trackedGroups[groupName] = nil
						end
						destroyGroupIfActive(mission.missionGroup)
						timer.scheduleFunction(function()
							handleMission(mission.TargetZone, groupName, groupID, grp)
						end, nil, timer.getTime() + 30)
					end
				else
					removeMissionMenuForAll(mission.zone, nil, true)
					destroyGroupIfActive(mission.missionGroup)
				end
				mc.missionFlags[zoneName] = nil
				local msg
				if cnt > 1 then
					msg = L10N:Format("SYRIA_ESCORT_COMPLETED_MULTI", table.concat(names, ", "), share)
				elseif cnt == 1 then
					msg = L10N:Format("SYRIA_ESCORT_COMPLETED_SOLO", names[1], reward)
				else
					msg = L10N:Format("SYRIA_ESCORT_COMPLETED_NONE", reward)
				end
				trigger.action.outSoundForCoalition(2, "ding.ogg")
				trigger.action.outTextForCoalition(2, msg, 20)
				return true
			end
			return false
		end,
        isActive = function()
            local targetZone = bc:getZoneByName(mission.TargetZone)
            if targetZone.side ~= 2 and targetZone.active and not targetZone.suspended then
                return true
            end
            return false
        end,
        returnAccepted = function(self)
            if not self.accept then return false end
            return IsGroupActive(mission.missionGroup)
        end,
    })

    mc.missionFlags[zoneName] = true
	mc.escortMissionGenerated = true
end

---------------------------------------------------------------------
--                     END OF ESCORT MISSION                       --

---------------------------------------------------------------------
--                      RUNWAY STRIKE MISSION                     --

function RegisterDirectorRunwayMission(slotIndex)
	mc:trackMission({
		title = function(T)
			local slot = bc.runwayMissions.slots[slotIndex]
			local title = LT(T):Get("MISSION_BOMB_RUNWAY_TITLE")
			return slot.targetZone and title .. ': ' .. slot.targetZone or title
		end,
		description = function(T)
			local slot = bc.runwayMissions.slots[slotIndex]
			local wp = WaypointList[slot.targetZone] or ""
			if #slot.runwayNames > 1 then
				return LT(T):Format("MISSION_BOMB_RUNWAY_DESC_ALL", slot.targetZone, wp)
			else
				return LT(T):Format("MISSION_BOMB_RUNWAY_DESC_ONE", slot.targetZone, wp)
			end
		end,
		messageStart = function()
			local slot = bc.runwayMissions.slots[slotIndex]
			local wp = WaypointList[slot.targetZone] or ""
			if #slot.runwayNames > 1 then
				return L10N:Format("MISSION_BOMB_RUNWAY_START_ALL", slot.targetZone, wp)
			else
				return L10N:Format("MISSION_BOMB_RUNWAY_START_ONE", slot.targetZone, wp)
			end
		end,
		messageEnd = function()
			local slot = bc.runwayMissions.slots[slotIndex]
			trigger.action.outSoundForCoalition(2, 'cancel.ogg')
			if slot.targetZone then
				if slot.completed then
					local cred = slot.need > 1 and 200 or 100
					if slot.bomberName and slot.partnerName then
						return L10N:Format("SYRIA_BOMB_RUNWAY_END_JOINT", slot.targetZone, slot.bomberName, slot.partnerName, cred)
					elseif slot.bomberName then
						return L10N:Format("SYRIA_BOMB_RUNWAY_END_SOLO", slot.targetZone, slot.bomberName, cred)
					else
						return L10N:Format("SYRIA_BOMB_RUNWAY_END_COMPLETED", slot.targetZone)
					end
				else
					return L10N:Format("SYRIA_BOMB_RUNWAY_END_CANCELED_ZONE", slot.targetZone)
				end
			else
				return L10N:Get("SYRIA_BOMB_RUNWAY_CANCELED")
			end
		end,
		startAction = function()
			local slot = bc.runwayMissions.slots[slotIndex]
			slot.started = true
			bc:addMissionTag(slot.targetZone, "Bomb runway")
			bc:refreshZoneLabel(slot.targetZone)
			if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
				trigger.action.outSoundForCoalition(2, "ding.ogg")
			end
		end,
		endAction = function()
			local slot = bc.runwayMissions.slots[slotIndex]
			if slot.targetZone then
				RUNWAY_ZONE_COOLDOWN[slot.targetZone] = timer.getTime() + 3000
				bc:removeMissionTag(slot.targetZone, "Bomb runway")
				bc:refreshZoneLabel(slot.targetZone)
			end
			bc:resetRunwayMissionSlot(slotIndex)
		end,
		isActive = function()
			local slot = bc.runwayMissions.slots[slotIndex]
			if slot.completed and not slot.started then return true end
			if not slot.active then return false end
			local targetZone = bc:getZoneByName(slot.targetZone)
			if not slot.started and (not targetZone or targetZone.side ~= 1 or not targetZone.active or targetZone.suspended) then
				bc:resetRunwayMissionSlot(slotIndex)
				return false
			end
			return targetZone and targetZone.side == 1
		end,
	})
end

for slotIndex = 1, bc.runwayMissionMaxSlots do
	RegisterDirectorRunwayMission(slotIndex)
end
---------------------------------------------------------------------
--                 END OF RUNWAY STRIKE MISSION                   --

seadTargets = {}

function RegisterDirectorSeadMission(slotIndex)
    local mission
    mission = {
        missionType = "SEAD",
        zone = nil,
        title = function(T)
            local slot = bc.seadMissions.slots[slotIndex]
            return LT(T):Format("MISSION_SEAD_TITLE", slot.targetZone)
        end,
        description = function(T)
            local slot = bc.seadMissions.slots[slotIndex]
            return LT(T):Format("MISSION_SEAD_DESCRIPTION", slot.targetZone)
        end,
        messageStart = function(T)
            local slot = bc.seadMissions.slots[slotIndex]
            return LT(T):Format("MISSION_SEAD_START", slot.targetZone)
        end,
        messageEnd = function(T) return LT(T):Get("MISSION_SEAD_END") end,
        startAction = function()
            local slot = bc.seadMissions.slots[slotIndex]
            slot.started = true
            mission.zone = slot.targetZone
            bc:addMissionTag(slot.targetZone, "SEAD")
            bc:refreshZoneLabel(slot.targetZone)
            if not missionCompleted then trigger.action.outSoundForCoalition(2,"ding.ogg") end
        end,
        endAction = function()
            local slot = bc.seadMissions.slots[slotIndex]
            local targetZone = slot.targetZone
            if targetZone then
                bc:removeMissionTag(targetZone, "SEAD")
                bc:refreshZoneLabel(targetZone)
            end
            if slot.completed then
                local participantNames, rewards = bc:buildSeadMissionRewards(slotIndex)
                for _, playerName in ipairs(participantNames) do
                    bc:addContribution(playerName, coalition.side.BLUE, rewards[playerName], {playerName})
                    bc:addTempStat(playerName, 'SEAD mission', 1)
                    bc:scheduleRewardClaimIfLanded(playerName)
                end
                if #participantNames == 1 then
                    local playerName = participantNames[1]
                    trigger.action.outTextForCoalition(2,L10N:Format("MISSION_REWARD_COMPLETED_SOLO", "SEAD", playerName, rewards[playerName]),20)
                elseif #participantNames > 1 then
                    local rewardLines = {}
                    for _, playerName in ipairs(participantNames) do
                        rewardLines[#rewardLines + 1] = L10N:Format("MISSION_CAS_REWARD_LINE", playerName, rewards[playerName])
                    end
                    trigger.action.outTextForCoalition(2,L10N:Format("MISSION_REWARD_COMPLETED_GROUP_VARIABLE", "SEAD", table.concat(rewardLines, '\n')),20)
                end
            end
            seadTargets[slotIndex] = nil
            bc:resetSeadMissionSlot(slotIndex)
            mission.zone = nil
            if not missionCompleted then trigger.action.outSoundForCoalition(2,"cancel.ogg") end
        end,
        isActive = function()
            local slot = bc.seadMissions.slots[slotIndex]
            if slot.completed and not slot.started then return true end
            if not slot.active then return false end
            if not slot.started then
                local targetZone = bc:getZoneByName(slot.targetZone)
                if targetZone.side ~= coalition.side.RED or not targetZone.active or targetZone.suspended then
                    seadTargets[slotIndex] = nil
                    bc:resetSeadMissionSlot(slotIndex)
                    return false
                end
                return true
            end
            return bc:isSeadMissionSlotContinuing(slotIndex)
        end
    }
    mc:trackMission(mission)
end

for slotIndex = 1, bc.seadMissionMaxSlots do
    RegisterDirectorSeadMission(slotIndex)
end

mc:registerDeadMissions()

---------------------------------------------------------------------
--                         RECON MISSION                           --
function RegisterDirectorReconMission(slotIndex)
	mc:trackMission({
	title = function(T)
		local target = bc.reconMissions.slots[slotIndex].targetZone
		if not target then return LT(T):Get("SYRIA_DYNAMIC_RECON_TITLE_EMPTY") end
		local wp = WaypointList[target] or ""
		return LT(T):Format("SYRIA_DYNAMIC_RECON_TITLE", target, wp)
	end,
	description = function(T)
		local target = bc.reconMissions.slots[slotIndex].targetZone
		if not target then return LT(T):Get("SYRIA_DYNAMIC_RECON_DESC_EMPTY") end
		return LT(T):Format("SYRIA_DYNAMIC_RECON_DESC", target)
	end,
	messageStart = function()
		local target = bc.reconMissions.slots[slotIndex].targetZone
		if not target then return L10N:Get("SYRIA_DYNAMIC_RECON_START_EMPTY") end
		local wp = WaypointList[target] or ""
		return L10N:Format("SYRIA_DYNAMIC_RECON_START", target, wp)
	end,
	messageEnd = function()
		local slot = bc.reconMissions.slots[slotIndex]
		if slot.completed and slot.targetZone and slot.winner then
			return L10N:Format("SYRIA_DYNAMIC_RECON_END_BY", slot.targetZone, slot.winner)
		end
		if slot.targetZone then
			return L10N:Format("SYRIA_DYNAMIC_RECON_END_TARGET", slot.targetZone)
		end
		return L10N:Get("SYRIA_DYNAMIC_RECON_END")
	end,
	startAction = function()
		local slot = bc.reconMissions.slots[slotIndex]
		slot.completed = false
		slot.winner = nil
		slot.started = true

		bc:addMissionTag(slot.targetZone, "Recon")
		bc:refreshZoneLabel(slot.targetZone)

		startReconMissionZoneTracker(slot.targetZone)
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		local slot = bc.reconMissions.slots[slotIndex]
		local target = slot.targetZone
		local winner = slot.winner
		local completed = slot.completed
		if target then
			stopReconMissionZoneTracker(target)
			bc:removeMissionTag(target, "Recon")
			bc:refreshZoneLabel(target)
		end

		if completed and target and winner then
			local reward = 100
			local jp = bc:awardJointMissionReward(winner, 2, reward, "Recon mission")
			if jp then
				trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_DYNAMIC_RECON_COMPLETED_JOINT", winner, jp, target, reward), 20)
			else
				trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_DYNAMIC_RECON_COMPLETED_SOLO", winner, target, reward), 20)
			end
			startZoneIntel(target, 10 * 60, 2)
			bc.reconMissions.cooldownByTarget[target] = timer.getTime() + 900
		end

		bc:resetReconMissionSlot(slotIndex)
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
	end,
	isActive = function()
		local slot = bc.reconMissions.slots[slotIndex]
		if slot.completed or not slot.active or not slot.targetZone then return false end
		local targetzn = bc:getZoneByName(slot.targetZone)
		if not targetzn or targetzn.side ~= 1 or not targetzn.active or targetzn.suspended then
			if not slot.started then bc:resetReconMissionSlot(slotIndex) end
			return false
		end
		return true
	end
	})
end

for slotIndex = 1, bc.reconMissionMaxSlots do
	RegisterDirectorReconMission(slotIndex)
end
--                    End of RECON MISSION                         --
---------------------------------------------------------------------

timer.scheduleFunction(function(_, time)
	if generateCaptureMission() then
		return time+300
	else
		return time+120
	end
end, {}, timer.getTime() + 20)

timer.scheduleFunction(function(_, time)
	if generateAttackMission() then
		return time+300
	else
		return time+120
	end
end, {}, timer.getTime() + 35)

timer.scheduleFunction(function(_, time)
	local hadThirdAttack = attackTarget3 ~= nil
	if not hadThirdAttack and blueDirector:hasBlueThirdAttackDemand(timer.getAbsTime()) then
		generateAttackMission(true)
	end
	if not hadThirdAttack and attackTarget3 then
		checkAndGenerateCASMission()
		generateSEADMission()
		checkAndGenerateRunwayMissions()
	end
	return time+30
end, {}, timer.getTime() + 45)

timer.scheduleFunction(function(_, time)
	if generateSEADMission() then
		return time+300
	else
		return time+120
	end
end, {}, timer.getTime() + 120)
timer.scheduleFunction(function(_, time)
	if generateDEADMission() then
		return time+300
	else
		return time+120
	end
end, {}, timer.getTime() + 140)
timer.scheduleFunction(function(_, time)
	if checkAndGenerateCASMission() then
		return time+300
	else
		return time+120
	end
end, {}, timer.getTime() + 180)
timer.scheduleFunction(function(_, time)
	if checkAndGenerateReconMissionV2() then
		return time+300
	else
		return time+120
	end
end, {}, timer.getTime() + 200)
timer.scheduleFunction(function(_, time)
	if generateSupplyMission() then
		return time+300
	else
		return time+120
	end
end, {}, timer.getTime() + 60)
timer.scheduleFunction(function(_,time)
   if checkAndGenerateCAPMission() then
		return time+300
	else
		return time+120
	end
end, {}, timer.getTime() + 480)
timer.scheduleFunction(function(_,time)
    if checkAndGenerateRunwayMissions() then
        return time+300
    else
        return time+120
    end
end,{},timer.getTime()+210)
mc:init()
----------------------- FLAGS --------------------------
function checkZoneFlags()
    --Kandalaksha bridge
    if trigger.misc.getUserFlag('120') == 1 and not CustomFlags[20] then
        CustomFlags[20] = true
    end
    --Olenya supply point
    if trigger.misc.getUserFlag('141') == 1 and not CustomFlags[41] then
        CustomFlags[41] = true
    end
    if trigger.misc.getUserFlag('142') == 1 and not CustomFlags[42] then
        CustomFlags[42] = true
    end
    if trigger.misc.getUserFlag('143') == 1 and not CustomFlags[43] then
        CustomFlags[43] = true
    end
    if trigger.misc.getUserFlag('144') == 1 and not CustomFlags[44] then
        CustomFlags[44] = true
    end
    if (trigger.misc.getUserFlag('147') == 1) and not CustomFlags[47] then
        CustomFlags[47] = true
    end
    if (trigger.misc.getUserFlag('148') == 1) and not CustomFlags[48] then
        CustomFlags[48] = true
    end
     --calculate supply level
    supplypenalty = 0
    if zones.apatity.side ~= 2 or zones.kovdor.side ~= 2 then
      if CustomFlags[20] == true then --road bridge
        supplypenalty = supplypenalty + 0.1
      end
      if CustomFlags['Bridgeboy'] then --railroad bridge
        supplypenalty = supplypenalty + 0.1
      end
      if (CustomFlags[20] == true) and CustomFlags['Bridgeboy'] then --both bridges will get an additional penalty as there is no other connection
        supplypenalty = supplypenalty + 0.2
      end
    else --supply axis is dead because kovdor and apatity got captured
      supplypenalty = supplypenalty + 0.5
    end
    --Reserver
    if CustomFlags[44] == true then
      supplypenalty = supplypenalty + 0.05
    end
    --Loukhi
    if CustomFlags['Loukhi_Storage'] then
      supplypenalty = supplypenalty + 0.1
    end
    --Beloye More Pumping Station
    if CustomFlags['BeloyeMorePumpingStation'] then
      supplypenalty = supplypenalty + 0.1
    end
    --Reserve
    if CustomFlags[47] == true then
      supplypenalty = supplypenalty + 0.05
    end
    if CustomFlags[48] == true then
      supplypenalty = supplypenalty + 0.05
    end
    --special zones
    if zones.zelenoborskij.side ~= 1 then
      supplypenalty = supplypenalty + 0.1
    end
    if zones.laplandiya.side ~= 1 then
      supplypenalty = supplypenalty + 0.1
    end
    if (zones.hiddenMurmanskSea.side ~= 1) then
        supplypenalty = supplypenalty + 0.2
    end
    if zones.kilpyavrstorage.side ~= 1 then
      supplypenalty = supplypenalty + 0.1
    end
    if zones.afrikandastorage.side ~= 1 then
      supplypenalty = supplypenalty + 0.1
    end
    if zones.koashvastorage.side ~= 1 then
      supplypenalty = supplypenalty + 0.2
    end
    if zones.pyaozerskystorage.side ~= 1 then
      supplypenalty = supplypenalty + 0.1
    end
    if zones.gadzhiyevoshipyard.side ~= 1 then
      supplypenalty = supplypenalty + 0.1
    end
    if CustomFlags['KandalakshaAluminium'] then
        supplypenalty = supplypenalty + 0.2
    end
    --calculate penalty
    spawnfactor        = 1 + supplypenalty -- 100 % supply: No delay, penalty gets added up on top
    spawnfactor_patrol = 1 + (supplypenalty / 2) -- 100 % supply: No delay, penalty gets added up on top. For patrol, the effect is halved
    
    GlobalSettings.defaultRespawns[1]['supply'] = { dead=60*60*spawnfactor       , hangar=30*60*spawnfactor,        preparing=5*60*spawnfactor,      }
    GlobalSettings.defaultRespawns[1]['attack'] = { dead=40*60*spawnfactor       , hangar=10*60*spawnfactor,        preparing=5*60*spawnfactor,      }
    GlobalSettings.defaultRespawns[1]['patrol'] = { dead=30*60*spawnfactor_patrol, hangar=10*60*spawnfactor_patrol, preparing=5*60*spawnfactor_patrol}
    --trigger.action.setUserFlag('100',supplypenalty) --this flag contains the current supply level if necessary   
    --local supplymessage = string.format("current supply strength: %s", supplypenalty)
    --trigger.action.outText(supplymessage , 15 , false)
    if CustomFlags['LogisticPenalty'] ~= supplypenalty then
       CustomFlags['LogisticPenalty'] = supplypenalty
       CustomFlags['Spawnfactor']     = spawnfactor
    end
       
    -----------------------check if player is in zone------------------------------
    --this is done here to save performance as there are only few players but we don't have have to go through all of the AI units
--[[     local bluePlayers = coalition.getPlayers(2)
    --local interceptzone = trigger.misc.getZone('LogisticsInterceptZone')
    local isInZone = false
    local zone = ZONE:New('LogisticsInterceptZone')
    for i = 1, #bluePlayers do
        --local playerunit = Unit.getByName(bluePlayers[i])
		if zone and zone:IsVec3InZone(bluePlayers[i]:getPosition().p) then
          isInZone = true
          --env.info('Attack on logistics detected')
          break
        end
    end
    trigger.action.setUserFlag('LogisticsInterceptFlag', isInZone)
    if not isInZone then
      trigger.action.setUserFlag('LogisticsInterceptWasActive', false) --if no one is in the zone, it will be possible to spawn the intercept (since it is not inside the normal foothold groups, to avoid it re-spawns instantly)
    end
    zone = ZONE:New('SeveromorskInterceptZone')
    for i = 1, #bluePlayers do
        --local playerunit = Unit.getByName(bluePlayers[i])
		if zone and zone:IsVec3InZone(bluePlayers[i]:getPosition().p) then
          isInZone = true
          --env.info('Attack on logistics detected')
          break
        end
    end
    trigger.action.setUserFlag('SeveromorskInterceptFlag', isInZone) ]]
end
timer.scheduleFunction(function()
    --local supplymessage = string.format("current supply factor: %s", spawnfactor)
    --trigger.action.outText(supplymessage , 15 , false)
    checkZoneFlags()
    return timer.getTime() + 30
end, {}, timer.getTime() + 7)


-------------------------- END OF FLAGS --------------------------

--------------------------Asset spawn-----------------------------
function spawnIntercepts()
    --Monchegorsk intercept for Loukhi / Kandalaksha
    if (trigger.misc.getUserFlag('LogisticsInterceptFlag') == 1) and (trigger.misc.getUserFlag('LogisticsInterceptWasActive') == 0) and (zones.monchegorsk.side == 1) then
      local grname = "Monchegorsk-InterceptLogistics-red"
      local dice = math.random(1, 100)
      if dice > 50 then
        grname = "Monchegorsk-InterceptLogistics2-red"
      end
      local gr = Group.getByName(grname)
      env.info(grname)
      if not Utils.isGroupActive(gr) then
        RespawnGroup(grname)
        trigger.action.setUserFlag('LogisticsInterceptWasActive', true)
        env.info("Logistics intercept flight spawned")
      end
    end
end
if Era == "Modern" then
timer.scheduleFunction(function()
    spawnIntercepts()
    return timer.getTime() + 30
end, {}, timer.getTime() + 9)
end

function SpawnFriendlyAssets()
if not zones.hiddenKemiRoadblock.firstCaptureByRed and zones.kemitornio.side == 2 then
		zones.hiddenKemiRoadblock:MakeZoneRedAndUpgrade()
	end
end
timer.scheduleFunction(SpawnFriendlyAssets, {}, timer.getTime() + 5)

buildingCache = buildingCache or {}
for _, z in ipairs(bc:getZones()) do
	local c = CustomZone:getByName(z.zone)
	if c then c:getZoneBuildings() end
end

airbaseStatics = {

	["Luspa"] = {"Luspacenterammo", "Luspacenterfuel", "Luspacentertent1", "Luspacentertent2", "Luspacentertent3", "Luspacentertent4", "Luspacenter", "Luspacenterwind"},
    ["Kvikkjokk"] = {"Kvikkjokkammo", "Kvikkjokkfuel", "Kvikkjokktent1", "Kvikkjokktent2", "Kvikkjokktent3", "Kvikkjokktent4", "Kvikkjokkcenter", "Kvikkjokkwind"},
    ["BergsBasen"] = {"BergsBasenammo", "BergsBasenfuel", "BergsBasentent1", "BergsBasentent2", "BergsBasentent3", "BergsBasentent4", "BergsBasencenter", "BergsBasenwind"},
	["Skogsbasen"] = {"Skogsbasenammo", "Skogsbasenfuel", "Skogsbasentent1", "Skogsbasentent2", "Skogsbasentent3", "Skogsbasentent4", "Skogsbasencenter", "Skogsbasenwind"},
	["Guovdageaidnu"] = {"Guovdageaidnuammo", "Guovdageaidnufuel", "Guovdageaidnutent1", "Guovdageaidnutent2", "Guovdageaidnutent3", "Guovdageaidnutent4", "Guovdageaidnucenter", "Guovdageaidnuwind"},
	["Kalix"] = {"Kalixammo", "Kalixfuel", "Kalixtent1", "Kalixtent2", "Kalixtent3", "Kalixtent4", "Kalixcenter", "KalixWind"},
	["Gallivare"] = {"Gallivareammo", "Gallivarefuel", "Gallivaretent1", "Gallivaretent2", "Gallivaretent3", "Gallivaretent4", "Gallivarecenter", "GallivareWind"},
	["Abisko"] = {"Abiskoammo", "Abiskofuel", "Abiskotent1", "Abiskotent2", "Abiskotent3", "Abiskotent4", "Abiskocenter", "AbiskoWind"},
	["Inari"] = {"Inariammo", "Inarifuel", "Inaritent1", "Inaritent2", "Inaritent3", "Inaritent4", "Inaricenter", "InariWind"},
	["Ivalontie"] = {"Ivalontieammo", "Ivalontiefuel", "Ivalontietent1", "Ivalontietent2", "Ivalontietent3", "Ivalontietent4", "Ivalontiecenter", "IvalontieWind"},
	["Maze"] = {"Mazeammo", "Mazefuel", "Mazetent1", "Mazetent2", "Mazetent3", "Mazetent4", "Mazecenter", "MazeWind-1"},
	["Silsand"] = {"Silsandammo", "Silsandfuel", "Silsandtent1", "Silsandtent2", "Silsandtent3", "Silsandtent4", "Silsandcenter", "SilsandWind"},
	["Soppero"] = {"Sopperoammo", "Sopperofuel", "Sopperotent1", "Sopperotent2", "Sopperotent3", "Sopperotent4", "Sopperocenter", "SopperoWind"},
	["Storsand"] = {"Storsandammo", "Storsandfuel", "Storsandtent1", "Storsandtent2", "Storsandtent3", "Storsandtent4", "Storsandcenter", "StorsandWind"},
	["Tore"] = {"Toreammo", "Torefuel", "Toretent1", "Toretent2", "Toretent3", "Toretent4", "Torecenter", "ToreWind"},
	["Kandalaksha"] = {"Kandalakshaammo", "Kandalakshafuel", "Kandalakshatent1", "Kandalakshatent2", "Kandalakshatent3", "Kandalakshatent4", "Kandalakshacenter", "Kandalakshawind"},
	["Apatity"] = {"Apatityammo", "Apatityfuel", "Apatitytent1", "Apatitytent2", "Apatitytent3", "Apatitytent4", "Apatitycenter", "Apatitywind"},
	["Kovdor"] = {"Kovdorammo", "Kovdorfuel", "Kovdortent1", "Kovdortent2", "Kovdortent3", "Kovdortent4", "Kovdorcenter", "Kovdorcwind"},
	["Zapolyarnyy"] = {"Zapolyarnyyammo", "Zapolyarnyyfuel", "Zapolyarnyytent1", "Zapolyarnyytent2", "Zapolyarnyytent3", "Zapolyarnyytent4", "Zapolyarnyycenter", "Zapolyarnyywind"},
	["Karasjok"] = {"Karasjokammo", "Karasjokfuel", "Karasjoktent1", "Karasjoktent2", "Karasjoktent3", "Karasjoktent4", "Karasjokwind", "Karasjokcenter"},
	--["Ivalo FARP"] = {"Ivaloammo", "Ivalofuel", "Ivalotent1", "Ivalotent2", "Ivalotent3", "Ivalotent4", "Ivalowind", "Ivalocenter"},
	["Kelloselka"] = {"Kelloselkaammo", "Kelloselkafuel", "Kelloselkatent1", "Kelloselkatent2", "Kelloselkatent3", "Kelloselkatent4", "Kelloselkawind", "Kelloselkacenter"},
	["Buolbmat"] = {"Buolbmatammo", "Buolbmatfuel", "Buolbmattent1", "Buolbmattent2", "Buolbmattent3", "Buolbmattent4", "Buolbmatwind", "Buolbmatcenter"},
	["Tervola"] = {"Tervolaammo", "Tervolafuel", "Tervolatent1", "Tervolatent2", "Tervolatent3", "Tervolatent4", "Tervolawind", "Tervolacenter"},
	["Maaninkavaara"] = {"Maaninkavaaraammo", "Maaninkavaarafuel", "Maaninkavaaratent1", "Maaninkavaaratent2", "Maaninkavaaratent3", "Maaninkavaaratent4", "Maaninkavaarawind", "Maaninkavaaracenter"},
	["Savukoski"] = {"Savukoskiammo", "Savukoskifuel", "Savukoskitent1", "Savukoskitent2", "Savukoskitent3", "Savukoskitent4", "Savukoskiwind", "Savukoskicenter"},
	["SkogsFARP1"] = {"SkogsFARP_1ammo", "SkogsFARP_1fuel", "SkogsFARP_1tent1", "SkogsFARP_1tent2", "SkogsFARP_1tent3", "SkogsFARP_1tent4", "SkogsFARP_1wind"},
	["SkogsFARP2"] = {"SkogsFARP_2ammo", "SkogsFARP_2fuel", "SkogsFARP_2tent1", "SkogsFARP_2tent2", "SkogsFARP_2tent3", "SkogsFARP_2tent4", "SkogsFARP_2wind"},
	["SkogsFARP3"] = {"SkogsFARP_3ammo", "SkogsFARP_3fuel", "SkogsFARP_3tent1", "SkogsFARP_3tent2", "SkogsFARP_3tent3", "SkogsFARP_3tent4", "SkogsFARP_3wind"},
	["SkogsFARP4"] = {"SkogsFARP_4ammo", "SkogsFARP_4fuel", "SkogsFARP_4tent1", "SkogsFARP_4tent2", "SkogsFARP_4tent3", "SkogsFARP_4tent4", "SkogsFARP_4wind"},

}
