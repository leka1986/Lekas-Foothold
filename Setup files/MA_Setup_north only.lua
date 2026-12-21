env.info("Mission Setup : is loading.")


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

upgrades = {
	redships = {
		blue = {'Hazzard Perry', 'Hazzard Perry', 'Hazzard Perry'},
		red = {'Molniya', 'Molniya', 'Molniya', 'Rezky', 'Rezky', 'Neustrashimy', 'Neustrashimy', 'Moskva'}
	},
	blueships = {
		blue = {'Hazzard Perry'},
		red = {'Moskva'}
	},
	airfield1 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red SAM SHORAD SA-19', 'Red SAM AAA','Red SAM AAA 2', 'Red SAM SHORAD SA-19', 'Red Armour Group 2', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8'}
	},
	ElGoraUpgrade = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red Armour Group', 'Red SAM AAA', 'Red Armour Group 2','Red SAM AAA 2', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8', 'El Gora Command Center'}
	},
	airfield2 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red Armour Group', 'Red Armour Group 3','Red SAM SHORAD SA-19','Red SAM AAA', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-19', 'Red SAM AAA 2', 'Red SAM AAA 5', 'Red SAM AAA 6'}
	},
	airfield2Ismailiyah = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Red SAM AAA', 'Red Armour Group', 'Red Armour Group 3', 'Red SAM AAA 2','Al Ismailiyah Fuel Tank', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-8','Al Ismailiyah HQ bulding', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-19'}
	},
	airfieldBen = {
		blue = {{ n = 'Blue SAM NASAMS', p = true }},
		red = {'Enemy ground forces', 'Red Armour Group', 'Red Armour Group 3', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-19'}
	},
	airfield2hat = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'FixedredInfantry1-1', 'Red SAM SHORAD SA-8', 'Red Armour Group', 'Red Armour Group 3', 'Red SAM AAA', 'Red SAM SHORAD SA-8', 'Red SAM AAA 2', 'Red SAM SHORAD SA-19', 'Kedem Fuel tanks', 'Kedem Fuel tanks 2','Kedem Fuel tanks 3','Kedem Fuel tanks 4','Manpad Fixed Kedem'}
	},
	airfield3 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard', 'Blue SAM HAWK'},
		red = {'Enemy ground forces', 'Red SAM AAA', 'Red Armour Group 2', 'Red Armour Group 3','Red SAM SHORAD SA-19','Red SAM SHORAD SA-15', 'Red SAM AAA 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-15'}
	},
	airfield3nevatim = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard', 'Blue SAM HAWK'},
		red = {'Enemy ground forces', 'Red SAM AAA', 'Red Armour Group 2', 'Red Armour Group 3','Red SAM SHORAD SA-15','Red SAM SHORAD SA-19', 'Red SAM AAA 2', 'Nevatim Command Center', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-15'}
	},
	Melez = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS', 'Blue SAM PATRIOT'},
		red = {'Enemy ground forces', 'Melez Ammo Depo', 'Red Armour Group', 'Red Armour Group 3', 'Red SAM SHORAD SA-19', 'Red SAM AAA','Red SAM SHORAD SA-15', 'Melez HQ bulding','Red SAM AAA 2', 'Red SAM SHORAD SA-19', 'Melez Fuel Tank', 'Red SAM SHORAD SA-15'}
	},
	airfield4 = {
		blue = {'blueInfantry','Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Enemy ground forces', 'Red Armour Group', 'Red Armour Group 3','Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-8'}
	},
	Wadi = {
		blue = {'blueInfantry','Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Enemy ground forces', 'Red Armour Group', 'Red Armour Group 3', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-8','Red SAM SHORAD SA-15', 'Wadi Al Jandali main building', 'Red SAM SHORAD SA-8', 'Wadi Al Jandali Com tower'}
	},
	RamonAirbase = {
		blue = {'blueInfantry','Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Enemy ground forces','Ramon Airbase Training Center','Red SAM SHORAD SA-15', 'Red SAM AAA', 'Red Armour Group 2', 'Red Armour Group 3', 'Ramon Airbase HQ bulding','Red SAM SHORAD SA-8', 'Red SAM AAA 2', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-8'}
	},
	Baluza = {
		blue = {'blueInfantry','Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Enemy ground forces','Red Armour Group', 'Red Armour Group 3', 'Red SAM AAA','Red SAM SHORAD SA-15','Red SAM SHORAD SA-8', 'Red SAM AAA 2', 'Baluza HQ', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-8'}
	},
	startbase = {
		blue = {'blueInfantry', { n = 'Blue SAM NASAMS', p = true }},
		red = {'Enemy ground forces', 'Red SAM AAA','Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-8','Red SAM AAA 2', 'Red Armour Group 2', 'Red Armour Group 3', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-8'}
	},
	startbase2 = {
		blue = {'blueInfantry', 'Blue Armor Modern', { n = 'Blue SAM NASAMS', p = true }},
		red = {'Enemy ground forces', 'Red Armour Group', 'Red Armour Group 3', 'Red SAM AAA 2','Red SAM SHORAD SA-15', 'Red SAM AAA', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-8'}
	},

	sam1bravo = {
        blue = {'Blue SAM NASAMS', 'blueInfantry'},
        red = {'Red SAM AAA', 'Red SAM AAA', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8', 'Red SAM SA-2'}
    },
	sam1delta = {
        blue = {'Blue SAM NASAMS', 'blueInfantry'},
        red = {'Red SAM AAA', 'Red SAM AAA', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15', 'Red SAM SA-2'}
    },

	  sam2echo = {
        blue = {'Blue SAM AAA Gepard'},
        red = {'Red SAM AAA', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19' ,'Red SAM SHORAD SA-19'}
    },

	  sam3alpha = {
        blue = {{ n = 'Blue SAM NASAMS', p = true }, 'Blue SAM HAWK'},
        red = {'Red SAM SHORAD SA-19', 'Red SAM SA-6'}
    },
	 sam3foxtrot = {
        blue = {'blueInfantry'},
        red = {'Red SAM AAA', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
    },
    sam4hotel = {
        blue = {'Blue SAM AAA Gepard'},
        red = {'Red SAM AAA', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
    },
    sam4golf = {
        blue = {'Blue SAM AAA Gepard'},
        red = {'Red SAM AAA', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
    },
    sam4echo = {
        blue = {'Blue SAM AAA Gepard'},
        red = {'Red SAM AAA Fixed Echo'}
    },
    sam5juliett = {
        blue = {},
        red = {'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-15'}
    },
	 sam5missileFactory = {
        blue = {'Blue SAM NASAMS', 'Blue SAM AAA Gepard'},
        red = {'Fixed-Scuds','Fixed Missile Factory Units', 'Red SAM SA-11','missilefactory2','missilefactory1'}
    },
    sam5Charlie = {
        blue = {'Blue SAM NASAMS'},
        red = {'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8', 'Red SAM SA-11'}
    },
    sam6india = {
        blue = {},
        red = {{ n = "Red SAM SA-5", p = true }, 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-15'}
	},
	farp1 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red SAM SHORAD SA-8', 'Red Armour Group', 'Red Armour Group 3', 'Red SAM SHORAD SA-8'}
	},
	Alpha = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Alpha Container', 'Alpha Fuel Tank', 'Alpha Fuel Tank 2', 'Red SAM AAA 2', 'Red SAM SHORAD SA-8', 'Enemy ground forces', 'Red SAM AAA', 'Red Armour Group', 'Red Armour Group 3', 'Red SAM SHORAD SA-8'}
	},
	farp2 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red SAM AAA', 'Red Armour Group', 'Red Armour Group 3', 'Red SAM SHORAD SA-19', 'Red SAM AAA 2', 'Red SAM SHORAD SA-19'}
	},
	farp3 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Enemy ground forces', 'Red SAM AAA', 'Red SAM SHORAD SA-15', 'Red Armour Group 2', 'Red Armour Group 3', 'Red SAM AAA 2', 'Red SAM AAA 5','Red SAM AAA 6'}
	},
	farp32 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Enemy ground forces', 'Red SAM AAA', 'Red SAM SHORAD SA-15', 'Red Armour Group 2', 'Red Armour Group 3', 'Red SAM AAA 2', 'Red SAM SHORAD SA-15'}
	},
	Charlie = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Enemy ground forces','Red SAM AAA', 'Charlie supplies 2', 'Red SAM SHORAD SA-8', 'Red SAM AAA 2', 'Red Armour Group 2', 'Red Armour Group 3', 'Charlie supplies', 'Red SAM SHORAD SA-8'}
	},
	mission1 = {
		blue = {'blueInfantry', 'Blue Armor Modern'},
		red = {'Ground Armour Fixed Mining', 'Mining Facility outpost', 'Red SAM AAA Fixed Mining', 'Manpad Fixed Mining',
	'Mining Facility Command Center'}
	},
	
	mission1Ammo = {
		blue = {'blueInfantry', 'Blue Armor Modern'},
		red = {'Red SAM SA-11','Scuds Ammunition Depo Fixed', 'Ammunition Depo','Ammunition Depo 2', 'Red SAM SHORAD SA-15','Ammunition Depo 3', 'Ammunition Depo Storage', 'T-62M Ammunition Depo Fixed', 'Ammo Trucks Ammunition Depo', 'Red SAM AAA Ammunition Depo Fixed'}
	},
	
	TankFactory = {
		blue = {'blueInfantry', 'Blue Armor Modern'},
		red = {'Tank Factory-T62M', 'Red SAM AAA Fixed TankFactory', 'Tank factory HQ', 'Tank Factory', 'Tank Factory outpost',
		'Tank Factory Troops garage', 'Tank Factory Command Center', }
	},
	mission2InsurgentCamp = {
		blue = {'blueInfantry', 'Blue Armor Modern'},
		red = {'Fixed-InfantryGroup', 'Insurgent camp tent', 'Insurgent camp storage', 'Fixed-InfantryGroup-2-Manpad', 'Insurgent camp tent 2', 'Insurgent camp outpost', 'Fixed-Zu23', 'Fixed-Art'}
	
	},
	mission3 = {
		blue = {'blueInfantry', 'Blue Armor Modern'},
		red = {'Russian Tanks T-72B Fixed', 'Russian T62-M Fixed', 'Fixed-redInfantry2', 'Secret Tech Bulding', 'Secret Tech Bulding 2', 'Secret Tech Command Center', 'Secret Tech building HQ', 'Secret Tech Factory','Fixed-redInfantry-Manpad'}
			  
	},

	mission3chemsite = {
		blue = {'blueInfantry', 'Blue Armor Modern'},
		red = {'Chemsite Infantry Group Fixed','Special Manpad Chemsite Fixed', 'Chemsite Armoured group Fixed 2-T55', 'Chemical Tank 1', 'Chemical Tank 2', 'Chemical Tank 3',
		'Chemical Tank 4', 'Chemical Factory 1', 'Chemical Factory 2', 'Chemical Factory 3', 'Chemical Factory 4'}
	},
	mission4 = {
		blue = {'blueInfantry', 'Blue Armor Modern'},
		red = {'Enemy ground forces', 'Artilliary MRL FDDM Fixed', 'Artillery Factory building', 'Red Armour Group 2','Artilliary 9K57 Uragan Fixed', 'Red SAM SHORAD SA-8', 'Artilliary MLRS 9A52 Smerch Fixed'}
	},
	
	mission4fueldepo = {
		blue = {'blueInfantry', 'Blue Armor Modern'},
		red = {'FuelDepo fuel tank','Fixed-Fuel5-T55', 'FuelDepo fuel tank 2', 'Red SAM AAA Fuel', 'FuelDepo fuel tank 3', 'FuelDepo fuel tank 4', 'FuelDepo fuel tank 5', 'FuelDepo fuel tank 6', 'Pump station', 'Pump station 2', 'Pump station 3'}
	},
	portsaidFixed = {
		blue = {},
		red = {'Fixed-redInfantry Port Said', 'Fixed-redArmor Port Said_1', 'Fixed-redArmor Port Said', 'Naval-Group-Fixed-PortSaid'}
	},
	borjoilFixed = {
		blue = {},
		red = {'Fixed-redInfantry Borj Oil production-1', 'Fixed-redInfantry Borj Oil production', 'Borj Oil production 4', 'Borj Oil production 3', 'Borj Oil production 2', 'Borj Oil production 1',
		'Borj Oil production 5', 'Borj Oil production 6'}
	
	},
	HiddenFixed_Disabled = {
		blue = {},
		red = {'Red EWR Ramon Airbase Fixed', 'Red EWR Tech Fixed', 'Red EWR Bir Hasnah Fixed', 'Red EWR Cairo Fixed', 
		'Red EWR FARP Hotel Fixed', 'Red EWR Juliett-Mike Fixed', 'Red SAM SA-3 Fixed Hidden1', 'Red SAM SA-3 Fixed Hidden2', 
		'Red SAM SA-3 Fixed Hidden3', 'Red SAM SA-3 Fixed Hidden4', 'Red SAM SA-6 Fixed Hidden5', 'Red SAM SA-6 Fixed Hidden6', 
		'Red SAM SA-6 Fixed Hidden7', 'Red SAM SA-6 Fixed Hidden8', 'Red SAM SA-6 Fixed Hidden9'}
	},
	HiddenFixed = {
		blue = {},
		red = {'Red EWR Ramon Airbase Fixed', 'Red EWR Tech Fixed', 'Red EWR Bir Hasnah Fixed', 'Red EWR Cairo Fixed', 
				'Red EWR FARP Hotel Fixed', 'Red EWR Juliett-Mike Fixed', 'HQ Fixed'}
	}
}

flavor = {
	redcarrier = L10N:Format("SINAI_FLAVOR_ENEMY_CARRIER", 15),
	bengurion = 'WPT 1\n',
	palmahim = 'WPT \n',
	telnof = 'WPT \n',
	hatzor = 'WPT 2\n',
	kedemhatzerim = 'WPT 3\n',
	nevatim = 'WPT 4\n',
	ramonairbase = 'WPT 5\n',
	elgora = 'WPT 9\n',
	elarish = 'WPT 10\n',
	ovda = 'WPT 7\n',
	birhasanah = 'WPT 13\n',
	melez = 'WPT 12\n',
	baluza = 'WPT 14\n',
	assalihiyah = 'WPT 16\n',
	alismailiyah = 'WPT 17\n',
	kibritairbase = 'WPT 18\n',
	almansurah = 'WPT 23\n',
	azzaqaziq = 'WPT 22\n',
	inshasairbase = 'WPT 21\n',
	cairointernationalairport = 'WPT 20\n',
	wadialjandali = 'WPT 19\n',
	cairowest = 'WPT 28\n',
	benisuef = 'WPT 30\n',
	gebelelbasur = 'WPT 27\n',
	komawshim = 'WPT 29\n',
	birmaairbase = 'WPT 24\n',
	farpalpha = 'WPT 6\n',
	farpbravo = 'WPT 8\n',
	farpcharlie = 'WPT 11\n',
	
	miningfacility = L10N:Get("SINAI_FLAVOR_KNEEBOARD_COORDS"),
	insurgentcamp = L10N:Get("SINAI_FLAVOR_INSURGENT_CAMP"),
	secrettechfacility = L10N:Get("SINAI_FLAVOR_SECRET_TECH_FACILITY"),
	fueldepo = L10N:Get("SINAI_FLAVOR_FUEL_DEPOT"),
	ammonitiondepo = L10N:Get("SINAI_FLAVOR_AMMUNITION_DEPOT"),
	tankfactory = L10N:Get("SINAI_FLAVOR_TANK_FACTORY"),
	chemsite = L10N:Get("SINAI_FLAVOR_CHEMICAL_SITE"),
	artilleryfactory = L10N:Get("SINAI_FLAVOR_KNEEBOARD_COORDS"),
	missilefactory = L10N:Get("SINAI_FLAVOR_MISSILE_FACTORY"),
	portsaid = L10N:Get("SINAI_FLAVOR_PORT_SAID"),
	borjoil = L10N:Get("SINAI_FLAVOR_BORJ_OIL"),
	
	
	
	samalpha = L10N:Get("SINAI_FLAVOR_FRIENDLY_SAM"),
	sambravo = L10N:Format("SINAI_FLAVOR_RED_SAM_SHORAD", "SA-2"),
	samcharlie = L10N:Format("SINAI_FLAVOR_RED_SAM_SHORAD", "SA-11"),
	samdelta = L10N:Format("SINAI_FLAVOR_RED_SAM_SHORAD", "SA-2"),
	samecho = L10N:Format("SINAI_FLAVOR_RED_SAM_SHORAD", "SA-3"),
	samfoxtrot = L10N:Format("SINAI_FLAVOR_RED_SAM_SHORAD", "SA-6"),
	samgolf = L10N:Format("SINAI_FLAVOR_RED_SAM_SHORAD", "SA-10"),
	samhotel = L10N:Format("SINAI_FLAVOR_RED_SAM_SHORAD", "SA-10"),
	samindia = L10N:Format("SINAI_FLAVOR_RED_SAM_SHORAD", "SA-5"),
	Juliett = L10N:Format("SINAI_FLAVOR_RED_SAM_SHORAD", "SA-10")

}

WaypointList = {
    ["Ben-Gurion"] = ' (1)',
    Hatzor = ' (2)',
    ["Kedem-Hatzerim"] = ' (3)',
    Nevatim = ' (4)',
    ["Ramon Airbase"] = ' (5)',
    ["FARP-Alpha"] = ' (6)',
    Ovda = ' (7)',
    ["FARP-Bravo"] = ' (8)',
    ["El Gora"] = ' (9)',
    ["El Arish"] = ' (10)',
    ["FARP-Charlie"] = ' (11)',
    Melez = ' (12)',
    ["Bir Hasanah"] = ' (13)',
    Baluza = ' (14)',
    ["Red Carrier"] = ' (15)',
    ["As Salihiyah"] = ' (16)',
    ["Al Ismailiyah"] = ' (17)',
    ["Kibrit Air Base"] = ' (18)',
    ["Wadi al Jandali"] = ' (19)',
    ["Cairo International Airport"] = ' (20)',
    ["Inshas Airbase"] = ' (21)',
    ["AzZaqaziq"] = ' (22)',
    ["Al Mansurah"] = ' (23)',
    ["Birma Air Base"] = ' (24)',
    ["Jiyanklis Air Base"] = ' (25)',
    ["Borg El Arab International Airport"] = ' (26)',
    ["Gebel El Basur Air Base"] = ' (27)',
    ["Cairo West"] = ' (28)',
    ["Kom Awshim"] = ' (29)',
    ["Beni Suef"] = ' (30)',
}

FootholdSaveBaseName = (Era == 'Vietnam') and 'FootHold_SI_North_v0.1_Vietnam' or ((Era == 'Coldwar') and 'FootHold_SI_North_v0.1_Coldwar' or 'FootHold_SI_North_v0.1_Modern')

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
	['Neustrashimy']   	= 'Molniya',
	['Moskva']   		= 'Grisha',
	['Rezky']   		= 'Grisha',
	['Red Armour Group']   = 'Red Armor Group6',
	['Red Armour Group 2']   = 'Red Armor Group7',
	['Red Armour Group 3']  = 'Red Armor Group8',
	['Red Armour Group 4'] = Era == 'Coldwar' and 'Red Armor Group9' or nil,
	['blueHAWK']  = 'blueHAWK Coldwar',
	['bluePD']  = 'bluePD_CW',
	['bluePD 2']  = 'blueHAWK Coldwar',
	['Blue Armor Modern']  = 'Blue Armor Coldwar',
	['Blue Armor Coldwar']  = 'Blue Armor Coldwar',

}

local vnSwap = {
	['Blue Armor Coldwar'] = 'Blue Armor Vietnam',
	['Enemy Task forces'] = 'Enemy task forces Vietnam',
	['Enemy ground forces'] = 'Enemy ground forces Vietnam',
	['Molniya'] = 'MissileBoat',
	['Rezky'] = 'MissileBoat',
	['Neustrashimy'] = 'MissileBoat',
	['Grisha'] = 'FacLa',
	['SpeedBoats'] = 'MissileBoat',
	['Moskva'] = 'MissileBoat',
	['Red Armour Group'] = 'Red Armor Group Vietnam 1',
	['Red Armour Group 2'] = 'Red Armor Group Vietnam 2',
	['Red Armour Group 3'] = 'Red Armor Group Vietnam 3',
	['Red Armour Group 4'] = 'Red Armor Group Vietnam 4',
	['Red Armor Group'] = 'Red Armor Group Vietnam 1',
	['Red Armor Group6'] = 'Red Armor Group Vietnam 1',
	['Red Armor Group7'] = 'Red Armor Group Vietnam 2',
	['Red Armor Group8'] = 'Red Armor Group Vietnam 3',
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
	"Red SAM AAA 5",
	"Red SAM AAA 6",
	"Red SAM AAA 7",
	"Red SAM AAA 8",
	"Red SAM AAA 9",
	"Red SAM AAA 10",
	"Red SAM AAA 3",
	"Red SAM AAA 4",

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
	"Blue SAM NASAMS",
	"Blue SAM AAA Gepard",
	"Blue SAM HAWK",
	"Blue SAM SHORAD Avenger",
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

CustomSamSpawnSlots = {
	["SAM-Echo"] = true,
	["SAM-Foxtrot"] = true,
	["SAM-Golf"] = true,
	["SAM-Hotel"] = true,
	["SAM-India"] = true,
	["MissileFactory"] = true,
}

ZoneSizeExclusions = {
	small = { "pantsir","tor m2" },
	shoradsmall = { "pantsir","tor m2", "sa-15", "sa-19"},
	medium = { "sa-10", "sa-11","pantsir"},
}

RandomUpgradeTemplates = {
	small = { sam = 0, shorad = {0,2}, aaa = {0,2}, ground = {0,3}, armor = {0,2}, arty = {0,2}, total = {3,6}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 20, ["Red SAM SHORAD Tor M2"] = 20 } },
	smallmedium = { sam = 0, shorad = {0,3}, aaa = {0,2}, ground = {0,3}, armor = {0,3}, arty = {0,2}, total = {4,7}, flakChance = 12, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 30, ["Red SAM SHORAD Tor M2"] = 30 } },
	medium = { sam = {0,1}, shorad = {0,3}, aaa = {0,3}, ground = {0,3}, armor = {0,3}, arty = {0,3}, total = {4,9}, flakChance = 15, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 40, ["Red SAM SHORAD Tor M2"] = 40 } },
	mediumbig = { sam = {0,1}, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 30, flakSecondChance = 5, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 50, ["Red SAM SHORAD Tor M2"] = 50 } },
	big = { sam = {0,1}, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 35, flakSecondChance = 8, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
	bigsam = { sam = 1, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 50, flakSecondChance = 30, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
	bignosam = { sam = 0, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 35, flakSecondChance = 8, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
	extrabig = { sam = {1,2}, shorad = {0,5}, aaa = {0,4}, ground = {0,4}, armor = {0,4}, arty = {0,4}, total = {7,12}, flakChance = 50, flakSecondChance = 20, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 100, ["Red SAM SHORAD Tor M2"] = 100 } },
	sam = { sam = 1, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {3,5}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
	MiningFacility = { sam = 1, shorad = 4, aaa = 0, ground = 0, armor = 0, arty = 0, total = 5, flakChance = 0, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 20, ["Red SAM SHORAD Tor M2"] = 20 } },
	maybesam = { sam = {0,1}, shorad = {1,2}, aaa = 0, ground = 0, armor = 1, arty = 0, total = {2,4}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 50, ["Red SAM SHORAD Tor M2"] = 50 } },
	shorad = { sam = 0, shorad = {1,3}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {2,5}, flakChance = 0, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 30, ["Red SAM SHORAD Tor M2"] = 30 } },
	shoradsmall = { sam = 0, shorad = {1,3}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {2,5}, flakChance = 0, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 50, ["Red SAM SHORAD Tor M2"] = 50 } },
	sam2 = { sam = 1, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = {0,1}, arty = 0, total = {5,6}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 30, ["Red SAM SHORAD Tor M2"] = 30 } },
	samspecial = { sam = 3, shorad = {1,4}, aaa = {1,3}, ground = 0, armor = 0, arty = 0, total = {5,9}, flakChance = 25, flakSecondChance = 8, flakMax = 2 },
}

