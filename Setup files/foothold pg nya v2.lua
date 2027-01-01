env.info("ZoneSetup: is loading.")

local L10N = FH_L10N
local function LT(T) return T or L10N end
local function LTGet(key) return L10N:DeferredGet(key) end
local function LTFormat(key, ...) return L10N:DeferredFormat(key, ...) end

local function localizedHeadingLabel(headingName, T)
	return L10N:DynamicHeadingLabel(headingName, T)
end

local function localizedLegLabel(legName, T)
	return L10N:DynamicLegLabel(legName, T)
end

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

upgrades = {
    reDcarrier = {
        blue = {},
        red = {"Molniya", "Grisha", "Rezky","Molniya","Grisha", "Molniya","Grisha", "Molniya","SpeedBoats", "SpeedBoats","Rezky","SpeedBoats"}
    },
    reDcarrierhidden = {
        blue = {},
        red = {"Red Carrier Group Fixed 2", "Red Carrier Group Fixed 3"}
    },
    airfield = {
        blue = { "blueInfantry", "Blue SAM SHORAD Avenger", "Blue SAM HAWK", "Blue Armor Modern", "Blue SAM PATRIOT", { n = 'Blue SAM NASAMS', p = true }},
        red = { "Enemy ground forces","Red SAM AAA", "Red Armour Group", "Red Armour Group 2", "Red SAM SA-3", "Red SAM SA-6", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15"}
    },
    Lengeh = {
        blue = { "blueInfantry", "Blue SAM SHORAD Avenger", "Blue SAM HAWK", "Blue Armor Modern", "Blue SAM PATRIOT" },
        red = { "Enemy ground forces","Red SAM AAA", "Red Armour Group", "Red Armour Group 2", "Red SAM SA-3", "Red SAM SA-6", "Red SAM SHORAD SA-15", "Red SAM SHORAD Pantsir S1"}
    },
    Sharjah = {
        blue = { "blueInfantry", "Blue SAM SHORAD Avenger", "Blue SAM HAWK", "Blue Armor Modern"},
        red = { "Enemy ground forces","Red SAM AAA", "Red Armour Group", "Sharjah HQ", "Red SAM SA-3","Red SAM AAA 2", "Red SAM SA-6", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15"}
    },
	Bandarabbas = {
        blue = { "blueInfantry", "Blue SAM SHORAD Avenger", "Blue SAM HAWK", "Blue Armor Modern", "Blue SAM NASAMS" },
        red = { "Enemy ground forces", "Red SAM AAA", "Red Armour Group", "Red SAM SHORAD Tor M2","Red SAM SHORAD Pantsir S1", "Red Armour Group 2", "Red Arty", "Red SAM SA-6", "Red SAM SA-11" }
    },
    Minhad = {
        blue = { "blueInfantry", "Blue SAM SHORAD Avenger", "Blue SAM HAWK", "Blue Armor Modern" },
        red = {"Red SAM SA-6", "Enemy ground forces", "Red SAM AAA", "Red Armour Group", "Red Armour Group 2", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15" }
    },
    farp = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM HAWK" },
        red = { "Enemy ground forces", "Red SAM AAA", "Red SAM SHORAD SA-19", "Red Armour Group 2", "Red SAM SHORAD Tor M2", "Red SAM SHORAD Pantsir S1","Red Armour Group", "Red SAM SA-3", "Red Arty"}
    },
	Khasab = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM HAWK" },
        red = { "Red SAM AAA", "Red Armour Group 2", "Red SAM SHORAD Tor M2", "Red SAM SHORAD Pantsir S1", "Red Armour Group", "Red SAM SA-3"}
    },
    Golf = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM HAWK" },
        red = { "Enemy ground forces", "Red SAM AAA","Golf Gaurdhouse", "Red Armour Group 2", "Red SAM SHORAD Pantsir S1", "Red SAM SHORAD SA-19", "Red SAM SHORAD Tor M2","Golf Troops acamady", "Red Armour Group", "Red SAM SA-3", "Golf Warehouse", "Golf Warehouse 2" }
    },
	farpOilFields = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM HAWK" },
        red = { "Enemy ground forces", "Red SAM AAA", "Red SAM SHORAD SA-19", "Red Armour Group 2", "Red SAM SHORAD SA-19","Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15","Red Armour Group", "Red SAM SA-3","Oil Refinery Factory", "Oil Refinery Factory-2", 
			"Oil Tank", "Oil Tank-2", "Oil Tank-3", "Oil Tank-4" }
    },
	kishFixed = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM HAWK", "Blue SAM NASAMS" },
        red = { "Enemy ground forces", "Red SAM AAA", "Red Armour Group 2", "Red SAM SHORAD SA-8", "Red Armour Group", "Red SAM SA-6" }
    },	
	farpkongo = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM HAWK" },
        red = {"Red Armour Group", "Red SAM AAA", "Ramp Kongo Solider house","Red SAM AAA 2", "Red SAM SHORAD SA-8", "Red SAM SHORAD SA-8","Ramp Kongo Warehouse", "Ramp Kongo Warehouse 2", "Red SAM SA-3", "Ramp Kongo Troops academy"}
    },
    farp2 = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM HAWK" },
        red = { "Red SAM SHORAD SA-8","Red SAM AAA", "Red Armour Group", "Red SAM SHORAD SA-19", "Red Armour Group 2", "Red SAM SHORAD SA-19","Red SAM SHORAD SA-15","Red Arty"}
    },
    farp3 = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM HAWK" },
        red = { "Enemy ground forces","Red SAM AAA", "Red Armour Group","Red SAM SHORAD SA-19", "Red SAM SHORAD SA-19","Red SAM AAA 3", "Red SAM AAA 4", "Red Armour Group 2", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15", "Red Arty"}
    },
    Khatim = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM HAWK" },
        red = { "Enemy ground forces", "Red SAM AAA", "Khatim Fuel tanks", "Red Armour Group", "Khatim Fuel tanks 2", "Red SAM SHORAD SA-19", "Red SAM AAA 3","Khatim Fuel tanks 3", "Red SAM AAA 4", "Red SAM SHORAD SA-15"}
    },
    regularzoneLavan = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM SHORAD Avenger" },
        red = { "Enemy ground forces", "Red SAM AAA", "Red Armour Group", "Red SAM SHORAD SA-8", "Red SAM SHORAD SA-8","Red SAM SHORAD SA-15", "Red Armour Group 2", "Red SAM SHORAD SA-15"}
    },
	regularzone = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM SHORAD Avenger" },
        red = { "Enemy ground forces", "Red SAM AAA", "Red Armour Group", "Red SAM AAA 3","Red Armour Group 3", "Red SAM SHORAD SA-8", "Red Armour Group 2", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15"}
    },
	Charlie = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM SHORAD Avenger" },
        red = { "Red SAM AAA","Charlie Tent 1", "Red Armour Group", "Charlie Tent 2","Charlie Tent 3", "Red SAM SHORAD SA-8", "Red Armour Group 2", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15"}
    },
	RadioTower = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM SHORAD Avenger" },
        red = { "Enemy ground forces", "Red Armour Group", "Red SAM AAA 2", "Red SAM SHORAD SA-8", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15"}
    },
	AlAin = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM SHORAD Avenger" },
        red = { "Enemy ground forces", "Red SAM AAA", "Red Armour Group", "Al Ain Command building", "Red SAM SHORAD SA-8", "Red SAM SHORAD SA-8","Al Ain Command building 2", "Red Armour Group 2", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15"}
    },
	regularzoneFactory = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM SHORAD Avenger" },
        red = { "Enemy ground forces", "Red SAM AAA", "Red Armour Group", "Red SAM SHORAD SA-8", "Red SAM SHORAD SA-8","Red SAM SHORAD SA-15", "Red Armour Group 2", "Red SAM SHORAD SA-15","Factory Compound",
	"Factory Compound-2", "Factory Hanger", "Factory Hanger-2", "Factory Hanger-3", "Factory Shipping Containers", "Factory Shipping Containers-2",
	"Factory Shipping Containers-3", "Factory Shipping Containers-4"}
    },
	regularzoneAFB = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM SHORAD Avenger" },
        red = {"Red SAM AAA", "Red Armour Group", "Red SAM SHORAD SA-8", "Red SAM SHORAD SA-8","Red SAM SHORAD SA-15", "Red Armour Group 2", "Red SAM SHORAD SA-15","Tunb island SilkWorm Fixed","Tunb Island Communication Tower" }
    },
	Foxtrot = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM SHORAD Avenger" },
        red = { "Enemy ground forces", "Red SAM AAA", "Red SAM SHORAD SA-8", "Red Armour Group 2", "Red SAM SHORAD SA-8","Foxtrot OutPost", "Red Armour Group", "Red SAM SHORAD Pantsir S1"}
    },
	regularzoneParegaan = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM SHORAD Avenger" },
        red = { "Red Armour Group", "Red SAM AAA", "Red SAM SHORAD Pantsir S1", "Red Armour Group 2", "Red SAM SA-11","Red SAM SHORAD Tor M2" }
    },
    specialSAMSamathe = {
        blue = { "blueInfantry", "Blue SAM SHORAD Avenger", "blueInfantry", "blueInfantry" },
        red = { "Red SAM AAA", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15","Red SAM AAA 2", "Samathe Fuel Depo" ,"Samathe Fuel Depo-2", "Enemy ground forces","Samathe HQ Building", "Samathe Factory", "Red SAM SA-3", "Red SAM SA-6" }
    },
    specialSAM2 = {
        blue = { "blueInfantry", "Blue SAM SHORAD Avenger", "blueInfantry", "blueInfantry" },
        red = { "Red SAM AAA", "Red Armour Group 2", "Red SAM SHORAD Tor M2", "Red Armour Group", "Red SAM SA-3", "Red SAM SA-2" }
    },
	specialSAM2fixed = {
        blue = {},
        red = { "Red SAM SA-11", "Red SAM AAA" }
    },
    mission2 = {
        blue = { "blueInfantry", "Blue Armor Modern" },
        red = { "Enemy ground forces", "Red SAM AAA", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15","Red Armour Group 2", "Red SAM SHORAD SA-19" ,"Fuel Depo", "Fuel Depo-1", "Fuel Depo-2", "Fuel Depo-3", 
		"Fuel Depo-4", "Fuel Depo-5", "Fuel Depo-6", "Fuel Depo-7", "Fuel Depo Factory", "Fuel Depo Factory-2"}
    },
	InsurgentCampmission = {
        blue = {},
        red = { "InsurgentCamp Fixed Group", "InsurgentCamp Fixed Manpad Group2", "InsurgentCamp Fixed Group3Convoy" }
    },
    mission3 = {
        blue = {},
        red = { "Enemy Task forces", "Red SAM AAA", "Red Armour Group", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15","Red SAM SHORAD SA-19", "Red Armour Group 2", "Red SAM SHORAD SA-19","ChemSite FactoryBuilding", "ChemSite Tank", "ChemSite Tank 2", "ChemSite FactoryBuilding 2" }
    },
    mission4 = {
        blue = {},
        red = { "Enemy Task forces", "Red Armour Group", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15","Red SAM SA-10", "Secrect Tech Waste", "Red Armour Group 2", "Secrect Tech Building", "Secrect Tech Building 2"}
    },
    mission5Fixed = {
        blue = { "blueInfantry", "Blue Armor Modern" },
        red = { "TankFactory Fixed Group 1", "TankFactory Fixed Group 2", "Red SAM AAA Fixed Group 3", "Red SAM SHORAD SA-19", "redInfantry Fixed Manpad-TankFacotory", "Tank Factory main",
		 "Tank Factory secondary", "Red SAM AAA 3 Fixed TankFactory", "Red SAM AAA 4 Fixed TankFactory" }
    },
    scudcity = {
        blue = {},
        red = { "Scuds", "Scuds", "Scuds", "Scuds","Scuds", "Scuds", "Scuds", "Scuds", "Scuds","Scuds"}
    },
	KhasabDefencefixed = {
        blue = { "blueInfantry", "Blue Armor Modern" },
        red = {}
    },
	 
	SharjahDefencefixed = {
        blue = { "blueInfantry", "Blue Armor Modern" },
        red = { "Red SAM AAA", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-19", "Red SAM SHORAD SA-8","Red SAM SA-6" }
    },
    specialLar = {
        blue = { "blueInfantry", "Blue SAM SHORAD Avenger", "Blue SAM HAWK", { n = 'Blue SAM NASAMS', p = true } },
        red = { "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15","Red SAM AAA", "Red Armour Group 2", "Red SAM SA-6", "Red Armour Group", "Red SAM SA-6" }
    },
	
	specialLarSAM = {
		blue = {},
        red = {"Red SAM SA-11", "Red SAM SHORAD Tor M2", "Red SAM SHORAD SA-15", "Red SAM AAA", "Red SAM SHORAD Pantsir S1"}
    },
    convoy = {
        blue = { "blueInfantry" },
        red = { "Enemy ground forces","Red SAM AAA", "Red Armour Group 2", "Red SAM SHORAD SA-19", "Red SAM SHORAD SA-19","Red Armour Group", "Red SAM SHORAD SA-8" }
    },
	Hidden2Group = {
        blue = {},
        red = { "Hiddengroup2-Fixed7"}
    },
	HiddenMinhadMission = {
        blue = {},
        red = { "HiddenMinhadMission-Fixed1", "HiddenMinhadMission-Fixed2", "HiddenMinhadMission-Fixed3"}
    },
	HiddenKhaimahMission = {
        blue = {},
        red = { "HiddenKhaimahMission Fixed 1", "HiddenKhaimahMission Fixed 2", "HiddenKhaimahMission Fixed 3", "HiddenKhaimahMission Fixed 4",
				"HiddenKhaimahMission Fixed 5", "HiddenKhaimahMission Fixed 6","HiddenKhaimahMission ManPad Fixed 7"}
    },
	HiddenSharjahMission = {
        blue = {},
        red = { "HiddenSharjahMission Fixed"}
    },
	HiddenMoradiQeshmMission = {
        blue = {},
        red = { "HiddenMoradiQeshmMission Fixed 1", "HiddenMoradiQeshmMission Fixed 2", "HiddenMoradiQeshmMission Fixed 3", "HiddenMoradiQeshmMission -ManpadFixed 4",
				"HiddenMoradiQeshmMission Fixed 5", "HiddenMoradiQeshmMission Fixed 6" }
    },
	HiddenGroup = {
        blue = {},
        red = {"HiddenGroup","HiddenGroup","HiddenGroup","HiddenGroup","HiddenGroup","HiddenGroup","HiddenGroup","HiddenGroup","HiddenGroup","HiddenGroup"}
    },
	Hidden4Group = {
        blue = {},
        red = { "HiddenGroup4-Fixed-1", "HiddenGroup4-Fixed-2", "HiddenGroup4-Fixed-3", "HiddenGroup4-Fixed-4",	"HiddenGroup4-Fixed-5", "HiddenGroup4-Fixed-6" , "HiddenGroup4-Fixed-12",
				"HiddenGroup4-Fixed-13","HiddenGroup4-Fixed-14","HiddenGroup4-Fixed-15"}
    }, 
	Hidden1GroupEWR = {
        blue = {},
        red = { "Red EWR LAR Fixed", "Red EWR BandarEast Fixed", "Red EWR Larak Fixed", "Red EWR Larak Fixed 2", "Red EWR Island Fixed", "Red EWR Larak Fixed -1", 
		"Red EWR BandarEast Fixed-1"}
    }
}

flavor = {
	aldhafra = L10N:Format("PG_FLAVOR_AL_DHAFRA", 1),
	alain = L10N:Format("PG_FLAVOR_AL_AIN", 3),
	alhuti = L10N:Format("PG_FLAVOR_AL_HUTI", 4),
	minhad = L10N:Format("PG_FLAVOR_AL_MINHAD", 5),
	sharjah = L10N:Format("PG_FLAVOR_SHARJAH", 6),
	fujairah = L10N:Format("PG_FLAVOR_FUJAIRAH", 8),
	khaimah = L10N:Format("PG_FLAVOR_RAS_AL_KHAIMAH", 9),
	alpha = L10N:Format("PG_FLAVOR_ALPHA", 11),
	khasab = L10N:Format("PG_FLAVOR_KHASAB", 13),
	redcarrier = L10N:Format("PG_FLAVOR_RED_CARRIER", 14),
	charlie = L10N:Format("PG_FLAVOR_CHARLIE", 10),
	convoy = L10N:Format("PG_FLAVOR_CONVOY", 12),
	bandarabbas = L10N:Format("PG_FLAVOR_BANDAR_ABBAS", 15),
	radio = L10N:Format("PG_FLAVOR_RADIO", 16),
	oilfields = L10N:Format("PG_FLAVOR_OIL_FIELDS", 18),
	dehbarez = L10N:Format("PG_FLAVOR_DEHBAREZ", 17),
	paregaan = L10N:Format("PG_FLAVOR_PAREGAAN", 19),
	khamets = L10N:Format("PG_FLAVOR_KHAMETS", 21),
	bandarlengeh = L10N:Format("PG_FLAVOR_BANDAR_LENGEH", 28),
	samathe = L10N:Format("PG_FLAVOR_SAMATHE", 20),
	echo = L10N:Format("PG_FLAVOR_ECHO", 24),
	sunny = L10N:Format("PG_FLAVOR_SUNNY", 25),
	rampkongo = L10N:Format("PG_FLAVOR_RAMP_KONGO", 26),
	delta = L10N:Format("PG_FLAVOR_DELTA", 23),
	factory = L10N:Format("PG_FLAVOR_FACTORY", 22),
	qeshmisland = L10N:Format("PG_FLAVOR_QESHM_ISLAND", 14),
	foxtrot = L10N:Format("PG_FLAVOR_FOXTROT", 30),
	lar = L10N:Format("PG_FLAVOR_LAR", 31),
	kish = L10N:Format("PG_FLAVOR_KISH", 29),
	alkhatim = L10N:Format("PG_FLAVOR_AL_KHATIM", 2),
	dahid = L10N:Format("PG_FLAVOR_AL_DAHID", 7),
	golf = L10N:Format("PG_FLAVOR_GOLF", 27),
	chemsite = L10N:Get("PG_FLAVOR_CHEMSITE"),
	insurgentcamp = L10N:Get("PG_FLAVOR_INSURGENT_CAMP"),
	secrettechfacility = L10N:Get("PG_FLAVOR_SECRET_TECH_FACILITY"),
	fueldepo = L10N:Get("PG_FLAVOR_FUEL_DEPOT"),
	tankfactory = L10N:Get("PG_FLAVOR_TANK_FACTORY"),
	tunbisland = L10N:Get("PG_FLAVOR_TUNB_ISLAND"),
	abumusa = L10N:Get("PG_FLAVOR_ABU_MUSA"),
	sirri = L10N:Get("PG_FLAVOR_SIRRI"),
	lavan = L10N:Get("PG_FLAVOR_LAVAN"),
	khasabdefence = L10N:Get("PG_FLAVOR_KHASAB_DEFENCE"),
	sharjadefence = L10N:Get("PG_FLAVOR_SHARJAH_DEFENCE"),
	qeshmislanddefence = L10N:Get("PG_FLAVOR_QESHM_ISLAND_DEFENCE"),
	
}	
WaypointList = {
    ["Al Dhafra"] = ' (1)',
    ["Al Khatim"] = ' (2)',
    ["Al Ain"] = ' (3)',
    ["Al Huti"] = ' (4)',
    ["Al Minhad AFB"] = ' (5)',
    Sharjah = ' (6)',
    ["Al Dahid"] = ' (7)',
    ["Fujairah Intl"] = ' (8)',
    ["Ras Al Khaimah"] = ' (9)',
    Charlie = ' (10)',
    Alpha = ' (11)',
    Convoy = ' (12)',
    Khasab = ' (13)',
    ["Qeshm Island"] = ' (14)',
    BandarAbbas = ' (15)',
    ["Radio Tower"] = ' (16)',
    Dehbarez = ' (17)',
    ["Oil Fields"] = ' (18)',
    Paregaan = ' (19)',
    Samathe = ' (20)',
    Khamets = ' (21)',
    Factory = ' (22)',
    Delta = ' (23)',
    Echo = ' (24)',
    Sunny = ' (25)',
    ["Ramp-Kongo"] = ' (26)',
    Golf = ' (27)',
    ["Bandar Lengeh"] = ' (28)',
	Moradi = ' (29)',
    ["Tunb Island AFB"] = ' (30)',
    ["Abu Musa Island"] = ' (31)',
    ["Sirri Island"] = ' (32)',
	['Red Carrier'] = ' (33)',
    ["Kish intl"] = ' (34)',
    ["Lavan Island"] = ' (35)',
    Foxtrot = ' (36)',
    Lar = ' (37)'
}
GlobalSettings.pvpEnabled = (PvP == true)
if GlobalSettings.pvpEnabled == true and PvPSeparateAircraftLists == true then
	if Era == 'Coldwar' then
		if allowedPlanesBlueColdwarPvP ~= nil then allowedPlanes = allowedPlanesBlueColdwarPvP end
		if allowedPlanesRedColdwarPvP ~= nil then allowedPlanesRed = allowedPlanesRedColdwarPvP end
	elseif Era == 'Vietnam' then
		if allowedPlanesBlueVietnamPvP ~= nil then allowedPlanesVietnam = allowedPlanesBlueVietnamPvP end
		if allowedPlanesRedVietnamPvP ~= nil then allowedPlanesRedVietnam = allowedPlanesRedVietnamPvP end
	end
elseif GlobalSettings.pvpEnabled == true then
	if Era == 'Coldwar' then
		if allowedPlanesSharedColdwarPvP ~= nil then allowedPlanes = allowedPlanesSharedColdwarPvP end
		allowedPlanesRed = allowedPlanes
	elseif Era == 'Vietnam' then
		if allowedPlanesSharedVietnamPvP ~= nil then allowedPlanesVietnam = allowedPlanesSharedVietnamPvP end
		allowedPlanesRedVietnam = allowedPlanesVietnam
	end
end

if Era == 'Vietnam' then
	FootholdSaveBaseName = 'foothold_persiangulf_Vietnam'
elseif Era == 'Coldwar' then
	FootholdSaveBaseName = 'foothold_persiangulf_Coldwar'
else
	FootholdSaveBaseName = 'foothold_persiangulf'
end

if GlobalSettings.pvpEnabled == true then
	FootholdSaveBaseName = FootholdSaveBaseName .. 'Pvp'
end

local filepath = FootholdSaveBaseName .. '.lua'
if lfs then 
	FootholdSavePath = FootholdSavePath or (lfs.writedir()..'Missions/Saves')
	lfs.mkdir(FootholdSavePath)
	filepath = FootholdSavePath .. '/' .. (FootholdSaveBaseName .. '.lua')
	env.info('Foothold - Save file path: '..filepath)
end

local cwSwap = {
	['Blue SAM NASAMS'] = 'Blue SAM HAWK',
	['Blue SAM AAA C-RAM'] = 'Blue SAM AAA Vulcan',
	['Red Armour Group']   			= 'Red Armor Group7',
	['Red Armour Group 2']   		= 'Red Armor Group9',
	['Red Armour Group 3']  		= 'Red Armor Group6',
	['Blue Armor Modern']  					= 'Blue Armor Coldwar',
	['bluePD'] 						= 'bluePD_CW',
	['bluePD 2'] 					= 'bluePD 2 Coldwar',
	['bluePD1'] 					= 'bluePD 2 Coldwar',
	['Red Carrier Group Fixed 2'] 	= '',
	['Red Carrier Group Fixed 3'] 	= '',
}

local vnSwap = {
	['Blue Armor Coldwar'] = 'Blue Armor Vietnam',
	['Enemy Task forces'] = 'Enemy task forces Vietnam',
	['Enemy ground forces'] = 'Enemy ground forces Vietnam',
	['Molniya'] = 'MissileBoat',
	['Rezky'] = 'MissileBoat',
	['Grisha'] = 'FacLa',
	['SpeedBoats'] = 'MissileBoat',
	['Red Armour Group'] = 'Red Armor Group Vietnam 1',
	['Red Armour Group 2'] = 'Red Armor Group Vietnam 2',
	['Red Armour Group 3'] = 'Red Armor Group Vietnam 3',
	['Red Armour Group 4'] = 'Red Armor Group Vietnam 4',
	['Red Armor Group'] = 'Red Armor Group Vietnam 1',
	['Red Armor Group6'] = 'Red Armor Group Vietnam 3',
	['Red Armor Group7'] = 'Red Armor Group Vietnam 1',
	['Red Armor Group8'] = 'Red Armor Group Vietnam 4',
	['Red Armor Group9'] = 'Red Armor Group Vietnam 2',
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
	upgrades.airfield.blue[3] = upgrades.airfield.blue[6]
	upgrades.airfield.blue[6] = nil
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
	"Red SAM AAA 2",
	"Red SAM AAA 3",
	"Red SAM AAA 4",
	"Red SAM AAA 5",
	"Red SAM AAA 6",
	"Red SAM AAA 7",
	"Red SAM AAA 8",
	"Red SAM AAA 9",
	"Red SAM AAA 10",
	"Red SAM AAA",
	-- Ground
	"Enemy Task forces",
	"Enemy ground forces",
	-- Armor
	"Red Armour Group",
	"Red Armour Group 2",
	"Red Armour Group 3",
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
	"Red Arty 9",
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

if Era == 'Modern' and hasGroupTemplate('Red SAM HQ-7') then
	RandomRedPool[#RandomRedPool + 1] = 'Red SAM HQ-7'
end

RandomBluePool = {
	"blueInfantry",
	"Blue Armor Modern",
	"Blue SAM SHORAD Avenger",
	"Blue SAM HAWK",
	"Blue SAM NASAMS",
	"Blue SAM SHORAD Roland",
	"Blue SAM AAA Gepard",
	"Blue SAM AAA Vulcan",
	"Blue SAM AAA C-RAM",
}
if Era == 'Modern' and GlobalSettings.pvpEnabled ~= true and hasGroupTemplate('Blue SAM IRIS-T SLM') then
	RandomBluePool[#RandomBluePool + 1] = 'Blue SAM IRIS-T SLM'
end

ZoneSizeExclusions = {
	small = { "sa-10", "sa-11","sa-2","pantsir","tor m2" },
	medium = { "sa-10", "sa-11","pantsir"},
	redarmycamp = { "sa-10", "sa-11","sa-2","pantsir","tor m2", "sa-15" ,"red sam aaa 3","red sam aaa 4"},
	redarmycamp2 = { "sa-10", "sa-11","sa-2","pantsir","tor m2", "sa-15" ,"red sam aaa 3","red sam aaa 4"},
	redarmycamp3 = { "sa-10", "sa-2","pantsir","tor m2"},

}

if ColdWarTechEra then
	deepSwap(RandomRedPool, cwSwap)
	deepSwap(RandomBluePool, cwSwap)
end
if Era == 'Vietnam' then
	deepSwap(RandomRedPool, vnSwap)
	deepSwap(RandomBluePool, vnSwap)
end

RandomUpgradeTemplates = {
	small = { sam = 0, shorad = {0,2}, aaa = {0,2}, ground = {0,3}, armor = {0,2}, arty = {0,2}, total = {4,6}, flakChance = 15, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 20, ["Red SAM SHORAD Tor M2"] = 20 } },
    medium = { sam = {0,1}, shorad = {0,3}, aaa = {0,3}, ground = {0,3}, armor = {0,3}, arty = {0,3}, total = {5,9}, flakChance = 20, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 40, ["Red SAM SHORAD Tor M2"] = 40 } },
    big = { sam = {0,1}, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 50, flakSecondChance = 15, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
    extrabig = { sam = {1,2}, shorad = {0,5}, aaa = {0,4}, ground = {0,4}, armor = {0,4}, arty = {0,4}, total = {7,12}, flakChance = 60, flakSecondChance = 30, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 100, ["Red SAM SHORAD Tor M2"] = 100 } },
    sam = { sam = 1, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {3,5}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 90, ["Red SAM SHORAD Tor M2"] = 90 } },
    shorad = { sam = 0, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {2,4}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 20, ["Red SAM SHORAD Tor M2"] = 20 } },
    sam2 = { sam = {1,2}, shorad = {2,3}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {4,7}, flakChance = 50, flakSecondChance = 30, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
    HiddenSam = { sam = 0, shorad = {3,7}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {4,9}, flakChance = 0, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 0, ["Red SAM SHORAD Tor M2"] = 0 } },
    redarmycamp = { sam = 0, shorad = 0, aaa = 0, ground = {3,5}, armor = 0, arty = {0,5}, total = {6,8} },
    redarmycamp2 = { sam = 0, shorad = 0, aaa = {1,2}, ground = {3,5}, armor = 0, arty = {0,4}, total = {6,8}, flakChance = 0, flakSecondChance = 0, flakMax = 0 },
    redarmycamp3 = { sam = {0,2}, shorad = {0,3}, aaa = {1,3}, ground = 0, armor = 0, arty = 0, total = {6,8}, flakChance = 0, flakSecondChance = 0, flakMax = 0 },
}

RandomUpgradeTemplatesBlue = {
	small = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = 2 },
	medium = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {2,3} },
	big = { sam = {0,1}, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
	extrabig = { sam = {0,1}, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
}

RandomGroundGroups = true
RandomBlueGroups = true
AllowScriptedSupplies = AllowScriptedSupplies ~= false

if GlobalSettings.pvpEnabled == true then
	local pvpBig = UTILS.DeepCopy(RandomUpgradeTemplatesBlue.big)
	local pvpSam = { sam={0,1}, ground={0,1}, armor=1, aaa={0,1}, shorad={0,1}, total={3,3} }
	pvpBig.total = {3,3}
	PvPBaseGarrisonProfiles = {
		small=RandomUpgradeTemplatesBlue.small,
		medium=RandomUpgradeTemplatesBlue.medium,
		big=pvpBig, extrabig=pvpBig, sam=pvpSam, sam2=pvpSam,
	}
end

bc = BattleCommander:new(filepath, 10, 60)

-- BEGIN MEASURED SUBZONE ROADS
bc.subZoneRoads = {
    ["Abu Musa Island"] = {
        [1] = { [4] = 3, [5] = 3, [7] = 1, [8] = 3 },
        [2] = { [5] = 3, [8] = 3, [10] = 3 },
        [3] = { [10] = 3 },
        [4] = { [1] = 3, [5] = 3, [6] = 3, [8] = 3, [10] = 3 },
        [5] = { [1] = 3, [2] = 3, [4] = 3, [6] = 3, [8] = 3, [10] = 3 },
        [6] = { [4] = 3, [5] = 3, [7] = 1, [8] = 3, [10] = 3 },
        [7] = { [1] = 1, [6] = 1, [10] = 3 },
        [8] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [10] = 3 },
        [10] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
    },
    ["Al Ain"] = {
        [1] = { [7] = 1, [10] = 1, [11] = 1, [13] = 1 },
        [2] = { [3] = 3 },
        [3] = { [2] = 3 },
        [4] = { [5] = 3, [6] = 3, [8] = 3, [10] = 1, [12] = 1 },
        [5] = { [4] = 3, [6] = 1, [8] = 3, [12] = 1, [13] = 3 },
        [6] = { [4] = 3, [5] = 1, [8] = 3, [13] = 3 },
        [7] = { [1] = 1, [9] = 3, [11] = 3, [12] = 3 },
        [8] = { [4] = 3, [5] = 3, [6] = 3, [9] = 1, [11] = 1 },
        [9] = { [7] = 3, [8] = 1, [11] = 3 },
        [10] = { [1] = 1, [4] = 1, [7] = 1, [11] = 1, [13] = 1 },
        [11] = { [1] = 1, [7] = 3, [8] = 1, [9] = 3, [10] = 1, [13] = 1 },
        [12] = { [4] = 1, [5] = 1, [7] = 3 },
        [13] = { [1] = 1, [5] = 3, [6] = 3, [10] = 1, [11] = 1 },
    },
    ["Al Dahid"] = {
        [1] = { [2] = 1, [4] = 3, [6] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3 },
        [3] = { [2] = 1, [4] = 3, [6] = 1 },
        [4] = { [1] = 1, [2] = 3, [3] = 1, [5] = 3, [6] = 3 },
        [5] = { [2] = 3, [4] = 3, [6] = 3 },
        [6] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3 },
    },
    ["Al Dhafra"] = {
        [1] = { [7] = 3, [9] = 3, [10] = 3 },
        [2] = { [7] = 3 },
        [3] = { [7] = 3, [9] = 3, [10] = 3 },
        [4] = { [8] = 3, [9] = 3, [10] = 3 },
        [5] = { [6] = 3, [11] = 3, [12] = 3 },
        [6] = { [5] = 3, [11] = 3, [12] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [8] = 3 },
        [8] = { [1] = 1, [3] = 1, [4] = 3, [7] = 3, [9] = 3, [10] = 3 },
        [9] = { [1] = 3, [3] = 3, [4] = 3, [8] = 3, [10] = 3 },
        [10] = { [1] = 3, [3] = 3, [4] = 3, [8] = 3, [9] = 3 },
        [11] = { [5] = 3, [6] = 3, [12] = 3 },
        [12] = { [5] = 3, [6] = 3, [11] = 3 },
    },
    ["Al Dhafra-Defence"] = {
        [0] = { [1] = 1, [5] = 1 },
        [1] = { [0] = 1, [5] = 1 },
        [2] = { [3] = 1, [4] = 3, [7] = 1 },
        [3] = { [2] = 1, [4] = 3, [5] = 1, [7] = 1 },
        [4] = { [0] = 3, [1] = 3, [2] = 3, [3] = 3, [5] = 3, [7] = 3 },
        [5] = { [0] = 1, [1] = 1 },
        [7] = { [3] = 1, [4] = 3 },
    },
    ["Al Huti"] = {
        [1] = { [3] = 1, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [10] = 3 },
        [2] = { [4] = 1, [6] = 1, [9] = 1 },
        [3] = { [1] = 1, [4] = 3, [6] = 1, [9] = 3, [10] = 1 },
        [4] = { [1] = 1, [2] = 1, [3] = 3, [6] = 1, [7] = 1, [8] = 1 },
        [5] = { [1] = 3, [6] = 3, [8] = 3, [9] = 1, [10] = 3 },
        [6] = { [1] = 3, [2] = 1, [3] = 1, [4] = 1, [5] = 3, [7] = 3, [10] = 3 },
        [7] = { [1] = 3, [4] = 1, [6] = 3, [8] = 3 },
        [8] = { [1] = 1, [4] = 1, [5] = 3, [7] = 3, [9] = 1, [10] = 3 },
        [9] = { [2] = 1, [3] = 3, [5] = 1, [8] = 1 },
        [10] = { [1] = 3, [3] = 1, [5] = 3, [6] = 3, [8] = 3 },
    },
    ["Al Khatim"] = {
        [1] = { [2] = 1, [3] = 3, [4] = 1, [5] = 1, [6] = 3, [7] = 1, [9] = 1, [10] = 3, [11] = 1, [12] = 3, [13] = 1, [14] = 3 },
        [2] = { [3] = 3, [6] = 3, [7] = 1, [10] = 3, [12] = 3, [13] = 1, [14] = 1 },
        [3] = { [1] = 3, [2] = 3, [4] = 1, [6] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 1, [13] = 3, [14] = 3 },
        [4] = { [1] = 1, [2] = 1, [3] = 1, [5] = 1, [6] = 3, [7] = 3, [8] = 1, [9] = 1, [10] = 1, [11] = 3, [12] = 1, [13] = 3, [14] = 3 },
        [5] = { [1] = 1, [2] = 1, [6] = 1, [7] = 3, [8] = 1, [9] = 1, [10] = 3, [11] = 3, [12] = 1, [13] = 3, [14] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 1, [4] = 3, [5] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [13] = 3, [14] = 3 },
        [7] = { [1] = 1, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 1, [9] = 3, [10] = 3, [11] = 1, [12] = 3, [13] = 3, [14] = 3 },
        [8] = { [3] = 3, [6] = 3, [7] = 1, [10] = 3, [11] = 1, [12] = 3, [14] = 3 },
        [9] = { [3] = 3, [6] = 3, [7] = 3, [10] = 3, [12] = 3, [14] = 1 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3 },
        [11] = { [1] = 1, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 1, [9] = 1, [10] = 3, [12] = 3, [13] = 1, [14] = 3 },
        [12] = { [1] = 3, [2] = 3, [3] = 1, [4] = 1, [5] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [13] = 3, [14] = 3 },
        [13] = { [1] = 1, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 1, [10] = 3, [11] = 1, [12] = 3, [14] = 3 },
        [14] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 3, [13] = 3 },
    },
    ["Al Minhad AFB"] = {
        [1] = { [4] = 3, [5] = 3, [6] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3 },
        [2] = { [7] = 3, [8] = 1, [9] = 1, [16] = 3 },
        [3] = { [7] = 1, [8] = 3, [9] = 3, [15] = 3, [17] = 3 },
        [4] = { [1] = 3, [5] = 3, [6] = 1, [9] = 1, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3 },
        [5] = { [1] = 3, [4] = 3, [6] = 3, [10] = 3, [11] = 3, [12] = 1, [13] = 3, [14] = 3 },
        [6] = { [1] = 3, [4] = 1, [5] = 3, [10] = 3, [11] = 3, [13] = 3, [14] = 3 },
        [7] = { [2] = 3, [3] = 1, [8] = 1, [16] = 3, [17] = 1 },
        [8] = { [2] = 1, [3] = 3, [7] = 1, [9] = 3, [15] = 3, [17] = 3 },
        [9] = { [2] = 1, [3] = 3, [4] = 1, [8] = 3, [14] = 3, [15] = 3, [17] = 3 },
        [10] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3 },
        [11] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [10] = 3, [12] = 3, [13] = 3, [14] = 3 },
        [12] = { [1] = 3, [4] = 3, [5] = 1, [6] = 1, [10] = 3, [11] = 3, [13] = 1, [14] = 3 },
        [13] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [10] = 3, [11] = 3, [12] = 1, [14] = 3 },
        [14] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3 },
        [15] = { [3] = 3, [8] = 3, [9] = 3, [17] = 3 },
        [16] = { [2] = 3, [7] = 3, [17] = 1 },
        [17] = { [3] = 3, [7] = 1, [8] = 3, [9] = 3, [15] = 3, [16] = 1 },
    },
    ["Alpha"] = {
        [1] = { [2] = 1, [3] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [11] = 3, [12] = 3 },
        [2] = { [1] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [11] = 3, [12] = 3, [13] = 1 },
        [3] = { [2] = 3, [5] = 1, [6] = 1, [9] = 3, [10] = 3, [12] = 1, [13] = 1 },
        [4] = { [2] = 3, [5] = 1, [6] = 1, [9] = 3, [10] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 1, [4] = 1, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [10] = 3, [11] = 3, [13] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 1, [4] = 1, [5] = 3, [7] = 1, [9] = 3, [10] = 3, [12] = 3 },
        [7] = { [1] = 3, [2] = 3, [5] = 3, [6] = 1, [9] = 3, [10] = 3, [11] = 1, [12] = 1, [13] = 1 },
        [8] = { [1] = 3, [2] = 3, [5] = 1, [9] = 3, [10] = 3, [11] = 1 },
        [9] = { [1] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 1 },
        [10] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3, [13] = 1 },
        [11] = { [1] = 3, [2] = 3, [5] = 3, [7] = 1, [8] = 1, [9] = 3, [10] = 3, [12] = 3, [13] = 3 },
        [12] = { [1] = 3, [2] = 3, [3] = 1, [6] = 3, [7] = 1, [9] = 3, [10] = 3, [11] = 3, [13] = 3 },
        [13] = { [2] = 1, [3] = 1, [5] = 3, [9] = 1, [10] = 1, [11] = 3, [12] = 3 },
    },
    ["Bandar Lengeh"] = {
        [1] = { [3] = 3, [5] = 3, [12] = 3, [13] = 1, [14] = 3 },
        [2] = { [6] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [3] = { [1] = 3, [4] = 3, [12] = 1, [13] = 3, [14] = 3 },
        [4] = { [3] = 3, [5] = 3, [7] = 1, [12] = 3, [14] = 3 },
        [5] = { [1] = 3, [4] = 3, [12] = 3, [13] = 3, [14] = 3 },
        [6] = { [2] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [7] = { [3] = 1, [4] = 1, [9] = 1, [10] = 1, [11] = 1 },
        [8] = { [2] = 3, [6] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [9] = { [2] = 3, [6] = 3, [7] = 1, [8] = 3, [11] = 3 },
        [10] = { [2] = 3, [6] = 3, [7] = 1, [8] = 3, [11] = 3 },
        [11] = { [2] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 3 },
        [12] = { [1] = 3, [3] = 1, [4] = 3, [5] = 3, [13] = 1 },
        [13] = { [1] = 1, [3] = 3, [5] = 3, [12] = 1 },
        [14] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3 },
    },
    ["BandarAbbas"] = {
        [1] = { [2] = 1, [4] = 3, [8] = 1, [9] = 3, [15] = 3, [17] = 1 },
        [2] = { [1] = 1, [3] = 3, [4] = 3, [6] = 3, [9] = 3, [12] = 1, [13] = 1, [15] = 3, [17] = 3 },
        [3] = { [1] = 1, [2] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [12] = 1, [15] = 3, [16] = 1, [17] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [12] = 3, [13] = 1, [15] = 3, [16] = 3 },
        [5] = { [4] = 1, [11] = 1, [15] = 3 },
        [6] = { [2] = 3, [3] = 3, [4] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [15] = 3, [16] = 3, [17] = 3 },
        [7] = { [3] = 3, [4] = 3, [6] = 1, [9] = 3, [12] = 1, [13] = 3, [15] = 3, [16] = 1, [17] = 3 },
        [8] = { [1] = 1, [3] = 3, [4] = 3, [6] = 3, [9] = 3, [12] = 3, [13] = 3, [15] = 3, [16] = 1, [17] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [6] = 3, [7] = 3, [8] = 3, [10] = 1, [11] = 1, [12] = 3, [13] = 3, [15] = 3, [16] = 3, [17] = 1 },
        [10] = { [6] = 3, [9] = 1, [17] = 1 },
        [11] = { [5] = 1, [6] = 3, [9] = 1 },
        [12] = { [2] = 1, [3] = 1, [4] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [15] = 3, [17] = 1 },
        [13] = { [2] = 1, [4] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [15] = 3, [16] = 1, [17] = 1 },
        [15] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [12] = 3, [13] = 3, [16] = 3, [17] = 3 },
        [16] = { [3] = 1, [4] = 3, [6] = 3, [8] = 1, [9] = 3, [13] = 1, [15] = 3, [17] = 3 },
        [17] = { [1] = 1, [2] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 1, [12] = 1, [13] = 1, [15] = 3, [16] = 3 },
    },
    ["Charlie"] = {
        [1] = { [2] = 3, [4] = 1, [5] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3 },
        [2] = { [1] = 3, [4] = 1, [5] = 3, [6] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3 },
        [3] = { [4] = 1, [8] = 3, [9] = 3 },
        [4] = { [2] = 1, [3] = 1, [5] = 1, [7] = 3, [8] = 3, [10] = 3, [11] = 3 },
        [5] = { [1] = 3, [2] = 3, [4] = 1, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3 },
        [6] = { [2] = 3, [4] = 1, [5] = 3, [8] = 3, [10] = 3, [11] = 3 },
        [7] = { [4] = 3, [5] = 3, [9] = 3, [10] = 3, [11] = 1 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [9] = 3, [10] = 3, [11] = 1 },
        [9] = { [1] = 1, [2] = 1, [3] = 3, [7] = 3, [8] = 3 },
        [10] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [11] = 3 },
        [11] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 1, [10] = 3 },
    },
    ["ChemSite"] = {
        [1] = { [4] = 1, [5] = 1, [7] = 1, [9] = 1 },
        [2] = { [3] = 1, [4] = 1, [5] = 1, [6] = 1, [9] = 1 },
        [3] = { [2] = 1, [5] = 1, [6] = 3, [7] = 1, [8] = 1, [9] = 1 },
        [4] = { [1] = 1, [2] = 1, [6] = 3, [7] = 3, [8] = 1, [9] = 3 },
        [5] = { [1] = 1, [2] = 1, [3] = 1, [6] = 1, [7] = 1, [8] = 1 },
        [6] = { [2] = 1, [3] = 3, [4] = 3, [5] = 1, [7] = 1, [8] = 1, [9] = 1 },
        [7] = { [1] = 1, [4] = 3, [5] = 1, [6] = 1, [9] = 1 },
        [8] = { [3] = 1, [4] = 1, [5] = 1, [6] = 1 },
        [9] = { [1] = 1, [2] = 1, [3] = 1, [4] = 3, [6] = 1, [7] = 1 },
    },
    ["Convoy"] = {
        [1] = { [2] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3 },
        [3] = { [2] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [4] = { [2] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [5] = { [1] = 1, [2] = 3, [3] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [6] = { [1] = 3, [3] = 3, [4] = 3, [9] = 1, [10] = 1 },
        [7] = { [1] = 3, [3] = 3, [4] = 3, [10] = 3 },
        [8] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3 },
        [9] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 1 },
        [10] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 1, [7] = 3 },
    },
    ["Dehbarez"] = false,
    ["Delta"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [9] = 1, [10] = 3 },
        [3] = { [1] = 3, [2] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 3 },
        [4] = { [1] = 3, [2] = 3, [5] = 3, [7] = 3, [9] = 1, [10] = 3 },
        [5] = { [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 1 },
        [6] = { [1] = 3, [2] = 3, [5] = 3, [7] = 3, [8] = 1, [10] = 3 },
        [7] = { [1] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 1, [9] = 3 },
        [8] = { [1] = 3, [3] = 3, [5] = 3, [6] = 1, [7] = 1, [10] = 3 },
        [9] = { [1] = 3, [2] = 1, [3] = 1, [4] = 1, [5] = 3, [7] = 3, [10] = 3 },
        [10] = { [2] = 3, [3] = 3, [4] = 3, [5] = 1, [6] = 3, [8] = 3, [9] = 3 },
    },
    ["Echo"] = false,
    ["Factory"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 3, [5] = 1, [7] = 1, [8] = 3, [9] = 1, [10] = 3 },
        [2] = { [1] = 1, [4] = 3, [5] = 1, [6] = 1, [7] = 1, [8] = 3, [10] = 1 },
        [3] = { [1] = 1, [4] = 3, [5] = 3, [6] = 1, [8] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [5] = { [1] = 1, [2] = 1, [3] = 3, [4] = 1, [6] = 1, [7] = 3, [8] = 1, [9] = 1, [10] = 3 },
        [6] = { [2] = 1, [3] = 1, [4] = 3, [5] = 1, [7] = 1, [8] = 3, [9] = 1, [10] = 3 },
        [7] = { [1] = 1, [2] = 1, [4] = 3, [5] = 3, [6] = 1, [8] = 3, [9] = 1 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [6] = 3, [7] = 3, [9] = 3, [10] = 3 },
        [9] = { [1] = 1, [4] = 3, [5] = 1, [6] = 1, [7] = 1, [8] = 3, [10] = 1 },
        [10] = { [1] = 3, [2] = 1, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 1 },
    },
    ["Foxtrot"] = {
        [1] = { [2] = 3, [3] = 3, [5] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 1, [11] = 3, [13] = 3, [14] = 3, [15] = 1, [16] = 3 },
        [2] = { [1] = 3, [4] = 3, [5] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 1, [10] = 1, [11] = 3, [12] = 1, [13] = 3, [14] = 1, [15] = 1, [16] = 3, [17] = 3 },
        [3] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [12] = 1, [13] = 3, [14] = 1, [15] = 3, [17] = 3 },
        [4] = { [2] = 3, [3] = 3, [5] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 1, [11] = 3, [13] = 3, [14] = 1, [16] = 3, [17] = 1 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [13] = 3, [14] = 3, [15] = 3, [16] = 3 },
        [6] = { [1] = 1, [2] = 1, [3] = 3, [4] = 1, [5] = 3, [7] = 3, [8] = 3, [9] = 1, [11] = 3, [12] = 1, [13] = 3, [16] = 3, [17] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [6] = 3, [9] = 3, [10] = 3, [11] = 1, [12] = 1, [13] = 1, [14] = 3, [15] = 3, [16] = 3, [17] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [9] = 3, [10] = 3, [13] = 1, [14] = 3, [15] = 3, [16] = 1, [17] = 3 },
        [9] = { [1] = 3, [2] = 1, [3] = 3, [4] = 1, [5] = 3, [6] = 1, [7] = 3, [8] = 3, [11] = 3, [14] = 1, [15] = 1, [16] = 3, [17] = 3 },
        [10] = { [1] = 1, [2] = 1, [3] = 3, [5] = 3, [7] = 3, [8] = 3, [11] = 3, [13] = 3, [14] = 1, [16] = 3, [17] = 1 },
        [11] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [9] = 3, [10] = 3, [12] = 1, [13] = 3, [14] = 3, [15] = 3, [17] = 3 },
        [12] = { [2] = 1, [3] = 1, [4] = 1, [6] = 1, [7] = 1, [10] = 1, [11] = 1, [13] = 1, [14] = 1, [15] = 1, [16] = 1 },
        [13] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 1, [10] = 3, [11] = 3, [12] = 1, [14] = 3, [15] = 3, [16] = 3, [17] = 3 },
        [14] = { [1] = 3, [2] = 1, [3] = 1, [4] = 1, [5] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 1, [11] = 3, [12] = 1, [13] = 3, [15] = 1, [16] = 3, [17] = 3 },
        [15] = { [1] = 1, [2] = 1, [3] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 1, [11] = 3, [12] = 1, [13] = 3, [14] = 1, [16] = 3, [17] = 1 },
        [16] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [10] = 3, [12] = 1, [13] = 3, [14] = 3, [15] = 3, [17] = 3 },
        [17] = { [2] = 3, [3] = 3, [4] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 1, [11] = 3, [13] = 3, [14] = 3, [15] = 1, [16] = 3 },
    },
    ["Fuel Depo"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3, [11] = 1 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 1, [8] = 3, [9] = 3, [11] = 1, [12] = 3 },
        [3] = { [1] = 3, [2] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [4] = { [1] = 3, [2] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [5] = { [2] = 1, [3] = 3, [4] = 3, [7] = 3, [8] = 3, [12] = 3 },
        [6] = { [1] = 1, [3] = 3, [4] = 3, [7] = 3, [8] = 3, [9] = 1, [11] = 1, [12] = 3 },
        [7] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [8] = { [1] = 3, [2] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 1 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 1, [7] = 3, [8] = 3, [10] = 3, [12] = 3 },
        [10] = { [3] = 3, [4] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 1, [12] = 3 },
        [11] = { [1] = 1, [2] = 1, [3] = 3, [4] = 3, [6] = 1, [7] = 3, [8] = 3, [10] = 1, [12] = 3 },
        [12] = { [2] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [10] = 3, [11] = 3 },
    },
    ["Fujairah Intl"] = {
        [1] = { [3] = 1, [4] = 3, [7] = 1, [9] = 3 },
        [2] = { [3] = 3, [6] = 3, [7] = 3, [8] = 1, [10] = 3, [11] = 3, [14] = 1, [15] = 3, [17] = 1 },
        [3] = { [1] = 1, [2] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [15] = 3, [16] = 3 },
        [4] = { [1] = 3, [5] = 1, [9] = 3, [10] = 1 },
        [5] = { [4] = 1, [9] = 1 },
        [6] = { [2] = 3, [3] = 3, [7] = 3, [10] = 3, [11] = 3, [15] = 3, [16] = 1, [17] = 1 },
        [7] = { [1] = 1, [2] = 3, [3] = 3, [6] = 3, [8] = 3, [10] = 3, [11] = 3, [15] = 3, [16] = 3, [17] = 3 },
        [8] = { [2] = 1, [3] = 3, [7] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [15] = 3, [16] = 3, [17] = 3 },
        [9] = { [1] = 3, [4] = 3, [5] = 1 },
        [10] = { [2] = 3, [3] = 3, [4] = 1, [6] = 3, [7] = 3, [8] = 3, [15] = 3, [16] = 3, [17] = 3 },
        [11] = { [2] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [12] = 3, [13] = 3, [15] = 3, [16] = 3, [17] = 3 },
        [12] = { [5] = 1, [8] = 3, [11] = 3 },
        [13] = { [5] = 1, [8] = 3, [11] = 3 },
        [14] = { [2] = 1 },
        [15] = { [2] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3 },
        [16] = { [3] = 3, [6] = 1, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [17] = 3 },
        [17] = { [2] = 1, [6] = 1, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [16] = 3 },
    },
    ["Golf"] = {
        [1] = { [2] = 1, [3] = 1, [6] = 1, [7] = 3, [9] = 1, [10] = 1, [11] = 3, [12] = 1 },
        [2] = { [1] = 1, [5] = 1, [7] = 1, [8] = 1, [9] = 1, [11] = 1, [12] = 3 },
        [3] = { [1] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 1, [11] = 3, [12] = 1 },
        [4] = { [6] = 1, [7] = 3, [8] = 1, [9] = 1, [11] = 3, [12] = 1 },
        [5] = { [2] = 1, [3] = 1, [6] = 1, [7] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 1 },
        [6] = { [1] = 1, [3] = 1, [4] = 1, [5] = 1, [8] = 1, [9] = 3, [12] = 3 },
        [7] = { [1] = 3, [2] = 1, [3] = 1, [4] = 3, [5] = 3, [8] = 3, [9] = 3, [12] = 3 },
        [8] = { [2] = 1, [3] = 1, [4] = 1, [6] = 1, [7] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 1 },
        [9] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 3, [7] = 3, [8] = 1, [10] = 3, [11] = 3 },
        [10] = { [1] = 1, [3] = 1, [5] = 3, [8] = 3, [9] = 3, [12] = 3 },
        [11] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [8] = 3, [9] = 3, [12] = 3 },
        [12] = { [1] = 1, [2] = 3, [3] = 1, [4] = 1, [5] = 1, [6] = 3, [7] = 3, [8] = 1, [10] = 3, [11] = 3 },
    },
    ["InsurgentCamp"] = {
        [1] = { [4] = 1, [5] = 3, [10] = 1, [11] = 1 },
        [2] = { [3] = 3, [6] = 1, [8] = 3 },
        [3] = { [2] = 3, [6] = 1, [7] = 3, [12] = 3 },
        [4] = { [1] = 1, [9] = 1 },
        [5] = { [1] = 3, [11] = 1 },
        [6] = { [2] = 1, [7] = 1, [10] = 1, [12] = 1 },
        [7] = { [3] = 3, [6] = 1, [12] = 1 },
        [8] = { [2] = 3, [10] = 3, [12] = 1 },
        [9] = { [4] = 1 },
        [10] = { [1] = 1, [6] = 1, [8] = 3, [12] = 1 },
        [11] = { [1] = 1, [5] = 1 },
        [12] = { [3] = 3, [6] = 1, [7] = 1, [8] = 1, [10] = 1 },
    },
    ["Khamets"] = false,
    ["Khasab"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [6] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [9] = 1, [11] = 1 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 1 },
        [5] = { [2] = 3, [3] = 3, [4] = 3, [6] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3 },
        [7] = { [4] = 3 },
        [8] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3 },
        [9] = { [1] = 1, [2] = 1, [4] = 1, [5] = 1, [6] = 1 },
        [10] = { [1] = 3, [4] = 1, [5] = 3, [6] = 3 },
        [11] = { [1] = 3, [2] = 1, [5] = 3, [6] = 3 },
    },
    ["Khasab-Defence"] = {
        [1] = { [3] = 1, [5] = 3, [7] = 1 },
        [2] = { [3] = 3, [5] = 3, [7] = 3 },
        [3] = { [1] = 1, [2] = 3, [4] = 1, [6] = 1, [7] = 1 },
        [4] = { [3] = 1, [5] = 3, [7] = 3 },
        [5] = { [1] = 3, [2] = 3, [4] = 3, [6] = 3, [7] = 3 },
        [6] = { [3] = 1, [5] = 3, [7] = 3 },
        [7] = { [1] = 1, [2] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 3 },
    },
    ["Kish intl"] = {
        [1] = { [4] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [15] = 1, [17] = 3, [19] = 1 },
        [2] = { [3] = 3, [7] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [15] = 3, [18] = 3 },
        [3] = { [2] = 3, [5] = 1, [11] = 3, [12] = 3, [13] = 3, [18] = 1 },
        [4] = { [1] = 1, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [17] = 3 },
        [5] = { [3] = 1, [6] = 3, [7] = 3, [9] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [16] = 3, [17] = 3 },
        [6] = { [1] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [14] = 3, [15] = 3, [16] = 3, [17] = 3, [19] = 3 },
        [7] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [14] = 3, [15] = 3, [16] = 3, [17] = 3, [19] = 3 },
        [8] = { [1] = 3, [4] = 3, [6] = 1, [7] = 3, [14] = 3, [15] = 3, [16] = 3, [17] = 3, [19] = 3 },
        [9] = { [1] = 3, [5] = 3, [6] = 3, [15] = 3, [16] = 3, [17] = 3, [19] = 3 },
        [10] = { [1] = 3, [4] = 3, [6] = 3, [17] = 3, [19] = 3 },
        [11] = { [2] = 3, [3] = 3, [5] = 3, [12] = 1, [13] = 3, [14] = 3, [16] = 3, [18] = 3, [19] = 3 },
        [12] = { [1] = 1, [2] = 3, [3] = 3, [5] = 3, [11] = 1, [13] = 3, [14] = 3, [16] = 3, [18] = 3, [19] = 3 },
        [13] = { [2] = 3, [3] = 3, [5] = 3, [11] = 3, [12] = 3, [14] = 3, [15] = 3, [16] = 3, [18] = 3, [19] = 3 },
        [14] = { [2] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [11] = 3, [12] = 3, [13] = 3, [15] = 3, [17] = 3 },
        [15] = { [1] = 1, [2] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [13] = 3, [14] = 3, [19] = 3 },
        [16] = { [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3, [13] = 3, [17] = 3 },
        [17] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [14] = 3, [16] = 3, [19] = 3 },
        [18] = { [2] = 3, [3] = 1, [11] = 3, [12] = 3, [13] = 3 },
        [19] = { [1] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [15] = 3, [17] = 3 },
    },
    ["Lar"] = {
        [1] = { [2] = 1, [3] = 3, [7] = 3, [8] = 1 },
        [2] = { [1] = 1, [3] = 3, [7] = 1 },
        [3] = { [1] = 3, [2] = 3, [7] = 3 },
        [4] = { [5] = 3 },
        [5] = { [4] = 3 },
        [7] = { [1] = 3, [2] = 1, [3] = 3 },
        [8] = { [1] = 1 },
    },
    ["Lar-Defence"] = {
        [0] = { [1] = 1, [2] = 3, [3] = 3, [4] = 3 },
        [1] = { [0] = 1, [2] = 3, [3] = 3, [4] = 3 },
        [2] = { [0] = 3, [1] = 3, [3] = 3, [4] = 3 },
        [3] = { [0] = 3, [1] = 3, [2] = 3, [4] = 3 },
        [4] = { [0] = 3, [1] = 3, [2] = 3, [3] = 3 },
    },
    ["Lavan Island"] = {
        [1] = { [2] = 1, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [10] = 1 },
        [2] = { [1] = 1, [3] = 3, [6] = 3, [7] = 3 },
        [3] = { [1] = 3, [2] = 3, [5] = 1, [6] = 3, [7] = 3, [9] = 1 },
        [4] = { [5] = 3, [8] = 1, [9] = 3, [10] = 3, [13] = 3 },
        [5] = { [1] = 3, [3] = 1, [4] = 3, [7] = 3, [8] = 3, [10] = 3, [13] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [7] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [8] = 1, [9] = 3, [10] = 3 },
        [8] = { [1] = 1, [4] = 1, [5] = 3, [7] = 1, [9] = 3, [10] = 3, [13] = 3 },
        [9] = { [3] = 1, [4] = 3, [7] = 3, [8] = 3 },
        [10] = { [1] = 1, [4] = 3, [5] = 3, [7] = 3, [8] = 3 },
        [13] = { [4] = 3, [5] = 3, [8] = 3 },
    },
    ["Moradi"] = {
        [1] = { [4] = 3, [7] = 3, [8] = 1, [10] = 1, [15] = 3, [19] = 3 },
        [2] = { [10] = 3, [16] = 3 },
        [3] = { [4] = 1, [5] = 3, [6] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3, [15] = 1, [16] = 1, [20] = 1, [21] = 3 },
        [4] = { [1] = 3, [3] = 1, [5] = 1, [6] = 3, [7] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 3, [13] = 1, [15] = 3, [16] = 3, [17] = 1, [18] = 3, [19] = 3, [21] = 1 },
        [5] = { [3] = 3, [8] = 3 },
        [6] = { [3] = 3, [4] = 3, [5] = 1, [7] = 3, [8] = 3, [9] = 1, [11] = 1, [12] = 1, [14] = 1, [15] = 3, [16] = 1, [17] = 1, [18] = 1, [19] = 3, [20] = 1, [21] = 1 },
        [7] = { [1] = 3, [2] = 1, [4] = 3, [6] = 3, [10] = 3, [11] = 3, [13] = 1, [14] = 3, [16] = 3, [17] = 1, [18] = 1, [19] = 3 },
        [8] = { [1] = 1, [3] = 3, [5] = 3, [6] = 3, [7] = 1, [9] = 3, [10] = 3, [11] = 3, [12] = 1, [15] = 3, [16] = 1, [20] = 1, [21] = 3 },
        [9] = { [3] = 1, [8] = 3 },
        [10] = { [1] = 1, [2] = 3, [3] = 3, [4] = 3, [7] = 3, [8] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [15] = 3, [16] = 1, [17] = 3, [18] = 3, [19] = 3 },
        [11] = { [1] = 1, [3] = 3, [4] = 3, [5] = 1, [6] = 1, [7] = 3, [8] = 3, [9] = 1, [10] = 3, [12] = 3, [13] = 1, [14] = 3, [15] = 3, [16] = 3, [17] = 3, [18] = 3, [19] = 3, [21] = 3 },
        [12] = { [4] = 3, [10] = 3, [11] = 3, [15] = 1, [16] = 3, [19] = 1 },
        [13] = { [10] = 3 },
        [14] = { [1] = 1, [2] = 1, [6] = 1, [7] = 3, [10] = 3, [11] = 3, [12] = 1, [15] = 3, [16] = 3, [18] = 1, [19] = 1 },
        [15] = { [1] = 3, [2] = 1, [4] = 3, [6] = 3, [7] = 1, [8] = 3, [10] = 3, [11] = 3, [12] = 1, [13] = 1, [14] = 3, [16] = 3, [17] = 1, [18] = 1, [19] = 3 },
        [16] = { [1] = 1, [2] = 3, [3] = 1, [4] = 3, [6] = 1, [7] = 3, [8] = 1, [10] = 1, [11] = 3, [12] = 3, [13] = 1, [14] = 3, [15] = 3, [17] = 1, [18] = 3, [19] = 3 },
        [17] = { [7] = 1, [10] = 3, [11] = 3, [16] = 1 },
        [18] = { [4] = 3, [10] = 3, [11] = 3, [15] = 1, [16] = 3, [19] = 1 },
        [19] = { [1] = 3, [2] = 1, [4] = 3, [6] = 3, [7] = 3, [10] = 3, [11] = 3, [12] = 1, [13] = 1, [14] = 1, [15] = 3, [16] = 3, [17] = 1, [18] = 1 },
        [20] = { [3] = 1, [8] = 1 },
        [21] = { [3] = 3, [4] = 1, [5] = 1, [6] = 1, [8] = 3, [11] = 3, [20] = 1 },
    },
    ["Oil Fields"] = false,
    ["Paregaan"] = {
        [1] = { [2] = 1, [3] = 3, [4] = 1, [6] = 3, [7] = 3, [8] = 1, [9] = 1, [10] = 1 },
        [2] = { [1] = 1, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3 },
        [3] = { [1] = 3, [2] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [4] = { [1] = 1, [5] = 1, [6] = 3, [8] = 3, [9] = 1 },
        [5] = { [1] = 1, [2] = 1, [3] = 3, [4] = 1, [6] = 3, [7] = 3, [8] = 3, [10] = 1 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [7] = { [1] = 3, [2] = 3, [5] = 3, [6] = 3, [9] = 3, [10] = 3 },
        [8] = { [1] = 1, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [9] = 3, [10] = 1 },
        [9] = { [1] = 1, [3] = 3, [4] = 1, [6] = 3, [7] = 3, [8] = 3, [10] = 1 },
        [10] = { [1] = 1, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 1, [9] = 1 },
    },
    ["Qeshm Island"] = {
        [1] = { [3] = 3, [10] = 3 },
        [2] = { [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 1, [15] = 3, [16] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [12] = 3, [13] = 3, [15] = 3, [16] = 3 },
        [4] = { [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 1, [15] = 3, [16] = 3 },
        [5] = { [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 3, [13] = 1, [15] = 3, [16] = 3 },
        [6] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [15] = 1, [16] = 1 },
        [7] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [15] = 3, [16] = 1 },
        [8] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 1, [15] = 3, [16] = 3 },
        [9] = { [2] = 3, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 1, [15] = 3, [16] = 3 },
        [10] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 1, [13] = 1, [15] = 3, [16] = 3 },
        [11] = { [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [12] = 3, [13] = 3, [15] = 3, [16] = 3 },
        [12] = { [2] = 3, [3] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 1, [11] = 3, [15] = 3, [16] = 3 },
        [13] = { [2] = 1, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 1, [10] = 1, [11] = 3, [15] = 3, [16] = 3 },
        [15] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3 },
        [16] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 1, [7] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3 },
    },
    ["Qeshm-Island-Defence"] = {
        [1] = { [2] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [2] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 1 },
        [3] = { [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [4] = { [2] = 3, [3] = 3, [5] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 1, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [9] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [12] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [12] = 1 },
        [12] = { [1] = 3, [2] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 1 },
    },
    ["Radio Tower"] = {
        [1] = { [4] = 1 },
        [2] = { [5] = 1 },
        [3] = { [4] = 1 },
        [4] = { [1] = 1, [3] = 1, [5] = 1, [6] = 1, [7] = 1, [9] = 1, [11] = 1 },
        [5] = { [2] = 1, [4] = 1, [9] = 1, [11] = 1 },
        [6] = { [4] = 1, [9] = 1 },
        [7] = { [4] = 1 },
        [9] = { [4] = 1, [5] = 1, [6] = 1 },
        [11] = { [4] = 1, [5] = 1 },
    },
    ["Ramp-Kongo"] = false,
    ["Ras Al Khaimah"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [9] = 3, [11] = 3, [15] = 3, [16] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 1, [5] = 3, [7] = 3, [9] = 3, [11] = 1, [16] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [7] = 3, [9] = 3, [11] = 3, [15] = 3, [16] = 3 },
        [4] = { [1] = 3, [2] = 1, [3] = 3, [5] = 3, [7] = 3, [11] = 3, [15] = 3, [16] = 3 },
        [5] = { [1] = 3, [2] = 3, [4] = 3, [7] = 3, [9] = 3, [11] = 3, [15] = 3, [16] = 3 },
        [6] = { [8] = 3, [9] = 3, [13] = 3, [14] = 3, [17] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [11] = 3, [15] = 3, [16] = 3 },
        [8] = { [6] = 3, [9] = 3, [13] = 3, [14] = 3, [17] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [5] = 3, [6] = 3, [8] = 3, [13] = 1, [14] = 3, [15] = 3, [16] = 3, [17] = 3 },
        [11] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [15] = 3, [16] = 3 },
        [13] = { [6] = 3, [8] = 3, [9] = 1, [14] = 3, [17] = 3 },
        [14] = { [6] = 3, [8] = 3, [9] = 3, [13] = 3, [17] = 1 },
        [15] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [9] = 3, [11] = 3, [16] = 3 },
        [16] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [9] = 3, [11] = 3, [15] = 3 },
        [17] = { [6] = 3, [8] = 3, [9] = 3, [13] = 3, [14] = 1 },
    },
    ["Samathe"] = {
        [8] = { [1] = 1, [2] = 1, [5] = 1, [7] = 1, [9] = 1, [10] = 1, [13] = 1 },
        [11] = { [1] = 1, [2] = 1, [5] = 1, [7] = 1, [9] = 1, [10] = 1, [13] = 1 },
        [14] = { [1] = 1, [5] = 1, [6] = 1, [7] = 1, [9] = 1, [10] = 1, [12] = 1 },
    },
    ["SecretTechFacility"] = {
        [1] = { [3] = 1 },
        [2] = { [4] = 1 },
        [3] = { [1] = 1, [2] = 1, [4] = 1 },
        [4] = { [2] = 1 },
    },
    ["Sharjah"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 3, [6] = 1, [11] = 1, [12] = 3, [13] = 3, [15] = 1 },
        [2] = { [1] = 1, [3] = 1, [4] = 1, [11] = 1, [12] = 1, [13] = 3 },
        [3] = { [1] = 1, [2] = 1, [4] = 1, [6] = 1, [11] = 1, [12] = 1, [13] = 3 },
        [4] = { [1] = 3, [2] = 1, [3] = 1, [5] = 3, [6] = 1, [10] = 3, [11] = 3, [15] = 3 },
        [5] = { [4] = 3, [12] = 1, [13] = 3 },
        [6] = { [1] = 1, [3] = 1, [4] = 1, [12] = 1, [13] = 3 },
        [7] = { [14] = 1 },
        [8] = { [15] = 1 },
        [10] = { [4] = 3, [5] = 1, [11] = 1, [12] = 1, [13] = 3, [15] = 1 },
        [11] = { [1] = 1, [2] = 1, [3] = 1, [4] = 3, [10] = 1, [12] = 1, [13] = 3 },
        [12] = { [1] = 3, [2] = 1, [3] = 1, [5] = 1, [6] = 1, [10] = 1, [11] = 1, [13] = 1, [15] = 1 },
        [13] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [10] = 3, [11] = 3, [12] = 1, [15] = 3 },
        [14] = { [7] = 1 },
        [15] = { [1] = 1, [4] = 3, [8] = 1, [10] = 1, [12] = 1, [13] = 3 },
    },
    ["Sharjah-Defence"] = false,
    ["Sirri Island"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 1 },
        [2] = { [1] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [3] = { [1] = 3, [2] = 1, [4] = 3, [5] = 3, [7] = 3, [8] = 1, [9] = 1, [10] = 1, [11] = 1, [12] = 1 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 1, [7] = 3, [9] = 3, [10] = 1 },
        [6] = { [1] = 3, [2] = 3, [4] = 3, [5] = 1, [7] = 3, [9] = 3, [12] = 1 },
        [7] = { [1] = 3, [2] = 1, [3] = 3, [4] = 1, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [8] = { [1] = 3, [2] = 1, [3] = 1, [4] = 3, [7] = 3, [10] = 1, [12] = 1 },
        [9] = { [1] = 3, [2] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [12] = 1 },
        [10] = { [1] = 3, [2] = 3, [3] = 1, [4] = 3, [5] = 1, [7] = 3, [8] = 1, [11] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 1, [4] = 3, [6] = 1, [7] = 3, [10] = 3, [12] = 1 },
        [12] = { [1] = 3, [2] = 3, [3] = 1, [4] = 3, [6] = 1, [7] = 3, [8] = 1, [9] = 1 },
        [13] = { [1] = 1 },
    },
    ["Sunny"] = false,
    ["TankFactory"] = {
        [1] = { [2] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [14] = 3 },
        [2] = { [1] = 1, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [14] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 1, [5] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 1, [14] = 1 },
        [4] = { [1] = 3, [2] = 3, [5] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 1, [12] = 3 },
        [5] = { [1] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [14] = 3 },
        [6] = { [1] = 3, [2] = 3, [5] = 3, [7] = 1, [8] = 3, [9] = 1, [10] = 3, [12] = 1 },
        [7] = { [1] = 1, [2] = 3, [4] = 1, [5] = 3, [6] = 1, [8] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 1, [14] = 1 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 1, [14] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 1, [4] = 1, [5] = 3, [6] = 1, [7] = 1, [8] = 3, [10] = 3, [11] = 3, [12] = 1, [14] = 1 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3, [14] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [5] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [12] = 3, [14] = 1 },
        [12] = { [1] = 3, [2] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 1, [7] = 1, [8] = 3, [9] = 1, [10] = 3, [11] = 3, [13] = 1, [14] = 1 },
        [13] = { [8] = 1, [12] = 1 },
        [14] = { [1] = 3, [2] = 3, [5] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 1, [12] = 1 },
    },
    ["Tunb Defence"] = {
        [2] = { [3] = 1, [4] = 1, [9] = 1 },
        [3] = { [2] = 1, [6] = 1, [7] = 1, [8] = 1 },
        [4] = { [2] = 1, [5] = 1, [6] = 1, [7] = 1 },
        [5] = { [4] = 1, [9] = 1 },
        [6] = { [3] = 1, [4] = 1 },
        [7] = { [3] = 1, [4] = 1, [9] = 1 },
        [8] = { [3] = 1, [9] = 1 },
        [9] = { [2] = 1, [5] = 1, [7] = 1, [8] = 1 },
    },
    ["Tunb Island AFB"] = {
        [1] = { [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [12] = 1, [13] = 3, [14] = 3 },
        [2] = { [3] = 1, [8] = 3, [10] = 3, [11] = 1, [12] = 1 },
        [3] = { [2] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [13] = 3, [14] = 3 },
        [4] = { [7] = 1, [8] = 3, [9] = 1, [15] = 3 },
        [5] = { [1] = 3, [3] = 3, [7] = 1, [8] = 3, [10] = 3, [12] = 3, [13] = 1, [15] = 1 },
        [6] = { [1] = 3, [3] = 3, [5] = 1, [7] = 1, [8] = 3, [9] = 1, [10] = 3, [12] = 1, [13] = 1, [14] = 3, [15] = 1 },
        [7] = { [1] = 3, [3] = 3, [4] = 1, [5] = 1, [8] = 3, [9] = 1, [10] = 3, [12] = 3, [15] = 1 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [15] = 3 },
        [9] = { [4] = 1, [6] = 1, [8] = 3, [11] = 1, [12] = 1, [15] = 1 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [13] = 3, [14] = 3, [15] = 1 },
        [11] = { [2] = 1, [8] = 3, [9] = 1 },
        [12] = { [1] = 1, [2] = 1, [5] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 1, [13] = 3, [14] = 3 },
        [13] = { [1] = 3, [3] = 3, [5] = 1, [6] = 1, [7] = 1, [8] = 3, [10] = 3, [12] = 3, [14] = 3, [15] = 1 },
        [14] = { [1] = 3, [3] = 3, [6] = 3, [8] = 3, [10] = 3, [12] = 3, [13] = 3 },
        [15] = { [4] = 3, [5] = 1, [6] = 1, [7] = 1, [8] = 3, [9] = 1, [10] = 1, [13] = 1 },
    },
}
bc.zoneHasRoad = {
    ["Abu Musa Island"] = true,
    ["Al Ain"] = true,
    ["Al Dahid"] = true,
    ["Al Dhafra"] = true,
    ["Al Dhafra-Defence"] = true,
    ["Al Huti"] = true,
    ["Al Khatim"] = true,
    ["Al Minhad AFB"] = true,
    ["Alpha"] = true,
    ["Bandar Lengeh"] = true,
    ["BandarAbbas"] = true,
    ["Charlie"] = true,
    ["ChemSite"] = true,
    ["Convoy"] = true,
    ["Dehbarez"] = false,
    ["Delta"] = true,
    ["Echo"] = false,
    ["Factory"] = true,
    ["Foxtrot"] = true,
    ["Fuel Depo"] = true,
    ["Fujairah Intl"] = true,
    ["Golf"] = true,
    ["InsurgentCamp"] = true,
    ["Khamets"] = false,
    ["Khasab"] = true,
    ["Khasab-Defence"] = true,
    ["Kish intl"] = true,
    ["Lar"] = true,
    ["Lar-Defence"] = true,
    ["Lavan Island"] = true,
    ["Moradi"] = true,
    ["Oil Fields"] = false,
    ["Paregaan"] = true,
    ["Qeshm Island"] = true,
    ["Qeshm-Island-Defence"] = true,
    ["Radio Tower"] = false,
    ["Ramp-Kongo"] = false,
    ["Ras Al Khaimah"] = true,
    ["Samathe"] = false,
    ["SecretTechFacility"] = true,
    ["Sharjah"] = true,
    ["Sharjah-Defence"] = true,
    ["Sirri Island"] = true,
    ["Sunny"] = false,
    ["TankFactory"] = true,
    ["Tunb Defence"] = true,
    ["Tunb Island AFB"] = true,
}
bc.subZoneRoadPoints = {
    ["Abu Musa Island-10"] = { x = -31360.102413442, z = -123341.7815515, distance = 164.14668229986017 },
    ["Al Dhafra-1"] = { x = -210067.60003325, z = -173382.83492195001, distance = 1059.671664023195 },
    ["Al Dhafra-3"] = { x = -211111.72418692001, z = -172066.84079774001, distance = 1021.260195474946 },
    ["Al Dhafra-Defence-0"] = { x = -195108.82337001001, z = -168583.96780382001, distance = 1071.9440553103377 },
    ["Al Dhafra-Defence-3"] = { x = -196977.4444634, z = -168855.51561045999, distance = 1117.8516697976713 },
    ["Al Dhafra-Defence-7"] = { x = -198121.30434182001, z = -165598.38430562001, distance = 1227.361400970706 },
    ["Al Khatim-1"] = { x = -210061.78828753001, z = -125546.62969142001, distance = 1238.6041256235433 },
    ["Al Khatim-2"] = { x = -210590.60017639, z = -124437.29732235, distance = 1693.1524256966159 },
    ["Al Khatim-4"] = { x = -210843.80500761, z = -123906.12864232001, distance = 1036.8821483712384 },
    ["Al Khatim-5"] = { x = -210467.65924538, z = -124695.20066618, distance = 1137.4535675948721 },
    ["Al Khatim-8"] = { x = -210260.02353542999, z = -125130.77524711, distance = 1534.2885065665937 },
    ["Al Khatim-9"] = { x = -211030.32720326001, z = -123322.83416470001, distance = 1582.752461125712 },
    ["Al Minhad AFB-6"] = { x = -125353.83225343, z = -88711.052134665995, distance = 1163.6450843294663 },
    ["ChemSite-7"] = { x = -64215.701229478997, z = 7744.1932715250996, distance = 1009.0253675385086 },
    ["Lar-Defence-0"] = { x = 167855.15357625001, z = -189642.63354017999, distance = 195.6515257452416 },
    ["Lavan Island-13"] = { x = 74633.074270344994, z = -286169.14246785, distance = 9.8203661624417027 },
    ["Moradi-1"] = { x = 51946.882467533003, z = -86800.596437354005, distance = 1534.3183165970315 },
    ["Moradi-12"] = { x = 49989.78724446, z = -86732.122645659998, distance = 1562.7216584680482 },
    ["Moradi-13"] = { x = 52225.290908305004, z = -90211.864508700994, distance = 2974.2321764196895 },
    ["Moradi-14"] = { x = 49091.708826340997, z = -86476.594085275996, distance = 1064.6621031247041 },
    ["Moradi-17"] = { x = 51813.024572269002, z = -88624.167020784007, distance = 2442.551560182118 },
    ["Moradi-18"] = { x = 49193.543014048002, z = -86557.773162330996, distance = 2347.0943284034938 },
    ["Moradi-2"] = { x = 52229.374935127002, z = -90232.356138018004, distance = 1719.7193884306068 },
    ["Moradi-21"] = { x = 46066.301227734002, z = -90035.031380895001, distance = 1152.5082838696869 },
    ["Moradi-5"] = { x = 46092.398392764997, z = -90194.272969897997, distance = 2296.9991670040126 },
    ["Moradi-6"] = { x = 48820.490208625997, z = -85809.307700871999, distance = 1092.5926919232754 },
    ["Moradi-9"] = { x = 45947.716248024, z = -89300.980674275997, distance = 1712.1533338526413 },
    ["Paregaan-1"] = { x = 204246.52683985, z = 3702.9421870253, distance = 1061.2558244417239 },
    ["Paregaan-5"] = { x = 204424.87199414, z = 4226.5578254767997, distance = 1013.5824021148705 },
    ["Qeshm Island-15"] = { x = 65581.468115942, z = -31687.547218135001, distance = 169.15771322876301 },
    ["Qeshm Island-16"] = { x = 65737.89232015, z = -31499.509273444, distance = 141.8441305311504 },
    ["Ras Al Khaimah-11"] = { x = -61228.802957925, z = -31345.534935445001, distance = 103.72742481620935 },
    ["Ras Al Khaimah-13"] = { x = -60039.738707976998, z = -29925.970171403998, distance = 66.996751251503269 },
    ["Ras Al Khaimah-14"] = { x = -61118.257425452, z = -29084.369093510999, distance = 46.78010483354516 },
    ["Ras Al Khaimah-15"] = { x = -62565.125483559001, z = -31359.563312558999, distance = 16.37642772640331 },
    ["Ras Al Khaimah-16"] = { x = -61447.174961999001, z = -32337.999674014001, distance = 18.271493636532522 },
    ["Ras Al Khaimah-17"] = { x = -61807.721622404002, z = -29570.654767339998, distance = 57.05030885043432 },
    ["Sharjah-2"] = { x = -90317.233176645997, z = -73923.008972548996, distance = 1307.8099893253034 },
    ["Sharjah-5"] = { x = -89194.816977494003, z = -72376.881994459996, distance = 1365.2388438313201 },
    ["Sharjah-6"] = { x = -90305.754704979001, z = -73898.082444610001, distance = 1095.2861672500112 },
    ["TankFactory-14"] = { x = 104991.91912814, z = 84767.654982680993, distance = 2038.2779558939435 },
    ["TankFactory-3"] = { x = 106121.67558089001, z = 84349.398400292994, distance = 1296.4329028867337 },
    ["TankFactory-4"] = { x = 104517.48396311, z = 84968.298230094006, distance = 1606.0544040304828 },
    ["TankFactory-6"] = { x = 105432.83056508, z = 84600.754000490997, distance = 1372.3260740592673 },
    ["TankFactory-7"] = { x = 107372.67031863, z = 83766.947684183004, distance = 1029.7219050051915 },
}
-- END MEASURED SUBZONE ROADS
bc:setCarrierNavigationPassage("CVN72_AREA_TRANSITION_3", {
	CVN72_AREA_KISH = 1, CVN72_AREA_ABU_MUSA = 1, CVN72_AREA_TRANSITION_2 = 1,
	CVN72_AREA_BANDAR = 2, CVN72_AREA_KHASAB = 2, CVN72_AREA_AL_AIEN = 2,
}, "CVN72_AREA_TRANSITION_2")
if RankingSystem then
bc.rankFile = (lfs and (lfs.writedir()..'Missions/Saves/Foothold_Ranks.lua')) or 'Foothold_Ranks.lua'
env.info('Foothold - Rank file path: '..bc.rankFile)
end
Hunt = GlobalSettings.pvpEnabled ~= true

zones = {
	redcarrier = ZoneCommander:new({facility='carrier', isHeloSpawn=Era ~= 'Vietnam' and true or nil, zone='Red Carrier', side=1, level=25, upgrades=upgrades.reDcarrier, crates={}, flavorText=flavor.redcarrier}),
    aldhafra = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Al Dhafra', size='big', side= StartNormal and 2 or 1, level=20, upgrades=upgrades.airfield, crates={}, flavorText=flavor.aldhafra,customSuspendNmRed = 80}),
    alhuti = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Al Huti', size='small', side=1, level=25, upgrades=upgrades.farp2, crates={}, flavorText=flavor.alhuti}),
    alain = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Al Ain', size='big', side=1, level=25, upgrades=upgrades.AlAin, crates={}, flavorText=flavor.alain}),
    fujairah = ZoneCommander:new({facility='airbase', isHeloSpawn=true, zone='Fujairah Intl', size='big', side=1, level=25, upgrades=upgrades.farp, crates={}, flavorText=flavor.fujairah}),
    minhad = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Al Minhad AFB', size='big', side=1, level=25, upgrades=upgrades.Minhad, crates={}, flavorText=flavor.minhad}),
    sharjah = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Sharjah', size='big', side=1, level=25, upgrades=upgrades.Sharjah, crates={}, flavorText=flavor.sharjah}),
    khaimah = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Ras Al Khaimah', size='big', side=1, level=25, upgrades=upgrades.regularzone, crates={}, flavorText=flavor.khaimah}),
    alpha = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Alpha', size='small', side=1, level=25, upgrades=upgrades.regularzone, crates={}, flavorText=flavor.alpha}),
    khasab = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Khasab', size='big', side=1, level=25, upgrades=upgrades.Khasab, crates={}, flavorText=flavor.khasab}),
    charlie = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Charlie', size='small', side=1, level=25, upgrades=upgrades.Charlie, crates={}, flavorText=flavor.charlie}),
    convoy = ZoneCommander:new({facility='none', zone='Convoy', size='small', side=1, level=25, upgrades=upgrades.convoy, crates={}, flavorText=flavor.convoy}),
    bandarabbas = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='BandarAbbas', size='extrabig', side=1, level=25, upgrades=upgrades.Bandarabbas, crates={}, flavorText=flavor.bandarabbas}),
    radio = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Radio Tower', size='medium', side=1, level=25, upgrades=upgrades.RadioTower, crates={}, flavorText=flavor.radio}),
    dehbarez = ZoneCommander:new({facility='none', zone='Dehbarez', size='medium', side=1, level=25, upgrades=upgrades.regularzone, crates={}, flavorText=flavor.dehbarez}),
    abumusa = ZoneCommander:new({facility='airbase', isHeloSpawn=true, zone='Abu Musa Island', size='big', side=1, level=25, upgrades=upgrades.regularzone, crates={}, flavorText=flavor.abumusa}),
    sirri = ZoneCommander:new({facility='airbase', isHeloSpawn=true, zone='Sirri Island', size='medium', side=1, level=25, upgrades=upgrades.regularzone, crates={}, flavorText=flavor.sirri}),
    tunbisland = ZoneCommander:new({facility='airbase', isHeloSpawn=true, zone='Tunb Island AFB', size='small', side=1, level=25, upgrades=upgrades.regularzoneAFB, crates={}, flavorText=flavor.tunbisland}),
    moradi = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Moradi', size='big', side=1, level=25, upgrades=upgrades.farp, crates={}, flavorText=flavor.moradi}),
    lavan = ZoneCommander:new({facility='airbase', isHeloSpawn=true, zone='Lavan Island', size='big', side=1, level=25, upgrades=upgrades.regularzoneLavan, crates={}, flavorText=flavor.lavan}),
   
    bandarlengeh = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Bandar Lengeh', size='big', side=1, level=25, upgrades=upgrades.Lengeh, crates={}, flavorText=flavor.bandarlengeh}),
    delta = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Delta', size='medium', side=1, level=25, upgrades=upgrades.farp, crates={}, flavorText=flavor.delta}),

	factory = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Factory', side=1, level=20, upgrades=upgrades.regularzoneFactory, crates={}, flavorText=flavor.factory, income=2}),
	golf = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Golf', size='medium', side=1, level=20, upgrades=upgrades.Golf, crates={}, flavorText=flavor.golf}),
	oilfields = ZoneCommander:new({facility='none', zone='Oil Fields', side=1, level=20, upgrades=upgrades.farpOilFields, crates={}, flavorText=flavor.oilfields, income=2}),
	foxtrot = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Foxtrot', size='medium', side=1, level=20, upgrades=upgrades.Foxtrot, crates={}, flavorText=flavor.foxtrot}),
	samathe = ZoneCommander:new({facility='farp', isPlaneSpawn=true, isHeloSpawn=true, zone='Samathe', size='big', side=1, level=20, upgrades=upgrades.specialSAMSamathe, crates={}, flavorText=flavor.samathe}),
	paregaan = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Paregaan', size='big', side=1, level=20, upgrades=upgrades.regularzoneParegaan, crates={}, flavorText=flavor.paregaan}),
	sunny = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Sunny', size='small', side=1, level=20, upgrades=upgrades.farp, crates={}, flavorText=flavor.sunny}),
	khamets = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Khamets', size='small', side=1, level=20, upgrades=upgrades.regularzone, crates={}, flavorText=flavor.khamets}),
	rampkongo = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Ramp-Kongo', size='big', side=1, level=20, upgrades=upgrades.farpkongo, crates={}, flavorText=flavor.rampkongo}),
    lar = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Lar', size='extrabig', side= StartNormal and 1 or 2, level=20, upgrades=upgrades.specialLar, crates={}, flavorText=flavor.lar, income=2}),
	
	    
    qeshmisland = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Qeshm Island', size='extrabig', side=1, level=20, upgrades=upgrades.specialSAM2, crates={}, flavorText=flavor.qeshmisland}),
    echo = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Echo', size='medium', side=1, level=25, upgrades=upgrades.farp3, crates={}, flavorText=flavor.echo}),

	
    kish = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Kish intl', size='big', side=1, level=25, upgrades=upgrades.kishFixed, crates={}, flavorText=flavor.kish}),
    alkhatim = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Al Khatim', size='small', side=1, level=25, upgrades=upgrades.Khatim, crates={}, flavorText=flavor.alkhatim}),
    dahid = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Al Dahid', size='small', side=1, level=25, upgrades=upgrades.farp3, crates={}, flavorText=flavor.dahid}),
    insurgentcamp = ZoneCommander:new({facility='none', zone='InsurgentCamp', side=1,size='shorad', level=25, upgrades=upgrades.InsurgentCampmission, crates={}, flavorText=flavor.insurgentcamp, income=0.3}),
    chemsite = ZoneCommander:new({facility='none', zone='ChemSite', side=1, level=25, upgrades=upgrades.mission3, crates={}, flavorText=flavor.ChemSite, income=0.3}),
    secrettechfacility = ZoneCommander:new({facility='none', zone='SecretTechFacility', side=1, level=25, upgrades=upgrades.mission4, crates={}, flavorText=flavor.secrettechfacility, income=0.5}),
    fueldepo = ZoneCommander:new({facility='none', zone='Fuel Depo', side=1, level=25, upgrades=upgrades.mission2, crates={}, flavorText=flavor.fueldepo, income=0.5}),
	tankfactory = ZoneCommander:new({facility='none', zone='TankFactory', side=1, level=25, upgrades=upgrades.mission5Fixed, crates={}, flavorText=flavor.tankfactory, income=0.4}),
	scudcity = ZoneCommander:new({facility='none', zone='Scud City', side=1, level=25, upgrades=upgrades.scudcity, crates={}, flavorText=flavor.scudcity,NeutralAtStart=true,Popup=true}),
	
	dhafradefence = ZoneCommander:new({facility='none', zone='Al Dhafra-Defence',size='sam', side=1, level=25, upgrades=upgrades.specialLarSAM, crates={}, flavorText=flavor.dhafradefence,NeutralAtStart=true,Popup=true}),
	khasabdefence = ZoneCommander:new({facility='none', zone='Khasab-Defence', side=1, size='sam', level=25, upgrades=upgrades.farp, crates={}, flavorText=flavor.khasabdefence}),
	sharjadefence = ZoneCommander:new({facility='none', zone='Sharjah-Defence', size='sam', side=1, level=25, upgrades=upgrades.SharjahDefencefixed, crates={}, flavorText=flavor.sharjadefence}),
	lardefence = ZoneCommander:new({facility='none', zone='Lar-Defence', side=1, level=25, upgrades=upgrades.specialLarSAM, crates={}, flavorText=flavor.lardefence}),
	qeshmislanddefence = ZoneCommander:new({facility='none', zone='Qeshm-Island-Defence', size='sam2', side=1, level=25, upgrades=upgrades.specialSAM2fixed, crates={}, flavorText=flavor.qeshmislanddefence}),
	tunbdefence = ZoneCommander:new({facility='none', zone='Tunb Defence', side=1, size='sam', level=25, upgrades=upgrades.farp, crates={}, flavorText=flavor.tunbdefence}),

	hidden = ZoneCommander:new({facility='none', zone='Hidden', side=0, level=20, upgrades=upgrades.HiddenGroup, crates={}, flavorText=flavor.hidden, NeutralAtStart=true}),
	hiddenewrnetwork = ZoneCommander:new({facility='none', zone='Hidden1', side=1, level=25, upgrades=upgrades.Hidden1GroupEWR, crates={}, flavorText=flavor.hiddenewrnetwork}),
	hiddenminhadmission = ZoneCommander:new({facility='none', zone='HiddenMinhadMission', side=0, level=20, upgrades=upgrades.HiddenMinhadMission, crates={}, flavorText=flavor.hiddenminhadmission,NeutralAtStart=true}),
	hiddensharjahmission = ZoneCommander:new({facility='none', zone='HiddenSharjahMission', side=0, level=20, upgrades=upgrades.HiddenSharjahMission, crates={}, flavorText=flavor.hiddensharjahmission,NeutralAtStart=true}),
	hiddenkhaimahmission = ZoneCommander:new({facility='none', zone='HiddenKhaimahMission', side=0, level=20, upgrades=upgrades.HiddenKhaimahMission, crates={}, flavorText=flavor.hiddenkhaimahmission,NeutralAtStart=true}),
	hidden2 = ZoneCommander:new({facility='none', zone='Hidden2', side=1, level=20, size='HiddenSam', upgrades=upgrades.Hidden2Group, crates={}, flavorText=flavor.hidden2,NeutralAtStart=true}),
	hiddenmoradiqeshmmission = ZoneCommander:new({facility='none', zone='HiddenMoradiQeshmMission', side=0, level=20, upgrades=upgrades.HiddenMoradiQeshmMission, crates={}, flavorText=flavor.hiddenmoradiqeshmmission,NeutralAtStart=true}),
	hidden4 = ZoneCommander:new({facility='none', zone='Hidden4', side=0, level=20,size='HiddenSam', upgrades=upgrades.Hidden4Group, crates={}, flavorText=flavor.hidden4,NeutralAtStart=true}),
	hiddenwaters = ZoneCommander:new({facility='none', zone='HiddenWaters', side=1, level=20, upgrades=upgrades.reDcarrierhidden, crates={}, flavorText=flavor.hiddenwaters,NeutralAtStart=true,Popup=true}),

    insurgencygridcn76 = ZoneCommander:new({facility='none', zone='Insurgency Grid CN76', size=(math.random(1,2) == 1 and 'redarmycamp' or 'redarmycamp2'), side=1, level=20, upgrades=upgrades.farp, crates={}, flavorText=flavor.insurgencygridcn76,NeutralAtStart=true,Popup=true}),
    insurgencygridcq37 = ZoneCommander:new({facility='none', zone='Insurgency Grid CQ37', size=(math.random(1,2) == 1 and 'redarmycamp' or 'redarmycamp2'), side=1, level=20, upgrades=upgrades.farp, crates={}, flavorText=flavor.insurgencygridcq37,NeutralAtStart=true,Popup=true}),

}
local pvpVictoryZones, pvpStartingOwners, pvpStartingTerritoryOrder

if GlobalSettings.pvpEnabled == true then
	zones.hiddenewrnetwork.isHidden = true
	zones.blueEwr = ZoneCommander:new({facility='none', zone='HiddenBlueEWR', side=2, level=10,
		upgrades={blue={'Blue EWR Fixed Pvp', 'Blue EWR Fixed Pvp-1', 'Blue EWR Fixed Pvp-2', 'Blue EWR Fixed Pvp-3', 'Blue EWR Fixed Pvp-4', 'Blue EWR Fixed Pvp-5', 'Blue EWR Fixed Pvp-6'}, red={}},
		crates={}, isHidden=true})
end

if ColdWarTechEra then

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
	
else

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

function CasAltitude() return math.random(10,25)*1000 end
function CapAltitude() return math.random(22,32)*1000 end
function SeadAltitude() return math.random(25,33)*1000 end
function RunwayStrikeAltitude() return math.random(23,28)*1000 end

zones.bandarabbas:addGroups({
	-- Attack missions
	DirectorCapability:new({name='bandar-attack-Qeshm-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Qeshm Island', Altitude = CapAltitude()}),
	DirectorCapability:new({name='bandar-attack-khasab-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Khasab', Altitude = CapAltitude()}),
	DirectorCapability:new({name='bandar-attack-Qeshm-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Qeshm Island', Altitude = CasAltitude()}),
	DirectorCapability:new({name='bandar-attack-factory-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Factory', Altitude = CasAltitude()}),
	DirectorCapability:new({name='bandar-attack-khasab-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Khasab', Altitude = CasAltitude()}),
	DirectorCapability:new({name='bandar-attack-oil-fields-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Oil Fields'}),
	DirectorCapability:new({name='Bandar-attack-radio-tower-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Radio Tower'}),
	DirectorCapability:new({name='Bandar-attack-Khasab', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Khasab', Altitude = RunwayStrikeAltitude()}),
	-- Patrol missions
	DirectorCapability:new({name='bandar-patrol-Bandar-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='BandarAbbas', Altitude = CapAltitude()}),
	DirectorCapability:new({name='bandar-patrol-Qeshm-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Qeshm Island', Altitude = CapAltitude()}),
	DirectorCapability:new({name='bandar-patrol-khasab-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Khasab', Altitude = CapAltitude()}),
	DirectorCapability:new({name='bandar-patrol-radio-tower', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Radio Tower', Altitude = CapAltitude()}),
	DirectorCapability:new({name='bandar-patrol-Delta-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Delta', Altitude = CapAltitude()}),
	-- Supply missions
	DirectorCapability:new({name='bandar-supply-Delta', mission='supply', template='HeloSupplyTemplate', targetzone='Delta'}),
	DirectorCapability:new({name='bandar-supply-factory', mission='supply', template='HeloSupplyTemplate', targetzone='Factory'}),
	DirectorCapability:new({name='bandar-supply-qeshm', mission='supply', template='HeloSupplyTemplate', targetzone='Qeshm Island'}),
	DirectorCapability:new({name='bandar-supply-khasab', mission='supply', template='HeloSupplyTemplate', targetzone='Khasab'}),
	DirectorCapability:new({name='bandar-supply-oilfields', mission='supply', template='HeloSupplyTemplate', targetzone='Oil Fields'}),
	DirectorCapability:new({name='bandar-supply-radio-tower', mission='supply', template='HeloSupplyTemplate', targetzone='Radio Tower'}),
	DirectorCapability:new({name='bandar-supply-Dehbarez', mission='supply', template='HeloSupplyTemplate', targetzone='Dehbarez'}),
	-- Surface missions
	GroupCommander:new({name='bandar-attack-Delta', template='AttackConvoy', mission='attack', targetzone='Delta', type='surface'}),
	GroupCommander:new({name='bandar-attack-Oil Fields', template='AttackConvoy', mission='attack', targetzone='Oil Fields', type='surface'}),
	GroupCommander:new({name='bandar-attack-Delta-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Delta', type='surface', SetActiveMission = true}),
	GroupCommander:new({name='bandar-attack-factory-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Factory', type='surface', SetActiveMission = true}),

})

zones.delta:addGroups({
	-- Supply missions
	DirectorCapability:new({name='delta-supply-qeshm-island', mission='supply', template='HeloSupplyTemplate', targetzone='Qeshm Island'}),
	DirectorCapability:new({name='Delta-supply-Bandar', mission='supply', template='HeloSupplyTemplate', targetzone='BandarAbbas'}),
	DirectorCapability:new({name='delta-supply-sunny', mission='supply', template='HeloSupplyTemplate', targetzone='Sunny'}),
	DirectorCapability:new({name='delta-supply-echo', mission='supply', template='HeloSupplyTemplate', targetzone='Echo'}),
	DirectorCapability:new({name='Delta-supply-Factory', mission='supply', template='HeloSupplyTemplate', targetzone='Factory'}),
	DirectorCapability:new({name='Delta-attack-Qeshm Island',template='CasHeloTemplate', mission='attack',MissionType='CAS', targetzone='Qeshm Island'}),

	-- Attack missions
	DirectorCapability:new({name='Delta-attack-BandarAbbas-Cas', mission='attack', template='CasHeloTemplate',MissionType='CAS', targetzone='BandarAbbas'}),
	-- Surface missions
	GroupCommander:new({name='Delta-attack-BandarAbbas', mission='attack', template='AttackConvoy', targetzone='BandarAbbas',type='surface'}),
})
zones.paregaan:addGroups({
	-- Supply missions
	DirectorCapability:new({name='Paregaan-supply-oil-fields', mission='supply', template='HeloSupplyTemplate', targetzone='Oil Fields'}),
	DirectorCapability:new({name='Paregaan-supply-samathe', mission='supply', template='HeloSupplyTemplate', targetzone='Samathe'}),
})

zones.echo:addGroups({
	-- Attack missions
	DirectorCapability:new({name='Echo-Attack-Delta-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Delta'}),
	-- Supply missions
	DirectorCapability:new({name='Echo-Supply-qeshm-island', mission='supply', template='HeloSupplyTemplate', targetzone='Qeshm Island'}),
	DirectorCapability:new({name='Echo-supply-Sunny', mission='supply', template='HeloSupplyTemplate', targetzone='Sunny'}),
	DirectorCapability:new({name='Echo-Supply-Delta', mission='supply', template='HeloSupplyTemplate', targetzone='Delta'}),
	DirectorCapability:new({name='Echo-Supply-Factory', mission='supply', template='HeloSupplyTemplate', targetzone='Factory'}),
	DirectorCapability:new({name='Echo-Supply-golf', mission='supply', template='HeloSupplyTemplate', targetzone='Golf'}),
	-- Surface missions
	GroupCommander:new({name='Echo-attack-delta-art', mission='attack', targetzone='Delta', type='surface', FixedArty = true}), -- Me template
	GroupCommander:new({name='Echo-attack-Delta', mission='attack', template='AttackConvoy', targetzone='Delta', type='surface'}),
	GroupCommander:new({name='Echo-attack-Delta-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Delta', type='surface', SetActiveMission = true}),

})

zones.khasab:addGroups({
	-- Attack missions
	DirectorCapability:new({name='khasab-attack-alpha-Cas', mission='attack', MissionType='CAS', template='CasHeloTemplate', targetzone='Alpha'}),
	DirectorCapability:new({name='khasab-attack-charlie-Cas', mission='attack', MissionType='CAS', template='CasHeloTemplate', targetzone='Charlie'}),
	DirectorCapability:new({name='khasab-attack-Khaima-Cap', mission='attack', MissionType='CAP', template='CapPlaneTemplate', targetzone='Ras Al Khaimah', Altitude = CapAltitude()}),
	DirectorCapability:new({name='khasab-attack-Khaima-Sead', mission='attack', MissionType='SEAD', template='SeadPlaneTemplate', targetzone='Ras Al Khaimah', Altitude = SeadAltitude()}),
	DirectorCapability:new({name='Khasab-attack-Sharjah-Cap', mission='attack', MissionType='CAP', template='CapPlaneTemplate', targetzone='Sharjah', Altitude = CapAltitude()}),
	-- Patrol missions
	DirectorCapability:new({name='khasab-patrol-khasab-Cap', mission='patrol', MissionType='CAP', template='CapPlaneTemplate', targetzone='Khasab', Altitude = CapAltitude()}),
	DirectorCapability:new({name='khasab-Patrol-Convoy-Cap', mission='patrol', MissionType='CAP', template='CapPlaneTemplate', targetzone='Convoy', Altitude = CapAltitude()}),
	DirectorCapability:new({name='khasab-Patrol-Alpha-Cap', mission='patrol', MissionType='CAP', template='CapPlaneTemplate', targetzone='Alpha', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Khasab-Patrol-Khaimah-Cap', mission='patrol', MissionType='CAP', template='CapPlaneTemplate', targetzone='Ras Al Khaimah', Altitude = CapAltitude()}),
	-- Supply missions
	DirectorCapability:new({name='khasab-supply-charlie', mission='supply', template='HeloSupplyTemplate', targetzone='Charlie'}),
	DirectorCapability:new({name='khasab-supply-bandar', mission='supply', template='HeloSupplyTemplate', targetzone='BandarAbbas'}),
	DirectorCapability:new({name='khasab-supply-alpha', mission='supply', template='HeloSupplyTemplate', targetzone='Alpha'}),
	DirectorCapability:new({name='khasab-supply-convoy', mission='supply', template='HeloSupplyTemplate', targetzone='Convoy'}),
	DirectorCapability:new({name='khasab-supply-qeshm-island', mission='supply', template='HeloSupplyTemplate', targetzone='Qeshm Island'}),
	GroupCommander:new({name='khasab-supply-Khasab-Defence', mission='supply', template='SupplyConvoy', targetzone='Khasab-Defence', type='surface', condition = function(self) return not (self.side == 1 and CustomFlags["KhasabDefenceWarehouse"])end}),
})


zones.khaimah:addGroups({
	-- Attack missions
	DirectorCapability:new({name='Khaimah-attack-Sharjah-cap', mission='attack', MissionType='CAP', template='CapPlaneTemplate', targetzone='Sharjah', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Khaimah-attack-Sharjah-Cas', mission='attack', MissionType='CAS', template='CasPlaneTemplate', targetzone='Sharjah', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Khaimah-attack-Al Huti-Cas', mission='attack', MissionType='CAS', template='CasPlaneTemplate', targetzone='Al Huti', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Khaimah-attack-Al Huti-Sead', mission='attack', MissionType='SEAD', template='SeadPlaneTemplate', targetzone='Al Huti', Altitude = SeadAltitude()}),
	-- Patrol missions
	DirectorCapability:new({name='Khaimah-Patrol-Sharjah', mission='patrol', MissionType='CAP', template='CapPlaneTemplate', targetzone='Sharjah', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Khaimah-Patrol-Al Minhad', mission='patrol', MissionType='CAP', template='CapPlaneTemplate', targetzone='Al Minhad AFB', Altitude = CapAltitude()}),
	-- Supply missions
	DirectorCapability:new({name='khaimah-Supply-Alpha', mission='supply', template='HeloSupplyTemplate', targetzone='Alpha'}),
	DirectorCapability:new({name='khaimah-Supply-Charlie', mission='supply', template='HeloSupplyTemplate', targetzone='Charlie'}),
	DirectorCapability:new({name='Khaimah-supply-Sharja', mission='supply', template='HeloSupplyTemplate', targetzone='Sharjah'}),
	DirectorCapability:new({name='Khaimah-supply-fujairah', mission='supply', template='HeloSupplyTemplate', targetzone='Fujairah Intl'}),
	--GroupCommander:new({name='Khaimah-supply-Khasab', mission='supply', template='PlaneSupplyTemplate', targetzone='Khasab'}),
	-- Surface missions
	GroupCommander:new({name='Khaimah-attack-Al Dahid', mission='attack', template='AttackConvoy', targetzone='Al Dahid', type='surface'}),
	--DirectorCapability:new({name='Khaimah-Supply-Qeshm', mission='supply', template='PlaneSupplyTemplate', targetzone='Qeshm Island'}),
	DirectorCapability:new({name='Khaimah-Supply-Kish Intl', mission='supply', template='HeloSupplyTemplate', targetzone='Kish intl'}),
})
zones.fujairah:addGroups({
	-- Supply missions
	DirectorCapability:new({name='Fujaira-Supply-Dahid', mission='supply', template='HeloSupplyTemplate', targetzone='Al Dahid'}),
	DirectorCapability:new({name='Fujaira-Supply-Khaimah', mission='supply', template='HeloSupplyTemplate', targetzone='Ras Al Khaimah'}),
})	
zones.dahid:addGroups({
	-- Attack missions
	GroupCommander:new({name='Dahid-attack-Fujairah', mission='attack',template='AttackConvoy', targetzone='Fujairah Intl', type='surface'}),
	-- Supply missions
	DirectorCapability:new({name='Dahid-Supply-Sharjah', mission='supply', template='HeloSupplyTemplate', targetzone='Sharjah'}),
	DirectorCapability:new({name='Dahid-Supply-Fujairah', mission='supply', template='HeloSupplyTemplate', targetzone='Fujairah Intl'}),
	GroupCommander:new({name='Dahid-attack-Sharjah-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Sharjah', type='surface', SetActiveMission = true}),


})
zones.factory:addGroups({
	-- Attack missions
	DirectorCapability:new({name='factory-attack-sunny', template='CasHeloTemplate', mission='attack',MissionType='CAS', targetzone='Sunny'}),
	-- Supply missions
	DirectorCapability:new({name='factory-supply-delta', mission='supply',template='HeloSupplyTemplate', targetzone='Delta'}),
	DirectorCapability:new({name='factory-supply-Golf', mission='supply', template='HeloSupplyTemplate', targetzone='Golf'}),
	DirectorCapability:new({name='factory-supply-paregaan', mission='supply', template='HeloSupplyTemplate', targetzone='Paregaan'}),
	DirectorCapability:new({name='factory-supply-khamets', mission='supply', template='HeloSupplyTemplate', targetzone='Khamets'}),
	DirectorCapability:new({name='factory-supply-sunny', mission='supply', template='HeloSupplyTemplate', targetzone='Sunny'}),
	-- Surface missions
	GroupCommander:new({name='factory-supply-BandarAbbas', mission='supply',template='SupplyConvoy', targetzone='BandarAbbas', type='surface'}),
	GroupCommander:new({name='factory-delta-supply', mission='supply', template='SupplyConvoy', targetzone='Delta', type='surface'}),
	GroupCommander:new({name='factory-attack-BandarAbbas-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='BandarAbbas', type='surface', SetActiveMission = true}),

})

zones.golf:addGroups({
	-- Attack missions
	DirectorCapability:new({name='Golf-Attack-Echo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Echo'}),
	DirectorCapability:new({name='Golf-Attack-Sunny', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Sunny'}),
	DirectorCapability:new({name='golf-attack-foxtrot-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Foxtrot'}),
	DirectorCapability:new({name='golf-attack-lar-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Lar'}),
	DirectorCapability:new({name='golf-attack-Lengeh-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Bandar Lengeh'}),
	-- Supply missions
	DirectorCapability:new({name='golf-supply-foxtrot', mission='supply', template='HeloSupplyTemplate', targetzone='Foxtrot'}),
	DirectorCapability:new({name='golf-supply-lar', mission='supply', template='HeloSupplyTemplate', targetzone='Lar'}),
	DirectorCapability:new({name='golf-supply-bandar-lengeh', mission='supply', template='HeloSupplyTemplate', targetzone='Bandar Lengeh'}),
	DirectorCapability:new({name='golf-supply-sunny', mission='supply', template='HeloSupplyTemplate', targetzone='Sunny'}),
	DirectorCapability:new({name='golf-supply-echo', mission='supply', template='HeloSupplyTemplate', targetzone='Echo'}),
	-- Surface missions
	GroupCommander:new({name='golf-supply-Foxtrot-Convoy', mission='supply', template='SupplyConvoy', targetzone='Foxtrot', type = 'surface'}),
})

zones.lar:addGroups({
	-- Attack missions
	DirectorCapability:new({name='lar-attack-sam-site-Sead', mission='attack', template='SeadPlaneTemplate', MissionType='SEAD', targetzone='Qeshm Island', Altitude = SeadAltitude()}),
	DirectorCapability:new({name='lar-attack-bandar-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='BandarAbbas', Altitude = CasAltitude()}),
	DirectorCapability:new({name='lar-attack-radio-tower-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Radio Tower', Altitude = CasAltitude()}),
	DirectorCapability:new({name='lar-attack-factory-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Factory', Altitude = CasAltitude()}),
	DirectorCapability:new({name='lar-attack-Ramp-Kongo-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Ramp-Kongo', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Lar-attack-Foxtrot-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Foxtrot', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Lar-attack-BandarAbbas-Runway-strike', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='BandarAbbas', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='Lar-attack-Kish-Runway-strike', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Kish intl', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='Lar-attack-Kish-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Kish intl', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Lar-attack-Lavan-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Lavan Island', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Lar-attack-Lengeh-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Bandar Lengeh', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Lar-attack-Qeshm-Runway-strike', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Qeshm Island', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='Lar-attack-Qeshm-Lavan-strike', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Lavan Island', Altitude = RunwayStrikeAltitude()}),
	-- Patrol missions
	DirectorCapability:new({name='lar-patrol-golf-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Golf', Altitude = CapAltitude()}),
	GroupCommander:new({name='lar-attack-golf-surface', mission='attack', template='AttackConvoy', targetzone='Golf', type='surface'}),
	DirectorCapability:new({name='lar-patrol-delta-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Delta', Altitude = CapAltitude()}),
	DirectorCapability:new({name='lar-patrol-factory-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Factory', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Shiraz-patrol-Lar-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Lar', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Shiraz-patrol-Lar-Cap-2', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Lar', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Shiraz-patrol-Lavan-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Lavan Island', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Shiraz-patrol-Sunny-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Sunny', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Lar-patrol-Foxtrot-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Foxtrot', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Lar-patrol-Foxtrot-Cap-2', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Foxtrot', Altitude = CapAltitude()}),
	DirectorCapability:new({name='lar-patrol-ramp-kongo-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Ramp-Kongo', Altitude = CapAltitude()}),
	DirectorCapability:new({name='lar-attack-ramp-kongo-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Ramp-Kongo', Altitude = CapAltitude()}),
	-- Supply missions
	DirectorCapability:new({name='lar-supply-golf', mission='supply', template='HeloSupplyTemplate', targetzone='Golf'}),
	DirectorCapability:new({name='lar-supply-foxtrot', mission='supply', template='HeloSupplyTemplate', targetzone='Foxtrot'}),
	DirectorCapability:new({name='lar-supply-sunny', mission='supply', template='HeloSupplyTemplate', targetzone='Sunny'}),
	DirectorCapability:new({name='lar-supply-ramp-kongo', mission='supply', template='HeloSupplyTemplate', targetzone='Ramp-Kongo'}),
	-- Surface missions
	GroupCommander:new({name='Lar-supply-lar-defence', mission='supply', template='SupplyConvoy', targetzone='Lar-Defence', type='surface', condition = function(self) return not (self.side == 1 and CustomFlags["LarDefenceWarehouse"])end}),
	GroupCommander:new({name='Lar-attack-Golf-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Golf', type='surface', SetActiveMission = true}),

})

zones.rampkongo:addGroups({
	DirectorCapability:new({name='ramp-kongo-supply-khamets', mission='supply',template='HeloSupplyTemplate', targetzone='Khamets'}),
})
zones.foxtrot:addGroups({
	-- Supply missions
	DirectorCapability:new({name='Foxtrot-supply-kishi', mission='supply',template='HeloSupplyTemplate', targetzone='Kish intl'}),
	DirectorCapability:new({name='Foxtrot-supply-Lar', mission='supply',template='HeloSupplyTemplate', targetzone='Lar'}),
	DirectorCapability:new({name='Foxtrot-supply-lavan', mission='supply',template='HeloSupplyTemplate', targetzone='Lavan Island', spawnDelayFactor = 2}),
	-- Surface missions
	GroupCommander:new({name='foxtrot-attack-golf', mission='attack',template='AttackConvoy', targetzone='Golf', type='surface'}),
	DirectorCapability:new({name='foxtrot-attack-Kish intl-cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Kish intl'}),
	GroupCommander:new({name='foxtrot-artillery-fire-at-golf', mission='attack', targetzone='Golf', type='surface', FixedArty = true}),
})
zones.oilfields:addGroups({
	-- Supply missions
	DirectorCapability:new({name='oilfields-supply-dehbarez', mission='supply',template='HeloSupplyTemplate', targetzone='Dehbarez'}),
	DirectorCapability:new({name='oilfields-Supply-paragaan', mission='supply',template='HeloSupplyTemplate', targetzone='Paregaan'}),
	-- Surface missions
	GroupCommander:new({name='oilfields-supply-bandar', mission='supply',template='SupplyConvoy', targetzone='BandarAbbas', type='surface', spawnDelayFactor = 3}),
})
zones.qeshmisland:addGroups({
	-- Attack missions
	DirectorCapability:new({name='qeshm-island-attack-Khasab-Cas', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Khasab', Altitude = CasAltitude()}),
	DirectorCapability:new({name='qeshm-island-attack-Khaima-Cas', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Ras Al Khaimah', Altitude = CasAltitude()}),
	DirectorCapability:new({name='qeshm-island-attack-Khaima-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Ras Al Khaimah', Altitude = CapAltitude()}),
	-- Patrol missions
	DirectorCapability:new({name='qeshm-island-Patrol-Khasab-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Khasab', Altitude = CapAltitude()}),
	DirectorCapability:new({name='qeshm-island-Supply-Khasab', mission='supply',template='HeloSupplyTemplate', targetzone='Khasab'}),
	DirectorCapability:new({name='qeshm-supply-Bandar', mission='supply', template='HeloSupplyTemplate', targetzone='BandarAbbas'}),
	-- Supply missions
	DirectorCapability:new({name='qeshm-island-Supply-Bandar-Lengeh', mission='supply',template='HeloSupplyTemplate', targetzone='Bandar Lengeh'}),
	--GroupCommander:new({name='qeshm-island-Supply-Moradi', mission='supply',template='HeloSupplyTemplate', targetzone='Moradi'}),
	-- Surface missions
	GroupCommander:new({name='qeshm-island-supply-Moradi-Convoy', mission='supply', targetzone='Moradi',template='SupplyConvoy', type='surface', spawnDelayFactor = 3}),
	GroupCommander:new({name='qeshm-island-supply-qeshm-island-defence', mission='supply', targetzone='Qeshm-Island-Defence', type='surface', condition = function(self) return not (self.side == 1 and CustomFlags["QeshmDefenceWarehouse"])end}),
})

zones.khamets:addGroups({
	DirectorCapability:new({name='Khamets-supply-samathe', mission='supply',template='HeloSupplyTemplate', targetzone='Samathe'}),
	DirectorCapability:new({name='Khamets-supply-Factory', mission='supply',template='HeloSupplyTemplate', targetzone='Factory'}),
	DirectorCapability:new({name='Khamets-supply-Paregaan', mission='supply',template='HeloSupplyTemplate', targetzone='Paregaan'})
})
zones.samathe:addGroups({
	-- Attack missions
	DirectorCapability:new({name='HiddenGroup-attack-Lar', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Lar', Altitude = CapAltitude(), Redcondition = function() return GlobalSettings.pvpEnabled == true or nil end}),
	DirectorCapability:new({name='HiddenGroup-attack-Ramp-Kongo', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Ramp-Kongo', Altitude = CapAltitude(), Redcondition = function() return GlobalSettings.pvpEnabled == true or nil end}),
	DirectorCapability:new({name='HiddenGroup-attack-Samathe', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Samathe', Altitude = CapAltitude(), Redcondition = function() return GlobalSettings.pvpEnabled == true or nil end}),
	DirectorCapability:new({name='Samathe-attack-Paregaan', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Paregaan', Altitude = CapAltitude(), Redcondition = function() return GlobalSettings.pvpEnabled == true or nil end}),
	-- Patrol missions
	DirectorCapability:new({name='HiddenGroup-patrol-Ramp-Kongo', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Ramp-Kongo', Altitude = CapAltitude(), Redcondition = function() return GlobalSettings.pvpEnabled == true or zones.lar.side == 2 end}),
	DirectorCapability:new({name='Samathe-patrol-Samathe', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Samathe', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Samathe-patrol-OilFields', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Oil Fields', Altitude = CapAltitude()}),
	-- Supply missions
	DirectorCapability:new({name='Samathe-supply-Paegaan', mission='supply', template='HeloSupplyTemplate', targetzone='Paregaan'}),
	-- Surface missions
	GroupCommander:new({name='Samathe-attack-Paegaan', mission='attack', template='AttackConvoy', targetzone='Paregaan', type='surface'}),
	GroupCommander:new({name='Samathe-attack-Khamets-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Khamets', type='surface', SetActiveMission = true}),

})


zones.sunny:addGroups({
	-- Supply missions
	DirectorCapability:new({name='Sunny-Supply-Lar', mission='supply',template='HeloSupplyTemplate', targetzone='Lar'}),
	DirectorCapability:new({name='Sunny-Supply-Golf', mission='supply', template='HeloSupplyTemplate', targetzone='Golf'}),
	DirectorCapability:new({name='Sunny-Supply-Factory', mission='supply', template='HeloSupplyTemplate', targetzone='Factory'}),
	DirectorCapability:new({name='Sunny-Supply-kongo', mission='supply', template='HeloSupplyTemplate', targetzone='Ramp-Kongo'}),
	-- Surface missions
	GroupCommander:new({name='Sunny-attack-Echo', mission='attack', template='AttackConvoy', targetzone='Echo', type='surface'}),
})

zones.bandarlengeh:addGroups({
	-- Patrol missions
	DirectorCapability:new({name='lengeh-patrol-qeshm-island', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Qeshm Island', Altitude = CapAltitude()}),
	DirectorCapability:new({name='lengeh-patrol-Musa-island', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Abu Musa Island', Altitude = CapAltitude()}),
	DirectorCapability:new({name='lengeh-attack-Musa-island', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Abu Musa Island', Altitude = CapAltitude()}),
	-- Supply missions
	DirectorCapability:new({name='lengeh-supply-kish', mission='supply', template='HeloSupplyTemplate', targetzone='Kish intl'}),
	-- Surface missions
	GroupCommander:new({name='lengeh-supply-tunb-sea', mission='supply', targetzone='Tunb Island AFB', type='surface', condition = function() return GlobalSettings.pvpEnabled ~= true and not CustomFlags["StrikePort"] end}),
	GroupCommander:new({name='lengeh-supply-Musa-Sea', mission='supply', targetzone='Abu Musa Island', type='surface', condition = function() return GlobalSettings.pvpEnabled ~= true and not CustomFlags["StrikePort"] end}),
	GroupCommander:new({name='lengeh-supply-Sirri-sea', mission='supply', targetzone='Sirri Island', type='surface', condition = function() return GlobalSettings.pvpEnabled ~= true and not CustomFlags["StrikePort"] end}),
	DirectorCapability:new({name='lengeh-supply-Tunb Island', mission='supply', template='HeloSupplyTemplate', targetzone='Tunb Island AFB', Bluecondition = function() return true end}),
	DirectorCapability:new({name='lengeh-supply-Abu Musa', mission='supply', template='HeloSupplyTemplate', targetzone='Abu Musa Island', Bluecondition = function() return true end}),
	DirectorCapability:new({name='lengeh-supply-Sirri', mission='supply', template='HeloSupplyTemplate', targetzone='Sirri Island', Bluecondition = function() return true end}),
})

zones.aldhafra:addGroups({
	-- Supply missions
	DirectorCapability:new({name='al-dhafra-support-huti', mission='supply', template='HeloSupplyTemplate', targetzone='Al Huti'}),
	DirectorCapability:new({name='al-dhafra-patrol-al-huti', mission='patrol', template='CapPlaneTemplate',MissionType='CAP', targetzone='Al Huti', Altitude = CapAltitude()}),
	DirectorCapability:new({name='al-dhafra-patrol-al-minhad', mission='patrol', template='CapPlaneTemplate',MissionType='CAP', targetzone='Al Minhad AFB', Altitude = CapAltitude()}),
	DirectorCapability:new({name='al-dhafra-attack-al-minhad', mission='attack', template='CapPlaneTemplate',MissionType='CAP', targetzone='Al Minhad AFB', Altitude = CapAltitude()}),
	DirectorCapability:new({name='al-dhafra-patrol-al-Ain', mission='patrol', template='CapPlaneTemplate',MissionType='CAP', targetzone='Al Ain', Altitude = CapAltitude()}),
	DirectorCapability:new({name='al-dhafra-attack-al-Ain', mission='attack', template='CapPlaneTemplate',MissionType='CAP', targetzone='Al Ain', Altitude = CapAltitude()}),
	DirectorCapability:new({name='al-dhafra-support-al-khatim', mission='supply', template='HeloSupplyTemplate', targetzone='Al Khatim'}),
	DirectorCapability:new({name='al-dhafra-support-Sharjah', mission='supply', template='PlaneSupplyTemplate', targetzone='Sharjah'}),
	DirectorCapability:new({name='al-dhafra-patrol-Sharjah', mission='supply', template='PlaneSupplyTemplate', targetzone='Sharjah'}),
	GroupCommander:new({name='al-dhafra-support-Al Dhafra-Defence', mission='supply', template='SupplyConvoy', targetzone='Al Dhafra-Defence', type='surface', condition = function(self) return not zones.dhafradefence.isHidden and not (self.side == 1 and CustomFlags["DhafraDefenceWarehouse"])end}),

})

zones.alhuti:addGroups({
	-- Supply missions
	DirectorCapability:new({name='Huti-supply-Minhad', mission='supply', template='HeloSupplyTemplate', targetzone='Al Minhad AFB'}),
	DirectorCapability:new({name='Huti-supply-ain', mission='supply', template='HeloSupplyTemplate', targetzone='Al Ain'}),
})

zones.charlie:addGroups({
	-- Supply missions
	GroupCommander:new({name='Charlie-attack-Khaimah', mission='attack', template='AttackConvoy', targetzone='Ras Al Khaimah', type='surface'}),
	DirectorCapability:new({name='Khaimah-supply-Khasab', mission='supply', template='HeloSupplyTemplate', targetzone='Khasab'})
})

zones.alain:addGroups({
	-- Attack missions
	GroupCommander:new({name='Al-Ain-Attack-Al-Dhafra-Convoy', mission='attack', template='AttackConvoy', targetzone='Al Dhafra', type='surface', spawnDelayFactor = 3, diceChance = 30}),
	-- Supply missions
	DirectorCapability:new({name='Al-Ain-Supply-Al-Huti', mission='supply', template='HeloSupplyTemplate', targetzone='Al Huti'}),
	DirectorCapability:new({name='Al-Ain-Supply-Al-Khatim', mission='supply', template='HeloSupplyTemplate', targetzone='Al Khatim'}),
	DirectorCapability:new({name='Al-Ain-patrol-al-huti', mission='patrol', template='CapPlaneTemplate',MissionType='CAP', targetzone='Al Huti', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Al-Ain-patrol-al-minhad', mission='patrol', template='CapPlaneTemplate',MissionType='CAP', targetzone='Al Minhad AFB', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Al-Ain-attack-al-minhad', mission='attack', template='CapPlaneTemplate',MissionType='CAP', targetzone='Al Minhad AFB', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Al-Ain-patrol-al-Ain', mission='patrol', template='CapPlaneTemplate',MissionType='CAP', targetzone='Al Ain', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Al-Ain-attack-al-Dhafra', mission='attack', template='CapPlaneTemplate',MissionType='CAP', targetzone='Al Dhafra', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Al-Ain-patrol-Fujairah Intl', mission='patrol', template='CapPlaneTemplate',MissionType='CAP', targetzone='Fujairah Intl', Altitude = CapAltitude()}),

})

zones.moradi:addGroups({
	-- Attack missions
	GroupCommander:new({name='Moradi-attack-Qeshm', mission='attack', template='AttackConvoy', targetzone='Qeshm Island',type='surface'}),
	-- Patrol missions
	GroupCommander:new({name='Moradi-patrol-tunb-island', mission='patrol', targetzone='Abu Musa Island', spawnDelayFactor = 3}),
})

zones.kish:addGroups({
	-- Attack missions
	DirectorCapability:new({name='Kishi-attack-Abu-Musa', mission='attack', MissionType='CAP', template='CapPlaneTemplate', targetzone='Abu Musa Island', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kishi-attack-qeshm-island-Sead', mission='attack',template='SeadPlaneTemplate', MissionType='SEAD', targetzone='Qeshm Island', Altitude = SeadAltitude()}),
	-- Patrol missions
	DirectorCapability:new({name='Kishi-patrol-kishi', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Foxtrot', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kishi-patrol-Abu-Musa', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Abu Musa Island', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kishi-patrol-bandarlengeh', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Bandar Lengeh', Altitude = CapAltitude()}),
	-- Supply missions
	DirectorCapability:new({name='Kish-supply-Foxtrot', mission='supply', template='HeloSupplyTemplate', targetzone='Foxtrot'}),
	DirectorCapability:new({name='Kish-supply-Lavan', mission='supply', template='HeloSupplyTemplate', targetzone='Lavan Island'}),
})


zones.minhad:addGroups({
	DirectorCapability:new({name='Minhad-supply-sharjah', mission='supply', template='HeloSupplyTemplate', targetzone='Sharjah'}),
	DirectorCapability:new({name='Minhad-supply-Fujairan', mission='supply', template='HeloSupplyTemplate', targetzone='Fujairah Intl'}),
	DirectorCapability:new({name='Minhad-supply-Al Huti', mission='supply', template='HeloSupplyTemplate', targetzone='Al Huti'}),
	GroupCommander:new({name='Minhad-attack-Al Huti', mission='attack', template='AttackConvoy', targetzone='Al Huti', type='surface'}),
	DirectorCapability:new({name='Minhad-patrol-Minhad', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Al Minhad AFB', Altitude = CapAltitude()}),
	GroupCommander:new({name='Minhad-attack-Sharjah-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Sharjah', type='surface', SetActiveMission = true}),

})

zones.sharjah:addGroups({
	-- Attack missions
	GroupCommander:new({name='Sharjah-attack-Al Dahid', mission='attack', template='AttackConvoy', targetzone='Al Dahid', type='surface'}),
	GroupCommander:new({name='Sharjah-attack-Al Minhad AFB', mission='attack', template='AttackConvoy', targetzone='Al Minhad AFB', type='surface'}),
	DirectorCapability:new({name='Sharjah-attack-Al Minhad AFB-Cap', mission='attack', template='CapPlaneTemplate',MissionType='CAP', targetzone='Al Minhad AFB', Altitude = CapAltitude()}),
	-- Patrol missions
	DirectorCapability:new({name='Sharjah-patrol-al-minhad', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Al Minhad AFB', Altitude = CapAltitude()}),
	-- Supply missions
	DirectorCapability:new({name='Sharjah-Supply-Khaimah', mission='supply', template='HeloSupplyTemplate', targetzone='Ras Al Khaimah'}),
	DirectorCapability:new({name='Sharjah-Supply-abu-musa', mission='supply', template='HeloSupplyTemplate', targetzone='Abu Musa Island'}),
	DirectorCapability:new({name='Sharjah-Supply-dahid', mission='supply', template='HeloSupplyTemplate', targetzone='Al Dahid'}),
	--GroupCommander:new({name='Sharjah-supply-Minhad', mission='supply', template='HeloSupplyTemplate', targetzone='Al Minhad AFB'}),

	DirectorCapability:new({name='Sharjah-supply-Minhad', mission='supply', template='PlaneSupplyTemplate', targetzone='Al Minhad AFB'}),
	-- Surface missions
	GroupCommander:new({name='Sharjah-supply-sharjah-Defence', mission='supply', targetzone='Sharjah-Defence', type='surface', condition = function(self) return not (self.side == 1 and CustomFlags["SharjaDefenceWarehouse"])end}),
	GroupCommander:new({name='Sharjah-attack-Ras Al Khaimah-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Ras Al Khaimah', type='surface', SetActiveMission = true}),

})

zones.abumusa:addGroups({
	-- Supply missions
	DirectorCapability:new({name='abu-musa-supply-tumb-island', mission='supply', template='HeloSupplyTemplate', targetzone='Tunb Island AFB', Bluecondition = function() return GlobalSettings.pvpEnabled == true or nil end}),
	DirectorCapability:new({name='abu-musa-supply-sirri-island', mission='supply',template='HeloSupplyTemplate', targetzone='Sirri Island', Bluecondition = function() return GlobalSettings.pvpEnabled == true or nil end}),
	DirectorCapability:new({name='abu-musa-supply-Sharjah', mission='supply',template='HeloSupplyTemplate', targetzone='Sharjah'}),
})

zones.tunbisland:addGroups({
	-- Supply missions
	DirectorCapability:new({name='Tunb-Island-supply-moradi',template='HeloSupplyTemplate', mission='supply', targetzone='Moradi'})
})

zones.hidden4:addGroups({

})

	local CarrierNavRefreshZones = {
		["Red Carrier"] = true,
		["Khasab"] = true,
		["BandarAbbas"] = true,
		["Radio Tower"] = true,
		["Qeshm Island"] = true,
		["Tunb Island AFB"] = true,
		["Moradi"] = true,
		["Abu Musa Island"] = true,
		["Sirri Island"] = true,
		["Bandar Lengeh"] = true,
		["Lavan Island"] = true,
		["Kish intl"] = true,
	}

function SpawnFriendlyAssets(changedZone)
	if GlobalSettings.pvpEnabled == true then
		for _, service in ipairs(bc.warehouseServiceSites) do
			local airbase = Airbase.getByName(service.name)
			if airbase and (not service.capturedSide or changedZone == service.zone.zone) then
				if airbase:autoCaptureIsOn() then airbase:autoCapture(false) end
				local side = service.zone.side
				local ownershipChanged = airbase:getCoalition() ~= side
				if ownershipChanged then
					airbase:setCoalition(side)
				end
				local recaptured = changedZone == service.zone.zone and service.capturedSide == side
				if side ~= 0 and (changedZone == nil or ownershipChanged or (recaptured and (Era == "Vietnam" or Era == "Coldwar"))) then
					checkWeaponsList(service.name,nil,side)
				end
			end
			WarehouseWeaponLocationPolicy.Finish(service, changedZone)
		end
		if Era == 'Vietnam' then return end
		if changedZone and changedZone ~= 'Al Ain' and not CarrierNavRefreshZones[changedZone] then return end
		local alAinBlue = zones.alain.side == 2
		local khasabBlue = zones.khasab.side == 2
		local bandarBlue = zones.bandarabbas.side == 2 and zones.radio.side == 2
			and zones.qeshmisland.side == 2 and zones.tunbisland.side == 2 and zones.moradi.side == 2
		local abuMusaBlue = zones.abumusa.side == 2 and zones.sirri.side == 2 and zones.bandarlengeh.side == 2
		local kishBlue = zones.kish.side == 2 and zones.lavan.side == 2
		local reverse = not StartNormal
		local route = StartNormal and {
			'CVN72_AREA_AL_AIEN','CVN72_AREA_KHASAB','CVN72_AREA_BANDAR','CVN72_AREA_ABU_MUSA','CVN72_AREA_KISH',
		} or {
			'CVN72_AREA_KISH','CVN72_AREA_BANDAR','CVN72_AREA_KHASAB','CVN72_AREA_AL_AIEN','CVN72_AREA_ABU_MUSA',
		}
		local availability = {
			CVN72_AREA_AL_AIEN={available=alAinBlue,autoMove=alAinBlue,reverse=reverse},
			CVN72_AREA_KHASAB={available=khasabBlue,autoMove=khasabBlue,reverse=reverse},
			CVN72_AREA_BANDAR={available=bandarBlue,autoMove=bandarBlue,reverse=reverse},
			CVN72_AREA_ABU_MUSA={available=abuMusaBlue,autoMove=abuMusaBlue,reverse=reverse},
			CVN72_AREA_KISH={available=kishBlue,autoMove=kishBlue,reverse=reverse},
			CVN72_AREA_TRANSITION_1={available=alAinBlue and khasabBlue,transit=true,reverse=reverse},
			CVN72_AREA_TRANSITION_2={available=abuMusaBlue and kishBlue,transit=true,reverse=reverse},
		}
		bc:setCarrierNavigationAutoRoute(route)
		bc:setCarrierNavigationAreaAvailability(availability,false)
		if not bc.carrierNavigation or not next(bc.carrierNavigation) then
			for _, area in ipairs(route) do
				if availability[area].available then
					activateGroupIfNotActive('CVN-72')
					activateGroupIfNotActive('CVN-74')
					activateGroupIfNotActive('Tarawa')
					bc:deployCarrierNavigationArea(area)
					break
				end
			end
		end
		return
	end




	if zones.khasab.side == 2 then
		activateGroupIfNotActive('Blue Silkworm')
		--destroyGroupIfActive('Tarawa')
	end

	for _, airbName in ipairs(bc.warehouseServiceSites) do
		local ab = Airbase.getByName(airbName.name)
		if ab and (not airbName.capturedSide or changedZone == airbName.zone.zone) then
			if ab:autoCaptureIsOn() then ab:autoCapture(false) end
			local side = airbName.zone.side == 2 and 2 or 1
			local ownershipChanged = ab:getCoalition() ~= side
			if ownershipChanged then ab:setCoalition(side) end
			if ownershipChanged or not changedZone or (changedZone == airbName.zone.zone and airbName.capturedSide == side) then
				local restricted = Era == "Coldwar" or Era == "Vietnam" or not WarehouseLogistics
				if restricted or ownershipChanged then checkWeaponsList(airbName.name, nil, side) end
				if not restricted and (not ownershipChanged or WarehouseWeaponLocationPolicy.active) then
					-- An ownership change already checked the pad. Never refill a finite airport to clear bans.
					for _, name in ipairs({airbName.zone.airbaseName, not ownershipChanged and airbName.name or nil}) do
						local storage = STORAGE:FindByName(name)
						if storage then
							for _, key in ipairs(ForbiddWeaponsInAllEra or {}) do storage:SetItem(key, 0) end
						end
					end
				end
			end
		end
		WarehouseWeaponLocationPolicy.Finish(airbName, changedZone)
	end
	
	if zones.redcarrier.side == 2 then zones.redcarrier:disableZone(true) end

	if Era ~= 'Vietnam' then
	if not zones.redcarrier.active then
		activateGroupIfNotActive('CVN-72')
		activateGroupIfNotActive('CVN-74')
		activateGroupIfNotActive('Tarawa')

		if CustomFlags['StartNormalFalse'] == true and (not bc.carrierNavigation or not next(bc.carrierNavigation)) then
			bc:deployCarrierNavigationArea("CVN72_AREA_KISH", true)
		end
	end

	if not changedZone or CarrierNavRefreshZones[changedZone] then
		local khasabReady = bc:getZoneByName("Khasab").side == 2
		local bandarReady = bc:getZoneByName("BandarAbbas").side == 2
			and bc:getZoneByName("Radio Tower").side == 2
			and bc:getZoneByName("Qeshm Island").side == 2
			and bc:getZoneByName("Tunb Island AFB").side == 2
			and bc:getZoneByName("Moradi").side == 2
		local redCarrierBlue = not bc:getZoneByName("Red Carrier").active
		local abuMusaReady = redCarrierBlue and bc:getZoneByName("Abu Musa Island").side == 2
			and bc:getZoneByName("Sirri Island").side == 2
			and bc:getZoneByName("Bandar Lengeh").side == 2
		local kishReady = redCarrierBlue and bc:getZoneByName("Lavan Island").side == 2
			and bc:getZoneByName("Kish intl").side == 2
		local startNormalFalseBandarReady = redCarrierBlue
			and bc:getZoneByName("Sirri Island").side == 2
			and bc:getZoneByName("Abu Musa Island").side == 2
			and bc:getZoneByName("Tunb Island AFB").side == 2
			and bc:getZoneByName("Bandar Lengeh").side == 2
			and bc:getZoneByName("Moradi").side == 2
			and bc:getZoneByName("Qeshm Island").side == 2
			and bc:getZoneByName("BandarAbbas").side == 2

		local startNormalFalseKhasabReady = startNormalFalseBandarReady and khasabReady
		if CustomFlags['StartNormalFalse'] == true then
			bc:setCarrierNavigationAutoRoute({
				"CVN72_AREA_KISH",
				"CVN72_AREA_BANDAR",
				"CVN72_AREA_KHASAB",
				"CVN72_AREA_AL_AIEN",
				"CVN72_AREA_ABU_MUSA",
			})

			bc:setCarrierNavigationAreaAvailability({
				CVN72_AREA_KISH = redCarrierBlue,
				CVN72_AREA_BANDAR = {
					available = startNormalFalseBandarReady,
					autoMove = false,
				},
				CVN72_AREA_ABU_MUSA = {
					available = abuMusaReady,
					via = "CVN72_AREA_TRANSITION_2",
					viaFrom = "CVN72_AREA_KISH",
					autoMove = false,
				},
				CVN72_AREA_TRANSITION_2 = {
					available = startNormalFalseBandarReady or abuMusaReady,
					transit = true,
				},
				CVN72_AREA_KHASAB = {
					available = startNormalFalseKhasabReady,
					reverse = true,
					autoMove = true,
				},
				CVN72_AREA_TRANSITION_1 = {
					available = startNormalFalseKhasabReady,
					transit = true,
					reverse = true,
				},
				CVN72_AREA_AL_AIEN = {
					available = startNormalFalseKhasabReady,
					via = "CVN72_AREA_TRANSITION_1",
					viaFrom = "CVN72_AREA_KHASAB",
					reverse = true,
					autoMove = false,
				},
			}, false)
		else
			bc:setCarrierNavigationAutoRoute({
				"CVN72_AREA_AL_AIEN",
				"CVN72_AREA_KHASAB",
				"CVN72_AREA_BANDAR",
				"CVN72_AREA_ABU_MUSA",
				"CVN72_AREA_KISH",
			})

			bc:setCarrierNavigationAreaAvailability({
				CVN72_AREA_AL_AIEN = true,
				CVN72_AREA_KHASAB = {
					available = khasabReady,
					via = "CVN72_AREA_TRANSITION_1",
					viaFrom = "CVN72_AREA_AL_AIEN",
					autoMove = khasabReady,
				},
				CVN72_AREA_BANDAR = {
					available = bandarReady,
					autoMove = bandarReady,
				},
				CVN72_AREA_ABU_MUSA = {
					available = abuMusaReady,
					autoMove = abuMusaReady,
				},
				CVN72_AREA_KISH = {
					available = kishReady,
					via = "CVN72_AREA_TRANSITION_2",
					viaFrom = "CVN72_AREA_ABU_MUSA",
					autoMove = kishReady,
				},
				CVN72_AREA_TRANSITION_1 = {
					available = khasabReady,
					transit = true,
				},
				CVN72_AREA_TRANSITION_2 = {
					available = kishReady,
					transit = true,
				},
			}, false)
		end
	end
	end

	if not zones.insurgencygridcn76.isAwaken and zones.minhad.side == 2 and not insurgencycn76campStarted then
		insurgencycn76campStarted = true
		timer.scheduleFunction(function()
		zones.insurgencygridcn76:AwakenZoneAndUpgrade()
		trigger.action.outTextForCoalition(2, L10N:Get("PG_SETUP_INSURGENTS_CN76_INTEL"), 30)
		trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
		bc:addConnection("Al Minhad AFB", "Insurgency Grid CN76")
		bc:buildConnectionMap()
		bc:RefreshConnectionsLines("Al Minhad AFB")
		end, {}, timer.getTime() + math.random(5,30))
	end

	if not zones.insurgencygridcq37.isAwaken and zones.moradi.side == 2 and not insurgencycq37campStarted then
		insurgencycq37campStarted = true
		timer.scheduleFunction(function()
		zones.insurgencygridcq37:AwakenZoneAndUpgrade()
		trigger.action.outTextForCoalition(2, L10N:Get("PG_SETUP_INSURGENTS_CQ37_INTEL"), 30)
		trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
		bc:addConnection("Moradi", "Insurgency Grid CQ37")
		bc:buildConnectionMap()
		bc:RefreshConnectionsLines("Moradi")
		end, {}, timer.getTime() + math.random(5,30))
	end
	if not zones.scudcity.isAwaken and zones.khaimah.side == 2 and not scudcityStarted then
		scudcityStarted = true
		timer.scheduleFunction(function()
		zones.scudcity:AwakenZoneAndUpgrade()
		trigger.action.outTextForCoalition(2, L10N:Get("PG_SETUP_SCUD_CITY_INTEL"), 30)
		trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
		bc:addConnection("Ras Al Khaimah", "Scud City")
		bc:buildConnectionMap()
		bc:RefreshConnectionsLines("Ras Al Khaimah")
		end, {}, timer.getTime() + math.random(5,30))
	end
end

function checkAndDisableFriendlyZones()
	if GlobalSettings.pvpEnabled == true then return end
	if not StartNormal and zones.alhuti.side == 2 then
		zones.hidden:MakeZoneRedAndUpgrade()
	end
	if not CustomFlags['StartNormalFalse'] and zones.alkhatim.side == 2 and zones.alain.side == 2 and zones.alhuti.side == 2
		and zones.hidden.side == 1 then
		zones.hidden:DestroyHiddenZone()
	end

	if not CustomFlags['StartNormalFalse'] and zones.khasab.side == 2 and (zones.qeshmisland.side == 2 or zones.bandarabbas.side == 2) and zones.hidden2.side == 1 then
		zones.hidden2:DestroyHiddenZone()
		zones.hidden4:MakeZoneRedAndUpgrade()
	end
	if CustomFlags['StartNormalFalse'] == true and (zones.qeshmisland.side == 2 or zones.bandarabbas.side == 2) and zones.khasab.side == 2 and zones.hidden4.side == 1 then
		zones.hidden4:DestroyHiddenZone()
		zones.hidden2:MakeZoneRedAndUpgrade()
	end
end
if GlobalSettings.pvpEnabled ~= true then
	timer.scheduleFunction(checkAndDisableFriendlyZones,{},timer.getTime()+5)
end

zones.sharjah.airbaseName = "Sharjah Intl"
zones.sharjah.c130DeliveryOrigin = "dynamic"
zones.bandarlengeh.airbaseName = "Bandar Lengeh"
zones.bandarlengeh.c130DeliveryOrigin = "fixed"
zones.kish.airbaseName = "Kish Intl"
zones.kish.c130DeliveryOrigin = "fixed"
zones.khaimah.airbaseName = "Ras Al Khaimah Intl"
zones.khaimah.c130DeliveryOrigin = "dynamic"
zones.minhad.airbaseName = "Al Minhad AFB"
zones.minhad.c130DeliveryOrigin = "dynamic"
zones.fujairah.airbaseName = "Fujairah Intl"
zones.fujairah.c130DeliveryOrigin = "dynamic"
zones.alain.airbaseName = "Al Ain Intl"
zones.alain.c130DeliveryOrigin = "dynamic"
zones.bandarabbas.airbaseName = "Bandar Abbas Intl"
zones.bandarabbas.c130DeliveryOrigin = "fixed"
zones.khasab.airbaseName = "Khasab"
zones.khasab.c130DeliveryOrigin = "fixed"
zones.echo.airbaseName = "FARP Echo"
zones.foxtrot.airbaseName = "Foxtrot"
zones.sunny.airbaseName = "FARP Sunny"
zones.dahid.airbaseName = "Al Dahid"
zones.radio.airbaseName = "Radio Tower"
zones.alhuti.airbaseName = "Al Huti"
zones.alkhatim.airbaseName = "Al Khatim"
zones.qeshmisland.airbaseName = "Qeshm Island"
zones.qeshmisland.c130DeliveryOrigin = "fixed"
zones.factory.airbaseName = "Factory"
zones.aldhafra.airbaseName = "Al Dhafra AFB"
zones.aldhafra.c130DeliveryOrigin = "fixed"
zones.delta.airbaseName = "FARP Delta"
zones.golf.airbaseName = "FARP Golf"
zones.rampkongo.airbaseName = "Ramp-Kongo"
zones.khamets.airbaseName = "FARP Khamets"
zones.samathe.airbaseName = "Samathe"
zones.paregaan.airbaseName = "Paregaan"
zones.lavan.airbaseName = "Lavan Island"
zones.tunbisland.airbaseName = "Tunb Island AFB"
zones.abumusa.airbaseName = "Abu Musa Island"
zones.sirri.airbaseName = "Sirri Island"
zones.moradi.airbaseName = "Moradi"
zones.charlie.airbaseName = "Charlie"
zones.alpha.airbaseName = "Alpha"
zones.lar.airbaseName = "Lar"
zones.lar.c130DeliveryOrigin = "fixed"
zones.redcarrier.airbaseName = "CVN-73"
-- Preserve the aircraft list previously selected by the disabled Carrier Group zone.
bc.aircraftListSideByAirbase = { ["CVN-72"] = 0 }



AirbaseBelonging = {}
AirbaseBelonging["Lar"]     = AirbaseBelonging["Lar"]     or {"Shiraz Intl"}
AirbaseBelonging["Samathe"] = AirbaseBelonging["Samathe"] or {"Jiroft","Kerman"}
AirbaseBelonging["Bandar Lengeh"] = AirbaseBelonging["Bandar Lengeh"] or {"Kish Intl","Qeshm Island"}

-- National industrial cores.
if GlobalSettings.pvpEnabled == true then
	for _, site in ipairs({
		{zone=zones.factory, cores={'Factory Compound','Factory Compound-2','Factory Hanger','Factory Hanger-2','Factory Hanger-3'}},
		{zone=zones.oilfields, cores={'Oil Refinery Factory','Oil Refinery Factory-2'}},
		{zone=zones.chemsite, cores={'ChemSite FactoryBuilding','ChemSite FactoryBuilding 2'}},
		{zone=zones.secrettechfacility, cores={'Secrect Tech Building','Secrect Tech Building 2'}},
		{zone=zones.fueldepo, cores={'Fuel Depo Factory','Fuel Depo Factory-2'}},
		{zone=zones.tankfactory, cores={'Tank Factory main','Tank Factory secondary'}},
	}) do
		local zoneObj = site.zone
		zoneObj.industryCores = {}
		for _, name in ipairs(site.cores) do
			zoneObj.industryCores[name] = true
			zoneObj.upgrades.blue[#zoneObj.upgrades.blue+1] = name
		end
		zoneObj:_cacheUpgradeStatics()
		for _, name in ipairs(site.cores) do
			assert(zoneObj:_getTrackedStaticBaseName(name) == name, 'Missing PG industrial core: '..name)
		end
	end
end
-- End national industrial cores.

for i,v in pairs(zones) do
	bc:addZone(v)
end

bc:addConnection("Al Dhafra","Al Huti")
bc:addConnection("Al Dhafra","Al Khatim")
bc:addConnection("Al Khatim","Al Ain")
bc:addConnection("Al Huti","Al Ain",false,true)
bc:addConnection("Al Huti","Al Minhad AFB")
bc:addConnection("Fujairah Intl","Al Minhad AFB")
bc:addConnection("Al Minhad AFB","Sharjah")
bc:addConnection("Al Dahid","Sharjah")
bc:addConnection("Al Dahid","Fujairah Intl")
bc:addConnection("Fujairah Intl","Ras Al Khaimah")
bc:addConnection("Ras Al Khaimah","Charlie")
bc:addConnection("Ras Al Khaimah","Alpha")
bc:addConnection("Alpha","Khasab")
bc:addConnection("Khasab","Khasab-Defence",true)
bc:addConnection("Charlie","Khasab")
bc:addConnection("Charlie","Convoy")
bc:addConnection("Convoy","Khasab")
bc:addConnection("Lavan Island","Red Carrier")
bc:addConnection("Khasab","Tunb Island AFB")
bc:addConnection("Sharjah","Ras Al Khaimah")
bc:addConnection("Sharjah","Sharjah-Defence",true)
bc:addConnection("Sharjah","Abu Musa Island")
bc:addConnection("Abu Musa Island","Sirri Island")
bc:addConnection("Abu Musa Island","Tunb Island AFB")
bc:addConnection("Tunb Island AFB","Tunb Defence",true)
bc:addConnection("BandarAbbas","Oil Fields",nil,true)
bc:addConnection("BandarAbbas","Radio Tower",nil,true)
bc:addConnection("BandarAbbas","Dehbarez",nil,true)
bc:addConnection("Dehbarez","Oil Fields")
bc:addConnection("Paregaan","Factory")
bc:addConnection("Oil Fields","Paregaan")
bc:addConnection("Factory","Khamets")
bc:addConnection("Bandar Lengeh","Golf")
bc:addConnection("BandarAbbas","Factory")
bc:addConnection("BandarAbbas","Delta")
bc:addConnection("Samathe","Khamets")
bc:addConnection("Paregaan","Samathe")
bc:addConnection("Delta","Factory")
bc:addConnection("Delta","Echo")
bc:addConnection("Echo","Golf")
bc:addConnection("Foxtrot","Lar")
bc:addConnection("Golf","Lar")
bc:addConnection("Delta","Qeshm Island")
bc:addConnection("Qeshm Island","Echo")
bc:addConnection("Qeshm-Island-Defence","Qeshm Island",true)
bc:addConnection("Moradi","Qeshm Island")
bc:addConnection("Moradi","Bandar Lengeh")
bc:addConnection("Sirri Island","Bandar Lengeh")
bc:addConnection("Abu Musa Island","Bandar Lengeh")
bc:addConnection("Tunb Island AFB","Bandar Lengeh")
bc:addConnection("BandarAbbas","Qeshm-Island-Defence",true)
bc:addConnection("Bandar Lengeh","Kish intl")
bc:addConnection("Kish intl","Foxtrot")
bc:addConnection("Kish intl","Lavan Island")
bc:addConnection("Lavan Island","Foxtrot")
bc:addConnection("Golf","Foxtrot")
bc:addConnection("Golf","Sunny")
bc:addConnection("Khamets","Sunny")
bc:addConnection("Factory","Sunny")
bc:addConnection("Sunny","Lar")
bc:addConnection("Lar","Lar-Defence",true)
bc:addConnection("Echo","Sunny")
bc:addConnection("Sunny","Ramp-Kongo")
bc:addConnection("Ramp-Kongo","Lar")
bc:addConnection("Khamets","Ramp-Kongo")
bc:addConnection("Dehbarez","SecretTechFacility",nil,true)
bc:addConnection("Radio Tower","TankFactory",nil,true)
bc:addConnection("Ras Al Khaimah","ChemSite",nil,true)
bc:addConnection("Al Ain","Fuel Depo",false,true)
bc:addConnection("Fujairah Intl","Fuel Depo",false,true)
bc:addConnection("InsurgentCamp","Ras Al Khaimah")
bc:addConnection("Al Dahid","InsurgentCamp")
bc:addHiddenConnection("Al Minhad AFB","Al Ain")
bc:addHiddenConnection("Lar","Lavan Island")
bc:addHiddenConnection("Lar","Kish intl")
bc:addHiddenConnection("Lar","Qeshm Island")
bc:addHiddenConnection("BandarAbbas","Lar")
bc:addHiddenConnection("Khasab","BandarAbbas")
bc:addHiddenConnection("Khasab","Moradi")
bc:addHiddenConnection("Khasab","Ras Al Khaimah")
bc:addHiddenConnection("BandarAbbas","Ras Al Khaimah")
bc:addHiddenConnection("Khasab","Sharjah")
bc:addHiddenConnection("Qeshm Island","BandarAbbas")
bc:addHiddenConnection("Al Minhad AFB","Ras Al Khaimah")
bc:addHiddenConnection("Fujairah Intl","Khasab")
bc:addHiddenConnection("Bandar Lengeh","Khasab")

-- Block automatic DynamicHybrid ground convoys on water-only links.
bc:BlockGroundConvoy("Bandar Lengeh","Kish intl")
bc:BlockGroundConvoy("Kish intl","Lavan Island")
bc:BlockGroundConvoy("Lavan Island","Foxtrot")
bc:BlockGroundConvoy("Khasab","Tunb Island AFB")
bc:BlockGroundConvoy("Sharjah","Abu Musa Island")
bc:BlockGroundConvoy("Abu Musa Island","Sirri Island")
bc:BlockGroundConvoy("Abu Musa Island","Tunb Island AFB")
bc:BlockGroundConvoy("Moradi","Bandar Lengeh")
bc:BlockGroundConvoy("Sirri Island","Bandar Lengeh")
bc:BlockGroundConvoy("Abu Musa Island","Bandar Lengeh")
bc:BlockGroundConvoy("Tunb Island AFB","Bandar Lengeh")
bc:BlockGroundConvoy("Lar","Lavan Island")
bc:BlockGroundConvoy("Lar","Kish intl")
bc:BlockGroundConvoy("Lar","Qeshm Island")
bc:BlockGroundConvoy("Khasab","BandarAbbas")
bc:BlockGroundConvoy("Moradi", "Insurgency Grid CQ37")
bc:BlockGroundConvoy("Moradi", "Qeshm Island")
bc:BlockGroundConvoy("Delta", "Qeshm Island")
bc:BlockGroundConvoy("Qeshm Island", "Echo")
bc:BlockGroundConvoy("BandarAbbas", "Qeshm-Island-Defence")
bc:BlockGroundConvoy("Kish intl", "Foxtrot")
bc:BlockGroundConvoy("Tunb Island AFB", "Tunb Defence")

TheaterInfrastructure = {
	{
		id = "khasab_defence_warehouse",
		flag = "KhasabDefenceWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Khasab",
		targetZones = { "Khasab-Defence" },
	},
	{
		id = "lar_defence_warehouse",
		flag = "LarDefenceWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Lar",
		targetZones = { "Lar-Defence" },
	},
	{
		id = "qeshm_defence_warehouse",
		flag = "QeshmDefenceWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Qeshm Island",
		targetZones = { "Qeshm-Island-Defence" },
	},
	{
		id = "bandar_lengeh_port",
		flag = "StrikePort",
		effect = "sea_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Bandar Lengeh",
		targetZones = {
			"Tunb Island AFB",
			"Abu Musa Island",
			"Sirri Island",
		},
	},
	{
		id = "dhafra_defence_warehouse",
		flag = "DhafraDefenceWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Al Dhafra",
		targetZones = { "Al Dhafra-Defence" },
	},
	{
		id = "sharjah_defence_warehouse",
		flag = "SharjaDefenceWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Sharjah",
		targetZones = { "Sharjah-Defence" },
	},
}

TheaterRegions = {
	{
		id = "qeshm",
		kind = "island",
		name = "Qeshm",
		zones = {
			{ name = "Moradi", role = "foothold" },
			{ name = "Qeshm Island", role = "core" },
			{ name = "Qeshm-Island-Defence", role = "defence" },
		},
	},
	{
		id = "tunb",
		kind = "island",
		name = "Tunb",
		zones = {
			{ name = "Tunb Island AFB", role = "core" },
			{ name = "Tunb Defence", role = "defence" },
		},
	},
	{
		id = "kish",
		kind = "island",
		name = "Kish",
		zones = {
			{ name = "Kish intl", role = "core" },
		},
	},
	{
		id = "lavan",
		kind = "island",
		name = "Lavan",
		zones = {
			{ name = "Lavan Island", role = "core" },
		},
	},
	{
		id = "abu_musa",
		kind = "island",
		name = "Abu Musa",
		zones = {
			{ name = "Abu Musa Island", role = "core" },
		},
	},
	{
		id = "sirri",
		kind = "island",
		name = "Sirri",
		zones = {
			{ name = "Sirri Island", role = "core" },
		},
	},
}

TheaterAreas = {
	{
		id = "hormuz",
		kind = "strategic_corridor",
		name = "Strait of Hormuz",
		regions = { "qeshm" },
		zones = {
			{ name = "BandarAbbas", role = "hub" },
			{ name = "Qeshm Island", role = "gateway" },
			{ name = "Delta", role = "approach" },
			{ name = "Factory", role = "support" },
			{ name = "Insurgency Grid CQ37", role = "support" },
		},
	},
	{
		id = "musandam_gateway",
		kind = "strategic_corridor",
		name = "Musandam Gateway",
		zones = {
			{ name = "Khasab", role = "gateway" },
			{ name = "Khasab-Defence", role = "defence" },
			{ name = "Alpha", role = "approach" },
			{ name = "Charlie", role = "approach" },
			{ name = "Convoy", role = "approach" },
			{ name = "Ras Al Khaimah", role = "hub" },
			{ name = "Scud City", role = "support" },
			{ name = "ChemSite", role = "resource" },
		},
	},
	{
		id = "uae_north",
		kind = "air_network",
		name = "Northern UAE Air Network",
		zones = {
			{ name = "Sharjah", role = "hub" },
			{ name = "Sharjah-Defence", role = "defence" },
			{ name = "Al Dahid", role = "approach" },
			{ name = "InsurgentCamp", role = "approach" },
			{ name = "Al Minhad AFB", role = "hub" },
			{ name = "Fujairah Intl", role = "hub" },
			{ name = "Insurgency Grid CN76", role = "support" },
		},
	},
	{
		id = "uae_south",
		kind = "air_network",
		name = "Southern UAE",
		zones = {
			{ name = "Al Dhafra", role = "hub" },
			{ name = "Al Dhafra-Defence", role = "defence" },
			{ name = "Al Huti", role = "approach" },
			{ name = "Al Khatim", role = "approach" },
			{ name = "Al Ain", role = "hub" },
			{ name = "Fuel Depo", role = "resource" },
		},
	},
	{
		id = "iran_west",
		kind = "air_network",
		name = "Western Iran",
		regions = { "kish", "lavan" },
		zones = {
			{ name = "Bandar Lengeh", role = "hub" },
			{ name = "Golf", role = "gateway" },
			{ name = "Foxtrot", role = "approach" },
			{ name = "Lar", role = "hub" },
			{ name = "Lar-Defence", role = "defence" },
			{ name = "Echo", role = "gateway" },
			{ name = "Sunny", role = "support" },
			{ name = "Ramp-Kongo", role = "support" },
		},
	},
	{
		id = "iran_north",
		kind = "mountain_corridor",
		name = "Northern Iran",
		zones = {
			{ name = "Khamets", role = "gateway" },
			{ name = "Samathe", role = "defence" },
			{ name = "Paregaan", role = "support" },
		},
	},
	{
		id = "iran_east",
		kind = "strategic_hinterland",
		name = "Eastern Iran",
		zones = {
			{ name = "Radio Tower", role = "hub" },
			{ name = "Dehbarez", role = "support" },
			{ name = "Oil Fields", role = "resource" },
			{ name = "TankFactory", role = "resource" },
			{ name = "SecretTechFacility", role = "resource" },
		},
	},
	{
		id = "gulf_islands",
		kind = "island_chain",
		name = "Gulf Islands",
		regions = { "tunb", "abu_musa", "sirri" },
	},
}

--zones.radio:addCriticalObject('CommandCenter1')
--zones.qeshmisland:addCriticalObject('CommandCenter2')
--zones.factory:addCriticalObject('FactoryBuilding1')
--zones.factory:addCriticalObject('FactoryBuilding2')
--zones.tankfactory:addCriticalObject('Factory2')
--zones.tankfactory:addCriticalObject('Factorybuildning')

zones.convoy:addCriticalObject('convoy1')
zones.convoy:addCriticalObject('convoy2')
zones.convoy:addCriticalObject('convoy3')
zones.convoy:addCriticalObject('convoy4')

if GlobalSettings.pvpEnabled == true then
	destroyGroupIfActive('qeshm-arty-Attack-Group')
	destroyGroupIfActive('Khasab-Forces-attack')
	destroyGroupIfActive('Khasab-Forces-attack-2')
else
zones.khasabdefence:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("PG_SETUP_ZONE_DESTROYED_500", "Khasab Defence"),20)
end, 'disablekhasabdefence', nil, {disablesZone = true})
zones.dhafradefence:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("PG_SETUP_ZONE_DESTROYED_500", "Dhafra Defence"),20)
end, 'disabledhafradefence', nil, {disablesZone = true})
zones.qeshmislanddefence:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("PG_SETUP_ZONE_DESTROYED_500", "Qeshm island Defence"),20)
end, 'disableqeshmislanddefence', nil, {disablesZone = true})

zones.tunbdefence:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("PG_SETUP_ZONE_DESTROYED_500", "Tunb Defence"),20)
end, 'disabletunbdefence', nil, {disablesZone = true})

zones.sharjadefence:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("PG_SETUP_ZONE_DESTROYED_500", "Sharjah Defence"),20)
end, 'disablesharjadefence', nil, {disablesZone = true})

zones.lardefence:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("PG_SETUP_ZONE_DESTROYED_500", "Lar Defence"),20)
end, 'disablelardefence', nil, {disablesZone = true})


zones.insurgentcamp:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("PG_SETUP_ZONE_DESTROYED_500", "Insurgent camp"),20)
end, 'disableinsurgentcamp', nil, {disablesZone = true})

zones.chemsite:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("PG_SETUP_ZONE_DESTROYED_500", "chemsite"),20)
end, 'disablechemsite', nil, {disablesZone = true})

zones.fueldepo:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("PG_SETUP_ZONE_DESTROYED_500", "Fueldepo"),20)
end, 'disablefueldepo', nil, {disablesZone = true})

zones.secrettechfacility:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("CA_SETUP_SECRET_TECH_FACILITY_DESTROYED"),20)
end, 'disablesecrettechfacility', nil, {disablesZone = true})

zones.tankfactory:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("CA_SETUP_TANK_FACTORY_DESTROYED"),20)
end, 'disabletankfactory', nil, {disablesZone = true})
zones.insurgencygridcn76:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_INSURGENCY_GRID_DESTROYED", "CN76"),20)
end, 'disableinsurgencygridcn76', nil, {disablesZone = true})
zones.insurgencygridcq37:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_INSURGENCY_GRID_DESTROYED", "CQ37"),20)
end, 'disableinsurgencygridcq37', nil, {disablesZone = true})
zones.scudcity:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("PG_SETUP_SCUDS_DESTROYED"),20)
end, 'disablescudcity', nil, {disablesZone = true})
zones.redcarrier:registerTrigger('lost', function(event, sender)
	sender:disableZone(true)
end, 'disableredcarrier', nil, {disablesZone = true})

Group.getByName('qeshm-arty-Attack-Group'):destroy()
zones.qeshmisland:registerTrigger('captured', function(event,sender)
	local kr = bc:getZoneByName('Qeshm Island')
	if kr.side == 2 and not CustomFlags['qeshmcaptured'] then
		if not IsGroupActive('qeshm-arty-Attack-Group') then
			Respawn.Group('qeshm-arty-Attack-Group')
            CustomFlags['qeshmcaptured'] = true
            timer.scheduleFunction(function()
            trigger.action.outTextForCoalition(2, L10N:Get("PG_EVENT_QESHM_ARTY_ATTACK"), 30)
            trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
            end, {}, timer.getTime() + 180)
		end
	
    timer.scheduleFunction(function()
    trigger.action.outTextForCoalition(2, L10N:Get("PG_EVENT_QESHM_ARTY_INTEL"), 30)
    end, {}, timer.getTime() + math.random(360, 480))
end
end, 'qeshmislandcaptured')

Group.getByName('Khasab-Forces-attack'):destroy()
Group.getByName('Khasab-Forces-attack-2'):destroy()
zones.khasab:registerTrigger('captured', function(event,sender)
	local kr = bc:getZoneByName('Khasab')
	if kr.side == 2 and not CustomFlags['khasabcaptured'] then
		if not IsGroupActive('Khasab-Forces-attack') then
			Respawn.Group('Khasab-Forces-attack')
			Respawn.Group('Khasab-Forces-attack-2')
            CustomFlags['khasabcaptured'] = true
            timer.scheduleFunction(function()
            trigger.action.outTextForCoalition(2, L10N:Get("PG_EVENT_KHASAB_SCUDS"), 30)
            trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
            end, {}, timer.getTime() + 150)
		end
	end
end, 'khasabcaptured')

end

missions = {
    ["Ras Al Khaimah"] = {	
        zone = "Ras Al Khaimah",
        missionGroup = "KhaimahEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Khaimah"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Khaimah"),
        TargetZone = "Charlie",
		radius = 2500,
        MissionType = "Escort",
		flag = 101,
		ActivateZone = "hiddenkhaimahmission"
    },
    ["Al Minhad AFB"] = {	
        zone = "Al Minhad AFB",
        missionGroup = "MinhadEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Minhad"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Minhad"),
        TargetZone = "Sharjah",
        radius = 2500,
        MissionType = "Escort",
		flag = 111,
		ActivateZone = "hiddenminhadmission"
    },
	
    Sharjah = {	
        zone = "Sharjah",
        missionGroup = "SharjahEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Sharjah"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Sharjah"),
        TargetZone = "Al Dahid",
        radius = 2500,
        MissionType = "Escort",
		order = 1,
		flag = 121,
		ActivateZone = "hiddensharjahmission"
    },
    ["Qeshm Island"] = {	
        zone = "Qeshm Island",
        missionGroup = "QeshmIslandEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Qeshm Island"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Qeshm Island"),
        TargetZone = "Moradi",
        radius = 2500,
        MissionType = "Escort",
		flag = 131,
		ActivateZone = "hiddenmoradiqeshmmission"
    },
    ["Moradi"] = {	
        zone = "Moradi",
        missionGroup = "MoradiEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Moradi"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Moradi"),
        TargetZone = "Qeshm Island",
        radius = 2500,
        MissionType = "Escort",
		flag = 141,
		ActivateZone = "hiddenmoradiqeshmmission"
    },
    ["Charlie"] = {	
        zone = "Charlie",
        missionGroup = "CharlieEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Charlie"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Charlie"),
        TargetZone = "Ras Al Khaimah",
		radius = 2500,
        MissionType = "Escort",
		flag = 151,
		ActivateZone = "hiddenkhaimahmission"
    },
    Sharjah2 = {	
        zone = "Sharjah",
        missionGroup = "SharjahEscortGroupMinhad",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Sharjah"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Sharjah"),
        TargetZone = "Al Minhad AFB",
        radius = 2500,
        MissionType = "Escort",
		order = 2,
		flag = 121,
		ActivateZone = "hiddenminhadmission"
    },
}

if GlobalSettings.pvpEnabled == true then missions = {} end

if GlobalSettings.pvpEnabled == true then
	L10N:Register('EN', {PVP_MISSION_WINNER='%s coalition wins!'})
end
local missionCompleted = false
local missionCheckReady = false
local checkMissionComplete = function(event, sender)
	if missionCompleted then return end
	if GlobalSettings.pvpEnabled == true then
		local redOwnsZone, blueOwnsZone = false, false
		for i = 1, #pvpVictoryZones do
			local side = pvpVictoryZones[i].side
			if side == 1 then redOwnsZone = true elseif side == 2 then blueOwnsZone = true end
			if redOwnsZone and blueOwnsZone then return end
		end
		local winningSide
		if redOwnsZone then winningSide = 1 elseif blueOwnsZone then winningSide = 2 else return end
		local endingFlag = 181
		local winnerMessage = L10N:Format("PVP_MISSION_WINNER", L10N:Get(winningSide == 1 and "ZONE_SIDE_RED" or "ZONE_SIDE_BLUE"))
		missionCompleted = true
		trigger.action.setUserFlag(180, true)

		timer.scheduleFunction(function()
			trigger.action.outSoundForCoalition(winningSide, "BH.ogg")
		end, {}, timer.getTime() + 2)
		if AutoRestart then
			trigger.action.outText(winnerMessage .. "\n\n" .. L10N:Get("MISSION_COMPLETE_AUTORESTART"), 120)
			bc._persistenceResetPending = true
			Utils.saveTable(bc.saveFile, 'zonePersistance', {})
			if resetSaveFileAndFarp then
				resetSaveFileAndFarp()
			end
			timer.scheduleFunction(function()
				trigger.action.setUserFlag(endingFlag, true)
			end, {}, timer.getTime() + 5)
		else
			trigger.action.outText(winnerMessage .. "\n\n" .. L10N:Get("MISSION_COMPLETE_MANUAL_RESTART"), 120)
			local subMenu = missionCommands.addSubMenuForCoalition(winningSide, L10N:Get("MENU_RESTART_AND_RESET"), nil)
			missionCommands.addCommandForCoalition(winningSide, L10N:Get("COMMON_YES"), subMenu, function()
				bc._persistenceResetPending = true
				Utils.saveTable(bc.saveFile, 'zonePersistance', {})
				if resetSaveFileAndFarp then
					resetSaveFileAndFarp()
				end
				trigger.action.outText(L10N:Get("MISSION_RESTARTING_NOW"), 120)
				timer.scheduleFunction(function()
					trigger.action.setUserFlag(endingFlag, true)
				end, {}, timer.getTime() + 5)
			end)
			missionCommands.addCommandForCoalition(winningSide, L10N:Get("COMMON_NO"), subMenu, function()
			end)
		end
		return
	end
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

if GlobalSettings.pvpEnabled ~= true then
for i,v in ipairs(bc:getZones()) do
	v:registerTrigger('lost', checkMissionComplete, 'missioncompleted')
	v:registerTrigger('destroyed', checkMissionComplete, 'missioncompleted')
end
end

timer.scheduleFunction(function()
	checkMissionComplete(nil, nil)
	local roamPrefixes = {
		"Red Armour Group",
		"Red SAM AAA #",
		"Red SAM AAA 2 #",
		"Red SAM AAA 5 #",
		"Red SAM AAA 6 #",
		"Red SAM AAA 7 #",
		"Red SAM AAA 8 #",
		"Red SAM AAA 9 #",
		"Red SAM AAA 10 #",
		"Red SAM SHORAD",
		'Red Armor Group',
		"Red Mech group",
		"Red Special",
	}
	if GlobalSettings.pvpEnabled == true then
		roamPrefixes[#roamPrefixes + 1] = "^Blue Armor Modern #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue Armor Coldwar #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue Armor Vietnam #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue SAM AAA Gepard #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue SAM AAA Vulcan #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue SAM SHORAD Avenger #"
	end
	if not DisableZonePatrol then bc:roamGroupsToLocalSubZone(roamPrefixes,  30, nil, { groupMin = 10, groupMax = 45, zoneMin = 120, zoneMax = 360, cycleMin = 420, cycleMax = 720 }) end
	bc:roamGroupsToLocalSubZone({
		'Molniya #',
		'Rezky #',
		'SpeedBoats #',
		'Grisha #',
		'MissileBoat #',
		'FacLa #',
	},  30, nil, { groupMin = 60, groupMax = 180, zoneMin = 120, zoneMax = 360, cycleMin = 3600, cycleMax = 3600, carrierRangeNm = 120 })
end,{},timer.getTime()+30)

zones.convoy:registerTrigger('lost', function (event, sender)
	local convoyItems = {'convoy1', 'convoy2', 'convoy3', 'convoy4'}
	
	local message = L10N:Get("PG_SETUP_CONVOY_LIBERATED")
	local totalLost = 0
	for i,v in ipairs(convoyItems) do
		if not StaticObject.getByName(v) then
			totalLost = totalLost + 1
		end
	end
	
	if totalLost > 0 then
		local percentLost = math.ceil((totalLost / #convoyItems) * 100)
		percentLost = math.min(percentLost, 100)
		percentLost = math.max(percentLost, 1)
		message = L10N:Format("PG_SETUP_CONVOY_LOST_TRUCKS", message, percentLost)
	else
		message = L10N:Format("PG_SETUP_CONVOY_RECOVERED_ALL", message)
	end
	
	local creditsEarned = (#convoyItems - totalLost) * 250
	message = L10N:Format("PG_SETUP_REWARD_CREDITS", message, creditsEarned)
	
	bc:addFunds(2, creditsEarned)
	
	trigger.action.outTextForCoalition(2, message, 15)
end, 'convoyLost', 1)

local showCredIncrease = function(event, sender)
	trigger.action.outTextForCoalition(sender.side, L10N:Format("PG_SETUP_CREDITS_PER_HOUR", math.floor(sender.income * 360)), 5)
end

zones.oilfields:registerTrigger('captured', showCredIncrease, 'oilfieldcaptured')
zones.factory:registerTrigger('captured', showCredIncrease, 'factorycaptured')


zones.bandarabbas:registerTrigger('captured', function(event, sender)
	local kr = bc:getZoneByName('BandarAbbas')
	if kr.side == 1 then
		local krforces = { 'Bandar-gforce-1', 'Bandar-gforce-2', 'Bandar-gforce-3', 'Bandar-tforce-1' }
		for _, v in ipairs(krforces) do
			local g = Group.getByName(v)
			if g then
				g:destroy()
			end
		end
	end
end, 'bandarabbascaptured')

local SHOP_PRICE_DEFAULTS = {
  replaceawacs = 1000,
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
  groundattack  = 1000,
  zinf          = 500,
  zhawk         = 2000, -- HAWK zone upgrade
  zavenger      = 1000, -- Avenger zone upgrade
  zroland       = 1000, -- Roland zone upgrade
  zgepard       = 750, -- Gepard zone upgrade
  zvulcan       = 500, -- Vulcan zone upgrade
  zcram         = 1500, -- C-RAM zone upgrade
  zsam          = 2000,
  zirist        = 3000,
  ziristpve     = 2500,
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
  groundattack   = 5,
  dynamicdecoy   = 1,
  dynamicstatic  = 4,
  dynamicarco    = 3,
  dynamictexaco  = 3,
  replaceawacs   = 3,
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
  zsam          = 6,
  zirist        = 4,
  ziristpve     = 4,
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

local smokeTargetMenu = nil
bc:registerShopItem('smoke', LTGet("SYRIA_SHOP_ITEM_SMOKE_MARKERS"), ShopPrices.smoke, function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params, ownerSide)
	if GlobalSettings.pvpEnabled == true then
		local zoneObj = params.zone
		if (ownerSide ~= 1 and ownerSide ~= 2) or not zoneObj
			or bc.indexedZones[zoneObj.zone] ~= zoneObj or not zoneObj.active or zoneObj.isHidden
			or zoneObj.side ~= 3 - ownerSide or zoneObj.suspended then
			return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
		end
		bc:smokeTargets(zoneObj, ownerSide)
		trigger.action.outTextForCoalition(ownerSide, L10N:Format("SYRIA_SHOP_TARGETS_RED_SMOKE", zoneObj.zone), 15)
		return nil
	end
	if params.zone and params.zone.side == 1 and not params.zone.suspended then
		bc:smokeTargets(params.zone)
		trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_TARGETS_RED_SMOKE", params.zone.zone), 15)
	else
		return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
	end
end)
bc.shopItems['smoke'].groupZoneSelector = {
	targetzoneside = 1,
	targetzonesideByCoalition = GlobalSettings.pvpEnabled == true and { [1] = 2, [2] = 1 } or nil,
	candidateBucketByCoalition = GlobalSettings.pvpEnabled == true and { [1] = 'blue_unsuspended', [2] = 'enemy_unsuspended' } or nil,
	refreshTagsByCoalition = GlobalSettings.pvpEnabled == true and { [1] = { 'friendly_targets' }, [2] = { 'enemy_targets' } } or nil,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}
local flareTargetMenu = nil
bc:registerShopItem('flare', LTGet("SYRIA_SHOP_ITEM_FLARE_MARKERS"), ShopPrices.flare, function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params, ownerSide)
	if GlobalSettings.pvpEnabled == true then
		local zoneObj = params.zone
		if (ownerSide ~= 1 and ownerSide ~= 2) or not zoneObj
			or bc.indexedZones[zoneObj.zone] ~= zoneObj or not zoneObj.active or zoneObj.isHidden
			or zoneObj.side ~= 3 - ownerSide or zoneObj.suspended then
			return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
		end
		bc:flareTargets(zoneObj, ownerSide)
		trigger.action.outTextForCoalition(ownerSide, L10N:Format("SYRIA_SHOP_TARGETS_RED_FLARE", zoneObj.zone), 15)
		return nil
	end
	if params.zone and params.zone.side == 1 and not params.zone.suspended then
		bc:flareTargets(params.zone)
		trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_TARGETS_RED_FLARE", params.zone.zone), 15)
	else
		return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
	end
end)
bc.shopItems['flare'].groupZoneSelector = {
	targetzoneside = 1,
	targetzonesideByCoalition = GlobalSettings.pvpEnabled == true and { [1] = 2, [2] = 1 } or nil,
	candidateBucketByCoalition = GlobalSettings.pvpEnabled == true and { [1] = 'blue_unsuspended', [2] = 'enemy_unsuspended' } or nil,
	refreshTagsByCoalition = GlobalSettings.pvpEnabled == true and { [1] = { 'friendly_targets' }, [2] = { 'enemy_targets' } } or nil,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}

local illumTargetMenu = nil
bc:registerShopItem('illum', LTGet("SYRIA_SHOP_ITEM_ILLUMINATION"), ShopPrices.illum, function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params, ownerSide)
	if GlobalSettings.pvpEnabled == true then
		local zoneObj = params.zone
		if (ownerSide ~= 1 and ownerSide ~= 2) or not zoneObj
			or bc.indexedZones[zoneObj.zone] ~= zoneObj or not zoneObj.active or zoneObj.isHidden
			or zoneObj.side ~= 3 - ownerSide or zoneObj.suspended then
			return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
		end
		bc:illumTargets(zoneObj, ownerSide)
		trigger.action.outTextForCoalition(ownerSide, L10N:Format("SYRIA_SHOP_TARGETS_ILLUMINATED", zoneObj.zone), 15)
		return nil
	end
	if params.zone and params.zone.side == 1 and not params.zone.suspended then
		bc:illumTargets(params.zone)
		trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_TARGETS_ILLUMINATED", params.zone.zone), 15)
	else
		return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
	end
end)
bc.shopItems['illum'].groupZoneSelector = {
	targetzoneside = 1,
	targetzonesideByCoalition = GlobalSettings.pvpEnabled == true and { [1] = 2, [2] = 1 } or nil,
	candidateBucketByCoalition = GlobalSettings.pvpEnabled == true and { [1] = 'blue_unsuspended', [2] = 'enemy_unsuspended' } or nil,
	refreshTagsByCoalition = GlobalSettings.pvpEnabled == true and { [1] = { 'friendly_targets' }, [2] = { 'enemy_targets' } } or nil,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}

-----------------------------------------------DYNAMIC SHOP ------------------------------------------


-- National CAP support.
do
local capRows
if GlobalSettings.pvpEnabled == true then
	local blueRow = _DATABASE.Templates.Groups[capTemplate]
	local redName = Era == 'Vietnam' and 'RED_CAP_Template_VT' or (Era == 'Coldwar' and 'RED_CAP_Template_CW' or 'RED_CAP_Template')
	local redRow = _DATABASE.Templates.Groups[redName]
	if not blueRow or blueRow.CoalitionID ~= 2 or blueRow.CategoryID ~= Group.Category.AIRPLANE or #blueRow.Template.units == 0 then blueRow = false end
	if not redRow or redRow.CoalitionID ~= 1 or redRow.CategoryID ~= Group.Category.AIRPLANE or #redRow.Template.units == 0 then redRow = false end
	capRows = { [1] = redRow, [2] = blueRow }
end
bc:registerShopItem('dynamiccap', LTGet("SYRIA_SHOP_ITEM_CAP_FLIGHT"), ShopPrices.dynamiccap, function(sender, ownerSide)
    if GlobalSettings.pvpEnabled == true then
        if sender.flightBySide[ownerSide] then return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "CAP") end
        return LTGet("SYRIA_SHOP_CHOOSE_SPAWN_ZONE")
    end
    if capActive then
        return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "CAP")
    end
		if capParentMenu then
		return LTGet("SYRIA_SHOP_CHOOSE_SPAWN_ZONE")
	end
    buildCapMenu()
	trigger.action.outTextForCoalition(2, L10N:Get("SYRIA_SHOP_CAP_REQUESTED"), 20)
    return
end,
function (sender, params, ownerSide)
    if GlobalSettings.pvpEnabled == true then
        if sender.flightBySide[ownerSide] then return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "CAP") end
        if not params or not params.zone then return LTGet("SYRIA_SHOP_CHOOSE_SPAWN_ZONE") end
        local zone = params.zone
        if zone.side ~= ownerSide or (zone.suspended and not zone._idleSuspended) then return LTGet("SYRIA_SHOP_CAN_ONLY_SPAWN_FRIENDLY") end
        return spawnCapAt(zone.zone, tonumber(params.heading) or 45, tonumber(params.leg) or 0,
            ownerSide, params._shopPurchaseContext, sender, zone)
    end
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

	trigger.action.outTextForCoalition(2, L10N:Get("SYRIA_SHOP_CAP_REQUESTED"), 20)
    return
end, nil, capRows and 'CAP' or nil, capRows)
bc.shopItems['dynamiccap'].groupZoneSelector = {
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, ownerSide)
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
				remember(missionCommands.addCommandForGroup(groupId, localizedHeadingLabel(headingName, T), zoneMenu, bcRef.buyShopItem, bcRef, GlobalSettings.pvpEnabled == true and ownerSide or 2, itemInfo.id, {
					zone = zoneObj,
					heading = 45,
					leg = 0,
				}, groupId, groupObj))
			else
				local headingVal = capHeadings[headingName]
				local headingMenu = remember(missionCommands.addSubMenuForGroup(groupId, localizedHeadingLabel(headingName, T), zoneMenu))
				for _, legName in ipairs({ "10 NM Leg", "20 NM Leg", "30 NM Leg", "40 NM Leg", "50 NM Leg" }) do
					local legVal = capLegs[legName]
					remember(missionCommands.addCommandForGroup(groupId, localizedLegLabel(legName, T), headingMenu, bcRef.buyShopItem, bcRef, GlobalSettings.pvpEnabled == true and ownerSide or 2, itemInfo.id, {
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
end

-- End national CAP support.

bc:registerShopItem('dynamicarco', LTGet("SYRIA_SHOP_ITEM_TANKER_DROGUE"), ShopPrices.dynamicarco, function(sender, ownerSide)
	if GlobalSettings.pvpEnabled == true then
		ownerSide = ownerSide or coalition.side.BLUE
		local runtime = bc.dynamicTankersBySide[ownerSide]["arco"]
		if runtime.active then return LTFormat("SYRIA_SHOP_AIRCRAFT_STILL_AIRBORNE", "Arco") end
		if runtime.requestMenu then return LTGet("SYRIA_SHOP_CHOOSE_SPAWN_ZONE") end
		buildArcoMenu(ownerSide)
		trigger.action.outTextForCoalition(ownerSide, L10N:Get("SYRIA_SHOP_TANKER_DROGUE_UNLOCKED"), 20)
		return
	end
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
function (sender, params, delayMenuRefresh, ownerSide)
	if GlobalSettings.pvpEnabled == true then
		ownerSide = ownerSide or coalition.side.BLUE
		local runtime = bc.dynamicTankersBySide[ownerSide]["arco"]
		if runtime.active then return LTFormat("SYRIA_SHOP_AIRCRAFT_STILL_AIRBORNE", "Arco") end
		if params and params.zone then
			local source = bc:getZoneByName(params.zone.zone)
			if source ~= params.zone or source.side ~= ownerSide or not source.active or source.isHidden then return LTGet("SYRIA_SHOP_CAN_ONLY_SPAWN_FRIENDLY") end
			spawnArcoAt(source.zone, tonumber(params.heading) or 45, tonumber(params.leg) or 0, nil, nil, delayMenuRefresh, ownerSide, source)
			return
		end
		buildArcoMenu(ownerSide)
		trigger.action.outTextForCoalition(ownerSide, L10N:Get("SYRIA_SHOP_TANKER_DROGUE_UNLOCKED"), 20)
		return
	end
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
	stablePurchaseOptions = true,
	targetzoneside = 2,
	includeSuspended = true,
	sortPolicy = 'friendly_frontline',
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, ownerSide)
		local menuSide = GlobalSettings.pvpEnabled == true and (ownerSide or coalition.side.BLUE) or 2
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
				remember(missionCommands.addCommandForGroup(groupId, localizedHeadingLabel(headingName, T), zoneMenu, bcRef.buyShopItem, bcRef, menuSide, itemInfo.id, {
					zone = zoneObj,
					heading = 45,
					leg = 0,
				}, groupId, groupObj))
			else
				local headingVal = capHeadings[headingName]
				local headingMenu = remember(missionCommands.addSubMenuForGroup(groupId, localizedHeadingLabel(headingName, T), zoneMenu))
				for _, legName in ipairs({ "10 NM Leg", "20 NM Leg", "30 NM Leg", "40 NM Leg", "50 NM Leg" }) do
					local legVal = capLegs[legName]
					remember(missionCommands.addCommandForGroup(groupId, localizedLegLabel(legName, T), headingMenu, bcRef.buyShopItem, bcRef, menuSide, itemInfo.id, {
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

bc:registerShopItem('dynamictexaco', LTGet("SYRIA_SHOP_ITEM_TANKER_BOOM"), ShopPrices.dynamictexaco, function(sender, ownerSide)
	if GlobalSettings.pvpEnabled == true then
		ownerSide = ownerSide or coalition.side.BLUE
		local runtime = bc.dynamicTankersBySide[ownerSide]["texaco"]
		if runtime.active then return LTFormat("SYRIA_SHOP_AIRCRAFT_STILL_AIRBORNE", "Texaco") end
		if runtime.requestMenu then return LTGet("SYRIA_SHOP_CHOOSE_SPAWN_ZONE") end
		buildTexacoMenu(ownerSide)
		trigger.action.outTextForCoalition(ownerSide, L10N:Get("SYRIA_SHOP_TANKER_BOOM_UNLOCKED"), 20)
		return
	end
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
function (sender, params, delayMenuRefresh, ownerSide)
	if GlobalSettings.pvpEnabled == true then
		ownerSide = ownerSide or coalition.side.BLUE
		local runtime = bc.dynamicTankersBySide[ownerSide]["texaco"]
		if runtime.active then return LTFormat("SYRIA_SHOP_AIRCRAFT_STILL_AIRBORNE", "Texaco") end
		if params and params.zone then
			local source = bc:getZoneByName(params.zone.zone)
			if source ~= params.zone or source.side ~= ownerSide or not source.active or source.isHidden then return LTGet("SYRIA_SHOP_CAN_ONLY_SPAWN_FRIENDLY") end
			spawnTexacoAt(source.zone, tonumber(params.heading) or 45, tonumber(params.leg) or 0, nil, nil, delayMenuRefresh, ownerSide, source)
			return
		end
		buildTexacoMenu(ownerSide)
		trigger.action.outTextForCoalition(ownerSide, L10N:Get("SYRIA_SHOP_TANKER_BOOM_UNLOCKED"), 20)
		return
	end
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
	stablePurchaseOptions = true,
	targetzoneside = 2,
	includeSuspended = true,
	sortPolicy = 'friendly_frontline',
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, ownerSide)
		local menuSide = GlobalSettings.pvpEnabled == true and (ownerSide or coalition.side.BLUE) or 2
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
				remember(missionCommands.addCommandForGroup(groupId, localizedHeadingLabel(headingName, T), zoneMenu, bcRef.buyShopItem, bcRef, menuSide, itemInfo.id, {
					zone = zoneObj,
					heading = 45,
					leg = 0,
				}, groupId, groupObj))
			else
				local headingVal = capHeadings[headingName]
				local headingMenu = remember(missionCommands.addSubMenuForGroup(groupId, localizedHeadingLabel(headingName, T), zoneMenu))
				for _, legName in ipairs({ "10 NM Leg", "20 NM Leg", "30 NM Leg", "40 NM Leg", "50 NM Leg" }) do
					local legVal = capLegs[legName]
					remember(missionCommands.addCommandForGroup(groupId, localizedLegLabel(legName, T), headingMenu, bcRef.buyShopItem, bcRef, menuSide, itemInfo.id, {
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

-- PvP AWACS replacement.
if GlobalSettings.pvpEnabled == true then
    bc:registerShopItem('replaceawacs', LTGet("PVP_AWACS_REPLACEMENT_ITEM"), ShopPrices.replaceawacs, function(_, ownerSide)
        return bc:replaceLostAwacs(ownerSide)
    end)
end
-- End PvP AWACS replacement.

-- National CAS support.
do
local casRows
if GlobalSettings.pvpEnabled == true then
	local blueRow = _DATABASE.Templates.Groups[casTemplate]
	local redName = Era == 'Vietnam' and 'RED_DynamicCas_Template_VT' or (Era == 'Coldwar' and 'RED_DynamicCas_Template_CW' or 'RED_DynamicCas_Template')
	local redRow = _DATABASE.Templates.Groups[redName]
	if not blueRow or blueRow.CoalitionID ~= 2 or blueRow.CategoryID ~= Group.Category.AIRPLANE or #blueRow.Template.units == 0 then blueRow = false end
	if not redRow or redRow.CoalitionID ~= 1 or redRow.CategoryID ~= Group.Category.AIRPLANE or #redRow.Template.units == 0 then redRow = false end
	casRows = { [1] = redRow, [2] = blueRow }
end
bc:registerShopItem('dynamiccas', LTGet("SYRIA_SHOP_ITEM_CAS_FLIGHT"), ShopPrices.dynamiccas,
function(sender, ownerSide)
    if GlobalSettings.pvpEnabled == true then
        if ownerSide ~= 1 and ownerSide ~= 2 then return false end
        if sender.flightBySide[ownerSide] then return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "CAS") end
        return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
    end
    if casActive then
        return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "CAS")
    end
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params, ownerSide)
    if GlobalSettings.pvpEnabled == true then
        if ownerSide ~= 1 and ownerSide ~= 2 then return false end
        if sender.flightBySide[ownerSide] then return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "CAS") end
        local target = params and params.zone
        if not target or bc.indexedZones[target.zone] ~= target or target.side ~= 3 - ownerSide
            or not target.active or target.isHidden or target.suspended then return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY") end
        local minNM = 25
        local originName, dist, origin = findClosestBlueZoneOutside(target.zone, minNM, ownerSide)
        if not originName then return LTFormat("SYRIA_SHOP_NO_FRIENDLY_SPAWN", "CAS") end
        local offset = (dist and dist < minNM) and (minNM - dist) or 0
        return spawnCasAt(originName, target.zone, offset, ownerSide, params._shopPurchaseContext, sender, origin, target)
    end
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
end, nil, casRows and 'CAS' or nil, casRows)
bc.shopItems['dynamiccas'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	allow = function(zoneObj)
		return zoneObj.side == 1
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}
if GlobalSettings.pvpEnabled == true then
	local selector = bc.shopItems['dynamiccas'].groupZoneSelector
	selector.targetzonesideByCoalition = { [1] = 2, [2] = 1 }
	selector.candidateBucketByCoalition = { [1] = 'blue_unsuspended', [2] = 'enemy_unsuspended' }
	selector.refreshTagsByCoalition = { [1] = { 'friendly_targets' }, [2] = { 'enemy_targets' } }
	selector.allow = function(zoneObj) return zoneObj.active == true and (not zoneObj.suspended or zoneObj._idleSuspended) end
end
end

-- End national CAS support.

-- Blue-only DECOY support.
do
local decoyRows
if GlobalSettings.pvpEnabled == true then
	local blueRow = (Era ~= 'Vietnam' or (AvailableShopItems and AvailableShopItems.dynamicdecoy)) and _DATABASE.Templates.Groups[decoyTemplate] or false
	if blueRow and (blueRow.CoalitionID ~= 2 or blueRow.CategoryID ~= Group.Category.AIRPLANE or #blueRow.Template.units == 0) then blueRow = false end
	decoyRows = { [2] = blueRow }
end
bc:registerShopItem('dynamicdecoy', LTGet("SYRIA_SHOP_ITEM_TALD_DECOY"), ShopPrices.dynamicdecoy,
function(sender, ownerSide)
    if GlobalSettings.pvpEnabled == true then
        if ownerSide ~= 2 then return false end
        if sender.flightBySide[2] then return function(T)
            local Tr = LT(T)
            return Tr:Format("SYRIA_SHOP_MISSION_STILL_PROGRESS", Tr:Get("SYRIA_SHOP_LABEL_DECOY"))
        end end
        return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
    end
    if decoyActive then
        return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "Decoy")
    end
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params, ownerSide)
    if GlobalSettings.pvpEnabled == true then
        if ownerSide ~= 2 then return false end
        if sender.flightBySide[2] then return function(T)
            local Tr = LT(T)
            return Tr:Format("SYRIA_SHOP_MISSION_STILL_PROGRESS", Tr:Get("SYRIA_SHOP_LABEL_DECOY"))
        end end
        local target = params and params.zone
        if not target or bc.indexedZones[target.zone] ~= target or target.side ~= 1
            or not target.active or target.isHidden or target.suspended then return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY") end
        local minNM = 40
        local originName, dist, origin = findClosestBlueZoneOutside(target.zone, minNM, ownerSide)
        if not originName then return function(T)
            local Tr = LT(T)
            return Tr:Format("SYRIA_SHOP_NO_FRIENDLY_SPAWN", Tr:Get("SYRIA_SHOP_LABEL_DECOY"))
        end end
        local offset = (dist and dist < minNM) and (minNM - dist) or 0
        return spawnDecoyAt(originName, target.zone, offset, nil, params.pushMode, nil,
            ownerSide, params._shopPurchaseContext, sender, target, origin)
    end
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
end, nil, decoyRows and 'DECOY' or nil, decoyRows)
bc.shopItems['dynamicdecoy'].groupZoneSelector = {
	stablePurchaseOptions = true,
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
if GlobalSettings.pvpEnabled == true then
	bc.shopItems['dynamicdecoy'].groupZoneSelector.allow = function(zoneObj)
		return zoneObj.side == 1 and zoneObj.active == true and not zoneObj.isHidden and (not zoneObj.suspended or zoneObj._idleSuspended)
	end
end
end


-- National SEAD support.
do
local seadRows
if GlobalSettings.pvpEnabled == true then
	local blueRow = _DATABASE.Templates.Groups[seadTemplate]
	local redName = Era == 'Vietnam' and 'RED_DynamicSead_Template_VT' or (Era == 'Coldwar' and 'RED_DynamicSead_Template_CW' or 'RED_DynamicSead_Template')
	local redRow = _DATABASE.Templates.Groups[redName]
	if not blueRow or blueRow.CoalitionID ~= 2 or blueRow.CategoryID ~= Group.Category.AIRPLANE or #blueRow.Template.units == 0 then blueRow = false end
	if not redRow or redRow.CoalitionID ~= 1 or redRow.CategoryID ~= Group.Category.AIRPLANE or #redRow.Template.units == 0 then redRow = false end
	seadRows = { [1] = redRow, [2] = blueRow }
end
bc:registerShopItem('dynamicsead', LTGet("SYRIA_SHOP_ITEM_SEAD_FLIGHT"), ShopPrices.dynamicsead,
function(sender, ownerSide)
    if GlobalSettings.pvpEnabled == true then
        if ownerSide ~= 1 and ownerSide ~= 2 then return false end
        if sender.flightBySide[ownerSide] then return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "SEAD") end
        return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
    end
    if seadActive then
        return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "SEAD")
    end
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params, ownerSide)
    if GlobalSettings.pvpEnabled == true then
        if ownerSide ~= 1 and ownerSide ~= 2 then return false end
        if sender.flightBySide[ownerSide] then return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "SEAD") end
        local target = params and params.zone
        if not target or bc.indexedZones[target.zone] ~= target or target.side ~= 3 - ownerSide
            or not target.active or target.isHidden or target.suspended then return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY") end
        local groundMinNM, attackOffsetNM = getSeadDistancesForZone(target.zone, 25)
        local minNM = AIAttackTakeoffFromGround == true and groundMinNM or attackOffsetNM
        local originName, dist, origin = findClosestBlueZoneOutside(target.zone, minNM, ownerSide)
        if not originName then return LTFormat("SYRIA_SHOP_NO_FRIENDLY_SPAWN", "SEAD") end
        local offset = (dist and dist < minNM) and (minNM - dist) or 0
        return spawnSeadAt(originName, target.zone, offset, nil, params.pushMode, attackOffsetNM,
            ownerSide, params._shopPurchaseContext, sender, origin, target)
    end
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
end, nil, seadRows and 'SEAD' or nil, seadRows)
bc.shopItems['dynamicsead'].groupZoneSelector = {
	stablePurchaseOptions = true,
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, ownerSide)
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
		remember(missionCommands.addCommandForGroup(groupId, T:Get(autoPushLabel), zoneMenu, bcRef.buyShopItem, bcRef, GlobalSettings.pvpEnabled == true and ownerSide or 2, itemInfo.id, {
			zone = zoneObj,
			pushMode = "auto",
		}, groupId, groupObj))
		remember(missionCommands.addCommandForGroup(groupId, T:Get("SYRIA_SHOP_SEAD_PUSH_ON_COMMAND"), zoneMenu, bcRef.buyShopItem, bcRef, GlobalSettings.pvpEnabled == true and ownerSide or 2, itemInfo.id, {
			zone = zoneObj,
			pushMode = "command",
		}, groupId, groupObj))
	end,
	allow = function(zoneObj)
		return zoneObj.side == 1
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}
if GlobalSettings.pvpEnabled == true then
	local selector = bc.shopItems['dynamicsead'].groupZoneSelector
	selector.targetzonesideByCoalition = { [1] = 2, [2] = 1 }
	selector.candidateBucketByCoalition = { [1] = 'blue_unsuspended', [2] = 'enemy_unsuspended' }
	selector.refreshTagsByCoalition = { [1] = { 'friendly_targets' }, [2] = { 'enemy_targets' } }
	selector.allow = function(zoneObj) return zoneObj.active == true and (not zoneObj.suspended or zoneObj._idleSuspended) end
end
end

-- End national SEAD support.

local GroundAttackExcludedZones = {
	["Tunb Island AFB"] = true,
	["Tunb Defence"] = true,
	["Abu Musa Island"] = true,
	["Sirri Island"] = true,
}

bc:registerShopItem('groundattack', LTGet("SYRIA_SHOP_ITEM_GROUND_ATTACK"), ShopPrices.groundattack,
function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
	if GlobalSettings.pvpEnabled == true then
		if params.zone and GroundAttackExcludedZones[params.zone.zone] then return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY") end
		return bc:launchPlayerGroundAttack(params.zone, params.allowFarp, params._shopPurchaseContext)
	end
	if params.zone and params.zone.side == 1 and not params.zone.suspended and not isCarrierZoneName(params.zone.zone) and not GroundAttackExcludedZones[params.zone.zone] then
		return bc:launchPlayerGroundAttack(params.zone, params.allowFarp)
	else
		return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
	end
end)
bc.shopItems['groundattack'].groupZoneSelector = {
	reuseFriendlyFarp = true,
	targetzoneside = 1,
	targetzonesideByCoalition = GlobalSettings.pvpEnabled == true and { [1] = 2, [2] = 1 } or nil,
	candidateBucketByCoalition = GlobalSettings.pvpEnabled == true and { [1] = 'blue_unsuspended', [2] = 'enemy_unsuspended' } or nil,
	refreshTagsByCoalition = GlobalSettings.pvpEnabled == true and { [1] = { 'friendly_targets' }, [2] = { 'enemy_targets' } } or nil,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	allow = function(zoneObj)
		return GlobalSettings.pvpEnabled == true or zoneObj.side == 1
	end,
	extraPredicate = function(zoneObj)
		return (GlobalSettings.pvpEnabled ~= true or zoneObj.active) and not isCarrierZoneName(zoneObj.zone) and not GroundAttackExcludedZones[zoneObj.zone]
	end,
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, ownerSide, knownFriendlyFarp)
		local function remember(handle)
			if rememberHandle then
				return rememberHandle(handle)
			end
			if handle then
				track[#track + 1] = handle
			end
			return handle
		end

		local pvpEnabled = GlobalSettings.pvpEnabled == true
		local purchaseSide = pvpEnabled and ownerSide or 2
		local hasFriendlyDynamicFarp = false
		if pvpEnabled or knownFriendlyFarp ~= nil then
			hasFriendlyDynamicFarp = knownFriendlyFarp
		else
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
		end
		if hasFriendlyDynamicFarp then
			local T = L10N:ForGroup(groupId)
			local zoneMenu = remember(missionCommands.addSubMenuForGroup(groupId, label, parentMenu))
			remember(missionCommands.addCommandForGroup(groupId, T:Get("SYRIA_SHOP_DEPLOY_FROM_FARP"), zoneMenu, function() end))
			remember(missionCommands.addCommandForGroup(groupId, T:Get("COMMON_YES"), zoneMenu, bcRef.buyShopItem, bcRef, purchaseSide, itemInfo.id, {
				zone = zoneObj,
				allowFarp = true,
			}, groupId, groupObj))
			remember(missionCommands.addCommandForGroup(groupId, T:Get("COMMON_NO"), zoneMenu, bcRef.buyShopItem, bcRef, purchaseSide, itemInfo.id, {
				zone = zoneObj,
				allowFarp = false,
			}, groupId, groupObj))
			return
		end

		remember(missionCommands.addCommandForGroup(groupId, label, parentMenu, bcRef.buyShopItem, bcRef, purchaseSide, itemInfo.id, {
			zone = zoneObj,
		}, groupId, groupObj))
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}

-- National BOMBER support.
do
local bomberRows
if GlobalSettings.pvpEnabled == true then
	local blueRow = _DATABASE.Templates.Groups[bombTemplate]
	local redName = Era == 'Vietnam' and 'RED_DynamicBomber_Template_VT' or (Era == 'Coldwar' and 'RED_DynamicBomber_Template_CW' or 'RED_DynamicBomber_Template')
	local redRow = _DATABASE.Templates.Groups[redName]
	if not blueRow or blueRow.CoalitionID ~= 2 or blueRow.CategoryID ~= Group.Category.AIRPLANE or #blueRow.Template.units == 0 then blueRow = false end
	if not redRow or redRow.CoalitionID ~= 1 or redRow.CategoryID ~= Group.Category.AIRPLANE or #redRow.Template.units == 0 then redRow = false end
	bomberRows = { [1] = redRow, [2] = blueRow }
end
bc:registerShopItem('dynamicbomb', LTGet("SYRIA_SHOP_ITEM_BOMBER_FLIGHT"), ShopPrices.dynamicbomb,
function(sender, ownerSide)
    if GlobalSettings.pvpEnabled == true then
        if ownerSide ~= 1 and ownerSide ~= 2 then return false end
        if sender.flightBySide[ownerSide] then return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "Bomber") end
        return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
    end
    if bomberActive then
        return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "Bomb")
    end
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params, ownerSide)
    if GlobalSettings.pvpEnabled == true then
        if ownerSide ~= 1 and ownerSide ~= 2 then return false end
        if sender.flightBySide[ownerSide] then return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "Bomber") end
        local target = params and params.zone
        if not target or bc.indexedZones[target.zone] ~= target or target.side ~= 3 - ownerSide
            or not target.active or target.isHidden or target.suspended then return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY") end
        local minNM = 25
        local originName, dist, origin = findClosestBlueZoneOutside(target.zone, minNM, ownerSide)
        if not originName then return LTFormat("SYRIA_SHOP_NO_FRIENDLY_SPAWN", "Bomber") end
        local offset = (dist and dist < minNM) and (minNM - dist) or 0
        return spawnBomberAt(originName, target.zone, offset, ownerSide, params._shopPurchaseContext, sender, origin, target)
    end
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
end, nil, bomberRows and 'BOMBER' or nil, bomberRows)
bc.shopItems['dynamicbomb'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	allow = function(zoneObj)
		return zoneObj.side == 1
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}
if GlobalSettings.pvpEnabled == true then
	local selector = bc.shopItems['dynamicbomb'].groupZoneSelector
	selector.targetzonesideByCoalition = { [1] = 2, [2] = 1 }
	selector.candidateBucketByCoalition = { [1] = 'blue_unsuspended', [2] = 'enemy_unsuspended' }
	selector.refreshTagsByCoalition = { [1] = { 'friendly_targets' }, [2] = { 'enemy_targets' } }
	selector.allow = function(zoneObj) return zoneObj.active == true and (not zoneObj.suspended or zoneObj._idleSuspended) end
end
end

-- End national BOMBER support.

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
			'Abu Musa Island',
			'Al Dhafra',
			'Al Ain',
			'Fujairah Intl',
			'Al Minhad AFB',
			'Sharjah',
			'Ras Al Khaimah',
			'BandarAbbas',
			'Lar',
			'Qeshm Island',
			'Kish intl',
			'Khasab',
			'Sirri Island',
			'Lavan Island',
			'Bandar Lengeh',
		},
		recoveryMinRunwayLengthMeters = 2269,
		playerEscortReward = 1000,
		lossPenaltyCredits = 500
	}
})

local strategicBomberShopName = function(T)
	return LT(T):Get("STRATEGIC_BOMBER_SHOP_NAME")
end

if GlobalSettings.pvpEnabled == true then
    local blueName = ColdWarTechEra and 'BlueBomberEvent_CW' or 'BlueBomberEvent'
    local redName = ColdWarTechEra and 'RedBomberEvent_CW' or 'RedBomberEvent'
    local blueRow, redRow = false, false
    if Era ~= 'Vietnam' then
        blueRow = _DATABASE.Templates.Groups[blueName]
        redRow = _DATABASE.Templates.Groups[redName]
        if not blueRow or blueRow.CoalitionID ~= 2 or blueRow.CategoryID ~= Group.Category.AIRPLANE or #blueRow.Template.units == 0 then blueRow = false end
        if not redRow or redRow.CoalitionID ~= 1 or redRow.CategoryID ~= Group.Category.AIRPLANE or #redRow.Template.units == 0 then redRow = false end
    end
    bc:registerShopItem('strategicbomber', strategicBomberShopName, ShopPrices.strategicbomber,
    function(sender, ownerSide)
        if ownerSide ~= 1 and ownerSide ~= 2 then return false end
        if sender.flightBySide[ownerSide] then return LTGet("STRATEGIC_BOMBER_ALREADY_ACTIVE") end
        return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
    end,
    function(sender, params, ownerSide)
        if ownerSide ~= 1 and ownerSide ~= 2 then return false end
        if params and params.targetZone and params.originZone then
            return StrategicBomber.LaunchBlue(params, ownerSide, sender)
        end
        local targetZone = params and params.zone
        if type(targetZone) == 'string' then targetZone = bc:getZoneByName(targetZone) end
        local cfg = StrategicBomber.GetConfig(ownerSide)
        if not targetZone or bc.indexedZones[targetZone.zone] ~= targetZone or not StrategicBomber.BlueTargetAllowed(targetZone, cfg or false, ownerSide) then
            return LTGet("STRATEGIC_BOMBER_INVALID_TARGET")
        end
        local bestOrigin, bestAirbase, bestDist = nil, nil, math.huge
        for _, originZone in ipairs(bc:getZones()) do
            local allowed, airbase, dist = StrategicBomber.BlueOriginAllowed(originZone, targetZone, cfg or false, ownerSide)
            if allowed and dist < bestDist then bestDist, bestOrigin, bestAirbase = dist, originZone, airbase end
        end
        if not bestOrigin then return LTGet("STRATEGIC_BOMBER_NO_VALID_ORIGIN") end
        return StrategicBomber.LaunchBlue({targetZone=targetZone,originZone=bestOrigin,escortMode='ai',_shopPurchaseContext=params._shopPurchaseContext}, ownerSide, sender, cfg or false, true, bestAirbase)
    end, nil, 'STRATEGIC', {[1]=redRow,[2]=blueRow})
    bc.shopItems.strategicbomber.groupZoneSelector = {
        targetzonesideByCoalition = {[1]=2,[2]=1},
        candidateBucketByCoalition = {[1]='blue_unsuspended',[2]='enemy_unsuspended'},
        refreshTagsByCoalition = {[1]={'friendly_targets','enemy_targets'},[2]={'enemy_targets','friendly_targets'}},
        includeSuspended = false,
        sortPolicy = 'enemy_frontline',
        strategicOriginRows = true,
        extraPredicate = function(zoneObj)
            local ownerSide = 3-zoneObj.side
            local cfg = StrategicBomber.GetConfig(ownerSide)
            if not cfg or not StrategicBomber.BlueTargetAllowed(zoneObj, cfg, ownerSide) then return false end
            local origins = StrategicBomber.GetBlueOriginCandidates(zoneObj, ownerSide, cfg)
            return #origins > 0, origins
        end,
        zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, ownerSide, origins, knownT)
            return StrategicBomber.BuildBlueShopMenu(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, ownerSide, origins, knownT)
        end,
        emptyLabel = LTGet("STRATEGIC_BOMBER_NO_VALID_TARGETS"),
    }
else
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
		local cfg = StrategicBomber.GetConfig(2)
		if not cfg or not StrategicBomber.BlueTargetAllowed(zoneObj, cfg) then return false end
		local origins = StrategicBomber.GetBlueOriginCandidates(zoneObj, nil, cfg)
		return #origins > 0, origins
	end,
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, ownerSide, origins, knownT)
		return StrategicBomber.BuildBlueShopMenu(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, ownerSide, origins, knownT)
	end,
	emptyLabel = LTGet("STRATEGIC_BOMBER_NO_VALID_TARGETS"),
}


bc:registerShopItem('dynamicstatic', LTGet("CA_SHOP_ITEM_STATIC_STRUCTURE"), ShopPrices.dynamicstatic,
function(sender)
    if StructureActive then
        return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "building strike")
    end
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
    if params.zone and bc.shopItems['dynamicstatic'].groupZoneSelector.allow(params.zone) then
        if StructureActive then
            return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "building strike")
        end
        local minNM = 25
        local closestBlue, dist = findClosestBlueZoneOutside(params.zone.zone, minNM)
        if not closestBlue then
            return LTGet("CA_SHOP_NO_FRIENDLY_STRIKE_SPAWN")
        end
        local offset = (dist and dist < minNM) and (minNM - dist) or 0
        spawnStructureAt(closestBlue, params.zone.zone, offset)
        return
	else
		return LTGet("CA_SHOP_CAN_ONLY_TARGET_BUILDINGS")
	end
end)
bc.shopItems['dynamicstatic'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	allow = function(zoneObj)
		return zoneObj.side == 1
			and ((zoneObj.warehouseFacility and zoneObj:_getWarehouseTarget() ~= nil)
				or (UseStatics == true and zoneObj.newStatics and next(zoneObj.newStatics) ~= nil))
	end,
	emptyLabel = LTGet("CA_SHOP_NO_VALID_BUILDING_TARGET_ZONES"),
}
end

---------------------------------------------END DYNAMIC SHOP ------------------------------------------
if GlobalSettings.pvpEnabled == true then destroyGroupIfActive('cruise1') end
bc:addMonitoredROE('cruise1')
local cruiseMissileTargetMenu = nil
bc:registerShopItem('cruisemsl', LTGet("SYRIA_SHOP_ITEM_CRUISE_MISSILE"), ShopPrices.cruisemsl, function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
    if params.zone and params.zone.side == 1 then
        local err = bc:fireAtZone(params.zone.zone, 'cruise1', true, 8)
        if err then
            return err
        end
        
        trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_LAUNCHING_CRUISE", params.zone.zone), 15)
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
    end
end)
bc.shopItems['cruisemsl'].groupZoneSelector = {
    targetzoneside = 1,
    includeSuspended = false,
    sortPolicy = 'enemy_frontline',
    emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}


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
    local supplySide = 2
    if GlobalSettings.pvpEnabled == true and params and params._shopPurchaseContext then
        supplySide = params._shopPurchaseContext.coalition
    end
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
    elseif params.zone and params.zone.side == supplySide and (not params.zone.suspended
        or (GlobalSettings.pvpEnabled == true and params._shopPurchaseContext and params.zone._idleSuspended
            and params.zone.active and not params.zone.isHidden and not carrierSupplyTarget)) then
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
        local pvpEnabled = GlobalSettings.pvpEnabled == true
        local ownerSide = (pvpEnabled and knownOwnerSide) or 2
        if not AllowScriptedSupplies and not isCarrierZoneName(zoneObj.zone) then
            local farps = bcRef.dynamicFarpsBySide and bcRef.dynamicFarpsBySide[ownerSide] or nil
            if not farps or #farps == 0 then return false end
            local bestCommander
            if pvpEnabled then
                bestCommander = select(1, findNearestAvailableSupplyCommander(zoneObj, { ownerSide = ownerSide }))
            else
                bestCommander = select(1, findNearestAvailableSupplyCommander(zoneObj))
            end
            local canUseFarp = bestCommander and (bestCommander.type == 'surface' or bestCommander.unitCategory == Unit.Category.HELICOPTER)
            local hasFriendlyDynamicFarp = false
            local hasNearbyFriendlyDynamicFarp = false
            local farpDistances
            if not pvpEnabled and not canUseFarp then farpDistances = {} end
            for i = 1, #farps do
                local farp = farps[i]
                local farpAb = AIRBASE:FindByName(farp.name)
                if farpAb and farpAb:GetCoalition() == ownerSide then
                    hasFriendlyDynamicFarp = true
                    if canUseFarp then break end
                    local distMeters = bcRef:_getDynamicFarpZoneDistance(farp, zoneObj.zone)
                    if farpDistances then farpDistances[farp] = distMeters end
                    if distMeters and distMeters <= (30 * 1852) then
                        hasNearbyFriendlyDynamicFarp = true
                    end
                end
            end
            local hasFallbackHeloFarp
            if pvpEnabled then
                hasFallbackHeloFarp = (not bestCommander) and hasNearbyFriendlyDynamicFarp and (findNearestAvailableSupplyHeliCommander(zoneObj, ownerSide) ~= nil)
            else
                hasFallbackHeloFarp = (not bestCommander) and hasNearbyFriendlyDynamicFarp and (findNearestAvailableSupplyHeliCommander(zoneObj) ~= nil)
            end
            local hasFarpOption = (canUseFarp and hasFriendlyDynamicFarp) or hasFallbackHeloFarp
            if not hasFarpOption then
                if pvpEnabled then
                    hasFarpOption = bcRef:_hasDynamicShopSupplyFarpOption(zoneObj, ownerSide)
                else
                    hasFarpOption = bcRef:_hasDynamicShopSupplyFarpOption(zoneObj, nil, farpDistances)
                end
            end
            return (hasFarpOption) and true or false
        end
        return false
    end,
    zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, knownOwnerSide, knownFarpOption, knownT)
        local pvpEnabled = GlobalSettings.pvpEnabled == true
        local ownerSide = (pvpEnabled and knownOwnerSide) or 2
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
            local T = knownT or L10N:ForGroup(groupId)
            local zoneMenu = remember(missionCommands.addSubMenuForGroup(groupId, label, parentMenu))
            remember(missionCommands.addCommandForGroup(groupId, T:Get("SYRIA_SHOP_DEPLOY_FROM_FARP"), zoneMenu, function() end))
            remember(missionCommands.addCommandForGroup(groupId, T:Get("COMMON_YES"), zoneMenu, bcRef.buyShopItem, bcRef, ownerSide, itemInfo.id, {
                zone = zoneObj,
                allowFarp = true,
            }, groupId, groupObj))
            remember(missionCommands.addCommandForGroup(groupId, T:Get("COMMON_NO"), zoneMenu, bcRef.buyShopItem, bcRef, ownerSide, itemInfo.id, {
                zone = zoneObj,
                allowFarp = false,
            }, groupId, groupObj))
            return
        end

        remember(missionCommands.addCommandForGroup(groupId, label, parentMenu, bcRef.buyShopItem, bcRef, ownerSide, itemInfo.id, {
            zone = zoneObj,
        }, groupId, groupObj))
    end,
    sortPolicy = 'friendly_frontline',
    emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_FRIENDLY_ZONES"),
}

if GlobalSettings.pvpEnabled == true then
    local selector = bc.shopItems['supplies2'].groupZoneSelector
    selector.targetzonesideByCoalition = { [1] = 1, [2] = 2 }
    selector.candidateBucketByCoalition = { [1] = 'enemy_unsuspended', [2] = 'blue_unsuspended' }
    selector.refreshTagsByCoalition = { [1] = { 'enemy_targets' }, [2] = { 'friendly_targets' } }
end

if AllowScriptedSupplies then
local fullyUpgradeMenu=nil
bc:registerShopItem('supplies',LTGet("SYRIA_SHOP_ITEM_FULLY_UPGRADE_ZONE"),ShopPrices.supplies,
function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE_FULLY_UPGRADE")
end,
function(sender,params,ownerSide)
    local targetSide = 2
    if GlobalSettings.pvpEnabled == true then targetSide = ownerSide end
    if params.zone and params.zone.side==targetSide and not params.zone.suspended then
        local zn=params.zone
        if not zn:UpgradeUntilComplete(function()
            trigger.action.outTextForCoalition(targetSide,L10N:Format("SYRIA_SHOP_ZONE_FULLY_UPGRADED", params.zone.zone),15)
        end) then
            trigger.action.outTextForCoalition(targetSide,L10N:Format("SYRIA_SHOP_ZONE_FULLY_UPGRADED", params.zone.zone),15)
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
        return zoneObj.active and (zoneObj.side == 2 or (GlobalSettings.pvpEnabled == true and zoneObj.side == 1))
            and (not zoneObj.suspended or zoneObj._idleSuspended)
            and ((dormant and demand and demand.side == zoneObj.side and demand.demand > 0)
                or (not dormant and zoneObj._needsSupplyForMenu == true))
    end,
    sortPolicy = 'friendly_frontline',
    emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_FRIENDLY_ZONES"),
}
if GlobalSettings.pvpEnabled == true then
    local selector = bc.shopItems['supplies'].groupZoneSelector
    selector.targetzonesideByCoalition = { [1] = 1, [2] = 2 }
    selector.candidateBucketByCoalition = { [1] = 'enemy_unsuspended', [2] = 'blue_unsuspended' }
    selector.refreshTagsByCoalition = { [1] = { 'enemy_targets' }, [2] = { 'friendly_targets' } }
end
end
local function formatVietnamJtac(key, ...)
	local message = L10N:Get(key):gsub("Tomcat", "F-4E"):gsub("F%-14「雄貓」", "F-4E")
	return string.format(message, ...)
end
local jtacDrones
local jtacTargetMenu = nil
for _,n in ipairs({'jtacDroneColdwar1','jtacDroneColdwar2','jtacDrone1','jtacDrone2'}) do
    local g = Group.getByName(n)
    if g then g:destroy() end
end
if Era == 'Vietnam' then
	Group.getByName('jtacDroneVietnam1'):destroy()
	Group.getByName('jtacDroneVietnam2'):destroy()
	jtacDrones = {JTAC:new({name = 'jtacDroneVietnam1'}), JTAC:new({name = 'jtacDroneVietnam2'})}
elseif ColdWarTechEra then
jtacDrones = {JTAC:new({name = 'jtacDroneColdwar1'}),JTAC:new({name = 'jtacDroneColdwar2'})}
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
		elseif ColdWarTechEra then
			trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SHOP_JTAC_TOMCAT_ACTIVE", params.zone.zone, #jtacQueue),15)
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
local jtacTargetMenu2 = nil
local droneAM
Group.getByName('JTAC9lineamColdwar'):destroy()
Group.getByName('JTAC9lineam'):destroy()
if Era == 'Vietnam' then
	Group.getByName('JTAC9lineamVietnam'):destroy()
	droneAM = JTAC9line:new({name = 'JTAC9lineamVietnam'})
elseif ColdWarTechEra then
droneAM = JTAC9line:new({name = 'JTAC9lineamColdwar'})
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
		elseif ColdWarTechEra then
			trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_JTAC_TOMCAT_AM", params.zone.zone), 30)
        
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

  ------------------------------ END 9 line jtac AM END ------------------------------
  ----------------------------- START 9 line jtac fm START ---------------------------
Group.getByName('JTAC9linefmColdwar'):destroy()
Group.getByName('JTAC9linefm'):destroy()
local jtacTargetMenu3 = nil
local droneFM
if Era == 'Vietnam' then
	Group.getByName('JTAC9linefmVietnam'):destroy()
	droneFM = JTAC9linefmr:new({name = 'JTAC9linefmVietnam'})
elseif ColdWarTechEra then
droneFM = JTAC9linefmr:new({name = 'JTAC9linefmColdwar'})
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
		elseif ColdWarTechEra then
			trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_SHOP_JTAC_TOMCAT_FM", params.zone.zone), 30)
        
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

  -------------------------- END 9 line jtac FM END ----------------------------------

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

Group.getByName('ewAircraft'):destroy()
Group.getByName('ca-tanks-Coldwar'):destroy()
Group.getByName('ca-tanks'):destroy()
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
	if params.zone and params.zone.side == 2 and not params.zone.suspended then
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
	if params.zone and params.zone.side == 2 and not params.zone.suspended then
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
    return bc:requestCaptureMission(params.zone, params)
end)
bc.shopItems['capture'].groupZoneSelector = {
	targetzoneside = 0,
	includeSuspended = true,
	extraPredicate = function(zoneObj)
		return zoneObj.active and (not zoneObj.NeutralAtStart or zoneObj.firstCaptureByRed)
	end,
	captureFarpOption = function(bcRef, zoneObj, knownOwnerSide, itemId)
		local ownerSide = (GlobalSettings.pvpEnabled == true and knownOwnerSide) or 2
		local farps = bcRef.dynamicFarpsBySide and bcRef.dynamicFarpsBySide[ownerSide] or nil
		if not farps or #farps == 0 then return false end
		local advanceCaptureMenu = itemId == 'advancecapture'
		local bestCommander
		if GlobalSettings.pvpEnabled == true then
			bestCommander = select(1, findNearestAvailableSupplyCommander(zoneObj, { heloOnly = advanceCaptureMenu, ownerSide = ownerSide }))
		else
			bestCommander = select(1, findNearestAvailableSupplyCommander(zoneObj, advanceCaptureMenu and { heloOnly = true } or nil))
		end
		local canUseFarp = bestCommander and ((not advanceCaptureMenu and bestCommander.type == 'surface') or bestCommander.unitCategory == Unit.Category.HELICOPTER)
		local hasFriendlyDynamicFarp = false
		local hasNearbyFriendlyDynamicFarp = false
		for i = 1, #farps do
			local farpAb = AIRBASE:FindByName(farps[i].name)
			if farpAb and farpAb:GetCoalition() == ownerSide then
				hasFriendlyDynamicFarp = true
				local distMeters = bcRef:_getDynamicFarpZoneDistance(farps[i], zoneObj.zone)
				if distMeters and distMeters <= (30 * 1852) then
					hasNearbyFriendlyDynamicFarp = true
				end
			end
		end
		local hasFallbackHeloFarp
		if GlobalSettings.pvpEnabled == true then
			hasFallbackHeloFarp = (not bestCommander) and hasNearbyFriendlyDynamicFarp and (findNearestAvailableSupplyHeliCommander(zoneObj, ownerSide) ~= nil)
		else
			hasFallbackHeloFarp = (not bestCommander) and hasNearbyFriendlyDynamicFarp and (findNearestAvailableSupplyHeliCommander(zoneObj) ~= nil)
		end
		local hasFarpOption = (canUseFarp and hasFriendlyDynamicFarp) or hasFallbackHeloFarp
		if not hasFarpOption then
			if GlobalSettings.pvpEnabled == true then
				hasFarpOption = bcRef:_hasDynamicShopSupplyFarpOption(zoneObj, ownerSide)
			else
				hasFarpOption = bcRef:_hasDynamicShopSupplyFarpOption(zoneObj)
			end
		end
		return (hasFarpOption) and true or false
	end,
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, knownOwnerSide, knownFarpOption, knownT)
		local ownerSide = (GlobalSettings.pvpEnabled == true and knownOwnerSide) or 2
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
			local T = knownT or L10N:ForGroup(groupId)
			local zoneMenu = remember(missionCommands.addSubMenuForGroup(groupId, label, parentMenu))
			remember(missionCommands.addCommandForGroup(groupId, T:Get("SYRIA_SHOP_DEPLOY_FROM_FARP"), zoneMenu, function() end))
			remember(missionCommands.addCommandForGroup(groupId, T:Get("COMMON_YES"), zoneMenu, bcRef.buyShopItem, bcRef, ownerSide, itemInfo.id, {
				zone = zoneObj,
				allowFarp = true,
			}, groupId, groupObj))
			remember(missionCommands.addCommandForGroup(groupId, T:Get("COMMON_NO"), zoneMenu, bcRef.buyShopItem, bcRef, ownerSide, itemInfo.id, {
				zone = zoneObj,
				allowFarp = false,
			}, groupId, groupObj))
			return
		end

		remember(missionCommands.addCommandForGroup(groupId, label, parentMenu, bcRef.buyShopItem, bcRef, ownerSide, itemInfo.id, {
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
--end of menu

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
if GlobalSettings.pvpEnabled ~= true then
local RED_ZONE_UPGRADE_ID = "redzoneupgrade"
local RED_ZONE_UPGRADE_COST = 3000

bc:registerShopItem(RED_ZONE_UPGRADE_ID, LTGet("SYRIA_SHOP_ITEM_RED_ZONE_UPGRADE"), RED_ZONE_UPGRADE_COST, function(sender)
	return bc:redZoneUpgradeAction()
end,
function(sender, params)
	return bc:redZoneUpgradeAction(params)
end)

local RED_MASS_ATTACK_ID = "redmassattack"
local RED_MASS_ATTACK_COST = 6000

local function redMassAttackAction()
	if not bc.triggerRedMassAttack then
		return LTGet("SYRIA_SHOP_MASS_ATTACK_UNAVAILABLE")
	end
	return bc:triggerRedMassAttack()
end

bc:registerShopItem(RED_MASS_ATTACK_ID, LTGet("SYRIA_SHOP_ITEM_RED_MASS_ATTACK"), RED_MASS_ATTACK_COST, redMassAttackAction, nil, 0)

local RED_STRATEGIC_BOMBER_ID = "strategicbomberRed"
local RED_STRATEGIC_BOMBER_COST = 1500

bc:registerShopItem(RED_STRATEGIC_BOMBER_ID, strategicBomberShopName, RED_STRATEGIC_BOMBER_COST, function(sender)
	return StrategicBomber.LaunchRed()
end, nil, 50)
-- end red shop

end

local infMenu=nil
if GlobalSettings.pvpEnabled ~= true then
local redWarehouseMenu = nil
bc:registerShopItem('redwarehouse', LTGet("WAREHOUSE_SHOP_RED_CREATE"), 3000, function(sender)
	if redWarehouseMenu then
		missionCommands.removeItemForCoalition(1, redWarehouseMenu)
		redWarehouseMenu = nil
	end
	local zoneChoices = {}
	for _, zoneObj in ipairs(bc:getZones()) do
		if zoneObj.side == 1 and zoneObj.active and not zoneObj.suspended and not zoneObj.isHidden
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
	end, 1, false, zoneChoices)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end, function(sender, params)
	return bc:applyRedWarehouseUpgrade(params.zone, params.placement, params.now)
end)
bc:registerShopItem('redwhrepair', LTGet("WAREHOUSE_SHOP_REPAIR"), 2000, function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end, function(sender, params)
	return bc:applyWarehouseRepair(params.zone, 1, params.now)
end)

end

local samItem
bc:registerShopItem('zinf',LTGet("SYRIA_SHOP_ITEM_UPGRADE_INFANTRY"),ShopPrices.zinf,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params,ownerSide)
	if GlobalSettings.pvpEnabled == true then return samItem.altAction(sender,params,ownerSide) end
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
if GlobalSettings.pvpEnabled == true then
	bc.shopItems['zinf'].upgradeSide = 2
	bc.shopItems['zinf'].upgradeTemplate = 'blueInfantry'
	bc.shopItems['zinf'].upgradeLabel = L10N:Get("SYRIA_SHOP_LABEL_INFANTRY")
end
bc.shopItems['zinf'].groupZoneSelector = {
	candidateOrderGroup = 'zone_upgrade',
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
function(sender,params,ownerSide)
	if GlobalSettings.pvpEnabled == true then
		local zoneObj = params.zone
		if sender.upgradeSide ~= ownerSide or (ownerSide ~= 1 and ownerSide ~= 2)
			or not zoneObj or bc.indexedZones[zoneObj.zone] ~= zoneObj
			or not bc:isEligibleBlueZoneUpgradeTarget(zoneObj,ownerSide)
			or zoneObj.suspended or zoneObj._idleRestorePending then
			return LTGet("SYRIA_SHOP_MUST_PICK_FRIENDLY_ZONE")
		end
		if (sender.upgradeTemplate == 'Blue SAM SHORAD Pantsir' and Era ~= 'Modern' and not (AvailableShopItems and AvailableShopItems.zpantsir))
			or sender.upgradeTemplate == 'Red SAM SHORAD Pantsir S1'
			or (sender.upgradeTemplate == 'Red SAM SHORAD Tor M2' and Era ~= 'Modern' and not (AvailableShopItems and AvailableShopItems.rztorm2)) then
			return LTGet("SHOP_NOT_AVAILABLE_NOW")
		end
		if not hasGroupTemplate(sender.upgradeTemplate)
			or (ownerSide == 1 and not isRedTemplateEnabled(sender.upgradeTemplate)) then
			return LTGet("SHOP_NOT_AVAILABLE_NOW")
		end
		if not zoneObj:addExtraSlot(sender.upgradeTemplate) then return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED") end
		bc:refreshZoneLabel(zoneObj.zone)
		trigger.action.outTextForCoalition(ownerSide,L10N:Format("SYRIA_SHOP_UPGRADE_ADDED",sender.upgradeLabel,zoneObj.zone,tostring(sender.cost)),10)
		return nil
	end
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
	candidateOrderGroup = 'zone_upgrade',
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj) return bc:isEligibleBlueZoneUpgradeTarget(zoneObj) end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_ZONE"),
}
samItem = bc.shopItems['zsam']
samItem.upgradeTemplate = 'Blue SAM NASAMS'
samItem.upgradeLabel = 'NASAMS'
if GlobalSettings.pvpEnabled == true then samItem.upgradeSide = 2 end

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
	if GlobalSettings.pvpEnabled == true then item.upgradeSide = 2 end
	item.groupZoneSelector = samItem.groupZoneSelector
end

if GlobalSettings.pvpEnabled == true and (Era == 'Modern' or (AvailableShopItems and AvailableShopItems.zpantsir))
	and hasGroupTemplate('Blue SAM SHORAD Pantsir') then
	bc:registerShopItem('zpantsir','Pantsir',ShopPrices.zcram,samItem.action,samItem.altAction)
	local item = bc.shopItems['zpantsir']
	item.upgradeSide = 2
	item.upgradeTemplate = 'Blue SAM SHORAD Pantsir'
	item.upgradeLabel = 'Pantsir'
	item.groupZoneSelector = samItem.groupZoneSelector
end

if Era == 'Modern' and hasGroupTemplate('Blue SAM IRIS-T SLM') then
	local pvp = GlobalSettings.pvpEnabled == true
	local id = pvp and 'zirist' or 'ziristpve'
	local label = LTGet("ZONE_UPGRADE_NAME_IRIS_T_SLM")
	bc:registerShopItem(id,label,ShopPrices[id],samItem.action,samItem.altAction)
	local item = bc.shopItems[id]
	item.upgradeTemplate = 'Blue SAM IRIS-T SLM'
	item.upgradeLabel = L10N:Get("ZONE_UPGRADE_NAME_IRIS_T_SLM")
	if pvp then
		item.upgradeSide = 2
		item.groupZoneSelector = samItem.groupZoneSelector
	end
end

local himarsMenu=nil
bc:registerShopItem('zhimars',LTGet("SYRIA_SHOP_ITEM_UPGRADE_HIMARS"),ShopPrices.zhimars,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params,ownerSide)
	if GlobalSettings.pvpEnabled == true then return samItem.altAction(sender,params,ownerSide) end
	if params.zone and params.zone.side==2 and not params.zone.suspended then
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
if GlobalSettings.pvpEnabled == true then
	bc.shopItems['zhimars'].upgradeSide = 2
	bc.shopItems['zhimars'].upgradeTemplate = 'HiMars'
	bc.shopItems['zhimars'].upgradeLabel = 'HIMARS'
end
bc.shopItems['zhimars'].groupZoneSelector = {
	candidateOrderGroup = 'zone_upgrade',
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj) return bc:isEligibleBlueZoneUpgradeTarget(zoneObj) end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_ZONE"),
}

bc:registerShopItem('zlogc',LTGet("SYRIA_SHOP_ITEM_LOGISTIC_CENTER"),ShopPrices.zlogc,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params,ownerSide)
	if GlobalSettings.pvpEnabled == true then return bc:applyLogisticCenterUpgrade(params.zone,ownerSide) end
	if params.zone then
		return bc:applyLogisticCenterUpgrade(params.zone)
	end
	return LTGet("SYRIA_SHOP_MUST_PICK_FRIENDLY_ZONE")
end)
bc.shopItems['zlogc'].groupZoneSelector = {
	targetzoneside = 2,
	targetzonesideByCoalition = GlobalSettings.pvpEnabled == true and { [1] = 1, [2] = 2 } or nil,
	candidateBucketByCoalition = GlobalSettings.pvpEnabled == true and { [1] = 'enemy_unsuspended', [2] = 'blue_airbase_unsuspended' } or nil,
	refreshTagsByCoalition = GlobalSettings.pvpEnabled == true and { [1] = { 'warehouse_targets', 'enemy_targets' }, [2] = { 'warehouse_targets', 'friendly_targets' } } or nil,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj)
		return (GlobalSettings.pvpEnabled ~= true or (zoneObj.airbaseName ~= nil and zoneObj.airbaseName ~= ''))
			and not zoneObj.LogisticCenter and not zoneObj.warehouseFacility and not isCarrierZoneName(zoneObj.zone)
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_AIRBASE_ZONES"),
}

bc:registerShopItem('zwhrepair', LTGet("WAREHOUSE_SHOP_REPAIR"), ShopPrices.zwhrepair, function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end, function(sender, params, ownerSide)
	if GlobalSettings.pvpEnabled == true then return bc:applyWarehouseRepair(params.zone, ownerSide, timer.getAbsTime()) end
	return bc:applyWarehouseRepair(params.zone, 2, timer.getAbsTime())
end)
bc.shopItems['zwhrepair'].groupZoneSelector = {
	targetzoneside = 2,
	targetzonesideByCoalition = GlobalSettings.pvpEnabled == true and { [1] = 1, [2] = 2 } or nil,
	includeSuspended = true,
	sortPolicy = 'friendly_frontline',
	candidateBucket = GlobalSettings.pvpEnabled ~= true and 'blue_visible' or nil,
	refreshTags = GlobalSettings.pvpEnabled == true and { 'warehouse_targets', 'friendly_targets', 'enemy_targets' } or { 'warehouse_targets' },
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

if GlobalSettings.pvpEnabled ~= true then
bc.shopItems['smoke'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['smoke'].groupZoneSelector.refreshTags = { 'enemy_targets' }
end
if GlobalSettings.pvpEnabled ~= true then
bc.shopItems['flare'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['flare'].groupZoneSelector.refreshTags = { 'enemy_targets' }
end
if GlobalSettings.pvpEnabled ~= true then
bc.shopItems['illum'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['illum'].groupZoneSelector.refreshTags = { 'enemy_targets' }
end
-- National CAP selector ownership.
if GlobalSettings.pvpEnabled == true then
	bc.shopItems['dynamiccap'].groupZoneSelector.candidateBucketByCoalition = { [1] = 'enemy_unsuspended', [2] = 'blue_unsuspended' }
	bc.shopItems['dynamiccap'].groupZoneSelector.targetzonesideByCoalition = { [1] = 1, [2] = 2 }
	bc.shopItems['dynamiccap'].groupZoneSelector.includeSuspended = true
	bc.shopItems['dynamiccap'].groupZoneSelector.refreshTagsByCoalition = { [1] = { 'enemy_targets' }, [2] = { 'friendly_targets' } }
else
bc.shopItems['dynamiccap'].groupZoneSelector.candidateBucket = 'blue_visible'
bc.shopItems['dynamiccap'].groupZoneSelector.includeSuspended = true
bc.shopItems['dynamiccap'].groupZoneSelector.refreshTags = { 'friendly_targets' }
end
if GlobalSettings.pvpEnabled == true then
	bc.shopItems['dynamicarco'].groupZoneSelector.candidateBucket = nil
	bc.shopItems['dynamicarco'].groupZoneSelector.candidateBucketByCoalition = { [2] = 'blue_visible' }
	bc.shopItems['dynamicarco'].groupZoneSelector.targetzonesideByCoalition = { [1] = 1, [2] = 2 }
	bc.shopItems['dynamicarco'].groupZoneSelector.extraPredicate = function(zoneObj) return zoneObj.active == true end
	bc.shopItems['dynamicarco'].groupZoneSelector.refreshTags = { 'friendly_targets' }
else
bc.shopItems['dynamicarco'].groupZoneSelector.candidateBucket = 'blue_visible'
bc.shopItems['dynamicarco'].groupZoneSelector.refreshTags = { 'friendly_targets' }
end
if GlobalSettings.pvpEnabled == true then
	bc.shopItems['dynamictexaco'].groupZoneSelector.candidateBucket = nil
	bc.shopItems['dynamictexaco'].groupZoneSelector.candidateBucketByCoalition = { [2] = 'blue_visible' }
	bc.shopItems['dynamictexaco'].groupZoneSelector.targetzonesideByCoalition = { [1] = 1, [2] = 2 }
	bc.shopItems['dynamictexaco'].groupZoneSelector.extraPredicate = function(zoneObj) return zoneObj.active == true end
	bc.shopItems['dynamictexaco'].groupZoneSelector.refreshTags = { 'friendly_targets' }
else
bc.shopItems['dynamictexaco'].groupZoneSelector.candidateBucket = 'blue_visible'
bc.shopItems['dynamictexaco'].groupZoneSelector.refreshTags = { 'friendly_targets' }
end
if GlobalSettings.pvpEnabled ~= true then
bc.shopItems['dynamiccas'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['dynamiccas'].groupZoneSelector.refreshTags = { 'enemy_targets' }
end
bc.shopItems['dynamicdecoy'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['dynamicdecoy'].groupZoneSelector.refreshTags = { 'enemy_targets' }
if GlobalSettings.pvpEnabled ~= true then
bc.shopItems['dynamicsead'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['dynamicsead'].groupZoneSelector.refreshTags = { 'enemy_targets' }
end
if GlobalSettings.pvpEnabled ~= true then
bc.shopItems['groundattack'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['groundattack'].groupZoneSelector.refreshTags = { 'enemy_targets' }
end
if GlobalSettings.pvpEnabled ~= true then
bc.shopItems['dynamicbomb'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['dynamicbomb'].groupZoneSelector.refreshTags = { 'enemy_targets' }
end
if GlobalSettings.pvpEnabled ~= true then
bc.shopItems['strategicbomber'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['strategicbomber'].groupZoneSelector.refreshTags = { 'enemy_targets', 'friendly_targets' }
end
if bc.shopItems['dynamicstatic'] and bc.shopItems['dynamicstatic'].groupZoneSelector then
	bc.shopItems['dynamicstatic'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
	bc.shopItems['dynamicstatic'].groupZoneSelector.refreshTags = { 'enemy_targets' }
end
bc.shopItems['cruisemsl'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['cruisemsl'].groupZoneSelector.refreshTags = { 'enemy_targets' }
if GlobalSettings.pvpEnabled ~= true then
bc.shopItems['supplies2'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['supplies2'].groupZoneSelector.refreshTags = { 'friendly_targets' }
end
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
if GlobalSettings.pvpEnabled ~= true then
bc.shopItems['capture'].groupZoneSelector.candidateBucket = 'neutral_capture_targets'
bc.shopItems['capture'].groupZoneSelector.refreshTags = { 'neutral_capture_targets' }
end
bc.shopItems['advancecapture'].groupZoneSelector.candidateBucket = 'advance_capture_targets'
bc.shopItems['advancecapture'].groupZoneSelector.refreshTags = { 'advance_capture_targets' }
bc.shopItems['intel'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['intel'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['intel'].groupZoneSelector.refreshTagsByCoalition = {
	[1] = { 'friendly_targets' },
	[2] = { 'enemy_targets' },
}
if GlobalSettings.pvpEnabled ~= true then
bc.shopItems['zlogc'].groupZoneSelector.candidateBucket = 'blue_airbase_unsuspended'
bc.shopItems['zlogc'].groupZoneSelector.refreshTags = { 'warehouse_targets' }
end
bc.shopItems['zwh50'].groupZoneSelector.candidateBucket = 'warehouse_targets'
bc.shopItems['zwh50'].groupZoneSelector.refreshTags = { 'warehouse_targets' }

local armMenu=nil
bc:registerShopItem('zarm',LTGet("SYRIA_SHOP_ITEM_UPGRADE_ARMOR"),ShopPrices.zarm,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params,ownerSide)
	if GlobalSettings.pvpEnabled == true then return samItem.altAction(sender,params,ownerSide) end
	if params.zone and params.zone.side==2 and not params.zone.suspended then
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
if GlobalSettings.pvpEnabled == true then
	bc.shopItems['zarm'].upgradeSide = 2
	bc.shopItems['zarm'].upgradeTemplate = Era == 'Vietnam' and 'Blue Armor Vietnam' or (Era == 'Coldwar' and 'Blue Armor Coldwar' or 'Blue Armor Modern')
	bc.shopItems['zarm'].upgradeLabel = L10N:Get("SYRIA_SHOP_LABEL_ARMOR")
end
bc.shopItems['zarm'].groupZoneSelector = {
	candidateOrderGroup = 'zone_upgrade',
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj) return bc:isEligibleBlueZoneUpgradeTarget(zoneObj) end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_ZONE"),
}
bc.shopItems['zarm'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['zarm'].groupZoneSelector.refreshTags = { 'friendly_targets' }

local patMenu=nil
bc:registerShopItem('zpat', LTGet("SYRIA_SHOP_ITEM_UPGRADE_PATRIOT"), ShopPrices.zpat, samItem.action, samItem.altAction)
local patItem = bc.shopItems['zpat']
patItem.upgradeTemplate = 'Blue SAM PATRIOT'
patItem.upgradeLabel = 'PATRIOT'
if GlobalSettings.pvpEnabled == true then patItem.upgradeSide = 2 end
patItem.groupZoneSelector = samItem.groupZoneSelector
bc.shopItems['zpat'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['zpat'].groupZoneSelector.refreshTags = { 'friendly_targets' }

Group.getByName('BlueGCI'):destroy()
bc:registerShopItem('zgci',LTGet("SYRIA_SHOP_ITEM_UPGRADE_GCI"),ShopPrices.zgci,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params,ownerSide)
	if GlobalSettings.pvpEnabled == true then return samItem.altAction(sender,params,ownerSide) end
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
if GlobalSettings.pvpEnabled == true then
	bc.shopItems['zgci'].upgradeSide = 2
	bc.shopItems['zgci'].upgradeTemplate = 'BlueGCI'
	bc.shopItems['zgci'].upgradeLabel = L10N:Get("SYRIA_SHOP_LABEL_GCI")
end
bc.shopItems['zgci'].groupZoneSelector = {
	candidateOrderGroup = 'zone_upgrade',
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj) return bc:isEligibleBlueZoneUpgradeTarget(zoneObj) end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_ZONE"),
}
bc.shopItems['zgci'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['zgci'].groupZoneSelector.refreshTags = { 'friendly_targets' }

bc:registerShopItem('gslot',LTGet("SYRIA_SHOP_ITEM_EXTRA_SLOT"),ShopPrices.gslot,function(sender, ownerSide)
    if GlobalSettings.pvpEnabled == true then
        local _, unlocked = bc:getExtraUpgradeLimit(ownerSide)
        if unlocked then return LTGet("SYRIA_SHOP_ALREADY_UNLOCKED") end
        bc.globalExtraUnlock[ownerSide] = true
        trigger.action.outTextForCoalition(ownerSide,L10N:Get("SYRIA_SHOP_ALL_ZONES_SECOND_UPGRADE"),15)
        bc:removeShopItem(ownerSide, 'gslot')
        return nil
    end
    if bc.globalExtraUnlock then
        return LTGet("SYRIA_SHOP_ALREADY_UNLOCKED")
    end
    bc.globalExtraUnlock = true
    trigger.action.outTextForCoalition(2,L10N:Get("SYRIA_SHOP_ALL_ZONES_SECOND_UPGRADE"),15)
	bc:removeShopItem(2, 'gslot')
	return nil
end)
bc:registerShopItem('farphere',LTGet("SYRIA_SHOP_ITEM_DEPLOY_FARP"),ShopPrices.farphere,function(sender)
        return LTGet("SYRIA_SHOP_FARP_MARKER_HELP")
end,function(_, params, ownerSide)
        if GlobalSettings.pvpEnabled == true then return bc:processMapFarpPurchase(params, ownerSide) end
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
	groundattack  = 1000, -- Ground attack convoy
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
	groundattack   = 5,  -- Ground attack convoy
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

if GlobalSettings.pvpEnabled ~= true then
bc:addShopItem(1, 'redzoneupgrade', -1, 1) -- red AI zone upgrade
bc:addShopItem(1, 'redmassattack', -1, 1) -- red AI mass airbase attack
bc:addShopItem(1, 'redwarehouse', -1, 3) -- red AI rear supply depot
bc:addShopItem(1, 'redwhrepair', -1, 4) -- red AI warehouse repair
if Era ~= "Vietnam" then
	bc:addShopItem(1, 'strategicbomberRed', -1, 2) -- red AI strategic bomber
end

end

ShopCategoryLabels = ShopCategoryLabels or {}
local ShopCats = ShopCategoryLabels

ShopCats.AIAttack = LTGet("SYRIA_SHOP_CAT_AI_ATTACK")
ShopCats.ZoneUpgrades = LTGet("SYRIA_SHOP_CAT_ZONE_UPGRADES")
ShopCats.JTACIntel = LTGet("SYRIA_SHOP_CAT_JTAC_INTEL")
ShopCats.MarkingTools = LTGet("SYRIA_SHOP_CAT_MARKING_TOOLS")
ShopCats.CombinedArms = LTGet("SYRIA_SHOP_CAT_COMBINED_ARMS")
ShopCats.LogisticsStrategic = LTGet("SYRIA_SHOP_CAT_LOGISTICS")
ShopCats.OtherSupport = LTGet("SYRIA_SHOP_CAT_OTHER_SUPPORT")

ShopCats.Order = {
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
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'dynamiccap', -1, 1, ShopRankRequirements.dynamiccap, ShopCats.AIAttack)
end
bc:addShopItem(2, 'dynamiccas', -1, 2, ShopRankRequirements.dynamiccas, ShopCats.AIAttack) -- CAS Flight
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'dynamiccas', -1, 2, ShopRankRequirements.dynamiccas, ShopCats.AIAttack)
end
bc:addShopItem(2, 'dynamicbomb', -1, 3, ShopRankRequirements.dynamicbomb, ShopCats.AIAttack) -- Bomber Flight
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'dynamicbomb', -1, 3, ShopRankRequirements.dynamicbomb, ShopCats.AIAttack)
else
	bc:addShopItem(2, 'dynamicrunway', -1, 3.1, ShopRankRequirements.dynamicrunway, ShopCats.AIAttack)
end
bc:addShopItem(2, 'dynamicsead', -1, 4, ShopRankRequirements.dynamicsead, ShopCats.AIAttack) -- SEAD Flight
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'dynamicsead', -1, 4, ShopRankRequirements.dynamicsead, ShopCats.AIAttack)
end
if Era ~= 'Vietnam' or (AvailableShopItems and AvailableShopItems.dynamicdecoy) then
bc:addShopItem(2, 'dynamicdecoy', -1, 5, ShopRankRequirements.dynamicdecoy, ShopCats.AIAttack) -- TALD DECOY Flight
end
bc:addShopItem(2, 'dynamicstatic', -1, 6, ShopRankRequirements.dynamicstatic, ShopCats.AIAttack) -- Static structure Flight
bc:addShopItem(2, 'groundattack', -1, 7, ShopRankRequirements.groundattack, ShopCats.AIAttack) -- Ground attack convoy
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'groundattack', -1, 7, ShopRankRequirements.groundattack, ShopCats.AIAttack)
end
bc:addShopItem(2, 'strategicbomber', -1, 8, ShopRankRequirements.strategicbomber, ShopCats.AIAttack) -- Strategic Bomber
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'strategicbomber', -1, 8, ShopRankRequirements.strategicbomber, ShopCats.AIAttack)
end
bc:addShopItem(2, 'cruisemsl', 12, 7, ShopRankRequirements.cruisemsl, ShopCats.AIAttack) -- Cruise missiles

-- Zone Upgrades
bc:addShopItem(2, 'zinf', -1, 1, ShopRankRequirements.zinf, ShopCats.ZoneUpgrades) -- add infantry to a zone
bc:addShopItem(2, 'zarm', -1, 2, ShopRankRequirements.zarm, ShopCats.ZoneUpgrades) -- add armour group to a zone
bc:addShopItem(2, 'zhawk', -1, 3, ShopRankRequirements.zhawk, ShopCats.ZoneUpgrades) -- HAWK system
if Era == 'Modern' or (AvailableShopItems and AvailableShopItems.zsam) then
	bc:addShopItem(2, 'zsam', -1, 4, ShopRankRequirements.zsam, ShopCats.ZoneUpgrades) -- NASAMS system
end
if Era == 'Modern' or (AvailableShopItems and AvailableShopItems.zcram) then
	bc:addShopItem(2, 'zcram', -1, 10, ShopRankRequirements.zcram, ShopCats.ZoneUpgrades)
end
if GlobalSettings.pvpEnabled == true and bc.shopItems['zpantsir'] then
	bc:addShopItem(2,'zpantsir',-1,10.5,ShopRankRequirements.zcram,ShopCats.ZoneUpgrades)
end -- C-RAM
if bc.shopItems['zirist'] then
	bc:addShopItem(2,'zirist',-1,4.5,ShopRankRequirements.zirist,ShopCats.ZoneUpgrades)
elseif bc.shopItems['ziristpve'] then
	local selector = UTILS.DeepCopy(bc.shopItems['zsam'].groupZoneSelector)
	-- The PvE extra-slot refresh includes HAWK for every Blue zone upgrade.
	selector.refreshTags = { 'friendly_targets', 'zhawk' }
	bc.shopItems['ziristpve'].groupZoneSelector = selector
	bc:addShopItem(2, 'ziristpve', -1, 4.5, ShopRankRequirements.ziristpve, ShopCats.ZoneUpgrades)
end
bc:addShopItem(2, 'zavenger', -1, 6, ShopRankRequirements.zavenger, ShopCats.ZoneUpgrades) -- Avenger
bc:addShopItem(2, 'zroland', -1, 7, ShopRankRequirements.zroland, ShopCats.ZoneUpgrades) -- Roland
bc:addShopItem(2, 'zgepard', -1, 8, ShopRankRequirements.zgepard, ShopCats.ZoneUpgrades) -- Gepard
bc:addShopItem(2, 'zvulcan', -1, 9, ShopRankRequirements.zvulcan, ShopCats.ZoneUpgrades) -- Vulcan
bc:addShopItem(2, 'gslot', 1, 14, ShopRankRequirements.gslot, ShopCats.ZoneUpgrades) -- add another slot for upgrade
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'gslot', 1, 14, ShopRankRequirements.gslot, ShopCats.ZoneUpgrades)
end
if Era == 'Modern' or (AvailableShopItems and AvailableShopItems.zhimars) then
    bc:addShopItem(2, 'zhimars', -1, 11, ShopRankRequirements.zhimars, ShopCats.ZoneUpgrades) -- add HIMARS to a zone
end
if Era ~= 'Vietnam' or (AvailableShopItems and AvailableShopItems.zpat) then
    bc:addShopItem(2, 'zpat', -1, 5, ShopRankRequirements.zpat, ShopCats.ZoneUpgrades) -- Patriot system.
end

-- National paid radar templates.
do
	for _, radar in ipairs({
		{source='Blue EWR', name='Blue EWR Upgrade', side=2},
		{source='Red EWR LAR Fixed', name='Red EWR Upgrade', side=1},
	}) do
		local source = (radar.side == 2 or GlobalSettings.pvpEnabled == true) and _DATABASE.Templates.Groups[radar.source]
		if source then
			assert(source.CoalitionID == radar.side, "EWR seed must match its national owner")
			local template = UTILS.DeepCopy(source.Template)
			template.name = radar.name
			template.hidden, template.hiddenOnMFD, template.hiddenOnPlanner = false, false, false
			template.units = {template.units[1]}
			template.units[1].name = radar.name .. '-unit-1'
			local tasks = template.route.points[1].task.params.tasks
			for index = #tasks, 1, -1 do
				local task = tasks[index]
				if task.id == 'WrappedAction' then
					local action = task.params.action
					if action.id == 'ActivateGCI' then table.remove(tasks,index)
					elseif action.id == 'SetInvisible' then action.params.value = false end
				end
			end
			GROUP:NewTemplate(template,radar.side,source.CategoryID,source.CountryID)
			if radar.side == 1 and (Era == 'Modern' or (AvailableShopItems and AvailableShopItems.rzgci)) then
				local gciTemplate = UTILS.DeepCopy(source.Template)
				gciTemplate.name = 'RedGCI'
				gciTemplate.hidden, gciTemplate.hiddenOnMFD, gciTemplate.hiddenOnPlanner = false, false, false
				for index, unit in ipairs(gciTemplate.units) do unit.name = 'RedGCI-unit-' .. tostring(index) end
				for _, task in ipairs(gciTemplate.route.points[1].task.params.tasks) do
					if task.id == 'WrappedAction' and task.params.action.id == 'SetInvisible' then task.params.action.params.value = false end
				end
				GROUP:NewTemplate(gciTemplate,radar.side,source.CategoryID,source.CountryID)
			end
		end
	end
end
if hasGroupTemplate('Blue EWR Upgrade') then
	bc:registerShopItem('zewr','EWR',ShopPrices.zgci,samItem.action,samItem.altAction)
	local item = bc.shopItems['zewr']
	item.upgradeSide = 2
	item.upgradeTemplate = 'Blue EWR Upgrade'
	item.upgradeLabel = 'EWR'
	if GlobalSettings.pvpEnabled == true then
		item.groupZoneSelector = samItem.groupZoneSelector
	else
		item.groupZoneSelector = UTILS.DeepCopy(samItem.groupZoneSelector)
		item.groupZoneSelector.refreshTags = { 'friendly_targets', 'zhawk' }
	end
	bc:addShopItem(2,'zewr',-1,12.5,ShopRankRequirements.zgci,ShopCats.ZoneUpgrades)
end
-- End national paid radar templates.

-- National Red zone upgrades.
if GlobalSettings.pvpEnabled == true then
	local redDefenseSelector = {
		candidateOrderGroup = 'zone_upgrade',
		targetzoneside = 1, includeSuspended = false, sortPolicy = 'friendly_frontline',
		candidateBucket = 'enemy_unsuspended', refreshTags = { 'enemy_targets' },
		extraPredicate = function(zoneObj) return bc:isEligibleBlueZoneUpgradeTarget(zoneObj,1) end,
		emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_ZONE"),
	}
	for priority, defense in ipairs({
		{ id='rzinf', template='Enemy ground forces', label='Scouts/technicals', tier='zinf' },
		{ id='rzarm1', template='Red Armour Group', label='Armor 1', tier='zarm' },
		{ id='rzarm2', template='Red Armour Group 2', label='Armor 2', tier='zarm' },
		{ id='rzarm3', template='Red Armour Group 3', label='Armor 3', tier='zarm' },
		{ id='rzaaa', template='Red SAM AAA', label='AAA', tier='zvulcan' },
		{ id='rzsa2', template='Red SAM SA-2', label='SA-2', tier='zhawk' },
		{ id='rzsa3', template='Red SAM SA-3', label='SA-3', tier='zhawk' },
		{ id='rzsa6', template='Red SAM SA-6', label='SA-6', tier='zhawk', postVietnam=true },
		{ id='rzsa10', template='Red SAM SA-10', label='SA-10', tier='zpat', postVietnam=true },
		{ id='rzsa11', template='Red SAM SA-11', label='SA-11', tier='zsam', postVietnam=true },
		{ id='rzsa8', template='Red SAM SHORAD SA-8', label='SA-8', tier='zavenger', postVietnam=true },
		{ id='rzsa9', template='Red SAM SHORAD SA-9', label='SA-9', tier='zavenger', postVietnam=true },
		{ id='rzsa13', template='Red SAM SHORAD SA-13', label='SA-13', tier='zavenger', postVietnam=true },
		{ id='rzsa15', template='Red SAM SHORAD SA-15', label='SA-15', tier='zroland', postVietnam=true },
		{ id='rzsa19', template='Red SAM SHORAD SA-19', label='SA-19', tier='zavenger', postVietnam=true },
		{ id='rztorm2', template='Red SAM SHORAD Tor M2', label='Tor M2', tier='zcram', modernOnly=true },
		{ id='rzmanpad', template='Enemy Task forces', label='MANPAD/scouts', tier='zavenger', postVietnam=true },
		{ id='rzgci', template='RedGCI', label='GCI', tier='zgci', modernOnly=true },
		{ id='rzarty', template='Red Arty', label='Grad', tier='zhimars', modernOnly=true },
		{ id='rzewr', template='Red EWR Upgrade', label='EWR', tier='zgci' },
	}) do
		local template = defense.template
		if Era == 'Coldwar' then template = cwSwap[template] or template
		elseif Era == 'Vietnam' then template = vnSwap[template] or template end
		if ((not defense.postVietnam or Era ~= 'Vietnam') and (not defense.modernOnly or Era == 'Modern')
			or (AvailableShopItems and AvailableShopItems[defense.id]))
			and hasGroupTemplate(template) and isRedTemplateEnabled(template) then
			bc:registerShopItem(defense.id,defense.label,ShopPrices[defense.tier],samItem.action,samItem.altAction)
			local item = bc.shopItems[defense.id]
			item.upgradeSide = 1
			item.upgradeTemplate = template
			item.upgradeLabel = defense.label
			item.groupZoneSelector = redDefenseSelector
			bc:addShopItem(1,defense.id,-1,priority,ShopRankRequirements[defense.tier],ShopCats.ZoneUpgrades)
		end
	end
end
-- End national Red zone upgrades.

-- JTAC & Intel
if Era ~= 'Vietnam' or (AvailableShopItems and AvailableShopItems.zgci) then
bc:addShopItem(2, 'zgci', -1, 12, ShopRankRequirements.zgci, ShopCats.ZoneUpgrades) -- GCI station.
end
bc:addShopItem(2, 'jtac', -1, 1, ShopRankRequirements.jtac, ShopCats.JTACIntel) -- Airborne JTAC mission
bc:addShopItem(2, 'smoke', -1, 2, ShopRankRequirements.smoke, ShopCats.JTACIntel) -- smoke on target
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'smoke', -1, 2, ShopRankRequirements.smoke, ShopCats.JTACIntel)
end
bc:addShopItem(2, 'flare', -1, 3, ShopRankRequirements.flare, ShopCats.JTACIntel) -- flare on target
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'flare', -1, 3, ShopRankRequirements.flare, ShopCats.JTACIntel)
end
bc:addShopItem(2, 'illum', -1, 4, ShopRankRequirements.illum, ShopCats.JTACIntel) -- illumination bomb
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'illum', -1, 4, ShopRankRequirements.illum, ShopCats.JTACIntel)
end
bc:addShopItem(2, 'intel', -1, 5, ShopRankRequirements.intel, ShopCats.JTACIntel) -- Intel
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'intel', -1, 5, ShopRankRequirements.intel, ShopCats.JTACIntel)
end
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
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'capture', -1, 1, ShopRankRequirements.capture, ShopCats.LogisticsStrategic)
end
bc:addShopItem(2, 'advancecapture', -1, 2, ShopRankRequirements.advancecapture, ShopCats.LogisticsStrategic) -- advance capture
bc:addShopItem(2, 'supplies2', -1, 3, ShopRankRequirements.supplies2, ShopCats.LogisticsStrategic) -- upgrade friendly zone
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'supplies2', -1, 3, ShopRankRequirements.supplies2, ShopCats.LogisticsStrategic)
end
if AllowScriptedSupplies then
    bc:addShopItem(2, 'supplies', -1, 4, ShopRankRequirements.supplies, ShopCats.LogisticsStrategic) -- fully upgrade friendly zone
    if GlobalSettings.pvpEnabled == true then
        bc:addShopItem(1, 'supplies', -1, 4, ShopRankRequirements.supplies, ShopCats.LogisticsStrategic)
    end
end
bc:addShopItem(2, 'zlogc', -1, 5, ShopRankRequirements.zlogc, ShopCats.LogisticsStrategic) -- upgrade zone to logistic center
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'zlogc', -1, 5, ShopRankRequirements.zlogc, ShopCats.LogisticsStrategic)
end
bc:addShopItem(2, 'zwhrepair', -1, 5.5, ShopRankRequirements.zlogc, ShopCats.LogisticsStrategic) -- repair warehouse
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'zwhrepair', -1, 5.5, ShopRankRequirements.zlogc, ShopCats.LogisticsStrategic)
end
bc:addShopItem(2, 'zsup3', -1, 6, ShopRankRequirements.zsup3, ShopCats.LogisticsStrategic) -- add 3 supplies to a zone
if WarehouseLogistics then
    bc:addShopItem(2, 'zwh50', -1, 7, ShopRankRequirements.zwh50, ShopCats.LogisticsStrategic) -- resupply warehouse with 50
end

-- Other Support
bc:addShopItem(2, 'dynamicarco', 1, 1, ShopRankRequirements.dynamicarco, ShopCats.OtherSupport) -- Navy tanker
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'dynamicarco', 1, 1, ShopRankRequirements.dynamicarco, ShopCats.OtherSupport)
end
bc:addShopItem(2, 'dynamictexaco', 1, 2, ShopRankRequirements.dynamictexaco, ShopCats.OtherSupport) -- Airforce tanker
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'dynamictexaco', 1, 2, ShopRankRequirements.dynamictexaco, ShopCats.OtherSupport)
end
bc:addShopItem(2, 'farphere', -1, 3, ShopRankRequirements.farphere, ShopCats.OtherSupport) -- deploy FARP
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'farphere', -1, 3, ShopRankRequirements.farphere, ShopCats.OtherSupport)
end
-----------------------------------------------


supplyZones = {
    'Sharjah',
    'BandarAbbas',
    'Factory',
    'Khasab',
    'Delta',
    'Echo',
    'Golf',
    'Khamets',
    'Kish intl',
    'Bandar Lengeh',
    'Sunny',
    'Ramp-Kongo',
    'Al Dhafra',
    'Al Huti',
    'Al Ain',
    'Fujairah Intl',
    'Al Minhad AFB',
    'Ras Al Khaimah',
    'Al Khatim',
    'Al Dahid',
    'Radio Tower',
    'Qeshm Island',
	'Paregaan',
	'Samathe',
	'Lar',
	'Abu Musa Island',
	'Sirri Island',
	'Tunb Island AFB',
	'Moradi',
	'Red Carrier',
	'Charlie',
	'Alpha'


}

TerritoryOverlayOuterDrawPushMeters = 500000

lc = LogisticCommander:new({battleCommander = bc, supplyZones = supplyZones})
if GlobalSettings.pvpEnabled == true then
	bc:initRunwayMissions(coalition.side.BLUE)
	bc:initRunwayMissions(coalition.side.RED)
	bc:initCasMissions(coalition.side.BLUE)
	bc:initCasMissions(coalition.side.RED)
	bc:initDeadMissions(coalition.side.BLUE)
	bc:initDeadMissions(coalition.side.RED)
	bc:initSeadMissions(coalition.side.BLUE)
	bc:initSeadMissions(coalition.side.RED)
	bc.reconMissionTracker = {nextSlotIndex = 1, scheduled = false}
	bc:initReconMissions(coalition.side.RED)
	bc:initReconMissions(coalition.side.BLUE)
else
bc:initRunwayMissions()
bc:initCasMissions()
bc:initDeadMissions()
bc:initSeadMissions()
bc:initReconMissions()
end
bc.seadMissionRegularSlots = bc.seadMissionMaxSlots
bc.seadMissionDefenceReserveSlot = bc.seadMissionRegularSlots + 1
bc.seadMissionMaxSlots = bc.seadMissionDefenceReserveSlot
if GlobalSettings.pvpEnabled == true then
	bc:resetSeadMissionSlot(bc.seadMissionDefenceReserveSlot, coalition.side.BLUE)
	bc:resetSeadMissionSlot(bc.seadMissionDefenceReserveSlot, coalition.side.RED)
else
bc:resetSeadMissionSlot(bc.seadMissionDefenceReserveSlot)
end
lc:init()

bc.warehouseServiceSites = {
	{zone=zones.bandarlengeh,name='Bandar Lengeh FARP'},
	{zone=zones.tunbisland,name='Tunb island FARP'},
}
bc.warehousePairs = {}
for _, service in ipairs(bc.warehouseServiceSites) do
	bc.warehousePairs[service.zone.airbaseName] = service
	bc.warehousePairs[service.name] = service
	service.zone:registerTrigger('captured', function(_, current)
		service.capturedSide = current.side
		service.pending = nil
	end)
end

bc:loadFromDisk()
-- Defense shop era availability also applies to restored shop entries.
if not bc.shopItems['zirist'] then bc:removeShopItem(2, 'zirist') end
if not bc.shopItems['ziristpve'] then bc:removeShopItem(2, 'ziristpve') end
if Era ~= 'Modern' then
	if not (AvailableShopItems and AvailableShopItems.zsam) then bc:removeShopItem(2, 'zsam') end
	if not (AvailableShopItems and AvailableShopItems.zcram) then bc:removeShopItem(2, 'zcram') end
end
if Era == 'Vietnam' then
	if not (AvailableShopItems and AvailableShopItems.zpat) then bc:removeShopItem(2, 'zpat') end
end

if zonePersistance and zonePersistance.zones and next(zonePersistance.zones) == nil then
    bc.saveLoaded = false
end

if GlobalSettings.pvpEnabled == true and not bc.saveLoaded then
    local funds = StartupFunds or {}
    local redFunds = funds[coalition.side.RED] or 1000
    local blueFunds = funds[coalition.side.BLUE] or 1000
    bc:addFunds(coalition.side.RED, redFunds - bc.accounts[coalition.side.RED])
    bc:addFunds(coalition.side.BLUE, blueFunds - bc.accounts[coalition.side.BLUE])
end

if bc.saveLoaded and CustomFlags['StartNormalFalse'] ~= nil then
    StartNormal = not CustomFlags['StartNormalFalse']
else
    CustomFlags['StartNormalFalse'] = not StartNormal
    StartNormal = not CustomFlags['StartNormalFalse']
end

-- PG PvP starting territory.
if GlobalSettings.pvpEnabled == true then
	pvpStartingTerritoryOrder = {
		[1] = {'aldhafra', 'dhafradefence', 'alkhatim', 'alhuti', 'alain', 'minhad', 'sharjah', 'sharjadefence', 'dahid', 'khaimah', 'fujairah', 'abumusa', 'charlie', 'alpha', 'khasab', 'khasabdefence', 'tunbisland', 'sirri', 'tunbdefence'},
		[2] = {'lar', 'lardefence', 'golf', 'foxtrot', 'kish', 'bandarlengeh', 'lavan', 'echo', 'rampkongo', 'sunny', 'delta', 'khamets', 'samathe', 'paregaan', 'dehbarez', 'bandarabbas', 'qeshmisland', 'qeshmislanddefence', 'moradi', 'radio'},
	}
	local startingPercent = bc.saveLoaded and CustomFlags.PvPStartingTerritoryPercent or nil
	if startingPercent == nil then startingPercent = PvPStartingTerritoryPercent or 50 end
	assert(startingPercent == 20 or startingPercent == 30 or startingPercent == 40 or startingPercent == 50,
		"PvP starting territory must be 20, 30, 40 or 50 percent per coalition")
	CustomFlags.PvPStartingTerritoryPercent = startingPercent
	GlobalSettings.pvpStartingTerritoryPercent = startingPercent
	local territoryCount = #pvpStartingTerritoryOrder[1] + #pvpStartingTerritoryOrder[2]
	local quota = math.floor(territoryCount * startingPercent / 100 + 0.5)
	pvpStartingOwners, pvpVictoryZones = {}, {}
	for side, order in ipairs(pvpStartingTerritoryOrder) do
		local ownerSide = StartNormal and 3 - side or side
		for index, key in ipairs(order) do
			local zoneObj = zones[key]
			local startingSide = index <= quota and ownerSide or 0
			pvpStartingOwners[key] = startingSide
			pvpVictoryZones[#pvpVictoryZones + 1] = zoneObj
			zoneObj:registerTrigger('lost', checkMissionComplete, 'missioncompleted')
			zoneObj:registerTrigger('destroyed', checkMissionComplete, 'missioncompleted')
			zoneObj:registerTrigger('captured', checkMissionComplete, 'missioncompleted')
			if not bc.saveLoaded or not zonePersistance.zones[zoneObj.zone] then
				zoneObj.side = startingSide
				zoneObj._regularSupplyEfficiencySide = startingSide
				zoneObj.firstCaptureByRed = startingSide ~= 0 and true or nil
			end
			zoneObj.NeutralAtStart = false
		end
	end
	for _, region in ipairs({
		{'fueldepo','alain'}, {'chemsite','khaimah'}, {'factory','delta'},
		{'oilfields','dehbarez'}, {'tankfactory','radio'}, {'secrettechfacility','dehbarez'},
	}) do
		local zoneObj, parent = zones[region[1]], zones[region[2]]
		if not bc.saveLoaded or not zonePersistance.zones[zoneObj.zone] then
			zoneObj.side = parent.side
			zoneObj._regularSupplyEfficiencySide = parent.side
		end
	end
	for _, key in ipairs({
		'redcarrier','hidden','hiddenminhadmission','hiddensharjahmission',
		'hiddenkhaimahmission','hiddenmoradiqeshmmission','hidden2','hidden4','hiddenwaters',
		'insurgencygridcn76','insurgencygridcq37','scudcity','convoy','insurgentcamp',
	}) do
		zones[key].side, zones[key].active = 0, false
	end
	for _, zoneObj in ipairs({zones.dhafradefence,zones.lardefence}) do
		zoneObj.active, zoneObj.Popup, zoneObj.NeutralAtStart = true, false, false
		zoneObj.size = 'sam'
		zoneObj.customSuspendNm, zoneObj.noIdleSuspend = 1000, true
	end
	zones.aldhafra.income = 2
	zones.aldhafra.customSuspendNmRed = nil
	bc:addConnection('Al Dhafra-Defence','Al Dhafra',true)
	bc:addConnection('Khasab','Qeshm Island')
	bc:BlockGroundConvoy('Khasab','Qeshm Island')
end
-- End PG PvP starting territory.

if GlobalSettings.pvpEnabled ~= true and CustomFlags['StartNormalFalse'] == true then
    zones.aldhafra.size = 'extrabig'
    zones.alhuti.size = 'medium'
    zones.alkhatim.size = 'medium'
    zones.rampkongo.size = 'small'
    zones.golf.size = 'small'
    zones.foxtrot.size = 'small'
end

if not bc.saveLoaded then
    applyRandomRedUpgrades()
    applyRandomBlueUpgrades()

    if GlobalSettings.pvpEnabled == true then
		for _, home in ipairs({zones.aldhafra,zones.lar}) do
			home.LogisticCenter = true
			home._regularSupplyStockSide = home.side
			home._regularSupplyReady = home:_regularSupplyMaxStock()
		end
    elseif not StartNormal then
        zones.lar.LogisticCenter = true
		DestroyOnce = true
    else
		DoItOnce = true
        zones.aldhafra.LogisticCenter = true
    end
else
    applyRandomUpgradesForNewZonesOnly()
end

if zones.insurgencygridcn76.side == 1 then
    bc:addConnection("Al Minhad AFB", "Insurgency Grid CN76")
end

if zones.insurgencygridcq37.side == 1 then
    bc:addConnection("Moradi", "Insurgency Grid CQ37")
end

if zones.scudcity.side == 1 then
    bc:addConnection("Ras Al Khaimah", "Scud City")
end

if zones.dhafradefence.side == 1 then
    bc:addConnection("Al Dhafra-Defence", "Al Dhafra",true)
    bc:addHiddenConnection("Al Dhafra", "Al Minhad AFB")
    bc:addHiddenConnection("Al Ain", "Al Minhad AFB")
    bc:addHiddenConnection("Al Ain", "Fujairah Intl")
end

bc:init()
if GlobalSettings.pvpEnabled == true then
	if zones.dhafradefence.suspended then zones.dhafradefence:resume() end
	if zones.lardefence.suspended then zones.lardefence:resume() end
end


if GlobalSettings.pvpEnabled ~= true and DestroyOnce then
	if not ColdWarTechEra
		and isRedTemplateEnabled("SA-15")
		and isRedTemplateEnabled("Pantsir S1")
		and isRedTemplateEnabled("Tor M2")
	then
		zones.hiddenwaters:MakeZoneRedAndUpgrade()
	end
    zones.lardefence:disableZone(true)
	zones.dhafradefence:AwakenZoneAndUpgrade()
	bc:addConnection("Al Dhafra-Defence", "Al Dhafra",true)
	bc:addHiddenConnection("Al Dhafra", "Al Minhad AFB")
	zones.hidden4:MakeZoneRedAndUpgrade()
end

local carriersShouldBeActive = Era ~= 'Vietnam' and (StartNormal or not zones.redcarrier.active)

if GlobalSettings.pvpEnabled ~= true and carriersShouldBeActive then
	activateGroupIfNotActive('CVN-72')
	activateGroupIfNotActive('CVN-74')
	activateGroupIfNotActive('Tarawa')
elseif Era == 'Vietnam' then
	destroyGroupIfActive('CVN-72')
	destroyGroupIfActive('CVN-74')
	destroyGroupIfActive('Tarawa')
end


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
startWarehousePersistence()
if Era ~= 'Vietnam' then
	if GlobalSettings.pvpEnabled == true or CustomFlags['StartNormalFalse'] ~= true then
		bc:setCarrierNavigationRequiresRedCarrierCleared(false)
	end
	bc:enableCarrierNavigation()
	if GlobalSettings.pvpEnabled ~= true and carriersShouldBeActive and (not bc.carrierNavigation or not next(bc.carrierNavigation)) then
		if CustomFlags['StartNormalFalse'] == true then
			bc:deployCarrierNavigationArea("CVN72_AREA_KISH", true)
		else
			bc:deployCarrierNavigationArea("CVN72_AREA_AL_AIEN")
		end
	end
	if GlobalSettings.pvpEnabled == true then
		bc:addCarrierNavigationSuspendConnection('CVN72_AREA_AL_AIEN','Al Ain','occupied')
		bc:addCarrierNavigationSuspendConnection('CVN72_AREA_KHASAB','Khasab','occupied')
		bc:addCarrierNavigationSuspendConnection('CVN72_AREA_BANDAR','BandarAbbas','occupied')
		bc:addCarrierNavigationSuspendConnection('CVN72_AREA_ABU_MUSA','Abu Musa Island','occupied')
		bc:addCarrierNavigationSuspendConnection('CVN72_AREA_KISH','Kish intl','occupied')
	else
bc:addCarrierNavigationSuspendConnection("CVN72_AREA_AL_AIEN", "Al Ain", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_KHASAB", "Khasab", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_BANDAR", "BandarAbbas", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_BANDAR", "Radio Tower", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_BANDAR", "Qeshm Island", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_BANDAR", "Tunb Island AFB", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_BANDAR", "Moradi", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_ABU_MUSA", "Abu Musa Island", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_ABU_MUSA", "Sirri Island", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_KISH", "Sirri Island", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_ABU_MUSA", "Bandar Lengeh", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_KISH", "Lavan Island", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_KISH", "Kish intl", true)
	end
end
SCHEDULER:New(nil, function() spawnAwacs(1,nil,10) end, {}, 4, 0)
SCHEDULER:New(nil, function() spawnAwacs(2,nil,10) end, {}, 6, 0)
if GlobalSettings.pvpEnabled == true then
	SCHEDULER:New(nil, function() spawnAwacs(3,nil,10) end, {}, 14)
	SCHEDULER:New(nil, function() spawnAwacs(4,nil,10) end, {}, 14)
end
if GlobalSettings.pvpEnabled ~= true and DoItOnce then
	if not ColdWarTechEra
		and isRedTemplateEnabled("SA-15")
		and isRedTemplateEnabled("Pantsir S1")
		and isRedTemplateEnabled("Tor M2")
	then
		timer.scheduleFunction(function()
		zones.hiddenwaters:MakeZoneRedAndUpgrade()
		end, {}, timer.getTime() + 1)
	end
end

AWACS_CFG = {
    [1] = { alt=30000, speed=350, hdg=270, leg=15, sep=150 }, -- red
    [2] = { alt=30000, speed=350, hdg=270, leg=15, sep=70 }   -- blue
}

if GlobalSettings.pvpEnabled == true then
	AWACS_CFG[1].sep, AWACS_CFG[2].sep = 150, 150
	GlobalSettings.autoSuspendNmBlue, GlobalSettings.autoSuspendNmRed = 100, 100
	GlobalSettings.proximityWakeNm = 50
else
GlobalSettings.autoSuspendNmBlue = 70   		-- suspend blue zones deeper than this nm
GlobalSettings.autoSuspendNmRed = 90   		-- suspend red zones deeper than this nm

end

evc = EventCommander:new({ decissionFrequency=30*60, decissionVariance=30*60, skipChance = 10, strikeFrequency=5*60})
mc = MissionCommander:new({side = 2, battleCommander = bc, checkFrequency = 60})

DynamicHybridConfig = DynamicHybridConfig or {
	enabled = true,
	runOnce = true,
	airMaxNm = 120,
	heloCasMaxNm = 40,
	minGroundAttackNm = 10,
	surfaceMaxNm = 30,
	minTargetNm = 10,
	filterDelaySec = 5,
	minCapAttackNm = 35,
	minSeadAttackNm = 40,
	minLongRangeSeadAttackNm = 60,
	minPlaneAttackNm = 25,
	minHeloAttackNm = 15,
	enablePatrol = false,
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

SpawnFriendlyAssets()

if GlobalSettings.pvpEnabled ~= true then
	evc:init()
else
	timer.scheduleFunction(evc.scheduleStrikeDecission, evc, timer.getTime() + evc.strikeFrequency)
end
if GlobalSettings.pvpEnabled == true then
	bc:initHunter()
else
local HuntNumber = SplashDamage and math.random(15,25) or math.random(8,15)
local AirHuntNumber = math.random(4,8)
bc:initHunter(HuntNumber, AirHuntNumber)
end
local bandarAttackEvent
-- Only watch the original flight until its first takeoff, even between mission checks.
local function watchEventTakeoff(pending, group, native, zone, now)
	pending[group] = {native=native, zone=zone, deadline=now + GlobalSettings.blockedDespawnTime}
	group:HandleEvent(EVENTS.Takeoff, function(flight)
		pending[flight] = nil
		flight:UnHandleEvent(EVENTS.Takeoff)
	end)
end

local function checkEventTakeoffs(pending)
	if not next(pending) then return end
	local now = timer.getTime()
	for group, flight in pairs(pending) do
		local native = flight.native
		local units = native:isExist() and native:getUnits()
		local finished = not units or Utils.someOfGroupInAir(native, units)
		if finished or flight.zone.side ~= 1
			or (now >= flight.deadline and Utils.allGroupIsLanded(native, false, units)) then
			pending[group] = nil
			group:UnHandleEvent(EVENTS.Takeoff)
			if not finished then native:destroy() end
		end
	end
end

if GlobalSettings.pvpEnabled == true then
	destroyGroupIfActive('oscar-scud-1')
	destroyGroupIfActive('lar-attack-ramp-kongo-event')
	destroyGroupIfActive('lar-attack-sunny-event')
	destroyGroupIfActive('lar-attack-echo-event')
	destroyGroupIfActive('lar-attack-golf-event')
	destroyGroupIfActive('lar-attack-foxtrot-event')
	destroyGroupIfActive('lar-attack-ramp-kongo-event-cw')
	destroyGroupIfActive('lar-attack-sunny-event-cw')
	destroyGroupIfActive('lar-attack-echo-event-cw')
	destroyGroupIfActive('lar-attack-golf-event-cw')
	destroyGroupIfActive('lar-attack-foxtrot-event-cw')
	destroyGroupIfActive('evt-attack')
	destroyGroupIfActive('evt-attackcw')
	destroyGroupIfActive('evt-attack-option 2')
	destroyGroupIfActive('evt-cargointercept1')
	destroyGroupIfActive('evt-cargointercept2')
	destroyGroupIfActive('evt-cargointercept3')
	destroyGroupIfActive('AlAinConvoy')
	destroyGroupIfActive('AlAinInfantryStandbyGroup')
	destroyGroupIfActive('TerrorCell2Group')
	destroyGroupIfActive('TerrorCell2GroupManPad')
	destroyGroupIfActive('TerrorMan')
	destroyGroupIfActive('Red SAM SA-3 Fixed Event')
	destroyGroupIfActive('OnTheRun')
	destroyGroupIfActive('Bandar-force-1')
	destroyGroupIfActive('Bandar-force-2')
	destroyGroupIfActive('Bandar-force-3')
	destroyGroupIfActive('Bandar-tforce-1')
	destroyGroupIfActive('evt-kish-sead-attack-bandar')
	destroyGroupIfActive('Bandar-aforce-1')
	destroyGroupIfActive('Bandar-aforce-3')
	destroyGroupIfActive('Bandar-aforce-3 ColdWar')
else
bandarforce = {
	['Echo'] = { 'Bandar-force-1' , 'Bandar-force-2', 'Bandar-force-3'},
	['Delta'] = { 'Bandar-tforce-1' },
	['Kish intl'] = { plane=true, 'evt-kish-sead-attack-bandar' },
	['Lar'] = { plane=true, -- These templates depart from Shiraz, assigned to Lar.
    'Bandar-aforce-1',ColdWarTechEra and 'Bandar-aforce-3 ColdWar' or 'Bandar-aforce-3'}}

	for i,v in pairs(bandarforce) do
	for _,v2 in ipairs(v) do
		Group.getByName(v2):destroy()
	end
end
bandarAttackEvent = {
	pendingTakeoffs = {},
	id='bandarattack',
	idleAttackIsActive = function()
		return IsGroupActive('Bandar-gforce-1') or IsGroupActive('Bandar-gforce-2') or IsGroupActive('Bandar-gforce-3')
	end,
	action = function(event)
		local sources, target = event._launchSources, event._launchTarget
		event._launchSources, event._launchTarget = nil, nil
		local firstOwner
		for _, source in ipairs(sources) do
			source.liveGroups = {}
			local owner = {side=1, zoneCommander=source.zone, idleAttackIsActive=function()
				for _, group in ipairs(source.liveGroups) do if group:isExist() and group:getSize() > 0 then return true end end
				return source.zone.zone == 'Echo' and event:idleAttackIsActive() or false
			end}
			if not firstOwner then firstOwner = owner else mc:holdIdleAttack(event, owner, target) end
		end
		return mc:launchIdleAttack(event, firstOwner, target, function()
			local spawned = false
			local now = timer.getTime()
			for _, source in ipairs(sources) do
				if source.zone.side == 1 and (not source.groups.plane or not bc:isRunwayPlaneSpawnBlocked(source.zone.zone, now)) then
					for _, name in ipairs(source.groups) do
						local group = RespawnGroup(name)
						if group then
							local native = group:GetDCSObject()
							source.liveGroups[#source.liveGroups+1] = native
							if source.groups.plane then watchEventTakeoff(event.pendingTakeoffs, group, native, source.zone, now) end
							spawned = true
						end
					end
				end
			end
			return spawned
		end)
	end,
	canExecute = function(event)
		event._launchSources, event._launchTarget = nil, nil
		if event._idleAttackPendingLaunch then return false end
		if math.random(1,100) < 70 then return false end
		
		local target = bc:getZoneByName('BandarAbbas')
		if target.side ~= 2 or (target.suspended and not target._idleSuspended) then return false end
		
		local canAttack = false
		local sources = {}
		for i,v in pairs(bandarforce) do
			local source = bc:getZoneByName(i)
			if source.side == 1 and (not v.plane or not bc:isRunwayPlaneSpawnBlocked(i)) then
				canAttack = true
				sources[#sources+1] = {zone=source, groups=v}
			end
			
			for _,v2 in ipairs(v) do
				if Group.getByName(v2) then return false end
			end
		end
		
		if not canAttack then return false end
		event._launchSources, event._launchTarget = sources, target
		return true
	end
}
evc:addEvent(bandarAttackEvent)

--------------------------------------- Oscar Scuds ---------------------------------------
Group.getByName('oscar-scud-1'):destroy()
local pgScudEvent = {
	id='scuds',
	action = function(event)
		RespawnGroup('oscar-scud-1')
		RegisterGroupTarget('oscar-scud-1',100,L10N:Get("SYRIA_MISSION_TARGET_DESTROY_SCUDS"),'scuds')
		timer.scheduleFunction(function(param, time)
			if IsGroupActive('oscar-scud-1') then
				local scudGrp = GROUP:FindByName('oscar-scud-1')
				local _,_,_,_,missilesLeft = scudGrp:GetAmmunition()
				if missilesLeft == 0 then return time + (45*60) end			
				local tgts = {
					'Qeshm Island',
					'BandarAbbas',
					'Khasab',
					'Delta',
					'Echo',
					'Oil Fields',
					'Ras Al Khaimah',
					'Sharjah'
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
				local nativeLauncher = scudGrp:GetDCSObject()
				local owner = {side=1, idleAttackIsActive=function()
					return nativeLauncher:isExist() and nativeLauncher:getSize() > 0
				end}
				mc:launchIdleAttack(event, owner, choice, function()
					if not nativeLauncher:isExist() or nativeLauncher:getSize() == 0 then return false end
					if bc:_fireAtResolvedZone(choice, nativeLauncher, true, 16) then return false end
					choice._idleAttackHold = true
				trigger.action.outTextForCoalition(2, L10N:Format("PG_EVENT_SCUDS_FOXTROT_LAUNCHING", choice.zone), 15)
					return true
				end, {nativeLauncher:getUnit(1):getPoint(), choice._cz.point})
			end
		end, {}, timer.getTime()+(20*60))
	end,
	canExecute = function(event)
		if event._idleAttackPendingLaunch then return false end
		if ActiveMission['scuds'] then return false end
		if math.random(1, 100) < 60 then return false end
		local gr = Group.getByName('oscar-scud-1')
		if gr then return false end

		local foxtrot = bc:getZoneByName('Foxtrot')
		if foxtrot.side ~= 1 or (foxtrot.suspended and not foxtrot._idleSuspended) then return false end

		local triggers = {'BandarAbbas', 'Qeshm Island', 'Ramp-Kongo', 'Lar'}
		for _,v in ipairs(triggers) do
			local zone = bc:getZoneByName(v)
			if zone.side == 2 and (not zone.suspended or zone._idleSuspended) then
				return true
			end
		end
		return false
	end
}
evc:addEvent(pgScudEvent)
mc:trackMission({
	idleAttackEvent = pgScudEvent,
	title = LTGet("PG_MISSION_SCUDS_30_TITLE"),
	description = LTGet("PG_MISSION_SCUDS_30_DESC"),
	messageStart = LTGet("PG_MISSION_SCUDS_START"),
	messageEnd = LTGet("PG_MISSION_SCUDS_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelGroupTargetMission('scuds', 2)
    end,
	isActive = function()
		if not ActiveMission['scuds']  then return false end
		if Group.getByName('oscar-scud-1') then return true end
		ActiveMission['scuds'] = nil
		return false
	end
})
-------------------------------------End of Oscar Scuds ----------------------------------
---------------------------------------- Helo Hunt ---------------------------------------
local HeloHunt_COOLDOWN = 2700
local lastHeloHunt_COOLDOWN  = -HeloHunt_COOLDOWN
Group.getByName('lar-attack-ramp-kongo-event'):destroy()
Group.getByName('lar-attack-sunny-event'):destroy()
Group.getByName('lar-attack-echo-event'):destroy()
Group.getByName('lar-attack-golf-event'):destroy()
Group.getByName('lar-attack-foxtrot-event'):destroy()
Group.getByName('lar-attack-ramp-kongo-event-cw'):destroy()
Group.getByName('lar-attack-sunny-event-cw'):destroy()
Group.getByName('lar-attack-echo-event-cw'):destroy()
Group.getByName('lar-attack-golf-event-cw'):destroy()
Group.getByName('lar-attack-foxtrot-event-cw'):destroy()
local heloHuntEvent = {
    id='helohunt',
    action=function(event)
        local function cw(n)return ColdWarTechEra and (n..'-cw') or n end
        local groupsAndTargets={
            {group=cw('lar-attack-ramp-kongo-event'), target='Ramp-Kongo'},
            {group=cw('lar-attack-sunny-event'),      target='Golf', gate='Sunny'},
            {group=cw('lar-attack-echo-event'),       target='Echo'},
            {group=cw('lar-attack-golf-event'),       target='Golf'},
            {group=cw('lar-attack-foxtrot-event'),    target='Foxtrot'}
        }
		local source = event._launchSource
		event._launchSource = nil
		local selected, firstOwner, firstTarget = {}
        for _,entry in ipairs(groupsAndTargets) do
			local target = bc.indexedZones[entry.target]
			local gate = entry.gate and bc.indexedZones[entry.gate] or target
            if gate.side == 2 and (not gate.suspended or gate._idleSuspended)
				and target.active and (not target.suspended or target._idleSuspended) then
				selected[#selected+1] = entry
				if target.side ~= 0 then
					local owner = {side=1, zoneCommander=source, idleAttackIsActive=function()
						return entry.liveNative and entry.liveNative:isExist() and entry.liveNative:getSize() > 0 or false
					end}
					if not firstOwner then firstOwner, firstTarget = owner, target else mc:holdIdleAttack(event, owner, target) end
				end
            end
        end
		local function launch()
			if source.side ~= 1 or (source.suspended and not source._idleSuspended) then return false end
			local spawned = false
			for _,entry in ipairs(selected) do
				entry.liveGroup = RespawnGroup(entry.group)
				if entry.liveGroup then
					entry.liveNative = entry.liveGroup:GetDCSObject()
					spawned = true
					timer.scheduleFunction(function()
						RegisterGroupTarget(entry.group,500,L10N:Get("PG_MISSION_HELO_HUNT_TARGET"))
					end,{},timer.getTime()+1)
				end
			end
			return spawned
		end
		if not firstOwner then return launch() end
		return mc:launchIdleAttack(event, firstOwner, firstTarget, launch)
    end,
    canExecute=function(event)
		event._launchSource = nil
		if event._idleAttackPendingLaunch then return false end
		if timer.getAbsTime() - lastHeloHunt_COOLDOWN < HeloHunt_COOLDOWN then return false end
        if math.random(1,100)<30 then return false end
		local source = bc:getZoneByName('Lar')
        if source.side~=1 or (source.suspended and not source._idleSuspended) then return false end
        local trg={'Foxtrot','Golf','Ramp-Kongo','Sunny','Echo'}
        for _,v in ipairs(trg) do
			local target = bc:getZoneByName(v)
			if target.side==2 and (not target.suspended or target._idleSuspended) then event._launchSource=source;return true end
		end
        return false
    end
}
evc:addEvent(heloHuntEvent)

mc:trackMission({
    title = LTGet("PG_MISSION_HELO_HUNT_TITLE"),
    idleAttackEvent = heloHuntEvent,
    description = LTGet("PG_MISSION_HELO_HUNT_DESC"),
    messageStart = LTGet("PG_MISSION_HELO_HUNT_START"),
    messageEnd = function(T) lastHeloHunt_COOLDOWN=timer.getTime() return LT(T):Get("PG_MISSION_HELO_HUNT_END") end,
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
        local function cw(n)return ColdWarTechEra and (n..'-cw') or n end
        local groups = {
            cw('lar-attack-ramp-kongo-event'),
            cw('lar-attack-sunny-event'),
            cw('lar-attack-echo-event'),
            cw('lar-attack-golf-event'),
            cw('lar-attack-foxtrot-event'),
        }
        for _, groupName in ipairs(groups) do
            bc:cancelGroupTargetMission(groupName, 2)
        end
    end,
    isActive = function()
        local function cw(n)return ColdWarTechEra and (n..'-cw') or n end
        local groups = {
            cw('lar-attack-ramp-kongo-event'),
            cw('lar-attack-sunny-event'),
            cw('lar-attack-echo-event'),
            cw('lar-attack-golf-event'),
            cw('lar-attack-foxtrot-event'),
        }
        for _, groupName in ipairs(groups) do
            if Group.getByName(groupName) then
                return true
            end
        end
        return false
    end
})
-------------------------------------End of Helo Hunt ----------------------------------
---------------------------------------- Airstrike ---------------------------------------
local airstrike_COOLDOWN = 3600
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
		RegisterGroupTarget(groupName,500,L10N:Get("SYRIA_MISSION_INTERCEPT_AIRSTRIKE_TITLE"),'cas')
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
	messageEnd =function(T)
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
-------------------------------------End of Airstrike ----------------------------------
---------------------------------------- Scenery Check ---------------------------------------

local sceneryList = {
    ["StrikePort"] = {SCENERY:FindByZoneName("StrikePort1"), SCENERY:FindByZoneName("StrikePort2")},
    ["GeneralsHouse"] = {SCENERY:FindByZoneName("Generals house")},
    ["KhasabDefenceWarehouse"] = {SCENERY:FindByZoneName("KhasabDefenceWarehouse")},
    ["SharjaDefenceWarehouse"] = {SCENERY:FindByZoneName("SharjaDefenceWarehouse")},
    ["QeshmDefenceWarehouse"] = {SCENERY:FindByZoneName("QeshmDefenceWarehouse")},
    ["LarDefenceWarehouse"] = {SCENERY:FindByZoneName("LarDefenceWarehouse")},
    ["DhafraDefenceWarehouse"] = {SCENERY:FindByZoneName("DhafraDefenceWarehouse")},

    ["TerrorCell2"] = {SCENERY:FindByZoneName("TerrorCell2")},
    ["TerrorCell3"] = {SCENERY:FindByZoneName("TerrorCell3")},
    ["TerrorCell4"] = {SCENERY:FindByZoneName("TerrorCell4")},
    ["TerrorCell5"] = {SCENERY:FindByZoneName("TerrorCell5")},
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
    trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", name), 30)
  end
end
end, {}, timer.getTime() + 1)
-----------------------------------------End scenery Check -------------------------------------
---------------------------------------- Cargo Intercept ---------------------------------------

local CargoIntercept_COOLDOWN = 1800
local lastCargoIntercept_COOLDOWN  = -CargoIntercept_COOLDOWN
Group.getByName('evt-cargointercept1'):destroy()
Group.getByName('evt-cargointercept2'):destroy()
Group.getByName('evt-cargointercept3'):destroy()
evc:addEvent({
	id='cargointercept',
	action = function()
	
	local planes
	if bc:getZoneByName('BandarAbbas').side == 1 then
	  planes = { 'evt-cargointercept2', 'evt-cargointercept3' }
	else
	  planes = { 'evt-cargointercept2', 'evt-cargointercept3', 'evt-cargointercept1' }
	end
	local choice = math.random(1, #planes)
	RespawnGroup(planes[choice])
		RegisterGroupTarget(planes[choice],500,L10N:Get("SYRIA_MISSION_INTERCEPT_CARGO_TITLE"),'cargointercept')
	end,
	canExecute = function()
		if ActiveMission['cargointercept'] then return false end
		if timer.getTime() - lastCargoIntercept_COOLDOWN < CargoIntercept_COOLDOWN then return false end
		if math.random(1,100) < 70 then return false end
		local lar = bc:getZoneByName('Lar')
		if lar.side ~= 1 or (lar.suspended and not lar._idleSuspended) then return false end
		return true
	end
})
mc:trackMission({
    title = LTGet("SYRIA_MISSION_INTERCEPT_CARGO_TITLE"),
    description = function(T)
		if Group.getByName('evt-cargointercept1') then
			return LT(T):Get("PG_MISSION_INTERCEPT_CARGO_DESC_BANDAR")
		elseif Group.getByName('evt-cargointercept2') then
			return LT(T):Get("PG_MISSION_INTERCEPT_CARGO_DESC_KHASAB")
		elseif Group.getByName('evt-cargointercept3') then
			return LT(T):Get("PG_MISSION_INTERCEPT_CARGO_DESC_AL_AIN")
		else
			return LT(T):Get("PG_MISSION_INTERCEPT_CARGO_INACTIVE")
		end
	end,
    messageStart = LTGet("SYRIA_MISSION_INTERCEPT_CARGO_START"),
    messageEnd =function(T) lastCargoIntercept_COOLDOWN=timer.getTime() return LT(T):Get("SYRIA_MISSION_INTERCEPT_CARGO_END") end,
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "radio1.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('cargointercept')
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
-------------------------------------End of Cargo Intercept ----------------------------------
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

------------------------------------ FindHimInAlAin ---------------------------------
Group.getByName('AlAinConvoy'):destroy()
Group.getByName('AlAinInfantryStandbyGroup'):destroy()
evc:addEvent({
	id='FindHimInAlAin',
	StrikeMission = true,
	action = function()
		RespawnGroup('AlAinConvoy')
		RespawnGroup('AlAinInfantryStandbyGroup')
		local setBlueClients = SET_CLIENT:New():FilterCoalitions("blue"):FilterActive():FilterStart()
		local convoyZones = {{zone = ZONE:New("ConvoyZone"), flag = "ConvoyMove"}}

		for _, entry in ipairs(convoyZones) do
			entry.zone:Trigger(setBlueClients)

			function entry.zone:OnAfterEnteredZone(From, Event, To, Controllable)
				if not Controllable or not Controllable:IsAlive() then return end
				trigger.action.setUserFlag(entry.flag, 1)
			end
		end
		RegisterGroupTarget('AlAinInfantryStandbyGroup',500,L10N:Get("PG_MISSION_TERROR_CELL_TARGET"),'FindHimInAlAin',true)
	end,
	canExecute = function()
	if CustomFlags["FindHimInAlAin"] then return false end
	if ActiveMission["FindHimInAlAin"] then return false end
	if Group.getByName('AlAinConvoy') then return false end
	if bc:getZoneByName('Al Ain').side ~= 2 then return false end
	return true
end
})

mc:trackMission({
	title = LTGet("PG_MISSION_STRIKE_TERROR_CELL_AL_AIN_TITLE"),
	description = LTGet("PG_MISSION_STRIKE_TERROR_CELL_AL_AIN_DESC"),
	messageStart = LTGet("PG_MISSION_STRIKE_TERROR_CELL_AL_AIN_START"),
	messageEnd = LTGet("PG_MISSION_STRIKE_TERROR_CELL_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelGroupTargetMission('FindHimInAlAin')
	end,
	missionFail = function()
		if not IsGroupActive('AlAinConvoy') and IsGroupActive('AlAinInfantryStandbyGroup') then
			trigger.action.outTextForCoalition(2, L10N:Get("PG_MISSION_CELL_CONVOY_FAILED"), 10)
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
			bc:cancelGroupTargetMission('FindHimInAlAin')
			return true
		end
		return false
	end,
	isActive = function()
		if CustomFlags["FindHimInAlAin"] then return false end
		if not ActiveMission["FindHimInAlAin"] then return false end
		if Group.getByName('AlAinInfantryStandbyGroup') then return true end
		ActiveMission["FindHimInAlAin"] = nil
		return false
		end
})
--------------------------------------- End FindHimInAlAin ------------------------------------
----------------------------------------- Terror Cell 2 ---------------------------------------


Group.getByName('TerrorCell2Group'):destroy()
Group.getByName('TerrorCell2GroupManPad'):destroy()
evc:addEvent({
	id='TerrorCell2',
	StrikeMission = true,
	action = function()
	RespawnGroup('TerrorCell2Group')
	if isRedTemplateEnabled("MANPAD") then
		RespawnGroup('TerrorCell2GroupManPad')
	end
		RegisterGroupTarget('TerrorCell2Group',500,L10N:Get("PG_MISSION_TERROR_CELL_TARGET"),'TerrorCell2',true)
	end,
	canExecute = function()
		if CustomFlags["TerrorCell2"] then return false end
		if ActiveMission["TerrorCell2"] then return false end
		if math.random(1,100) < 70 then return false end
		if Group.getByName('TerrorCell2Group') then return false end
		
		if bc:getZoneByName('Delta').side ~= 2 and bc:getZoneByName('Lar').side ~= 2 then return false end
		return true
	end
})
mc:trackMission({
	title = LTGet("PG_MISSION_STRIKE_TERROR_CELL_TITLE"),
	description = LTGet("PG_MISSION_STRIKE_TERROR_CELL_DELTA_DESC"),
	messageStart = LTGet("PG_MISSION_STRIKE_TERROR_CELL_START"),
	messageEnd = LTGet("PG_MISSION_STRIKE_TERROR_CELL_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelGroupTargetMission('TerrorCell2')
	end,
	isActive = function()
	if CustomFlags["TerrorCell2"] then return false end
	if not ActiveMission['TerrorCell2'] then return false end
	if Group.getByName('TerrorCell2Group') then return true end
	ActiveMission["TerrorCell2"] = nil
	return false
	end,
})
---------------------------------------- Strike the general ------------------------------------
Group.getByName('TerrorMan'):destroy()
Group.getByName('Red SAM SA-3 Fixed Event'):destroy()
evc:addEvent({
	id='TerrorMan',
	StrikeMission = true,
	action = function()
		RespawnGroup('TerrorMan')
		RegisterGroupTarget('TerrorMan',750,L10N:Get("PG_MISSION_STRIKE_GENERAL_TARGET"),'TerrorCell4',true)
	end,
	canExecute = function()
		if CustomFlags["TerrorCell4"] then return false end
		if ActiveMission["TerrorCell4"] then return false end
		if bc:getZoneByName('BandarAbbas').side ~= 2 or bc:getZoneByName('Lar').side ~= 2 then return false end
		if Group.getByName('TerrorMan') then return false end
		return true
	end
})

mc:trackMission({
	title = LTGet("PG_MISSION_STRIKE_GENERAL_TITLE"),
	description = LTGet("PG_MISSION_STRIKE_GENERAL_PAREGAAN_DESC"),
	messageStart = LTGet("PG_MISSION_STRIKE_GENERAL_START"),
	messageEnd = LTGet("PG_MISSION_STRIKE_GENERAL_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		if isRedTemplateEnabled("SA-3") then
			RespawnGroup('Red SAM SA-3 Fixed Event')
		end
		bc:cancelGroupTargetMission('TerrorCell4')
	end,
	isActive = function()
		if CustomFlags["TerrorCell4"] then return false end
		if not ActiveMission['TerrorCell4'] then return false end
		if Group.getByName('TerrorMan') then return true end
		ActiveMission["TerrorCell4"] = nil
		return false
	end
})
------------------------------------------- End strike the general ------------------------------------
---------------------------------------- Strike on enemy safehouse ------------------------------------
evc:addEvent({
	id = 'TerrorCell5',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['TerrorCell5'][1] or SCENERY:FindByZoneName('TerrorCell5')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "TerrorCell5"),30)
			return
		end
		RegisterScoreTarget('TerrorCell5',tgt,1000,L10N:Get("PG_MISSION_SAFEHOUSE_TARGET"), true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("PG_MISSION_SAFEHOUSE_MARK"),p,2,false,false)
			MissionMarks['TerrorCell5'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['TerrorCell5'] then return false end
	if CustomFlags["TerrorCell5"] then return false end
	if bc:getZoneByName('Golf').side ~= 2 then return false end
	if bc:getZoneByName('Lar').side ~= 1 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("PG_MISSION_SAFEHOUSE_TITLE"),
	description = LTGet("PG_MISSION_SAFEHOUSE_DESC"),
	messageStart = LTGet("PG_MISSION_SAFEHOUSE_START"),
	messageEnd = LTGet("PG_MISSION_SAFEHOUSE_END"),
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
	if CustomFlags["TerrorCell5"] then return false end
	if ActiveMission['TerrorCell5'] then return true end
	return false
	end
})
--------------------------------------- End Strike on enemy safehouse ------------------------------------
------------------------------------- Khasab Defence warehouse --------------------------------
evc:addEvent({
	id = 'KhasabDefenceWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['KhasabDefenceWarehouse'][1] or SCENERY:FindByZoneName('KhasabDefenceWarehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "KhasabDefenceWarehouse"),30)
			return
		end
		RegisterScoreTarget('KhasabDefenceWarehouse',tgt,500,L10N:Get("PG_MISSION_STRIKE_MISSION_TARGET"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("PG_MISSION_STRIKE_KHASAB_DEFENCE_WAREHOUSE_TITLE"),p,2,false,false)
			MissionMarks['KhasabDefenceWarehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['KhasabDefenceWarehouse'] then return false end
	if CustomFlags["KhasabDefenceWarehouse"] then return false end
	local khasab = bc:getZoneByName('Khasab')
	if khasab.side ~= 1 or (khasab.suspended and not khasab._idleSuspended) then return false end
	local defence = bc:getZoneByName('Khasab-Defence')
	if defence.side ~= 1 or (defence.suspended and not defence._idleSuspended) then return false end
	if bc:getZoneByName('Tunb Island AFB').side ~= 2 and bc:getZoneByName('Qeshm Island').side ~= 2 and bc:getZoneByName('Ras Al Khaimah').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("PG_MISSION_STRIKE_KHASAB_DEFENCE_WAREHOUSE_TITLE"),
	description = LTGet("PG_MISSION_STRIKE_KHASAB_DEFENCE_WAREHOUSE_DESC"),
	messageStart = LTGet("PG_MISSION_STRIKE_KHASAB_DEFENCE_WAREHOUSE_START"),
	messageEnd = LTGet("PG_MISSION_STRIKE_KHASAB_DEFENCE_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('KhasabDefenceWarehouse')
	end,
	isActive = function()
		if CustomFlags["KhasabDefenceWarehouse"] then return false end
		if bc:getZoneByName('Khasab').side ~= 1 or bc:getZoneByName('Khasab-Defence').side ~= 1 then return false end
		if ActiveMission['KhasabDefenceWarehouse'] then return true end
		return false
	end
})
------------------------------------- End Khasab Defence warehouse --------------------------------
------------------------------------- Sharjah Defence warehouse --------------------------------
evc:addEvent({
	id = 'SharjaDefenceWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['SharjaDefenceWarehouse'][1] or SCENERY:FindByZoneName('SharjaDefenceWarehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "SharjaDefenceWarehouse"),30)
			return
		end
		RegisterScoreTarget('SharjaDefenceWarehouse',tgt,500,L10N:Get("PG_MISSION_STRIKE_MISSION_TARGET"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("PG_MISSION_STRIKE_SHARJAH_DEFENCE_WAREHOUSE_TITLE"),p,2,false,false)
			MissionMarks['SharjaDefenceWarehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['SharjaDefenceWarehouse'] then return false end
	if CustomFlags["SharjaDefenceWarehouse"] then return false end
	local sharjah = bc:getZoneByName('Sharjah')
	if sharjah.side ~= 1 or (sharjah.suspended and not sharjah._idleSuspended) then return false end
	local defence = bc:getZoneByName('Sharjah-Defence')
	if defence.side ~= 1 or (defence.suspended and not defence._idleSuspended) then return false end
	if bc:getZoneByName('Abu Musa Island').side ~= 2 and bc:getZoneByName('Ras Al Khaimah').side ~= 2 and bc:getZoneByName('Al Minhad AFB').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("PG_MISSION_STRIKE_SHARJAH_DEFENCE_WAREHOUSE_TITLE"),
	description = LTGet("PG_MISSION_STRIKE_SHARJAH_DEFENCE_WAREHOUSE_DESC"),
	messageStart = LTGet("PG_MISSION_STRIKE_SHARJAH_DEFENCE_WAREHOUSE_START"),
	messageEnd = LTGet("PG_MISSION_STRIKE_SHARJAH_DEFENCE_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('SharjaDefenceWarehouse')
	end,
	isActive = function()
		if CustomFlags["SharjaDefenceWarehouse"] then return false end
		if bc:getZoneByName('Sharjah').side ~= 1 or bc:getZoneByName('Sharjah-Defence').side ~= 1 then return false end
		if ActiveMission['SharjaDefenceWarehouse'] then return true end
		return false
	end
})
------------------------------------- End Sharjah Defence warehouse --------------------------------
------------------------------------- Qeshm Defence warehouse --------------------------------
evc:addEvent({
	id = 'QeshmDefenceWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['QeshmDefenceWarehouse'][1] or SCENERY:FindByZoneName('QeshmDefenceWarehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "QeshmDefenceWarehouse"),30)
			return
		end
		RegisterScoreTarget('QeshmDefenceWarehouse',tgt,500,L10N:Get("PG_MISSION_STRIKE_MISSION_TARGET"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("PG_MISSION_STRIKE_QESHM_DEFENCE_WAREHOUSE_TITLE"),p,2,false,false)
			MissionMarks['QeshmDefenceWarehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['QeshmDefenceWarehouse'] then return false end
	if CustomFlags["QeshmDefenceWarehouse"] then return false end
	local qeshm = bc:getZoneByName('Qeshm Island')
	if qeshm.side ~= 1 or (qeshm.suspended and not qeshm._idleSuspended) then return false end
	local defence = bc:getZoneByName('Qeshm-Island-Defence')
	if defence.side ~= 1 or (defence.suspended and not defence._idleSuspended) then return false end
	if bc:getZoneByName('Moradi').side ~= 2 and bc:getZoneByName('Khasab').side ~= 2 and bc:getZoneByName('Tunb Island AFB').side ~= 2 and bc:getZoneByName('BandarAbbas').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("PG_MISSION_STRIKE_QESHM_DEFENCE_WAREHOUSE_TITLE"),
	description = LTGet("PG_MISSION_STRIKE_QESHM_DEFENCE_WAREHOUSE_DESC"),
	messageStart = LTGet("PG_MISSION_STRIKE_QESHM_DEFENCE_WAREHOUSE_START"),
	messageEnd = LTGet("PG_MISSION_STRIKE_QESHM_DEFENCE_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('QeshmDefenceWarehouse')
	end,
	isActive = function()
		if CustomFlags["QeshmDefenceWarehouse"] then return false end
		if bc:getZoneByName('Qeshm Island').side ~= 1 or bc:getZoneByName('Qeshm-Island-Defence').side ~= 1 then return false end
		if ActiveMission['QeshmDefenceWarehouse'] then return true end
		return false
	end
})
------------------------------------- End Qeshm Defence warehouse --------------------------------
------------------------------------- Lar Defence warehouse --------------------------------
evc:addEvent({
	id = 'LarDefenceWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['LarDefenceWarehouse'][1] or SCENERY:FindByZoneName('LarDefenceWarehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "LarDefenceWarehouse"),30)
			return
		end
		RegisterScoreTarget('LarDefenceWarehouse',tgt,500,L10N:Get("PG_MISSION_STRIKE_MISSION_TARGET"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("PG_MISSION_STRIKE_LAR_DEFENCE_WAREHOUSE_TITLE"),p,2,false,false)
			MissionMarks['LarDefenceWarehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if CustomFlags['StartNormalFalse'] then return false end
	if ActiveMission['LarDefenceWarehouse'] then return false end
	if CustomFlags["LarDefenceWarehouse"] then return false end
	local lar = bc:getZoneByName('Lar')
	if lar.side ~= 1 or (lar.suspended and not lar._idleSuspended) then return false end
	local defence = bc:getZoneByName('Lar-Defence')
	if defence.side ~= 1 or (defence.suspended and not defence._idleSuspended) then return false end
	if bc:getZoneByName('Foxtrot').side ~= 2 and bc:getZoneByName('Sunny').side ~= 2 and bc:getZoneByName('Ramp-Kongo').side ~= 2 and bc:getZoneByName('Golf').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("PG_MISSION_STRIKE_LAR_DEFENCE_WAREHOUSE_TITLE"),
	description = LTGet("PG_MISSION_STRIKE_LAR_DEFENCE_WAREHOUSE_DESC"),
	messageStart = LTGet("PG_MISSION_STRIKE_LAR_DEFENCE_WAREHOUSE_START"),
	messageEnd = LTGet("PG_MISSION_STRIKE_LAR_DEFENCE_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('LarDefenceWarehouse')
	end,
	isActive = function()
		if CustomFlags['StartNormalFalse'] then return false end
		if CustomFlags["LarDefenceWarehouse"] then return false end
		if bc:getZoneByName('Lar').side ~= 1 or bc:getZoneByName('Lar-Defence').side ~= 1 then return false end
		if ActiveMission['LarDefenceWarehouse'] then return true end
		return false
	end
})
------------------------------------- End Lar Defence warehouse --------------------------------
------------------------------------- Al Dhafra Defence warehouse --------------------------------
evc:addEvent({
	id = 'DhafraDefenceWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['DhafraDefenceWarehouse'][1] or SCENERY:FindByZoneName('DhafraDefenceWarehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "DhafraDefenceWarehouse"),30)
			return
		end
		RegisterScoreTarget('DhafraDefenceWarehouse',tgt,500,L10N:Get("PG_MISSION_STRIKE_MISSION_TARGET"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("PG_MISSION_STRIKE_DHAFRA_DEFENCE_WAREHOUSE_TITLE"),p,2,false,false)
			MissionMarks['DhafraDefenceWarehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if CustomFlags['StartNormalFalse'] ~= true then return false end
	if ActiveMission['DhafraDefenceWarehouse'] then return false end
	if CustomFlags["DhafraDefenceWarehouse"] then return false end
	local alDhafra = bc:getZoneByName('Al Dhafra')
	if alDhafra.side ~= 1 or (alDhafra.suspended and not alDhafra._idleSuspended) then return false end
	local defence = bc:getZoneByName('Al Dhafra-Defence')
	if defence.side ~= 1 or (defence.suspended and not defence._idleSuspended) then return false end
	if bc:getZoneByName('Al Minhad AFB').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("PG_MISSION_STRIKE_DHAFRA_DEFENCE_WAREHOUSE_TITLE"),
	description = LTGet("PG_MISSION_STRIKE_DHAFRA_DEFENCE_WAREHOUSE_DESC"),
	messageStart = LTGet("PG_MISSION_STRIKE_DHAFRA_DEFENCE_WAREHOUSE_START"),
	messageEnd = LTGet("PG_MISSION_STRIKE_DHAFRA_DEFENCE_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('DhafraDefenceWarehouse')
	end,
	isActive = function()
		if CustomFlags['StartNormalFalse'] ~= true then return false end
		if CustomFlags["DhafraDefenceWarehouse"] then return false end
		if bc:getZoneByName('Al Dhafra').side ~= 1 or bc:getZoneByName('Al Dhafra-Defence').side ~= 1 then return false end
		if ActiveMission['DhafraDefenceWarehouse'] then return true end
		return false
	end
})
------------------------------------- End Al Dhafra Defence warehouse --------------------------------
---------------------------------------------- Terror Cell 3 ---------------------------------------------
evc:addEvent({
	id = 'TerrorCell3',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['TerrorCell3'][1] or SCENERY:FindByZoneName('TerrorCell3')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "TerrorCell3"),30)
			return
		end
		RegisterScoreTarget('TerrorCell3',tgt,500,L10N:Get("PG_MISSION_STRIKE_MISSION_TARGET"), true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("PG_MISSION_TERROR_CELL_MARK"),p,2,false,false)
			MissionMarks['TerrorCell3'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['TerrorCell3'] then return false end
	if CustomFlags["TerrorCell3"] then return false end
	if bc:getZoneByName('Sharjah').side ~= 2 or bc:getZoneByName('Khasab').side ~= 2 then return false end
	  return true
	end,

})
mc:trackMission({
	title = LTGet("PG_MISSION_STRIKE_TERROR_CELL_TITLE"),
	description = LTGet("PG_MISSION_STRIKE_TERROR_CELL_RAK_DESC"),
	messageStart = LTGet("PG_MISSION_STRIKE_TERROR_CELL_START"),
	messageEnd = LTGet("PG_MISSION_STRIKE_TERROR_CELL_END_REWARD_500"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
	if CustomFlags["TerrorCell3"] then return false end
	if ActiveMission['TerrorCell3'] then return true end
	return false
	end
})
--------------------------------------- End of terror cell 3 ---------------------------------------

evc:addEvent({
	id = 'StrikePort',
	StrikeMission = true,
	action = function()
		local tgts = sceneryList['StrikePort']
		local found = false
		for _,t in ipairs(tgts) do
			if t then
				RegisterScoreTarget('StrikePort',t,1000,L10N:Get("PG_MISSION_STRIKE_PORT_TARGET"),true)
				found = true
				local p = t:GetDCSObject() and t:GetDCSObject():getPoint()
				if p then
					missionMarkId = missionMarkId + 1
					trigger.action.markToCoalition(missionMarkId,L10N:Get("PG_MISSION_STRIKE_PORT_MARK"),p,2,false,false)
					if type(MissionMarks['StrikePort']) ~= "table" then
						MissionMarks['StrikePort'] = MissionMarks['StrikePort'] and { MissionMarks['StrikePort'] } or {}
					end
					MissionMarks['StrikePort'][#MissionMarks['StrikePort'] + 1] = missionMarkId
				end
			end
		end
		if not found then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "StrikePort"),30)
		end

	end,
	canExecute = function()
		if CustomFlags['StartNormalFalse'] then return false end
		if ActiveMission['StrikePort'] then return false end
		if CustomFlags["StrikePort"] then return false end
		local bandarLengeh = bc:getZoneByName('Bandar Lengeh')
		if bandarLengeh.side ~= 1 or (bandarLengeh.suspended and not bandarLengeh._idleSuspended) then return false end
		local abuMusa, tunb, sirri = bc.indexedZones['Abu Musa Island'], bc.indexedZones['Tunb Island AFB'], bc.indexedZones['Sirri Island']
		if abuMusa.side == 2 and abuMusa.suspended and not abuMusa._idleSuspended and tunb.side == 2 and
		   tunb.suspended and not tunb._idleSuspended and sirri.side == 2 and sirri.suspended and not sirri._idleSuspended then return false end
		local khasab, lar = bc.indexedZones['Khasab'], bc.indexedZones['Lar']
		if (khasab.side == 2 and (not khasab.suspended or khasab._idleSuspended))
		or (abuMusa.side == 2 and (not abuMusa.suspended or abuMusa._idleSuspended))
		or (lar.side == 2 and (not lar.suspended or lar._idleSuspended)) then
			return true
		else
			return false
		end
		return false
	end,
})

mc:trackMission({
	title = LTGet("PG_MISSION_STRIKE_PORT_TITLE"),
	description = LTGet("PG_MISSION_STRIKE_PORT_DESC"),
	messageStart = LTGet("PG_MISSION_STRIKE_PORT_START"),
	messageEnd = LTGet("PG_MISSION_STRIKE_PORT_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		bc:cancelScoreTargetMission('StrikePort')
	end,
	missionFail = function()
		if bc:getZoneByName('Abu Musa Island').side ~= 1 and bc:getZoneByName('Tunb Island AFB').side ~= 1 and
		   bc:getZoneByName('Sirri Island').side ~= 1 and not CustomFlags["StrikePort"] then
			trigger.action.outTextForCoalition(2, L10N:Get("PG_MISSION_PORT_ABORTED"), 10)
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
			bc:cancelScoreTargetMission('StrikePort')
			return true
		end
		return false
	end,
	isActive = function()
	if CustomFlags["StrikePort"] then return false end
	if bc:getZoneByName('Bandar Lengeh').side ~= 1 then return false end
	if ActiveMission['StrikePort'] then return true end
	  return false
	end
})


---------------------------------------- Strike the Generals hideout ------------------------------------

evc:addEvent({
	id = 'GeneralsHouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['GeneralsHouse'][1] or SCENERY:FindByZoneName('GeneralsHouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "GeneralsHouse"),30)
			return
		end
		RegisterScoreTarget('GeneralsHouse',tgt,1000,L10N:Get("PG_MISSION_STRIKE_GENERAL_TARGET"),true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("PG_MISSION_STRIKE_GENERAL_MARK"),p,2,false,false)
			MissionMarks['GeneralsHouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['GeneralsHouse'] then return false end
	--if bc:getZoneByName('Lavan Island').side ~= 1 or bc:getZoneByName('Lavan Island').suspended then return false end
	if bc:getZoneByName('Sirri Island').side ~= 2 or bc:getZoneByName('Lavan Island').side ~= 1 then return false end
	if CustomFlags["GeneralsHouse"] then return false end
	return true
	end,
})
mc:trackMission({
	title = LTGet("PG_MISSION_STRIKE_GENERAL_TITLE"),
	description = LTGet("PG_MISSION_GENERALS_HIDEOUT_DESC"),
	messageStart = LTGet("PG_MISSION_GENERALS_HIDEOUT_START"),
	messageEnd = LTGet("PG_MISSION_GENERALS_HIDEOUT_END"),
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
	missionFail = function()
		local lavan = bc:getZoneByName('Lavan Island')
		if lavan.side ~= 1 or lavan.suspended and not lavan._idleSuspended and not CustomFlags["GeneralsHouse"] then
			trigger.action.outTextForCoalition(2, L10N:Get("PG_MISSION_GENERAL_FLED"), 10)
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
			bc:cancelScoreTargetMission('GeneralsHouse')
			CustomFlags["GeneralsHouse"] = true
			return true
		end
		return false
	end,
	isActive = function()
	if CustomFlags["GeneralsHouse"] then return false end
	if ActiveMission['GeneralsHouse'] then return true end
	  return false
	end
})

Group.getByName('OnTheRun'):destroy()
local OnTheRunHandler=nil
evc:addEvent({
    id = 'KilltheRunner',
	StrikeMission = true,
    action = function()
	RespawnGroup('OnTheRun')
		RegisterGroupTarget('OnTheRun',1500,L10N:Get("PG_MISSION_ON_THE_RUN_TARGET"),'OnTheRun',true)
    end,
    canExecute = function()
		if CustomFlags['OnTheRun'] then return false end
		if ActiveMission['OnTheRun'] then return false end
		if bc:getZoneByName('Echo').side ~= 2 or bc:getZoneByName('Bandar Lengeh').side ~= 2 or bc:getZoneByName('Foxtrot').side ~= 2 then return false end
        if bc:getZoneByName('Golf').side ~= 1 or bc:getZoneByName('Lar').side ~= 1 then return false end
        if Group.getByName('OnTheRun') then return false end
        return true
    end
})

mc:trackMission({
	title = LTGet("PG_MISSION_ON_THE_RUN_TITLE"),
	description = LTGet("PG_MISSION_ON_THE_RUN_DESC"),
	messageStart = LTGet("PG_MISSION_ON_THE_RUN_START"),
	messageEnd = LTGet("PG_MISSION_ON_THE_RUN_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('OnTheRun')
	end,
	isActive = function()
		if CustomFlags['OnTheRun'] then return false end
		if bc:getZoneByName('Lar').side ~= 1 then ActiveMission["OnTheRun"] = nil return false end
		if not ActiveMission['OnTheRun'] then return false end
		if Group.getByName('OnTheRun') then return true end
		ActiveMission["OnTheRun"] = nil
		return false
	end,
})

---------------------------------------------------------------------
--                     		ESCORT MISSION                         --

end

function generateEscortMission(zoneName, groupName, groupID, group, mission)
    if GlobalSettings.pvpEnabled == true then return false end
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
        MainTitle = LTGet("MISSION_ESCORT_TITLE"),
        title = LTGet("MISSION_ESCORT_TITLE"),
		titleBefore = function(self)
			self.notified = true
			trigger.action.outSoundForGroup(groupID, "ding.ogg")
			trigger.action.outTextForGroup(groupID, L10N:FormatForGroup(groupID, "MISSION_ESCORT_SPECIAL_AVAILABLE", mission.zone, mission.TargetZone), 30)
		 end,
        description = LTFormat("MISSION_ESCORT_DESCRIPTION", mission.TargetZone),
        isEscortMission = true,
        accept = false,
        missionGroup = mission.missionGroup,
        zoneName = zoneName,
        messageStart = LTFormat("MISSION_ESCORT_START", mission.TargetZone),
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
--                      RUN WAY STRIKE MISSION                     --

-- National Runway descriptors.
if GlobalSettings.pvpEnabled == true then
function RegisterDirectorRunwayMission(slotIndex, ownerSide)
	if GlobalSettings.pvpEnabled then
		assert(ownerSide == coalition.side.RED or ownerSide == coalition.side.BLUE, "Runway mission requires a RED or BLUE owner")
		local state = bc.objectivesBySide[ownerSide].runwayMissions
		local opponentSide = ownerSide == coalition.side.RED and coalition.side.BLUE or coalition.side.RED
		local mission
		mission = {
			side = ownerSide,
			missionType = "RUNWAYSTRIKE",
			objectiveState = state,
			objectiveSlotIndex = slotIndex,
			title = function(T, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if activationIdentity == nil then
					if mission.isRunning then activationIdentity = mission.objectiveActivation
					else activationIdentity = slot and slot.activation end
				end
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or not slot
				or (knownSlot ~= nil and knownSlot ~= slot) or activationIdentity == nil
				or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE"
				or slot.targetZone == nil then return nil end
				local target = activationIdentity.targetZone
				local title = LT(T):Get("MISSION_BOMB_RUNWAY_TITLE")
				local text = target and title .. ': ' .. target or title
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or state.slots[slotIndex] ~= slot
				or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE" then return nil end
				return text
			end,
			description = function(T, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if activationIdentity == nil then
					if mission.isRunning then activationIdentity = mission.objectiveActivation
					else activationIdentity = slot and slot.activation end
				end
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or not slot
				or (knownSlot ~= nil and knownSlot ~= slot) or activationIdentity == nil
				or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE"
				or slot.targetZone == nil then return nil end
				local target = activationIdentity.targetZone
				local wp = WaypointList[target] or ""
				local text
				if #slot.runwayNames > 1 then text = LT(T):Format("MISSION_BOMB_RUNWAY_DESC_ALL", target, wp)
				else text = LT(T):Format("MISSION_BOMB_RUNWAY_DESC_ONE", target, wp) end
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or state.slots[slotIndex] ~= slot
				or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE" then return nil end
				return text
			end,
			messageStart = function(T, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if activationIdentity == nil then
					if mission.isRunning then activationIdentity = mission.objectiveActivation
					else activationIdentity = slot and slot.activation end
				end
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or not slot
				or (knownSlot ~= nil and knownSlot ~= slot) or activationIdentity == nil
				or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE"
				or slot.targetZone == nil then return nil end
				local target = activationIdentity.targetZone
				local wp = WaypointList[target] or ""
				local text
				if #slot.runwayNames > 1 then text = LT(T):Format("MISSION_BOMB_RUNWAY_START_ALL", target, wp)
				else text = LT(T):Format("MISSION_BOMB_RUNWAY_START_ONE", target, wp) end
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or state.slots[slotIndex] ~= slot
				or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE" then return nil end
				return text
			end,
			messageEnd = function(T, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if activationIdentity == nil then
					if mission.isRunning then activationIdentity = mission.objectiveActivation
					else activationIdentity = slot and slot.activation end
				end
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or not slot
				or (knownSlot ~= nil and knownSlot ~= slot) or activationIdentity == nil
				or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE"
				or slot.targetZone == nil then return nil end
				local target = activationIdentity.targetZone
				local text
				if slot.completed then
					local cred = slot.need > 1 and 200 or 100
					if slot.bomberName and slot.partnerName then text = LT(T):Format("SYRIA_BOMB_RUNWAY_END_JOINT", target, slot.bomberName, slot.partnerName, cred)
					elseif slot.bomberName then text = LT(T):Format("SYRIA_BOMB_RUNWAY_END_SOLO", target, slot.bomberName, cred)
					else text = LT(T):Format("SYRIA_BOMB_RUNWAY_END_COMPLETED", target) end
				else text = LT(T):Format("SYRIA_BOMB_RUNWAY_END_CANCELED_ZONE", target) end
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or state.slots[slotIndex] ~= slot
				or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE" then return nil end
				return text
			end,
			startAction = function(_, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or not slot
				or knownSlot ~= slot or activationIdentity == nil
				or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE"
				or slot.targetZone == nil then return false end
				local target = activationIdentity.targetZone
				slot.started = true
				bc:addMissionTag(target, "Bomb runway", ownerSide, activationIdentity)
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or state.slots[slotIndex] ~= slot
				or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE" then return false end
				bc:refreshZoneLabel(target, ownerSide)
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or state.slots[slotIndex] ~= slot
				or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE" then return false end
				if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
					trigger.action.outSoundForCoalition(ownerSide, "ding.ogg")
				end
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or state.slots[slotIndex] ~= slot
				or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE" then return false end
				return true
			end,
			endAction = function(_, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or not slot
				or knownSlot ~= slot or activationIdentity == nil
				or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE"
				or slot.targetZone == nil then return false end
				local target = activationIdentity.targetZone
				trigger.action.outSoundForCoalition(ownerSide, 'cancel.ogg')
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or state.slots[slotIndex] ~= slot
				or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE" then return false end
				local now = timer.getTime()
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or state.slots[slotIndex] ~= slot
				or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE" then return false end
				state.cooldownByTarget[target] = now + 3000
				bc:removeMissionTag(target, "Bomb runway", ownerSide, activationIdentity)
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or state.slots[slotIndex] ~= slot
				or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE" then return false end
				bc:refreshZoneLabel(target, ownerSide)
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or state.slots[slotIndex] ~= slot
				or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE" then return false end
				return bc:resetRunwayMissionSlot(slotIndex, ownerSide, activationIdentity)
			end,
			isActive = function(_, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if activationIdentity == nil then activationIdentity = slot and slot.activation end
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or not slot
				or (knownSlot ~= nil and knownSlot ~= slot) or activationIdentity == nil
				or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE"
				or slot.targetZone == nil then return false end
				local target = activationIdentity.targetZone
				if slot.completed and not slot.started then return true end
				if not slot.active then return false end
				local targetZone = bc:getZoneByName(target)
				if bc.objectivesBySide[ownerSide].runwayMissions ~= state or state.slots[slotIndex] ~= slot
				or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
				or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "RUNWAYSTRIKE" then return false end
				if not slot.started and (not targetZone or targetZone.side ~= opponentSide or not targetZone.active or targetZone.suspended) then
					bc:resetRunwayMissionSlot(slotIndex, ownerSide, activationIdentity)
					return false
				end
				return targetZone and targetZone.side == opponentSide
			end,
		}
		mc:trackMission(mission)
		return
	end
	mc:trackMission({
		title = function(T)
			local slot = bc.runwayMissions.slots[slotIndex]
			local title = LT(T):Get("MISSION_BOMB_RUNWAY_TITLE")
			return slot.targetZone and title .. ': ' .. slot.targetZone or title
		end,
		description = function(T)
			local Tr = LT(T)
			local slot = bc.runwayMissions.slots[slotIndex]
			local wp = WaypointList[slot.targetZone] or ""
			if #slot.runwayNames > 1 then
				return Tr:Format("MISSION_BOMB_RUNWAY_DESC_ALL", slot.targetZone, wp)
			else
				return Tr:Format("MISSION_BOMB_RUNWAY_DESC_ONE", slot.targetZone, wp)
			end
		end,
		messageStart = function(T)
			local Tr = LT(T)
			local slot = bc.runwayMissions.slots[slotIndex]
			local wp = WaypointList[slot.targetZone] or ""
			if #slot.runwayNames > 1 then
				return Tr:Format("MISSION_BOMB_RUNWAY_START_ALL", slot.targetZone, wp)
			else
				return Tr:Format("MISSION_BOMB_RUNWAY_START_ONE", slot.targetZone, wp)
			end
		end,
		messageEnd = function(T)
			local Tr = LT(T)
			local slot = bc.runwayMissions.slots[slotIndex]
			trigger.action.outSoundForCoalition(2, 'cancel.ogg')
			if slot.targetZone then
				if slot.completed then
					local cred = slot.need > 1 and 200 or 100
					if slot.bomberName and slot.partnerName then
						return Tr:Format("SYRIA_BOMB_RUNWAY_END_JOINT", slot.targetZone, slot.bomberName, slot.partnerName, cred)
					elseif slot.bomberName then
						return Tr:Format("SYRIA_BOMB_RUNWAY_END_SOLO", slot.targetZone, slot.bomberName, cred)
					else
						return Tr:Format("SYRIA_BOMB_RUNWAY_END_COMPLETED", slot.targetZone)
					end
				else
					return Tr:Format("SYRIA_BOMB_RUNWAY_END_CANCELED_ZONE", slot.targetZone)
				end
			else
				return Tr:Get("SYRIA_BOMB_RUNWAY_CANCELED")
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

if GlobalSettings.pvpEnabled == true then
	for ownerSide = coalition.side.RED, coalition.side.BLUE do
		for slotIndex = 1, bc.runwayMissionMaxSlots do RegisterDirectorRunwayMission(slotIndex, ownerSide) end
	end
else
for slotIndex = 1, bc.runwayMissionMaxSlots do
	RegisterDirectorRunwayMission(slotIndex)
end
---------------------------------------------------------------------
end

else
function RegisterDirectorRunwayMission(slotIndex)
	mc:trackMission({
		title = function(T)
			local slot = bc.runwayMissions.slots[slotIndex]
			local title = LT(T):Get("MISSION_BOMB_RUNWAY_TITLE")
			return slot.targetZone and title .. ': ' .. slot.targetZone or title
		end,
		description = function(T)
			T = LT(T)
			local slot = bc.runwayMissions.slots[slotIndex]
			local wp = WaypointList[slot.targetZone] or ""
			if #slot.runwayNames > 1 then
				return T:Format("MISSION_BOMB_RUNWAY_DESC_ALL", slot.targetZone, wp)
			else
				return T:Format("MISSION_BOMB_RUNWAY_DESC_ONE", slot.targetZone, wp)
			end
		end,
		messageStart = function(T)
			T = LT(T)
			local slot = bc.runwayMissions.slots[slotIndex]
			local wp = WaypointList[slot.targetZone] or ""
			if #slot.runwayNames > 1 then
				return T:Format("MISSION_BOMB_RUNWAY_START_ALL", slot.targetZone, wp)
			else
				return T:Format("MISSION_BOMB_RUNWAY_START_ONE", slot.targetZone, wp)
			end
		end,
		messageEnd = function(T)
			T = LT(T)
			local slot = bc.runwayMissions.slots[slotIndex]
			trigger.action.outSoundForCoalition(2, 'cancel.ogg')
			if slot.targetZone then
				if slot.completed then
					local cred = slot.need > 1 and 200 or 100
					if slot.bomberName and slot.partnerName then
						return T:Format("SYRIA_BOMB_RUNWAY_END_JOINT", slot.targetZone, slot.bomberName, slot.partnerName, cred)
					elseif slot.bomberName then
						return T:Format("SYRIA_BOMB_RUNWAY_END_SOLO", slot.targetZone, slot.bomberName, cred)
					else
						return T:Format("SYRIA_BOMB_RUNWAY_END_COMPLETED", slot.targetZone)
					end
				else
					return T:Format("SYRIA_BOMB_RUNWAY_END_CANCELED_ZONE", slot.targetZone)
				end
			else
				return T:Get("SYRIA_BOMB_RUNWAY_CANCELED")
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

end
-- End national runway descriptors.
--                      END OF RUN WAY STRIKE MISSION              --

if GlobalSettings.pvpEnabled ~= true then
mc:trackMission({
	title = LTGet("SYRIA_MISSION_ARTY_TITLE"),
	description = LTFormat("SYRIA_MISSION_ARTY_DESC", "Delta", "Echo"),
	messageStart = LTGet("SYRIA_MISSION_ARTY_START"),
	messageEnd = LTGet("SYRIA_MISSION_ARTY_END"),
    startAction = function()
		RegisterGroupTarget('Echo-attack-delta-art',100,L10N:Get("SYRIA_MISSION_ARTY_TITLE"),'Echo-attack-delta-art')
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('Echo-attack-delta-art', 2)
    end,
	isActive = function()
		if not ActiveMission['Echo-attack-delta-art'] then return false end
		local gr = Group.getByName('Echo-attack-delta-art')
		if gr then return true end
		ActiveMission['Echo-attack-delta-art'] = nil
		return false
	end
})
mc:trackMission({
	title = LTGet("SYRIA_MISSION_ARTY_TITLE"),
	description = LTGet("PG_MISSION_ARTY_FOXTROT_DESC"),
	messageStart = LTGet("SYRIA_MISSION_ARTY_START"),
	messageEnd = LTGet("SYRIA_MISSION_ARTY_END"),
    startAction = function()
		RegisterGroupTarget('foxtrot-artillery-fire-at-golf',100,L10N:Get("SYRIA_MISSION_ARTY_TITLE"),'foxtrot-artillery-fire-at-golf')
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('foxtrot-artillery-fire-at-golf', 2)
    end,
	isActive = function()
		if not ActiveMission['foxtrot-artillery-fire-at-golf'] then return false end
		local gr = Group.getByName('foxtrot-artillery-fire-at-golf')
		if gr then return true end
		ActiveMission['foxtrot-artillery-fire-at-golf'] = nil
		return false
	end
})

mc:trackMission({
	title = LTGet("PG_MISSION_DEFEND_BANDAR_ABBAS_TITLE"),
	idleAttackEvent = bandarAttackEvent,
	description = LTGet("PG_MISSION_DEFEND_BANDAR_ABBAS_DESC"),
	messageStart = LTGet("PG_MISSION_DEFEND_BANDAR_ABBAS_START"),
	messageEnd = LTGet("PG_MISSION_DEFEND_BANDAR_ABBAS_END"),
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
		checkEventTakeoffs(bandarAttackEvent.pendingTakeoffs)
		for i,v in pairs(bandarforce) do
			for _,v2 in ipairs(v) do
				if Group.getByName(v2) then return true end
			end
		end
		
		return false
	end
})

end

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








-- National Supply descriptors.
if GlobalSettings.pvpEnabled == true then
	local function RegisterSupplyMission(slotIndex, ownerSide)
		assert(ownerSide == coalition.side.RED or ownerSide == coalition.side.BLUE, "Supply mission requires actual owner side")
		local state = bc.objectivesBySide[ownerSide].supplyMissions
		local mission
		mission = {
			side = ownerSide,
			missionType = "SUPPLY",
			objectiveState = state,
			objectiveSlotIndex = slotIndex,
			title = function(T, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if activationIdentity == nil then
					if mission.isRunning then activationIdentity = mission.objectiveActivation
					else activationIdentity = slot and slot.activation end
				end
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or not slot or (knownSlot ~= nil and knownSlot ~= slot)
					or activationIdentity == nil or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" or not slot.targetZone then return nil end
				local target = activationIdentity.targetZone
				local wp = WaypointList[target] or ""
				local text = LT(T):Format("SYRIA_DYNAMIC_RESUPPLY_TITLE", target, wp)
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" then return nil end
				return text
			end,
			description = function(T, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if activationIdentity == nil then
					if mission.isRunning then activationIdentity = mission.objectiveActivation
					else activationIdentity = slot and slot.activation end
				end
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or not slot or (knownSlot ~= nil and knownSlot ~= slot)
					or activationIdentity == nil or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" or not slot.targetZone then return nil end
				local target = activationIdentity.targetZone
				local text = LT(T):Format("SYRIA_DYNAMIC_RESUPPLY_DESC", target)
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" then return nil end
				return text
			end,
			messageStart = nil,
			messageEnd = function(T, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or not slot or knownSlot ~= slot
					or activationIdentity == nil or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" or not slot.targetZone then return nil end
				local target = activationIdentity.targetZone
				local text = LT(T):Format("SYRIA_DYNAMIC_RESUPPLY_END", target)
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" then return nil end
				return text
			end,
			startAction = function(_, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or not slot or knownSlot ~= slot
					or activationIdentity == nil or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" or not slot.targetZone then return false end
				local target = activationIdentity.targetZone
				local secondSlot = slotIndex == 1 and state.slots[2] or nil
				local secondActivation = secondSlot and secondSlot.activation
				local combined = slotIndex == 1 and state.combinedStart1 == activationIdentity
					and secondActivation ~= nil and state.combinedStart2 == secondActivation
					and secondActivation.ownerSide == ownerSide and secondActivation.role == "SUPPLY"
					and secondSlot.targetZone ~= nil and secondSlot.targetZone == secondActivation.targetZone
				local secondTarget = combined and secondActivation.targetZone or nil
				local combinedStart1, combinedStart2 = state.combinedStart1, state.combinedStart2
				local suppressed = slotIndex == 2 and state.suppressStart2 == activationIdentity
				local text
				if not suppressed then
					local wp = WaypointList[target] or ""
					if combined then
						local wp2 = WaypointList[secondTarget] or ""
						text = L10N:Format("SYRIA_DYNAMIC_RESUPPLY_START_TWO", target, wp, secondTarget, wp2)
					else
						text = L10N:Format("SYRIA_DYNAMIC_RESUPPLY_START_ONE", target, wp)
					end
				end
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" then return false end
				if combined and (state.slots[2] ~= secondSlot or secondSlot.activation ~= secondActivation
					or secondSlot.targetZone ~= secondTarget or secondActivation.targetZone ~= secondTarget
					or secondActivation.ownerSide ~= ownerSide or secondActivation.role ~= "SUPPLY"
					or state.combinedStart1 ~= activationIdentity or state.combinedStart2 ~= secondActivation) then return false end
				local targetzn = bc:getZoneByName(target)
				local demandCache = {}
				if not targetzn or not bc:_playerSupplyTargetNeedsSupply(targetzn, demandCache, ownerSide) then return false end
				if combined then
					local secondZone = bc:getZoneByName(secondTarget)
					if not secondZone or not bc:_playerSupplyTargetNeedsSupply(secondZone, demandCache, ownerSide) then return false end
				end
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" then return false end
				if combined and (state.slots[2] ~= secondSlot or secondSlot.activation ~= secondActivation
					or secondSlot.targetZone ~= secondTarget or secondActivation.targetZone ~= secondTarget
					or secondActivation.ownerSide ~= ownerSide or secondActivation.role ~= "SUPPLY"
					or state.combinedStart1 ~= activationIdentity or state.combinedStart2 ~= secondActivation) then return false end
				bc:addMissionTag(target, "Resupply", ownerSide, activationIdentity)
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" then return false end
				bc:refreshZoneLabel(target, ownerSide, targetzn)
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" then return false end
				if combined and (state.slots[2] ~= secondSlot or secondSlot.activation ~= secondActivation
					or secondSlot.targetZone ~= secondTarget or secondActivation.targetZone ~= secondTarget
					or secondActivation.ownerSide ~= ownerSide or secondActivation.role ~= "SUPPLY"
					or state.combinedStart1 ~= activationIdentity or state.combinedStart2 ~= secondActivation) then return false end
				if text then trigger.action.outTextForCoalition(ownerSide, text, 30) end
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" then return false end
				if combined then
					if state.slots[2] ~= secondSlot or secondSlot.activation ~= secondActivation
						or secondSlot.targetZone ~= secondTarget or secondActivation.targetZone ~= secondTarget
						or secondActivation.ownerSide ~= ownerSide or secondActivation.role ~= "SUPPLY"
						or state.combinedStart1 ~= activationIdentity or state.combinedStart2 ~= secondActivation then return false end
					state.suppressStart2 = secondActivation
					state.combinedStart1 = nil
					state.combinedStart2 = nil
				elseif slotIndex == 2 then
					if combinedStart2 == activationIdentity and state.combinedStart1 == combinedStart1 and state.combinedStart2 == combinedStart2 then
						state.combinedStart1 = nil
						state.combinedStart2 = nil
					end
					if suppressed and state.suppressStart2 == activationIdentity then state.suppressStart2 = nil end
				end
				if not suppressed and not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
					if bc.objectivesBySide[ownerSide].supplyMissions ~= state or state.slots[slotIndex] ~= slot
						or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
						or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" then return false end
					trigger.action.outSoundForCoalition(ownerSide, "ding.ogg")
				end
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" then return false end
				return true
			end,
			endAction = function(_, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or not slot or knownSlot ~= slot
					or activationIdentity == nil or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" or not slot.targetZone then return false end
				local target = activationIdentity.targetZone
				bc:removeMissionTag(target, "Resupply", ownerSide, activationIdentity)
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" then return false end
				local targetzn = bc:getZoneByName(target)
				bc:refreshZoneLabel(target, ownerSide, targetzn or false)
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" then return false end
				if state.combinedStart1 == activationIdentity then state.combinedStart1 = nil end
				if state.combinedStart2 == activationIdentity then state.combinedStart2 = nil end
				if state.suppressStart2 == activationIdentity then state.suppressStart2 = nil end
				slot.targetZone = nil
				slot.activation = nil
				if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
					if bc.objectivesBySide[ownerSide].supplyMissions ~= state or state.slots[slotIndex] ~= slot
						or slot.activation ~= nil or slot.targetZone ~= nil then return false end
					trigger.action.outSoundForCoalition(ownerSide, "cancel.ogg")
				end
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= nil or slot.targetZone ~= nil then return false end
				return true
			end,
			isActive = function(_, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if activationIdentity == nil then activationIdentity = slot and slot.activation end
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or not slot or (knownSlot ~= nil and knownSlot ~= slot)
					or activationIdentity == nil or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" or not slot.targetZone then return false end
				local target = activationIdentity.targetZone
				local combinedStart1, combinedStart2 = state.combinedStart1, state.combinedStart2
				local targetzn = bc:getZoneByName(target)
				if bc.objectivesBySide[ownerSide].supplyMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "SUPPLY" then return false end
				local active = targetzn and bc:_playerSupplyTargetNeedsSupply(targetzn, {}, ownerSide) or false
				if not active and not mission.isRunning then
					if ((slotIndex == 1 and combinedStart1 == activationIdentity)
						or (slotIndex == 2 and combinedStart2 == activationIdentity))
						and state.combinedStart1 == combinedStart1 and state.combinedStart2 == combinedStart2 then
						state.combinedStart1 = nil
						state.combinedStart2 = nil
					end
					if slotIndex == 2 and state.suppressStart2 == activationIdentity then state.suppressStart2 = nil end
					slot.targetZone = nil
					slot.activation = nil
				end
				return active
			end
		}
		mc:trackMission(mission)
	end
	for _, ownerSide in ipairs({coalition.side.RED, coalition.side.BLUE}) do
		for slotIndex = 1, 2 do RegisterSupplyMission(slotIndex, ownerSide) end
	end
else
mc:trackMission({
	title = function(T)
		T = LT(T)
		local wp = WaypointList[resupplyTarget1] or ""
		return T:Format("SYRIA_DYNAMIC_RESUPPLY_TITLE", resupplyTarget1, wp)
	end,
	description = function(T)
		return LT(T):Format("SYRIA_DYNAMIC_RESUPPLY_DESC", resupplyTarget1)
	end,
	messageStart = nil,
	messageEnd = function(T)
		return LT(T):Format("SYRIA_DYNAMIC_RESUPPLY_END", resupplyTarget1)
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
		T = LT(T)
		local wp = WaypointList[resupplyTarget2] or ""
		return T:Format("SYRIA_DYNAMIC_RESUPPLY_TITLE", resupplyTarget2, wp)
	end,
	description = function(T)
		return LT(T):Format("SYRIA_DYNAMIC_RESUPPLY_DESC", resupplyTarget2)
	end,
	messageStart = nil,
	messageEnd = function(T)
		return LT(T):Format("SYRIA_DYNAMIC_RESUPPLY_END", resupplyTarget2)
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


end
-- End national supply descriptors.
-- National Attack descriptors.
if GlobalSettings.pvpEnabled then
	local function RegisterDirectorAttackMission(slotIndex, ownerSide)
		assert(ownerSide == coalition.side.RED or ownerSide == coalition.side.BLUE, "Attack mission requires actual owner side")
		local state = bc.objectivesBySide[ownerSide].attackMissions
		local opponentSide = ownerSide == coalition.side.RED and coalition.side.BLUE or coalition.side.RED
		local mission
		mission = {
			side = ownerSide,
			missionType = "ATTACK",
			objectiveState = state,
			objectiveSlotIndex = slotIndex,
			title = function(T, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if activationIdentity == nil then
					if mission.isRunning then activationIdentity = mission.objectiveActivation
					else activationIdentity = slot and slot.activation end
				end
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or not slot or (knownSlot ~= nil and knownSlot ~= slot)
					or activationIdentity == nil or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" or not slot.targetZone then return nil end
				local target = activationIdentity.targetZone
				local wp = WaypointList[target] or ""
				local text = LT(T):Format("SYRIA_DYNAMIC_ATTACK_TITLE", target, wp)
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" then return nil end
				return text
			end,
			description = function(T, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if activationIdentity == nil then
					if mission.isRunning then activationIdentity = mission.objectiveActivation
					else activationIdentity = slot and slot.activation end
				end
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or not slot or (knownSlot ~= nil and knownSlot ~= slot)
					or activationIdentity == nil or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" or not slot.targetZone then return nil end
				local target = activationIdentity.targetZone
				local text = LT(T):Format("SYRIA_DYNAMIC_ATTACK_DESC", target)
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" then return nil end
				return text
			end,
			messageStart = nil,
			messageEnd = function(T, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or not slot or knownSlot ~= slot
					or activationIdentity == nil or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" or not slot.targetZone then return nil end
				local target = activationIdentity.targetZone
				local text = LT(T):Format("SYRIA_DYNAMIC_ATTACK_END", target)
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" then return nil end
				return text
			end,
			startAction = function(_, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or not slot or knownSlot ~= slot
					or activationIdentity == nil or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" or not slot.targetZone then return false end
				local target = activationIdentity.targetZone
				local secondSlot = slotIndex == 1 and state.slots[2] or nil
				local secondActivation = secondSlot and secondSlot.activation
				local combined = slotIndex == 1 and state.combinedStart1 == activationIdentity
					and secondActivation ~= nil and state.combinedStart2 == secondActivation
					and secondActivation.ownerSide == ownerSide and secondActivation.role == "ATTACK"
					and secondSlot.targetZone ~= nil and secondSlot.targetZone == secondActivation.targetZone
				local secondTarget = combined and secondActivation.targetZone or nil
				local combinedStart1, combinedStart2 = state.combinedStart1, state.combinedStart2
				local suppressed = slotIndex == 2 and state.suppressStart2 == activationIdentity
				local text
				if not suppressed then
					local wp = WaypointList[target] or ""
					if combined then
						local wp2 = WaypointList[secondTarget] or ""
						text = L10N:Format("SYRIA_DYNAMIC_ATTACK_START_TWO", target, wp, secondTarget, wp2)
					else
						text = L10N:Format("SYRIA_DYNAMIC_ATTACK_START_ONE", target, wp)
					end
				end
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" then return false end
				if combined and (state.slots[2] ~= secondSlot or secondSlot.activation ~= secondActivation
					or secondSlot.targetZone ~= secondTarget or secondActivation.targetZone ~= secondTarget
					or secondActivation.ownerSide ~= ownerSide or secondActivation.role ~= "ATTACK"
					or state.combinedStart1 ~= activationIdentity or state.combinedStart2 ~= secondActivation) then return false end
				bc:addMissionTag(target, "Attack", ownerSide, activationIdentity)
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" then return false end
				bc:refreshZoneLabel(target, ownerSide)
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" then return false end
				if combined and (state.slots[2] ~= secondSlot or secondSlot.activation ~= secondActivation
					or secondSlot.targetZone ~= secondTarget or secondActivation.targetZone ~= secondTarget
					or secondActivation.ownerSide ~= ownerSide or secondActivation.role ~= "ATTACK"
					or state.combinedStart1 ~= activationIdentity or state.combinedStart2 ~= secondActivation) then return false end
				if text then trigger.action.outTextForCoalition(ownerSide, text, 30) end
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" then return false end
				if combined then
					if state.slots[2] ~= secondSlot or secondSlot.activation ~= secondActivation
						or secondSlot.targetZone ~= secondTarget or secondActivation.targetZone ~= secondTarget
						or secondActivation.ownerSide ~= ownerSide or secondActivation.role ~= "ATTACK"
						or state.combinedStart1 ~= activationIdentity or state.combinedStart2 ~= secondActivation then return false end
					state.suppressStart2 = secondActivation
					state.combinedStart1 = nil
					state.combinedStart2 = nil
				elseif slotIndex == 2 then
					if combinedStart2 == activationIdentity and state.combinedStart1 == combinedStart1 and state.combinedStart2 == combinedStart2 then
						state.combinedStart1 = nil
						state.combinedStart2 = nil
					end
					if suppressed and state.suppressStart2 == activationIdentity then state.suppressStart2 = nil end
				end
				if not suppressed and not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
					if bc.objectivesBySide[ownerSide].attackMissions ~= state or state.slots[slotIndex] ~= slot
						or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
						or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" then return false end
					trigger.action.outSoundForCoalition(ownerSide, "cas.ogg")
				end
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" then return false end
				return true
			end,
			endAction = function(_, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or not slot or knownSlot ~= slot
					or activationIdentity == nil or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" or not slot.targetZone then return false end
				local target = activationIdentity.targetZone
				bc:removeMissionTag(target, "Attack", ownerSide, activationIdentity)
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" then return false end
				bc:refreshZoneLabel(target, ownerSide)
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" then return false end
				slot.targetZone = nil
				slot.activation = nil
				if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
					if bc.objectivesBySide[ownerSide].attackMissions ~= state or state.slots[slotIndex] ~= slot
						or slot.activation ~= nil or slot.targetZone ~= nil then return false end
					trigger.action.outSoundForCoalition(ownerSide, "cancel.ogg")
				end
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= nil or slot.targetZone ~= nil then return false end
				return true
			end,
			isActive = function(_, activationIdentity, knownSlot)
				local slot = state.slots[slotIndex]
				if activationIdentity == nil then activationIdentity = slot and slot.activation end
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or not slot or (knownSlot ~= nil and knownSlot ~= slot)
					or activationIdentity == nil or slot.activation ~= activationIdentity or slot.targetZone ~= activationIdentity.targetZone
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" or not slot.targetZone then return false end
				local target = activationIdentity.targetZone
				local combinedStart1, combinedStart2 = state.combinedStart1, state.combinedStart2
				local targetzn = bc:getZoneByName(target)
				if bc.objectivesBySide[ownerSide].attackMissions ~= state or state.slots[slotIndex] ~= slot
					or slot.activation ~= activationIdentity or slot.targetZone ~= target or activationIdentity.targetZone ~= target
					or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "ATTACK" then return false end
				local active = targetzn and targetzn.zone and targetzn.side == opponentSide and not targetzn.suspended or false
				if not active and not mission.isRunning then
					if ((slotIndex == 1 and combinedStart1 == activationIdentity)
						or (slotIndex == 2 and combinedStart2 == activationIdentity))
						and state.combinedStart1 == combinedStart1 and state.combinedStart2 == combinedStart2 then
						state.combinedStart1 = nil
						state.combinedStart2 = nil
					end
					if slotIndex == 2 and state.suppressStart2 == activationIdentity then state.suppressStart2 = nil end
					slot.targetZone = nil
					slot.activation = nil
				end
				return active
			end
		}
		mc:trackMission(mission)
	end
	for _, ownerSide in ipairs({coalition.side.RED, coalition.side.BLUE}) do
		for slotIndex = 1, 3 do RegisterDirectorAttackMission(slotIndex, ownerSide) end
	end
else
mc:trackMission({
	title = function(T)
		T = LT(T)
		local wp = WaypointList[attackTarget1] or ""
		return T:Format("SYRIA_DYNAMIC_ATTACK_TITLE", attackTarget1, wp)
	end,
	description = function(T)
		return LT(T):Format("SYRIA_DYNAMIC_ATTACK_DESC", attackTarget1)
	end,
	messageStart = nil,
	messageEnd = function(T)
		return LT(T):Format("SYRIA_DYNAMIC_ATTACK_END", attackTarget1)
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
		T = LT(T)
		local wp = WaypointList[attackTarget2] or ""
		return T:Format("SYRIA_DYNAMIC_ATTACK_TITLE", attackTarget2, wp)
	end,
	description = function(T)
		return LT(T):Format("SYRIA_DYNAMIC_ATTACK_DESC", attackTarget2)
	end,
	messageStart = nil,
	messageEnd = function(T)
		return LT(T):Format("SYRIA_DYNAMIC_ATTACK_END", attackTarget2)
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


end
-- End national attack descriptors.
-- National Capture descriptors.
if GlobalSettings.pvpEnabled == true then
    for actualOwner = coalition.side.RED, coalition.side.BLUE do
        local ownerSide = actualOwner
        local state = bc.objectivesBySide[ownerSide].captureMissions
        local mission
        mission = {
            side = ownerSide,
            missionType = "CAPTURE",
            objectiveState = state,
            objectiveSlotIndex = 1,
            title = function(T, activationIdentity, knownSlot)
            local slot = state.slots[1]
            if activationIdentity == nil then
                if mission.isRunning then activationIdentity = mission.objectiveActivation
                else activationIdentity = slot and slot.activation end
            end
            if bc.objectivesBySide[ownerSide].captureMissions ~= state or state.slots[1] ~= slot
                or mission.side ~= ownerSide or mission.objectiveState ~= state
                or mission.missionType ~= "CAPTURE" or mission.objectiveSlotIndex ~= 1
                or slot == nil or (knownSlot ~= nil and knownSlot ~= slot) or activationIdentity == nil or slot.activation ~= activationIdentity
                or slot.targetZone == nil or slot.targetZone ~= activationIdentity.targetZone
                or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "CAPTURE" then return nil end
            local wp = WaypointList[slot.targetZone] or ""
            local text = LT(T):Format("SYRIA_DYNAMIC_CAPTURE_TITLE", slot.targetZone, wp)
            if bc.objectivesBySide[ownerSide].captureMissions ~= state or state.slots[1] ~= slot
                or mission.side ~= ownerSide or mission.objectiveState ~= state
                or mission.missionType ~= "CAPTURE" or mission.objectiveSlotIndex ~= 1
                or slot == nil or (knownSlot ~= nil and knownSlot ~= slot) or activationIdentity == nil or slot.activation ~= activationIdentity
                or slot.targetZone == nil or slot.targetZone ~= activationIdentity.targetZone
                or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "CAPTURE" then return nil end
            return text
            end,
            description = function(T, activationIdentity, knownSlot)
            local slot = state.slots[1]
            if activationIdentity == nil then
                if mission.isRunning then activationIdentity = mission.objectiveActivation
                else activationIdentity = slot and slot.activation end
            end
            if bc.objectivesBySide[ownerSide].captureMissions ~= state or state.slots[1] ~= slot
                or mission.side ~= ownerSide or mission.objectiveState ~= state
                or mission.missionType ~= "CAPTURE" or mission.objectiveSlotIndex ~= 1
                or slot == nil or (knownSlot ~= nil and knownSlot ~= slot) or activationIdentity == nil or slot.activation ~= activationIdentity
                or slot.targetZone == nil or slot.targetZone ~= activationIdentity.targetZone
                or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "CAPTURE" then return nil end
            local text = LT(T):Format("SYRIA_DYNAMIC_CAPTURE_DESC", slot.targetZone)
            if bc.objectivesBySide[ownerSide].captureMissions ~= state or state.slots[1] ~= slot
                or mission.side ~= ownerSide or mission.objectiveState ~= state
                or mission.missionType ~= "CAPTURE" or mission.objectiveSlotIndex ~= 1
                or slot == nil or (knownSlot ~= nil and knownSlot ~= slot) or activationIdentity == nil or slot.activation ~= activationIdentity
                or slot.targetZone == nil or slot.targetZone ~= activationIdentity.targetZone
                or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "CAPTURE" then return nil end
            return text
            end,
            messageStart = function(T, activationIdentity, knownSlot)
            local slot = state.slots[1]
            if activationIdentity == nil then
                if mission.isRunning then activationIdentity = mission.objectiveActivation
                else activationIdentity = slot and slot.activation end
            end
            if bc.objectivesBySide[ownerSide].captureMissions ~= state or state.slots[1] ~= slot
                or mission.side ~= ownerSide or mission.objectiveState ~= state
                or mission.missionType ~= "CAPTURE" or mission.objectiveSlotIndex ~= 1
                or slot == nil or (knownSlot ~= nil and knownSlot ~= slot) or activationIdentity == nil or slot.activation ~= activationIdentity
                or slot.targetZone == nil or slot.targetZone ~= activationIdentity.targetZone
                or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "CAPTURE" then return nil end
            local wp = WaypointList[slot.targetZone] or ""
            local text = LT(T):Format("SYRIA_DYNAMIC_CAPTURE_START", slot.targetZone, wp)
            if bc.objectivesBySide[ownerSide].captureMissions ~= state or state.slots[1] ~= slot
                or mission.side ~= ownerSide or mission.objectiveState ~= state
                or mission.missionType ~= "CAPTURE" or mission.objectiveSlotIndex ~= 1
                or slot == nil or (knownSlot ~= nil and knownSlot ~= slot) or activationIdentity == nil or slot.activation ~= activationIdentity
                or slot.targetZone == nil or slot.targetZone ~= activationIdentity.targetZone
                or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "CAPTURE" then return nil end
            return text
            end,
            messageEnd = function(T, activationIdentity, knownSlot)
            local slot = state.slots[1]
            if activationIdentity == nil then
                if mission.isRunning then activationIdentity = mission.objectiveActivation
                else activationIdentity = slot and slot.activation end
            end
            if bc.objectivesBySide[ownerSide].captureMissions ~= state or state.slots[1] ~= slot
                or mission.side ~= ownerSide or mission.objectiveState ~= state
                or mission.missionType ~= "CAPTURE" or mission.objectiveSlotIndex ~= 1
                or slot == nil or (knownSlot ~= nil and knownSlot ~= slot) or activationIdentity == nil or slot.activation ~= activationIdentity
                or slot.targetZone == nil or slot.targetZone ~= activationIdentity.targetZone
                or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "CAPTURE" then return nil end
            local target = bc:getZoneByName(slot.targetZone)
            if bc.objectivesBySide[ownerSide].captureMissions ~= state or state.slots[1] ~= slot
                or mission.side ~= ownerSide or mission.objectiveState ~= state
                or mission.missionType ~= "CAPTURE" or mission.objectiveSlotIndex ~= 1
                or slot == nil or (knownSlot ~= nil and knownSlot ~= slot) or activationIdentity == nil or slot.activation ~= activationIdentity
                or slot.targetZone == nil or slot.targetZone ~= activationIdentity.targetZone
                or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "CAPTURE" then return nil end
            if target and (target.pendingCapture or target._pendingCaptureRestore) then return nil end
            local text = LT(T):Format("SYRIA_DYNAMIC_CAPTURE_END", slot.targetZone)
            if bc.objectivesBySide[ownerSide].captureMissions ~= state or state.slots[1] ~= slot
                or mission.side ~= ownerSide or mission.objectiveState ~= state
                or mission.missionType ~= "CAPTURE" or mission.objectiveSlotIndex ~= 1
                or slot == nil or (knownSlot ~= nil and knownSlot ~= slot) or activationIdentity == nil or slot.activation ~= activationIdentity
                or slot.targetZone == nil or slot.targetZone ~= activationIdentity.targetZone
                or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "CAPTURE" then return nil end
            return text
            end,
            startAction = function(_, activationIdentity, knownSlot)
            local slot = state.slots[1]
            if bc.objectivesBySide[ownerSide].captureMissions ~= state or state.slots[1] ~= slot
                or mission.side ~= ownerSide or mission.objectiveState ~= state
                or mission.missionType ~= "CAPTURE" or mission.objectiveSlotIndex ~= 1
                or slot == nil or knownSlot ~= slot or activationIdentity == nil or slot.activation ~= activationIdentity
                or slot.targetZone == nil or slot.targetZone ~= activationIdentity.targetZone
                or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "CAPTURE" then return false end
            bc:addMissionTag(slot.targetZone, "Capture", ownerSide, activationIdentity)
            bc:refreshZoneLabel(slot.targetZone, ownerSide)
            if bc.objectivesBySide[ownerSide].captureMissions ~= state or state.slots[1] ~= slot
                or mission.side ~= ownerSide or mission.objectiveState ~= state
                or mission.missionType ~= "CAPTURE" or mission.objectiveSlotIndex ~= 1
                or slot == nil or knownSlot ~= slot or activationIdentity == nil or slot.activation ~= activationIdentity
                or slot.targetZone == nil or slot.targetZone ~= activationIdentity.targetZone
                or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "CAPTURE" then return false end
            slot.started = true
            if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
                trigger.action.outSoundForCoalition(ownerSide, "ding.ogg")
            end
            return true
            end,
            endAction = function(_, activationIdentity, knownSlot)
            local slot = state.slots[1]
            if bc.objectivesBySide[ownerSide].captureMissions ~= state or state.slots[1] ~= slot
                or mission.side ~= ownerSide or mission.objectiveState ~= state
                or mission.missionType ~= "CAPTURE" or mission.objectiveSlotIndex ~= 1
                or slot == nil or knownSlot ~= slot or activationIdentity == nil or slot.activation ~= activationIdentity
                or slot.targetZone == nil or slot.targetZone ~= activationIdentity.targetZone
                or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "CAPTURE" then return false end
            local target = bc:getZoneByName(slot.targetZone)
            if bc.objectivesBySide[ownerSide].captureMissions ~= state or state.slots[1] ~= slot
                or mission.side ~= ownerSide or mission.objectiveState ~= state
                or mission.missionType ~= "CAPTURE" or mission.objectiveSlotIndex ~= 1
                or slot == nil or knownSlot ~= slot or activationIdentity == nil or slot.activation ~= activationIdentity
                or slot.targetZone == nil or slot.targetZone ~= activationIdentity.targetZone
                or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "CAPTURE" then return false end
            local capturePending = target and (target.pendingCapture ~= nil or target._pendingCaptureRestore ~= nil)
            bc:removeMissionTag(slot.targetZone, "Capture", ownerSide, activationIdentity)
            bc:refreshZoneLabel(slot.targetZone, ownerSide, target or false)
            if bc.objectivesBySide[ownerSide].captureMissions ~= state or state.slots[1] ~= slot
                or mission.side ~= ownerSide or mission.objectiveState ~= state
                or mission.missionType ~= "CAPTURE" or mission.objectiveSlotIndex ~= 1
                or slot == nil or knownSlot ~= slot or activationIdentity == nil or slot.activation ~= activationIdentity
                or slot.targetZone == nil or slot.targetZone ~= activationIdentity.targetZone
                or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "CAPTURE" then return false end
            state.slots[1] = { active = false }
            if not missionCompleted and not capturePending then
                trigger.action.outSoundForCoalition(ownerSide, "cancel.ogg")
            end
            return true
            end,
            isActive = function(_, activationIdentity, knownSlot)
            local slot = state.slots[1]
            if activationIdentity == nil then
                if mission.isRunning then activationIdentity = mission.objectiveActivation
                else activationIdentity = slot and slot.activation end
            end
            if bc.objectivesBySide[ownerSide].captureMissions ~= state or state.slots[1] ~= slot
                or mission.side ~= ownerSide or mission.objectiveState ~= state
                or mission.missionType ~= "CAPTURE" or mission.objectiveSlotIndex ~= 1
                or slot == nil or (knownSlot ~= nil and knownSlot ~= slot) or activationIdentity == nil or slot.activation ~= activationIdentity
                or slot.targetZone == nil or slot.targetZone ~= activationIdentity.targetZone
                or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "CAPTURE" then return false end
            local target = bc:getZoneByName(slot.targetZone)
            if bc.objectivesBySide[ownerSide].captureMissions ~= state or state.slots[1] ~= slot
                or mission.side ~= ownerSide or mission.objectiveState ~= state
                or mission.missionType ~= "CAPTURE" or mission.objectiveSlotIndex ~= 1
                or slot == nil or (knownSlot ~= nil and knownSlot ~= slot) or activationIdentity == nil or slot.activation ~= activationIdentity
                or slot.targetZone == nil or slot.targetZone ~= activationIdentity.targetZone
                or activationIdentity.ownerSide ~= ownerSide or activationIdentity.role ~= "CAPTURE" then return false end
            local active = slot.active == true and target and target.side == coalition.side.NEUTRAL and target.active
                and not target.pendingCapture and not target._pendingCaptureRestore
            if not active and not mission.isRunning then state.slots[1] = { active = false } end
            return active == true
            end,
        }
        mc:trackMission(mission)
    end
else
captureTarget = nil
mc:trackMission({
    title = function(T)
        local wp = WaypointList[captureTarget] or ""
        return LT(T):Format("SYRIA_DYNAMIC_CAPTURE_TITLE", captureTarget, wp)
    end,
    description = function(T)
        return LT(T):Format("SYRIA_DYNAMIC_CAPTURE_DESC", captureTarget) end,
    messageStart = function(T)
        local wp = WaypointList[captureTarget] or ""
        return LT(T):Format("SYRIA_DYNAMIC_CAPTURE_START", captureTarget, wp)
    end,
    messageEnd = function(T)
        local targetzn = captureTarget and bc:getZoneByName(captureTarget) or nil
        if targetzn and (targetzn.pendingCapture or targetzn._pendingCaptureRestore) then
            return nil
        end
        return LT(T):Format("SYRIA_DYNAMIC_CAPTURE_END", captureTarget) end,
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
end
-- End national capture descriptors.


---------------------------------------------------------------------
--                         RECON MISSION                           --
-- National Recon descriptors.
if GlobalSettings.pvpEnabled == true then
function RegisterDirectorReconMission(slotIndex, ownerSide)
    if GlobalSettings.pvpEnabled then
        assert(ownerSide == coalition.side.RED or ownerSide == coalition.side.BLUE, 'Recon mission requires a RED or BLUE owner')
        local objectiveOwner = bc.objectivesBySide[ownerSide]
        local state = objectiveOwner.reconMissions
        local mission = {side = ownerSide, missionType = 'RECON', objectiveState = state, objectiveSlotIndex = slotIndex,
            title = function(T, activationIdentity, knownSlot)
                local slot = knownSlot
                local activation = activationIdentity
                if activation == nil then slot = state.slots[slotIndex]; activation = slot.activation end
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return '' end
                local text = LT(T):Format('SYRIA_DYNAMIC_RECON_TITLE', slot.targetZone, WaypointList[slot.targetZone] or '')
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return '' end
                return text
            end,
            description = function(T, activationIdentity, knownSlot)
                local slot = knownSlot
                local activation = activationIdentity
                if activation == nil then slot = state.slots[slotIndex]; activation = slot.activation end
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return '' end
                local text = LT(T):Format('SYRIA_DYNAMIC_RECON_DESC', slot.targetZone)
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return '' end
                return text
            end,
            messageStart = function(T, activationIdentity, knownSlot)
                local slot = knownSlot
                local activation = activationIdentity
                if activation == nil then slot = state.slots[slotIndex]; activation = slot.activation end
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return '' end
                local text = (T or L10N):Format('SYRIA_DYNAMIC_RECON_START', slot.targetZone, WaypointList[slot.targetZone] or '')
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return '' end
                return text
            end,
            messageEnd = function(T, activationIdentity, knownSlot)
                local slot = knownSlot
                local activation = activationIdentity
                if activation == nil then slot = state.slots[slotIndex]; activation = slot.activation end
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return '' end
                local text
                if slot.completed and slot.winner then text = (T or L10N):Format('SYRIA_DYNAMIC_RECON_END_BY', slot.targetZone, slot.winner)
                else text = (T or L10N):Format('SYRIA_DYNAMIC_RECON_END_TARGET', slot.targetZone) end
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return '' end
                return text
            end,
            startAction = function(_, activationIdentity, knownSlot)
                local slot, activation = knownSlot, activationIdentity
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return false end
                if not slot.active or slot.started then return false end
                slot.completed, slot.winner, slot.winnerIdentity, slot.started = false, nil, nil, true
                bc:addMissionTag(slot.targetZone, 'Recon', ownerSide, activation)
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return false end
                bc:refreshZoneLabel(slot.targetZone, ownerSide)
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return false end
                if not startReconMissionZoneTracker(slot.targetZone, ownerSide, activation, slot) then return false end
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return false end
                if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return false end
                    trigger.action.outSoundForCoalition(ownerSide, 'ding.ogg')
                end
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return false end
                return true
            end,
            endAction = function(_, activationIdentity, knownSlot)
                local slot, activation = knownSlot, activationIdentity
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return false end
                if not slot.started then return false end
                local target, winner, completed, identity = slot.targetZone, slot.winner, slot.completed, slot.winnerIdentity
                slot.started = false
                stopReconMissionZoneTracker(target, ownerSide, activation, slot)
                bc:removeMissionTag(target, 'Recon', ownerSide, activation)
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return false end
                bc:refreshZoneLabel(target, ownerSide)
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return false end
                if completed and winner then
                    if identity and bc.jointMenuOwnersByGroup[identity.groupID] == identity.owner
                        and identity.owner.player == winner and identity.owner.side == ownerSide
                        and identity.unit:isExist() and identity.unit:getLife() > 0
                        and identity.unit:getCoalition() == ownerSide and identity.unit:getPlayerName() == winner
                        and identity.unit:getID() == identity.unitID then
                        local aliveSnapshot = {[winner] = true}
                        local party = bc.jointPartiesByPlayer[winner]
                        local members = party and bc:_jointOtherMembers(winner, false, party) or {}
                        local options = {partySnapshot = true, party = party, members = members}
                        local crewsByName = {}
                        local crew, plist = bc:getMulticrewPlayersNow(winner, nil, nil, crewsByName)
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return false end
                        if identity and bc.jointMenuOwnersByGroup[identity.groupID] == identity.owner
                        and identity.owner.player == winner and identity.owner.side == ownerSide
                        and identity.unit:isExist() and identity.unit:getLife() > 0
                        and identity.unit:getCoalition() == ownerSide and identity.unit:getPlayerName() == winner
                        and identity.unit:getID() == identity.unitID then
                            for index = #members, 1, -1 do
                                local member = members[index]
                                local groupID = bc.jointGroupByPlayerBySide[ownerSide][member]
                                local owner = groupID and bc.jointMenuOwnersByGroup[groupID]
                                if not owner or owner.player ~= member or owner.side ~= ownerSide then table.remove(members, index) end
                            end
                            local jp = bc:awardJointMissionReward(winner, ownerSide, 100, 'Recon mission', options, crew, plist, crewsByName, aliveSnapshot)
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return false end
                            local text
                            if jp then text = L10N:Format('SYRIA_DYNAMIC_RECON_COMPLETED_JOINT', winner, jp, target, 100)
                            else text = L10N:Format('SYRIA_DYNAMIC_RECON_COMPLETED_SOLO', winner, target, 100) end
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return false end
                            trigger.action.outTextForCoalition(ownerSide, text, 20)
                        end
                    end
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return false end
                    local now = timer.getTime()
                    state.cooldownByTarget[target] = now + 900
                    startZoneIntel(target, 600, ownerSide)
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return false end
                end
                if not bc:resetReconMissionSlot(slotIndex, ownerSide, activation) then return false end
                local retiredSlot = state.slots[slotIndex]
                if not missionCompleted and trigger.misc.getUserFlag(180) == 0
                    and bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                    and state.slots[slotIndex] == retiredSlot and retiredSlot.activation == nil then
                    trigger.action.outSoundForCoalition(ownerSide, 'cancel.ogg')
                end
                return true
            end,
            isActive = function(_, activationIdentity, knownSlot)
                local slot = knownSlot
                local activation = activationIdentity
                if activation == nil then slot = state.slots[slotIndex]; activation = slot.activation end
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return false end
                if slot.completed or not slot.active then return false end
                local targetZone = bc:getZoneByName(slot.targetZone)
                if not (bc.objectivesBySide[ownerSide] == objectiveOwner and objectiveOwner.reconMissions == state
                and state.slots[slotIndex] == slot and slot.activation == activation and activation ~= nil
                and activation.ownerSide == ownerSide and activation.role == 'RECON'
                and slot.targetZone ~= nil and activation.targetZone == slot.targetZone) then return false end
                if not targetZone or targetZone.side ~= 3 - ownerSide or not targetZone.active or targetZone.suspended then
                    if not slot.started then bc:resetReconMissionSlot(slotIndex, ownerSide, activation) end
                    return false
                end
                return true
            end,
        }
        mc:trackMission(mission)
        return
    end
	mc:trackMission({
	title = function(T)
		local Tr = LT(T)
		local target = bc.reconMissions.slots[slotIndex].targetZone
		if not target then return Tr:Get("SYRIA_DYNAMIC_RECON_TITLE_EMPTY") end
		local wp = WaypointList[target] or ""
		return Tr:Format("SYRIA_DYNAMIC_RECON_TITLE", target, wp)
	end,
	description = function(T)
		local Tr = LT(T)
		local target = bc.reconMissions.slots[slotIndex].targetZone
		if not target then return Tr:Get("SYRIA_DYNAMIC_RECON_DESC_EMPTY") end
		return Tr:Format("SYRIA_DYNAMIC_RECON_DESC", target)
	end,
	messageStart = function(T)
		local Tr = LT(T)
		local target = bc.reconMissions.slots[slotIndex].targetZone
		if not target then return Tr:Get("SYRIA_DYNAMIC_RECON_START_EMPTY") end
		local wp = WaypointList[target] or ""
		return Tr:Format("SYRIA_DYNAMIC_RECON_START", target, wp)
	end,
	messageEnd = function(T)
		local Tr = LT(T)
		local slot = bc.reconMissions.slots[slotIndex]
		if slot.completed and slot.targetZone and slot.winner then
			return Tr:Format("SYRIA_DYNAMIC_RECON_END_BY", slot.targetZone, slot.winner)
		end
		if slot.targetZone then
			return Tr:Format("SYRIA_DYNAMIC_RECON_END_TARGET", slot.targetZone)
		end
		return Tr:Get("SYRIA_DYNAMIC_RECON_END")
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

if GlobalSettings.pvpEnabled == true then
	for ownerSide = coalition.side.RED, coalition.side.BLUE do
		for slotIndex = 1, bc.reconMissionMaxSlots do RegisterDirectorReconMission(slotIndex, ownerSide) end
	end
else
for slotIndex = 1, bc.reconMissionMaxSlots do
	RegisterDirectorReconMission(slotIndex)
end
end

else
function RegisterDirectorReconMission(slotIndex)
	mc:trackMission({
	title = function(T)
		T = LT(T)
		local target = bc.reconMissions.slots[slotIndex].targetZone
		if not target then return T:Get("SYRIA_DYNAMIC_RECON_TITLE_EMPTY") end
		local wp = WaypointList[target] or ""
		return T:Format("SYRIA_DYNAMIC_RECON_TITLE", target, wp)
	end,
	description = function(T)
		T = LT(T)
		local target = bc.reconMissions.slots[slotIndex].targetZone
		if not target then return T:Get("SYRIA_DYNAMIC_RECON_DESC_EMPTY") end
		return T:Format("SYRIA_DYNAMIC_RECON_DESC", target)
	end,
	messageStart = function(T)
		T = LT(T)
		local target = bc.reconMissions.slots[slotIndex].targetZone
		if not target then return T:Get("SYRIA_DYNAMIC_RECON_START_EMPTY") end
		local wp = WaypointList[target] or ""
		return T:Format("SYRIA_DYNAMIC_RECON_START", target, wp)
	end,
	messageEnd = function(T)
		T = LT(T)
		local slot = bc.reconMissions.slots[slotIndex]
		if slot.completed and slot.targetZone and slot.winner then
			return T:Format("SYRIA_DYNAMIC_RECON_END_BY", slot.targetZone, slot.winner)
		end
		if slot.targetZone then
			return T:Format("SYRIA_DYNAMIC_RECON_END_TARGET", slot.targetZone)
		end
		return T:Get("SYRIA_DYNAMIC_RECON_END")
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

end
-- End national recon descriptors.
--                    End of RECON MISSION                         --
---------------------------------------------------------------------



---------------------------------------------------------------------
--                          CAP MISSION                            --

-- National Cap descriptors.
if GlobalSettings.pvpEnabled then
    local function registerCapMission(ownerSide)
        local owner = bc.objectivesBySide[ownerSide]
        local state = owner.capMissions
        local m = { side = ownerSide, missionType = 'CAP', objectiveState = state, objectiveSlotIndex = 1 }
        local callbacks = {
            title = function(T, activation, knownSlot)
                local slot = knownSlot or state.slots[1]
                activation = activation or (m.isRunning and m.objectiveActivation or slot.activation)
                if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                    and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                    and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                    and activation.ownerSide == ownerSide and activation.role == 'CAP'
                    and slot.targetZone == nil and activation.targetZone == nil) then return nil end
                local message = LT(T):Get("MISSION_CAP_TITLE")
                if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                    and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                    and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                    and activation.ownerSide == ownerSide and activation.role == 'CAP'
                    and slot.targetZone == nil and activation.targetZone == nil) then return nil end
                return message
            end,
            description = function(T, activation, knownSlot)
                local slot = knownSlot or state.slots[1]
                activation = activation or (m.isRunning and m.objectiveActivation or slot.activation)
                if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                    and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                    and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                    and activation.ownerSide == ownerSide and activation.role == 'CAP'
                    and slot.targetZone == nil and activation.targetZone == nil) then return nil end
                T = LT(T)
                local message
                if not next(slot.killsByPlayer) then
                    message = T:Format("MISSION_CAP_DESCRIPTION_EMPTY", slot.targetPlanes)
                else
                    local scoreboard = T:Get("MISSION_CAP_SCOREBOARD_HEADER")
                    for playerName, kills in pairs(slot.killsByPlayer) do
                        scoreboard = scoreboard .. string.format("%s: %d\n", playerName, kills)
                    end
                    message = T:Format("MISSION_CAP_DESCRIPTION_WITH_SCORE", slot.targetPlanes, scoreboard)
                end
                if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                    and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                    and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                    and activation.ownerSide == ownerSide and activation.role == 'CAP'
                    and slot.targetZone == nil and activation.targetZone == nil) then return nil end
                return message
            end,
            messageStart = function(T, activation, knownSlot)
                local slot = knownSlot or state.slots[1]
                activation = activation or (m.isRunning and m.objectiveActivation or slot.activation)
                if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                    and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                    and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                    and activation.ownerSide == ownerSide and activation.role == 'CAP'
                    and slot.targetZone == nil and activation.targetZone == nil) then return nil end
                local message = L10N:Format("MISSION_CAP_START", slot.targetPlanes)
                if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                    and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                    and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                    and activation.ownerSide == ownerSide and activation.role == 'CAP'
                    and slot.targetZone == nil and activation.targetZone == nil) then return nil end
                return message
            end,
            messageEnd = function(T, activation, knownSlot)
                local slot = knownSlot or state.slots[1]
                activation = activation or (m.isRunning and m.objectiveActivation or slot.activation)
                if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                    and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                    and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                    and activation.ownerSide == ownerSide and activation.role == 'CAP'
                    and slot.targetZone == nil and activation.targetZone == nil) then return nil end
                local message = L10N:Get("MISSION_CAP_END")
                if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                    and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                    and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                    and activation.ownerSide == ownerSide and activation.role == 'CAP'
                    and slot.targetZone == nil and activation.targetZone == nil) then return nil end
                return message
            end,
            startAction = function(self, activation, knownSlot)
                local slot = knownSlot or state.slots[1]
                activation = activation or (m.isRunning and m.objectiveActivation or slot.activation)
                if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                    and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                    and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                    and activation.ownerSide == ownerSide and activation.role == 'CAP'
                    and slot.targetZone == nil and activation.targetZone == nil) then return false end
                slot.started = true
                if not missionCompleted then trigger.action.outSoundForCoalition(ownerSide, "ding.ogg") end
                if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                    and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                    and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                    and activation.ownerSide == ownerSide and activation.role == 'CAP'
                    and slot.targetZone == nil and activation.targetZone == nil) then return false end
                return true
            end,
            endAction = function(self, activation, knownSlot)
                local slot = knownSlot or state.slots[1]
                activation = activation or (m.isRunning and m.objectiveActivation or slot.activation)
                if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                    and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                    and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                    and activation.ownerSide == ownerSide and activation.role == 'CAP'
                    and slot.targetZone == nil and activation.targetZone == nil) then return false end
                if not slot.completed then return false end
                local pname, receipt = slot.winner, slot.winnerOwner
                if pname then
                    local groupid = bc.groupByPlayer[pname]
                    local currentOwner = groupid and bc.jointMenuOwnersByGroup[groupid]
                    local aliveSnapshot = { [ownerSide == coalition.side.RED and coalition.side.BLUE or coalition.side.RED] = {} }
                    local eligible = receipt ~= nil and currentOwner == receipt and receipt.player == pname and receipt.side == ownerSide
                        and bc:_jointPartnerAlive(pname, aliveSnapshot)
                    if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                        and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                        and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                        and activation.ownerSide == ownerSide and activation.role == 'CAP'
                        and slot.targetZone == nil and activation.targetZone == nil) then return false end
                    if eligible and bc.groupByPlayer[pname] == groupid and bc.jointMenuOwnersByGroup[groupid] == receipt then
                        local reward = slot.targetPlanes * 100
                        local jp = bc:awardJointMissionReward(pname, ownerSide, reward, 'CAP mission', nil, nil, nil, nil, aliveSnapshot)
                        if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                            and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                            and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                            and activation.ownerSide == ownerSide and activation.role == 'CAP'
                            and slot.targetZone == nil and activation.targetZone == nil) then return false end

                        local message
                        if jp then message = L10N:Format("MISSION_CAP_COMPLETED_JOINT", pname, jp, reward)
                        else message = L10N:Format("MISSION_CAP_COMPLETED_SOLO", pname, reward) end
                        if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                            and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                            and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                            and activation.ownerSide == ownerSide and activation.role == 'CAP'
                            and slot.targetZone == nil and activation.targetZone == nil) then return false end

                        trigger.action.outTextForCoalition(ownerSide, message, 20)
                        if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                            and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                            and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                            and activation.ownerSide == ownerSide and activation.role == 'CAP'
                            and slot.targetZone == nil and activation.targetZone == nil) then return false end

                    end
                    local now = timer.getTime()
                    if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                        and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                        and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                        and activation.ownerSide == ownerSide and activation.role == 'CAP'
                        and slot.targetZone == nil and activation.targetZone == nil) then return false end

                    state.cooldownUntil = now + 900
                end
                if not missionCompleted then trigger.action.outSoundForCoalition(ownerSide, "cancel.ogg") end
                if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                    and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                    and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                    and activation.ownerSide == ownerSide and activation.role == 'CAP'
                    and slot.targetZone == nil and activation.targetZone == nil) then return false end

                slot.active, slot.completed, slot.started = false, false, false
                slot.killsByPlayer, slot.targetPlanes = {}, 0
                slot.winner, slot.winnerOwner, slot.activation = nil, nil, nil
                return true
            end,
            isActive = function(self, activation, knownSlot)
                local slot = knownSlot or state.slots[1]
                activation = activation or slot.activation
                if not (bc.objectivesBySide[ownerSide] == owner and owner.capMissions == state
                    and m.side == ownerSide and m.missionType == 'CAP' and m.objectiveState == state and m.objectiveSlotIndex == 1
                    and state.slots[1] == slot and slot.activation == activation and activation ~= nil
                    and activation.ownerSide == ownerSide and activation.role == 'CAP'
                    and slot.targetZone == nil and activation.targetZone == nil) then return false end
                return slot.active or (slot.completed and not slot.started)
            end,
        }
        for key, callback in pairs(callbacks) do m[key] = callback end
        mc:trackMission(m)
    end
    registerCapMission(coalition.side.RED)
    registerCapMission(coalition.side.BLUE)
else
capMissionTarget = nil
capKillsByPlayer = {}
capTargetPlanes = 0
capWinner = nil
capMissionCooldownUntil = 0

mc:trackMission({
    title = LTGet("MISSION_CAP_TITLE"),
    description = function(T)
        T = LT(T)
        if not next(capKillsByPlayer) then
            return T:Format("MISSION_CAP_DESCRIPTION_EMPTY", capTargetPlanes)
        else
            local scoreboard = T:Get("MISSION_CAP_SCOREBOARD_HEADER")
            for playerName, kills in pairs(capKillsByPlayer) do
                scoreboard = scoreboard .. string.format("%s: %d\n", playerName, kills)
            end
            return T:Format("MISSION_CAP_DESCRIPTION_WITH_SCORE", capTargetPlanes, scoreboard)
        end
    end,
    messageStart = function(T)
        return LT(T):Format("MISSION_CAP_START", capTargetPlanes) end,
    messageEnd = LTGet("MISSION_CAP_END"),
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




end
-- End national cap descriptors.
--                    End of CAP MISSION                           --
---------------------------------------------------------------------

---------------------------------------------------------------------
--                          CAS MISSION                            --
-- National Cas descriptors.
if GlobalSettings.pvpEnabled == true then
function RegisterDirectorCasMission(slotIndex, ownerSide)
	local objectiveState
	local missionSide = coalition.side.BLUE
	local missionTargetSide = coalition.side.RED
	if GlobalSettings.pvpEnabled then
		assert(ownerSide == coalition.side.RED or ownerSide == coalition.side.BLUE, "CAS mission requires a RED or BLUE owner")
		objectiveState = bc.objectivesBySide[ownerSide].casMissions
		missionSide = ownerSide
		missionTargetSide = ownerSide == coalition.side.RED and coalition.side.BLUE or coalition.side.RED
	end
	local mission
	mission = {
		title = function(T, activationIdentity, knownSlot)
			local slot
			if objectiveState then
				if activationIdentity == nil then
					knownSlot = objectiveState.slots[slotIndex]
					if mission.isRunning then activationIdentity = mission.objectiveActivation
					else activationIdentity = knownSlot.activation end
				end
				if activationIdentity == nil or knownSlot == nil or objectiveState.slots[slotIndex] ~= knownSlot
					or knownSlot.activation ~= activationIdentity then return nil end
				slot = knownSlot
			else
				slot = bc.casMissions.slots[slotIndex]
			end
			return LT(T):Format("MISSION_CAS_TITLE", slot.targetZone)
		end,
		description = function(T, activationIdentity, knownSlot)
			if not objectiveState then T = LT(T) end
			local slot
			if objectiveState then
				if activationIdentity == nil then
					knownSlot = objectiveState.slots[slotIndex]
					if mission.isRunning then activationIdentity = mission.objectiveActivation
					else activationIdentity = knownSlot.activation end
				end
				if activationIdentity == nil or knownSlot == nil or objectiveState.slots[slotIndex] ~= knownSlot
					or knownSlot.activation ~= activationIdentity then return nil end
				slot = knownSlot
			else
				slot = bc.casMissions.slots[slotIndex]
			end
			if objectiveState then T = LT(T) end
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
		messageStart = function(T, activationIdentity, knownSlot)
			local slot
			if objectiveState then
				if activationIdentity == nil or knownSlot == nil or objectiveState.slots[slotIndex] ~= knownSlot
					or knownSlot.activation ~= activationIdentity then return nil end
				slot = knownSlot
			else
				slot = bc.casMissions.slots[slotIndex]
			end
			return LT(T):Format("MISSION_CAS_START", slot.targetZone, slot.targetKills)
		end,
		messageEnd = function(T, activationIdentity, knownSlot)
			if objectiveState then
				if activationIdentity == nil or knownSlot == nil or objectiveState.slots[slotIndex] ~= knownSlot
					or knownSlot.activation ~= activationIdentity then return nil end
			end
			return LT(T):Get("MISSION_CAS_END")
		end,
		startAction = function(_, activationIdentity, knownSlot)
			local slot
			if objectiveState then
				if activationIdentity == nil or knownSlot == nil or objectiveState.slots[slotIndex] ~= knownSlot
					or knownSlot.activation ~= activationIdentity then return false end
				slot = knownSlot
			else
				slot = bc.casMissions.slots[slotIndex]
			end
			slot.started = true
			if not slot.completed and not missionCompleted then trigger.action.outSoundForCoalition(missionSide,'ding.ogg') end
			if objectiveState then return true end
		end,
		endAction = function(_, activationIdentity, knownSlot)
			local slot
			if objectiveState then
				if activationIdentity == nil or knownSlot == nil or objectiveState.slots[slotIndex] ~= knownSlot
					or knownSlot.activation ~= activationIdentity then return false end
				slot = knownSlot
			else
				slot = bc.casMissions.slots[slotIndex]
			end
			if slot.completed then
				local participantNames, rewards
				if objectiveState then participantNames, rewards = bc:buildCasMissionRewards(slotIndex, ownerSide, activationIdentity)
				else participantNames, rewards = bc:buildCasMissionRewards(slotIndex) end
				for _, playerName in ipairs(participantNames) do
					local reward = rewards[playerName]
					bc:addContribution(playerName, missionSide, reward, {playerName})
					bc:addTempStat(playerName,'CAS mission',1)
					bc:scheduleRewardClaimIfLanded(playerName)
				end
				if #participantNames == 0 then
				elseif #participantNames == 1 then
					local playerName = participantNames[1]
					trigger.action.outTextForCoalition(missionSide,L10N:Format("MISSION_CAS_COMPLETED_SOLO", playerName, rewards[playerName]),20)
				else
					local rewardLines = {}
					for _, playerName in ipairs(participantNames) do
						rewardLines[#rewardLines + 1] = L10N:Format("MISSION_CAS_REWARD_LINE", playerName, rewards[playerName])
					end
					trigger.action.outTextForCoalition(missionSide,L10N:Format("MISSION_CAS_COMPLETED_GROUP", table.concat(rewardLines, '\n')),20)
				end
				slot.cooldownUntil = timer.getTime()+900
			end
			if objectiveState then bc:resetCasMissionSlot(slotIndex, ownerSide, activationIdentity)
			else bc:resetCasMissionSlot(slotIndex) end
			if not missionCompleted then trigger.action.outSoundForCoalition(missionSide,'cancel.ogg') end
			if objectiveState then return true end
		end,
		isActive = function(_, activationIdentity, knownSlot)
			local slot
			if objectiveState then
				if activationIdentity == nil then
					knownSlot = objectiveState.slots[slotIndex]
					activationIdentity = knownSlot.activation
				end
				if activationIdentity == nil or knownSlot == nil or objectiveState.slots[slotIndex] ~= knownSlot
					or knownSlot.activation ~= activationIdentity then return false end
				slot = knownSlot
			else
				slot = bc.casMissions.slots[slotIndex]
			end
			if slot.completed and not slot.started then return true end
			if not slot.active then return false end
			if not slot.started then
				local targetZone = bc:getZoneByName(slot.targetZone)
				if targetZone.side ~= missionTargetSide or not targetZone.active or targetZone.suspended then
					if objectiveState then bc:resetCasMissionSlot(slotIndex, ownerSide, activationIdentity)
					else bc:resetCasMissionSlot(slotIndex) end
					return false
				end
				return true
			end
			if objectiveState then return bc:isCasMissionSlotContinuing(slotIndex, ownerSide, activationIdentity) end
			return bc:isCasMissionSlotContinuing(slotIndex)
		end
	}
	if objectiveState then
		mission.side = ownerSide
		mission.missionType = "CAS"
		mission.objectiveState = objectiveState
		mission.objectiveSlotIndex = slotIndex
	end
	mc:trackMission(mission)
end

if GlobalSettings.pvpEnabled then
	for ownerSide = coalition.side.RED, coalition.side.BLUE do
		for slotIndex = 1, bc.casMissionMaxSlots do
			RegisterDirectorCasMission(slotIndex, ownerSide)
		end
	end
else
	for slotIndex = 1, bc.casMissionMaxSlots do
		RegisterDirectorCasMission(slotIndex)
	end
end

else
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
		messageEnd = LTGet("MISSION_CAS_END"),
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

end
-- End national cas descriptors.
--                    End of CAS MISSION                           --
---------------------------------------------------------------------
seadTargets = {}

-- National Sead descriptors.
if GlobalSettings.pvpEnabled == true then
function RegisterDirectorSeadMission(slotIndex, ownerSide)
    local objectiveState
    local missionSide = coalition.side.BLUE
    local missionTargetSide = coalition.side.RED
    if GlobalSettings.pvpEnabled then
        assert(ownerSide == coalition.side.RED or ownerSide == coalition.side.BLUE, "SEAD mission requires a RED or BLUE owner")
        objectiveState = bc.objectivesBySide[ownerSide].seadMissions
        missionSide = ownerSide
        missionTargetSide = ownerSide == coalition.side.RED and coalition.side.BLUE or coalition.side.RED
    end
    local mission
    mission = {
        missionType = "SEAD",
        zone = nil,
        title = function(T, activationIdentity, knownSlot)
            local slot
            if objectiveState then
                if activationIdentity == nil then
                    knownSlot = objectiveState.slots[slotIndex]
                    if mission.isRunning then activationIdentity = mission.objectiveActivation
                    else activationIdentity = knownSlot.activation end
                end
                if activationIdentity == nil or knownSlot == nil or objectiveState.slots[slotIndex] ~= knownSlot
                    or knownSlot.activation ~= activationIdentity then return nil end
                slot = knownSlot
            else
                slot = bc.seadMissions.slots[slotIndex]
            end
            return LT(T):Format("MISSION_SEAD_TITLE", slot.targetZone)
        end,
        description = function(T, activationIdentity, knownSlot)
            local slot
            if objectiveState then
                if activationIdentity == nil then
                    knownSlot = objectiveState.slots[slotIndex]
                    if mission.isRunning then activationIdentity = mission.objectiveActivation
                    else activationIdentity = knownSlot.activation end
                end
                if activationIdentity == nil or knownSlot == nil or objectiveState.slots[slotIndex] ~= knownSlot
                    or knownSlot.activation ~= activationIdentity then return nil end
                slot = knownSlot
            else
                slot = bc.seadMissions.slots[slotIndex]
            end
            return LT(T):Format("MISSION_SEAD_DESCRIPTION", slot.targetZone)
        end,
        messageStart = function(T, activationIdentity, knownSlot)
            local slot
            if objectiveState then
                if activationIdentity == nil or knownSlot == nil or objectiveState.slots[slotIndex] ~= knownSlot
                    or knownSlot.activation ~= activationIdentity then return nil end
                slot = knownSlot
            else
                slot = bc.seadMissions.slots[slotIndex]
            end
            return LT(T):Format("MISSION_SEAD_START", slot.targetZone)
        end,
        messageEnd = function(T, activationIdentity, knownSlot)
            if objectiveState then
                if activationIdentity == nil or knownSlot == nil or objectiveState.slots[slotIndex] ~= knownSlot
                    or knownSlot.activation ~= activationIdentity then return nil end
            end
            return LT(T):Get("MISSION_SEAD_END")
        end,
        startAction = function(_, activationIdentity, knownSlot)
            local slot
            if objectiveState then
                if activationIdentity == nil or knownSlot == nil or objectiveState.slots[slotIndex] ~= knownSlot
                    or knownSlot.activation ~= activationIdentity then return false end
                slot = knownSlot
            else
                slot = bc.seadMissions.slots[slotIndex]
            end
            slot.started = true
            mission.zone = slot.targetZone
            if objectiveState then bc:addMissionTag(slot.targetZone, "SEAD", ownerSide, activationIdentity)
            else bc:addMissionTag(slot.targetZone, "SEAD") end
            if objectiveState then bc:refreshZoneLabel(slot.targetZone, ownerSide)
            else bc:refreshZoneLabel(slot.targetZone) end
            if not missionCompleted then trigger.action.outSoundForCoalition(missionSide,"ding.ogg") end
            if objectiveState then return true end
        end,
        endAction = function(_, activationIdentity, knownSlot)
            local slot
            if objectiveState then
                if activationIdentity == nil or knownSlot == nil or objectiveState.slots[slotIndex] ~= knownSlot
                    or knownSlot.activation ~= activationIdentity then return false end
                slot = knownSlot
            else
                slot = bc.seadMissions.slots[slotIndex]
            end
            local targetZone = slot.targetZone
            if targetZone then
                if objectiveState then bc:removeMissionTag(targetZone, "SEAD", ownerSide, activationIdentity)
                else bc:removeMissionTag(targetZone, "SEAD") end
                if objectiveState then bc:refreshZoneLabel(targetZone, ownerSide)
                else bc:refreshZoneLabel(targetZone) end
            end
            if slot.completed then
                local participantNames, rewards
                if objectiveState then participantNames, rewards = bc:buildSeadMissionRewards(slotIndex, ownerSide, activationIdentity)
                else participantNames, rewards = bc:buildSeadMissionRewards(slotIndex) end
                for _, playerName in ipairs(participantNames) do
                    bc:addContribution(playerName, missionSide, rewards[playerName], {playerName})
                    bc:addTempStat(playerName, 'SEAD mission', 1)
                    bc:scheduleRewardClaimIfLanded(playerName)
                end
                if #participantNames == 1 then
                    local playerName = participantNames[1]
                    trigger.action.outTextForCoalition(missionSide,L10N:Format("MISSION_REWARD_COMPLETED_SOLO", "SEAD", playerName, rewards[playerName]),20)
                elseif #participantNames > 1 then
                    local rewardLines = {}
                    for _, playerName in ipairs(participantNames) do
                        rewardLines[#rewardLines + 1] = L10N:Format("MISSION_CAS_REWARD_LINE", playerName, rewards[playerName])
                    end
                    trigger.action.outTextForCoalition(missionSide,L10N:Format("MISSION_REWARD_COMPLETED_GROUP_VARIABLE", "SEAD", table.concat(rewardLines, '\n')),20)
                end
            end
            if not objectiveState then seadTargets[slotIndex] = nil end
            if objectiveState then bc:resetSeadMissionSlot(slotIndex, ownerSide, activationIdentity)
            else bc:resetSeadMissionSlot(slotIndex) end
            mission.zone = nil
            if not missionCompleted then trigger.action.outSoundForCoalition(missionSide,"cancel.ogg") end
            if objectiveState then return true end
        end,
        isActive = function(_, activationIdentity, knownSlot)
            local slot
            if objectiveState then
                if activationIdentity == nil then
                    knownSlot = objectiveState.slots[slotIndex]
                    activationIdentity = knownSlot.activation
                end
                if activationIdentity == nil or knownSlot == nil or objectiveState.slots[slotIndex] ~= knownSlot
                    or knownSlot.activation ~= activationIdentity then return false end
                slot = knownSlot
            else
                slot = bc.seadMissions.slots[slotIndex]
            end
            if slot.completed and not slot.started then return true end
            if not slot.active then return false end
            if not slot.started then
                local targetZone = bc:getZoneByName(slot.targetZone)
                if targetZone.side ~= missionTargetSide or not targetZone.active or targetZone.suspended then
                    if not objectiveState then seadTargets[slotIndex] = nil end
                    if objectiveState then bc:resetSeadMissionSlot(slotIndex, ownerSide, activationIdentity)
                    else bc:resetSeadMissionSlot(slotIndex) end
                    return false
                end
                return true
            end
            if objectiveState then return bc:isSeadMissionSlotContinuing(slotIndex, ownerSide, activationIdentity) end
            return bc:isSeadMissionSlotContinuing(slotIndex)
        end
    }
    if objectiveState then
        mission.side = ownerSide
        mission.missionType = "SEAD"
        mission.objectiveState = objectiveState
        mission.objectiveSlotIndex = slotIndex
    end
    mc:trackMission(mission)
end

if GlobalSettings.pvpEnabled then
    for ownerSide = coalition.side.RED, coalition.side.BLUE do
        for slotIndex = 1, bc.seadMissionMaxSlots do
            RegisterDirectorSeadMission(slotIndex, ownerSide)
        end
    end
else
    for slotIndex = 1, bc.seadMissionMaxSlots do
        RegisterDirectorSeadMission(slotIndex)
    end
end


else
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


end
-- End national sead descriptors.
-- National Dead descriptors.
if GlobalSettings.pvpEnabled == true then
	mc:registerDeadMissions(coalition.side.RED)
	mc:registerDeadMissions(coalition.side.BLUE)
else
mc:registerDeadMissions()
end
-- End national dead descriptors.





timer.scheduleFunction(function(_, time)
	if GlobalSettings.pvpEnabled == true then
		local now = timer.getAbsTime()
		local hasMission = false
		for ownerSide = coalition.side.RED, coalition.side.BLUE do
			if generateCaptureMission(ownerSide, now) then hasMission = true end
		end
		if hasMission then return time+300 else return time+120 end
	end
	if generateCaptureMission() then
		return time+300
	else
		return time+120
	end
end, {}, timer.getTime() + 20)

timer.scheduleFunction(function(_, time)
	if GlobalSettings.pvpEnabled == true then
		local hasMission = false
		for ownerSide = coalition.side.RED, coalition.side.BLUE do
			if generateAttackMission(nil, ownerSide) then hasMission = true end
		end
		if hasMission then return time+300 else return time+120 end
	end
	if generateAttackMission() then
		return time+300
	else
		return time+120
	end
end, {}, timer.getTime() + 35)

timer.scheduleFunction(function(_, time)
	if GlobalSettings.pvpEnabled == true then
		local now
		for ownerSide = coalition.side.RED, coalition.side.BLUE do
			local owner = bc.objectivesBySide[ownerSide]
			local state = owner.attackMissions
			local third = state.slots[3]
			local previousActivation, previousTarget = third.activation, third.targetZone
			if not previousTarget then
				local director = Director:getForSide(ownerSide)
				if now == nil then now = timer.getAbsTime() end
				local demand = director:hasBlueThirdAttackDemand(now)
				if demand and bc.objectivesBySide[ownerSide] == owner and owner.attackMissions == state
					and state.slots[3] == third and third.activation == previousActivation and third.targetZone == previousTarget then
					local generated = generateAttackMission(true, ownerSide, director, now)
					local activation, target = third.activation, third.targetZone
					if generated and activation and activation ~= previousActivation and target ~= nil
						and bc.objectivesBySide[ownerSide] == owner and owner.attackMissions == state and state.slots[3] == third
						and activation.ownerSide == ownerSide and activation.role == 'ATTACK' and activation.targetZone == target then
						checkAndGenerateCASMission(ownerSide, time)
						if bc.objectivesBySide[ownerSide] == owner and owner.attackMissions == state and state.slots[3] == third
							and third.activation == activation and third.targetZone == target and activation.ownerSide == ownerSide
							and activation.role == 'ATTACK' and activation.targetZone == target then
							generateSEADMission(ownerSide)
						end
						if bc.objectivesBySide[ownerSide] == owner and owner.attackMissions == state and state.slots[3] == third
							and third.activation == activation and third.targetZone == target and activation.ownerSide == ownerSide
							and activation.role == 'ATTACK' and activation.targetZone == target then
							checkAndGenerateRunwayMissions(time, ownerSide)
						end
					end
				end
			end
		end
		return time+30
	end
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
	if GlobalSettings.pvpEnabled == true then
		local hasMission = false
		for ownerSide = coalition.side.RED, coalition.side.BLUE do
			if generateSEADMission(ownerSide) then hasMission = true end
		end
		if hasMission then return time+300 else return time+120 end
	end
	if generateSEADMission() then
		return time+300
	else
		return time+120
	end
end, {}, timer.getTime() + 120)
timer.scheduleFunction(function(_, time)
	if GlobalSettings.pvpEnabled == true then
		local hasMission = false
		for ownerSide = coalition.side.RED, coalition.side.BLUE do
			if generateDEADMission(ownerSide) then hasMission = true end
		end
		if hasMission then return time+300 else return time+120 end
	end
	if generateDEADMission() then
		return time+300
	else
		return time+120
	end
end, {}, timer.getTime() + 140)
timer.scheduleFunction(function(_, time)
	if GlobalSettings.pvpEnabled == true then
		local hasMission = false
		for ownerSide = coalition.side.RED, coalition.side.BLUE do
			if checkAndGenerateCASMission(ownerSide, time) then hasMission = true end
		end
		if hasMission then return time+300 else return time+120 end
	end
	if checkAndGenerateCASMission() then
		return time+300
	else
		return time+120
	end
end, {}, timer.getTime() + 180)
timer.scheduleFunction(function(_, time)
	if GlobalSettings.pvpEnabled == true then
		local hasMission = false
		for ownerSide = coalition.side.RED, coalition.side.BLUE do
			if checkAndGenerateReconMissionV2(ownerSide, time) then hasMission = true end
		end
		if hasMission then return time+300 else return time+120 end
	end
	if checkAndGenerateReconMissionV2() then
		return time+300
	else
		return time+120
	end
end, {}, timer.getTime() + 200)
timer.scheduleFunction(function(_, time)
	if GlobalSettings.pvpEnabled == true then
		local redActive = generateSupplyMission(coalition.side.RED)
		local blueActive = generateSupplyMission(coalition.side.BLUE)
		if redActive or blueActive then return time+300 end
		return time+120
	end
	if generateSupplyMission() then
		return time+300
	else
		return time+120
	end
end, {}, timer.getTime() + 60)
timer.scheduleFunction(function(_,time)
   if GlobalSettings.pvpEnabled == true then
        checkAndGenerateCAPMission(time)
        return math.min(bc.objectivesBySide[coalition.side.RED].capMissions.nextGenerationAt,
            bc.objectivesBySide[coalition.side.BLUE].capMissions.nextGenerationAt)
   end
   if checkAndGenerateCAPMission() then
		return time+300
	else
		return time+120
	end
end, {}, timer.getTime() + 480)
timer.scheduleFunction(function(_,time)
    if GlobalSettings.pvpEnabled == true then
        if checkAndGenerateRunwayMissions(time) then return time+300 else return time+120 end
    end
    if checkAndGenerateRunwayMissions() then
        return time+300
    else
        return time+120
    end
end,{},timer.getTime()+210)
mc:init()
----------------------- FLAGS --------------------------


buildingCache = buildingCache or {}
for _, z in ipairs(bc:getZones()) do
	local c = CustomZone:getByName(z.zone)
	if c then c:getZoneBuildings() end
end

----------------------- END OF FLAGS --------------------------

airbaseStatics = {
	["Al Khatim"] = {"Khatimammo", "Khatimfuel", "Khatimtent1", "Khatimtent2", "Khatimtent3", "Khatimtent4", "Khatimcommand", "Khatimwind"},
    ["Al Huti"] = {"Hutiammo", "FHutifuel", "Hutitent1", "Hutitent2", "Hutitent3", "Hutitent4", "Huticommand", "Hutiwind"},
    ["Al Dahid"] = {"Dahidammo", "Dahidfuel", "Dahidtent1", "Dahidtent2", "Dahidtent3", "Dahidtent4", "Dahidcenter", "Dahidwind"},
    ["Radio Tower"] = {"Radioammo", "Radiofuel", "Radiotent1", "Radiotent2", "Radiotent3", "Radiotent4", "Radiocenter", "Radiowind"},
    ["FARP Delta"] = {"Deltaoammo", "Deltaofuel", "Deltatent1", "Deltatent2", "Deltatent3", "Deltatent4", "Deltaommand", "Deltawind"},
    ["Factory"] = {"Factoryammo", "Factoryfuel", "Factorytent1", "Factorytent2", "Factorytent3", "Factorytent4", "Factorycomand", "Factorywind"},
    ["FARP Golf"] = {"Farpgolfammo", "Farpgolffuel", "Farpgolftent1", "Farpgolftent2", "Farpgolftent3", "Farpgolftent4", "Farpgolfcommand", "Farpgolfwind"},
    ["FARP Echo"] = {"FarpEchoammo", "FarpEchofuel", "FarpEchotent1", "FarpEchotent2", "FarpEchotent3", "FarpEchotent4", "FarpEchocommand", "FarpEchowind"},
    ["FARP Sunny"] = {"Sunnyammo", "Sunnyfuel", "Sunnytent1", "Sunnytent2", "Sunnytent3", "Sunnytent4", "Sunnycommand", "Sunnywind"},
    ["Ramp-Kongo"] = {"Kongoammo", "Kongofuel", "Kongotent1", "Kongotent2", "Kongotent3", "Kongotent4", "Kongocommand", "Kongowind"},
    ["Foxtrot"] = {"Foxtrotammo", "Foxtrotfuel", "Foxtrottent1", "Foxtrottent2", "Foxtrottent3", "Foxtrottent4", "Foxtrotcommand", "Foxtrotwind"},
    ["FARP Khamets"] = {"Khametsammo", "Khametsfuel", "Khametstent1", "Khametstent2", "Khametstent3", "Khametstent4", "Khametscommand", "Khametswind"},
    ["Samathe"] = {"Samatheammo", "Samathefuel", "Samathetent1", "Samathetent2", "Samathetent3", "Samathetent4", "Samathecommand", "Samathewind"},
	["Paregaan"] = {"Paregaanammo", "Paregaanfuel", "Paregaantent1", "Paregaantent2", "Paregaantent3", "Paregaantent4", "Paregaancommand", "Paregaanwind"},
	["Moradi"] = {"Moradiammo", "Moradifuel", "Moraditent1", "Moraditent2", "Moraditent3", "Moraditent4", "Moradicommand", "Moradiwind"},
	["Charlie"] = {"Charlieammo", "Charliefuel", "Charlietent1", "Charlietent2", "Charlietent3", "Charlietent4", "Charliecommand", "Charliewind"},
	["Alpha"] = {"Alphaammo", "Alphafuel", "Alphatent1", "Alphatent2", "Alphatent3", "Alphatent4", "Alphacommand", "Alphawind"},

}

env.info("ZoneSetup: is completed!")