RandomUpgradeTemplatesBlue = {
	small = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = 2 },
	smallmedium = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = 2 },
	medium = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {2,3} },
	mediumbig = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {2,3} },
	big = { sam = {0,1}, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
	extrabig = { sam = {0,1}, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
	bignosam = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
	sam = { sam = {0,1}, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {4,4} },
	sam2 = { sam = {0,1}, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {4,4} },
	samspecial = { sam = {0,1}, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {4,4} },
}

RandomGroundGroups = true
RandomBlueGroups = true
AllowScriptedSupplies = AllowScriptedSupplies ~= false

bc = BattleCommander:new(filepath, 10, 60)

-- BEGIN MEASURED SUBZONE ROADS
bc.subZoneRoads = {
    ["Al Ismailiyah"] = {
        [1] = { [5] = 1, [7] = 3 },
        [2] = { [7] = 3 },
        [3] = { [7] = 3 },
        [4] = { [5] = 3, [6] = 3, [7] = 1 },
        [5] = { [1] = 1, [4] = 3, [6] = 3, [7] = 3 },
        [6] = { [4] = 3, [5] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [5] = 3 },
    },
    ["Al Mansurah"] = {
        [1] = { [5] = 1, [6] = 3, [7] = 1, [10] = 3, [12] = 1 },
        [2] = { [1] = 1, [3] = 1, [5] = 1, [6] = 3, [11] = 3, [12] = 1 },
        [3] = { [1] = 1, [2] = 1, [4] = 3, [7] = 3, [9] = 3, [10] = 3 },
        [4] = { [3] = 3, [8] = 3, [9] = 3 },
        [5] = { [1] = 1, [2] = 1, [6] = 1, [10] = 1 },
        [6] = { [1] = 3, [2] = 3, [5] = 1, [11] = 3, [12] = 1 },
        [7] = { [1] = 1, [3] = 3 },
        [8] = { [4] = 3, [9] = 3 },
        [9] = { [3] = 3, [4] = 3, [8] = 3 },
        [10] = { [1] = 3, [3] = 3, [5] = 1, [11] = 3, [12] = 3 },
        [11] = { [2] = 3, [6] = 3, [10] = 3 },
        [12] = { [1] = 1, [2] = 1, [6] = 1, [10] = 3 },
    },
    ["AmmonitionDepo"] = false,
    ["ArtilleryFactory"] = {
        [1] = { [3] = 3 },
        [2] = { [5] = 3 },
        [3] = { [1] = 3, [5] = 3 },
        [5] = { [2] = 3, [3] = 3 },
    },
    ["As Salihiyah"] = {
        [1] = { [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [2] = { [1] = 3, [3] = 3 },
        [3] = { [1] = 3, [2] = 3 },
        [4] = { [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 1 },
        [5] = { [1] = 3, [4] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [6] = { [1] = 3, [4] = 3, [5] = 3, [7] = 1, [9] = 3, [10] = 3 },
        [7] = { [1] = 3, [4] = 3, [6] = 1, [8] = 3, [9] = 1, [10] = 3 },
        [8] = { [1] = 3, [3] = 1, [4] = 3, [5] = 3, [7] = 3, [9] = 3, [10] = 3 },
        [9] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 3, [10] = 1 },
        [10] = { [1] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1 },
    },
    ["AzZaqaziq"] = {
        [1] = { [4] = 3, [8] = 3, [9] = 1, [10] = 3 },
        [2] = { [4] = 3, [6] = 1, [7] = 1, [8] = 3, [9] = 1, [10] = 1, [11] = 1, [12] = 1 },
        [3] = { [5] = 1, [6] = 1, [10] = 1, [11] = 3, [12] = 1 },
        [4] = { [1] = 3, [2] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [5] = { [3] = 1, [6] = 1, [10] = 1 },
        [6] = { [3] = 1, [5] = 1, [11] = 1 },
        [7] = { [2] = 1, [4] = 3, [8] = 3, [9] = 1, [10] = 3 },
        [8] = { [1] = 3, [2] = 3, [4] = 3, [6] = 1, [7] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [9] = { [1] = 1, [2] = 1, [4] = 3, [7] = 1, [8] = 3, [10] = 3, [11] = 1 },
        [10] = { [1] = 3, [2] = 1, [3] = 1, [5] = 1, [7] = 3, [8] = 3, [9] = 3, [11] = 1 },
        [11] = { [3] = 3, [6] = 1, [8] = 3, [10] = 1 },
        [12] = { [3] = 1 },
    },
    ["Baluza"] = {
        [1] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [10] = 3, [12] = 3 },
        [2] = { [3] = 1, [8] = 1, [12] = 1 },
        [3] = { [1] = 3, [2] = 1, [4] = 1, [5] = 3, [7] = 3, [9] = 3, [10] = 3, [12] = 3 },
        [4] = { [1] = 3, [3] = 1, [5] = 1, [6] = 1, [9] = 3, [10] = 3, [12] = 3 },
        [5] = { [1] = 3, [3] = 3, [4] = 1, [6] = 1, [9] = 3, [10] = 3, [12] = 3 },
        [6] = { [1] = 3, [4] = 1, [5] = 1, [8] = 1 },
        [7] = { [1] = 3, [3] = 3, [9] = 3, [10] = 3, [12] = 3 },
        [8] = { [2] = 1, [5] = 1, [6] = 1, [9] = 3, [10] = 3 },
        [9] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3 },
        [10] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3 },
        [12] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [7] = 3 },
    },
    ["Ben-Gurion"] = {
        [1] = { [2] = 3, [3] = 3 },
        [2] = { [1] = 3, [3] = 3 },
        [3] = { [1] = 3, [2] = 3 },
    },
    ["Beni Suef"] = {
        [1] = { [3] = 3, [9] = 3 },
        [2] = { [5] = 3, [7] = 3, [12] = 3 },
        [3] = { [1] = 3, [9] = 3 },
        [4] = { [6] = 3, [8] = 1 },
        [5] = { [2] = 3, [6] = 1, [7] = 3, [12] = 1 },
        [6] = { [4] = 3, [5] = 1 },
        [7] = { [2] = 3, [5] = 3, [8] = 1, [11] = 1, [12] = 3 },
        [8] = { [4] = 1, [7] = 1 },
        [9] = { [1] = 3, [3] = 3 },
        [11] = { [7] = 1 },
        [12] = { [2] = 3, [5] = 1, [7] = 3 },
    },
    ["Bir Hasanah"] = {
        [1] = { [2] = 3, [4] = 1 },
        [2] = { [1] = 3, [3] = 1, [7] = 3 },
        [3] = { [2] = 1, [6] = 1, [7] = 3 },
        [4] = { [1] = 1, [5] = 1 },
        [5] = { [4] = 1 },
        [6] = { [7] = 1 },
        [7] = { [2] = 3, [3] = 3, [6] = 3 },
    },
    ["Birma Air Base"] = {
        [1] = { [3] = 1 },
        [2] = { [3] = 3, [4] = 3, [6] = 3, [9] = 1 },
        [3] = { [1] = 1, [2] = 3, [4] = 3, [6] = 3, [12] = 3 },
        [4] = { [2] = 3, [3] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [5] = { [4] = 3, [6] = 1, [8] = 1, [10] = 1 },
        [6] = { [2] = 3, [3] = 3, [5] = 1, [7] = 3, [10] = 3, [11] = 1 },
        [7] = { [4] = 3, [6] = 3, [8] = 3, [9] = 3, [11] = 1 },
        [8] = { [4] = 3, [5] = 1, [7] = 3, [9] = 1 },
        [9] = { [2] = 1, [4] = 3, [7] = 3, [8] = 1, [10] = 3, [11] = 3 },
        [10] = { [4] = 3, [5] = 1, [6] = 3, [9] = 3, [11] = 1 },
        [11] = { [4] = 3, [6] = 1, [7] = 1, [9] = 3, [10] = 1 },
        [12] = { [3] = 3, [4] = 3 },
    },
    ["Borg El Arab International Airport"] = {
        [1] = { [3] = 3, [5] = 1, [6] = 3 },
        [2] = { [10] = 3, [11] = 3 },
        [3] = { [1] = 3, [5] = 1, [6] = 3 },
        [4] = { [6] = 1, [11] = 3 },
        [5] = { [1] = 1, [3] = 1, [6] = 3 },
        [6] = { [1] = 3, [3] = 3, [4] = 1, [5] = 3 },
        [7] = { [10] = 3, [11] = 1 },
        [8] = { [9] = 1 },
        [9] = { [8] = 1 },
        [10] = { [2] = 3, [7] = 3, [11] = 3 },
        [11] = { [2] = 3, [4] = 3, [7] = 1, [10] = 3 },
    },
    ["Borj Oil production Site"] = {
        [1] = { [3] = 3, [4] = 3, [5] = 1 },
        [2] = { [3] = 3, [4] = 3, [5] = 1 },
        [3] = { [1] = 3, [2] = 3, [5] = 3 },
        [4] = { [1] = 3, [2] = 3, [5] = 3 },
        [5] = { [1] = 1, [2] = 1, [3] = 3, [4] = 3 },
    },
    ["Cairo International Airport"] = {
        [1] = { [5] = 3, [7] = 3, [9] = 1, [11] = 3, [12] = 3 },
        [2] = { [3] = 3, [6] = 3, [7] = 3 },
        [3] = { [2] = 3, [6] = 3, [7] = 3, [11] = 1 },
        [5] = { [1] = 3, [6] = 3, [7] = 3, [9] = 3, [11] = 3, [12] = 3, [13] = 3 },
        [6] = { [2] = 3, [3] = 3, [5] = 3, [7] = 3, [8] = 1, [11] = 3, [12] = 1, [13] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [11] = 3, [12] = 3, [13] = 3 },
        [8] = { [6] = 1 },
        [9] = { [5] = 3, [13] = 3 },
        [11] = { [1] = 3, [3] = 1, [5] = 3, [6] = 3, [7] = 3, [12] = 3, [13] = 3 },
        [12] = { [1] = 3, [5] = 3, [6] = 1, [7] = 3, [11] = 3, [13] = 3 },
        [13] = { [5] = 3, [6] = 3, [7] = 3, [9] = 3, [11] = 3, [12] = 3 },
    },
    ["Cairo West"] = {
        [1] = { [2] = 3, [4] = 3, [9] = 3 },
        [2] = { [1] = 3, [4] = 3, [9] = 1 },
        [3] = { [5] = 1, [10] = 3 },
        [4] = { [1] = 3, [2] = 3, [9] = 3 },
        [5] = { [3] = 1, [10] = 3 },
        [6] = { [11] = 3 },
        [7] = { [8] = 3, [12] = 1 },
        [8] = { [7] = 3, [12] = 1 },
        [9] = { [1] = 3, [2] = 1, [4] = 3 },
        [10] = { [3] = 3, [5] = 3 },
        [11] = { [6] = 3, [12] = 1 },
        [12] = { [7] = 1, [8] = 1, [11] = 1 },
    },
    ["ChemSite"] = {
        [1] = { [2] = 1, [3] = 3 },
        [2] = { [1] = 1, [3] = 1, [4] = 1 },
        [3] = { [1] = 3, [2] = 1, [4] = 3 },
        [4] = { [2] = 1, [3] = 3 },
    },
    ["El Arish"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 3, [5] = 1, [8] = 1, [9] = 1, [11] = 1 },
        [2] = { [1] = 1 },
        [3] = { [1] = 1, [2] = 1, [5] = 1, [8] = 1, [9] = 1, [11] = 1 },
        [4] = { [1] = 3 },
        [5] = { [1] = 1 },
        [7] = { [6] = 1 },
        [8] = { [1] = 1 },
        [9] = { [1] = 1 },
        [11] = { [1] = 1 },
    },
    ["El Gora"] = {
        [1] = { [5] = 3, [6] = 3, [7] = 3, [10] = 3 },
        [2] = { [3] = 3, [8] = 3, [9] = 3 },
        [3] = { [2] = 3, [8] = 3, [9] = 3 },
        [4] = { [5] = 3, [6] = 3, [7] = 3 },
        [5] = { [1] = 3, [4] = 3, [6] = 3, [7] = 3, [10] = 3 },
        [6] = { [1] = 3, [4] = 3, [5] = 3, [7] = 3, [10] = 3 },
        [7] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [10] = 3 },
        [8] = { [2] = 3, [3] = 3, [9] = 3 },
        [9] = { [2] = 3, [3] = 3, [8] = 3 },
        [10] = { [1] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1 },
    },
    ["FARP-Alpha"] = {
        [1] = { [2] = 3, [4] = 3, [6] = 3 },
        [2] = { [1] = 3, [3] = 3, [5] = 3, [6] = 1 },
        [3] = { [2] = 3, [5] = 3, [6] = 3 },
        [4] = { [1] = 3, [5] = 3, [6] = 3 },
        [5] = { [2] = 3, [3] = 3, [4] = 3 },
        [6] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3 },
    },
    ["FARP-Bravo"] = false,
    ["FARP-Charlie"] = false,
    ["FuelDepo"] = false,
    ["Gebel El Basur Air Base"] = {
        [1] = { [5] = 1, [7] = 1 },
        [2] = { [7] = 3 },
        [3] = { [5] = 3, [6] = 3, [8] = 3, [9] = 3 },
        [5] = { [1] = 1, [3] = 3, [6] = 1, [8] = 3, [10] = 3 },
        [6] = { [3] = 3, [5] = 1, [7] = 3, [8] = 3, [9] = 3 },
        [7] = { [1] = 1, [2] = 3, [6] = 3, [10] = 3 },
        [8] = { [1] = 1, [3] = 3, [5] = 3, [6] = 3, [9] = 3 },
        [9] = { [3] = 3, [6] = 3, [8] = 3 },
        [10] = { [5] = 1, [7] = 3, [9] = 1 },
    },
    ["Hatzor"] = false,
    ["Inshas Airbase"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 1, [7] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 1, [7] = 1, [8] = 3, [11] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 1, [8] = 3, [9] = 3, [11] = 3 },
        [4] = { [1] = 1, [2] = 1, [3] = 1, [6] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 1, [11] = 1, [12] = 1 },
        [5] = { [6] = 3 },
        [6] = { [4] = 1, [5] = 3 },
        [7] = { [1] = 3, [2] = 1, [4] = 1 },
        [8] = { [2] = 3, [3] = 3, [4] = 1, [7] = 1, [9] = 3, [10] = 3, [11] = 1, [12] = 1 },
        [9] = { [3] = 3, [4] = 1, [8] = 3, [11] = 3, [12] = 3 },
        [10] = { [4] = 1, [8] = 3, [11] = 1 },
        [11] = { [1] = 1, [2] = 3, [3] = 3, [4] = 1, [8] = 1, [9] = 3, [10] = 1 },
        [12] = { [4] = 1, [8] = 1, [9] = 3 },
    },
    ["InsurgentCamp"] = {
        [1] = { [2] = 1, [3] = 1, [5] = 1 },
        [2] = { [1] = 1, [4] = 3, [5] = 1 },
        [3] = { [1] = 1, [4] = 3, [5] = 1 },
        [4] = { [2] = 3, [3] = 3 },
        [5] = { [1] = 1, [2] = 1, [3] = 1 },
    },
    ["Jiyanklis Air Base"] = {
        [1] = { [2] = 3, [3] = 1, [5] = 1, [6] = 3, [8] = 3 },
        [2] = { [1] = 3, [3] = 1, [4] = 1, [5] = 3, [8] = 1 },
        [3] = { [1] = 1, [2] = 1, [4] = 3, [5] = 3, [6] = 3 },
        [4] = { [2] = 1, [3] = 3, [5] = 3, [6] = 3, [8] = 1 },
        [5] = { [1] = 1, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [8] = 3 },
        [6] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [8] = 3 },
        [8] = { [1] = 3, [2] = 1, [4] = 1, [5] = 3, [6] = 3 },
    },
    ["Kedem-Hatzerim"] = {
        [1] = { [2] = 3, [3] = 3, [6] = 1, [8] = 3, [9] = 3, [10] = 3 },
        [2] = { [1] = 3, [3] = 3, [6] = 3, [9] = 1, [10] = 3 },
        [3] = { [1] = 3, [2] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [4] = { [5] = 1, [6] = 3, [7] = 3, [10] = 3 },
        [5] = { [4] = 1 },
        [6] = { [1] = 1, [2] = 3, [4] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [7] = { [4] = 3, [6] = 3, [9] = 3, [10] = 3 },
        [8] = { [1] = 3, [3] = 3, [6] = 3, [9] = 3, [10] = 3 },
        [9] = { [1] = 3, [2] = 1, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
    },
    ["Kibrit Air Base"] = {
        [1] = { [3] = 3, [5] = 3, [7] = 3, [8] = 3 },
        [2] = { [4] = 1, [7] = 3, [8] = 3 },
        [3] = { [1] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3 },
        [4] = { [2] = 1, [3] = 1, [5] = 1, [6] = 1, [7] = 3 },
        [5] = { [1] = 3, [3] = 3, [4] = 1, [7] = 3, [8] = 3 },
        [6] = { [4] = 1, [7] = 3, [8] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3 },
    },
    ["Kom Awshim"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 1 },
        [2] = { [1] = 3, [3] = 1, [5] = 3, [6] = 3 },
        [3] = { [1] = 3, [2] = 1, [4] = 3, [5] = 3, [6] = 1, [7] = 3 },
        [4] = { [1] = 3, [2] = 1, [3] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [9] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 1, [4] = 3, [5] = 3, [7] = 3, [8] = 1, [9] = 3 },
        [7] = { [1] = 3, [3] = 3, [5] = 3, [6] = 3, [8] = 1, [9] = 1 },
        [8] = { [4] = 3, [6] = 1, [7] = 1 },
        [9] = { [1] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 1 },
    },
    ["Melez"] = {
        [1] = { [2] = 1, [6] = 3, [10] = 3, [11] = 3 },
        [2] = { [1] = 1, [3] = 1, [6] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [3] = { [2] = 1, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 3, [13] = 3 },
        [4] = { [2] = 1, [3] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [5] = { [3] = 3, [4] = 3, [7] = 3, [8] = 3, [9] = 3, [12] = 1, [13] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [12] = 1, [13] = 3 },
        [7] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3 },
        [8] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 1, [13] = 3 },
        [9] = { [2] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [13] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [7] = 3, [8] = 3, [9] = 3, [13] = 3 },
        [12] = { [3] = 3, [4] = 3, [5] = 1, [7] = 3, [8] = 1, [9] = 3, [13] = 3 },
        [13] = { [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
    },
    ["MiningFacility"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 1 },
        [2] = { [1] = 3, [3] = 3, [4] = 1 },
        [3] = { [1] = 3, [2] = 3 },
        [4] = { [1] = 1, [2] = 1 },
    },
    ["MissileFactory"] = false,
    ["Nevatim"] = {
        [1] = { [3] = 3, [4] = 1, [5] = 1, [10] = 3 },
        [2] = { [6] = 3, [7] = 3, [12] = 3, [13] = 3 },
        [3] = { [1] = 3, [10] = 3 },
        [4] = { [1] = 1, [5] = 3 },
        [5] = { [1] = 1, [4] = 3 },
        [6] = { [2] = 3, [7] = 3, [12] = 3, [13] = 3, [14] = 1 },
        [7] = { [2] = 3, [6] = 3, [12] = 3, [13] = 3, [14] = 3 },
        [8] = { [11] = 1 },
        [10] = { [1] = 3, [3] = 3 },
        [11] = { [8] = 1 },
        [12] = { [2] = 3, [6] = 3, [7] = 3, [13] = 3, [14] = 3 },
        [13] = { [2] = 3, [6] = 3, [7] = 3, [12] = 3, [14] = 3 },
        [14] = { [6] = 1, [7] = 3, [12] = 3, [13] = 3 },
    },
    ["Ovda"] = {
        [2] = { [9] = 1 },
        [3] = { [4] = 3, [9] = 1, [10] = 3, [12] = 3, [13] = 3 },
        [4] = { [3] = 3, [5] = 3, [7] = 1, [8] = 3, [9] = 1, [10] = 1, [13] = 1, [14] = 3 },
        [5] = { [4] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [12] = 3, [13] = 3, [14] = 3 },
        [6] = { [7] = 3, [9] = 1, [10] = 3, [12] = 1, [13] = 3, [14] = 3 },
        [7] = { [3] = 1, [4] = 1, [5] = 3, [6] = 3, [8] = 1, [10] = 3, [13] = 3, [14] = 3 },
        [8] = { [4] = 3, [5] = 3, [7] = 1, [9] = 3, [12] = 3, [14] = 3 },
        [9] = { [2] = 1, [3] = 1, [4] = 1, [5] = 3, [8] = 3, [12] = 3, [14] = 3 },
        [10] = { [3] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [12] = 1, [14] = 3 },
        [11] = { [2] = 1, [10] = 1, [14] = 3 },
        [12] = { [3] = 3, [5] = 3, [6] = 1, [8] = 3, [9] = 3, [10] = 1, [13] = 1, [14] = 3 },
        [13] = { [3] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [12] = 1, [14] = 3 },
        [14] = { [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3 },
    },
    ["Palmahim"] = {
        [1] = { [4] = 3 },
        [3] = { [4] = 3 },
        [4] = { [1] = 3, [3] = 3 },
    },
    ["Port Said"] = false,
    ["Ramon Airbase"] = {
        [1] = { [3] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [2] = { [4] = 3, [5] = 1 },
        [3] = { [1] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 1, [11] = 3, [12] = 3 },
        [4] = { [2] = 3 },
        [5] = { [1] = 1, [3] = 3, [7] = 3, [8] = 1, [9] = 1, [10] = 3, [11] = 3 },
        [6] = { [1] = 3, [3] = 3, [5] = 1, [7] = 1, [8] = 1, [9] = 3, [10] = 3, [12] = 3 },
        [7] = { [1] = 3, [3] = 3, [5] = 3, [6] = 1, [8] = 3, [9] = 3, [10] = 3, [12] = 3 },
        [8] = { [1] = 1, [3] = 3, [5] = 1, [6] = 1, [7] = 3, [10] = 3, [11] = 1 },
        [9] = { [1] = 3, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 1, [10] = 3, [11] = 3 },
        [10] = { [1] = 3, [3] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [11] = { [1] = 3, [3] = 3, [5] = 3, [8] = 1, [9] = 3, [10] = 3, [12] = 3 },
        [12] = { [1] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 1, [10] = 3, [11] = 3 },
    },
    ["SAM-Alpha"] = false,
    ["SAM-Bravo"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 3 },
        [2] = { [1] = 1, [3] = 1, [4] = 3 },
        [3] = { [1] = 1, [2] = 1 },
        [4] = { [1] = 3, [2] = 3 },
    },
    ["SAM-Charlie"] = false,
    ["SAM-Delta"] = false,
    ["SAM-Echo"] = {
        [0] = { [4] = 1 },
        [4] = { [0] = 1 },
    },
    ["SAM-Foxtrot"] = false,
    ["SAM-Golf"] = {
        [1] = { [3] = 1, [4] = 1, [7] = 1 },
        [2] = { [3] = 3, [4] = 1, [5] = 1, [6] = 1, [7] = 1 },
        [3] = { [1] = 1, [2] = 3, [7] = 3 },
        [4] = { [1] = 1, [2] = 1 },
        [5] = { [2] = 1, [7] = 1 },
        [6] = { [2] = 1, [7] = 3 },
        [7] = { [1] = 1, [2] = 1, [3] = 3, [5] = 1, [6] = 3 },
    },
    ["SAM-Hotel"] = false,
    ["SAM-India"] = {
        [1] = { [2] = 1, [3] = 3, [4] = 1, [6] = 3 },
        [2] = { [1] = 1, [3] = 1, [4] = 1, [5] = 1, [7] = 1 },
        [3] = { [1] = 3, [2] = 1, [4] = 1, [5] = 1, [6] = 3 },
        [4] = { [1] = 1, [2] = 1, [3] = 1, [6] = 1, [7] = 1 },
        [5] = { [2] = 1, [3] = 1, [6] = 1 },
        [6] = { [1] = 3, [3] = 3, [4] = 1, [5] = 1 },
        [7] = { [2] = 1, [4] = 1 },
    },
    ["SAM-Juliett"] = {
        [1] = { [3] = 1, [4] = 1 },
        [2] = { [3] = 1, [5] = 3 },
        [3] = { [1] = 1, [2] = 1, [4] = 3 },
        [4] = { [1] = 1, [3] = 1, [5] = 1 },
        [5] = { [2] = 3, [4] = 1 },
    },
    ["SecretTechFacility"] = false,
    ["TankFactory"] = {
        [1] = { [2] = 1, [3] = 3 },
        [2] = { [1] = 1, [3] = 3, [4] = 1 },
        [3] = { [1] = 3, [2] = 3, [4] = 3 },
        [4] = { [2] = 1, [3] = 3 },
    },
    ["Tel Nof"] = {
        [1] = { [2] = 3, [4] = 3 },
        [2] = { [1] = 3, [4] = 3 },
        [4] = { [1] = 3, [2] = 3 },
    },
    ["Wadi al Jandali"] = {
        [1] = { [3] = 1, [9] = 1 },
        [2] = { [1] = 1, [7] = 1, [8] = 3, [14] = 3, [16] = 3, [17] = 3 },
        [3] = { [1] = 1, [7] = 3, [9] = 1, [15] = 3, [16] = 3, [17] = 3 },
        [4] = { [12] = 1 },
        [5] = { [6] = 3 },
        [6] = { [5] = 3 },
        [7] = { [1] = 1, [2] = 1, [3] = 3, [8] = 3, [14] = 1, [16] = 1, [17] = 1 },
        [8] = { [2] = 3, [7] = 3, [14] = 1, [15] = 3, [16] = 3, [17] = 3 },
        [9] = { [1] = 1, [3] = 1 },
        [12] = { [4] = 1 },
        [14] = { [2] = 3, [7] = 1, [8] = 1, [15] = 3, [16] = 3, [17] = 3 },
        [15] = { [3] = 3, [7] = 1, [8] = 3, [14] = 3, [16] = 3, [17] = 3 },
        [16] = { [1] = 1, [2] = 3, [3] = 3, [7] = 1, [8] = 3, [14] = 3, [15] = 3, [17] = 3 },
        [17] = { [1] = 1, [2] = 3, [3] = 3, [7] = 1, [8] = 3, [14] = 3, [15] = 3, [16] = 3 },
    },
}
bc.zoneHasRoad = {
    ["Al Ismailiyah"] = true,
    ["Al Mansurah"] = true,
    ["AmmonitionDepo"] = false,
    ["ArtilleryFactory"] = true,
    ["As Salihiyah"] = true,
    ["AzZaqaziq"] = true,
    ["Baluza"] = true,
    ["Ben-Gurion"] = true,
    ["Beni Suef"] = true,
    ["Bir Hasanah"] = true,
    ["Birma Air Base"] = true,
    ["Borg El Arab International Airport"] = true,
    ["Borj Oil production Site"] = true,
    ["Cairo International Airport"] = true,
    ["Cairo West"] = true,
    ["ChemSite"] = true,
    ["El Arish"] = true,
    ["El Gora"] = true,
    ["FARP-Alpha"] = true,
    ["FARP-Bravo"] = false,
    ["FARP-Charlie"] = false,
    ["FuelDepo"] = true,
    ["Gebel El Basur Air Base"] = true,
    ["Hatzor"] = true,
    ["Inshas Airbase"] = true,
    ["InsurgentCamp"] = true,
    ["Jiyanklis Air Base"] = true,
    ["Kedem-Hatzerim"] = true,
    ["Kibrit Air Base"] = true,
    ["Kom Awshim"] = true,
    ["Melez"] = true,
    ["MiningFacility"] = true,
    ["MissileFactory"] = true,
    ["Nevatim"] = true,
    ["Ovda"] = true,
    ["Palmahim"] = true,
    ["Port Said"] = true,
    ["Ramon Airbase"] = true,
    ["SAM-Alpha"] = false,
    ["SAM-Bravo"] = true,
    ["SAM-Charlie"] = false,
    ["SAM-Delta"] = true,
    ["SAM-Echo"] = true,
    ["SAM-Foxtrot"] = true,
    ["SAM-Golf"] = true,
    ["SAM-Hotel"] = true,
    ["SAM-India"] = true,
    ["SAM-Juliett"] = true,
    ["SecretTechFacility"] = true,
    ["TankFactory"] = true,
    ["Tel Nof"] = true,
    ["Wadi al Jandali"] = true,
}
bc.subZoneRoadPoints = {
    ["Baluza-12"] = { x = 105975.26821322, z = 126191.94426074, distance = 139.66818888956038 },
    ["Cairo International Airport-11"] = { x = 7835.4557871320003, z = 20479.765365260999, distance = 94.533105076871209 },
    ["Cairo International Airport-12"] = { x = 8836.2949659938004, z = 17920.359175825, distance = 30.525697057102875 },
    ["Cairo International Airport-13"] = { x = 6396.5389207463004, z = 18994.783524802999, distance = 445.91105774057957 },
    ["Cairo West-3"] = { x = 6937.1472584593002, z = -31964.270526963999, distance = 1367.1564384948726 },
    ["El Arish-4"] = { x = 110278.76666064, z = 248370.01057012001, distance = 2280.3317109031445 },
    ["Palmahim-3"] = { x = 206100.93744492001, z = 330721.49131851998, distance = 390.44580472459484 },
    ["Palmahim-4"] = { x = 204466.44035675001, z = 328494.18326621002, distance = 128.66614079837169 },
    ["Wadi al Jandali-14"] = { x = 924.36107082665001, z = 56944.206025892003, distance = 1007.3219016503488 },
    ["Wadi al Jandali-15"] = { x = 2962.2802757250001, z = 57839.257757288004, distance = 303.61025762980228 },
    ["Wadi al Jandali-16"] = { x = 2217.7150360544001, z = 58332.528463258997, distance = 197.15173462892429 },
    ["Wadi al Jandali-17"] = { x = 692.71472958986999, z = 58552.166898435004, distance = 455.06562362645121 },
    ["Wadi al Jandali-7"] = { x = 3155.6151684182, z = 58480.895564792998, distance = 1074.9533752400296 },
}
-- END MEASURED SUBZONE ROADS
if RankingSystem then
bc.rankFile = (lfs and (lfs.writedir()..'Missions/Saves/Foothold_Ranks.lua')) or 'Foothold_Ranks.lua'
env.info('Foothold - Rank file path: '..bc.rankFile)
end
Hunt = true

zones = {
	redcarrier = ZoneCommander:new		({facility='carrier', isHeloSpawn=Era ~= 'Vietnam' and true or nil, zone='Red Carrier', side=1, level=10, upgrades=upgrades.redships, crates={}, flavorText=flavor.redcarrier}),
	
	bengurion = ZoneCommander:new		({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Ben-Gurion', side=2, size='small', level=20, upgrades=upgrades.airfieldBen, crates={}, flavorText=flavor.bengurion}),
	palmahim = ZoneCommander:new		({facility='airbase', isHeloSpawn=true, zone='Palmahim', side=2, size='small', level=20, upgrades=upgrades.startbase, crates={}, flavorText=flavor.palmahim}),
	telnof = ZoneCommander:new			({facility='airbase', isHeloSpawn=true, zone='Tel Nof', side=2, size='small', level=20, upgrades=upgrades.startbase, crates={}, flavorText=flavor.telnof}),
	hatzor = ZoneCommander:new			({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Hatzor', side=2, size='small', level=20, upgrades=upgrades.startbase, crates={}, flavorText=flavor.hatzor}),
	kedemhatzerim = ZoneCommander:new	({facility='airbase', isHeloSpawn=true, zone='Kedem-Hatzerim', side=1, size='bignosam', level=20, upgrades=upgrades.airfield2hat, crates={}, flavorText=flavor.kedemhatzerim}),
	nevatim = ZoneCommander:new			({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Nevatim', side=1, size='bignosam', level=20, upgrades=upgrades.airfield3nevatim, crates={}, flavorText=flavor.nevatim}),
	ramonairbase = ZoneCommander:new	({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Ramon Airbase', side=1, size='mediumbig', level=20, upgrades=upgrades.RamonAirbase, crates={}, flavorText=flavor.ramonairbase}),
	elgora = ZoneCommander:new			({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='El Gora', side=1, size='mediumbig', level=20, upgrades=upgrades.ElGoraUpgrade, crates={}, flavorText=flavor.elgora}),
	elarish = ZoneCommander:new			({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='El Arish', side=1, size='mediumbig', level=20, upgrades=upgrades.airfield2, crates={}, flavorText=flavor.elarish}),
	ovda = ZoneCommander:new			({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Ovda', side=1, size='big', level=20, upgrades=upgrades.airfield3, crates={}, flavorText=flavor.ovda}),
	birhasanah = ZoneCommander:new		({facility='airbase', isHeloSpawn=true, zone='Bir Hasanah', side=1, size='mediumbig', level=20, upgrades=upgrades.airfield2, crates={}, flavorText=flavor.birhasanah}),
	melez = ZoneCommander:new			({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Melez', side=1, size='big', level=20, upgrades=upgrades.Melez, crates={}, flavorText=flavor.melez}),
	baluza = ZoneCommander:new			({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Baluza', side=1, size='mediumbig', level=20, upgrades=upgrades.Baluza, crates={}, flavorText=flavor.baluza}),
	assalihiyah = ZoneCommander:new		({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='As Salihiyah', side=1, size='medium', level=20, upgrades=upgrades.airfield1, crates={}, flavorText=flavor.assalihiyah}),
	alismailiyah = ZoneCommander:new	({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Al Ismailiyah', side=1, size='mediumbig', level=20, upgrades=upgrades.airfield2Ismailiyah, crates={}, flavorText=flavor.alismailiyah}),
	kibritairbase = ZoneCommander:new	({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Kibrit Air Base', side=1, size='mediumbig', level=20, upgrades=upgrades.airfield2, crates={}, flavorText=flavor.kibritairbase}),
	almansurah = ZoneCommander:new		({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Al Mansurah', side=1, size='bignosam', level=20, upgrades=upgrades.airfield3, crates={}, flavorText=flavor.almansurah}),
	azzaqaziq = ZoneCommander:new		({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='AzZaqaziq', side=1, size='mediumbig', level=20, upgrades=upgrades.airfield4, crates={}, flavorText=flavor.azzaqaziq}),
	inshasairbase = ZoneCommander:new	({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Inshas Airbase', side=1, size='mediumbig', level=20, upgrades=upgrades.airfield2, crates={}, flavorText=flavor.inshasairbase}),
	cairointernationalairport = ZoneCommander:new	({facility='airbase', isHeloSpawn=true, zone='Cairo International Airport', side=1, size='medium', level=20, upgrades=upgrades.airfield3, crates={}, flavorText=flavor.cairointernationalairport}),
	wadialjandali = ZoneCommander:new	({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Wadi al Jandali', side=1, size='medium', level=20, upgrades=upgrades.Wadi, crates={}, flavorText=flavor.wadialjandali}),
	cairowest = ZoneCommander:new		({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Cairo West', side=1, size='medium', level=20, upgrades=upgrades.airfield4, crates={}, flavorText=flavor.cairowest}),
	benisuef = ZoneCommander:new		({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Beni Suef', side=1, size='medium', level=20, upgrades=upgrades.airfield4, crates={}, flavorText=flavor.benisuef}),
	komawshim = ZoneCommander:new		({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Kom Awshim', side=1, size='smallmedium', level=20, upgrades=upgrades.farp2, crates={}, flavorText=flavor.komawshim}),
	gebelelbasur = ZoneCommander:new	({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Gebel El Basur Air Base', side=1, level=20, upgrades=upgrades.farp32, crates={}, flavorText=flavor.gebelelbasur}),
	birmaairbase = ZoneCommander:new	({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Birma Air Base', side=1, size='small', level=20, upgrades=upgrades.farp3, crates={}, flavorText=flavor.birmaairbase}),
	jiyanklisairbase = ZoneCommander:new	({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Jiyanklis Air Base', side=1, level=20, upgrades=upgrades.farp3, crates={}, flavorText=flavor.jiyanklisairbase}),
	borgelarab = ZoneCommander:new		({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Borg El Arab International Airport', side=1, level=20, upgrades=upgrades.farp3, crates={}, flavorText=flavor.borgelarab}),

	farpalpha = ZoneCommander:new	({facility='farp', isHeloSpawn=true, zone='FARP-Alpha', side=1, size='smallmedium', level=20, upgrades=upgrades.Alpha, crates={}, flavorText=flavor.farpalpha}),
	farpbravo = ZoneCommander:new	({facility='farp', isHeloSpawn=true, zone='FARP-Bravo', side=1, size='smallmedium', level=20, upgrades=upgrades.farp3, crates={}, flavorText=flavor.farpbravo}),
	farpcharlie = ZoneCommander:new	({facility='farp', isHeloSpawn=true, zone='FARP-Charlie', side=1, size='small', level=20, upgrades=upgrades.Charlie, crates={}, flavorText=flavor.farpcharlie}),
	
	
	miningfacility = ZoneCommander:new({facility='none', zone='MiningFacility',size='MiningFacility', side=1, level=20, upgrades=upgrades.mission1, crates={}, flavorText=flavor.miningfacility, income=0.4}),
	insurgentcamp = ZoneCommander:new({facility='none', zone='InsurgentCamp', side=1,size='shoradsmall', level=25, upgrades=upgrades.mission2InsurgentCamp, crates={}, flavorText=flavor.insurgentcamp, income=0.3}),
	secrettechfacility = ZoneCommander:new({facility='none', zone='SecretTechFacility', side=1,size='sam', level=25, upgrades=upgrades.mission3, crates={}, flavorText=flavor.secrettechfacility, income=0.5}),
	fueldepo = ZoneCommander:new({facility='none', zone='FuelDepo', side=1, level=25,size='shorad', upgrades=upgrades.mission4fueldepo, crates={}, flavorText=flavor.fueldepo, income=0.5}),
	ammonitiondepo = ZoneCommander:new({facility='none', zone='AmmonitionDepo', side=1,size='sam2', level=20, upgrades=upgrades.mission1Ammo, crates={}, flavorText=flavor.ammonitiondepo, income=0.5}),
	tankfactory = ZoneCommander:new({facility='none', zone='TankFactory',size='sam', side=1, level=20, upgrades=upgrades.TankFactory, crates={}, flavorText=flavor.tankfactory, income=0.4}),
	chemsite = ZoneCommander:new({facility='none', zone='ChemSite', side=1, level=25,size='maybesam', upgrades=upgrades.mission3chemsite, crates={}, flavorText=flavor.chemsite, income=0.3}),
	artilleryfactory = ZoneCommander:new({facility='none', zone='ArtilleryFactory', side=1, level=20, upgrades=upgrades.mission4, crates={}, flavorText=flavor.artilleryfactory, income=0.5}),
	missilefactory = ZoneCommander:new({facility='none', zone='MissileFactory', side=1, level=20,size='sam', upgrades=upgrades.sam5missileFactory, crates={}, flavorText=flavor.missilefactory, income=0.5}),
	portsaid = ZoneCommander:new({facility='none', zone='Port Said', side=1, level=20, upgrades=upgrades.portsaidFixed, crates={}, flavorText=flavor.portsaid}),
	borjoil = ZoneCommander:new({facility='none', zone='Borj Oil production Site',size='sam', side=1, level=20, upgrades=upgrades.borjoilFixed, crates={}, flavorText=flavor.borjoil, income=0.5}),
	
	hidden1 = ZoneCommander:new({facility='none', zone='Hidden1', side=1, level=15, upgrades=upgrades.HiddenFixed, crates={}, flavorText=flavor.hidden1}),

	
	
	samalpha = ZoneCommander:new	({facility='none', zone='SAM-Alpha', side=2, size='sam', level=20, upgrades=upgrades.sam3alpha, crates={}, flavorText=flavor.samalpha}),
	sambravo = ZoneCommander:new	({facility='none', zone='SAM-Bravo', side=1, size='sam', level=20, upgrades=upgrades.sam1bravo, crates={}, flavorText=flavor.sambravo}),
	samcharlie = ZoneCommander:new	({facility='none', zone='SAM-Charlie', side=1, size='sam', level=20, upgrades=upgrades.sam5Charlie, crates={}, flavorText=flavor.samcharlie}),
	samdelta = ZoneCommander:new	({facility='none', zone='SAM-Delta', side=1, size='sam', level=20, upgrades=upgrades.sam1delta, crates={}, flavorText=flavor.samdelta}),
	samecho = ZoneCommander:new		({facility='none', zone='SAM-Echo', side=1, size='sam', level=20, upgrades=upgrades.sam2echo, crates={}, flavorText=flavor.samecho}),
	samfoxtrot = ZoneCommander:new	({facility='none', zone='SAM-Foxtrot', side=1, size='sam', level=20, upgrades=upgrades.sam3foxtrot, crates={}, flavorText=flavor.samfoxtrot}),
	samhotel = ZoneCommander:new	({facility='none', zone='SAM-Hotel', side=1, size='sam', level=20, upgrades=upgrades.sam4hotel, crates={}, flavorText=flavor.samhotel}),
	samgolf = ZoneCommander:new		({facility='none', zone='SAM-Golf', side=1, size='sam', level=20, upgrades=upgrades.sam4golf, crates={}, flavorText=flavor.samgolf}),
	samindia = ZoneCommander:new	({facility='none', zone='SAM-India', side=1, size='sam', level=20, upgrades=upgrades.sam6india, crates={}, flavorText=flavor.samindia,customSuspendNm = 150}),
	samjuliett = ZoneCommander:new	({facility='none', zone='SAM-Juliett', side=1, size='sam', level=20, upgrades=upgrades.sam5juliett, crates={}, flavorText=flavor.samjuliett}),

}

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
	OvdaPlaneSupplyTemplate = { "AN-30M" }
	InsurgentConvoy = {
    
    "InsurgentConvoy 1",
    "InsurgentConvoy 2",
	}

function CasAltitude() return math.random(15,25)*1000 end
function CapAltitude() return math.random(22,32)*1000 end
function SeadAltitude() return math.random(25,33)*1000 end
function RunwayStrikeAltitude() return math.random(23,28)*1000 end

zones.bengurion:addGroups({
    DirectorCapability:new({name = 'bengurion-Support-Kedem', mission = 'supply',template='PlaneSupplyTemplate', targetzone = 'Kedem-Hatzerim'}),
    DirectorCapability:new({name = 'bengurion-Support-Nevatim', mission = 'supply',template='PlaneSupplyTemplate', targetzone = 'Nevatim'}),
    DirectorCapability:new({name = 'bengurion-Support-Ramon Airbase', mission = 'supply',template='PlaneSupplyTemplate', targetzone = 'Ramon Airbase'}),
})

zones.hatzor:addGroups({
    DirectorCapability:new({name = 'Hatzor-Support-Kedem', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Kedem-Hatzerim'}),
    DirectorCapability:new({name = 'Hatzor-Support-SAM-Alpha', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'SAM-Alpha'}),
    DirectorCapability:new({name = 'Hatzor-Attack-Kedem', mission = 'attack',template='CasHeloTemplate',MissionType='CAS', targetzone = 'Kedem-Hatzerim'}),
    DirectorCapability:new({name = 'Hatzor-Attack-Kedem-Hatzerim-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'Kedem-Hatzerim', Altitude = RunwayStrikeAltitude()}),
})
zones.elgora:addGroups({
    DirectorCapability:new({name = 'El-Gora-Support-El-Arish', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'El Arish'}),
    DirectorCapability:new({name = 'El-Gora-Attack-El Arish-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'El Arish', Altitude = RunwayStrikeAltitude()}),
})
zones.farpalpha:addGroups({
    DirectorCapability:new({name = 'Farp-Alpha-Supply-FARP-Bravo', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'FARP-Bravo'}),
    DirectorCapability:new({name = 'Farp-Alpha-Supply-Ovda', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Ovda'})
})

zones.farpcharlie:addGroups({
    DirectorCapability:new({name = 'Farp-Charlie-Supply-Baluza', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Baluza'}),
    DirectorCapability:new({name = 'Farp-Charlie-supply-Melez', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Melez'})
})

zones.kedemhatzerim:addGroups({
    DirectorCapability:new({name = 'Kedem-Support-Nevatim', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Nevatim'}),
    DirectorCapability:new({name = 'Kedem-Support-El Gora', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'El Gora'}),
    DirectorCapability:new({name = 'Kedem-Support-Ramon', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Ramon Airbase'}),
    DirectorCapability:new({name = 'Hatzerim-Attack-Hatzor', mission = 'attack',template='CasHeloTemplate',MissionType='CAS', targetzone = 'Hatzor'}),
    DirectorCapability:new({name = 'Hatzerim-Support-Hatzor', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Hatzor'}),
})
zones.nevatim:addGroups({
    DirectorCapability:new({name = 'nevatim-Support-El Arish', mission = 'supply',template='PlaneSupplyTemplate', targetzone = 'El Arish'}),
    DirectorCapability:new({name = 'nevatim-Support-OVda', mission = 'supply',template='PlaneSupplyTemplate', targetzone = 'Ovda'}),
    DirectorCapability:new({name = 'nevatim-Support-Melez', mission = 'supply',template='PlaneSupplyTemplate', targetzone = 'Melez'}),
    DirectorCapability:new({name = 'nevatim-Support-Ramon Airbase', mission = 'supply',template='PlaneSupplyTemplate', targetzone = 'Ramon Airbase'}),
})
zones.birhasanah:addGroups({
    DirectorCapability:new({name = 'Bir-Hasanah-Support-SAM-Charlie', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'SAM-Charlie'}),
	DirectorCapability:new({name = 'Bir Hasanah-Attack-Melez-CasHelo', mission = 'attack',template='CasHeloTemplate',MissionType='CAS', targetzone = 'Melez'})

})
zones.ramonairbase:addGroups({
    DirectorCapability:new({name = 'Ramon-Attack-Hatzor', mission = 'attack',template='CasPlaneTemplate',MissionType='CAS', targetzone = 'Hatzor', Altitude = CasAltitude()}),
    DirectorCapability:new({name = 'Ramon-Attack-Kedem', mission = 'attack',template='CasHeloTemplate',MissionType='CAS', targetzone = 'Kedem-Hatzerim'}),
    DirectorCapability:new({name = 'Ramon-Supply-Kedem', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Kedem-Hatzerim'}),
    DirectorCapability:new({name = 'Ramon-Supply-Nevatim', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Nevatim'}),
    DirectorCapability:new({name = 'Ramon-Supply-El Gora', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'El Gora'}),
    DirectorCapability:new({name = 'Ramon-Supply-SAM-Bravo', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'SAM-Bravo'}),
    DirectorCapability:new({name = 'Ramon-Patrol-Kedem', mission = 'patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Kedem-Hatzerim', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'Ramon-Patrol-Nevatim', mission = 'patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Nevatim', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'Ramon-Supply-Farp-Alpha', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'FARP-Alpha'}),
    DirectorCapability:new({name = 'Ramon-Attack-Melez', mission = 'attack',template='CasPlaneTemplate',MissionType='CAS', targetzone = 'Melez', Altitude = CasAltitude()}),
    DirectorCapability:new({name = 'Ramon-attack-Ovda', mission = 'attack',template='CasPlaneTemplate',MissionType='CAS', targetzone = 'Ovda', Altitude = CasAltitude()}),
    DirectorCapability:new({name = 'Ramon-Attack-Ovda-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'Ovda', Altitude = RunwayStrikeAltitude()})
})
zones.ovda:addGroups({
    DirectorCapability:new({name = 'Ovda-Attack-Kedem-Cas', mission = 'attack',template='CasPlaneTemplate',MissionType='CAS', targetzone = 'Ramon Airbase', Altitude = CasAltitude()}),
    DirectorCapability:new({name = 'Ovda-Support-Ramon', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Ramon Airbase'}),
    DirectorCapability:new({name = 'Ovda-Support-FARP-Alpha', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'FARP-Alpha'}),
    DirectorCapability:new({name = 'Ovda-Support-FARP-Bravo', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'FARP-Bravo'}),
    DirectorCapability:new({name = 'Ovda-Patrol-Ramon-Airbase-Cap', mission = 'patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Ramon Airbase', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'Ovda-attack-Ramon-Airbase-Cap', mission = 'attack',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Ramon Airbase', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'Ovda-Attack-El Arish-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'El Arish', Altitude = RunwayStrikeAltitude()}),
})
zones.melez:addGroups({
    DirectorCapability:new({name='Melez-Support-Bir-Hasanah', mission='supply',template='SupplyConvoy', targetzone='Bir Hasanah', type='surface'}),
    DirectorCapability:new({name='Melez-Support-Sam-Delta', mission='supply',template='SupplyConvoy', targetzone='SAM-Delta', type='surface'}),
    DirectorCapability:new({name='Melez-Support-Nevrim', mission='supply',template='PlaneSupplyTemplate', targetzone='Nevatim'}),
    DirectorCapability:new({name='Melez-Support-Ramon Airbase', mission='supply',template='PlaneSupplyTemplate', targetzone='Ramon Airbase'}),
    DirectorCapability:new({name='Melez-Support-Ovda', mission='supply',template='OvdaPlaneSupplyTemplate', targetzone='Ovda', Redcondition=function() return true end}),
    DirectorCapability:new({name='Melez-patrol-El-Arish-Cap', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='El Arish', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Melez-Attack-Ramon-Airbase-Cas', mission = 'attack',template='CasPlaneTemplate',MissionType='CAS', targetzone = 'Ramon Airbase', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Melez-Support-Bir Hasanah', mission='supply',template='HeloSupplyTemplate', targetzone='Bir Hasanah', urgent=zones.birhasanah.side==0}),
    DirectorCapability:new({name='Melez-Support-FARP-Charlie', mission='supply',template='HeloSupplyTemplate', targetzone='FARP-Charlie', urgent=zones.farpcharlie.side==0}),
    DirectorCapability:new({name='Melez-Attack-Bir Hasanah-Cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Bir Hasanah'}),
    DirectorCapability:new({name='Melez-Attack-FARP-Bravo-Cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='FARP-Bravo'}),
    DirectorCapability:new({name='Melez-Attack-FARP-Charlie-Cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='FARP-Charlie'}),
    DirectorCapability:new({name='Melez-Patrol-Bir Hasanah-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Bir Hasanah', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Melez-Attack-ramon-air-base-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Ramon Airbase', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Melez-Support-Al Ismailiyah', mission='supply',template='HeloSupplyTemplate', targetzone='Al Ismailiyah'}),
    DirectorCapability:new({name='Melez-support-FARP-kibrit-air-base', mission='supply',template='HeloSupplyTemplate', targetzone='Kibrit Air Base'}),
    DirectorCapability:new({name='Melez-patrol-Melez-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Melez', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Melez-Attack-Ramon Airbase-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'Ramon Airbase', Altitude = RunwayStrikeAltitude()}),
})

zones.baluza:addGroups({
    DirectorCapability:new({name = 'Baluza-Support-SAM-Echo', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'SAM-Echo'}),
    DirectorCapability:new({name = 'Baluza-Support-SAM-Echo-Convoy', mission = 'supply',template='SupplyConvoy', targetzone = 'SAM-Echo',type='surface'}),
    DirectorCapability:new({name = 'Baluza-Support-Melez', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Melez'}),
    DirectorCapability:new({name = 'Baluza-Support-FARP-Charlie', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'FARP-Charlie'}),
    DirectorCapability:new({name = 'Baluza-Attack-El Arish-Cas', mission = 'attack',template='CasPlaneTemplate',MissionType='CAS', targetzone = 'El Arish', Altitude = CasAltitude()}),
    DirectorCapability:new({name = 'Baluza-Attack-Melez-Cas', mission = 'attack',template='CasHeloTemplate',MissionType='CAS', targetzone = 'Melez'}),
    DirectorCapability:new({name = 'Baluza-Support-As-Salihiyah', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'As Salihiyah'}),
})
zones.elarish:addGroups({
    DirectorCapability:new({name = 'El-Arish-Patrol-Melez-Cap', mission = 'patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone = 'Melez', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'El-Arish-support-FARP-Charlie', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'FARP-Charlie'}),
    DirectorCapability:new({name = 'El-Arish-Supply-El-Gorah', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'El Gora'}),
    DirectorCapability:new({name = 'El-Arish-attack-El-Gorah-Convoy', mission = 'attack',template='AttackConvoy', targetzone = 'El Gora',type='surface'}),
	DirectorCapability:new({name = 'El-Arish-Attack-Baluza-CasHelo', mission = 'attack',template='CasHeloTemplate',MissionType='CAS', targetzone = 'Baluza'})
})
zones.almansurah:addGroups({
    DirectorCapability:new({name = 'Al Mansurah-Support-Al Salihiyah', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'As Salihiyah'}),
    DirectorCapability:new({name = 'Al Mansurah-Support-SAM-Hotel', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'SAM-Hotel'}),
    DirectorCapability:new({name = 'Al Mansurah-Support-AzZaqaziq', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'AzZaqaziq'}),
    DirectorCapability:new({name = 'Al Mansurah-attack-Melez-Cas', mission = 'attack',template='CasPlaneTemplate',MissionType='CAS', targetzone = 'Melez', Altitude = CasAltitude()}),
    DirectorCapability:new({name = 'Al Mansurah-Support-Birma-Air-Base', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Birma Air Base'}),
    DirectorCapability:new({name = 'Al Mansurah-Attack-AzZaqaziq-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'AzZaqaziq', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name = 'Al Mansurah-Patrol-AzZaqaziq-Cap', mission = 'patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'AzZaqaziq', Altitude = CapAltitude()}),
})

zones.azzaqaziq:addGroups({
    DirectorCapability:new({name = 'AzZaqaziq-Patrol-Red Carrier-Cap', mission = 'patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Red Carrier', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'AzZaqaziq-Support-As Salihiyah', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'As Salihiyah'}),
    DirectorCapability:new({name = 'AzZaqaziq-Support-Al Ismailiyah', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Al Ismailiyah'}),
    DirectorCapability:new({name = 'AzZaqaziq-Support-Kibrit', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Kibrit Air Base'}),
    DirectorCapability:new({name = 'AzZaqaziq-Attack-As Salihiyah-Cas', mission = 'attack',template='CasHeloTemplate',MissionType='CAS', targetzone = 'As Salihiyah'}),
    DirectorCapability:new({name = 'AzZaqaziq-Attack-Al Ismailiyah-Cas', mission = 'attack',template='CasHeloTemplate',MissionType='CAS', targetzone = 'Al Ismailiyah'}),
    DirectorCapability:new({name = 'AzZaqaziq-attack-Melez-Cap', mission = 'attack',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Melez', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'AzZaqaziq-Supply-Al-Mansurah', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Al Mansurah'}),
    DirectorCapability:new({name = 'AzZaqaziq-Supply-gebelelbasur', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Gebel El Basur Air Base'}),
    DirectorCapability:new({name = 'AzZaqaziq-Supply-Inshas Airbase', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Inshas Airbase'}),
	DirectorCapability:new({name = 'Inshas Airbase-Attack-AzZaqaziq-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'AzZaqaziq', Altitude = RunwayStrikeAltitude()}),
    DirectorCapability:new({name = 'Inshas Airbase-Attack-Cairo International Airport-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'Cairo International Airport', Altitude = RunwayStrikeAltitude()})
})

zones.wadialjandali:addGroups({
    DirectorCapability:new({name = 'Wadi-Support-Beni-Suef', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Beni Suef'}),
    DirectorCapability:new({name = 'Wadi-Support-Kom-Awshim', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Kom Awshim'}),
    DirectorCapability:new({name = 'Wadi-Support-Bilbeis-Inshas Airbase', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Inshas Airbase'}),
    DirectorCapability:new({name = 'Wadi-Support-Cairo-International-Airport', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Cairo International Airport'}),
    DirectorCapability:new({name = 'Wadi-Attack-kibrit-air-base', mission = 'attack',template='AttackConvoy', targetzone = 'Kibrit Air Base', type = 'surface'}),
    DirectorCapability:new({name = 'Wadi-al-jandali-support-Sam-Golf', mission = 'supply',template='SupplyConvoy', targetzone = 'SAM-Golf', type = 'surface'}),
    DirectorCapability:new({name = 'Wadi-Support-Melez', mission = 'supply',template='PlaneSupplyTemplate', targetzone = 'Melez'}),

})
zones.kibritairbase:addGroups({
    DirectorCapability:new({name = 'Kibrit-Air-Base-attack-Melez-Cap', mission = 'attack',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Melez', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'Kibrit-Air-Base-Support-Wadi-Al-Jandali', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Wadi al Jandali'}),
    DirectorCapability:new({name = 'Kibrit-Air-Base-support-Melez', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Melez'}),
    DirectorCapability:new({name = 'Kibrit-Air-Base-support-sam-Charlie', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'SAM-Charlie'}),
    DirectorCapability:new({name = 'Kibrit Air Base-Attack-Al Ismailiyah-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'Al Ismailiyah', Altitude = RunwayStrikeAltitude()}),
})
zones.alismailiyah:addGroups({
    DirectorCapability:new({name = 'ismailiyah-Patrol-Melez-Cap', mission = 'patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Melez', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'ismailiyah-support-assalihiyah', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'As Salihiyah'}),
	DirectorCapability:new({name = 'Al Ismailiyah-Attack-Kibrit Air Base-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'Kibrit Air Base', Altitude = RunwayStrikeAltitude()}),
})
zones.assalihiyah:addGroups({
    DirectorCapability:new({name = 'As-Salihiyah-Patrol-Red Carrier-Cap', mission = 'patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Red Carrier', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'As-Salihiyah-Support-Sam-Foxtrot', mission = 'supply',template='SupplyConvoy', targetzone = 'SAM-Foxtrot', type = 'surface'}),
    DirectorCapability:new({name = 'As-Salihiyah-Supply-Baluza', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Baluza'}),
    DirectorCapability:new({name = 'As-Salihiyah-supply-al-ismailiyah', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Al Ismailiyah'}),
    DirectorCapability:new({name = 'As-Salihiyah-Patrol-Melez-Cap', mission = 'patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Melez', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'As-Salihiyah-attack-Melez-Cap', mission = 'attack',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Melez', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'As-Salihiyah-Supply-AzZaqaziq', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'AzZaqaziq'}),
    DirectorCapability:new({name = 'As-Salihiyah-Supply-almansurah', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Al Mansurah'})
})


zones.inshasairbase:addGroups({
    DirectorCapability:new({name = 'Inshas-Airbase-patrol-al-ismailiyah-Cap', mission = 'patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Al Ismailiyah', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'Inshas-AirBase-Support-Cairo-International', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Cairo International Airport'}),
    DirectorCapability:new({name = 'Inshas-AirBase-Support-Cairo-West', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Cairo West'}),
	DirectorCapability:new({name = 'Inshas-Patrol-AzZaqaziq-Cap', mission = 'patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'AzZaqaziq', Altitude = CapAltitude()}),
})
zones.komawshim:addGroups({
    DirectorCapability:new({name = 'Kom-Awshim-Support-Beni-Suef', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Beni Suef'}),
    DirectorCapability:new({name = 'Kom-Awshim-Support-Cairo West', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Cairo West'}),
	DirectorCapability:new({name = 'Kom Awshim-Attack-Beni Suef-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'Beni Suef', Altitude = RunwayStrikeAltitude()})
})
zones.birmaairbase:addGroups({
    DirectorCapability:new({name = 'Birma-Air-Base-attack-Al Ismailiyah-Cap', mission = 'attack',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Al Ismailiyah', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'Birma-Air-Base-Support-jiyanklisairbase', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Jiyanklis Air Base'}),
    DirectorCapability:new({name = 'Birma Air Base-Attack-Jiyanklis Air Base-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'Jiyanklis Air Base', Altitude = RunwayStrikeAltitude()}),
})
zones.gebelelbasur:addGroups({
    DirectorCapability:new({name = 'gebelelbasur-support-Birma-Air-Base', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Birma Air Base'}),
    DirectorCapability:new({name = 'Gebel El Basur Air Base-Attack-Cairo West-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'Cairo West', Altitude = RunwayStrikeAltitude()}),
})
zones.jiyanklisairbase:addGroups({
    DirectorCapability:new({name = 'Jiyanklis-Air-Base-patrol-SAM-Hotel-Cap', mission = 'patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'SAM-Hotel', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'Jiyanklis-Air-Base-Support-borg-el-arab', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Borg El Arab International Airport'}),
    DirectorCapability:new({name = 'Jiyanklis Air Base-Attack-Borg El Arab-Airport-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'Borg El Arab International Airport', Altitude = RunwayStrikeAltitude()}),
    DirectorCapability:new({name = 'Jiyanklis Air Base-Attack-Gebel El Basur-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'Gebel El Basur Air Base', Altitude = RunwayStrikeAltitude()})
})

zones.cairowest:addGroups({
    DirectorCapability:new({name = 'CairoWest-Support-Melez', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Melez'}),
    DirectorCapability:new({name = 'CairoWest-Patrol-Wadi-Cap', mission = 'patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Wadi al Jandali', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'CairoWest-Patrol-AzZaqaziq-Cap', mission = 'patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'AzZaqaziq', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'CairoWest-Support-Wadi', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'Wadi al Jandali'}),
    DirectorCapability:new({name = 'CairoWest-Patrol-Cario-West-Cap', mission = 'patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Cairo West', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'Cairo West-Attack-Gebel El Basur Air Base-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'Gebel El Basur Air Base', Altitude = RunwayStrikeAltitude()}),
})

zones.borgelarab:addGroups({
    DirectorCapability:new({name = 'borg-el-arab-Support-SAM-India', mission = 'supply',template='HeloSupplyTemplate', targetzone = 'SAM-India'}),
    DirectorCapability:new({name = 'borg-el-arab-Support-Cairo International Airport', mission = 'supply',template='PlaneSupplyTemplate', targetzone = 'Cairo International Airport'}),
    DirectorCapability:new({name = 'borg-el-arab-Support-Wadi al Jandali', mission = 'supply',template='PlaneSupplyTemplate', targetzone = 'Wadi al Jandali'}),
    DirectorCapability:new({name = 'borg-el-arab-Support-As Salihiyah', mission = 'supply',template='PlaneSupplyTemplate', targetzone = 'As Salihiyah'}),
    DirectorCapability:new({name = 'borg-el-arab-Support-Al Ismailiyah', mission = 'supply',template='PlaneSupplyTemplate', targetzone = 'Al Ismailiyah'}),
    DirectorCapability:new({name = 'borg-el-arab-patrol-jiyanklis-air-base-Cap', mission = 'patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Jiyanklis Air Base', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'borg-el-arab-attack-Gebel El Basur-Cap', mission = 'attack',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Gebel El Basur Air Base', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'Borg El Arab-Attack-Jiyanklis-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'Jiyanklis Air Base', Altitude = RunwayStrikeAltitude()}),
})

zones.benisuef:addGroups({
    DirectorCapability:new({name = 'Beni Suef-Patrol-Kom Awshim-Cap',mission = 'patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone = 'Kom Awshim', Altitude = CapAltitude()}),
    DirectorCapability:new({name = 'Beni Suef-Attack-Kom Awshim-Runway', mission = 'attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone = 'Kom Awshim', Altitude = RunwayStrikeAltitude()}),
})


	local CarrierNavRefreshZones = {
		["Red Carrier"] = true,
		["ArtilleryFactory"] = true,
		["Borj Oil production Site"] = true,

	}

function SpawnFriendlyAssets(changedZone)

		if Era == 'Vietnam' then
			if zones.redcarrier.side == 2 then zones.redcarrier:disableZone(true) end
			return
		end

		if zones.redcarrier.side == 2 then zones.redcarrier:disableZone(true) end

		if changedZone and not CarrierNavRefreshZones[changedZone] then return end

		local redCarrierBlue = not bc:getZoneByName("Red Carrier").active

	bc:setCarrierNavigationAutoRoute({
		"CVN72_AREA_HOMEBASE",
		"CVN72_AREA_RED_CARRIER",
		"CVN72_AREA_EGYPT",
		"CVN72_AREA_EGYPT_FINAL",
	})

	bc:setCarrierNavigationAreaAvailability({
		CVN72_AREA_HOMEBASE = true,

		CVN72_AREA_RED_CARRIER = {
			available = redCarrierBlue,
			via = { "CVN72_AREA_TRANSITION_1", "CVN72_AREA_TRANSITION_2" },
			viaFrom = "CVN72_AREA_HOMEBASE",
			autoMove =  redCarrierBlue
		},
		CVN72_AREA_TRANSITION_1 = {
			available = redCarrierBlue,
			transit = true,
		},
		CVN72_AREA_TRANSITION_2 = {
			available = redCarrierBlue,
			transit = true,
		},
		CVN72_AREA_EGYPT = {
			available = not bc:getZoneByName("ArtilleryFactory").active,
			autoMove = not bc:getZoneByName("ArtilleryFactory").active,
		},
		CVN72_AREA_EGYPT_FINAL = {
			available = not bc:getZoneByName("Borj Oil production Site").active,
			autoMove = not bc:getZoneByName("Borj Oil production Site").active,
		},
	}, false)
end




zones.bengurion.airbaseName = "Ben-Gurion"
zones.bengurion.c130DeliveryOrigin = "dynamic"
zones.telnof.airbaseName = "Tel Nof"
zones.hatzor.airbaseName = "Hatzor"

zones.kedemhatzerim.airbaseName = "Hatzerim"
zones.nevatim.airbaseName = "Nevatim"
zones.nevatim.c130DeliveryOrigin = "dynamic"
zones.ramonairbase.airbaseName = "Ramon Airbase"
zones.elgora.airbaseName = "El Gora"
zones.elarish.airbaseName = "El Arish"
zones.ovda.airbaseName = "Ovda"
zones.birhasanah.airbaseName = "Bir Hasanah"
zones.melez.airbaseName = "Melez"
zones.melez.c130DeliveryOrigin = "dynamic"
zones.baluza.airbaseName = "Baluza"
zones.assalihiyah.airbaseName = "As Salihiyah"
zones.alismailiyah.airbaseName = "Al Ismailiyah"
zones.kibritairbase.airbaseName = "Kibrit Air Base"
zones.almansurah.airbaseName = "Al Mansurah"
zones.azzaqaziq.airbaseName = "AzZaqaziq"
zones.inshasairbase.airbaseName = "Inshas Airbase"
zones.inshasairbase.c130DeliveryOrigin = "dynamic"
zones.cairointernationalairport.airbaseName = "Cairo International Airport"
zones.cairointernationalairport.c130DeliveryOrigin = "dynamic"
zones.wadialjandali.airbaseName = "Wadi al Jandali"
zones.wadialjandali.c130DeliveryOrigin = "dynamic"
zones.cairowest.airbaseName = "Cairo West"
zones.cairowest.c130DeliveryOrigin = "dynamic"
zones.benisuef.airbaseName = "Beni Suef"
zones.benisuef.c130DeliveryOrigin = "dynamic"
zones.gebelelbasur.airbaseName = "Gebel El Basur Air Base"
zones.komawshim.airbaseName = "Kom Awshim"
zones.birmaairbase.airbaseName = "Birma Air Base"
zones.jiyanklisairbase.airbaseName = "Jiyanklis Air Base"
zones.borgelarab.airbaseName = "Borg El Arab International Airport"
zones.farpalpha.airbaseName = "FARP Alpha"
zones.farpbravo.airbaseName = "FARP Bravo"
zones.farpcharlie.airbaseName = "FARP Charlie"

zones.bengurion.LogisticCenter = true
zones.hatzor.LogisticCenter = true

zones.telnof.LogisticCenter = true

function checkAndDisableFriendlyZones()
	
end

timer.scheduleFunction(checkAndDisableFriendlyZones, {}, timer.getTime() + 5)

missions = {

}

for i,v in pairs(zones) do
	bc:addZone(v)
end

bc:addConnection("Ben-Gurion","Palmahim")
bc:addConnection("Palmahim","Tel Nof")
bc:addConnection("Tel Nof","Hatzor")
bc:addConnection("Hatzor","Kedem-Hatzerim")
bc:addConnection("Hatzor","SAM-Alpha")
bc:addConnection("Kedem-Hatzerim","Nevatim")
bc:addConnection("Kedem-Hatzerim","Ramon Airbase")
bc:addConnection("Nevatim","Ramon Airbase")
bc:addConnection("Ramon Airbase","FARP-Alpha")
bc:addConnection("Ramon Airbase","SAM-Bravo")
bc:addConnection("Ramon Airbase","MiningFacility")
bc:addConnection("FARP-Alpha","Ovda")
bc:addConnection("Ovda","FARP-Bravo")
bc:addConnection("Ovda","SecretTechFacility")
bc:addConnection("Ovda","InsurgentCamp")
bc:addConnection("Ovda","FuelDepo")
bc:addConnection("FARP-Bravo","El Gora")
bc:addConnection("El Gora","El Arish")
bc:addConnection("El Arish","FARP-Charlie")
bc:addConnection("FARP-Charlie","Baluza")
bc:addConnection("FARP-Charlie","Melez")
bc:addConnection("Melez","SAM-Delta")
bc:addConnection("Melez","Bir Hasanah")
bc:addConnection("Bir Hasanah","SAM-Charlie")
bc:addConnection("Bir Hasanah","ChemSite")
bc:addConnection("Baluza","Port Said")
bc:addConnection("Baluza","SAM-Echo")
bc:addConnection("Baluza","Red Carrier")
bc:addConnection("Red Carrier","As Salihiyah")
bc:addConnection("As Salihiyah","Al Ismailiyah")
bc:addConnection("As Salihiyah","SAM-Foxtrot")
bc:addConnection("Al Ismailiyah", "Kibrit Air Base")
bc:addConnection("Kibrit Air Base", "Wadi al Jandali")
bc:addConnection("Wadi al Jandali", "Cairo International Airport")
bc:addConnection("Wadi al Jandali","SAM-Golf")
bc:addConnection("Cairo International Airport", "Inshas Airbase")
bc:addConnection("Inshas Airbase", "AzZaqaziq")
bc:addConnection("AzZaqaziq","Al Mansurah")
bc:addConnection("Al Mansurah","ArtilleryFactory")
bc:addConnection("Al Mansurah","Borj Oil production Site")
bc:addConnection("Al Mansurah","SAM-Hotel")
bc:addConnection("SAM-Hotel","Birma Air Base")
bc:addConnection("Birma Air Base","Jiyanklis Air Base")
bc:addConnection("Jiyanklis Air Base","Borg El Arab International Airport")
bc:addConnection("Borg El Arab International Airport","SAM-India")
bc:addConnection("Borg El Arab International Airport", "Gebel El Basur Air Base")
bc:addConnection("Gebel El Basur Air Base", "Cairo West")
bc:addConnection("Cairo West","MissileFactory")
bc:addConnection("Cairo West", "Kom Awshim")
bc:addConnection("Kom Awshim", "Beni Suef")
bc:addConnection("Beni Suef","SAM-Juliett")
bc:addConnection("Beni Suef","TankFactory")
bc:addConnection("Beni Suef","AmmonitionDepo")

bc:addHiddenConnection("Melez","Ramon Airbase")
bc:addHiddenConnection("Melez","El Arish")

TheaterInfrastructure = {}
TheaterRegions = {
	{
		id = "israel_air_network",
		kind = "air_network",
		name = "Israeli Air Network",
		zones = {
			{ name = "Hatzor", role = "foothold" },
			{ name = "Ben-Gurion", role = "core" },
			{ name = "Palmahim", role = "member" },
			{ name = "Tel Nof", role = "member" },
			{ name = "SAM-Alpha", role = "defence" },
		},
	},
	{
		id = "negev_air_defence",
		kind = "air_defence",
		name = "Negev Air Defence",
		zones = {
			{ name = "Kedem-Hatzerim", role = "foothold" },
			{ name = "Ramon Airbase", role = "core" },
			{ name = "Nevatim", role = "member" },
			{ name = "El Gora", role = "member" },
			{ name = "FARP-Alpha", role = "member" },
			{ name = "MiningFacility", role = "member" },
			{ name = "SAM-Bravo", role = "defence" },
		},
	},
	{
		id = "north_sinai_air_defence",
		kind = "air_defence",
		name = "Northern Sinai Air Defence",
		zones = {
			{ name = "El Arish", role = "foothold" },
			{ name = "Melez", role = "core" },
			{ name = "FARP-Charlie", role = "member" },
			{ name = "Bir Hasanah", role = "member" },
			{ name = "Baluza", role = "member" },
			{ name = "Port Said", role = "member" },
			{ name = "ChemSite", role = "member" },
			{ name = "SAM-Charlie", role = "defence" },
			{ name = "SAM-Delta", role = "defence" },
			{ name = "SAM-Echo", role = "defence" },
		},
	},
	{
		id = "aqaba_corridor",
		kind = "strategic_corridor",
		name = "Aqaba Corridor",
		zones = {
			{ name = "FARP-Bravo", role = "foothold" },
			{ name = "Ovda", role = "core" },
			{ name = "InsurgentCamp", role = "member" },
			{ name = "SecretTechFacility", role = "member" },
			{ name = "FuelDepo", role = "member" },
		},
	},
	{
		id = "suez_canal_air_network",
		kind = "air_network",
		name = "Suez Canal Air Network",
		zones = {
			{ name = "As Salihiyah", role = "foothold" },
			{ name = "Al Ismailiyah", role = "core" },
			{ name = "Kibrit Air Base", role = "member" },
			{ name = "SAM-Foxtrot", role = "defence" },
		},
	},
	{
		id = "nile_delta_air_network",
		kind = "air_network",
		name = "Nile Delta Air Network",
		zones = {
			{ name = "AzZaqaziq", role = "foothold" },
			{ name = "Al Mansurah", role = "core" },
			{ name = "Birma Air Base", role = "member" },
			{ name = "Jiyanklis Air Base", role = "member" },
			{ name = "Borg El Arab International Airport", role = "member" },
			{ name = "Gebel El Basur Air Base", role = "member" },
			{ name = "ArtilleryFactory", role = "member" },
			{ name = "Borj Oil production Site", role = "member" },
			{ name = "SAM-Hotel", role = "defence" },
			{ name = "SAM-India", role = "defence" },
		},
	},
	{
		id = "cairo_east_air_network",
		kind = "air_network",
		name = "Eastern Cairo Air Network",
		zones = {
			{ name = "Inshas Airbase", role = "foothold" },
			{ name = "Cairo International Airport", role = "core" },
			{ name = "Wadi al Jandali", role = "member" },
			{ name = "SAM-Golf", role = "defence" },
		},
	},
	{
		id = "cairo_west_air_network",
		kind = "air_network",
		name = "Western Cairo Air Network",
		zones = {
			{ name = "Cairo West", role = "core" },
			{ name = "Kom Awshim", role = "member" },
			{ name = "Beni Suef", role = "member" },
			{ name = "MissileFactory", role = "member" },
			{ name = "TankFactory", role = "member" },
			{ name = "AmmonitionDepo", role = "member" },
			{ name = "SAM-Juliett", role = "defence" },
		},
	},
}
TheaterAreas = {
	{
		id = "israel_foothold",
		kind = "air_network",
		name = "Israeli Foothold",
		regions = { "israel_air_network" },
	},
	{
		id = "sinai_north",
		kind = "strategic_corridor",
		name = "Northern Sinai",
		regions = {
			"negev_air_defence",
			"north_sinai_air_defence",
			"aqaba_corridor",
		},
	},
	{
		id = "egypt_canal",
		kind = "strategic_corridor",
		name = "Egypt - Suez Canal",
		regions = { "suez_canal_air_network" },
		zones = {
			{ name = "Red Carrier", role = "support" },
		},
	},
	{
		id = "egypt_delta",
		kind = "air_network",
		name = "Egypt - Nile Delta",
		regions = { "nile_delta_air_network" },
	},
	{
		id = "cairo_east",
		kind = "air_network",
		name = "Egypt - Eastern Cairo",
		regions = { "cairo_east_air_network" },
	},
	{
		id = "cairo_west",
		kind = "strategic_hinterland",
		name = "Egypt - Western Cairo",
		regions = { "cairo_west_air_network" },
	},
}

--[[
zones.tankfactory:addCriticalObject('TankFactory1')
zones.tankfactory:addCriticalObject('TankFactory2')
zones.tankfactory:addCriticalObject('TankFactory3')
zones.tankfactory:addCriticalObject('TankFactory4')

zones.fueldepo:addCriticalObject('Fueldepo1')
zones.fueldepo:addCriticalObject('Fueldepo2')
zones.fueldepo:addCriticalObject('Fueldepo3')
zones.fueldepo:addCriticalObject('Fueldepo4')
zones.fueldepo:addCriticalObject('Fueldepo5')
zones.fueldepo:addCriticalObject('Fueldepo6')


zones.chemsite:addCriticalObject('chemsite1')
zones.chemsite:addCriticalObject('chemsite2')
zones.chemsite:addCriticalObject('chemsite3')
zones.chemsite:addCriticalObject('chemsite4')
zones.chemsite:addCriticalObject('chemsite5')
zones.chemsite:addCriticalObject('chemsite6')
zones.chemsite:addCriticalObject('chemsite7')
zones.chemsite:addCriticalObject('chemsite8')

zones.missilefactory:addCriticalObject('missilefactory1')
zones.missilefactory:addCriticalObject('missilefactory2')

zones.secrettechfacility:addCriticalObject('SecretTechFacility1')
zones.secrettechfacility:addCriticalObject('SecretTechFacility2')
zones.secrettechfacility:addCriticalObject('SecretTechFacility3')
zones.secrettechfacility:addCriticalObject('SecretTechFacility4')
zones.secrettechfacility:addCriticalObject('SecretTechFacility5')


zones.ammonitiondepo:addCriticalObject('Ammodepo1')
zones.ammonitiondepo:addCriticalObject('Ammodepo2')
zones.ammonitiondepo:addCriticalObject('Ammodepo3')
zones.ammonitiondepo:addCriticalObject('Ammodepo4')

--]]

Group.getByName('Ramon-Forces-attack'):destroy()
zones.ramonairbase:registerTrigger('captured', function(event,sender)
	local kr = bc:getZoneByName('Ramon Airbase')
	if kr.side == 2 and not CustomFlags['ramonairbasecaptured'] then
		if not IsGroupActive('Ramon-Forces-attack') then
			Respawn.Group('Ramon-Forces-attack')
            CustomFlags['ramonairbasecaptured'] = true
            timer.scheduleFunction(function()
            trigger.action.outTextForCoalition(2, L10N:Get("SINAI_EVENT_RAMON_SCUDS"), 30)
            trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
            end, {}, timer.getTime() + 30)
		end
	end
end, 'ramonairbasecaptured')

Group.getByName('Melez-Forces-attack'):destroy()
zones.melez:registerTrigger('captured', function(event,sender)
	local kr = bc:getZoneByName('Melez')
	if kr.side == 2 and not CustomFlags['melezcaptured'] then
		if not IsGroupActive('Melez-Forces-attack') then
			Respawn.Group('Melez-Forces-attack')
            CustomFlags['melezcaptured'] = true
            timer.scheduleFunction(function()
            trigger.action.outTextForCoalition(2, L10N:Get("SINAI_EVENT_MELEZ_ARTILLERY"), 30)
            trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
            end, {}, timer.getTime() + 180)
		end
	
	    timer.scheduleFunction(function()
    trigger.action.outTextForCoalition(2, L10N:Get("SINAI_EVENT_MELEZ_ARTILLERY_INTEL"), 30)
    end, {}, timer.getTime() + math.random(360, 480))
end
end, 'melezcaptured')

zones.tankfactory:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
end, 'disabletankfactory2', nil, {disablesZone = true})

zones.fueldepo:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
end, 'disablefueldepo1', nil, {disablesZone = true})

zones.portsaid:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
end, 'disableportsaid', nil, {disablesZone = true})

zones.redcarrier:registerTrigger('lost', function(event, sender)
	sender:disableZone(true)
end, 'disableredcarrier', nil, {disablesZone = true})

zones.secrettechfacility:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
end, 'disablesecrettechfacility1', nil, {disablesZone = true})

zones.artilleryfactory:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("SINAI_SETUP_ARTILLERY_FACTORY_DISABLED"),20)
end, 'disableartilleryfactory', nil, {disablesZone = true})

zones.miningfacility:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("SINAI_SETUP_MINING_FACILITY_CLEARED"),20)
end, 'disableminingfacility', nil, {disablesZone = true})


zones.ammonitiondepo:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
end, 'disableammonitiondepo2', nil, {disablesZone = true})

zones.insurgentcamp:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("SINAI_SETUP_INSURGENT_CAMP_DESTROYED"),20)
end, 'disableinsurgentcamp', nil, {disablesZone = true})


zones.chemsite:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
end, 'disablechemsite1', nil, {disablesZone = true})

zones.missilefactory:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("SINAI_SETUP_MISSILE_FACTORY_DESTROYED"),20)
end, 'disablemissilefactory', nil, {disablesZone = true})

zones.borjoil:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("SINAI_SETUP_BORJ_OIL_DESTROYED"),20)
end, 'disablemborjoil', nil, {disablesZone = true})

------------------------------------------ SAM DISABLE --------------------------------------------

zones.samhotel:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("SINAI_SETUP_SAM_HOTEL_DESTROYED"),20)
end, 'disablesamhotel', nil, {disablesZone = true})


zones.samindia:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("SINAI_SETUP_SAM_INDIA_DESTROYED"),20)
end, 'disablesamindia', nil, {disablesZone = true})

------------------------------------------ SAM DISABLE --------------------------------------------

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
	local roamPrefixes = {
		'Red Armor Group',
		'Red Armour Group',
		"Red SAM AAA #",
		"Red SAM AAA 2 #",
		"Red SAM AAA 5 #",
		"Red SAM AAA 6 #",
		"Red SAM AAA 7 #",
		"Red SAM AAA 8 #",
		"Red SAM AAA 9 #",
		"Red SAM AAA 10 #",
		"Red SAM SHORAD",
		"Red Mech group",
		"Red Special",
		"Neustrashimy #",
		"Molniya #",
		"Rezky #",
		"Grisha #",
		"FacLa #",
	}
	if GlobalSettings.pvpEnabled == true then
		roamPrefixes[#roamPrefixes + 1] = "^Blue Armor Modern #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue Armor Coldwar #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue Armor Vietnam #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue SAM AAA Gepard #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue SAM AAA Vulcan #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue SAM SHORAD Avenger #"
	end
	if not DisableZonePatrol then bc:roamGroupsToLocalSubZone(roamPrefixes, 30, nil, { groupMin = 10, groupMax = 45, zoneMin = 120, zoneMax = 360, cycleMin = 420, cycleMax = 720 }) end
end, {}, timer.getTime() + 30)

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
  groundattack   = 5,
  dynamicdecoy   = 1,
  dynamicstatic  = 4,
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
			local T = knownT or L10N:ForGroup(groupId)
			local zoneMenu = remember(missionCommands.addSubMenuForGroup(groupId, label, parentMenu))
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
end
if bc.shopItems['supplies'] then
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
-----------------------------------------------DYNAMIC SHOP ------------------------------------------


bc:registerShopItem('dynamiccap', LTGet("SYRIA_SHOP_ITEM_CAP_FLIGHT"), ShopPrices.dynamiccap, function(sender)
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
		local T = L10N:ForGroup(groupId)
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
		local T = L10N:ForGroup(groupId)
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
		local T = L10N:ForGroup(groupId)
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
---

bc:registerShopItem('dynamiccas', LTGet("SYRIA_SHOP_ITEM_CAS_FLIGHT"), ShopPrices.dynamiccas,
function(sender)
    if casActive then
        return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "CAS")
    end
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
            return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "bomb run")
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
			'Ben-Gurion',
			'Hatzor',
			'Nevatim',
			'Ramon Airbase',
			'El Gora',
			'El Arish',
			'Ovda',
			'Melez',
			'As Salihiyah',
			'Al Ismailiyah',
			'Al Mansurah',
			'AzZaqaziq',
			'Inshas Airbase',
			'Cairo International Airport',
			'Wadi al Jandali',
			'Cairo West',
			'Beni Suef',
			'Gebel El Basur Air Base',
			'Birma Air Base',
			'Jiyanklis Air Base',
			'Borg El Arab International Airport',
		},
		recoveryMinRunwayLengthMeters = 1800,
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
            return LTFormat("SYRIA_SHOP_NO_FRIENDLY_SPAWN", "building strike")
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
---------------------------------------------END DYNAMIC SHOP ------------------------------------------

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

bc:registerShopItem('groundattack', LTGet("SYRIA_SHOP_ITEM_GROUND_ATTACK"), ShopPrices.groundattack, function(sender)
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
			local T = L10N:ForGroup(groupId)
			local zoneMenu = remember(missionCommands.addSubMenuForGroup(groupId, label, parentMenu))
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


local smokeTargetMenu = nil
bc:registerShopItem('smoke', LTGet("SYRIA_SHOP_ITEM_SMOKE_MARKERS"), ShopPrices.smoke, function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
	if params.zone and params.zone.side == 1 then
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

  ------------------------------ END 9 line jtac AM END ----------------------------------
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
            if zone and zone.side ~= 1 or not zone.active then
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
			local T = knownT or L10N:ForGroup(groupId)
			local zoneMenu = remember(missionCommands.addSubMenuForGroup(groupId, label, parentMenu))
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
		return L10N:Get("SYRIA_SHOP_MASS_ATTACK_UNAVAILABLE")
	end
	return bc:triggerRedMassAttack()
end

bc:registerShopItem(RED_MASS_ATTACK_ID, LTGet("SYRIA_SHOP_ITEM_RED_MASS_ATTACK"), RED_MASS_ATTACK_COST, redMassAttackAction)
local RED_STRATEGIC_BOMBER_ID = "strategicbomberRed"

bc:registerShopItem(RED_STRATEGIC_BOMBER_ID, strategicBomberShopName, ShopPrices.strategicbomber, function(sender)
	return StrategicBomber.LaunchRed()
end, nil, 50)
-- end of red

local infMenu=nil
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

bc:registerShopItem('zinf',LTGet("SYRIA_SHOP_ITEM_UPGRADE_INFANTRY"),ShopPrices.zinf,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params)
	if params.zone and params.zone.side == 2 and not params.zone.suspended then
		local max = 2 + (bc.globalExtraUnlock and 1 or 0)
		if params.zone.upgradesUsed >= max then
			if not bc.globalExtraUnlock then
				return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED_EXTRA")
			end
			return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED")
		end
		params.zone:addExtraSlot('blueInfantry') -- checked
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
local function canAddPlacementSam(zoneObj)
	if CustomSamSpawnSlots[zoneObj.zone] ~= true then return true end
	for _, entry in ipairs(zoneObj.upgrades.blue) do
		if classifyBlueUpgradeName(getUpgradeEntryName(entry)) == 'sam' then return false end
	end
	return true
end
bc:registerShopItem('zsam',samLabel,ShopPrices.zsam,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params)
	if params.zone and params.zone.side==2 and not params.zone.suspended then
		if classifyBlueUpgradeName(sender.upgradeTemplate) == 'sam' and not canAddPlacementSam(params.zone) then
			return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED")
		end
		local max = 2 + (bc.globalExtraUnlock and 1 or 0)
		if params.zone.upgradesUsed >= max then
			if not bc.globalExtraUnlock then
				return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED_EXTRA")
			end
			return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED")
		end
		params.zone:addExtraSlot(sender.upgradeTemplate) --checked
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
bc.shopItems['groundattack'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['groundattack'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['dynamicbomb'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['dynamicbomb'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['strategicbomber'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['strategicbomber'].groupZoneSelector.refreshTags = { 'enemy_targets', 'friendly_targets' }
if bc.shopItems['dynamicstatic'] and bc.shopItems['dynamicstatic'].groupZoneSelector then
	bc.shopItems['dynamicstatic'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
	bc.shopItems['dynamicstatic'].groupZoneSelector.refreshTags = { 'enemy_targets' }
end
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
	if params.zone and params.zone.side==2 and not params.zone.suspended then
		local max = 2 + (bc.globalExtraUnlock and 1 or 0)
		if params.zone.upgradesUsed >= max then
			if not bc.globalExtraUnlock then
				return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED_EXTRA")
			end
			return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED")
		end
		local slotID = Era == 'Vietnam' and 'Blue Armor Vietnam'
			or (Era == 'Coldwar' and 'Blue Armor Coldwar' or 'Blue Armor Modern') -- checked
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

Group.getByName('Blue SAM PATRIOT'):destroy()
local patMenu=nil
bc:registerShopItem('zpat', LTGet("SYRIA_SHOP_ITEM_UPGRADE_PATRIOT"), ShopPrices.zpat, samItem.action, samItem.altAction)
local patItem = bc.shopItems['zpat']
patItem.upgradeTemplate = 'Blue SAM PATRIOT'
patItem.upgradeLabel = 'PATRIOT'
patItem.groupZoneSelector = samItem.groupZoneSelector
bc.shopItems['zpat'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['zpat'].groupZoneSelector.refreshTags = { 'friendly_targets' }

local placementSamSelector = {
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj)
		return bc:isEligibleBlueZoneUpgradeTarget(zoneObj) and canAddPlacementSam(zoneObj)
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_ZONE"),
	candidateBucket = 'blue_unsuspended',
	refreshTags = { 'friendly_targets' },
}
for _, itemId in ipairs({ 'zsam', 'zhawk', 'zpat' }) do
	bc.shopItems[itemId].groupZoneSelector = placementSamSelector
end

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

bc:registerShopItem('gslot',LTGet("SYRIA_SHOP_ITEM_EXTRA_SLOT"),ShopPrices.gslot,function(sender)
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
end,function(_, params)
        return bc:processMapFarpPurchase(params)
end)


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
bc:addShopItem(2, 'groundattack', -1, 7, ShopRankRequirements.groundattack, ShopCats.AIAttack) -- Ground attack convoy
bc:addShopItem(2, 'strategicbomber', -1, 8, ShopRankRequirements.strategicbomber, ShopCats.AIAttack) -- Strategic Bomber
bc:addShopItem(2, 'dynamicstatic', -1, 6, ShopRankRequirements.dynamicstatic, ShopCats.AIAttack) -- Static structure Flight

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
supplyZones = {
	
	'Ben-Gurion', 
	'Palmahim', 
	'Tel Nof', 
	'Hatzor', 
	'Kedem-Hatzerim', 
	'Nevatim', 
	'Ramon Airbase',
	'El Gora',
	'El Arish',
	'Ovda',
	'Bir Hasanah',
	'Melez',
	'Baluza',
	'Al Mansurah',
	'As Salihiyah',
	'Al Ismailiyah',

	'AzZaqaziq',
	'Kibrit Air Base',
	'Inshas Airbase',
	'Cairo International Airport',
	'Wadi al Jandali',
	'Cairo West',
	'Beni Suef',
	'Birma Air Base',
	
	'FARP-Alpha',
	'FARP-Bravo',
	'FARP-Charlie',
	'Gebel El Basur Air Base',
	'Kom Awshim'
}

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

bc:loadFromDisk() -- will load and overwrite default zone levels, sides, funds, and available shop items
-- Defense shop era availability also applies to restored shop entries.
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
if bc.redCityCheckpointConfig then bc.redCityCheckpointConfig.roadEntriesReady = true end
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
	bc:enableCarrierNavigation()
	if not bc.carrierNavigation or not next(bc.carrierNavigation) then
		bc:deployCarrierNavigationArea("CVN72_AREA_HOMEBASE")
	end
else
	destroyGroupIfActive('CVN-72')
	destroyGroupIfActive('CVN-74')
	destroyGroupIfActive('Tarawa')
end
local HuntNumber = SplashDamage and math.random(8,15) or math.random(6,15)
local AirHuntNumber = math.random(4,8)
bc:initHunter(HuntNumber, AirHuntNumber)
SCHEDULER:New(nil, function() bc:_buildHunterBaseList() end, {}, 1)

SCHEDULER:New(nil, function() spawnAwacs(1,nil,10) end, {}, 5)
SCHEDULER:New(nil, function() spawnAwacs(2,nil,10) end, {}, 6)

AWACS_CFG = {
    [1] = { alt=30000, speed=350, hdg=270, leg=15, sep=150 }, -- red
    [2] = { alt=30000, speed=350, hdg=270, leg=15, sep=75 }   -- blue
}

if Era ~= 'Vietnam' then
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_EGYPT", "SAM-India",true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_EGYPT", "Birma Air Base",true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_EGYPT", "Al Mansurah",true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_EGYPT", "SAM-Hotel",true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_RED_CARRIER", "Port Said",true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_RED_CARRIER", "Baluza",true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_RED_CARRIER", "ArtilleryFactory",true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_RED_CARRIER", "SAM-Foxtrot",true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_RED_CARRIER", "SAM-Echo",true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_RED_CARRIER", "Al Mansurah",true)
end

GlobalSettings.autoSuspendNmBlue = 120   		-- suspend blue zones deeper than this nm
GlobalSettings.autoSuspendNmRed = 120   		-- suspend red zones deeper than this nm
evc = EventCommander:new({ decissionFrequency=30*60, decissionVariance=30*60, skipChance = 10, strikeFrequency=5*60})
evc:init()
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
	minPlaneAttackNm = 25,
	minHeloAttackNm = 15,
	minSeadAttackNm = 40,
	minLongRangeSeadAttackNm = 60,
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
---------------------- Destroy SCUDS at Gebel El Basur Air Base (31) ------------------
Group.getByName('Quwaysina-Scuds'):destroy()
local gebelScudEvent = {
	id='Quwaysinascuds',
	action = function(event)
	RespawnGroup('Quwaysina-Scuds')
		RegisterGroupTarget('Quwaysina-Scuds',250,L10N:Get("SINAI_TARGET_DESTROY_SCUDS"),'Quwaysinascuds')
		timer.scheduleFunction(function(param, time)
			local launcher = Group.getByName('Quwaysina-Scuds')
			if launcher then
				local tgts = {
					'Melez',
					'As Salihiyah',
					'Al Ismailiyah',
					'Kibrit Air Base',
					'Wadi al Jandali',
					'Baluza'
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
				trigger.action.outTextForCoalition(2, L10N:Format("SINAI_EVENT_GEBEL_SCUDS_LAUNCHING", choice.zone), 15)
					return true
				end, {nativeLauncher:getUnit(1):getPoint(), choice._cz.point})
			end
		end, {}, timer.getTime()+(20*60))
	end,
	canExecute = function(event)
		if event._idleAttackPendingLaunch then return false end
		if ActiveMission['Quwaysinascuds'] then return false end
		if math.random(1, 100) > 50 then return false end
		local gr = Group.getByName('Quwaysina-Scuds')
		if gr then return false end
		local gabel = bc:getZoneByName('Gebel El Basur Air Base')
		if not gabel or gabel.side ~= 1 or (gabel.suspended and not gabel._idleSuspended) then return false end
		local triggers = {'Melez', 'Baluza', 'Kibrit Air Base'}
		for _,v in ipairs(triggers) do
			local zone = bc:getZoneByName(v)
			if zone.side == 2 and (not zone.suspended or zone._idleSuspended) then
				return true
			end
		end		
		return false
	end
}
evc:addEvent(gebelScudEvent)
mc:trackMission({
	idleAttackEvent = gebelScudEvent,
	title = LTGet("SINAI_MISSION_SCUDS_GEBEL_TITLE"),
	description = LTGet("SINAI_MISSION_SCUDS_GEBEL_DESC"),
	messageStart = L10N:Get("SINAI_MISSION_SCUDS_START"),
	messageEnd = L10N:Get("SINAI_MISSION_SCUDS_END"),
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
		if not ActiveMission['Quwaysinascuds'] then return false end
		if Group.getByName('Quwaysina-Scuds') then return true end
		bc:cancelGroupTargetMission('Quwaysinascuds', 2)
		ActiveMission['Quwaysinascuds'] = nil
		return false
	end
})
----------------------- End Destroy SCUDS at Gebel El Basur Air Base (31) ---------------------

------------------------------- Destroy SCUDS at Baluza (14) ----------------------------------
Group.getByName('Baluza-Scuds'):destroy()
local baluzaScudEvent = {
    id='Baluza-scuds',
    action = function(event)
		RespawnGroup('Baluza-Scuds')
		RegisterGroupTarget('Baluza-Scuds',250,L10N:Get("SINAI_TARGET_DESTROY_SCUDS"),'Baluza-scuds')
		timer.scheduleFunction(function(param, time)
			local launcher = Group.getByName('Baluza-Scuds')
			if launcher then
				local tgts = {
					'Ramon Airbase',
					'El Arish',
					'El Gora',
					'Ovda',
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
				trigger.action.outTextForCoalition(2, L10N:Format("SINAI_EVENT_BALUZA_SCUDS_LAUNCHING", choice.zone), 15)
					return true
				end, {nativeLauncher:getUnit(1):getPoint(), choice._cz.point})
			end
		end, {}, timer.getTime()+(20*60))
	end,  
    canExecute = function(event)
		if event._idleAttackPendingLaunch then return false end
		if ActiveMission['Baluza-scuds'] then return false end
        if math.random(1, 100) > 50 then return false end
        local gr = Group.getByName('Baluza-Scuds')
        if gr then return false end

        local baluza = bc:getZoneByName('Baluza')
        if baluza.side ~= 1 or (baluza.suspended and not baluza._idleSuspended) then return false end
        local melez = bc:getZoneByName('Melez')
        if melez.side ~= 2 or (melez.suspended and not melez._idleSuspended) then return false end
        
        local triggers = {'Ramon Airbase', 'El Gora', 'Ovda'}
        for _,v in ipairs(triggers) do
            local zone = bc:getZoneByName(v)
            if zone.side == 2 and (not zone.suspended or zone._idleSuspended) then
                return true
            end
        end
        
        return false
    end
}
evc:addEvent(baluzaScudEvent)
mc:trackMission({
	idleAttackEvent = baluzaScudEvent,
	title = LTGet("SINAI_MISSION_SCUDS_BALUZA_TITLE"),
	description = LTGet("SINAI_MISSION_SCUDS_BALUZA_DESC"),
	messageStart = L10N:Get("SINAI_MISSION_SCUDS_START"),
	messageEnd = L10N:Get("SINAI_MISSION_SCUDS_END"),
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
		if not ActiveMission['Baluza-scuds'] then return false end
		if Group.getByName('Baluza-Scuds') then return true end
		bc:cancelGroupTargetMission('Baluza-scuds', 2)
		ActiveMission['Baluza-scuds'] = nil
		return false
	end
})

------------------------------- End Destroy SCUDS at Baluza (14) --------------------------------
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

--------------------------------------- Intercept enemy airstrike -------------------------------------
local airstrike_COOLDOWN = 0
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
		RegisterGroupTarget(groupName,500,L10N:Get("SINAI_TARGET_INTERCEPT_AIRSTRIKE"),'cas')
	end,
})

mc:trackMission({
	title = LTGet("SINAI_MISSION_INTERCEPT_AIRSTRIKE_TITLE"),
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
		local msg = LT(T):Get("SINAI_MISSION_INTERCEPT_AIRSTRIKE_START")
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
		return LT(T):Get("SINAI_MISSION_INTERCEPT_AIRSTRIKE_END")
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
    end,
    isActive = function()
		if not ActiveMission['cas'] then return false end
		local gr = Group.getByName(attackGrp)
		if gr then return true end
		bc:cancelGroupTargetMission('cas', 2)
		ActiveMission['cas'] = nil
		return false
	end
})

---------------------------------- End intercept enemy airstrike ---------------------------------
-------------------------------------- Intercept cargo plane -------------------------------------

Group.getByName('evt-cargointercept1'):destroy()
Group.getByName('evt-cargointercept2'):destroy()
Group.getByName('evt-cargointercept3'):destroy()
local cargoDieEvent = nil
evc:addEvent({
	id = 'cargointercept',
	action = function()
		local planes = {'evt-cargointercept1','evt-cargointercept2','evt-cargointercept3'}
		local choice = math.random(1,#planes)
		RespawnGroup(planes[choice])
		local u = Group.getByName(planes[choice]):getUnit(1)
		if u then RegisterUnitTarget(u:getName(),500,L10N:Get("SINAI_TARGET_CARGO_PLANE_MISSION"),'cargointercept') end
	end,
	canExecute = function()
		if ActiveMission['cargointercept'] then return false end
		if math.random(1,100) < 70 then return false end
		local gebel = bc:getZoneByName('Gebel El Basur Air Base')
		if gebel.side ~= 1 or (gebel.suspended and not gebel._idleSuspended) then return false end
		local cairoWest = bc:getZoneByName('Cairo West')
		if cairoWest.side ~= 1 or (cairoWest.suspended and not cairoWest._idleSuspended) then return false end
		if Group.getByName('evt-cargointercept1') then return false end
		if Group.getByName('evt-cargointercept2') then return false end
		if Group.getByName('evt-cargointercept3') then return false end
		return true
	end
})
mc:trackMission({
	title = LTGet("SINAI_MISSION_INTERCEPT_CARGO_TITLE"),
	description = LTGet("SINAI_MISSION_INTERCEPT_CARGO_DESC"),
	messageStart = L10N:Get("SINAI_MISSION_INTERCEPT_CARGO_START"),
	messageEnd = L10N:Get("SINAI_MISSION_INTERCEPT_CARGO_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "radio1.ogg")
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
-------------------------------------- End intercept cargo plane -------------------------------------

------------------------------------- Destroy cargo & battle ships -----------------------------------
Group.getByName('evt-shiptercept2'):destroy()
Group.getByName('evt-shiptercept3'):destroy()
local shipDieEvent = nil
evc:addEvent({
	id = 'shiptercept',
	action = function()
		local ships = {'evt-shiptercept2','evt-shiptercept3'}
		local choice = math.random(1, #ships)
		RespawnGroup(ships[choice])
		RegisterGroupTarget(ships[choice],500,L10N:Get("SINAI_TARGET_CARGO_SHIP"),'shiptercept')
	end,
	canExecute = function()
		if ActiveMission['shiptercept'] then return false end
		if math.random(1, 100) < 70 then return false end
		if Group.getByName('evt-shiptercept2') then return false end
		if Group.getByName('evt-shiptercept3') then return false end
		return true
	end
})

mc:trackMission({
    title = LTGet("SINAI_MISSION_DESTROY_SHIPS_TITLE"),
    description = LTGet("SINAI_MISSION_DESTROY_SHIPS_GENERAL_DESC"),
    messageStart = L10N:Get("SINAI_MISSION_DESTROY_SHIPS_START"),
    messageEnd = L10N:Get("SINAI_MISSION_DESTROY_SHIPS_END"),
    startAction = function()
        if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "radio2.ogg")
        end
    end,
    endAction = function()
        if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
    end,
    isActive = function()
		if not ActiveMission['shiptercept'] then return false end
		if Group.getByName('evt-shiptercept2') then return true end
		if Group.getByName('evt-shiptercept3') then return true end
		bc:cancelGroupTargetMission('shiptercept', 2)
		ActiveMission['shiptercept'] = nil
		return false
    end
})

------------------------------- End destroy cargo & battle ships ----------------------------
------------------------------------- Destroy artillery -------------------------------------

Group.getByName('evt-Salihiyah-attack-melez-art'):destroy()
local salihiyahArtilleryEvent = {
    id = 'artilleryattack',
    action = function(event)
		local source, target = event._launchSource, bc:getZoneByName('Ramon Airbase')
		event._launchSource = nil
		local native
		local owner = {side=1, zoneCommander=source, idleAttackIsActive=function()
			return native and native:isExist() and native:getSize() > 0 or false
		end}
		return mc:launchIdleAttack(event, owner, target, function()
			if source.side ~= 1 or (source.suspended and not source._idleSuspended) then return false end
			local group = RespawnGroup('evt-Salihiyah-attack-melez-art')
			if not group then return false end
			native = group:GetDCSObject()
			target._idleAttackHold = true
			RegisterGroupTarget('evt-Salihiyah-attack-melez-art',250,L10N:Get("SINAI_TARGET_DESTROY_ARTILLERY"),'artilleryattack')
			return true
		end)
    end,
    canExecute = function(event)
		event._launchSource = nil
		if event._idleAttackPendingLaunch then return false end
		if ActiveMission['artilleryattack'] then return false end
        if math.random(1, 100) < 60 then return false end
		local source, gate = bc:getZoneByName('As Salihiyah'), bc:getZoneByName('Melez')
		if source.side ~= 1 or (source.suspended and not source._idleSuspended) then return false end
        if gate.side ~= 2 or (gate.suspended and not gate._idleSuspended) then return false end
        if Group.getByName('evt-Salihiyah-attack-melez-art') then return false end
		event._launchSource = source
        return true
    end
}
evc:addEvent(salihiyahArtilleryEvent)

mc:trackMission({
	idleAttackEvent = salihiyahArtilleryEvent,
	title = LTGet("SINAI_MISSION_DESTROY_ARTILLERY_TITLE"),
	description = LTGet("SINAI_MISSION_DESTROY_ARTILLERY_DESC"),
	messageStart = L10N:Get("SINAI_MISSION_DESTROY_ARTILLERY_START"),
	messageEnd = L10N:Get("SINAI_MISSION_DESTROY_ARTILLERY_END"),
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
		if not ActiveMission['artilleryattack'] then return false end
		if Group.getByName('evt-Salihiyah-attack-melez-art') then return true end
		bc:cancelGroupTargetMission('artilleryattack', 2)
		ActiveMission['artilleryattack'] = nil
		return false
	end
})
-------------------------------------- End of destroy artillery -------------------------------------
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
		local wp = WaypointList[attackTarget1] or ""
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
		local wp = WaypointList[attackTarget2] or ""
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

--                      RUN WAY STRIKE MISSION                     --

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
--                      END OF RUN WAY STRIKE MISSION              --
---------------------------------------------------------------------
--                      ESCORT MISSION                             --

function generateEscortMission(zoneName, groupName, groupID, group, mission)
    local mission = mission or missions[zoneName]
    if not mission then return false end
	local T = L10N:ForGroup(groupID)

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
		trigger.action.outTextForGroup(groupID, T:Format("MISSION_ESCORT_ACTIVE_PENDING", mission.zone, mission.TargetZone), 30)
        return
    end
	if mc.missionFlags[zoneName] then
			trigger.action.outSoundForGroup(groupID, "ding.ogg")
			trigger.action.outTextForGroup(groupID, T:Format("MISSION_ESCORT_SPECIAL_AVAILABLE", mission.zone, mission.TargetZone), 30)
		return 
	end

    mc:trackMission({
        MainTitle = function(T) return LT(T):Get("MISSION_ESCORT_TITLE") end,
        title = function(T) return LT(T):Get("MISSION_ESCORT_TITLE") end,
		titleBefore = function(self)
			self.notified = true
			local T = L10N:ForGroup(groupID)
			trigger.action.outSoundForGroup(groupID, "ding.ogg")
			trigger.action.outTextForGroup(groupID, T:Format("MISSION_ESCORT_SPECIAL_AVAILABLE", mission.zone, mission.TargetZone), 30)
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
					local T = L10N:ForGroup(groupID)
					trigger.action.outSoundForGroup(groupID, "cancel.ogg")
					trigger.action.outTextForGroup(groupID, T:Get("SYRIA_ESCORT_FAILED_RETRY"), 30)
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
							bc.playerContributions[2][pl] = bc.playerContributions[2][pl] + share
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


-- scenery and missions

local sceneryList = {
  ["factoryBulding"] = {SCENERY:FindByZoneName("factoryBulding")},
  ["factoryBulding2"] = {SCENERY:FindByZoneName("factoryBulding2")},
  ["factoryBulding3"] = {SCENERY:FindByZoneName("factoryBulding3")},
  ["FactoryStrike"] = {SCENERY:FindByZoneName("FactoryStrike")},
 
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
    trigger.action.outText(name .. ' is missing', 30)
  end
end
end, {}, timer.getTime() + 1)

Group.getByName('FactoryStrike'):destroy()
Group.getByName('Red SAM SA-3 Fixed SAM'):destroy()
evc:addEvent({
	id = 'FactoryStrike',
	StrikeMission = true,
	action = function()
		RespawnGroup('FactoryStrike')
		RegisterGroupTarget('FactoryStrike',500,L10N:Get("SINAI_TARGET_FACTORY_STRIKE"),'FactoryStrike',true)
	end,
	canExecute = function()
		if CustomFlags['FactoryStrike'] then return false end
		if ActiveMission['FactoryStrike'] then return false end
		local wadi = bc:getZoneByName('Wadi al Jandali')
		if wadi.side ~= 2 or (wadi.suspended and not wadi._idleSuspended) then return false end
		return true
	end
})

mc:trackMission({
	title = LTGet("SINAI_MISSION_HIGH_VALUE_TITLE"),
	description = LTGet("SINAI_MISSION_HIGH_VALUE_DESC"),

	messageStart = L10N:Get("SINAI_MISSION_HIGH_VALUE_START"),
	messageEnd = L10N:Get("SINAI_MISSION_HIGH_VALUE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	  if isRedTemplateEnabled("SA-3") then
		RespawnGroup('Red SAM SA-3 Fixed SAM')
	  end
	end,
	isActive = function()
		if CustomFlags["FactoryStrike"] then return false end
		if not ActiveMission['FactoryStrike'] then return false end
		if Group.getByName('FactoryStrike') then return true end
		bc:cancelGroupTargetMission('FactoryStrike')
		ActiveMission['FactoryStrike'] = nil
		return false
	end
})


evc:addEvent({
	id = 'factoryBulding',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['factoryBulding'][1] or SCENERY:FindByZoneName('factoryBulding')
		if not tgt then
			trigger.action.outText('factoryBulding is missing',30)
			return
		end
		RegisterScoreTarget('factoryBulding',tgt,500,L10N:Get("SINAI_TARGET_HIGH_VALUE_FACTORY"),true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("SINAI_TARGET_HIGH_VALUE_FACTORY"),p,2,false,false)
			MissionMarks['factoryBulding'] = missionMarkId
		end
	end,
	canExecute = function()
		if CustomFlags['factoryBulding'] then return false end
		if ActiveMission['factoryBulding'] then return false end
		local melez = bc:getZoneByName('Melez')
		if melez.side ~= 2 or (melez.suspended and not melez._idleSuspended) then return false end
		if math.random(100) > 20 then return false end
		return true
	end
})

mc:trackMission({
	title = LTGet("SINAI_MISSION_HIGH_VALUE_FACTORY_TITLE"),
	description = LTGet("SINAI_MISSION_FACTORY_ISMAILIYAH_DESC"),
	messageStart = L10N:Get("SINAI_MISSION_HIGH_VALUE_FACTORY_START"),
	messageEnd = L10N:Get("SINAI_MISSION_HIGH_VALUE_FACTORY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
	if CustomFlags["factoryBulding"] then return false end
	if ActiveMission['factoryBulding'] then return true end
	  return false
	end,
})

evc:addEvent({
	id = 'factoryBulding2',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['factoryBulding2'][1] or SCENERY:FindByZoneName('factoryBulding2')
		if not tgt then
			trigger.action.outText('factoryBulding2 is missing',30)
			return
		end
		RegisterScoreTarget('factoryBulding2',tgt,500,L10N:Get("SINAI_TARGET_HIGH_VALUE_FACTORY"),true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("SINAI_TARGET_HIGH_VALUE_FACTORY"),p,2,false,false)
			MissionMarks['factoryBulding2'] = missionMarkId
		end
	end,
	canExecute = function()
		local asSalihiyah = bc:getZoneByName('As Salihiyah')
		if asSalihiyah.side ~= 2 or (asSalihiyah.suspended and not asSalihiyah._idleSuspended) then return false end
		if CustomFlags['factoryBulding2'] then return false end
		if ActiveMission['factoryBulding2'] then return false end
		if math.random(100) > 20 then return false end
		return true
	end
})
mc:trackMission({
	title = LTGet("SINAI_MISSION_HIGH_VALUE_FACTORY_TITLE"),
	description = LTGet("SINAI_MISSION_FACTORY_MANSURAH_DESC"),
	messageStart = L10N:Get("SINAI_MISSION_HIGH_VALUE_FACTORY_START"),
	messageEnd = L10N:Get("SINAI_MISSION_HIGH_VALUE_FACTORY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
	if CustomFlags["factoryBulding2"] then return false end
	if ActiveMission['factoryBulding2'] then return true end
	  return false
	end,
})

evc:addEvent({
	id = 'factoryBulding3',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['factoryBulding3'][1] or SCENERY:FindByZoneName('factoryBulding3')
		if not tgt then
			trigger.action.outText('factoryBulding3 is missing',30)
			return
		end
		RegisterScoreTarget('factoryBulding3',tgt,500,L10N:Get("SINAI_TARGET_HIGH_VALUE_FACTORY"),true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("SINAI_TARGET_HIGH_VALUE_FACTORY"),p,2,false,false)
			MissionMarks['factoryBulding3'] = missionMarkId
		end
	end,
	canExecute = function()
		local ramon = bc:getZoneByName('Ramon Airbase')
		if ramon.side ~= 2 or (ramon.suspended and not ramon._idleSuspended) then return false end
		if CustomFlags['factoryBulding3'] then return false end
		if ActiveMission['factoryBulding3'] then return false end
		if math.random(100) > 20 then return false end
		return true
	end
})

mc:trackMission({
	title = LTGet("SINAI_MISSION_HIGH_VALUE_FACTORY_TITLE"),
	description = LTGet("SINAI_MISSION_FACTORY_BALUZA_DESC"),
	messageStart = L10N:Get("SINAI_MISSION_HIGH_VALUE_FACTORY_START"),
	messageEnd = L10N:Get("SINAI_MISSION_HIGH_VALUE_FACTORY_STRIKE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
	if CustomFlags["factoryBulding3"] then return false end
	if ActiveMission['factoryBulding3'] then return true end
	  return false
	end,
})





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


buildingCache = buildingCache or {}
for _, z in ipairs(bc:getZones()) do
	local c = CustomZone:getByName(z.zone)
	if c then c:getZoneBuildings() end
end
-------------------------- END OF FLAGS --------------------------

airbaseStatics = {
	["FARP Alpha"] = {"Farpalphaammo", "Farpalphafuel", "Farpalphatent1", "Farpalphatent2", "Farpalphatent3", "Farpalphatent4", "Farpalphacommand", "Farpalphawind"},
    ["FARP Bravo"] = {"Farpkiloammo", "Farpkilofuel", "Farpkilotent1", "Farpkilotent2", "Farpkilotent3", "Farpkilotent4", "Farpkilocommand", "Farpkilowind"},
    ["FARP Charlie"] = {"Farplimaammo", "Farplimafuel", "Farplimatent1", "Farplimatent2", "Farplimatent3", "Farplimatent4", "Farplimacommand", "Farplimawind"},
	
}

env.info("Mission Setup : is completed!")



