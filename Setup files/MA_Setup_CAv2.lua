env.info("Mission Setup : is loading.")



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
	redships = {
		blue = {},
		red = {'Molniya', 'Molniya', 'Rezky', 'Grisha', 'Molniya', 'Grisha', 'SpeedBoats', 'SpeedBoats','SpeedBoats'}
	},
	airfield1 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red SAM AAA', 'Red SAM AAA 2', 'Red Armour Group 2', 'Red Armour Group 3', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8', 'Red SAM AAA 3', 'Red SAM AAA 4'}
	},
	Soganlug = {
		blue = {'blueInfantry', 'Blue Armor Modern', { n = 'Blue SAM NASAMS', p = true }},
		red = {'Red SAM AAA', 'Red SAM SHORAD SA-15'}
	},
	Mineralnye = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red SAM AAA', 'Red SAM AAA 2', 'Mineralnye HQ', 'Red Armour Group 2', 'Red Armour Group 3', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD Tor M2', 'Red SAM SHORAD Pantsir S1'}
	},
	Novorossiysk = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red SAM AAA', 'Red SAM AAA 2', 'Red Armour Group 2', 'Red Armour Group 3', 'Red SAM SHORAD SA-19','Communication Tower', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-15'}
	},
	airfield2 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red SAM AAA', 'Red SAM AAA 2', 'Red Armour Group 2', 'Red Armour Group 3', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD Pantsir S1', 'Red SAM SHORAD SA-8'}
	},
	Kobuleti = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red SAM AAA', 'Red SAM AAA 2', 'Red Armour Group 2', 'Red Armour Group 3','Kobuleti Fuel Tank 2', 'Red SAM SHORAD SA-15','Kobuleti Fuel Tank', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-15'}
	},
	airfield3 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Enemy Task forces', 'Red Armour Group', 'Red Armour Group 4', 'Red SAM AAA', 'Red SAM SHORAD Tor M2', 'Red SAM AAA 3','Red SAM AAA 4'}
	},
	Pashkovsky = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Enemy Task forces', 'Red Armour Group', 'Red Armour Group 4','Pashkovsky HQ', 'Red SAM AAA','Pashkovsky HQ 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
	},
	Sochi = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Red Armour Group', 'Red Armour Group 4','Sochi Communication Tower','Sochi Fuel Tank 3','Red SAM AAA','Red SAM SHORAD SA-19', 'Sochi Fuel Tank 2', 'Red SAM SHORAD SA-19','Sochi Fuel Tank', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD Pantsir S1'}
	},
	airfield3Maykop = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Enemy Task forces', 'Red Armour Group', 'Red Armour Group 4','Maykop fuel storage', 'Red SAM SHORAD SA-19','Maykop HQ bulding','Red SAM AAA 4', 'Red SAM AAA 3'}
	},
	
	airfield4 = {
		blue = {'blueInfantry','Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Enemy Task forces', 'Red SAM AAA', 'Red SAM AAA 2', 'Red Armour Group 2', 'Red Armour Group 3', 'Red SAM SHORAD Tor M2', 'Red SAM SHORAD Pantsir S1'}
	},
	Anapa = {
		blue = {'blueInfantry','Blue Armor Modern', 'Blue SAM AAA Gepard', { n = 'Blue SAM NASAMS', p = true }},
		red = {'Red SAM AAA 2', 'Red Armour Group 2', 'Red Armour Group 3', 'Anapa Command Center','Red SAM AAA', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD Tor M2', 'Red SAM SHORAD Pantsir S1'}
	},
	airfield4Kutaisi = {
		blue = {'blueInfantry','Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Red SAM AAA', 'Red SAM AAA 2', 'Red Armour Group 2', 'Red Armour Group 3', 'Kutaisi Fuel tank', 'Red SAM SHORAD SA-8', 'Kutaisi Fuel tank 2', 'Red SAM SA-6', 'Kutaisi Fuel tank 3', 'Kutaisi Fuel tank 4','Red SAM SHORAD Pantsir S1'}
	},
	
	samindiaFixed = {
		blue = {'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Red SAM SHORAD SA-15', 'Red SAM SA-2', 'Red SAM SA-3'}
	},
	sambravoFixed = {
		blue = {},
		red = {'Red SAM SHORAD SA-19', 'Red SAM AAA', 'Red SAM SA-2'}
	},
	samgolfFixed = {
		blue = {'Blue SAM HAWK'},
		red = {'Red SAM AAA','Red SAM SHORAD SA-15','Red SAM SA-2'}
	},
	
	samalphaFixed = {
		blue = {'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Red SAM SA-6', 'Red SAM SHORAD SA-19','Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
	},
	
	samcharlieFixed = {
		blue = {'Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Red SAM AAA','Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15', 'Red SAM SA-6', 'Red SAM SHORAD SA-8'}
	},
	samhotelFixed = {
		blue = {'Blue SAM HAWK'},
		red = {'Red SAM AAA', 'Red SAM AAA 2', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-19', 'Red SAM SA-6'}
	},
	samdeltaFixed = {
		blue = {'Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Red SAM AAA','Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-8','Red SAM SHORAD SA-15','Red SAM SA-10', 'Red SAM SHORAD SA-15'}
	},
	sam4kilofixed = {
		blue = {'Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Red SAM AAA','Red SAM SHORAD SA-15','Red SAM SA-10', 'Red SAM SHORAD SA-15', 'Red SAM AAA 2'}
	},
	
	samfoxtrotFixed = {
		blue = {'Blue SAM HAWK'},
		red = {'Red SAM AAA','Red SAM SHORAD SA-19','Red SAM SA-10'}
	},
	sam5 = {
		blue = {'Blue Armor Modern', 'Blue SAM HAWK'},
		red = {'Red SAM SHORAD SA-15','Red SAM AAA','Red SAM SHORAD SA-8', 'Red SAM AAA 2', 'Red SAM SA-11', 'Red SAM SHORAD SA-15'}
	},
	
	SamLimaFixedSA11 = {
		blue = {},
		red = {'Red SAM SHORAD SA-15', 'Red SAM SA-6', 'Red SAM SA-11'}
	},
	
	sam6 = {
		blue = {},
		red = {{ n = "Red SAM SA-5", p = true }, 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19'}
	},
	farp1 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces','Red Armour Group', 'Red Armour Group 4','Red SAM AAA','Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-8', 'Red SAM AAA 2'}
	},
	Alpha = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces','Alpha Troops Tent 2','Red Armour Group', 'Red Armour Group 4','Red SAM AAA','Alpha Troops Tent','Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-8'}
	},
	India = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces','Red Armour Group', 'Red Armour Group 4','India Troops Tent','Red SAM AAA','India Troops Tent 2','Red SAM AAA 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19'}
	},
	farp2 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red Armour Group', 'Red Armour Group 4', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-15'}
	},
	farp3 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Red Armour Group', 'Red Armour Group 4', 'Red Armour Group 2', 'Red Armour Group 3', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
	},
	Foxtrot = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Red Armour Group 2', 'Red Armour Group 3','Foxtrot Troops Tent 2','Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-8','Foxtrot Troops Tent', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-8'}
	},
	farp4 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Enemy Task forces', 'Red Armour Group 2', 'Red Armour Group 3', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8'}
	},
	mission1 = {
		blue = {'blueInfantry', 'Blue Armor Modern'},
		red = {'Enemy ground forces', 'Red Armour Group', 'Red Armour Group 4', 'Red SAM SHORAD Tor M2', 'Red SAM SHORAD Pantsir S1'}
	},
	MiningFacilityFixed = {
		blue = {},
		red = {'MiningFacility Cargo', 'MiningFacility Factory', 'MiningFacility HQ', 'Static Mi-24P-2','Static Mi-24P-1','Static Ka-50 III-2','Static Ka-50 III-1'}
	},
	TankFactory = {
		blue = {'blueInfantry', 'Blue Armor Modern'},
		red = {'Enemy Task forces', 'Red Armour Group 2', 'Red Armour Group 3','Tank Factory', 'Red SAM SHORAD SA-19','Tank Factory 2', 'Red SAM SHORAD SA-15'}
	},
	insurgentcamp = {
		blue = {'blueInfantry', 'Blue Armor Modern'},
		red = {'Enemy Task forces', 'Red Armour Group 2', 'Red Armour Group 3', 'InsurgentCamp', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
	},
	SecretTechFacility = {
		blue = {'blueInfantry', 'Blue Armor Modern'},
		red = {'Enemy Task forces', 'Red SAM AAA','SecretTechFacility Factory', 'Red Armour Group 2', 'Red Armour Group 3', 'Red SAM SHORAD SA-8','SecretTechFacility Factory 2', 'Red SAM SHORAD SA-15', 'SecretTechFacility HQ'}
	}, 
	samechoFixed = {
		blue = {'Blue SAM HAWK'},
		red = {'Red SAM AAA', 'Red SAM SHORAD SA-15', 'Red SAM SA-11','Red SAM SHORAD Pantsir S1'}
	},
	ammunitiondepounits = {
		blue = {},
		red = {'Ammunition Storage','Ammunition Storage 2', 'ManPad Fixed AmmonitionDepo','Ammunition Storage 3', 'Ammunition Storage 4'}
	},
	HiddenGroup = {
		blue = {},
		red = {'hiddenground-Fixed-1', 'hiddenground-Fixed-2', 'hiddenground-Fixed-3','hiddenground-Fixed-4','hiddenground-Fixed-5', 'hiddenground-Fixed-6','hiddenground-Fixed-7'}
	},
	Hidden1Group = {
		blue = {},
		red = {'Red EWR Fixed 1', 'Red EWR Fixed 3', 'Red EWR Fixed 2', 'Red EWR 4 Fixed','Red EWR 5 Fixed'}
	},
	Hidden2Group = {
		blue = {},
		red = {'hiddenground2-Fixed-1', 'hiddenground2-Fixed-2', 'hiddenground2-Fixed-3','hiddenground2-Fixed-4'}
	},
	Hidden3Group = {
		blue = {},
		red = {'hiddenground3-Fixed-1', 'hiddenground3-Fixed-2', 'hiddenground3-Fixed-3','hiddenground3-Fixed-4',
			'hiddenground3-Fixed-5', 'hiddenground3-Fixed-6', 'hiddenground3-Fixed-7','hiddenground3-Manpad-Fixed-9'}
	},
	Hidden8Group = {
		blue = {},
		red = {'hiddenground8-Fixed-1', 'hiddenground8-Fixed-2', 'hiddenground8-Fixed-3'}
	},
	Hidden4Group = {
		blue = {},
		red = {'hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2'}
	},
	Hidden5Group = {
		blue = {},
		red = {'hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2'}
	},
	Hidden6Group = {
		blue = {},
		red = {'hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template3','hiddenground-Map-Template1','hiddenground-Map-Template3','hiddenground-Map-Template1','hiddenground-Map-Template3'}
	},
	Hidden7Group = {
		blue = {},
		red = {'hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template3','hiddenground-Map-Template1','hiddenground-Map-Template3','hiddenground-Map-Template1','hiddenground-Map-Template3'}
	},
}

flavor = {
	redcarrier = L10N:Get("CA_FLAVOR_ENEMY_CARRIER_ZONE"),
	
	batumi = L10N:Format("SYRIA_FLAVOR_WPT", 43),
	kobuleti = L10N:Format("SYRIA_FLAVOR_WPT", 42),
	senaki = L10N:Format("SYRIA_FLAVOR_WPT", 41),
	kutaisi = L10N:Format("SYRIA_FLAVOR_WPT", 40),
	isunderi = L10N:Format("SYRIA_FLAVOR_WPT", 38),
	ambrolauri = L10N:Format("SYRIA_FLAVOR_WPT", 46),
	sachhere = L10N:Format("SYRIA_FLAVOR_WPT", 47),
	kvomo = L10N:Format("SYRIA_FLAVOR_WPT", 50),
	kilo = L10N:Format("SYRIA_FLAVOR_WPT", 57),
	juliett = L10N:Format("SYRIA_FLAVOR_WPT", 56),
	guso = L10N:Format("SYRIA_FLAVOR_WPT", 52),
	chiora = L10N:Format("SYRIA_FLAVOR_WPT", 51),
	chukuli = L10N:Format("SYRIA_FLAVOR_WPT", 37),
	revari = L10N:Format("SYRIA_FLAVOR_WPT", 27),
	india = L10N:Format("SYRIA_FLAVOR_WPT", 26),
	sukhumi = L10N:Format("SYRIA_FLAVOR_WPT", 24),
	gudauta = L10N:Format("SYRIA_FLAVOR_WPT", 21),
	sochi = L10N:Format("SYRIA_FLAVOR_WPT", 19),
	delta = L10N:Format("SYRIA_FLAVOR_WPT", 18),
	charlie = L10N:Format("SYRIA_FLAVOR_WPT", 17),
	bravo = L10N:Format("SYRIA_FLAVOR_WPT", 16),
	gelendzhik = L10N:Format("SYRIA_FLAVOR_WPT", 6),
	novorossiysk = L10N:Format("SYRIA_FLAVOR_WPT", 5),
	holmskiy = L10N:Format("SYRIA_FLAVOR_WPT", 7),
	krymsk = L10N:Format("SYRIA_FLAVOR_WPT", 4),
	anapa = L10N:Format("SYRIA_FLAVOR_WPT", 1),
	anastasia = L10N:Format("SYRIA_FLAVOR_WPT", 2),
	alpha = L10N:Format("SYRIA_FLAVOR_WPT", 3),
	krasnodarc = L10N:Format("SYRIA_FLAVOR_WPT", 9),
	krasnodarp = L10N:Format("SYRIA_FLAVOR_WPT", 10),
	echo = L10N:Format("SYRIA_FLAVOR_WPT", 11),
	hady = L10N:Format("SYRIA_FLAVOR_WPT", 15),
	mezmay = L10N:Format("SYRIA_FLAVOR_WPT", 14),
	maykop = L10N:Format("SYRIA_FLAVOR_WPT", 12),
	foxtrot = L10N:Format("SYRIA_FLAVOR_WPT", 13),
	golf = L10N:Format("SYRIA_FLAVOR_WPT", 23),
	riverside = L10N:Format("SYRIA_FLAVOR_WPT", 22),
	hurzuk = L10N:Format("SYRIA_FLAVOR_WPT", 28),
	luna = L10N:Format("SYRIA_FLAVOR_WPT", 29),
	hotel = L10N:Format("SYRIA_FLAVOR_WPT", 30),
	mineralnye = L10N:Format("SYRIA_FLAVOR_WPT", 31),
	novopavlo = L10N:Format("SYRIA_FLAVOR_WPT", 32),
	mozdok = L10N:Format("SYRIA_FLAVOR_WPT", 33),
	terek = L10N:Format("SYRIA_FLAVOR_WPT", 34),
	nalchik = L10N:Format("SYRIA_FLAVOR_WPT", 35),
	tyra = L10N:Format("SYRIA_FLAVOR_WPT", 36),
	zhemtala = L10N:Format("SYRIA_FLAVOR_WPT", 53),
	digora = L10N:Format("SYRIA_FLAVOR_WPT", 54),
	beslan = L10N:Format("SYRIA_FLAVOR_WPT", 55),
	tyrini = L10N:Format("SYRIA_FLAVOR_WPT", 45),
	khashuri = L10N:Format("SYRIA_FLAVOR_WPT", 48),
	karaleti = L10N:Format("SYRIA_FLAVOR_WPT", 49),
	lima = L10N:Format("SYRIA_FLAVOR_WPT", 58),
	soganlug= L10N:Format("SYRIA_FLAVOR_WPT", 60),
	tbilisi = L10N:Format("SYRIA_FLAVOR_WPT", 59),
	vaziani = L10N:Format("SYRIA_FLAVOR_WPT", 61),
	
	miningfacility = L10N:Format("SYRIA_FLAVOR_WPT", 44),
	insurgentcamp = L10N:Format("SYRIA_FLAVOR_WPT", 39),
	secrettechfacility = L10N:Format("SYRIA_FLAVOR_WPT", 25),
	ammonitiondepo = L10N:Format("SYRIA_FLAVOR_WPT", 20),
	tankfactory = L10N:Format("SYRIA_FLAVOR_WPT", 8),
	
	samalpha = L10N:Format("SYRIA_FLAVOR_WPT", ""),
	sambravo = L10N:Format("SYRIA_FLAVOR_WPT", ""),
	samcharlie = L10N:Format("SYRIA_FLAVOR_WPT", ""),
	samdelta = L10N:Format("SYRIA_FLAVOR_WPT", ""),
	samecho = L10N:Format("SYRIA_FLAVOR_WPT", ""),
	samfoxtrot = L10N:Format("SYRIA_FLAVOR_WPT", ""),
	samgolf = L10N:Format("SYRIA_FLAVOR_WPT", ""),
	samhotel = L10N:Format("SYRIA_FLAVOR_WPT", ""),
	samindia = L10N:Format("SYRIA_FLAVOR_WPT", ""),
	samjuliett = L10N:Format("SYRIA_FLAVOR_WPT", ""),
	samkilo = L10N:Format("SYRIA_FLAVOR_WPT", ""),
	samlima = L10N:Format("SYRIA_FLAVOR_WPT", ""),
	sammike = L10N:Format("SYRIA_FLAVOR_WPT", "")
}
WaypointList = {
    Anapa = ' (1)',
    Anastasia = ' (2)',
    Alpha = ' (3)',
    Krymsk = ' (4)',
    Novorossiysk = ' (5)',
    Gelendzhik = ' (6)',
    Holmskiy = ' (7)',
    TankFactory = ' (8)',
    ["Krasnodar-Center"] = ' (9)',
    ["Krasnodar-Pashkovsky"] = ' (10)',
    Echo = ' (11)',
    Maykop = ' (12)',
    Foxtrot = ' (13)',
    Mezmay = ' (14)',
    Hady = ' (15)',
    Bravo = ' (16)',
    Charlie = ' (17)',
    Delta = ' (18)',
    Sochi = ' (19)',
    AmmonitionDepo = ' (20)',
    Gudauta = ' (21)',
    RiverSide = ' (22)',
    Golf = ' (23)',
    Sukhumi = ' (24)',
    SecretTechFacility = ' (25)',
    India = ' (26)',
    Revari = ' (27)',
    Hurzuk = ' (28)',
    Luna = ' (29)',
    Hotel = ' (30)',
    Mineralnye = ' (31)',
    Novopavlo = ' (32)',
    Mozdok = ' (33)',
    Terek = ' (34)',
    Nalchik = ' (35)',
    Tyra = ' (36)',
    Chukuli = ' (37)',
    Isunderi = ' (38)',
    InsurgentCamp = ' (39)',
    Kutaisi = ' (40)',
    Senaki = ' (41)',
    Kobuleti = ' (42)',
    Batumi = ' (43)',
    MiningFacility = ' (44)',
    Tyrini = ' (45)',
    Ambrolauri = ' (46)',
    Sachhere = ' (47)',
    Khashuri = ' (48)',
    Karaleti = ' (49)',
    Kvomo = ' (50)',
    Chiora = ' (51)',
    Guso = ' (52)',
    ZHemtala = ' (53)',
    Digora = ' (54)',
    Beslan = ' (55)',
    Juliett = ' (56)',
    Kilo = ' (57)',
    Lima = ' (58)',
    Tbilisi = ' (59)',
    Soganlug = ' (60)',
    Vaziani = ' (61)'
}

GlobalSettings.pvpEnabled = (PvP == true)
if GlobalSettings.pvpEnabled == true and PvPSeparateAircraftLists == true then
	if Era == "Modern" then
	allowedPlanesModern = allowedPlanesModern or {
		"A-10A","A-10C","A-10C_2","AV8BNA","F-14B","F-15C","F-15ESE","F-16C_50","FA-18C_hornet","M-2000C","AH-64D_BLK_II","CH-47Fbl1","C-130J-30","UH-1H","OH58D","AH-1W","B-1B","E-3A","F-15E","F-4E-45MC","KC-135","KC135MPRS","S-3B Tanker","SA342M"
	}
	allowedPlanesRedModern = allowedPlanesRedModern or {
		"MiG-29A","MiG-29S","MiG-29 Fulcrum","Su-27","Su-33","Su-25","Su-25T","MiG-21Bis","Mi-24P","Mi-8MT","Ka-50","Ka-50_3","L-39C","A-50","An-26B","An-30M","IL-76MD","JF-17","KC-135","KC135MPRS","Mi-28N","MiG-23MLD","MiG-25PD","MiG-27K","MiG-31","Mirage-F1BQ","Mirage-F1CE","Mirage-F1EE","Su-24M","Su-34","Tu-22M3","Tu-95MS"
	}
	elseif Era == "Coldwar" then
		if allowedPlanesBlueColdwarPvP ~= nil then allowedPlanes = allowedPlanesBlueColdwarPvP end
		if allowedPlanesRedColdwarPvP ~= nil then allowedPlanesRed = allowedPlanesRedColdwarPvP end
	elseif Era == "Vietnam" then
		if allowedPlanesBlueVietnamPvP ~= nil then allowedPlanesVietnam = allowedPlanesBlueVietnamPvP end
		if allowedPlanesRedVietnamPvP ~= nil then allowedPlanesRedVietnam = allowedPlanesRedVietnamPvP end
	end
elseif GlobalSettings.pvpEnabled == true then
	if Era == "Coldwar" then
		if allowedPlanesSharedColdwarPvP ~= nil then allowedPlanes = allowedPlanesSharedColdwarPvP end
		allowedPlanesRed = allowedPlanes
	elseif Era == "Vietnam" then
		if allowedPlanesSharedVietnamPvP ~= nil then allowedPlanesVietnam = allowedPlanesSharedVietnamPvP end
		allowedPlanesRedVietnam = allowedPlanesVietnam
	end
end


if Era == 'Vietnam' then
	FootholdSaveBaseName = 'FootHold_CA_v0.3_Vietnam'
elseif Era == 'Coldwar' then
	FootholdSaveBaseName = 'FootHold_CA_v0.3_Coldwar'
else
	FootholdSaveBaseName = 'FootHold_CA_v0.3'
end

if GlobalSettings.pvpEnabled then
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
	['Red Armour Group 4']   						= 'Red Armor Group8',
	['Red Armour Group 2']   						= 'Red Armor Group9',
	['Red Armour Group 3']  						= 'Red Armor Group6',
	['Red Armour Group']  							= 'Red Armor Group7',
	['Neustrashimy']  								= 'Molniya',
	['Blue Armor Modern']  									= 'Blue Armor Coldwar',
	['bluePD1']  									= 'blueHAWK-Coldwar',
	['bluePD']  									= 'bluePD_CW',
	['bluePD 2']  									= 'blueHAWK-Coldwar',
	['blueHAWK']  									= 'blueHAWK-Coldwar',
	['Red Arty 4']  								= 'Red Arty 3',
	['Red Arty 2']  								= 'Red Arty 3',
	['Red Arty']  									= 'Red Arty 3',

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

if ColdWarTechEra then
	deepSwap(RandomRedPool, cwSwap)
	deepSwap(RandomBluePool, cwSwap)
end
if Era == 'Vietnam' then
	deepSwap(RandomRedPool, vnSwap)
	deepSwap(RandomBluePool, vnSwap)
end

ZoneSizeExclusions = {
	small = { "sa-10", "sa-11","sa-2","pantsir","tor m2" },
	medium = { "sa-10", "sa-11","pantsir"},
	redarmycamp = { "sa-10", "sa-11","sa-2","pantsir","tor m2", "sa-15" ,"red sam aaa 3","red sam aaa 4"},
	redarmycamp2 = { "sa-10", "sa-11","sa-2","pantsir","tor m2", "sa-15" ,"red sam aaa 3","red sam aaa 4"},
	redarmycamp3 = { "sa-10", "sa-2","pantsir","tor m2"},

}

RandomUpgradeTemplates = {
	small = { sam = 0, shorad = {0,2}, aaa = {0,2}, ground = {0,3}, armor = {0,2}, arty = {0,2}, total = {4,6}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 20, ["Red SAM SHORAD Tor M2"] = 20 } },
	smallwithShorad = { sam = 0, shorad = 2, aaa = 2, ground = {0,1}, armor = 1, arty = 0, total = {4,7}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 30, ["Red SAM SHORAD Tor M2"] = 30 } },
	smallmedium = { sam = 0, shorad = {0,3}, aaa = {0,2}, ground = {0,3}, armor = {0,3}, arty = {0,2}, total = {4,7}, flakChance = 12, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 30, ["Red SAM SHORAD Tor M2"] = 30 } },
	medium = { sam = {0,1}, shorad = {0,3}, aaa = {0,3}, ground = {0,3}, armor = {0,3}, arty = {0,3}, total = {4,9}, flakChance = 20, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 40, ["Red SAM SHORAD Tor M2"] = 40 } },
	mediumbig = { sam = {0,1}, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 30, flakSecondChance = 5, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 50, ["Red SAM SHORAD Tor M2"] = 50 } },
	big = { sam = {0,1}, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 50, flakSecondChance = 20, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
	bignosam = { sam = 0, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 50, flakSecondChance = 20, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
	extrabig = { sam = {1,2}, shorad = {0,5}, aaa = {0,4}, ground = {0,4}, armor = {0,4}, arty = {0,4}, total = {7,12}, flakChance = 60, flakSecondChance = 30, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 100, ["Red SAM SHORAD Tor M2"] = 100 } },
	sam = { sam = 1, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {3,5}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
	sam2 = { sam = 1, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = {0,1}, arty = 0, total = {3,6}, flakChance = 10, flakSecondChance = 0, flakMax = 1 },
	samspecial = { sam = 2, shorad = {1,3}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {6,7}, flakChance = 25, flakSecondChance = 8, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 0, ["Red SAM SHORAD Tor M2"] = 0 } },
	redarmycamp = { sam = 0, shorad = 0, aaa = 0, ground = {3,5}, armor = 0, arty = {0,5}, total = {6,8} },
	redarmycamp2 = { sam = 0, shorad = 0, aaa = {1,2}, ground = {3,5}, armor = 0, arty = {0,4}, total = {6,8}, flakChance = 0, flakSecondChance = 0, flakMax = 0 },
	redarmycamp3 = { sam = {0,2}, shorad = {0,3}, aaa = {1,3}, ground = 0, armor = 0, arty = 0, total = {6,8}, flakChance = 0, flakSecondChance = 0, flakMax = 0 },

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

if GlobalSettings.pvpEnabled == true then
	local pvpBig = UTILS.DeepCopy(RandomUpgradeTemplatesBlue.big)
	local pvpBigNoSam = UTILS.DeepCopy(RandomUpgradeTemplatesBlue.bignosam)
	local pvpSam = UTILS.DeepCopy(RandomUpgradeTemplatesBlue.sam)
	pvpBig.total, pvpBigNoSam.total, pvpSam.total = {3,3}, {3,3}, {3,3}
	PvPBaseGarrisonProfiles = {
		small = RandomUpgradeTemplatesBlue.small,
		smallwithShorad = RandomUpgradeTemplatesBlue.small,
		smallmedium = RandomUpgradeTemplatesBlue.small,
		medium = RandomUpgradeTemplatesBlue.medium,
		mediumbig = RandomUpgradeTemplatesBlue.medium,
		big = pvpBig,
		extrabig = pvpBig,
		bignosam = pvpBigNoSam,
		sam = pvpSam,
		sam2 = pvpSam,
		samspecial = pvpSam,
	}
end

RandomGroundGroups = true
RandomBlueGroups = true
AllowScriptedSupplies = AllowScriptedSupplies ~= false


bc = BattleCommander:new(filepath, 10, 60)

-- BEGIN MEASURED SUBZONE ROADS
bc.subZoneRoads = {
    ["Alpha"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 1 },
        [2] = { [1] = 1, [3] = 1, [7] = 1 },
        [3] = { [1] = 1, [2] = 1, [4] = 1, [5] = 1 },
        [4] = { [1] = 1, [3] = 1, [7] = 1 },
        [5] = { [1] = 1, [3] = 1, [7] = 1 },
        [6] = { [1] = 1 },
        [7] = { [2] = 1, [4] = 1, [5] = 1 },
    },
    ["Ambrolauri"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [9] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [9] = 1 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [6] = 3, [7] = 3, [9] = 1 },
        [6] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [9] = 3 },
        [7] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [9] = 3 },
        [9] = { [2] = 3, [3] = 3, [4] = 1, [5] = 1, [6] = 3, [7] = 3 },
    },
    ["AmmonitionDepo"] = false,
    ["Anapa"] = {
        [1] = { [2] = 1, [3] = 3, [7] = 3, [8] = 1, [9] = 3, [12] = 3 },
        [2] = { [1] = 1, [3] = 1, [5] = 3, [7] = 1, [9] = 1, [11] = 3, [12] = 3 },
        [3] = { [1] = 3, [2] = 1, [5] = 3, [7] = 3, [8] = 1, [9] = 3, [11] = 3, [12] = 3 },
        [4] = { [13] = 3 },
        [5] = { [2] = 3, [3] = 3, [7] = 1, [8] = 1, [9] = 1 },
        [6] = { [10] = 1 },
        [7] = { [1] = 3, [2] = 1, [3] = 3, [5] = 1, [8] = 1, [9] = 1, [11] = 3, [12] = 1 },
        [8] = { [1] = 1, [3] = 1, [5] = 1, [7] = 1, [9] = 1, [11] = 3, [12] = 3 },
        [9] = { [1] = 3, [2] = 1, [3] = 3, [5] = 1, [7] = 1, [8] = 1, [10] = 1, [11] = 3, [12] = 1 },
        [10] = { [6] = 1, [9] = 1 },
        [11] = { [2] = 3, [3] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [12] = { [1] = 3, [2] = 3, [3] = 3, [7] = 1, [8] = 3, [9] = 1 },
        [13] = { [4] = 3 },
    },
    ["Anastasia"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 1, [5] = 3, [6] = 3, [8] = 1, [9] = 1 },
        [2] = { [1] = 1, [4] = 1, [5] = 3, [6] = 3, [7] = 1, [9] = 3 },
        [3] = { [1] = 1, [4] = 1, [5] = 3, [6] = 3, [7] = 1, [8] = 1, [9] = 1 },
        [4] = { [1] = 1, [2] = 1, [3] = 1, [5] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 1 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [7] = 3, [8] = 3, [9] = 3 },
        [7] = { [2] = 1, [3] = 1, [4] = 1, [5] = 3, [6] = 3, [8] = 1, [9] = 3 },
        [8] = { [1] = 1, [2] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [9] = 3 },
        [9] = { [1] = 1, [2] = 3, [3] = 1, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
    },
    ["Batumi"] = {
        [1] = { [2] = 3, [4] = 3, [6] = 1, [7] = 3, [8] = 3 },
        [2] = { [1] = 3, [4] = 3, [5] = 1, [6] = 1, [7] = 3, [8] = 3 },
        [3] = { [4] = 1, [7] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 1 },
        [5] = { [2] = 1, [4] = 3, [6] = 1, [7] = 3, [8] = 3 },
        [6] = { [1] = 1, [2] = 1, [3] = 1, [4] = 3, [5] = 1, [7] = 3, [8] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3 },
        [8] = { [1] = 3, [2] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 3 },
    },
    ["Beslan"] = {
        [3] = { [4] = 3, [5] = 3, [7] = 1, [8] = 1, [9] = 3 },
        [4] = { [3] = 3, [5] = 1, [7] = 3, [8] = 3, [9] = 1 },
        [5] = { [3] = 3, [4] = 1 },
        [7] = { [4] = 3 },
        [8] = { [3] = 1, [4] = 3 },
        [9] = { [3] = 3, [4] = 1, [7] = 1, [8] = 1 },
    },
    ["Bravo"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 1, [8] = 1, [11] = 1 },
        [2] = { [1] = 1, [4] = 1, [5] = 1, [7] = 1, [8] = 1, [9] = 1 },
        [3] = { [1] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 1 },
        [4] = { [1] = 1, [2] = 1, [10] = 1 },
        [5] = { [1] = 1, [2] = 1, [7] = 1, [8] = 1, [10] = 1 },
        [6] = { [1] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 1 },
        [7] = { [2] = 1, [3] = 1, [5] = 1, [6] = 1, [10] = 3, [11] = 1 },
        [8] = { [1] = 1, [2] = 1, [3] = 1, [5] = 1, [6] = 1, [10] = 1 },
        [9] = { [2] = 1, [3] = 1, [6] = 1, [10] = 1 },
        [10] = { [3] = 1, [4] = 1, [5] = 1, [6] = 1, [7] = 3, [8] = 1, [9] = 1, [11] = 1 },
        [11] = { [1] = 1, [7] = 1, [10] = 1 },
    },
    ["Charlie"] = {
        [1] = { [4] = 3, [6] = 1, [7] = 1 },
        [2] = { [3] = 3, [4] = 1, [8] = 3 },
        [3] = { [2] = 3, [4] = 3, [6] = 1, [7] = 1 },
        [4] = { [1] = 3, [2] = 1, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3 },
        [5] = { [4] = 3, [6] = 1, [7] = 1 },
        [6] = { [1] = 1, [3] = 1, [4] = 3, [5] = 1, [8] = 1, [9] = 1 },
        [7] = { [1] = 1, [3] = 1, [4] = 3, [5] = 1, [8] = 1, [9] = 1 },
        [8] = { [2] = 3, [4] = 1, [6] = 1, [7] = 1, [9] = 3 },
        [9] = { [4] = 3, [6] = 1, [7] = 1, [8] = 3 },
    },
    ["Chiora"] = false,
    ["Chukuli"] = false,
    ["Delta"] = {
        [2] = { [7] = 3 },
        [3] = { [7] = 3 },
        [7] = { [2] = 3, [3] = 3 },
    },
    ["Digora"] = {
        [1] = { [2] = 1, [4] = 1, [6] = 1, [7] = 3, [8] = 1 },
        [2] = { [1] = 1, [3] = 1, [5] = 1, [6] = 1, [7] = 3, [10] = 1 },
        [3] = { [2] = 1, [4] = 1, [7] = 3, [8] = 1 },
        [4] = { [1] = 1, [3] = 1, [5] = 1, [6] = 3, [7] = 3, [9] = 1, [10] = 1 },
        [5] = { [4] = 1, [6] = 1, [7] = 3, [8] = 1 },
        [6] = { [1] = 1, [2] = 1, [3] = 1, [4] = 3, [5] = 1, [7] = 3, [8] = 1, [9] = 1, [10] = 1 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [8] = { [1] = 1, [3] = 1, [5] = 1, [6] = 1, [7] = 3, [9] = 1, [10] = 1 },
        [9] = { [4] = 1, [6] = 1, [7] = 3, [8] = 1 },
        [10] = { [1] = 1, [2] = 1, [4] = 1, [5] = 1, [6] = 1, [7] = 3, [8] = 1 },
    },
    ["Echo"] = false,
    ["Foxtrot"] = {
        [1] = { [3] = 3, [5] = 3, [8] = 3, [9] = 3 },
        [2] = { [3] = 3, [5] = 3, [7] = 3, [9] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [6] = 3, [7] = 3, [10] = 3 },
        [4] = { [3] = 3, [8] = 3 },
        [5] = { [1] = 3, [2] = 3, [8] = 3, [10] = 3 },
        [6] = { [3] = 3, [8] = 3 },
        [7] = { [2] = 3, [3] = 3, [8] = 3 },
        [8] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3 },
        [9] = { [1] = 3, [2] = 3, [8] = 3, [10] = 3 },
        [10] = { [3] = 3, [5] = 3, [9] = 3 },
    },
    ["Gelendzhik"] = {
        [1] = { [5] = 1, [6] = 3, [8] = 1 },
        [2] = { [3] = 1, [8] = 1 },
        [3] = { [2] = 1, [4] = 1, [6] = 1, [7] = 3 },
        [4] = { [3] = 1, [5] = 1, [7] = 1, [8] = 1 },
        [5] = { [1] = 1, [4] = 1, [6] = 1, [7] = 1 },
        [6] = { [1] = 3, [3] = 1, [5] = 1, [8] = 1 },
        [7] = { [3] = 3, [4] = 1, [5] = 1, [8] = 3 },
        [8] = { [1] = 1, [2] = 1, [4] = 1, [6] = 1, [7] = 3 },
    },
    ["Golf"] = {
        [1] = { [4] = 1, [5] = 1 },
        [2] = { [4] = 1 },
        [4] = { [1] = 1, [2] = 1 },
        [5] = { [1] = 1 },
    },
    ["Gudauta"] = {
        [1] = { [2] = 3, [3] = 3, [5] = 3, [6] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 1, [5] = 3, [6] = 3 },
        [4] = { [2] = 3, [3] = 1, [5] = 3, [6] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3 },
    },
    ["Guso"] = {
        [1] = { [3] = 1, [5] = 1, [6] = 1, [7] = 3, [8] = 1, [10] = 1, [11] = 1 },
        [2] = { [4] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 1 },
        [3] = { [4] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 1 },
        [4] = { [2] = 1, [3] = 1, [5] = 1, [6] = 3, [7] = 3, [9] = 1, [10] = 1, [11] = 1 },
        [5] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [6] = 1, [7] = 3, [8] = 1, [9] = 1, [10] = 1, [11] = 1 },
        [6] = { [1] = 1, [2] = 1, [3] = 1, [4] = 3, [5] = 1, [7] = 1, [8] = 3, [9] = 1, [10] = 1, [11] = 1 },
        [7] = { [1] = 3, [2] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 1, [8] = 3, [9] = 3, [10] = 1, [11] = 1 },
        [8] = { [1] = 1, [2] = 1, [3] = 1, [5] = 1, [6] = 3, [7] = 3, [9] = 1, [10] = 1, [11] = 1 },
        [9] = { [4] = 1, [5] = 1, [6] = 1, [7] = 3, [8] = 1, [10] = 1, [11] = 1 },
        [10] = { [4] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 1 },
        [11] = { [4] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 1 },
    },
    ["Hady"] = {
        [1] = { [2] = 3, [3] = 3, [5] = 1, [6] = 1, [7] = 3 },
        [2] = { [1] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [3] = { [1] = 3, [2] = 3, [5] = 1, [6] = 1, [7] = 1, [8] = 3 },
        [5] = { [1] = 1, [2] = 3, [3] = 1, [7] = 1, [8] = 1 },
        [6] = { [1] = 1, [2] = 3, [3] = 1, [7] = 1, [8] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 1, [5] = 1, [6] = 1, [8] = 3 },
        [8] = { [2] = 3, [3] = 3, [5] = 1, [6] = 3, [7] = 3 },
    },
    ["Holmskiy"] = {
        [1] = { [2] = 1, [5] = 3 },
        [2] = { [1] = 1, [5] = 3, [9] = 1 },
        [3] = { [6] = 1, [7] = 1, [8] = 1 },
        [4] = { [6] = 1, [7] = 1, [8] = 1 },
        [5] = { [1] = 3, [2] = 3, [8] = 1, [9] = 1 },
        [6] = { [3] = 1, [4] = 1, [8] = 1 },
        [7] = { [3] = 1, [4] = 1, [8] = 1 },
        [8] = { [3] = 1, [4] = 1, [5] = 1, [6] = 1 },
        [9] = { [2] = 1, [5] = 1 },
    },
    ["Hotel"] = {
        [1] = { [4] = 1, [5] = 1 },
        [2] = { [3] = 1, [4] = 1, [5] = 3 },
        [3] = { [2] = 1 },
        [4] = { [1] = 1, [2] = 1 },
        [5] = { [1] = 1, [2] = 3, [3] = 1 },
    },
    ["Hurzuk"] = false,
    ["India"] = {
        [1] = { [3] = 1, [4] = 1, [5] = 1, [8] = 1, [9] = 1, [10] = 1 },
        [2] = { [4] = 1, [5] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 1 },
        [3] = { [1] = 1, [4] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 1 },
        [4] = { [1] = 1, [2] = 1, [3] = 1, [5] = 1, [6] = 1, [7] = 1 },
        [5] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [6] = 1, [9] = 3, [10] = 1 },
        [6] = { [3] = 1, [4] = 1, [5] = 1, [8] = 1, [9] = 1, [10] = 3 },
        [7] = { [2] = 1, [3] = 1, [4] = 1, [8] = 1, [9] = 1, [10] = 3 },
        [8] = { [1] = 1, [2] = 1, [3] = 1, [6] = 1, [7] = 1, [10] = 1 },
        [9] = { [1] = 1, [2] = 1, [5] = 3, [6] = 1, [7] = 1 },
        [10] = { [1] = 1, [2] = 1, [5] = 1, [6] = 3, [7] = 3, [8] = 1 },
    },
    ["InsurgentCamp"] = false,
    ["Isunderi"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 3, [6] = 1, [7] = 3, [8] = 1 },
        [2] = { [1] = 1, [3] = 1, [4] = 3, [5] = 1, [6] = 1, [7] = 1, [8] = 3, [9] = 1 },
        [3] = { [1] = 1, [2] = 1, [4] = 3, [5] = 1, [6] = 1, [7] = 1, [8] = 3, [9] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [5] = { [3] = 1, [4] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 1 },
        [6] = { [1] = 1, [2] = 1, [3] = 1, [4] = 3, [5] = 1, [7] = 3, [8] = 3, [9] = 1 },
        [7] = { [1] = 3, [2] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3 },
        [8] = { [1] = 1, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 1 },
        [9] = { [2] = 1, [3] = 3, [4] = 3, [5] = 1, [6] = 1, [7] = 3, [8] = 1 },
    },
    ["Juliett"] = {
        [3] = { [6] = 3 },
        [4] = { [5] = 3, [6] = 3 },
        [5] = { [4] = 3 },
        [6] = { [3] = 3, [4] = 3 },
    },
    ["Karaleti"] = {
        [1] = { [2] = 3, [3] = 3, [5] = 1, [6] = 1, [7] = 3, [8] = 1, [9] = 3 },
        [2] = { [1] = 3, [3] = 1, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [3] = { [1] = 3, [2] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1 },
        [4] = { [2] = 1, [3] = 3, [5] = 1, [7] = 3, [9] = 1 },
        [5] = { [2] = 3, [3] = 3, [4] = 1, [6] = 1, [9] = 3 },
        [6] = { [1] = 1, [2] = 3, [3] = 3, [5] = 1, [7] = 3, [9] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [6] = 3, [8] = 3, [9] = 3 },
        [8] = { [2] = 3, [3] = 3, [7] = 3, [9] = 3 },
        [9] = { [1] = 3, [3] = 1, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
    },
    ["Khashuri"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [2] = { [1] = 3, [3] = 1, [4] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 3, [11] = 3 },
        [3] = { [1] = 3, [2] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 3, [11] = 1 },
        [4] = { [1] = 3, [2] = 1, [7] = 1, [8] = 1, [10] = 1, [11] = 1 },
        [5] = { [1] = 3, [2] = 1, [3] = 1, [8] = 1, [9] = 1, [10] = 1, [11] = 3 },
        [6] = { [1] = 3, [2] = 1, [10] = 1, [11] = 1 },
        [7] = { [1] = 3, [2] = 1, [3] = 1, [4] = 1, [6] = 1, [9] = 1, [10] = 3, [11] = 3 },
        [8] = { [1] = 3, [2] = 1, [3] = 3, [4] = 1, [5] = 1, [6] = 1, [9] = 3, [10] = 3, [11] = 3 },
        [9] = { [1] = 3, [2] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 3, [11] = 1 },
        [10] = { [1] = 3, [2] = 3, [4] = 1, [5] = 1, [6] = 1, [7] = 3, [8] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 1, [4] = 1, [5] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 1 },
    },
    ["Kilo"] = {
        [4] = { [5] = 1, [6] = 1 },
        [5] = { [4] = 1 },
        [6] = { [4] = 1 },
    },
    ["Kobuleti"] = {
        [1] = { [2] = 3, [4] = 3, [5] = 3, [6] = 1, [8] = 1, [12] = 1 },
        [2] = { [1] = 3, [3] = 1, [4] = 1, [6] = 3, [12] = 3 },
        [3] = { [2] = 1, [5] = 1, [7] = 3, [11] = 3 },
        [4] = { [1] = 3, [2] = 1, [6] = 3, [8] = 1, [12] = 3 },
        [5] = { [1] = 3, [3] = 1, [6] = 3, [12] = 3 },
        [6] = { [1] = 1, [2] = 3, [4] = 3, [5] = 3, [12] = 1 },
        [7] = { [3] = 3 },
        [8] = { [1] = 1, [4] = 1, [12] = 1 },
        [10] = { [11] = 1 },
        [11] = { [3] = 3, [10] = 1 },
        [12] = { [1] = 1, [2] = 3, [4] = 3, [5] = 3, [6] = 1 },
    },
    ["Krasnodar-Center"] = {
        [1] = { [3] = 1, [4] = 1 },
        [2] = { [4] = 1 },
        [3] = { [1] = 1 },
        [4] = { [1] = 1, [2] = 1 },
        [5] = { [6] = 3, [7] = 3, [8] = 3 },
        [6] = { [5] = 3, [7] = 3, [8] = 3 },
        [7] = { [5] = 3, [6] = 3, [8] = 3 },
        [8] = { [5] = 3, [6] = 3, [7] = 3 },
    },
    ["Krasnodar-Pashkovsky"] = {
        [1] = { [8] = 3 },
        [2] = { [1] = 1, [6] = 3, [7] = 3, [8] = 1 },
        [3] = { [4] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [4] = { [3] = 3, [5] = 3, [9] = 3, [10] = 1, [11] = 1 },
        [5] = { [4] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [6] = { [2] = 3, [5] = 3, [7] = 1, [8] = 3 },
        [7] = { [1] = 1, [2] = 3, [5] = 1, [6] = 1, [8] = 3 },
        [8] = { [1] = 3, [2] = 1, [5] = 3, [6] = 3, [7] = 3 },
        [9] = { [3] = 3, [4] = 3, [5] = 3, [10] = 3, [11] = 3 },
        [10] = { [3] = 3, [4] = 1, [5] = 3, [9] = 3, [11] = 3 },
        [11] = { [3] = 3, [4] = 1, [5] = 3, [9] = 3, [10] = 3 },
    },
    ["Krymsk"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 1, [6] = 1, [7] = 3, [10] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [7] = 3, [10] = 3, [11] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 1, [7] = 3, [10] = 1, [11] = 1 },
        [4] = { [1] = 1, [2] = 3, [3] = 1, [6] = 1, [7] = 3, [10] = 1, [11] = 1 },
        [5] = { [7] = 1, [8] = 1, [9] = 3 },
        [6] = { [1] = 1, [4] = 1, [11] = 1 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [8] = 3, [10] = 3, [11] = 3 },
        [8] = { [5] = 1, [7] = 3, [9] = 3 },
        [9] = { [5] = 3, [8] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 1, [4] = 1, [7] = 3, [11] = 3 },
        [11] = { [2] = 3, [3] = 1, [4] = 1, [6] = 1, [7] = 3, [10] = 3 },
    },
    ["Kutaisi"] = {
        [1] = { [9] = 1, [10] = 3, [14] = 1 },
        [4] = { [5] = 3, [12] = 1, [15] = 3 },
        [5] = { [4] = 3, [12] = 3, [15] = 3 },
        [8] = { [12] = 3 },
        [9] = { [1] = 1, [10] = 3, [14] = 3 },
        [10] = { [1] = 3, [9] = 3, [14] = 3 },
        [12] = { [4] = 1, [5] = 3, [8] = 3, [15] = 3 },
        [13] = { [5] = 1, [14] = 1 },
        [14] = { [1] = 1, [9] = 3, [10] = 3, [13] = 1 },
        [15] = { [4] = 3, [5] = 3, [12] = 3 },
    },
    ["Kvomo"] = {
        [1] = { [3] = 1, [6] = 1, [7] = 1, [8] = 3, [9] = 1, [11] = 1 },
        [2] = { [3] = 1, [6] = 1, [7] = 1, [8] = 3, [9] = 1, [11] = 1 },
        [3] = { [1] = 1, [2] = 1, [4] = 1, [5] = 1, [6] = 3, [8] = 3, [10] = 1, [11] = 3 },
        [4] = { [3] = 1, [6] = 3, [7] = 1, [8] = 3, [9] = 1, [11] = 1 },
        [5] = { [3] = 1, [6] = 1, [7] = 1, [8] = 3, [9] = 1, [11] = 1 },
        [6] = { [1] = 1, [2] = 1, [3] = 3, [4] = 3, [5] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 1, [11] = 3 },
        [7] = { [1] = 1, [2] = 1, [4] = 1, [5] = 1, [6] = 3, [8] = 3, [9] = 1, [10] = 1, [11] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [9] = { [1] = 1, [2] = 1, [4] = 1, [5] = 1, [6] = 3, [7] = 1, [8] = 3, [10] = 1, [11] = 1 },
        [10] = { [3] = 1, [6] = 1, [7] = 1, [8] = 3, [11] = 1 },
        [11] = { [1] = 1, [2] = 1, [3] = 3, [4] = 1, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 1 },
    },
    ["Lima"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 3 },
        [2] = { [1] = 1, [4] = 1, [6] = 3 },
        [3] = { [1] = 1, [5] = 1, [6] = 3 },
        [4] = { [1] = 3, [2] = 1, [5] = 3, [6] = 3 },
        [5] = { [3] = 1, [4] = 3, [6] = 3 },
        [6] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3 },
    },
    ["Luna"] = {
        [1] = { [3] = 1, [4] = 1, [6] = 1, [9] = 1 },
        [2] = { [3] = 1, [4] = 1, [5] = 1, [8] = 1, [9] = 1 },
        [3] = { [1] = 1, [2] = 1, [6] = 1 },
        [4] = { [1] = 1, [2] = 1, [5] = 1, [6] = 1 },
        [5] = { [2] = 1, [4] = 1, [7] = 1, [8] = 3, [9] = 1 },
        [6] = { [1] = 1, [3] = 1, [4] = 1 },
        [7] = { [5] = 1, [8] = 1, [9] = 3 },
        [8] = { [2] = 1, [5] = 3, [7] = 1, [9] = 3 },
        [9] = { [1] = 1, [2] = 1, [5] = 1, [7] = 3, [8] = 3 },
    },
    ["Maykop"] = {
        [2] = { [6] = 3, [7] = 1 },
        [3] = { [4] = 3, [6] = 3, [7] = 3 },
        [4] = { [2] = 1, [3] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [6] = { [2] = 3, [3] = 3, [4] = 3, [7] = 3, [8] = 3 },
        [7] = { [2] = 1, [3] = 3, [4] = 3, [6] = 3, [8] = 3 },
        [8] = { [4] = 3, [6] = 3, [7] = 3 },
    },
    ["Mezmay"] = {
        [1] = { [2] = 1, [4] = 3, [5] = 1, [8] = 3 },
        [2] = { [1] = 1, [3] = 3, [4] = 3, [6] = 1, [7] = 1, [8] = 3 },
        [3] = { [2] = 3, [4] = 3, [5] = 3, [8] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [5] = { [1] = 1, [3] = 3, [4] = 3, [6] = 1, [7] = 1, [8] = 3 },
        [6] = { [2] = 1, [4] = 3, [5] = 1, [7] = 1, [8] = 3 },
        [7] = { [2] = 1, [4] = 3, [5] = 1, [6] = 1, [8] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3 },
    },
    ["Mineralnye"] = {
        [1] = { [2] = 3, [6] = 1, [7] = 3 },
        [2] = { [1] = 3, [6] = 3, [7] = 3 },
        [3] = { [4] = 3 },
        [4] = { [3] = 3, [8] = 3 },
        [6] = { [1] = 1, [2] = 3, [7] = 1 },
        [7] = { [1] = 3, [2] = 3, [6] = 1 },
        [8] = { [4] = 3 },
    },
    ["MiningFacility"] = {
        [1] = { [6] = 1 },
        [2] = { [3] = 1, [5] = 3 },
        [3] = { [2] = 1, [6] = 1 },
        [4] = { [5] = 3 },
        [5] = { [2] = 3, [4] = 3, [6] = 3 },
        [6] = { [1] = 1, [3] = 1, [5] = 3, [7] = 1, [9] = 1 },
        [7] = { [6] = 1 },
        [9] = { [6] = 1 },
    },
    ["Mozdok"] = {
        [1] = { [2] = 1, [5] = 1 },
        [2] = { [1] = 1 },
        [4] = { [6] = 3, [7] = 1, [9] = 1, [10] = 1 },
        [5] = { [1] = 1 },
        [6] = { [4] = 3, [7] = 3, [9] = 1, [10] = 1 },
        [7] = { [4] = 1, [6] = 3 },
        [9] = { [4] = 1, [6] = 1 },
        [10] = { [4] = 1, [6] = 1 },
    },
    ["Nalchik"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 3, [5] = 3, [8] = 3 },
        [2] = { [1] = 1, [3] = 1, [4] = 3, [7] = 1 },
        [3] = { [1] = 1, [2] = 1, [4] = 3, [5] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [5] = { [1] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [6] = { [4] = 3, [5] = 3, [7] = 3, [8] = 3 },
        [7] = { [2] = 1, [4] = 3, [5] = 3, [6] = 3 },
        [8] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3 },
    },
    ["Novopavlo"] = {
        [1] = { [2] = 1, [3] = 3, [4] = 3, [6] = 3, [8] = 1, [10] = 3 },
        [2] = { [1] = 1, [4] = 1, [10] = 1 },
        [3] = { [1] = 3, [4] = 3, [5] = 1, [6] = 3, [7] = 1, [8] = 1, [9] = 1, [10] = 3 },
        [4] = { [1] = 3, [2] = 1, [3] = 3, [5] = 1, [6] = 1, [8] = 3, [9] = 1, [10] = 3 },
        [5] = { [3] = 1, [6] = 1 },
        [6] = { [1] = 3, [2] = 1, [3] = 3, [4] = 1, [5] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 3 },
        [7] = { [3] = 1, [5] = 1, [6] = 1, [9] = 1 },
        [8] = { [1] = 1, [4] = 3, [6] = 1, [10] = 1 },
        [9] = { [3] = 1, [6] = 1 },
        [10] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [5] = 1, [6] = 3, [8] = 1, [9] = 1 },
    },
    ["Novorossiysk"] = {
        [1] = { [2] = 3, [3] = 1, [5] = 3, [7] = 1 },
        [2] = { [1] = 3, [4] = 3, [5] = 1, [7] = 3 },
        [3] = { [7] = 3 },
        [4] = { [2] = 3, [5] = 3, [6] = 1, [7] = 3 },
        [5] = { [1] = 3, [2] = 1, [4] = 3, [6] = 1, [7] = 3 },
        [6] = { [4] = 1, [5] = 1 },
        [7] = { [1] = 1, [2] = 3, [3] = 1, [4] = 3, [5] = 3 },
    },
    ["Revari"] = false,
    ["RiverSide"] = {
        [1] = { [4] = 3, [5] = 3, [6] = 3, [7] = 1 },
        [2] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [3] = { [2] = 3, [5] = 3, [6] = 1 },
        [4] = { [1] = 3, [2] = 3, [5] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [7] = 3, [8] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 1 },
        [7] = { [1] = 1, [2] = 3, [5] = 3 },
        [8] = { [2] = 3, [5] = 3 },
    },
    ["SAM-Alpha"] = {
        [0] = { [3] = 1, [4] = 1, [7] = 1, [8] = 1 },
        [1] = { [5] = 1, [7] = 1 },
        [2] = { [3] = 1, [4] = 1, [7] = 1, [8] = 1 },
        [3] = { [0] = 1, [2] = 1, [4] = 1, [5] = 1, [6] = 1 },
        [4] = { [0] = 1, [2] = 1, [3] = 1, [5] = 1, [6] = 1, [7] = 1 },
        [5] = { [1] = 1, [3] = 1, [4] = 1, [8] = 1 },
        [6] = { [3] = 1, [4] = 1, [7] = 1, [8] = 1 },
        [7] = { [0] = 1, [1] = 1, [2] = 1, [4] = 1, [6] = 1 },
        [8] = { [0] = 1, [2] = 1, [5] = 1, [6] = 1 },
    },
    ["SAM-Bravo"] = {
        [2] = { [3] = 1 },
        [3] = { [2] = 1 },
    },
    ["SAM-Charlie"] = {
        [0] = { [1] = 1, [3] = 1 },
        [4] = { [2] = 1, [3] = 1 },
    },
    ["SAM-Delta"] = {
        [1] = { [2] = 1, [3] = 1, [6] = 1 },
        [2] = { [1] = 1, [4] = 1 },
        [3] = { [1] = 1 },
        [4] = { [2] = 1, [5] = 1, [6] = 1 },
        [5] = { [4] = 1 },
        [6] = { [1] = 1, [4] = 1 },
    },
    ["SAM-Echo"] = {
        [0] = { [1] = 1, [2] = 1 },
        [1] = { [2] = 1 },
        [2] = { [0] = 1, [1] = 1 },
    },
    ["SAM-Foxtrot"] = {
        [1] = { [3] = 1 },
        [3] = { [1] = 1 },
    },
    ["SAM-Golf"] = false,
    ["SAM-Hotel"] = {
        [1] = { [2] = 1 },
        [2] = { [1] = 1 },
    },
    ["SAM-India"] = {
        [1] = { [3] = 1 },
        [2] = { [3] = 1, [4] = 1 },
        [3] = { [1] = 1, [2] = 1, [4] = 1 },
        [4] = { [2] = 1, [3] = 1 },
    },
    ["SAM-Juliett"] = false,
    ["SAM-Kilo"] = false,
    ["SAM-Lima"] = {
        [0] = { [1] = 1 },
        [1] = { [0] = 1 },
    },
    ["SAM-Mike"] = {
        [0] = { [1] = 1 },
        [1] = { [0] = 1, [2] = 1, [3] = 1 },
        [2] = { [1] = 1 },
        [3] = { [1] = 1, [2] = 1 },
    },
    ["Sachhere"] = {
        [1] = { [3] = 1, [4] = 1, [5] = 1, [6] = 3, [7] = 3, [9] = 3 },
        [2] = { [4] = 1, [5] = 1, [6] = 3, [7] = 3, [9] = 3 },
        [3] = { [1] = 1, [5] = 1, [6] = 3, [7] = 3 },
        [4] = { [1] = 1, [2] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 1 },
        [5] = { [1] = 1, [2] = 1, [3] = 1, [4] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 1 },
        [8] = { [4] = 1, [5] = 1, [6] = 3, [7] = 3, [9] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 1, [5] = 3, [6] = 3, [7] = 1, [8] = 3 },
    },
    ["SecretTechFacility"] = {
        [1] = { [2] = 1, [3] = 3, [5] = 3, [6] = 3 },
        [2] = { [1] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 3 },
        [3] = { [1] = 3, [2] = 1, [4] = 3, [6] = 3 },
        [4] = { [2] = 3, [3] = 3, [5] = 3, [6] = 3 },
        [5] = { [1] = 3, [2] = 3, [4] = 3, [6] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3 },
    },
    ["Senaki"] = {
        [1] = { [2] = 1, [6] = 3, [9] = 3, [10] = 3 },
        [2] = { [1] = 1, [8] = 1 },
        [3] = { [4] = 3, [5] = 3, [6] = 3, [9] = 3, [10] = 3 },
        [4] = { [3] = 3, [5] = 1, [6] = 3, [9] = 1, [10] = 3 },
        [5] = { [3] = 3, [4] = 1, [6] = 3, [9] = 3, [10] = 3 },
        [6] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [8] = 3, [9] = 3 },
        [7] = { [8] = 1 },
        [8] = { [2] = 1, [6] = 3, [7] = 1, [9] = 3, [10] = 3 },
        [9] = { [1] = 3, [3] = 3, [4] = 1, [5] = 3, [6] = 3, [8] = 3, [10] = 3 },
        [10] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [8] = 3, [9] = 3 },
    },
    ["Sochi"] = {
        [3] = { [4] = 3, [6] = 3 },
        [4] = { [3] = 3, [6] = 1 },
        [6] = { [3] = 3, [4] = 1 },
        [7] = { [8] = 1 },
        [8] = { [7] = 1 },
    },
    ["Soganlug"] = {
        [1] = { [6] = 3 },
        [2] = { [5] = 3, [6] = 3 },
        [3] = { [5] = 3, [6] = 3 },
        [5] = { [2] = 3, [3] = 3, [6] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3 },
    },
    ["Sukhumi"] = {
        [1] = { [5] = 1, [6] = 3, [9] = 1 },
        [2] = { [3] = 3, [4] = 3, [7] = 3, [8] = 3, [11] = 3 },
        [3] = { [2] = 3, [6] = 1, [7] = 1, [8] = 1, [11] = 3 },
        [4] = { [2] = 3, [8] = 1, [11] = 1 },
        [5] = { [1] = 1, [6] = 3, [10] = 1 },
        [6] = { [1] = 3, [3] = 1, [5] = 3, [9] = 3, [10] = 3 },
        [7] = { [2] = 3, [3] = 1, [11] = 3 },
        [8] = { [2] = 3, [3] = 1, [4] = 1, [11] = 3 },
        [9] = { [1] = 1, [6] = 3 },
        [10] = { [5] = 1, [6] = 3 },
        [11] = { [2] = 3, [3] = 3, [4] = 1, [7] = 3, [8] = 3 },
    },
    ["TankFactory"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3 },
        [2] = { [1] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 1, [10] = 3 },
        [3] = { [1] = 3, [2] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [6] = 1, [8] = 3, [9] = 3, [10] = 1 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [6] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [5] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [8] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 1, [10] = 3 },
        [9] = { [1] = 3, [2] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [10] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [5] = 3, [7] = 3, [8] = 3, [9] = 3 },
    },
    ["Tbilisi"] = {
        [2] = { [1] = 1, [5] = 1, [6] = 1 },
        [4] = { [7] = 1 },
        [5] = { [2] = 1 },
    },
    ["Terek"] = {
        [1] = { [3] = 1, [4] = 1, [5] = 1, [6] = 1, [8] = 1 },
        [2] = { [4] = 1, [8] = 1 },
        [3] = { [4] = 1, [8] = 1 },
        [4] = { [1] = 1, [2] = 1, [3] = 1, [5] = 1, [6] = 1, [7] = 1, [9] = 1 },
        [5] = { [4] = 1, [8] = 1 },
        [6] = { [1] = 1, [2] = 1, [4] = 1, [7] = 1, [8] = 3 },
        [7] = { [4] = 1, [8] = 1 },
        [8] = { [1] = 1, [2] = 1, [3] = 1, [5] = 1, [6] = 3, [7] = 1, [9] = 1 },
        [9] = { [4] = 1, [8] = 1 },
    },
    ["Tyra"] = {
        [1] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1 },
        [2] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 1 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [5] = 1, [7] = 3, [8] = 3, [9] = 3 },
        [7] = { [1] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 1, [9] = 1 },
        [8] = { [2] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [9] = 1 },
        [9] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 1 },
    },
    ["Tyrini"] = {
        [1] = { [2] = 1, [3] = 3, [4] = 3, [6] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 3 },
        [2] = { [1] = 1, [3] = 3, [4] = 3, [8] = 1, [9] = 1, [10] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 1, [9] = 1, [10] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [10] = 3 },
        [5] = { [3] = 3, [4] = 3, [7] = 1, [8] = 1, [9] = 1 },
        [6] = { [1] = 1, [3] = 3, [4] = 3, [5] = 1, [7] = 3, [8] = 1, [9] = 3, [10] = 3 },
        [7] = { [1] = 1, [2] = 1, [4] = 3, [5] = 1, [6] = 3, [8] = 1, [9] = 1, [10] = 3 },
        [8] = { [1] = 1, [2] = 1, [5] = 1, [6] = 1, [10] = 3 },
        [9] = { [1] = 1, [2] = 1, [5] = 1, [6] = 3, [10] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
    },
    ["Vaziani"] = {
        [1] = { [2] = 1, [5] = 1, [6] = 1, [8] = 1, [9] = 1, [10] = 1 },
        [2] = { [1] = 1, [5] = 1, [6] = 1, [8] = 1, [9] = 1 },
        [5] = { [1] = 1, [2] = 1, [6] = 1, [8] = 1, [9] = 1, [10] = 3 },
        [6] = { [1] = 1, [10] = 1 },
        [8] = { [1] = 1, [2] = 1, [5] = 1, [10] = 1 },
        [9] = { [1] = 1, [5] = 1, [6] = 1, [10] = 1 },
        [10] = { [1] = 1, [2] = 1, [5] = 3, [6] = 1, [8] = 1, [9] = 1 },
    },
    ["ZHemtala"] = {
        [1] = { [3] = 1, [4] = 1, [6] = 1, [7] = 1, [8] = 3, [9] = 1, [10] = 3, [11] = 1, [12] = 1 },
        [2] = { [5] = 1, [6] = 1, [7] = 1, [8] = 3, [9] = 1, [10] = 3, [11] = 1 },
        [3] = { [1] = 1, [5] = 1, [7] = 1, [8] = 3, [9] = 1, [10] = 3, [12] = 1 },
        [4] = { [1] = 1, [6] = 1, [7] = 1, [8] = 3, [9] = 1, [10] = 3, [11] = 1 },
        [5] = { [2] = 1, [3] = 1, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 1 },
        [6] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 1, [12] = 1 },
        [7] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [9] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 3, [6] = 1, [7] = 3, [10] = 3, [11] = 3, [12] = 1 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [11] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [12] = 1 },
        [12] = { [1] = 1, [3] = 1, [5] = 1, [6] = 1, [8] = 3, [9] = 1, [10] = 3, [11] = 1 },
    },
}
bc.zoneHasRoad = {
    ["Alpha"] = false,
    ["Ambrolauri"] = true,
    ["AmmonitionDepo"] = false,
    ["Anapa"] = true,
    ["Anastasia"] = true,
    ["Batumi"] = true,
    ["Beslan"] = true,
    ["Bravo"] = true,
    ["Charlie"] = true,
    ["Chiora"] = false,
    ["Chukuli"] = false,
    ["Delta"] = true,
    ["Digora"] = true,
    ["Echo"] = false,
    ["Foxtrot"] = true,
    ["Gelendzhik"] = true,
    ["Golf"] = false,
    ["Gudauta"] = true,
    ["Guso"] = true,
    ["Hady"] = true,
    ["Holmskiy"] = true,
    ["Hotel"] = true,
    ["Hurzuk"] = false,
    ["India"] = true,
    ["InsurgentCamp"] = false,
    ["Isunderi"] = true,
    ["Juliett"] = true,
    ["Karaleti"] = true,
    ["Khashuri"] = true,
    ["Kilo"] = true,
    ["Kobuleti"] = true,
    ["Krasnodar-Center"] = true,
    ["Krasnodar-Pashkovsky"] = true,
    ["Krymsk"] = true,
    ["Kutaisi"] = true,
    ["Kvomo"] = true,
    ["Lima"] = true,
    ["Luna"] = true,
    ["Maykop"] = true,
    ["Mezmay"] = true,
    ["Mineralnye"] = true,
    ["MiningFacility"] = true,
    ["Mozdok"] = false,
    ["Nalchik"] = true,
    ["Novopavlo"] = true,
    ["Novorossiysk"] = true,
    ["Revari"] = false,
    ["RiverSide"] = true,
    ["SAM-Alpha"] = true,
    ["SAM-Bravo"] = true,
    ["SAM-Charlie"] = false,
    ["SAM-Delta"] = false,
    ["SAM-Echo"] = true,
    ["SAM-Foxtrot"] = false,
    ["SAM-Golf"] = false,
    ["SAM-Hotel"] = true,
    ["SAM-India"] = true,
    ["SAM-Juliett"] = false,
    ["SAM-Kilo"] = false,
    ["SAM-Lima"] = false,
    ["SAM-Mike"] = false,
    ["Sachhere"] = true,
    ["SecretTechFacility"] = true,
    ["Senaki"] = true,
    ["Sochi"] = true,
    ["Soganlug"] = true,
    ["Sukhumi"] = true,
    ["TankFactory"] = true,
    ["Tbilisi"] = true,
    ["Terek"] = true,
    ["Tyra"] = true,
    ["Tyrini"] = true,
    ["Vaziani"] = false,
    ["ZHemtala"] = true,
}
bc.subZoneRoadPoints = {
    ["Ambrolauri-9"] = { x = -239213.91624014001, z = 735423.64699120994, distance = 394.31775437664601 },
    ["Anastasia-2"] = { x = 18653.94484312, z = 284659.93180660001, distance = 1748.4064995251804 },
    ["Anastasia-3"] = { x = 18323.76123099, z = 284634.16209598002, distance = 1307.4793844090809 },
    ["Beslan-5"] = { x = -149088.21310252001, z = 843521.96538277995, distance = 1679.5695460324084 },
    ["Beslan-7"] = { x = -149088.21310252001, z = 843521.96538277995, distance = 1830.9048420133533 },
    ["Beslan-8"] = { x = -149651.10728627999, z = 842298.07592571003, distance = 1879.1377488667099 },
    ["Beslan-9"] = { x = -149568.48437496999, z = 843499.06250117999, distance = 1214.812916138754 },
    ["Digora-1"] = { x = -156668.2085597, z = 809371.52639975003, distance = 1322.8959552878293 },
    ["Digora-10"] = { x = -155744.87643367, z = 809830.28864689998, distance = 1149.4468298356405 },
    ["Digora-3"] = { x = -156041.38523784, z = 809691.68739272002, distance = 1344.9669847621462 },
    ["Digora-5"] = { x = -156802.33545044, z = 809302.08776137, distance = 1641.6514084438033 },
    ["Digora-9"] = { x = -156303.89930210999, z = 809560.14265092998, distance = 1035.186761215688 },
    ["Guso-1"] = { x = -193831.7107994, z = 805321.81641924998, distance = 1092.3204394552424 },
    ["Guso-9"] = { x = -193787.62567899001, z = 805609.17522747, distance = 1374.6532021954863 },
    ["Hady-5"] = { x = -57166.330845593999, z = 418932.95999240997, distance = 1322.3561322961559 },
    ["Hady-6"] = { x = -57109.044196178998, z = 417773.45974184002, distance = 1411.0199433083205 },
    ["Isunderi-1"] = { x = -241507.71445597001, z = 694289.00886884006, distance = 1127.6506978665764 },
    ["Isunderi-2"] = { x = -242521.89308946001, z = 693342.26986323996, distance = 1003.8985055955516 },
    ["Isunderi-5"] = { x = -241821.41078954999, z = 693821.33628324, distance = 1304.5188952761091 },
    ["Karaleti-5"] = { x = -281055.31384583999, z = 818365.04690687999, distance = 1506.2922218933882 },
    ["Khashuri-3"] = { x = -294228.67966222001, z = 781010.10069392005, distance = 1012.4885833849505 },
    ["Khashuri-4"] = { x = -294059.83882511, z = 781369.95054164005, distance = 1432.5340896735561 },
    ["Khashuri-5"] = { x = -293514.02392180002, z = 782534.64481761004, distance = 1493.292938616783 },
    ["Khashuri-6"] = { x = -293688.98022496997, z = 782160.9472082, distance = 1557.8967356220412 },
    ["Khashuri-7"] = { x = -293347.95874618, z = 782889.35144232004, distance = 1088.0324277653842 },
    ["Kobuleti-12"] = { x = -317493.37107479002, z = 633724.71601417998, distance = 1203.4042655072167 },
    ["Krasnodar-Pashkovsky-1"] = { x = 10513.123647693001, z = 388007.85616283002, distance = 1325.4555955258204 },
    ["Krasnodar-Pashkovsky-4"] = { x = 6870.5972753389997, z = 390070.18445269001, distance = 1107.600953130901 },
    ["Kutaisi-10"] = { x = -285408.87868242001, z = 685193.62790327996, distance = 362.74752715339395 },
    ["Kutaisi-12"] = { x = -283303.00596500997, z = 683973.39052367001, distance = 189.39434773302509 },
    ["Kutaisi-14"] = { x = -285692.875, z = 683781.125, distance = 536.85599591656091 },
    ["Kutaisi-15"] = { x = -283822.86229573999, z = 683313.21477223001, distance = 26.755371863485628 },
    ["Kutaisi-4"] = { x = -283495.50144352001, z = 684846.62157573004, distance = 161.21274608153595 },
    ["Kutaisi-5"] = { x = -283517.43265884003, z = 683482.90740731999, distance = 453.4128282883284 },
    ["Kutaisi-8"] = { x = -285735.58697619999, z = 682488.83797331003, distance = 364.522475499199 },
    ["Kutaisi-9"] = { x = -285268.37342295999, z = 684528.38060962001, distance = 420.35205362001835 },
    ["Kvomo-1"] = { x = -243501.01558420001, z = 802427.71545380005, distance = 1293.3081468181242 },
    ["Kvomo-10"] = { x = -243606.09733729999, z = 802357.88229409, distance = 1649.7575158661928 },
    ["Kvomo-2"] = { x = -243990.46212655, z = 802102.45176388999, distance = 1168.3467498734542 },
    ["Kvomo-4"] = { x = -243267.6834444, z = 802582.77575004997, distance = 1247.6278918507946 },
    ["Kvomo-5"] = { x = -243771.21887946999, z = 802248.14908345998, distance = 1280.2522044818973 },
    ["Luna-7"] = { x = -86677.464389451998, z = 676073.59118418, distance = 1598.8085883953943 },
    ["Maykop-2"] = { x = -27152.063542348002, z = 455976.53233048, distance = 1058.5036000519663 },
    ["Maykop-3"] = { x = -26374.561580197002, z = 458892.63278823002, distance = 1420.5199608113924 },
    ["Maykop-8"] = { x = -25650.189485257, z = 459597.38758213999, distance = 1386.2071485557974 },
    ["Mozdok-7"] = { x = -85071.000000301006, z = 834648.00000078999, distance = 1640.4062130413849 },
    ["Novopavlo-8"] = { x = -84684.785658471999, z = 755026.95797915, distance = 2419.3536501777508 },
    ["Sachhere-1"] = { x = -258371.32742829999, z = 757322.32627227996, distance = 1052.8274558783414 },
    ["Terek-6"] = { x = -122224.04322368, z = 802585.47724607994, distance = 1203.562955765211 },
    ["Tyrini-8"] = { x = -291460.18166023999, z = 736580.63106220996, distance = 1233.1310149445258 },
    ["Tyrini-9"] = { x = -291443.37280801998, z = 736626.90472761996, distance = 1447.5274921926582 },
    ["Vaziani-5"] = { x = -320523.64006668999, z = 902380.99654476997, distance = 1176.0109583451638 },
    ["ZHemtala-2"] = { x = -152928.46047702001, z = 765837.63978057005, distance = 1132.2798527533216 },
    ["ZHemtala-3"] = { x = -153752.26378171999, z = 766378.53440385999, distance = 1524.7794826806892 },
    ["ZHemtala-4"] = { x = -153852.26285897999, z = 766500.91489664, distance = 1099.76323377379 },
}
-- END MEASURED SUBZONE ROADS
if RankingSystem then
bc.rankFile = (lfs and (lfs.writedir()..'Missions/Saves/Foothold_Ranks.lua')) or 'Foothold_Ranks.lua'
end
if GlobalSettings.pvpEnabled == true then
Hunt = false
else
Hunt = true
end


zones = {
	redcarrier = ZoneCommander:new({facility='carrier', isHeloSpawn=Era ~= 'Vietnam' and true or nil, zone='Red Carrier', side=1, level=25, upgrades=upgrades.redships, crates={}, flavorText=flavor.redcarrier}),
	
	batumi = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Batumi', side=1, size='big', level=25, upgrades=upgrades.airfield1, crates={}, flavorText=flavor.batumi}),
	kobuleti = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Kobuleti', side=1, size='mediumbig', level=25, upgrades=upgrades.Kobuleti, crates={}, flavorText=flavor.kobuleti}),
	senaki = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Senaki', side=1, size='mediumbig', level=25, upgrades=upgrades.airfield3, crates={}, flavorText=flavor.senaki}),
	kutaisi = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Kutaisi', side=1, size='medium', level=25, upgrades=upgrades.airfield4Kutaisi, crates={}, flavorText=flavor.kutaisi, income=0.1}),
	sukhumi = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Sukhumi', side=1, size='bignosam', level=25, upgrades=upgrades.airfield1, crates={}, flavorText=flavor.sukhumi}),
	gudauta = ZoneCommander:new({facility='airbase', isHeloSpawn=true, zone='Gudauta', side=1, size='mediumbig', level=25, upgrades=upgrades.airfield2, crates={}, flavorText=flavor.gudauta}),
	sochi = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Sochi', side=1, size='mediumbig', level=25, upgrades=upgrades.Sochi, crates={}, flavorText=flavor.sochi, income=0.1}),
	gelendzhik = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Gelendzhik', side=1, size='mediumbig', level=25, upgrades=upgrades.airfield4, crates={}, flavorText=flavor.gelendzhik}),
	novorossiysk = ZoneCommander:new({facility='airbase', isHeloSpawn=true, zone='Novorossiysk', side=1, size='bignosam', level=25, upgrades=upgrades.Novorossiysk, crates={}, flavorText=flavor.novorossiysk}),
	anapa = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Anapa', side=StartNormal and 2 or 1, size=StartNormal and 'bignosam' or 'mediumbig', level=25, upgrades=upgrades.Anapa, crates={}, flavorText=flavor.anapa, income=0.2}),
	krymsk = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Krymsk', side=1, size='mediumbig', level=25, upgrades=upgrades.airfield3, crates={}, flavorText=flavor.krymsk}),
	krasnodarc = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Krasnodar-Center', side=1, size='mediumbig', level=25, upgrades=upgrades.airfield2, crates={}, flavorText=flavor.krasnodarc}),
	krasnodarp = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Krasnodar-Pashkovsky', side=1, size='mediumbig', level=25, upgrades=upgrades.Pashkovsky, crates={}, flavorText=flavor.krasnodarp, income=0.1}),
	maykop = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Maykop', side=1, size='mediumbig', level=25, upgrades=upgrades.airfield3Maykop, crates={}, flavorText=flavor.maykop, income=0.1}),
	mineralnye = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Mineralnye', side=1, size='bignosam', level=25, upgrades=upgrades.Mineralnye, crates={}, flavorText=flavor.mineralnye, income=0.1}),
	nalchik = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Nalchik', side=1, size='mediumbig', level=25, upgrades=upgrades.airfield3, crates={}, flavorText=flavor.nalchik}),
	mozdok = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Mozdok', side=1, size='mediumbig', level=25, upgrades=upgrades.airfield4, crates={}, flavorText=flavor.mozdok}),
	beslan = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Beslan', side=1, size='mediumbig', level=25, upgrades=upgrades.airfield2, crates={}, flavorText=flavor.beslan}),
	soganlug = ZoneCommander:new({facility='airbase', isHeloSpawn=true, zone='Soganlug', side = StartNormal and 1 or 2, size='smallmedium', level=25, upgrades=upgrades.Soganlug, crates={}, flavorText=flavor.soganlug}),
	tbilisi = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Tbilisi', side = StartNormal and 1 or 2, size='mediumbig', level=25, upgrades=upgrades.airfield2, crates={}, flavorText=flavor.tbilisi}),
	vaziani = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Vaziani', side = StartNormal and 1 or 2, size='mediumbig', level=25, upgrades=upgrades.airfield4, crates={}, flavorText=flavor.vaziani, income=0.2}),
	
	india = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='India', side=1, size='smallmedium', level=25, upgrades=upgrades.India, crates={}, flavorText=flavor.india}),
	delta = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Delta', side=1, size='smallmedium', level=25, upgrades=upgrades.farp2, crates={}, flavorText=flavor.delta}),
	charlie = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Charlie', side=1, size='smallmedium', level=25, upgrades=upgrades.farp3, crates={}, flavorText=flavor.charlie}),
	bravo = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Bravo', side=1, size='small', level=25, upgrades=upgrades.farp4, crates={}, flavorText=flavor.bravo}),
	alpha = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Alpha', side=1, size='smallmedium', level=25, upgrades=upgrades.Alpha, crates={}, flavorText=flavor.alpha}),
	echo = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Echo', side=1, size='smallmedium', level=25, upgrades=upgrades.farp2, crates={}, flavorText=flavor.echo}),
	foxtrot = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Foxtrot', side=1, size='smallmedium', level=25, upgrades=upgrades.Foxtrot, crates={}, flavorText=flavor.foxtrot}),
	golf = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Golf', side=1, size='small', level=25, upgrades=upgrades.farp4, crates={}, flavorText=flavor.golf}),
	riverside = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='RiverSide', side=1, size='small', level=25, upgrades=upgrades.farp1, crates={}, flavorText=flavor.riverside}),
	hotel = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Hotel', side=1, size='smallmedium', level=25, upgrades=upgrades.farp1, crates={}, flavorText=flavor.hotel}),
	juliett = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Juliett', side=1, size='small', level=25, upgrades=upgrades.farp2, crates={}, flavorText=flavor.juliett}),
	kilo = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Kilo', side=1, size='small', level=25, upgrades=upgrades.farp3, crates={}, flavorText=flavor.kilo}),
	lima = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Lima', side=1, size='small', level=25, upgrades=upgrades.farp4, crates={}, flavorText=flavor.lima}),
	tyrini = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Tyrini', side=1, size='smallmedium', level=25, upgrades=upgrades.farp1, crates={}, flavorText=flavor.tyrini}),
	isunderi = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Isunderi', side=1, size='small', level=25, upgrades=upgrades.farp2, crates={}, flavorText=flavor.isunderi}),
	ambrolauri = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Ambrolauri', side=1, size='small', level=25, upgrades=upgrades.farp3, crates={}, flavorText=flavor.ambrolauri}),
	karaleti = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Karaleti', side=1, size='small', level=25, upgrades=upgrades.farp4, crates={}, flavorText=flavor.karaleti}),
	kvomo = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Kvomo', side=1, size='small', level=25, upgrades=upgrades.farp1, crates={}, flavorText=flavor.kvomo}),
	guso = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Guso', side=1, size='small', level=25, upgrades=upgrades.farp2, crates={}, flavorText=flavor.guso}),
	digora = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Digora', side=1, size='small', level=25, upgrades=upgrades.farp3, crates={}, flavorText=flavor.digora}),
	zhemtala = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='ZHemtala', side=1, size='small', level=25, upgrades=upgrades.farp4, crates={}, flavorText=flavor.zhemtala}),
	terek = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Terek', side=1, size='small', level=25, upgrades=upgrades.farp1, crates={}, flavorText=flavor.terek}),
	revari = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Revari', side=1, size='small', level=25, upgrades=upgrades.farp2, crates={}, flavorText=flavor.revari}),
	chukuli = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Chukuli', side=1, size='small', level=25, upgrades=upgrades.farp3, crates={}, flavorText=flavor.chukuli}),
	hurzuk = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Hurzuk', side=1, size='small', level=25, upgrades=upgrades.farp4, crates={}, flavorText=flavor.hurzuk}),
	mezmay = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Mezmay', side=1, size='small', level=25, upgrades=upgrades.farp1, crates={}, flavorText=flavor.mezmay}),
	hady = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Hady', side=1, size='medium', level=25, upgrades=upgrades.farp2, crates={}, flavorText=flavor.hady}),
	holmskiy = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Holmskiy', side=1, size='smallmedium', level=25, upgrades=upgrades.farp3, crates={}, flavorText=flavor.holmskiy}),
	anastasia = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Anastasia', side=1, size='medium', level=25, upgrades=upgrades.farp4, crates={}, flavorText=flavor.anastasia}),
	chiora = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Chiora', side=1, size='small', level=25, upgrades=upgrades.farp1, crates={}, flavorText=flavor.chiora}),
	khashuri = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Khashuri', side=1, size='small', level=25, upgrades=upgrades.farp2, crates={}, flavorText=flavor.khashuri}),
	sachhere = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Sachhere', side=1, size='small', level=25, upgrades=upgrades.farp3, crates={}, flavorText=flavor.sachhere}),
	luna = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Luna', side=1, size='small', level=25, upgrades=upgrades.farp4, crates={}, flavorText=flavor.luna}),
	tyra = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Tyra', side=1, size='small', level=25, upgrades=upgrades.farp1, crates={}, flavorText=flavor.tyra}),
	novopavlo = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Novopavlo', side=1, size='medium', level=25, upgrades=upgrades.farp2, crates={}, flavorText=flavor.novopavlo}),
	
	miningfacility = ZoneCommander:new({facility='none', zone='MiningFacility', side=1, size='small', level=25, upgrades=upgrades.MiningFacilityFixed, crates={}, flavorText=flavor.miningfacility, income=0.4}),
	insurgentcamp = ZoneCommander:new({facility='none', zone='InsurgentCamp', side=1, size='mediumbig', level=25, upgrades=upgrades.insurgentcamp, crates={}, flavorText=flavor.insurgentcamp, income=0.3}),
	secrettechfacility = ZoneCommander:new({facility='none', zone='SecretTechFacility', side=1, size='smallmedium', level=25, upgrades=upgrades.SecretTechFacility, crates={}, flavorText=flavor.secrettechfacility, income=0.5}),
	ammonitiondepo = ZoneCommander:new({facility='none', zone='AmmonitionDepo', side=1, size='smallwithShorad', level=25, upgrades=upgrades.ammunitiondepounits, crates={}, flavorText=flavor.ammonitiondepo, income=0.5}),
	tankfactory = ZoneCommander:new({facility='none', zone='TankFactory', side=1, size='smallmedium', level=25, upgrades=upgrades.TankFactory, crates={}, flavorText=flavor.tankfactory, income=0.4}),
    insurgencygriddl22 = ZoneCommander:new({facility='none', zone='Insurgency Grid DL22', size=(math.random(1,2) == 1 and 'redarmycamp' or 'redarmycamp2'), side=1, level=20, upgrades=upgrades.farp2, crates={}, flavorText=flavor.insurgencygriddl22,NeutralAtStart=true,Popup=true}),
    insurgencygridmn47 = ZoneCommander:new({facility='none', zone='Insurgency Grid MN47', size=(math.random(1,2) == 1 and 'redarmycamp' or 'redarmycamp2'), side=1, level=20, upgrades=upgrades.farp2, crates={}, flavorText=flavor.insurgencygridmn47,NeutralAtStart=true,Popup=true}),
    insurgencygridfj98 = ZoneCommander:new({facility='none', zone='Insurgency Grid FJ98', size=(math.random(1,2) == 1 and 'redarmycamp' or 'redarmycamp2'), side=1, level=20, upgrades=upgrades.farp2, crates={}, flavorText=flavor.insurgencygridfj98,NeutralAtStart=true,Popup=true}),
    insurgencygridel70 = ZoneCommander:new({facility='none', zone='Insurgency Grid EL70', size='redarmycamp3', side=1, level=20, upgrades=upgrades.farp2, crates={}, flavorText=flavor.insurgencygridel70,NeutralAtStart=true,Popup=true}),

-- Insurgency Grid DL22

	samindia = ZoneCommander:new({facility='none', zone='SAM-India', side=1, size='sam', level=25, upgrades=upgrades.samindiaFixed, crates={}, flavorText=flavor.samindia,noLongRangeSam=true}),
	samgolf = ZoneCommander:new({facility='none', zone='SAM-Golf', side=1, size='sam', level=25, upgrades=upgrades.samgolfFixed, crates={}, flavorText=flavor.samgolf, noLongRangeSam=true}),
	samhotel = ZoneCommander:new({facility='none', zone='SAM-Hotel', side=1, size='sam', level=25, upgrades=upgrades.samhotelFixed, crates={}, flavorText=flavor.samhotel}),
	samfoxtrot = ZoneCommander:new({facility='none', zone='SAM-Foxtrot', side=1, size='sam', level=25, upgrades=upgrades.samfoxtrotFixed, crates={}, flavorText=flavor.samfoxtrot}),
	samecho = ZoneCommander:new({facility='none', zone='SAM-Echo', side=1, size='sam', level=25, upgrades=upgrades.samechoFixed, crates={}, flavorText=flavor.samecho}),
	sambravo = ZoneCommander:new({facility='none', zone='SAM-Bravo', side=1, size='sam', level=25, upgrades=upgrades.sambravoFixed, crates={}, flavorText=flavor.sambravo}),
	samalpha = ZoneCommander:new({facility='none', zone='SAM-Alpha', side=1, size='samspecial', level=25, upgrades=upgrades.samalphaFixed, crates={}, flavorText=flavor.samalpha}),
	samcharlie = ZoneCommander:new({facility='none', zone='SAM-Charlie', side=1, size='sam', level=25, upgrades=upgrades.samcharlieFixed, crates={}, flavorText=flavor.samcharlie}),
	samdelta = ZoneCommander:new({facility='none', zone='SAM-Delta', side=1, size='sam', level=25, upgrades=upgrades.samdeltaFixed, crates={}, flavorText=flavor.samdelta}),
	samjuliett = ZoneCommander:new({facility='none', zone='SAM-Juliett', side=1, size='sam', level=25, upgrades=upgrades.sam5, crates={}, flavorText=flavor.samjuliett}),
	samkilo = ZoneCommander:new({facility='none', zone='SAM-Kilo', side=1, size='sam', level=25, upgrades=upgrades.sam4kilofixed, crates={}, flavorText=flavor.samkilo}),
	samlima = ZoneCommander:new({facility='none', zone='SAM-Lima', side=1, size='sam', level=25, upgrades=upgrades.SamLimaFixedSA11, crates={}, flavorText=flavor.samlima}),
	sammike = ZoneCommander:new({facility='none', zone='SAM-Mike', side=1, size='sam', level=25, upgrades=upgrades.sam6, crates={}, flavorText=flavor.sammike}),
	hidden = ZoneCommander:new({facility='none', zone='Hidden', side=0, level=25, upgrades=upgrades.HiddenGroup, crates={}, flavorText=flavor.hidden0,NeutralAtStart=true}),
	hidden1 = ZoneCommander:new({facility='none', zone='Hidden1', side=1, level=25, upgrades=upgrades.Hidden1Group, crates={}, flavorText=flavor.hidden1,NeutralAtStart=true}),
	hidden2 = ZoneCommander:new({facility='none', zone='Hidden2', side=0, level=25, upgrades=upgrades.Hidden2Group, crates={}, flavorText=flavor.hidden2,NeutralAtStart=true}),
	hidden3 = ZoneCommander:new({facility='none', zone='Hidden3', side=0, level=25, upgrades=upgrades.Hidden3Group, crates={}, flavorText=flavor.hidden3,NeutralAtStart=true}),
	hidden4 = ZoneCommander:new({facility='none', zone='Hidden4', side=0, level=25, upgrades=upgrades.Hidden4Group, crates={}, flavorText=flavor.hidden4,NeutralAtStart=true}),
	hidden5 = ZoneCommander:new({facility='none', zone='Hidden5', side=0, level=25, upgrades=upgrades.Hidden5Group, crates={}, flavorText=flavor.hidden5,NeutralAtStart=true}),
	hidden6 = ZoneCommander:new({facility='none', zone='Hidden6', side=0, level=25, upgrades=upgrades.Hidden6Group, crates={}, flavorText=flavor.hidden6,NeutralAtStart=true}),
	hidden7 = ZoneCommander:new({facility='none', zone='Hidden7', side=0, level=25, upgrades=upgrades.Hidden7Group, crates={}, flavorText=flavor.hidden7,NeutralAtStart=true}),
	hidden8 = ZoneCommander:new({facility='none', zone='Hidden8', side=0, level=25, upgrades=upgrades.Hidden8Group, crates={}, flavorText=flavor.hidden8,NeutralAtStart=true}),
}

if GlobalSettings.pvpEnabled == true then
	zones.blueEwr = ZoneCommander:new({facility='none', zone='HiddenBlueEWR', side=2, level=10,
		upgrades={blue={'Blue EWR Fixed Pvp', 'Blue EWR Fixed Pvp-1', 'Blue EWR Fixed Pvp-2', 'Blue EWR Fixed Pvp-3', 'Blue EWR Fixed Pvp-4', 'Blue EWR Fixed Pvp-5', 'Blue EWR Fixed Pvp-6', 'Blue EWR Fixed Pvp-7'}, red={}},
		crates={}, isHidden=true})
end

if GlobalSettings.pvpEnabled == true then
	zones.miningfacility.industryCores = { ["MiningFacility Factory"] = true, ["MiningFacility HQ"] = true }
	zones.insurgentcamp.industryCores = { ["InsurgentCamp"] = true }
	zones.secrettechfacility.industryCores = { ["SecretTechFacility Factory"] = true, ["SecretTechFacility Factory 2"] = true, ["SecretTechFacility HQ"] = true }
	zones.ammonitiondepo.industryCores = { ["Ammunition Storage"] = true, ["Ammunition Storage 2"] = true, ["Ammunition Storage 3"] = true, ["Ammunition Storage 4"] = true }
	zones.tankfactory.industryCores = { ["Tank Factory"] = true, ["Tank Factory 2"] = true }
end

local pvpVictoryZones, pvpStartingOwners, pvpStartingTerritoryOrder
if GlobalSettings.pvpEnabled then
	pvpStartingOwners = {
		ambrolauri = 2,
		batumi = 2,
		beslan = 2,
		chiora = 2,
		digora = 2,
		gudauta = 2,
		india = 2,
		isunderi = 2,
		juliett = 2,
		karaleti = 2,
		khashuri = 2,
		kilo = 2,
		kobuleti = 2,
		kutaisi = 2,
		kvomo = 2,
		lima = 2,
		mozdok = 2,
		samfoxtrot = 2,
		samgolf = 2,
		samhotel = 2,
		samindia = 2,
		samkilo = 2,
		samlima = 2,
		sammike = 2,
		sachhere = 2,
		senaki = 2,
		soganlug = 2,
		sukhumi = 2,
		tbilisi = 2,
		terek = 2,
		tyrini = 2,
		vaziani = 2,
		alpha = 1,
		anapa = 1,
		anastasia = 1,
		bravo = 1,
		charlie = 1,
		delta = 1,
		echo = 1,
		foxtrot = 1,
		gelendzhik = 1,
		golf = 1,
		hady = 1,
		holmskiy = 1,
		hotel = 1,
		hurzuk = 1,
		krasnodarc = 1,
		krasnodarp = 1,
		krymsk = 1,
		luna = 1,
		maykop = 1,
		mezmay = 1,
		mineralnye = 1,
		novorossiysk = 1,
		samalpha = 1,
		sambravo = 1,
		samcharlie = 1,
		samdelta = 1,
		samecho = 1,
		samjuliett = 1,
		sochi = 1,
		tyra = 1,
		zhemtala = 1,
		chukuli = 0,
		guso = 0,
		nalchik = 0,
		novopavlo = 0,
		revari = 0,
		riverside = 0,
	}
	pvpVictoryZones = {}
	for key, side in pairs(pvpStartingOwners) do
		local zoneObj = zones[key]
		zoneObj.side = side
		zoneObj._regularSupplyEfficiencySide = side
		zoneObj.firstCaptureByRed = side ~= 0 and true or nil
		pvpVictoryZones[#pvpVictoryZones + 1] = zoneObj
	end
	zones.anapa.size = 'mediumbig'

	local industryOwners = {
		miningfacility = 2, secrettechfacility = 2, insurgentcamp = 2,
		ammonitiondepo = 1, tankfactory = 1,
	}
	for key, side in pairs(industryOwners) do
		pvpStartingOwners[key] = side
		local zoneObj = zones[key]
		zoneObj.side = side
		zoneObj._regularSupplyEfficiencySide = side
	end
	-- Connected geographic expansion order; StartNormal assigns coalition colors.
	pvpStartingTerritoryOrder = {
		[1] = {
			'anapa', 'samalpha', 'anastasia', 'novorossiysk', 'krymsk', 'gelendzhik',
			'sambravo', 'holmskiy', 'alpha', 'bravo', 'krasnodarc', 'samcharlie',
			'krasnodarp', 'charlie', 'hady', 'echo', 'delta', 'maykop',
			'samdelta', 'mezmay', 'sochi', 'samecho', 'foxtrot', 'golf',
			'riverside', 'hotel', 'hurzuk', 'luna', 'revari', 'mineralnye',
			'tyra', 'samjuliett', 'novopavlo', 'zhemtala',
		},
		[2] = {
			'vaziani', 'tbilisi', 'sammike', 'samlima', 'soganlug', 'lima',
			'kilo', 'karaleti', 'khashuri', 'kvomo', 'juliett', 'sachhere',
			'guso', 'tyrini', 'chiora', 'beslan', 'ambrolauri', 'digora',
			'chukuli', 'isunderi', 'kutaisi', 'terek', 'samhotel', 'mozdok',
			'senaki', 'samgolf', 'nalchik', 'samkilo', 'kobuleti', 'india',
			'samindia', 'batumi', 'sukhumi', 'samfoxtrot', 'gudauta',
		},
	}
	-- Keep both home SAM sites awake under the existing distance and idle policies.
	zones.samalpha.customSuspendNm = 1000
	zones.samalpha.noIdleSuspend = true
	zones.sammike.customSuspendNm = 1000
	zones.sammike.noIdleSuspend = true
end

-- Guaranteed SAMs apply only to these starting Blue zones.
if not GlobalSettings.pvpEnabled and zones.tbilisi.side == 2 then
	zones.tbilisi.upgrades.blue[3] = { n = zones.tbilisi.upgrades.blue[3], p = true }
end
if not GlobalSettings.pvpEnabled and zones.vaziani.side == 2 then
	zones.vaziani._legacyAuthoredBlueUpgrades = UTILS.DeepCopy(zones.vaziani.upgrades.blue)
	table.insert(zones.vaziani.upgrades.blue, { n = ColdWarTechEra and 'Blue SAM HAWK' or 'Blue SAM NASAMS', p = true })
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


function CasAltitude() return math.random(15,25)*1000 end
function CapAltitude() return math.random(22,32)*1000 end
function SeadAltitude() return math.random(25,33)*1000 end
function RunwayStrikeAltitude() return math.random(23,28)*1000 end

-- AirBase names
zones.batumi.airbaseName = 'Batumi'
zones.batumi.c130DeliveryOrigin = "dynamic"
zones.kobuleti.airbaseName = 'Kobuleti'
zones.kobuleti.c130DeliveryOrigin = "dynamic"
zones.kutaisi.airbaseName = 'Kutaisi'
zones.kutaisi.c130DeliveryOrigin = "dynamic"
zones.maykop.airbaseName = 'Maykop-Khanskaya'
zones.maykop.c130DeliveryOrigin = "dynamic"
zones.anapa.airbaseName = 'Anapa-Vityazevo'
zones.anapa.c130DeliveryOrigin = "dynamic"
zones.senaki.airbaseName = 'Senaki-Kolkhi'
zones.senaki.c130DeliveryOrigin = "dynamic"
zones.sukhumi.airbaseName = 'Sukhumi-Babushara'
zones.sukhumi.c130DeliveryOrigin = "dynamic"
zones.gudauta.airbaseName = 'Gudauta'
zones.gudauta.c130DeliveryOrigin = "dynamic"
zones.sochi.airbaseName = 'Sochi-Adler'
zones.sochi.c130DeliveryOrigin = "dynamic"
zones.mineralnye.airbaseName = 'Mineralnye Vody'
zones.mineralnye.c130DeliveryOrigin = "dynamic"
zones.nalchik.airbaseName = 'Nalchik'
zones.nalchik.c130DeliveryOrigin = "dynamic"
zones.mozdok.airbaseName = 'Mozdok'
zones.mozdok.c130DeliveryOrigin = "dynamic"
zones.beslan.airbaseName = 'Beslan'
zones.krasnodarp.airbaseName = 'Krasnodar-Pashkovsky'
zones.krasnodarp.c130DeliveryOrigin = "dynamic"
zones.krasnodarc.airbaseName = 'Krasnodar-Center'
zones.krasnodarc.c130DeliveryOrigin = "dynamic"
zones.krymsk.airbaseName = 'Krymsk'
zones.krymsk.c130DeliveryOrigin = "dynamic"
zones.gelendzhik.airbaseName = 'Gelendzhik'
zones.gelendzhik.c130DeliveryOrigin = "dynamic"
zones.novorossiysk.airbaseName = 'Novorossiysk'
zones.novorossiysk.c130DeliveryOrigin = "dynamic"
zones.tbilisi.airbaseName = 'Tbilisi-Lochini'
zones.tbilisi.c130DeliveryOrigin = "dynamic"
zones.vaziani.airbaseName = 'Vaziani'
zones.vaziani.c130DeliveryOrigin = "dynamic"
zones.soganlug.airbaseName = 'Soganlug'
zones.soganlug.c130DeliveryOrigin = "dynamic"

-- FARP Zones
zones.lima.airbaseName = 'Lima'
zones.kilo.airbaseName = 'Kilo'
zones.juliett.airbaseName = 'Juliett'
zones.india.airbaseName = 'India'
zones.hotel.airbaseName = 'Hotel'
zones.golf.airbaseName = 'Golf'
zones.foxtrot.airbaseName = 'Foxtrot'
zones.echo.airbaseName = 'Echo'
zones.delta.airbaseName = 'Delta'
zones.charlie.airbaseName = 'Charlie'
zones.bravo.airbaseName = 'Bravo'
zones.alpha.airbaseName = 'Alpha'
zones.anastasia.airbaseName = 'Anastasia'
zones.hady.airbaseName = 'Hady'
zones.revari.airbaseName = 'Revari'
zones.tyra.airbaseName = 'Tyra'
zones.chukuli.airbaseName = 'Chukuli'
zones.isunderi.airbaseName = 'Isunderi'
zones.ambrolauri.airbaseName = 'Ambrolauri'
zones.chiora.airbaseName = 'Chiora'
zones.sachhere.airbaseName = 'Sachhere'
zones.guso.airbaseName = 'Guso'
zones.kvomo.airbaseName = 'Kvomo'
zones.tyrini.airbaseName = 'Tyrini'
zones.khashuri.airbaseName = 'Khashuri'
zones.terek.airbaseName = 'Terek'
zones.holmskiy.airbaseName = 'Holmskiy'
zones.hurzuk.airbaseName = 'Hurzuk'
zones.riverside.airbaseName = 'RiverSide'
zones.mezmay.airbaseName = 'Mezmay'
zones.zhemtala.airbaseName = 'ZHemtala'
zones.digora.airbaseName = 'Digora'
zones.luna.airbaseName = 'Luna'
zones.karaleti.airbaseName = 'Karaleti'
zones.novopavlo.airbaseName = 'Novopavlo'

zones.kobuleti:addGroups({
	DirectorCapability:new({name='Support-SAM-India', mission='supply', targetzone='SAM-India',template='SupplyConvoy', type='surface', condition = function(self) return not (self.side == 1 and CustomFlags["SamAlphaWarehouse"])end}),
	DirectorCapability:new({name='Kobuleti-supply-Senaki', mission='supply',template='HeloSupplyTemplate', targetzone='Senaki'}),
	DirectorCapability:new({name='Kobuleti-supply-Batumi', mission='supply',template='HeloSupplyTemplate', targetzone='Batumi'}),
	DirectorCapability:new({name='Kobuleti-patrol-Batumi-Cap', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='Batumi', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kobuleti-attack-Kutaisi-Cap', mission='attack',template='CapPlaneTemplate',MissionType='CAP', targetzone='Kutaisi', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kobuleti-patrol-Kutaisi-Cap', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='Kutaisi', Altitude = CapAltitude()}),

})
zones.batumi:addGroups({
	DirectorCapability:new({name='Batumi-supply-Kobuleti', mission='supply',template='HeloSupplyTemplate', targetzone='Kobuleti'}),
	DirectorCapability:new({name='Batumi-supply-Kutaisi', mission='supply',template='PlaneSupplyTemplate', targetzone='Kutaisi'}),
	DirectorCapability:new({name='Batumi-supply-Sochi', mission='supply',template='PlaneSupplyTemplate', targetzone='Sochi'}),
	DirectorCapability:new({name='Batumi-attack-Kobuleti-Cap', mission='attack',template='CapPlaneTemplate',MissionType='CAP', targetzone='Kobuleti', Altitude = CapAltitude()}),
})
zones.senaki:addGroups({
	DirectorCapability:new({name='Support-SAM-Golf', mission='supply',template='SupplyConvoy', targetzone='SAM-Golf', type='surface'}),
	DirectorCapability:new({name='senaki-supply-kutaisi', mission='supply',template='HeloSupplyTemplate', targetzone='Kutaisi'}),
	DirectorCapability:new({name='senaki-supply-India', mission='supply',template='HeloSupplyTemplate', targetzone='India'}),
	DirectorCapability:new({name='Senaki-supply-Kobuleti', mission='supply', template='PlaneSupplyTemplate', targetzone='Kobuleti'}),
	DirectorCapability:new({name='senaki-patrol-senaki-Cap', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='Senaki', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Senaki-patrol-Revari-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Revari', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Senaki-patrol-Isunderi-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Isunderi', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Senaki-patrol-Chukuli-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Chukuli', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Senaki-patrol-Tyrini-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Tyrini', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Senaki-patrol-Ambrolauri-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Ambrolauri', Altitude = CapAltitude()}),
	DirectorCapability:new({name='senaki-attack-India-Cap-2', mission='attack',template='CapPlaneTemplate',MissionType='CAP', targetzone='India', Altitude = CapAltitude()}),
	DirectorCapability:new({name='senaki-attack-India-Cap', mission='attack',template='CapPlaneTemplate',MissionType='CAP', targetzone='India', Altitude = CapAltitude()}),


})
zones.kutaisi:addGroups({
	DirectorCapability:new({name='kutaisi-supply-senaki', mission='supply',template='HeloSupplyTemplate', targetzone='Senaki'}),
	DirectorCapability:new({name='kutaisi-supply-kobuleti', mission='supply', template='HeloSupplyTemplate', targetzone='Kobuleti'}),
	DirectorCapability:new({name='Kutaisi-supply-India', mission='supply', template='HeloSupplyTemplate', targetzone='India'}),
	DirectorCapability:new({name='Kutaisi-supply-Isunderi', mission='supply', template='HeloSupplyTemplate', targetzone='Isunderi'}),
	DirectorCapability:new({name='Kutaisi-supply-Tyrini', mission='supply', template='HeloSupplyTemplate', targetzone='Tyrini'}),
	DirectorCapability:new({name='Support-SAM-Hotel', mission='supply',template='SupplyConvoy', targetzone='SAM-Hotel', type='surface'}),
	DirectorCapability:new({name='kutaisi-attack-kobuleti-Cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Kobuleti'}),
	DirectorCapability:new({name='kutaisi-attack-senaki-Cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Senaki'}),
	DirectorCapability:new({name='Kutaisi-patrol-Senaki-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Senaki', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kutaisi-patrol-Kobuleti-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Kobuleti', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kutaisi-Patrol-Kutaisi-Cap', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='Kutaisi', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kutaisi-patrol-Chiora-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Chiora', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kutaisi-patrol-Sachhere-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Sachhere', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kutaisi-patrol-Khashuri-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Khashuri', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kutaisi-patrol-Kvomo-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Kvomo', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kutaisi-patrol-Karaleti-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Karaleti', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kutaisi-patrol-Guso-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Guso', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kutaisi-patrol-Digora-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Digora', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kutaisi-patrol-ZHemtala-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='ZHemtala', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kutaisi-patrol-Terek-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Terek', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kutaisi-patrol-Juliett-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Juliett', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kutaisi-patrol-Kilo-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Kilo', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kutaisi-patrol-Lima-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Lima', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kutaisi-attack-Senaki', mission='attack',template='AttackConvoy', targetzone='Senaki', type='surface'}),
	DirectorCapability:new({name='Kutaisi-attack-Senaki-Arty', mission='attack',template='ArtilleryConvoyShort', targetzone='Senaki',MissionType='ARTY', type='surface', SetActiveMission = true}),
	DirectorCapability:new({name='Kutaisi-attack-Sukhumi', mission='attack',template='CapPlaneTemplate',MissionType='CAP', targetzone='Sukhumi', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Kutaisi-supply-Sochi', mission='supply',template='PlaneSupplyTemplate', targetzone='Sochi'}),

})
zones.sukhumi:addGroups({
	DirectorCapability:new({name='Support-SAM-Foxtrot', mission='supply',template='SupplyConvoy', targetzone='SAM-Foxtrot', type='surface', condition = function(self) return not (self.side == 1 and CustomFlags["SamDeltaWarehouse"])end}),
	DirectorCapability:new({name='sukhumi-attack-Sochi', mission='attack',template='CapPlaneTemplate',MissionType='CAP', targetzone='Sochi', Bluecondition = function(self) if GlobalSettings.pvpEnabled == true then local linkedSAM = zones.samfoxtrot return not linkedSAM.active or linkedSAM.side == self.side end return not zones.samfoxtrot.active end, Altitude = CapAltitude()}),
	DirectorCapability:new({name='Sukhumi-supply-gudauta', mission='supply',template='HeloSupplyTemplate', targetzone='Gudauta'}),
	DirectorCapability:new({name='Sukhumi-supply-India', mission='supply',template='HeloSupplyTemplate', targetzone='India'}),
	DirectorCapability:new({name='Sukhumi-attack-Kutaisi-RunwayStrike', mission='attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone='Kutaisi'}),
	DirectorCapability:new({name='Sukhumi-patrol-India', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='India', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Sukhumi-attack-India', mission='attack',template='AttackConvoy', targetzone='India', type='surface'}),
	DirectorCapability:new({name='Sukhumi-supply-Sochi', mission='supply',template='PlaneSupplyTemplate', targetzone='Sochi'}),
})
zones.gudauta:addGroups({
	DirectorCapability:new({name='Gudauta-supply-sochi', mission='supply',template='HeloSupplyTemplate', targetzone='Sochi', condition = function(self) return self.side ~= 1 end}),
	DirectorCapability:new({name='Gudauta-supply-sukhumi', mission='supply',template='HeloSupplyTemplate', targetzone='Sukhumi'}),
	DirectorCapability:new({name='Gudauta-supply-RiverSide', mission='supply', template='HeloSupplyTemplate', targetzone='RiverSide'}),
	DirectorCapability:new({name='Gudauta-attack-Sukhumi', mission='attack',template='AttackConvoy', targetzone='Sukhumi', type='surface'}),
	GroupCommander:new({name='Gudauta-attack-Sukhumi-Arty', mission='attack', targetzone='Sukhumi', type='surface', FixedArty = true, SetActiveMission = true}),

})

zones.sochi:addGroups({
	DirectorCapability:new({name='Support-SAM-Echo', mission='supply',template='SupplyConvoy', targetzone='SAM-Echo', type='surface', condition = function(self) return not (self.side == 1 and CustomFlags["SamEchoWarehouse"])end}),
	DirectorCapability:new({name='sochi-attack-gudauta-Cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Gudauta'}),
	DirectorCapability:new({name='sochi-attack-sukhumi-Cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Sukhumi'}),
	DirectorCapability:new({name='Sochi-attack-kutaisi-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Kutaisi', Altitude = CapAltitude()}),
	DirectorCapability:new({name='sochi-attack-Senaki-Cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Senaki'}),
	DirectorCapability:new({name='sochi-attack-Kutaisi-Cas', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Kutaisi', Altitude = CapAltitude()}),
	DirectorCapability:new({name='sochi-patrol-Sukhumi-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Sukhumi', Altitude = CapAltitude()}),
	DirectorCapability:new({name='sochi-patrol-Red-Carrier-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Red Carrier', Altitude = CapAltitude()}),
	DirectorCapability:new({name='sochi-supply-Delta', mission='supply',template='HeloSupplyTemplate', targetzone='Delta'}),
	DirectorCapability:new({name='sochi-supply-gudauta', mission='supply',template='HeloSupplyTemplate', targetzone='Gudauta'}),
	DirectorCapability:new({name='Sochi-supply-Mezmay', mission='supply', template='HeloSupplyTemplate', targetzone='Mezmay'}),
	DirectorCapability:new({name='Sochi-supply-Maykop-by-air', mission='supply',template='PlaneSupplyTemplate', targetzone='Maykop'}),
	DirectorCapability:new({name='Sochi-supply-Maykop', mission='supply',template='PlaneSupplyTemplate', targetzone='Maykop'}),
	DirectorCapability:new({name='Sochi-supply-Anapa', mission='supply',template='PlaneSupplyTemplate', targetzone='Anapa'}),

})
zones.delta:addGroups({
	DirectorCapability:new({name='Delta-supply-Sochi', mission='supply',template='HeloSupplyTemplate', targetzone='Sochi'}),
	DirectorCapability:new({name='Delta-supply-Charlie', mission='supply',template='HeloSupplyTemplate', targetzone='Charlie'}),
	DirectorCapability:new({name='Delta-supply-Mezmay', mission='supply', template='HeloSupplyTemplate', targetzone='Mezmay'}),
	DirectorCapability:new({name='Delta-attack-Sochi', mission='attack',template='AttackConvoy', targetzone='Sochi', type='surface'}),
})
zones.india:addGroups({
	DirectorCapability:new({name='India-supply-sukhumi',template='HeloSupplyTemplate', mission='supply', targetzone='Sukhumi'}),
	DirectorCapability:new({name='India-supply-Kutaisi', mission='supply', template='HeloSupplyTemplate', targetzone='Kutaisi'}),
	DirectorCapability:new({name='India-supply-Revari', mission='supply', template='HeloSupplyTemplate', targetzone='Revari'}),
	DirectorCapability:new({name='India-attack-kutaisi-Cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Kutaisi'}),
	
})
zones.charlie:addGroups({
	DirectorCapability:new({name='Charlie-supply-Bravo', mission='supply',template='HeloSupplyTemplate', targetzone='Bravo'}),
	DirectorCapability:new({name='Charlie-supply-Hady', mission='supply', template='HeloSupplyTemplate', targetzone='Hady'}),
	DirectorCapability:new({name='Charlie-supply-Mezmay', mission='supply', template='HeloSupplyTemplate', targetzone='Mezmay'}),
	DirectorCapability:new({name='Charlie-attack-Delta', mission='attack',template='AttackConvoy', targetzone='Delta', type='surface'}),
	DirectorCapability:new({name='Charlie-supply-Delta-Convoy', mission='supply',template='SupplyConvoy', targetzone='Delta', type='surface'}),
	DirectorCapability:new({name='Charlie-attack-Hady-Arty', mission='attack', template='ArtilleryConvoyShort', MissionType='ARTY', targetzone='Hady', type='surface', SetActiveMission = true}),
})
zones.bravo:addGroups({
	DirectorCapability:new({name='Bravo-supply-Gelendzhik', mission='supply',template='HeloSupplyTemplate', targetzone='Gelendzhik'}),
	DirectorCapability:new({name='Bravo-supply-Charlie', mission='supply',template='HeloSupplyTemplate', targetzone='Charlie'}),
	DirectorCapability:new({name='Bravo-supply-Hady', mission='supply', template='HeloSupplyTemplate', targetzone='Hady'}),
})

local novorossiyskAttackGelendzhikArty = Era == 'Vietnam' and 'Novorossiysk-attack-Gelendzhik-Arty VT' or 'Novorossiysk-attack-Gelendzhik-Arty'
zones.novorossiysk:addGroups({
	DirectorCapability:new({name='Support-SAM-Bravo', mission='supply',template='SupplyConvoy', targetzone='SAM-Bravo', type='surface'}),
	DirectorCapability:new({name='novorossiysk-supply-Anapa', mission='supply',template='HeloSupplyTemplate', targetzone='Anapa'}),
	DirectorCapability:new({name='novorossiysk-supply-Gelendzhik', mission='supply',template='HeloSupplyTemplate', targetzone='Gelendzhik'}),
	DirectorCapability:new({name='novorossiysk-supply-Krymsk', mission='supply',template='HeloSupplyTemplate', targetzone='Krymsk'}),
	DirectorCapability:new({name='Novorossiysk-supply-Holmskiy', mission='supply', template='HeloSupplyTemplate', targetzone='Holmskiy'}),
	GroupCommander:new({name=novorossiyskAttackGelendzhikArty, mission='attack', targetzone='Gelendzhik', type='surface', FixedArty = true, SetActiveMission = true}),
})
zones.gelendzhik:addGroups({
	DirectorCapability:new({name='Gelendzhik-supply-Bravo', mission='supply',template='HeloSupplyTemplate', targetzone='Bravo'}),
	DirectorCapability:new({name='Gelendzhik-supply-Novorossiysk', mission='supply',template='HeloSupplyTemplate', targetzone='Novorossiysk'}),
	DirectorCapability:new({name='Gelendzhik-supply-Holmskiy', mission='supply', template='HeloSupplyTemplate', targetzone='Holmskiy'}),
	DirectorCapability:new({name='Gelendzhik-patrol-Charlie', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='Charlie', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Gelendzhik-attack-Charlie', mission='attack',template='AttackConvoy', targetzone='Charlie',type='surface'}),
})
zones.anapa:addGroups({
	DirectorCapability:new({name='Anapa-attack-Krymsk-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Krymsk'}),
	DirectorCapability:new({name='Anapa-attack-Sochi-Cas', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Sochi', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Anapa-attack-Novorossiysk-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Novorossiysk'}),
	DirectorCapability:new({name='Anapa-attack-Gelendzhik-Cas', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Gelendzhik'}),
	DirectorCapability:new({name='Anapa-patrol-Novorossiysk-Cap-2', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Novorossiysk', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Anapa-patrol-Red-carrier-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Red Carrier', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Anapa-patrol-Sochi-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Sochi', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Anapa-patrol-Novorossiysk-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Novorossiysk', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Anapa-patrol-Charlie-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Charlie', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Anapa-supply-Krymsk', mission='supply',template='HeloSupplyTemplate', targetzone='Krymsk'}),
	DirectorCapability:new({name='Anapa-supply-Anastasia', mission='supply',template='HeloSupplyTemplate', targetzone='Anastasia'}),
	DirectorCapability:new({name='Anapa-supply-Novorossiysk', mission='supply',template='HeloSupplyTemplate', targetzone='Novorossiysk'}),
	DirectorCapability:new({name='Anapa-supply-Gelendzhik', mission='supply',template='HeloSupplyTemplate', targetzone='Gelendzhik'}),
	DirectorCapability:new({name='Anapa-supply-Sochi-by-air', mission='supply', template='PlaneSupplyTemplate', targetzone='Sochi'}),
	DirectorCapability:new({name='Anapa-supply-SAM-Alpha', mission='supply',template='SupplyConvoy', targetzone='SAM-Alpha', type='surface', condition = function(self) return not (self.side == 1 and CustomFlags["SamGolfWarehouse"])end}),
	DirectorCapability:new({name='Anapa-supply-Krymsk-plane', mission='supply',template='PlaneSupplyTemplate', targetzone='Krymsk'}),
	DirectorCapability:new({name='Anapa-supply-KrasnodarC-plane', mission='supply',template='PlaneSupplyTemplate', targetzone='Krasnodar-Center'}),
	DirectorCapability:new({name='Anapa-supply-KrasnodarP-plane', mission='supply',template='PlaneSupplyTemplate', targetzone='Krasnodar-Pashkovsky'}),
})
zones.krymsk:addGroups({
	DirectorCapability:new({name='Krymsk-Patrol-Anapa-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Anapa', Altitude = CapAltitude()}),
	DirectorCapability:new({name='krymsk-supply-Anapa', mission='supply',template='HeloSupplyTemplate', targetzone='Anapa'}),
	DirectorCapability:new({name='Krymsk-supply-Alpha', mission='supply', template='HeloSupplyTemplate', targetzone='Alpha'}),
	DirectorCapability:new({name='Krymsk-supply-Anastasia', mission='supply', template='HeloSupplyTemplate', targetzone='Anastasia'}),
	DirectorCapability:new({name='Krymsk-supply-Holmskiy', mission='supply', template='HeloSupplyTemplate', targetzone='Holmskiy'}),
	DirectorCapability:new({name='Krymsk-supply-Novorossiysk', mission='supply', template='PlaneSupplyTemplate', targetzone='Novorossiysk'}),
	GroupCommander:new({name='Krymsk-attack-Anapa-Arty', mission='attack', targetzone='Anapa',type ='surface', FixedArty = true, SetActiveMission = true}),
	DirectorCapability:new({name='Krymsk-attack-Alpha-Arty', mission='attack',template='ArtilleryConvoyShort',MissionType='ARTY',Reward=250, targetzone='Alpha', type='surface', SetActiveMission = true}),
	DirectorCapability:new({name='Krymsk-attack-Holmskiy-Arty', mission='attack', template='ArtilleryConvoyShort', MissionType='ARTY', targetzone='Holmskiy', type='surface', SetActiveMission = true}),

})

local alphaAttackKrymskArty = Era == 'Vietnam' and 'Alpha-attack-Krymsk-Arty VT' or 'Alpha-attack-Krymsk-Arty'
zones.alpha:addGroups({
	DirectorCapability:new({name='Alpha-attack-Krymsk-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Krymsk'}),
	DirectorCapability:new({name='Alpha-supply-krymsk', mission='supply', template='HeloSupplyTemplate', targetzone='Krymsk'}),
	GroupCommander:new({name=alphaAttackKrymskArty, mission='attack', targetzone='Krymsk',type ='surface', FixedArty = true, SetActiveMission = true}),
	DirectorCapability:new({name='Alpha-supply-krasnodar-center', mission='supply', template='HeloSupplyTemplate', targetzone='Krasnodar-Center'}),
	DirectorCapability:new({name='Alpha-supply-Anastasia', mission='supply', template='HeloSupplyTemplate', targetzone='Anastasia'}),
	DirectorCapability:new({name='Alpha-attack-krasnodar-Center-Arty', mission='attack',template='ArtilleryConvoyShort',MissionType='ARTY',Reward=250, targetzone='Krasnodar-Center', type='surface', SetActiveMission = true}),

})

zones.krasnodarc:addGroups({
	DirectorCapability:new({name='krasnodarc-attack-Anapa-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Anapa', Altitude = CapAltitude()}),
	DirectorCapability:new({name='krasnodarc-supply-Alpha', mission='supply', template='HeloSupplyTemplate', targetzone='Alpha'}),
	DirectorCapability:new({name='krasnodarc-supply-krasnodarp', mission='supply', template='SupplyConvoy', targetzone='Krasnodar-Pashkovsky', type='surface'}),
	DirectorCapability:new({name='krasnodarc-attack-krasnodarp', mission='attack', template='AttackConvoy', targetzone='Krasnodar-Pashkovsky', type='surface'})
})

zones.krasnodarp:addGroups({
	DirectorCapability:new({name='krasnodarp-attack-sochi-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Sochi', Altitude = CapAltitude(), Redcondition = function() return zones.krasnodarc.side ~= 1 end}),
	DirectorCapability:new({name='krasnodarp-attack-sochi-RwyStr', mission='attack',template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Krymsk', Altitude = RunwayStrikeAltitude(), Redcondition = function() return zones.krasnodarc.side ~= 1 end}),
	DirectorCapability:new({name='krasnodarp-patrol-Krymsk-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Krymsk', Altitude = CapAltitude(), Redcondition = function() return zones.krasnodarc.side ~= 1 end}),
	DirectorCapability:new({name='krasnodarp-attack-Krymsk-Cas', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Krymsk', Altitude = CasAltitude(), Redcondition = function() return zones.krasnodarc.side ~= 1 end}),
	DirectorCapability:new({name='krasnodarp-supply-Maykop', mission='supply',template='HeloSupplyTemplate', targetzone='Maykop'}),
	DirectorCapability:new({name='krasnodarp-supply-SAM-Charlie', mission='supply',template='SupplyConvoy', targetzone='SAM-Charlie', type='surface', condition = function(self) return not (self.side == 1 and CustomFlags["SamHotelWarehouse"])end}),
	DirectorCapability:new({name='Support-supply-Krasnodar-Center', mission='supply',template='SupplyConvoy', targetzone='Krasnodar-Center', type='surface'}),
	DirectorCapability:new({name='krasnodarp-supply-Echo', mission='supply',template='HeloSupplyTemplate', targetzone='Echo'})
})

zones.echo:addGroups({
	DirectorCapability:new({name='Echo-supply-Maykop', mission='supply',template='HeloSupplyTemplate', targetzone='Maykop'}),
	DirectorCapability:new({name='Echo-supply-Hady', mission='supply', template='HeloSupplyTemplate', targetzone='Hady'}),
	DirectorCapability:new({name='Echo-supply-Krasnodar-Pashkovsky', mission='supply', template='HeloSupplyTemplate', targetzone='Krasnodar-Pashkovsky'}),
	
})
zones.maykop:addGroups({
	DirectorCapability:new({name='Maykop-attack-Krasnodar-P', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Krasnodar-Pashkovsky'}),
	DirectorCapability:new({name='Maykop-attack-Charlie', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Charlie'}),
	DirectorCapability:new({name='Maykop-attack-Krasnodar-P-Plane', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Krasnodar-Pashkovsky', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Maykop-attack-krymsk-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Krymsk', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Maykop-patrol-sochi-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Sochi', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Maykop-patrol-Krymsk-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Krymsk', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Maykop-attack-Anapa-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Anapa', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Maykop-supply-Krasnodar-P', mission='supply',template='HeloSupplyTemplate', targetzone='Krasnodar-Pashkovsky'}),
	DirectorCapability:new({name='Maykop-supply-Krasnodar-C', mission='supply',template='HeloSupplyTemplate', targetzone='Krasnodar-Center'}),
	DirectorCapability:new({name='Maykop-supply-Echo', mission='supply',template='HeloSupplyTemplate', targetzone='Echo'}),
	DirectorCapability:new({name='Maykop-supply-Charlie', mission='supply',template='HeloSupplyTemplate', targetzone='Charlie'}),
	DirectorCapability:new({name='Maykop-supply-Delta', mission='supply',template='HeloSupplyTemplate', targetzone='Delta'}),
	DirectorCapability:new({name='Maykop-supply-Foxtrot', mission='supply',template='HeloSupplyTemplate', targetzone='Foxtrot'}),
	DirectorCapability:new({name='Maykop-supply-Bravo', mission='supply',template='HeloSupplyTemplate', targetzone='Bravo'}),
	DirectorCapability:new({name='Maykop-supply-Sochi', mission='supply',template='PlaneSupplyTemplate', targetzone='Sochi'}),
	DirectorCapability:new({name='Maykop-supply-SAM-Delta', mission='supply',template='SupplyConvoy', targetzone='SAM-Delta', type='surface'}),
	DirectorCapability:new({name='Maykop-supply-Mineralnye', mission='supply',template='PlaneSupplyTemplate', targetzone='Mineralnye'}),
	DirectorCapability:new({name='Maykop-supply-Hady', mission='supply', template='HeloSupplyTemplate', targetzone='Hady'}),
	DirectorCapability:new({name='Maykop-supply-Mezmay', mission='supply', template='HeloSupplyTemplate', targetzone='Mezmay'}),
})


zones.foxtrot:addGroups({
	DirectorCapability:new({name='Foxtrot-supply-Maykop', mission='supply',template='HeloSupplyTemplate', targetzone='Maykop'}),
	DirectorCapability:new({name='Foxtrot-supply-Golf', mission='supply',template='HeloSupplyTemplate', targetzone='Golf'}),
	DirectorCapability:new({name='Foxtrot-supply-Mezmay', mission='supply', template='HeloSupplyTemplate', targetzone='Mezmay'}),
	DirectorCapability:new({name='Foxtrot-attack-Golf', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Maykop'}),
	GroupCommander:new({name='Foxtrot-attack-Maykop-Arty', mission='attack', targetzone='Maykop',type ='surface', FixedArty = true, SetActiveMission = true}),

})
zones.golf:addGroups({
	DirectorCapability:new({name='Golf-supply-Foxtrot', mission='supply',template='HeloSupplyTemplate', targetzone='Foxtrot'}),
	DirectorCapability:new({name='Golf-supply-Hotel', mission='supply',template='HeloSupplyTemplate', targetzone='Hotel'}),
	DirectorCapability:new({name='Golf-supply-Hurzuk', mission='supply', template='HeloSupplyTemplate', targetzone='Hurzuk'}),
	DirectorCapability:new({name='Golf-supply-RiverSide', mission='supply', template='HeloSupplyTemplate', targetzone='RiverSide'}),
})
zones.hotel:addGroups({
	DirectorCapability:new({name='Hotel-supply-Golf', mission='supply',template='HeloSupplyTemplate', targetzone='Golf'}),
	DirectorCapability:new({name='Hotel-supply-Mineralnye', mission='supply', template='HeloSupplyTemplate', targetzone='Mineralnye'}),
	DirectorCapability:new({name='Hotel-supply-Luna', mission='supply', template='HeloSupplyTemplate', targetzone='Luna'}),
})
zones.mozdok:addGroups({
	DirectorCapability:new({name='mozdok-attack-mineralnye-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Mineralnye'}),
	DirectorCapability:new({name='mozdok-attack-mineralnye-Runwaystrike', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Mineralnye', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='mozdok-attack-nalchik-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Nalchik'}),
	DirectorCapability:new({name='Mozdok-attack-beslan-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Beslan', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mozdok-patrol-Mineralnye-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Mineralnye', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mozdok-patrol-Khashuri-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Khashuri', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mozdok-patrol-Kvomo-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Kvomo', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mozdok-patrol-Digora-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Digora', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mozdok-patrol-Terek-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Terek', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mozdok-attack-Maykop-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Mineralnye', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mozdok-supply-Nalchik', mission='supply', template='PlaneSupplyTemplate', targetzone='Nalchik'}),
	DirectorCapability:new({name='Mozdok-supply-Beslan', mission='supply', template='PlaneSupplyTemplate', targetzone='Beslan'}),
	DirectorCapability:new({name='Mozdok-supply-Mineralnye', mission='supply',template='PlaneSupplyTemplate', targetzone='Mineralnye'}),
	DirectorCapability:new({name='Mozdok-supply-Novopavlo', mission='supply', template='HeloSupplyTemplate', targetzone='Novopavlo'}),
	DirectorCapability:new({name='Mozdok-supply-Terek', mission='supply', template='HeloSupplyTemplate', targetzone='Terek'}),
	DirectorCapability:new({name='Mozdok-Support-SAM-Kilo', mission='supply', template='SupplyConvoy', targetzone='SAM-Kilo', type='surface', condition = function(self) return not (self.side == 1 and CustomFlags["SamKiloWarehouse"])end})
})

zones.nalchik:addGroups({
	DirectorCapability:new({name='nalchik-supply-mozdok', mission='supply', template='PlaneSupplyTemplate', targetzone='Mozdok'}),
	DirectorCapability:new({name='Nalchik-Attack-Kutaisi-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Kutaisi', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Nalshik-attack-minieralnye-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Mineralnye', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Nalchik-supply-Beslan', mission='supply', template='PlaneSupplyTemplate', targetzone='Beslan'}),
	DirectorCapability:new({name='nalchik-supply-Mineralnye', mission='supply', template='PlaneSupplyTemplate', targetzone='Mineralnye'}),
	DirectorCapability:new({name='Nalchik-supply-Novopavlo', mission='supply', template='HeloSupplyTemplate', targetzone='Novopavlo'}),
	DirectorCapability:new({name='Nalchik-supply-Terek', mission='supply', template='HeloSupplyTemplate', targetzone='Terek'}),
	DirectorCapability:new({name='Nalchik-supply-Tyra', mission='supply', template='HeloSupplyTemplate', targetzone='Tyra'}),
	DirectorCapability:new({name='Nalchik-supply-ZHemtala', mission='supply', template='HeloSupplyTemplate', targetzone='ZHemtala'}),
	DirectorCapability:new({name='Nalchik-patrol-Ambrolauri-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Ambrolauri', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Nalchik-patrol-Chiora-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Chiora', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Nalchik-patrol-Sachhere-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Sachhere', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Nalchik-patrol-ZHemtala-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='ZHemtala', Altitude = CapAltitude()}),
	GroupCommander:new({name='Nalchik-attack-Mineralnye-Arty', mission='attack', targetzone='Mineralnye', type='surface', FixedArty = true, SetActiveMission = true}),
	GroupCommander:new({name='Nalchik-attack-Mozdok-Arty', mission='attack', targetzone='Mozdok', type='surface', FixedArty = true, SetActiveMission = true}),
	DirectorCapability:new({name='Nalchik-attack-Beslan-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Beslan', type='surface', SetActiveMission = true}),

})
zones.beslan:addGroups({
	DirectorCapability:new({name='Beslan-patrol-beslan', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Beslan', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Beslan-attack-mozdok', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Mozdok', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Beslan-attack-Mineralnye', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Mineralnye', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Beslan-attack-Nalchik', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Nalchik', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Beslan-supply-juliett', mission='supply', template='HeloSupplyTemplate', targetzone='Juliett'}),
	DirectorCapability:new({name='Beslan-supply-Mozdok', mission='supply', template='HeloSupplyTemplate', targetzone='Mozdok'}),
	DirectorCapability:new({name='Beslan-supply-Digora', mission='supply', template='HeloSupplyTemplate', targetzone='Digora'}),
	DirectorCapability:new({name='Beslan-supply-Guso', mission='supply', template='HeloSupplyTemplate', targetzone='Guso', Altitude = 10000, AltitudeType = "BARO", DescentStartDistanceNm = 2.5}),
	DirectorCapability:new({name='Beslan-supply-Terek', mission='supply', template='HeloSupplyTemplate', targetzone='Terek'}),
	DirectorCapability:new({name='Beslan-attack-Tbilisi', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Tbilisi', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Beslan-patrol-Kilo', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Kilo', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Beslan-patrol-Juliett', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Juliett', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Beslan-patrol-Karaleti-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Karaleti', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Beslan-patrol-Guso-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Guso', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Beslan-patrol-Lima-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Lima', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Beslan-attack-Terek-Arty', mission='attack', template='ArtilleryConvoyShort', MissionType='ARTY', targetzone='Terek', type='surface', SetActiveMission = true}),

})
zones.juliett:addGroups({
	DirectorCapability:new({name='Juliet-supply-Kilo', mission='supply', template='HeloSupplyTemplate', targetzone='Kilo'}),
	DirectorCapability:new({name='Juliet-supply-Beslan', mission='supply', template='HeloSupplyTemplate', targetzone='Beslan'}),
	DirectorCapability:new({name='Juliett-supply-Guso', mission='supply', template='HeloSupplyTemplate', targetzone='Guso', Altitude = 11500, AltitudeType = "BARO", DescentStartDistanceNm = 5}),
	DirectorCapability:new({name='Juliet-attack-Beslan', mission='attack', template='AttackConvoy', targetzone='Beslan', type='surface'}),
})
zones.kilo:addGroups({
	DirectorCapability:new({name='Kilo-supply-Lima', mission='supply', template='HeloSupplyTemplate', targetzone='Lima'}),
	DirectorCapability:new({name='Kilo-attack-Juliet-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Juliett'}),
	DirectorCapability:new({name='Kilo-supply-Juliet', mission='supply', template='HeloSupplyTemplate', targetzone='Juliett'}),
	DirectorCapability:new({name='Kilo-supply-Guso', mission='supply', template='HeloSupplyTemplate', targetzone='Guso', Altitude = 13500, AltitudeType = "BARO", DescentStartDistanceNm = 7.5}),
	DirectorCapability:new({name='Kilo-supply-Karaleti', mission='supply', template='HeloSupplyTemplate', targetzone='Karaleti'}),
	DirectorCapability:new({name='Kilo-supply-Kvomo', mission='supply', template='HeloSupplyTemplate', targetzone='Kvomo', Altitude = 9000, AltitudeType = "BARO", DescentStartDistanceNm = 5}),
})
zones.lima:addGroups({
	DirectorCapability:new({name='Lima-supply-Tbilisi', mission='supply', template='HeloSupplyTemplate', targetzone='Tbilisi'}),
	DirectorCapability:new({name='Lima-supply-Karaleti', mission='supply', template='HeloSupplyTemplate', targetzone='Karaleti'}),
	DirectorCapability:new({name='Lima-supply-Kilo', mission='supply', template='HeloSupplyTemplate', targetzone='Kilo'}),
})
zones.mineralnye:addGroups({
	DirectorCapability:new({name='Mineralnye-supply-SAM-Juliett', mission='supply',template='SupplyConvoy', targetzone='SAM-Juliett', type='surface', condition = function(self) return not (self.side == 1 and CustomFlags["SamJuliettWarehouse"])end}),
	DirectorCapability:new({name='Mineralnye-patrol-Maykop-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Maykop', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mineralnye-patrol-Revari-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Revari', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mineralnye-patrol-Isunderi-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Isunderi', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mineralnye-patrol-Chukuli-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Chukuli', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mineralnye-patrol-Tyrini-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Tyrini', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mineralnye-Attack-Maykop-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Maykop', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mineralnye-Attack-Maykop-RunwayStrike', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Maykop', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='Mineralnye-supply-Hotel', mission='supply', template='HeloSupplyTemplate', targetzone='Hotel'}),
	DirectorCapability:new({name='Mineralnye-supply-Maykop', mission='supply', template='PlaneSupplyTemplate', targetzone='Maykop'}),
	DirectorCapability:new({name='Mineralnye-supply-Mozdok', mission='supply',template='PlaneSupplyTemplate', targetzone='Mozdok'}),
	DirectorCapability:new({name='Mineralnye-supply-Nalchik', mission='supply',template='PlaneSupplyTemplate', targetzone='Nalchik'}),
	DirectorCapability:new({name='Mineralnye-supply-Novopavlo', mission='supply', template='HeloSupplyTemplate', targetzone='Novopavlo'}),
	DirectorCapability:new({name='Mineralnye-supply-Luna', mission='supply', template='HeloSupplyTemplate', targetzone='Luna'}),
})
zones.tbilisi:addGroups({
	DirectorCapability:new({name='tbilisi-supply-Soganlug', mission='supply', template='HeloSupplyTemplate', targetzone='Soganlug', condition = function(self) return self.side ~= 1 or not CustomFlags["StrikeVaziani"] end}),
	DirectorCapability:new({name='tbilisi-supply-Vaziani', mission='supply', template='HeloSupplyTemplate', targetzone='Vaziani', condition = function(self) return self.side ~= 1 or not CustomFlags["StrikeVaziani"] end}),
	DirectorCapability:new({name='Tbilisi-supply-Lima', mission='supply', template='HeloSupplyTemplate', targetzone='Lima', condition = function(self) return self.side ~= 1 or not CustomFlags["StrikeVaziani"] end}),
	DirectorCapability:new({name='Tbilisi-Patrol-Nalchik', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Nalchik', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-Revari-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Revari', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-Isunderi-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Isunderi', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-Chukuli-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Chukuli', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-Tyrini-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Tyrini', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-Ambrolauri-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Ambrolauri', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-Chiora-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Chiora', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-Sachhere-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Sachhere', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-Khashuri-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Khashuri', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-Kvomo-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Kvomo', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-Karaleti-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Karaleti', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-Guso-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Guso', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-Digora-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Digora', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-ZHemtala-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='ZHemtala', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-Terek-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Terek', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-Juliett-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Juliett', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-Kilo-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Kilo', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-patrol-Lima-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Lima', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tbilisi-attack-Juliett-Sead', mission='attack', template='SeadPlaneTemplate', MissionType='SEAD', targetzone='Juliett', Altitude = SeadAltitude()}),
	DirectorCapability:new({name='Tbilisi-supply-Kutaisi', mission='supply',template='PlaneSupplyTemplate', targetzone='Kutaisi', Altitude = CapAltitude()}),

})
zones.soganlug:addGroups({
	DirectorCapability:new({name='Soganlug-supply-Tbilisi', mission='supply', template='HeloSupplyTemplate', targetzone='Tbilisi', condition = function(self) return self.side ~= 1 or not CustomFlags["StrikeVaziani"] end}),
})
zones.vaziani:addGroups({
	DirectorCapability:new({name='vaziani-supply-Kilo', mission='supply',template='HeloSupplyTemplate', targetzone='Kilo', condition = function(self) return self.side ~= 1 or not CustomFlags["StrikeVaziani"] end}),
	DirectorCapability:new({name='vaziani-supply-Lima', mission='supply', template='HeloSupplyTemplate', targetzone='Lima', condition = function(self) return self.side ~= 1 or not CustomFlags["StrikeVaziani"] end}),
	DirectorCapability:new({name='vaziani-supply-Soganlug', mission='supply',template='HeloSupplyTemplate', targetzone='Soganlug', condition = function(self) return self.side ~= 1 or not CustomFlags["StrikeVaziani"] end}),
	DirectorCapability:new({name='vaziani-supply-Tbilisi', mission='supply',template='HeloSupplyTemplate', targetzone='Tbilisi', condition = function(self) return self.side ~= 1 or not CustomFlags["StrikeVaziani"] end}),
	DirectorCapability:new({name='vaziani-supply-SAM-Lima', mission='supply', template='HeloSupplyTemplate', targetzone='SAM-Lima', condition = function(self) return self.side ~= 1 or not CustomFlags["StrikeVaziani"] end}),
	DirectorCapability:new({name='vaziani-supply-SAM-Mike', mission='supply', template='HeloSupplyTemplate', targetzone='SAM-Mike', condition = function(self) return self.side ~= 1 or not CustomFlags["StrikeVaziani"] end}),
	DirectorCapability:new({name='vaziani-attack-Kilo-Helo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Kilo'}),
	DirectorCapability:new({name='vaziani-attack-Lima-Helo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Lima'}),
	DirectorCapability:new({name='vaziani-attack-Soganlug', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Soganlug'}),
	DirectorCapability:new({name='vaziani-attack-Tbilisi-2', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Tbilisi'}),
	DirectorCapability:new({name='vaziani-attack-Kilo-Plane', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Kilo', Altitude = CapAltitude()}),
	DirectorCapability:new({name='vaziani-patrol-Beslan', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Beslan', Altitude = CapAltitude()}),
	DirectorCapability:new({name='vaziani-patrol-Tbilisi', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Tbilisi', Altitude = CapAltitude()}),
	DirectorCapability:new({name='vaziani-attack-Beslan', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Beslan', Altitude = CasAltitude()}),
	DirectorCapability:new({name='vaziani-attack-Juliett', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Juliett', Altitude = CasAltitude()}),
	DirectorCapability:new({name='vaziani-attack-Tbilisi', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Tbilisi'}),


})

zones.tyrini:addGroups({
	DirectorCapability:new({name='Tyrini-supply-Kutaisi', mission='supply', template='HeloSupplyTemplate', targetzone='Kutaisi'}),
	DirectorCapability:new({name='Tyrini-supply-Ambrolauri', mission='supply', template='HeloSupplyTemplate', targetzone='Ambrolauri'}),
	DirectorCapability:new({name='Tyrini-supply-Khashuri', mission='supply', template='HeloSupplyTemplate', targetzone='Khashuri'}),
	DirectorCapability:new({name='Tyrini-supply-Sachhere', mission='supply', template='HeloSupplyTemplate', targetzone='Sachhere'}),
	DirectorCapability:new({name='Tyrini-attack-Kutaisi-Arty', mission='attack', template='ArtilleryConvoyLong', MissionType='ARTY', targetzone='Kutaisi', type='surface', SetActiveMission = true}),
})
zones.isunderi:addGroups({
	DirectorCapability:new({name='Isunderi-supply-Kutaisi', mission='supply', template='HeloSupplyTemplate', targetzone='Kutaisi'}),
	DirectorCapability:new({name='Isunderi-supply-InsurgentCamp', mission='supply', template='HeloSupplyTemplate', targetzone='InsurgentCamp'}),
	DirectorCapability:new({name='Isunderi-supply-Ambrolauri', mission='supply', template='HeloSupplyTemplate', targetzone='Ambrolauri'}),
	DirectorCapability:new({name='Isunderi-supply-Chukuli', mission='supply', template='HeloSupplyTemplate', targetzone='Chukuli'}),
	DirectorCapability:new({name='Isunderi-supply-Revari', mission='supply', template='HeloSupplyTemplate', targetzone='Revari', Altitude = 10000, AltitudeType = "BARO", DescentStartDistanceNm = 4.5}),
	DirectorCapability:new({name='Isunderi-attack-Ambrolauri-Arty', mission='attack', template='ArtilleryConvoyShort', MissionType='ARTY', targetzone='Ambrolauri', type='surface', SetActiveMission = true}),
})
zones.ambrolauri:addGroups({
	DirectorCapability:new({name='Ambrolauri-supply-Isunderi', mission='supply', template='HeloSupplyTemplate', targetzone='Isunderi'}),
	DirectorCapability:new({name='Ambrolauri-supply-Tyrini', mission='supply', template='HeloSupplyTemplate', targetzone='Tyrini'}),
	DirectorCapability:new({name='Ambrolauri-supply-Chiora', mission='supply', template='HeloSupplyTemplate', targetzone='Chiora', Altitude = 12500, AltitudeType = "BARO", DescentStartDistanceNm = 4.5}),
	DirectorCapability:new({name='Ambrolauri-supply-Chukuli', mission='supply', template='HeloSupplyTemplate', targetzone='Chukuli'}),
	DirectorCapability:new({name='Ambrolauri-supply-Kvomo', mission='supply', template='HeloSupplyTemplate', targetzone='Kvomo', Altitude = 10000, AltitudeType = "BARO", DescentStartDistanceNm = 5.5}),
	DirectorCapability:new({name='Ambrolauri-supply-Sachhere', mission='supply', template='HeloSupplyTemplate', targetzone='Sachhere'}),
})
zones.karaleti:addGroups({
	DirectorCapability:new({name='Karaleti-supply-Lima', mission='supply', template='HeloSupplyTemplate', targetzone='Lima'}),
	DirectorCapability:new({name='Karaleti-supply-Kilo', mission='supply', template='HeloSupplyTemplate', targetzone='Kilo'}),
	DirectorCapability:new({name='Karaleti-supply-Khashuri', mission='supply', template='HeloSupplyTemplate', targetzone='Khashuri'}),
	DirectorCapability:new({name='Karaleti-supply-Kvomo', mission='supply', template='HeloSupplyTemplate', targetzone='Kvomo'}),
	DirectorCapability:new({name='Karaleti-supply-Sachhere', mission='supply', template='HeloSupplyTemplate', targetzone='Sachhere'}),
	DirectorCapability:new({name='Karaleti-attack-Kvomo-Arty', mission='attack', template='ArtilleryConvoyShort', MissionType='ARTY', targetzone='Kvomo', type='surface', SetActiveMission = true}),
})
zones.kvomo:addGroups({
	DirectorCapability:new({name='Kvomo-supply-Karaleti', mission='supply', template='HeloSupplyTemplate', targetzone='Karaleti'}),
	DirectorCapability:new({name='Kvomo-supply-Ambrolauri', mission='supply', template='HeloSupplyTemplate', targetzone='Ambrolauri', Altitude = 10000, AltitudeType = "BARO", DescentStartDistanceNm = 9}),
	DirectorCapability:new({name='Kvomo-supply-Kilo', mission='supply', template='HeloSupplyTemplate', targetzone='Kilo', Altitude = 9000, AltitudeType = "BARO", DescentStartDistanceNm = 4.5}),
	DirectorCapability:new({name='Kvomo-supply-Chiora', mission='supply', template='HeloSupplyTemplate', targetzone='Chiora', Altitude = 11500, AltitudeType = "BARO", DescentStartDistanceNm = 7.5}),
	DirectorCapability:new({name='Kvomo-supply-Guso', mission='supply', template='HeloSupplyTemplate', targetzone='Guso', Altitude = 12000, AltitudeType = "BARO", DescentStartDistanceNm = 4.5}),
	DirectorCapability:new({name='Kvomo-supply-Sachhere', mission='supply', template='HeloSupplyTemplate', targetzone='Sachhere'}),
	DirectorCapability:new({name='Kvomo-attack-Karaleti-Arty', mission='attack', template='ArtilleryConvoyShort', MissionType='ARTY', targetzone='Karaleti', type='surface', SetActiveMission = true}),
})
zones.guso:addGroups({
	DirectorCapability:new({name='Guso-supply-Kvomo', mission='supply', template='HeloSupplyTemplate', targetzone='Kvomo', Altitude = 12000, AltitudeType = "BARO", DescentStartDistanceNm = 5}),
	DirectorCapability:new({name='Guso-supply-Juliett', mission='supply', template='HeloSupplyTemplate', targetzone='Juliett', Altitude = 11500, AltitudeType = "BARO", DescentStartDistanceNm = 3}),
	DirectorCapability:new({name='Guso-supply-Kilo', mission='supply', template='HeloSupplyTemplate', targetzone='Kilo', Altitude = 13500, AltitudeType = "BARO", DescentStartDistanceNm = 10}),
	DirectorCapability:new({name='Guso-supply-Beslan', mission='supply', template='HeloSupplyTemplate', targetzone='Beslan', Altitude = 10000, AltitudeType = "BARO", DescentStartDistanceNm = 10}),
	DirectorCapability:new({name='Guso-supply-Chiora', mission='supply', template='HeloSupplyTemplate', targetzone='Chiora'}),
	DirectorCapability:new({name='Guso-supply-Digora', mission='supply', template='HeloSupplyTemplate', targetzone='Digora'}),
	DirectorCapability:new({name='Guso-supply-ZHemtala', mission='supply', template='HeloSupplyTemplate', targetzone='ZHemtala', Altitude = 10000, AltitudeType = "BARO", DescentStartDistanceNm = 10}),
})
zones.digora:addGroups({
	DirectorCapability:new({name='Digora-supply-Guso', mission='supply', template='HeloSupplyTemplate', targetzone='Guso'}),
	DirectorCapability:new({name='Digora-supply-Beslan', mission='supply', template='HeloSupplyTemplate', targetzone='Beslan'}),
	DirectorCapability:new({name='Digora-supply-ZHemtala', mission='supply', template='HeloSupplyTemplate', targetzone='ZHemtala'}),
})
zones.zhemtala:addGroups({
	DirectorCapability:new({name='ZHemtala-supply-Nalchik', mission='supply', template='HeloSupplyTemplate', targetzone='Nalchik'}),
	DirectorCapability:new({name='ZHemtala-supply-Guso', mission='supply', template='HeloSupplyTemplate', targetzone='Guso', Altitude = 10000, AltitudeType = "BARO", DescentStartDistanceNm = 3}),
	DirectorCapability:new({name='ZHemtala-supply-Digora', mission='supply', template='HeloSupplyTemplate', targetzone='Digora'}),
	DirectorCapability:new({name='ZHemtala-supply-Tyra', mission='supply', template='HeloSupplyTemplate', targetzone='Tyra'}),
})
zones.terek:addGroups({
	DirectorCapability:new({name='Terek-supply-Nalchik', mission='supply', template='HeloSupplyTemplate', targetzone='Nalchik'}),
	DirectorCapability:new({name='Terek-supply-Beslan', mission='supply', template='HeloSupplyTemplate', targetzone='Beslan'}),
	DirectorCapability:new({name='Terek-supply-Mozdok', mission='supply', template='HeloSupplyTemplate', targetzone='Mozdok'}),
	DirectorCapability:new({name='Terek-attack-Beslan-Arty', mission='attack', template='ArtilleryConvoyShort', MissionType='ARTY', targetzone='Beslan', type='surface', SetActiveMission = true}),
})
zones.revari:addGroups({
	DirectorCapability:new({name='Revari-supply-India', mission='supply', template='HeloSupplyTemplate', targetzone='India'}),
	DirectorCapability:new({name='Revari-supply-Isunderi', mission='supply', template='HeloSupplyTemplate', targetzone='Isunderi', Altitude = 10000, AltitudeType = "BARO", DescentStartDistanceNm = 5}),
	DirectorCapability:new({name='Revari-supply-Chukuli', mission='supply', template='HeloSupplyTemplate', targetzone='Chukuli', Altitude = 12000, AltitudeType = "BARO", DescentStartDistanceNm = 7}),
	DirectorCapability:new({name='Revari-supply-Hurzuk', mission='supply', template='HeloSupplyTemplate', targetzone='Hurzuk'}),
})
zones.chukuli:addGroups({
	DirectorCapability:new({name='Chukuli-supply-Isunderi', mission='supply', template='HeloSupplyTemplate', targetzone='Isunderi', Altitude = 1500}),
	DirectorCapability:new({name='Chukuli-supply-Ambrolauri', mission='supply', template='HeloSupplyTemplate', targetzone='Ambrolauri'}),
	DirectorCapability:new({name='Chukuli-supply-Revari', mission='supply', template='HeloSupplyTemplate', targetzone='Revari', Altitude = 11500, AltitudeType = "BARO", DescentStartDistanceNm = 3}),
	DirectorCapability:new({name='Chukuli-supply-Chiora', mission='supply', template='HeloSupplyTemplate', targetzone='Chiora', Altitude = 10500, AltitudeType = "BARO", DescentStartDistanceNm = 5}),
	DirectorCapability:new({name='Chukuli-supply-Tyra', mission='supply', template='HeloSupplyTemplate', targetzone='Tyra', Altitude = 15500, AltitudeType = "BARO", DescentStartDistanceNm = 5.5}),
})
zones.chiora:addGroups({
	DirectorCapability:new({name='Chiora-supply-Chukuli', mission='supply', template='HeloSupplyTemplate', targetzone='Chukuli', Altitude = 10500, AltitudeType = "BARO", DescentStartDistanceNm = 7.5}),
	DirectorCapability:new({name='Chiora-supply-Guso', mission='supply', template='HeloSupplyTemplate', targetzone='Guso'}),
	DirectorCapability:new({name='Chiora-supply-Ambrolauri', mission='supply', template='HeloSupplyTemplate', targetzone='Ambrolauri', Altitude = 12500, AltitudeType = "BARO", DescentStartDistanceNm = 8}),
	DirectorCapability:new({name='Chiora-supply-Kvomo', mission='supply', template='HeloSupplyTemplate', targetzone='Kvomo', Altitude = 11500, AltitudeType = "BARO", DescentStartDistanceNm = 5.5}),
})
zones.hurzuk:addGroups({
	DirectorCapability:new({name='Hurzuk-supply-Revari', mission='supply', template='HeloSupplyTemplate', targetzone='Revari'}),
	DirectorCapability:new({name='Hurzuk-supply-Golf', mission='supply', template='HeloSupplyTemplate', targetzone='Golf'}),
	DirectorCapability:new({name='Hurzuk-supply-Luna', mission='supply', template='HeloSupplyTemplate', targetzone='Luna'}),
	DirectorCapability:new({name='Hurzuk-supply-Tyra', mission='supply', template='HeloSupplyTemplate', targetzone='Tyra'}),
})
zones.riverside:addGroups({
	DirectorCapability:new({name='RiverSide-supply-Golf', mission='supply', template='HeloSupplyTemplate', targetzone='Golf'}),
	DirectorCapability:new({name='RiverSide-supply-Gudauta', mission='supply', template='HeloSupplyTemplate', targetzone='Gudauta'}),
})
zones.luna:addGroups({
	DirectorCapability:new({name='Luna-supply-Hotel', mission='supply', template='HeloSupplyTemplate', targetzone='Hotel'}),
	DirectorCapability:new({name='Luna-supply-Mineralnye', mission='supply', template='HeloSupplyTemplate', targetzone='Mineralnye'}),
	DirectorCapability:new({name='Luna-supply-Hurzuk', mission='supply', template='HeloSupplyTemplate', targetzone='Hurzuk'}),
	DirectorCapability:new({name='Luna-supply-Tyra', mission='supply', template='HeloSupplyTemplate', targetzone='Tyra'}),
})
zones.tyra:addGroups({
	DirectorCapability:new({name='Tyra-supply-Nalchik', mission='supply', template='HeloSupplyTemplate', targetzone='Nalchik'}),
	DirectorCapability:new({name='Tyra-supply-Hurzuk', mission='supply', template='HeloSupplyTemplate', targetzone='Hurzuk'}),
	DirectorCapability:new({name='Tyra-supply-Luna', mission='supply', template='HeloSupplyTemplate', targetzone='Luna'}),
	DirectorCapability:new({name='Tyra-supply-Chukuli', mission='supply', template='HeloSupplyTemplate', targetzone='Chukuli'}),
	DirectorCapability:new({name='Tyra-supply-ZHemtala', mission='supply', template='HeloSupplyTemplate', targetzone='ZHemtala'}),
})
zones.mezmay:addGroups({
	DirectorCapability:new({name='Mezmay-supply-Delta', mission='supply', template='HeloSupplyTemplate', targetzone='Delta'}),
	DirectorCapability:new({name='Mezmay-supply-Charlie', mission='supply', template='HeloSupplyTemplate', targetzone='Charlie'}),
	DirectorCapability:new({name='Mezmay-supply-Maykop', mission='supply', template='HeloSupplyTemplate', targetzone='Maykop'}),
	DirectorCapability:new({name='Mezmay-supply-Foxtrot', mission='supply', template='HeloSupplyTemplate', targetzone='Foxtrot'}),
	DirectorCapability:new({name='Mezmay-supply-Sochi', mission='supply', template='HeloSupplyTemplate', targetzone='Sochi'}),
	DirectorCapability:new({name='Mezmay-supply-Hady', mission='supply', template='HeloSupplyTemplate', targetzone='Hady'}),
	DirectorCapability:new({name='Mezmay-attack-Maykop-Arty', mission='attack', template='ArtilleryConvoyLong', MissionType='ARTY', targetzone='Maykop', type='surface', SetActiveMission = true}),
})
zones.hady:addGroups({
	DirectorCapability:new({name='Hady-supply-Mezmay', mission='supply', template='HeloSupplyTemplate', targetzone='Mezmay'}),
	DirectorCapability:new({name='Hady-supply-Echo', mission='supply', template='HeloSupplyTemplate', targetzone='Echo'}),
	DirectorCapability:new({name='Hady-supply-Maykop', mission='supply', template='HeloSupplyTemplate', targetzone='Maykop'}),
	DirectorCapability:new({name='Hady-supply-Charlie', mission='supply', template='HeloSupplyTemplate', targetzone='Charlie'}),
	DirectorCapability:new({name='Hady-supply-Bravo', mission='supply', template='HeloSupplyTemplate', targetzone='Bravo'}),
	DirectorCapability:new({name='Hady-attack-Charlie-Arty', mission='attack', template='ArtilleryConvoyShort', MissionType='ARTY', targetzone='Charlie', type='surface', SetActiveMission = true}),
})
zones.holmskiy:addGroups({
	DirectorCapability:new({name='Holmskiy-supply-Gelendzhik', mission='supply', template='HeloSupplyTemplate', targetzone='Gelendzhik'}),
	DirectorCapability:new({name='Holmskiy-supply-Novorossiysk', mission='supply', template='HeloSupplyTemplate', targetzone='Novorossiysk'}),
	DirectorCapability:new({name='Holmskiy-supply-Krymsk', mission='supply', template='HeloSupplyTemplate', targetzone='Krymsk'}),
	DirectorCapability:new({name='Holmskiy-supply-TankFactory', mission='supply', template='HeloSupplyTemplate', targetzone='TankFactory'}),
	DirectorCapability:new({name='Holmskiy-attack-Krymsk-Arty', mission='attack', template='ArtilleryConvoyShort', MissionType='ARTY', targetzone='Krymsk', type='surface', SetActiveMission = true}),
})
zones.anastasia:addGroups({
	DirectorCapability:new({name='Anastasia-supply-Anapa', mission='supply', template='HeloSupplyTemplate', targetzone='Anapa'}),
	DirectorCapability:new({name='Anastasia-supply-Krymsk', mission='supply', template='HeloSupplyTemplate', targetzone='Krymsk'}),
	DirectorCapability:new({name='Anastasia-supply-Alpha', mission='supply', template='HeloSupplyTemplate', targetzone='Alpha'}),
})
zones.khashuri:addGroups({
	DirectorCapability:new({name='Khashuri-supply-Tyrini', mission='supply', template='HeloSupplyTemplate', targetzone='Tyrini'}),
	DirectorCapability:new({name='Khashuri-supply-Karaleti', mission='supply', template='HeloSupplyTemplate', targetzone='Karaleti'}),
	DirectorCapability:new({name='Khashuri-supply-Sachhere', mission='supply', template='HeloSupplyTemplate', targetzone='Sachhere'}),
	DirectorCapability:new({name='Khashuri-attack-Karaleti-Arty', mission='attack', template='ArtilleryConvoyShort', MissionType='ARTY', targetzone='Karaleti', type='surface', SetActiveMission = true}),
})
zones.sachhere:addGroups({
	DirectorCapability:new({name='Sachhere-supply-Ambrolauri', mission='supply', template='HeloSupplyTemplate', targetzone='Ambrolauri'}),
	DirectorCapability:new({name='Sachhere-supply-Tyrini', mission='supply', template='HeloSupplyTemplate', targetzone='Tyrini'}),
	DirectorCapability:new({name='Sachhere-supply-Khashuri', mission='supply', template='HeloSupplyTemplate', targetzone='Khashuri'}),
	DirectorCapability:new({name='Sachhere-supply-Kvomo', mission='supply', template='HeloSupplyTemplate', targetzone='Kvomo'}),
	DirectorCapability:new({name='Sachhere-supply-Karaleti', mission='supply', template='HeloSupplyTemplate', targetzone='Karaleti'}),
	DirectorCapability:new({name='Sachhere-attack-Tyrini-Arty', mission='attack', template='ArtilleryConvoyShort', MissionType='ARTY', targetzone='Tyrini', type='surface', SetActiveMission = true}),
})

zones.novopavlo:addGroups({
	DirectorCapability:new({name='Novopavlo-supply-Mineralnye', mission='supply', template='HeloSupplyTemplate', targetzone='Mineralnye'}),
	DirectorCapability:new({name='Novopavlo-supply-Nalchik', mission='supply', template='HeloSupplyTemplate', targetzone='Nalchik'}),
	DirectorCapability:new({name='Novopavlo-supply-Mozdok', mission='supply', template='HeloSupplyTemplate', targetzone='Mozdok'}),
	DirectorCapability:new({name='Novopavlo-attack-Mineralnye-Arty', mission='attack', template='ArtilleryConvoyLong', MissionType='ARTY', targetzone='Mineralnye', type='surface', SetActiveMission = true}),
})

	local CarrierNavRefreshZones = {
		["Red Carrier"] = true,
		["Anapa"] = true,
		["Batumi"] = true,
		["Sochi"] = true,
		["Charlie"] = true,
		["Novorossiysk"] = true,
		["Sukhumi"] = true,
	}

function SpawnFriendlyAssets(changedZone)

	if GlobalSettings.pvpEnabled ~= true and not CustomFlags[1] then
		zones.hidden1:MakeRedZoneUpgraded()
		CustomFlags[1] = true
	end

	if GlobalSettings.pvpEnabled ~= true then
	if zones.hidden4.side == 1 and zones.hidden4.active then
		if zones.batumi.side == 2 and zones.india.side == 2 then
			zones.hidden4:DestroyHiddenZone()
		end
	elseif zones.hidden4.side == 0 and (
	(zones.batumi.side == 2 and zones.india.side ~= 2) or
	(zones.batumi.side ~= 2 and zones.india.side == 2) ) then
		zones.hidden4:MakeZoneRedAndUpgrade()
	end

	if zones.hidden5.side == 1 and zones.hidden5.active then
		if zones.sochi.side == 2 and zones.india.side == 2 then
			zones.hidden5:DestroyHiddenZone()
		end
	elseif zones.hidden5.side == 0 and (
	(zones.sochi.side == 2 and zones.india.side ~= 2) or
	(zones.sochi.side ~= 2 and zones.india.side == 2) ) then
		zones.hidden5:MakeZoneRedAndUpgrade()
	end
	if zones.hidden6.side == 1 and zones.hidden6.active then
		if zones.novorossiysk.side == 2 and zones.krasnodarp.side == 2 then
			zones.hidden6:DestroyHiddenZone()
		end
	elseif zones.hidden6.side == 0 and (
	(zones.novorossiysk.side == 2 and zones.krasnodarp.side ~= 2) or
	(zones.novorossiysk.side ~= 2 and zones.krasnodarp.side == 2) ) then
		zones.hidden6:MakeZoneRedAndUpgrade()
	end
	if zones.hidden7.side == 1 and zones.hidden7.active then
		if zones.krasnodarp.side == 2 and zones.hotel.side == 2 then
			zones.hidden7:DestroyHiddenZone()
		end
	elseif zones.hidden7.side == 0 and (
	(zones.krasnodarp.side == 2 and zones.hotel.side ~= 2) or
	(zones.krasnodarp.side ~= 2 and zones.hotel.side == 2) ) then
		zones.hidden7:MakeZoneRedAndUpgrade()
	end
	if not zones.insurgencygriddl22.isAwaken and zones.krymsk.side == 2 and not insurgencydl22campStarted then
		insurgencydl22campStarted = true
		timer.scheduleFunction(function()
			if GlobalSettings.pvpEnabled == true then return end
		zones.insurgencygriddl22:AwakenZoneAndUpgrade()
		trigger.action.outTextForCoalition(2, L10N:Get("CA_SETUP_INSURGENTS_DL22_INTEL"), 30)
		trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
		bc:addConnection("Krymsk", "Insurgency Grid DL22")
		bc:buildConnectionMap()
		bc:RefreshConnectionsLines("Krymsk")
		end, {}, timer.getTime() + math.random(5,30))
	end
	if not zones.insurgencygridmn47.isAwaken and zones.beslan.side == 2 and not insurgencymn47campStarted then
		insurgencymn47campStarted = true
		timer.scheduleFunction(function()
			if GlobalSettings.pvpEnabled == true then return end
		zones.insurgencygridmn47:AwakenZoneAndUpgrade()
		trigger.action.outTextForCoalition(2, L10N:Get("CA_SETUP_INSURGENTS_MN47_INTEL"), 30)
		trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
		bc:addConnection("Beslan", "Insurgency Grid MN47")
		bc:buildConnectionMap()
		bc:RefreshConnectionsLines("Beslan")
		end, {}, timer.getTime() + math.random(5,30))
	end
	if not zones.insurgencygridfj98.isAwaken and zones.golf.side == 2 and not insurgencyfj98campStarted then
		insurgencyfj98campStarted = true
		timer.scheduleFunction(function()
			if GlobalSettings.pvpEnabled == true then return end
		zones.insurgencygridfj98:AwakenZoneAndUpgrade()
		trigger.action.outTextForCoalition(2, L10N:Get("CA_SETUP_INSURGENTS_FJ98_INTEL"), 30)
		trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
		bc:addConnection("Golf", "Insurgency Grid FJ98")
		bc:buildConnectionMap()
		bc:RefreshConnectionsLines("Golf")
		end, {}, timer.getTime() + math.random(5,30))
	end
	if not zones.insurgencygridel70.isAwaken and zones.maykop.side == 2 and not insurgencyel70campStarted and not zones.samdelta.active then
		insurgencyel70campStarted = true
		timer.scheduleFunction(function()
			if GlobalSettings.pvpEnabled == true then return end
		zones.insurgencygridel70:AwakenZoneAndUpgrade()
		trigger.action.outTextForCoalition(2, L10N:Get("CA_SETUP_INSURGENTS_EL70_INTEL"), 30)
		trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
		bc:addConnection("Maykop", "Insurgency Grid EL70")
		bc:buildConnectionMap()
		bc:RefreshConnectionsLines("Maykop")
		end, {}, timer.getTime() + math.random(5,30))
	end
	end

	if zones.redcarrier.side == 0 then zones.redcarrier:disableZone(true) end

	if zones.redcarrier.side == 2 then zones.redcarrier:disableZone(true) end

	if Era == 'Vietnam' then return end

	local redCarrierBlue = not zones.redcarrier.active
	local Batumi = zones.batumi.side == 2
	local batumiCarrierUnlock = CustomFlags['StartNormalFalse'] == true and Batumi

	if (redCarrierBlue and (GlobalSettings.pvpEnabled ~= true or StartNormal)) or batumiCarrierUnlock then
		activateGroupIfNotActive('CVN-72')
		activateGroupIfNotActive('CVN-74')
		activateGroupIfNotActive('Tarawa')

		if not bc.carrierNavigation or not next(bc.carrierNavigation) then
			if batumiCarrierUnlock and (GlobalSettings.pvpEnabled == true or not redCarrierBlue) then
				bc:deployCarrierNavigationArea("CVN72_AREA_BATUMI")
			elseif CustomFlags['StartNormalFalse'] == true then
				bc:deployCarrierNavigationArea("CVN72_AREA_SOCHI", true)
			else
				bc:deployCarrierNavigationArea("CVN72_AREA_NOVOROSSIYSK")
			end
		end
	end

	if changedZone and not CarrierNavRefreshZones[changedZone] then return end

	if GlobalSettings.pvpEnabled == true or CustomFlags['StartNormalFalse'] == true then
		bc:setCarrierNavigationAutoRoute({})

		bc:setCarrierNavigationAreaAvailability({
			CVN72_AREA_BATUMI = redCarrierBlue or Batumi,

			CVN72_AREA_TRANSITION_1 = {
				available = redCarrierBlue,
				transit = true,
			},

			CVN72_AREA_TRANSITION_2 = {
				available = redCarrierBlue,
				transit = true,
			},

			CVN72_AREA_SOCHI = {
				available = redCarrierBlue,
				autoMove = false,
			},

			CVN72_AREA_CHARLIE = {
				available = redCarrierBlue and bc:getZoneByName("Charlie").side == 2,
				autoMove = false,
			},

			CVN72_AREA_NOVOROSSIYSK = {
				available = bc:getZoneByName("Anapa").side == 2,
				autoMove = false,
			},
		}, false)
	else
		bc:setCarrierNavigationAutoRoute({
			"CVN72_AREA_NOVOROSSIYSK",
			"CVN72_AREA_CHARLIE",
			"CVN72_AREA_SOCHI",
			"CVN72_AREA_BATUMI",
		})

		bc:setCarrierNavigationAreaAvailability({
			CVN72_AREA_NOVOROSSIYSK = {
				available = true,
				reverse = true,
			},
			CVN72_AREA_CHARLIE = {
				available = redCarrierBlue and bc:getZoneByName("Charlie").side == 2,
				autoMove = redCarrierBlue and bc:getZoneByName("Charlie").side == 2,
			},
			CVN72_AREA_SOCHI = {
				available = redCarrierBlue,
				autoMove = redCarrierBlue,
			},
			CVN72_AREA_BATUMI = {
				available = redCarrierBlue and bc:getZoneByName("Sukhumi").side == 2,
				via = { "CVN72_AREA_TRANSITION_2", "CVN72_AREA_TRANSITION_1" },
				viaFrom = "CVN72_AREA_SOCHI",
				autoMove = redCarrierBlue and bc:getZoneByName("Sukhumi").side == 2,
			},
			CVN72_AREA_TRANSITION_1 = {
				available = redCarrierBlue,
				transit = true,
			},
			CVN72_AREA_TRANSITION_2 = {
				available = redCarrierBlue,
				transit = true,
			},
		}, false)
	end
end





function checkAndDisableFriendlyZones()
end

for i,v in pairs(zones) do
	if GlobalSettings.pvpEnabled == true and v.industryCores then
		v:_cacheUpgradeStatics()
		local configuredCores = 0
		for _, name in ipairs(v._configuredStaticUpgrades) do
			if v.industryCores[name] then
				assert(v:_getTrackedStaticBaseName(name) == name, "PvP industry core geometry missing: " .. name)
				configuredCores = configuredCores + 1
			end
		end
		assert(configuredCores == Utils.getTableSize(v.industryCores), "PvP industry core is not configured: " .. v.zone)
	end
	bc:addZone(v)
end


missions = GlobalSettings.pvpEnabled ~= true and {
        ["Sochi"] = {	
        zone = "Sochi",
        missionGroup = "SochiEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Sochi"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Sochi"),
        TargetZone = "Delta",
        radius = 2500,
        MissionType = "Escort",
        flag = 001,
		ActivateZone = "hidden"
    },
        ["Delta"] = {
        zone = "Delta",
        missionGroup = "DeltaEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Delta"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Delta"),
        TargetZone = "Charlie",
        radius = 2500,
        MissionType = "Escort",
        flag = 101,
		ActivateZone = "hidden2"
    },
        ["Charlie"] = {	
        zone = "Charlie",
        missionGroup = "CharlieEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Charlie"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Charlie"),
        TargetZone = "Bravo",
        radius = 2500,
        MissionType = "Escort",
        flag = 111,
		ActivateZone = "hidden3"
    },
        ["Bravo"] = {
        zone = "Bravo",
        missionGroup = "BravoEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Bravo"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Bravo"),
        TargetZone = "Gelendzhik",
        radius = 2500,
        MissionType = "Escort",
        flag = 111,
		ActivateZone = "hidden8"
    },
} or {}

bc:addConnection("Batumi","Kobuleti")
bc:addConnection("Kobuleti","SAM-India")
bc:addConnection("Kobuleti","Senaki")

bc:addConnection("Senaki","Kutaisi")
bc:addConnection("Kutaisi","India")
bc:addConnection("India","Sukhumi")
bc:addConnection("India","InsurgentCamp",nil,true)
bc:addConnection("Sukhumi","SAM-Foxtrot",nil,true)
bc:addConnection("Sukhumi","SecretTechFacility",nil,true)
bc:addConnection("Sukhumi","Gudauta")
bc:addConnection("Sochi","Gudauta")
bc:addConnection("Sochi","Delta")
bc:addConnection("Sochi","Red Carrier")
bc:addConnection("Sochi","AmmonitionDepo",nil,true)
bc:addConnection("Delta","Charlie")
bc:addConnection("Charlie","Bravo")
bc:addConnection("Bravo","Gelendzhik")

bc:addConnection("Gelendzhik","Novorossiysk")
bc:addConnection("Novorossiysk","Krymsk")
bc:addConnection("Novorossiysk","Anapa")
bc:addConnection("Anapa","SAM-Alpha",nil,true)
bc:addConnection("Anapa","Krymsk")
bc:addConnection("Krymsk","Alpha")
bc:addConnection("Alpha","Krasnodar-Center")
bc:addConnection("Krasnodar-Center","SAM-Charlie",nil,true)
bc:addConnection("Krasnodar-Center","Krasnodar-Pashkovsky")
bc:addConnection("Krasnodar-Center","TankFactory",nil, true)
bc:addConnection("Krasnodar-Pashkovsky","Echo")
bc:addConnection("Krasnodar-Pashkovsky","Maykop")
bc:addConnection("Echo","Maykop")
bc:addConnection("Maykop","Foxtrot")
bc:addConnection("Maykop","SAM-Delta",nil,true)
bc:addConnection("Foxtrot","Golf")
bc:addConnection("Golf","Hotel")
bc:addConnection("Hotel","Mineralnye")
bc:addConnection("Mineralnye","Nalchik")
bc:addConnection("Mineralnye","Mozdok")
bc:addConnection("Mineralnye","SAM-Juliett",nil,true)
bc:addConnection("Mozdok","Nalchik")
bc:addConnection("Mozdok","Beslan")

bc:addConnection("Beslan","Juliett")
bc:addConnection("Juliett","Kilo")
bc:addConnection("Kilo","Lima")
bc:addConnection("Lima","Tbilisi")
bc:addConnection("Tbilisi","Soganlug")
bc:addConnection("Tbilisi","Vaziani")
bc:addConnection("Vaziani","SAM-Lima")
bc:addConnection("Vaziani","SAM-Mike")


bc:addConnection("Batumi","MiningFacility")


bc:addConnection("Senaki","SAM-Golf",nil,true)
bc:addConnection("Kutaisi","SAM-Hotel")

bc:addConnection("Sochi","SAM-Echo",nil,true)

bc:addConnection("Mozdok","SAM-Kilo",nil,true)

bc:addConnection("Tyrini","Kutaisi",true)
bc:addConnection("Isunderi","Kutaisi",true)
bc:addConnection("Isunderi","InsurgentCamp",true)
bc:addConnection("Ambrolauri","Isunderi",true)
bc:addConnection("Ambrolauri","Tyrini",true)
bc:addConnection("Karaleti","Lima",true)
bc:addConnection("Karaleti","Kilo",true)
bc:addConnection("Kvomo","Karaleti",true)
bc:addConnection("Kvomo","Ambrolauri",true)
bc:addConnection("Kvomo","Kilo",true)
bc:addConnection("Guso","Kvomo",true)
bc:addConnection("Guso","Juliett",true)
bc:addConnection("Guso","Kilo",true)
bc:addConnection("Guso","Beslan",true)
bc:addConnection("Digora","Guso",true)
bc:addConnection("Digora","Beslan",true)
bc:addConnection("ZHemtala","Nalchik",true)
bc:addConnection("ZHemtala","Guso",true)
bc:addConnection("ZHemtala","Digora",true)
bc:addConnection("Terek","Nalchik",true)
bc:addConnection("Terek","Beslan",true)
bc:addConnection("Terek","Mozdok",true)
bc:addConnection("Revari","India",true)
bc:addConnection("Revari","Isunderi",true)
bc:addConnection("Chukuli","Isunderi",true)
bc:addConnection("Chukuli","Ambrolauri",true)
bc:addConnection("Chukuli","Revari",true)
bc:addConnection("Chiora","Chukuli",true)
bc:addConnection("Chiora","Guso",true)
bc:addConnection("Chiora","Ambrolauri",true)
bc:addConnection("Chiora","Kvomo",true)
bc:BlockGroundConvoy("Chiora","Chukuli")
bc:BlockGroundConvoy("Chiora","Guso")
bc:BlockGroundConvoy("Chiora","Ambrolauri")
bc:BlockGroundConvoy("Chiora","Kvomo")
bc:addConnection("Hurzuk","Revari",true)
bc:addConnection("Hurzuk","Golf",true)
bc:addConnection("RiverSide","Golf",true)
bc:addConnection("RiverSide","Gudauta",true)
bc:addConnection("Luna","Hotel",true)
bc:addConnection("Luna","Mineralnye",true)
bc:addConnection("Luna","Hurzuk",true)
bc:addConnection("Tyra","Nalchik",true)
bc:addConnection("Tyra","Hurzuk",true)
bc:addConnection("Tyra","Luna",true)
bc:addConnection("Tyra","Chukuli",true)
bc:addConnection("Tyra","ZHemtala",true)
bc:addConnection("Mezmay","Delta",true)
bc:addConnection("Mezmay","Charlie",true)
bc:addConnection("Mezmay","Maykop",true)
bc:addConnection("Mezmay","Foxtrot",true)
bc:addConnection("Mezmay","Sochi",true)
bc:addConnection("Hady","Mezmay",true)
bc:addConnection("Hady","Echo",true)
bc:addConnection("Hady","Maykop",true)
bc:addConnection("Hady","Charlie",true)
bc:addConnection("Hady","Bravo",true)
bc:addConnection("Holmskiy","Gelendzhik",true)
bc:addConnection("Holmskiy","Novorossiysk",true)
bc:addConnection("Holmskiy","Krymsk",true)
bc:addConnection("Holmskiy","TankFactory",true)
bc:addConnection("Anastasia","Anapa",true)
bc:addConnection("Anastasia","Krymsk",true)
bc:addConnection("Anastasia","Alpha",true)
bc:addConnection("Khashuri","Tyrini",true)
bc:addConnection("Khashuri","Karaleti",true)
bc:addConnection("Sachhere","Ambrolauri",true)
bc:addConnection("Sachhere","Tyrini",true)
bc:addConnection("Sachhere","Khashuri",true)
bc:addConnection("Sachhere","Kvomo",true)
bc:addConnection("Sachhere","Karaleti",true)
bc:addConnection("Novopavlo","Mineralnye",true)
bc:addConnection("Novopavlo","Nalchik",true)
bc:addConnection("Novopavlo","Mozdok",true)

bc:addHiddenConnection("Nalchik","Beslan")
bc:addHiddenConnection("Mineralnye","Maykop")

bc:addHiddenConnection("Kutaisi","Chiora")
bc:addHiddenConnection("Senaki","Sachhere")

bc:addHiddenConnection("Mineralnye","Chukuli")
bc:addHiddenConnection("Nalchik","Ambrolauri")
bc:addHiddenConnection("Mozdok","Kvomo")
bc:addHiddenConnection("Beslan","Karaleti")

bc:addHiddenConnection("Tbilisi","Isunderi")
bc:addHiddenConnection("Tbilisi","Chiora")
bc:addHiddenConnection("Tbilisi","Sachhere")


bc:addHiddenConnection("Sochi","Maykop")
bc:addHiddenConnection("Sochi","Anapa")

TheaterInfrastructure = {
	{
		id = "kobuleti_sam_india_warehouse",
		flag = "SamAlphaWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Kobuleti",
		targetZones = { "SAM-India" },
	},
	{
		id = "sukhumi_sam_foxtrot_warehouse",
		flag = "SamDeltaWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Sukhumi",
		targetZones = { "SAM-Foxtrot" },
	},
	{
		id = "sochi_sam_echo_warehouse",
		flag = "SamEchoWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Sochi",
		targetZones = { "SAM-Echo" },
	},
	{
		id = "anapa_sam_alpha_warehouse",
		flag = "SamGolfWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Anapa",
		targetZones = { "SAM-Alpha" },
	},
	{
		id = "krasnodar_sam_charlie_warehouse",
		flag = "SamHotelWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Krasnodar-Pashkovsky",
		targetZones = { "SAM-Charlie" },
	},
	{
		id = "mineralnye_sam_juliett_warehouse",
		flag = "SamJuliettWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Mineralnye",
		targetZones = { "SAM-Juliett" },
	},
	{
		id = "mozdok_sam_kilo_warehouse",
		flag = "SamKiloWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Mozdok",
		targetZones = { "SAM-Kilo" },
	},
	{
		id = "tbilisi_vaziani_warehouse",
		flag = "StrikeVaziani",
		effect = "regional_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Tbilisi",
		targetZones = { "Soganlug", "Vaziani" },
	},
	{
		id = "vaziani_warehouse",
		flag = "StrikeVaziani",
		effect = "regional_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Vaziani",
		targetZones = {
			"Kilo",
			"Lima",
			"Soganlug",
			"Tbilisi",
			"SAM-Lima",
			"SAM-Mike",
		},
	},
}

-- Caucasus has no multi-zone island objectives.
TheaterRegions = {}

TheaterAreas = {
	{
		id = "western_georgia",
		kind = "air_network",
		name = "Western Georgia",
		zones = {
			{ name = "Batumi", role = "hub" },
			{ name = "MiningFacility", role = "resource" },
			{ name = "Kobuleti", role = "hub" },
			{ name = "SAM-India", role = "defence" },
			{ name = "Senaki", role = "hub" },
			{ name = "SAM-Golf", role = "defence" },
			{ name = "Kutaisi", role = "hub" },
			{ name = "SAM-Hotel", role = "defence" },
			{ name = "India", role = "gateway" },
		},
	},
	{
		id = "abkhazia",
		kind = "coastal_corridor",
		name = "Abkhazia and Sochi",
		zones = {
			{ name = "Sukhumi", role = "hub" },
			{ name = "SAM-Foxtrot", role = "defence" },
			{ name = "SecretTechFacility", role = "resource" },
			{ name = "Gudauta", role = "gateway" },
			{ name = "RiverSide", role = "gateway" },
			{ name = "Sochi", role = "hub" },
			{ name = "SAM-Echo", role = "defence" },
			{ name = "AmmonitionDepo", role = "resource" },
			{ name = "Delta", role = "gateway" },
		},
	},
	{
		id = "black_sea_north",
		kind = "coastal_corridor",
		name = "Northern Black Sea Coast",
		zones = {
			{ name = "Charlie", role = "gateway" },
			{ name = "Bravo", role = "gateway" },
			{ name = "Gelendzhik", role = "hub" },
			{ name = "SAM-Bravo", role = "defence" },
			{ name = "Novorossiysk", role = "gateway" },
			{ name = "Anapa", role = "hub" },
			{ name = "SAM-Alpha", role = "defence" },
			{ name = "Anastasia", role = "approach" },
		},
	},
	{
		id = "kuban",
		kind = "air_network",
		name = "Kuban",
		zones = {
			{ name = "Krymsk", role = "hub" },
			{ name = "Alpha", role = "gateway" },
			{ name = "Krasnodar-Center", role = "hub" },
			{ name = "SAM-Charlie", role = "defence" },
			{ name = "Krasnodar-Pashkovsky", role = "hub" },
			{ name = "TankFactory", role = "resource" },
			{ name = "Echo", role = "gateway" },
			{ name = "Holmskiy", role = "gateway" },
			{ name = "Insurgency Grid DL22", role = "support" },
		},
	},
	{
		id = "maykop_basin",
		kind = "mountain_corridor",
		name = "Maykop Basin",
		zones = {
			{ name = "Maykop", role = "hub" },
			{ name = "SAM-Delta", role = "defence" },
			{ name = "Hady", role = "gateway" },
			{ name = "Mezmay", role = "gateway" },
			{ name = "Foxtrot", role = "gateway" },
			{ name = "Insurgency Grid EL70", role = "support" },
		},
	},
	{
		id = "greater_caucasus_passes",
		kind = "mountain_corridor",
		name = "Greater Caucasus Passes",
		zones = {
			{ name = "Golf", role = "hub" },
			{ name = "Hotel", role = "gateway" },
			{ name = "Hurzuk", role = "gateway" },
			{ name = "Luna", role = "gateway" },
			{ name = "Insurgency Grid FJ98", role = "support" },
		},
	},
	{
		id = "central_caucasus",
		kind = "air_network",
		name = "Central Caucasus",
		zones = {
			{ name = "Mineralnye", role = "hub" },
			{ name = "SAM-Juliett", role = "defence" },
			{ name = "Novopavlo", role = "gateway" },
			{ name = "Nalchik", role = "hub" },
			{ name = "Mozdok", role = "hub" },
			{ name = "SAM-Kilo", role = "defence" },
			{ name = "Beslan", role = "hub" },
			{ name = "Terek", role = "gateway" },
			{ name = "ZHemtala", role = "gateway" },
			{ name = "Digora", role = "gateway" },
			{ name = "Insurgency Grid MN47", role = "support" },
		},
	},
	{
		id = "mountain_corridor",
		kind = "mountain_corridor",
		name = "Georgian Mountain Corridor",
		zones = {
			{ name = "InsurgentCamp", role = "resource" },
			{ name = "Isunderi", role = "gateway" },
			{ name = "Revari", role = "gateway" },
			{ name = "Chukuli", role = "gateway" },
			{ name = "Chiora", role = "gateway" },
			{ name = "Ambrolauri", role = "hub" },
			{ name = "Tyrini", role = "gateway" },
			{ name = "Sachhere", role = "gateway" },
			{ name = "Khashuri", role = "approach" },
			{ name = "Karaleti", role = "gateway" },
			{ name = "Kvomo", role = "gateway" },
			{ name = "Guso", role = "gateway" },
			{ name = "Tyra", role = "gateway" },
		},
	},
	{
		id = "eastern_georgia",
		kind = "air_network",
		name = "Eastern Georgia",
		zones = {
			{ name = "Juliett", role = "gateway" },
			{ name = "Kilo", role = "gateway" },
			{ name = "Lima", role = "gateway" },
			{ name = "Tbilisi", role = "hub" },
			{ name = "Soganlug", role = "approach" },
			{ name = "Vaziani", role = "hub" },
			{ name = "SAM-Lima", role = "defence" },
			{ name = "SAM-Mike", role = "defence" },
		},
	},
}

local kutaisiSuffix   = (StartNormal == false) and '-OtherWay' or ''
local kutaisiSeadBase = ColdWarTechEra and 'Kutaisi-Sead-Attack-Coldwar' or 'Kutaisi-Sead-Attack'
local kutaisiSeadGrp  = kutaisiSeadBase .. kutaisiSuffix
local kutaisiBombGrp  = 'Kutaisi-bomb-Attack' .. kutaisiSuffix

Group.getByName('Kutaisi-Sead-Attack'):destroy()
Group.getByName('Kutaisi-Sead-Attack-Coldwar'):destroy()
Group.getByName('Kutaisi-Sead-Attack-OtherWay'):destroy()
Group.getByName('Kutaisi-Sead-Attack-Coldwar-OtherWay'):destroy()
Group.getByName('Kutaisi-bomb-Attack'):destroy()
Group.getByName('Kutaisi-bomb-Attack-OtherWay'):destroy()

zones.kutaisi:registerTrigger('captured', function(_, zone)
	if GlobalSettings.pvpEnabled == true then return end
    if zone ~= zones.kutaisi then return end
	if Era == 'Vietnam' then return end
    local kr = bc:getZoneByName('Kutaisi')
    if kr.side == 2 and not CustomFlags['kutaisicaptured'] then
        if not IsGroupActive(kutaisiSeadGrp) then
			Respawn.Group(kutaisiBombGrp)
			Respawn.Group(kutaisiSeadGrp)
            CustomFlags['kutaisicaptured'] = true
            timer.scheduleFunction(function()
                trigger.action.outTextForCoalition(2, L10N:Get("CA_EVENT_KUTAISI_ASSAULT"), 30)
                trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
            end, {}, timer.getTime() + 10)
        end
    end
end, 'kutaisicaptured')

Group.getByName('Sochi-arty-Attack-Group'):destroy()
zones.sochi:registerTrigger('captured', function(_, zone)
	if GlobalSettings.pvpEnabled == true then return end
    if zone ~= zones.sochi then return end
	if Era == 'Vietnam' then return end
	local kr = bc:getZoneByName('Sochi')
	if kr.side == 2 and not CustomFlags['sochicaptured'] then
		if not IsGroupActive('Sochi-arty-Attack-Group') then
			Respawn.Group('Sochi-arty-Attack-Group')
            CustomFlags['sochicaptured'] = true
            timer.scheduleFunction(function()
            trigger.action.outTextForCoalition(2, L10N:Get("CA_EVENT_SOCHI_ARTY_ATTACK"), 30)
            trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
            end, {}, timer.getTime() + 180)
		end
	
    timer.scheduleFunction(function()
    trigger.action.outTextForCoalition(2, L10N:Get("CA_EVENT_SOCHI_ARTY_INTEL"), 30)
    end, {}, timer.getTime() + math.random(360, 480))
end
end, 'sochicaptured')

Group.getByName('Anapa-Attack-Group'):destroy()

zones.anapa:registerTrigger('captured', function(_, zone)
	if GlobalSettings.pvpEnabled == true then return end
	if Era == 'Vietnam' then return end
    if zone ~= zones.anapa then return end
	local kr = bc:getZoneByName('Anapa')
	if kr.side == 2 and not CustomFlags['anapacaptured'] then
		if not IsGroupActive('Anapa-Attack-Group') then
			Respawn.Group('Anapa-Attack-Group')
            CustomFlags['anapacaptured'] = true
            timer.scheduleFunction(function()
            trigger.action.outTextForCoalition(2, L10N:Get("CA_EVENT_ANAPA_SCUDS"), 30)
            trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
            end, {}, timer.getTime() + 60)
		end
	end
end, 'anapacaptured')

zones.samindia:registerTrigger('lost', function(event, sender)
	if GlobalSettings.pvpEnabled then return end
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_ENEMY_SAM_DESTROYED", 200),20)
end, 'disablesamindia', nil, {disablesZone = true})


zones.samgolf:registerTrigger('lost', function(event, sender)
	if GlobalSettings.pvpEnabled then return end
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_ENEMY_SAM_DESTROYED", 200),20)
end, 'disablesamgolf', nil, {disablesZone = true})

zones.samhotel:registerTrigger('lost', function(event, sender)
	if GlobalSettings.pvpEnabled then return end
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_ENEMY_SAM_DESTROYED", 200),20)
end, 'disablesamhotel', nil, {disablesZone = true})

zones.samfoxtrot:registerTrigger('lost', function(event, sender)
	if GlobalSettings.pvpEnabled then return end
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_ENEMY_SAM_DESTROYED", 200),20)
end, 'disablesamfoxtrot', nil, {disablesZone = true})

zones.samecho:registerTrigger('lost', function(event, sender) 
	if GlobalSettings.pvpEnabled then return end
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_ENEMY_SAM_DESTROYED", 200),20)
end, 'disablesamecho', nil, {disablesZone = true})

zones.sambravo:registerTrigger('lost', function(event, sender)
	if GlobalSettings.pvpEnabled then return end
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_ENEMY_SAM_DESTROYED", 200),20)
end, 'disablesambravo', nil, {disablesZone = true})

zones.samalpha:registerTrigger('lost', function(event, sender)
	if GlobalSettings.pvpEnabled then return end
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_ENEMY_SAM_DESTROYED", 200),20)
end, 'disablesamalpha', nil, {disablesZone = true})

zones.samcharlie:registerTrigger('lost', function(event, sender)
	if GlobalSettings.pvpEnabled then return end
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_ENEMY_SAM_DESTROYED", 200),20)
end, 'disablesamcharlie', nil, {disablesZone = true})

zones.samdelta:registerTrigger('lost', function(event, sender)
	if GlobalSettings.pvpEnabled then return end
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_ENEMY_SAM_DESTROYED", 200),20)
end, 'disablesamdelta', nil, {disablesZone = true})

zones.samjuliett:registerTrigger('lost', function(event, sender) 
	if GlobalSettings.pvpEnabled then return end
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_ENEMY_SAM_DESTROYED", 200),20)
end, 'disablesamjuliett', nil, {disablesZone = true})

zones.samkilo:registerTrigger('lost', function(event, sender) 
	if GlobalSettings.pvpEnabled then return end
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_ENEMY_SAM_DESTROYED", 200),20)
end, 'disablesamkilo', nil, {disablesZone = true})

zones.samlima:registerTrigger('lost', function(event, sender) 
	if GlobalSettings.pvpEnabled then return end
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_ENEMY_SAM_DESTROYED", 200),20)
end, 'disablesamlima', nil, {disablesZone = true})

zones.sammike:registerTrigger('lost', function(event, sender) 
	if GlobalSettings.pvpEnabled then return end
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_ENEMY_SAM_DESTROYED", 200),20)
end, 'disablesammike', nil, {disablesZone = true})


zones.miningfacility:registerTrigger('lost', function(event, sender) 
	if GlobalSettings.pvpEnabled == true then return end
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("CA_SETUP_MINING_FACILITY_DESTROYED"),20)
end, 'disableminingfacility', nil, {disablesZone = true})

zones.insurgentcamp:registerTrigger('lost', function(event, sender) 
	if GlobalSettings.pvpEnabled == true then return end
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("CA_SETUP_INSURGENT_CAMP_DESTROYED"),20)
end, 'disableinsurgentcamp', nil, {disablesZone = true})

zones.ammonitiondepo:registerTrigger('lost', function(event, sender) 
	if GlobalSettings.pvpEnabled == true then return end
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("CA_SETUP_AMMUNITION_DEPO_DESTROYED"),20)
end, 'disableammonitiondepo', nil, {disablesZone = true})

zones.secrettechfacility:registerTrigger('lost', function(event, sender) 
	if GlobalSettings.pvpEnabled == true then return end
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("CA_SETUP_SECRET_TECH_FACILITY_DESTROYED"),20)
end, 'disablesecrettechfacility', nil, {disablesZone = true})

zones.tankfactory:registerTrigger('lost', function(event, sender) 
	if GlobalSettings.pvpEnabled == true then return end
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("CA_SETUP_TANK_FACTORY_DESTROYED"),20)
end, 'disabletankfactory', nil, {disablesZone = true})

zones.insurgencygriddl22:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_INSURGENCY_GRID_DESTROYED", "DL22"),20)
end, 'disableinsurgencygriddl22', nil, {disablesZone = true})

zones.insurgencygridmn47:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_INSURGENCY_GRID_DESTROYED", "MN47"),20)
end, 'disableinsurgencygridmn47', nil, {disablesZone = true})

zones.insurgencygridfj98:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_INSURGENCY_GRID_DESTROYED", "FJ98"),20)
end, 'disableinsurgencygridfj98', nil, {disablesZone = true})
zones.insurgencygridel70:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("CA_SETUP_INSURGENCY_GRID_DESTROYED", "EL70"),20)
end, 'disableinsurgencygridel70', nil, {disablesZone = true})


local missionCompleted = false
local missionCheckReady = false
local checkMissionComplete = function(event, sender)
	if missionCompleted then return end
	if GlobalSettings.pvpEnabled then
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


if GlobalSettings.pvpEnabled then
	L10N:Register("EN", { PVP_MISSION_WINNER = "%s coalition wins!" })
	for _, v in ipairs(pvpVictoryZones) do
		v:registerTrigger('lost', checkMissionComplete, 'missioncompleted')
		v:registerTrigger('destroyed', checkMissionComplete, 'missioncompleted')
		v:registerTrigger('captured', checkMissionComplete, 'missioncompleted')
	end
else
for i,v in ipairs(bc:getZones()) do
	v:registerTrigger('lost', checkMissionComplete, 'missioncompleted')
	v:registerTrigger('destroyed', checkMissionComplete, 'missioncompleted')
end
end

timer.scheduleFunction(function()
	checkMissionComplete(nil, nil)
    local roamPrefixes = {
		"Red SAM AAA #",
		"Red SAM AAA 2 #",
		"Red SAM AAA 5 #",
		"Red SAM AAA 6 #",
		"Red SAM AAA 7 #",
		"Red SAM AAA 8 #",
		"Red SAM AAA 9 #",
		"Red SAM AAA 10 #",
		"Red Mech group",
		"Red Special",
		"Red Armour Group",
		"Red SAM SHORAD",
		'Red Armor Group',
	}
	if GlobalSettings.pvpEnabled == true then
		roamPrefixes[#roamPrefixes + 1] = "^blueInfantry #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue Armor Modern #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue Armor Coldwar #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue Armor Vietnam #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue SAM AAA Gepard #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue SAM AAA Vulcan #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue SAM AAA C-RAM #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue SAM SHORAD Avenger #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue SAM SHORAD Roland #"
		roamPrefixes[#roamPrefixes + 1] = "^Blue SAM SHORAD Pantsir #"
	end
    if not DisableZonePatrol then bc:roamGroupsToLocalSubZone(roamPrefixes, 50, nil, { groupMin = 10, groupMax = 45, zoneMin = 120, zoneMax = 360, cycleMin = 420, cycleMax = 720 }) end
    bc:roamGroupsToLocalSubZone({
		'Moskva #',
		'Rezky #',
		'Molniya #',
		'Neustrashimy #',
		'MissileBoat #',
		'FacLa #',
	}, 50, nil, { groupMin = 60, groupMax = 180, zoneMin = 120, zoneMax = 360, cycleMin = 1800, cycleMax = 2300, carrierRangeNm = 80 })
end, {}, timer.getTime() + 30)


-----------------------------------------------DYNAMIC SHOP ------------------------------------------

local SHOP_PRICE_DEFAULTS = {
  smoke         = 20,
  flare         = 20,
  illum         = 100,
  dynamiccap    = 500,
  dynamicarco   = 1000,
  dynamictexaco = 1000,
  replaceawacs   = 1000, -- Replace one lost AWACS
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
  redwarehouse  = 3000,
  redwhrepair   = 2000,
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
  replaceawacs   = 3, -- Replace one lost AWACS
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
  redwarehouse   = 0, -- No minimum rank unless configured.
  redwhrepair    = 0,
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


do
local function capAction(sender, ownerSide)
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
end
local function capAltAction(sender, params, ownerSide)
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
end
if GlobalSettings.pvpEnabled == true then
    local blueRow = _DATABASE.Templates.Groups[capTemplate]
    local redName = Era == 'Vietnam' and 'RED_CAP_Template_VT' or (Era == 'Coldwar' and 'RED_CAP_Template_CW' or 'RED_CAP_Template')
    local redRow = _DATABASE.Templates.Groups[redName]
    if not blueRow or blueRow.CoalitionID ~= 2 or blueRow.CategoryID ~= Group.Category.AIRPLANE or #blueRow.Template.units == 0 then blueRow = false end
    if not redRow or redRow.CoalitionID ~= 1 or redRow.CategoryID ~= Group.Category.AIRPLANE or #redRow.Template.units == 0 then redRow = false end
    bc:registerShopItem('dynamiccap', LTGet("SYRIA_SHOP_ITEM_CAP_FLIGHT"), ShopPrices.dynamiccap, capAction, capAltAction, nil, 'CAP', { [1]=redRow, [2]=blueRow })
else
    bc:registerShopItem('dynamiccap', LTGet("SYRIA_SHOP_ITEM_CAP_FLIGHT"), ShopPrices.dynamiccap, capAction, capAltAction)
end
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
if GlobalSettings.pvpEnabled == true then
    bc:registerShopItem('replaceawacs', LTGet("PVP_AWACS_REPLACEMENT_ITEM"), ShopPrices.replaceawacs, function(_, ownerSide)
        return bc:replaceLostAwacs(ownerSide)
    end)
end

---

do
local function casAction(sender, ownerSide)
    if GlobalSettings.pvpEnabled == true then
        if ownerSide ~= 1 and ownerSide ~= 2 then return false end
        if sender.flightBySide[ownerSide] then return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "CAS") end
        return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
    end
    if casActive then
        return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "CAS")
    end
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end
local function casAltAction(sender, params, ownerSide)
    if GlobalSettings.pvpEnabled == true then
        if ownerSide ~= 1 and ownerSide ~= 2 then return false end
        if sender.flightBySide[ownerSide] then return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "CAS") end
        local target = params and params.zone
        if not target or bc.indexedZones[target.zone] ~= target or target.side ~= 3-ownerSide or not target.active or target.isHidden
            or target.suspended then return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY") end
        local minNM = 25
        local originName, dist, origin = findClosestBlueZoneOutside(target.zone, minNM, ownerSide)
        if not originName then return LTFormat("SYRIA_SHOP_NO_FRIENDLY_SPAWN", "CAS") end
        local offset = (dist and dist < minNM) and (minNM-dist) or 0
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
end
if GlobalSettings.pvpEnabled == true then
    local blueRow = _DATABASE.Templates.Groups[casTemplate]
    local redName = Era == 'Vietnam' and 'RED_DynamicCas_Template_VT' or (Era == 'Coldwar' and 'RED_DynamicCas_Template_CW' or 'RED_DynamicCas_Template')
    local redRow = _DATABASE.Templates.Groups[redName]
    if not blueRow or blueRow.CoalitionID ~= 2 or blueRow.CategoryID ~= Group.Category.AIRPLANE or #blueRow.Template.units == 0 then blueRow = false end
    if not redRow or redRow.CoalitionID ~= 1 or redRow.CategoryID ~= Group.Category.AIRPLANE or #redRow.Template.units == 0 then redRow = false end
    bc:registerShopItem('dynamiccas', LTGet("SYRIA_SHOP_ITEM_CAS_FLIGHT"), ShopPrices.dynamiccas, casAction, casAltAction, nil, 'CAS', { [1]=redRow, [2]=blueRow })
else
    bc:registerShopItem('dynamiccas', LTGet("SYRIA_SHOP_ITEM_CAS_FLIGHT"), ShopPrices.dynamiccas, casAction, casAltAction)
end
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
    selector.targetzonesideByCoalition = { [1]=2, [2]=1 }
    selector.candidateBucketByCoalition = { [1]='blue_unsuspended', [2]='enemy_unsuspended' }
    selector.refreshTagsByCoalition = { [1]={ 'friendly_targets' }, [2]={ 'enemy_targets' } }
    selector.allow = function(zoneObj) return zoneObj.active == true and (not zoneObj.suspended or zoneObj._idleSuspended) end
end

end
if GlobalSettings.pvpEnabled == true then
    local blueRow = (Era ~= 'Vietnam' or (AvailableShopItems and AvailableShopItems.dynamicdecoy)) and _DATABASE.Templates.Groups[decoyTemplate] or false
    if blueRow and (blueRow.CoalitionID ~= 2 or blueRow.CategoryID ~= Group.Category.AIRPLANE or #blueRow.Template.units == 0) then blueRow = false end
    bc:registerShopItem('dynamicdecoy', LTGet("SYRIA_SHOP_ITEM_TALD_DECOY"), ShopPrices.dynamicdecoy,
        function(sender, ownerSide)
            if ownerSide ~= 2 then return false end
            if sender.flightBySide[2] then return function(T)
                local Tr = LT(T)
                return Tr:Format("SYRIA_SHOP_MISSION_STILL_PROGRESS", Tr:Get("SYRIA_SHOP_LABEL_DECOY"))
            end end
            return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
        end,
        function(sender, params, ownerSide)
            if ownerSide ~= 2 then return false end
            if sender.flightBySide[2] then return function(T)
                local Tr = LT(T)
                return Tr:Format("SYRIA_SHOP_MISSION_STILL_PROGRESS", Tr:Get("SYRIA_SHOP_LABEL_DECOY"))
            end end
            local target = params and params.zone
            if not target or bc.indexedZones[target.zone] ~= target or target.side ~= 1
                or not target.active or target.isHidden or target.suspended then return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY") end
            local minNM = 40
            local closestBlue, dist, origin = findClosestBlueZoneOutside(target.zone, minNM, ownerSide)
            if not closestBlue then return function(T)
                local Tr = LT(T)
                return Tr:Format("SYRIA_SHOP_NO_FRIENDLY_SPAWN", Tr:Get("SYRIA_SHOP_LABEL_DECOY"))
            end end
            local offset = (dist and dist < minNM) and (minNM - dist) or 0
            return spawnDecoyAt(closestBlue, target.zone, offset, nil, params.pushMode, nil,
                ownerSide, params._shopPurchaseContext, sender, target, origin)
        end, nil, 'DECOY', { [2]=blueRow })
    bc.shopItems['dynamicdecoy'].groupZoneSelector = {
        targetzoneside = 1,
        includeSuspended = false,
        sortPolicy = 'enemy_frontline',
        allow = function(zoneObj) return zoneObj.side == 1 and zoneObj.active == true and not zoneObj.isHidden end,
        candidateBucket = 'enemy_unsuspended',
        refreshTags = { 'enemy_targets' },
        emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
    }
elseif not GlobalSettings.pvpEnabled then
bc:registerShopItem('dynamicdecoy', LTGet("SYRIA_SHOP_ITEM_TALD_DECOY"), ShopPrices.dynamicdecoy,
function(sender)
    if decoyActive then
        return function(T)
			local Tr = LT(T)
			return Tr:Format("SYRIA_SHOP_MISSION_STILL_PROGRESS", Tr:Get("SYRIA_SHOP_LABEL_DECOY"))
		end
    end
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
    if params.zone and params.zone.side == 1 and not params.zone.suspended then
        if decoyActive then
            return function(T)
				local Tr = LT(T)
				return Tr:Format("SYRIA_SHOP_MISSION_STILL_PROGRESS", Tr:Get("SYRIA_SHOP_LABEL_DECOY"))
			end
        end
        local minNM = 40
        local closestBlue, dist = findClosestBlueZoneOutside(params.zone.zone, minNM)
        if not closestBlue then
            return function(T)
				local Tr = LT(T)
				return Tr:Format("SYRIA_SHOP_NO_FRIENDLY_SPAWN", Tr:Get("SYRIA_SHOP_LABEL_DECOY"))
			end
        end
        local offset = (dist and dist < minNM) and (minNM - dist) or 0
        spawnDecoyAt(closestBlue, params.zone.zone, offset)
        return
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
    end
end)
bc.shopItems['dynamicdecoy'].groupZoneSelector = {
	targetzoneside = 1,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	allow = function(zoneObj)
		return zoneObj.side == 1
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}


end

if GlobalSettings.pvpEnabled == true then
    local blueRow = _DATABASE.Templates.Groups[seadTemplate]
    local redName = Era == 'Vietnam' and 'RED_DynamicSead_Template_VT' or (Era == 'Coldwar' and 'RED_DynamicSead_Template_CW' or 'RED_DynamicSead_Template')
    local redRow = _DATABASE.Templates.Groups[redName]
    if not blueRow or blueRow.CoalitionID ~= 2 or blueRow.CategoryID ~= Group.Category.AIRPLANE or #blueRow.Template.units == 0 then blueRow = false end
    if not redRow or redRow.CoalitionID ~= 1 or redRow.CategoryID ~= Group.Category.AIRPLANE or #redRow.Template.units == 0 then redRow = false end
    bc:registerShopItem('dynamicsead', LTGet("SYRIA_SHOP_ITEM_SEAD_FLIGHT"), ShopPrices.dynamicsead,
        function(sender, ownerSide)
            if ownerSide ~= 1 and ownerSide ~= 2 then return false end
            if sender.flightBySide[ownerSide] then return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "SEAD") end
            return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
        end,
        function(sender, params, ownerSide)
            if ownerSide ~= 1 and ownerSide ~= 2 then return false end
            if sender.flightBySide[ownerSide] then return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "SEAD") end
            local target = params and params.zone
            if not target or bc.indexedZones[target.zone] ~= target or target.side ~= 3-ownerSide
                or not target.active or target.isHidden or target.suspended then return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY") end
            local groundMinNM, attackOffsetNM = getSeadDistancesForZone(target.zone, 25)
            local minNM = AIAttackTakeoffFromGround == true and groundMinNM or attackOffsetNM
            local originName, dist, origin = findClosestBlueZoneOutside(target.zone, minNM, ownerSide)
            if not originName then return LTFormat("SYRIA_SHOP_NO_FRIENDLY_SPAWN", "SEAD") end
            local offset = (dist and dist < minNM) and (minNM-dist) or 0
            return spawnSeadAt(originName, target.zone, offset, nil, params.pushMode, attackOffsetNM,
                ownerSide, params._shopPurchaseContext, sender, origin, target)
        end, nil, 'SEAD', { [1]=redRow, [2]=blueRow })
bc.shopItems['dynamicsead'].groupZoneSelector = {
	targetzonesideByCoalition = { [1]=2, [2]=1 },
	candidateBucketByCoalition = { [1]='blue_unsuspended', [2]='enemy_unsuspended' },
	refreshTagsByCoalition = { [1]={ 'friendly_targets' }, [2]={ 'enemy_targets' } },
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
		remember(missionCommands.addCommandForGroup(groupId, T:Get(autoPushLabel), zoneMenu, bcRef.buyShopItem, bcRef, ownerSide, itemInfo.id, {
			zone = zoneObj,
			pushMode = "auto",
		}, groupId, groupObj))
		remember(missionCommands.addCommandForGroup(groupId, T:Get("SYRIA_SHOP_SEAD_PUSH_ON_COMMAND"), zoneMenu, bcRef.buyShopItem, bcRef, ownerSide, itemInfo.id, {
			zone = zoneObj,
			pushMode = "command",
		}, groupId, groupObj))
	end,
	allow = function(zoneObj)
		return zoneObj.active == true and not zoneObj.isHidden and (not zoneObj.suspended or zoneObj._idleSuspended)
	end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}
end

if not GlobalSettings.pvpEnabled then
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

end
do
local function bomberAction(sender, ownerSide)
    if GlobalSettings.pvpEnabled == true then
        if ownerSide ~= 1 and ownerSide ~= 2 then return false end
        if sender.flightBySide[ownerSide] then return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "Bomber") end
        return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
    end
    if bomberActive then
        return function(T)
			local Tr = LT(T)
			return Tr:Format("SYRIA_SHOP_MISSION_STILL_PROGRESS", Tr:Get("SYRIA_SHOP_LABEL_BOMB"))
		end
    end
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end
local function bomberAltAction(sender, params, ownerSide)
    if GlobalSettings.pvpEnabled == true then
        if ownerSide ~= 1 and ownerSide ~= 2 then return false end
        if sender.flightBySide[ownerSide] then return LTFormat("SYRIA_SHOP_MISSION_STILL_PROGRESS", "Bomber") end
        local target = params and params.zone
        if not target or bc.indexedZones[target.zone] ~= target or target.side ~= 3-ownerSide or not target.active or target.isHidden or target.suspended then return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY") end
        local minNM = 25
        local originName, dist, origin = findClosestBlueZoneOutside(target.zone, minNM, ownerSide)
        if not originName then return LTFormat("SYRIA_SHOP_NO_FRIENDLY_SPAWN", "Bomber") end
        local offset = (dist and dist < minNM) and (minNM-dist) or 0
        return spawnBomberAt(originName, target.zone, offset, ownerSide, params._shopPurchaseContext, sender, origin, target)
    end
    if params.zone and params.zone.side == 1 and not params.zone.suspended then
        if bomberActive then
            return function(T)
				local Tr = LT(T)
				return Tr:Format("SYRIA_SHOP_MISSION_STILL_PROGRESS", Tr:Get("SYRIA_SHOP_LABEL_BOMB_RUN"))
			end
        end
        local minNM = 25
        local closestBlue, dist = findClosestBlueZoneOutside(params.zone.zone, minNM)
        if not closestBlue then
            return function(T)
				local Tr = LT(T)
				return Tr:Format("SYRIA_SHOP_NO_FRIENDLY_SPAWN", Tr:Get("SYRIA_SHOP_LABEL_BOMB_RUN_LOWER"))
			end
        end
        local offset = (dist and dist < minNM) and (minNM - dist) or 0
        spawnBomberAt(closestBlue, params.zone.zone, offset)
        return
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
    end
end
if GlobalSettings.pvpEnabled == true then
    local blueRow = _DATABASE.Templates.Groups[bombTemplate]
    local redName = Era == 'Vietnam' and 'RED_DynamicBomber_Template_VT' or (Era == 'Coldwar' and 'RED_DynamicBomber_Template_CW' or 'RED_DynamicBomber_Template')
    local redRow = _DATABASE.Templates.Groups[redName]
    if not blueRow or blueRow.CoalitionID ~= 2 or blueRow.CategoryID ~= Group.Category.AIRPLANE or #blueRow.Template.units == 0 then blueRow = false end
    if not redRow or redRow.CoalitionID ~= 1 or redRow.CategoryID ~= Group.Category.AIRPLANE or #redRow.Template.units == 0 then redRow = false end
    bc:registerShopItem('dynamicbomb', LTGet("SYRIA_SHOP_ITEM_BOMBER_FLIGHT"), ShopPrices.dynamicbomb, bomberAction, bomberAltAction, nil, 'BOMBER', {[1]=redRow,[2]=blueRow})
else
    bc:registerShopItem('dynamicbomb', LTGet("SYRIA_SHOP_ITEM_BOMBER_FLIGHT"), ShopPrices.dynamicbomb, bomberAction, bomberAltAction)
end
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
    selector.targetzonesideByCoalition = {[1]=2,[2]=1}
    selector.candidateBucketByCoalition = {[1]='blue_unsuspended',[2]='enemy_unsuspended'}
    selector.refreshTagsByCoalition = {[1]={'friendly_targets'},[2]={'enemy_targets'}}
    selector.allow = function(zoneObj) return zoneObj.active == true and (not zoneObj.suspended or zoneObj._idleSuspended) end
end

end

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
		minTargetSpawnNm = 50,
		ingressDistanceNm = 25,
		rtbApproachDistanceNm = 30,
		recoveryZones = {
			'Anapa',
			'Beslan',
			'Gudauta',
			'Krasnodar-Center',
			'Krasnodar-Pashkovsky',
			'Kutaisi',
			'Maykop',
			'Mineralnye',
			'Mozdok',
			'Sochi',
			'Soganlug',
			'Sukhumi',
			'Tbilisi',
			'Vaziani',
		},
		recoveryMinRunwayLengthMeters = 2300,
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
            if not StrategicBomber.BlueTargetAllowed(zoneObj, cfg or false, ownerSide) then return false end
            local origins = StrategicBomber.GetBlueOriginCandidates(zoneObj, ownerSide, cfg or false)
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
		if not StrategicBomber.BlueTargetAllowed(zoneObj) then return false end
		local origins = StrategicBomber.GetBlueOriginCandidates(zoneObj)
		return #origins > 0, origins
	end,
	zoneMenuBuilder = function(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, ownerSide, origins, knownT)
		return StrategicBomber.BuildBlueShopMenu(bcRef, parentMenu, label, zoneObj, groupId, groupObj, itemInfo, track, rememberHandle, ownerSide, origins, knownT)
	end,
	emptyLabel = LTGet("STRATEGIC_BOMBER_NO_VALID_TARGETS"),
}


end
if not GlobalSettings.pvpEnabled then
bc:registerShopItem('dynamicstatic', LTGet("CA_SHOP_ITEM_STATIC_STRUCTURE"), ShopPrices.dynamicstatic,
function(sender)
    if StructureActive then
        return function(T)
			local Tr = LT(T)
			return Tr:Format("SYRIA_SHOP_MISSION_STILL_PROGRESS", Tr:Get("CA_SHOP_LABEL_BUILDING_STRIKE"))
		end
    end
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
    if params.zone and bc.shopItems['dynamicstatic'].groupZoneSelector.allow(params.zone) then
        if StructureActive then
            return function(T)
				local Tr = LT(T)
				return Tr:Format("SYRIA_SHOP_MISSION_STILL_PROGRESS", Tr:Get("CA_SHOP_LABEL_BUILDING_STRIKE"))
			end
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
    resupplyFarpOption = function(bcRef, zoneObj, knownOwnerSide, _, farpOwnership)
        local ownerSide = (GlobalSettings.pvpEnabled == true and knownOwnerSide) or 2
        if not AllowScriptedSupplies and not isCarrierZoneName(zoneObj.zone) then
            local farps = bcRef.dynamicFarpsBySide and bcRef.dynamicFarpsBySide[ownerSide] or nil
            if not farps or #farps == 0 then return false, farpOwnership end
            local bestCommander
            if GlobalSettings.pvpEnabled == true then
                bestCommander = select(1, findNearestAvailableSupplyCommander(zoneObj, { ownerSide = ownerSide }))
            else
                bestCommander = select(1, findNearestAvailableSupplyCommander(zoneObj))
            end
            local canUseFarp = bestCommander and (bestCommander.type == 'surface' or bestCommander.unitCategory == Unit.Category.HELICOPTER)
            if GlobalSettings.pvpEnabled ~= true then
                return bcRef:_previewPveShopSupplyFarp(zoneObj, farps, bestCommander, canUseFarp, farpOwnership)
            end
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
            local hasDynamicShopSupplyFarp = bcRef:_hasDynamicShopSupplyFarpOption(zoneObj, ownerSide)
            local hasFallbackHeloFarp = (not bestCommander) and hasNearbyFriendlyDynamicFarp and (findNearestAvailableSupplyHeliCommander(zoneObj, ownerSide) ~= nil)
            return ((canUseFarp and hasFriendlyDynamicFarp) or hasFallbackHeloFarp or hasDynamicShopSupplyFarp) and true or false
        end
        return false, farpOwnership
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
end

Group.getByName('ca-tanks-Coldwar'):destroy()
Group.getByName('ca-tanks'):destroy()
tanksMenu = nil
if not GlobalSettings.pvpEnabled then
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
end
Group.getByName('ca-arty'):destroy()
artyMenu = nil
if not GlobalSettings.pvpEnabled then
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
end
Group.getByName('ca-recon'):destroy()
reconMenu = nil
if not GlobalSettings.pvpEnabled then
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
end
Group.getByName('ca-airdef'):destroy()
airdefMenu = nil
if not GlobalSettings.pvpEnabled then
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
end

Group.getByName('CA-CW-Hunter_Killer_LAV'):destroy()
if not GlobalSettings.pvpEnabled then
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
end

Group.getByName('CA-Modern-Hunter_Killer_MGS'):destroy()
if not GlobalSettings.pvpEnabled then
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
end

Group.getByName('CA-Modern-Hunter_Killer_Dragoon'):destroy()
if not GlobalSettings.pvpEnabled then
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
if GlobalSettings.pvpEnabled ~= true then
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

end
------------------------------------ START own 9 line jtac AM START ----------------------------------
jtacZones = {}
local jtacTargetMenu2 = nil
local droneAM, droneFM
Group.getByName('JTAC9lineamColdwar'):destroy()
Group.getByName('JTAC9lineam'):destroy()
if GlobalSettings.pvpEnabled == true and Era ~= 'Vietnam' then
	local name = ColdWarTechEra and 'JTAC9lineamColdwar' or 'JTAC9lineam'
	local source = _DATABASE.Templates.Groups[name]
	local template = UTILS.DeepCopy(source.Template)
	template.name = 'Red ' .. name
	for index, unit in ipairs(template.units) do unit.name = template.name .. '-unit-' .. tostring(index) end
	GROUP:NewTemplate(template, coalition.side.RED, source.CategoryID, country.id.RUSSIA)
	droneAM = {
		[coalition.side.BLUE] = JTAC9line:new({name = name, side = coalition.side.BLUE}),
		[coalition.side.RED] = JTAC9line:new({name = template.name, side = coalition.side.RED}),
	}
else
if Era == 'Vietnam' then
	Group.getByName('JTAC9lineamVietnam'):destroy()
	droneAM = JTAC9line:new({name = 'JTAC9lineamVietnam'})
elseif ColdWarTechEra then
droneAM = JTAC9line:new({name = 'JTAC9lineamColdwar'})
else
droneAM = JTAC9line:new({name = 'JTAC9lineam'})
end
end
bc:registerShopItem('9lineam', LTGet("SYRIA_SHOP_ITEM_JTAC_9LINE_AM"), ShopPrices["9lineam"], function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params, ownerSide)
	if GlobalSettings.pvpEnabled == true then
		if ownerSide == nil then ownerSide = coalition.side.BLUE end
		local zone = params.zone
		if not zone or bc.indexedZones[zone.zone] ~= zone or not zone.active or zone.side ~= 3 - ownerSide or zone.suspended or zone.isHidden then
			return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
		end
		if not droneAM[ownerSide]:deployAtZone(zone) then return false end
		trigger.action.outTextForCoalition(ownerSide, L10N:Format(ColdWarTechEra and "SYRIA_SHOP_JTAC_TOMCAT_AM" or "SYRIA_SHOP_JTAC_REAPER_AM", zone.zone), 30)
		return true
	end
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
	targetzonesideByCoalition = GlobalSettings.pvpEnabled == true and { [1] = 2, [2] = 1 } or nil,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}

  ------------------------------ END 9 line jtac AM END ----------------------------------
  ----------------------------- START 9 line jtac fm START ---------------------------
Group.getByName('JTAC9linefmColdwar'):destroy()
Group.getByName('JTAC9linefm'):destroy()
local jtacTargetMenu3 = nil
if GlobalSettings.pvpEnabled == true and Era ~= 'Vietnam' then
	local name = ColdWarTechEra and 'JTAC9linefmColdwar' or 'JTAC9linefm'
	local source = _DATABASE.Templates.Groups[name]
	local template = UTILS.DeepCopy(source.Template)
	template.name = 'Red ' .. name
	for index, unit in ipairs(template.units) do unit.name = template.name .. '-unit-' .. tostring(index) end
	GROUP:NewTemplate(template, coalition.side.RED, source.CategoryID, country.id.RUSSIA)
	droneFM = {
		[coalition.side.BLUE] = JTAC9linefmr:new({name = name, side = coalition.side.BLUE}),
		[coalition.side.RED] = JTAC9linefmr:new({name = template.name, side = coalition.side.RED}),
	}
else
if Era == 'Vietnam' then
	Group.getByName('JTAC9linefmVietnam'):destroy()
	droneFM = JTAC9linefmr:new({name = 'JTAC9linefmVietnam'})
elseif ColdWarTechEra then
droneFM = JTAC9linefmr:new({name = 'JTAC9linefmColdwar'})
else
droneFM = JTAC9linefmr:new({name = 'JTAC9linefm'})
end
end
bc:registerShopItem('9linefm', LTGet("SYRIA_SHOP_ITEM_JTAC_9LINE_FM"), ShopPrices["9linefm"], function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params, ownerSide)
	if GlobalSettings.pvpEnabled == true then
		if ownerSide == nil then ownerSide = coalition.side.BLUE end
		local zone = params.zone
		if not zone or bc.indexedZones[zone.zone] ~= zone or not zone.active or zone.side ~= 3 - ownerSide or zone.suspended or zone.isHidden then
			return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
		end
		if not droneFM[ownerSide]:deployAtZone(zone) then return false end
		trigger.action.outTextForCoalition(ownerSide, L10N:Format(ColdWarTechEra and "SYRIA_SHOP_JTAC_TOMCAT_FM" or "SYRIA_SHOP_JTAC_REAPER_FM", zone.zone), 30)
		return true
	end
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
	targetzonesideByCoalition = GlobalSettings.pvpEnabled == true and { [1] = 2, [2] = 1 } or nil,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
}

  -------------------------- END 9 line jtac FM END ----------------------------------

function CheckJtacStatus(knownObserver, knownNative)
	if bc.pveKillableJtac then return JTAC9line.checkPveAssignments() end
	if GlobalSettings.pvpEnabled == true then
		local found = false
		for zoneName, info in pairs(jtacZones) do
			local observer = info.observer
			local zone = bc.indexedZones[zoneName]
			local selected
			local candidate = observer
			for attempt = 1, 2 do
				if candidate and candidate.tgtzone and candidate.tgtzone.zone == zoneName then
					local native
					local current
					if candidate == knownObserver then
						native = knownNative
						current = native ~= nil and native ~= false
					else
						native = Group.getByName(candidate.name)
						current = native and native:isExist() and native:getID() == candidate.nativeId and native:getCoalition() == candidate.side
					end
					if current then
						if candidate.tgtzone == zone and zone.active and zone.side == 3 - candidate.side then
							selected = candidate
							break
						end
						native:destroy()
						candidate.tgtzone, candidate.spawnObj, candidate.nativeId = nil, nil, nil
						found = true
					end
				end
				if not observer then break end
				candidate = observer == droneAM[observer.side] and droneFM[observer.side] or droneAM[observer.side]
			end
			if selected then info.drone, info.observer = selected.name, selected
			else jtacZones[zoneName] = nil end
		end
		return found
	end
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
bc:registerShopItem('groundattack', LTGet("SYRIA_SHOP_ITEM_GROUND_ATTACK"), ShopPrices.groundattack, function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
	if GlobalSettings.pvpEnabled == true then
		return bc:launchPlayerGroundAttack(params.zone, params.allowFarp, params._shopPurchaseContext)
	end
	if params.zone and params.zone.side == 1 and not params.zone.suspended and not isCarrierZoneName(params.zone.zone) then
		return bc:launchPlayerGroundAttack(params.zone, params.allowFarp)
	end
	return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
end)
bc.shopItems['groundattack'].groupZoneSelector = {
	targetzoneside = 1,
	targetzonesideByCoalition = GlobalSettings.pvpEnabled == true and { [1] = 2, [2] = 1 } or nil,
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	allow = function(zoneObj)
		return GlobalSettings.pvpEnabled == true or zoneObj.side == 1
	end,
	extraPredicate = function(zoneObj)
		return (GlobalSettings.pvpEnabled ~= true or zoneObj.active) and not isCarrierZoneName(zoneObj.zone)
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
		if pvpEnabled then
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
	includeSuspended = false,
	sortPolicy = 'enemy_frontline',
	emptyLabel = LTGet("SYRIA_SHOP_NO_VALID_ENEMY_ZONES"),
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
    local chosenZone
    if GlobalSettings.pvpEnabled == true then
        chosenZone = params.zone
    else
        chosenZone=bc:getZoneByName(params.zone.zone)
    end
    return bc:requestCaptureMission(chosenZone, params)
end)
bc.shopItems['capture'].groupZoneSelector = {
	targetzoneside = 0,
	includeSuspended = true,
	extraPredicate = function(zoneObj)
		return zoneObj.active and (not zoneObj.NeutralAtStart or zoneObj.firstCaptureByRed)
	end,
	captureFarpOption = function(bcRef, zoneObj, knownOwnerSide, itemId, farpOwnership)
		local ownerSide = (GlobalSettings.pvpEnabled == true and knownOwnerSide) or 2
		local farps = bcRef.dynamicFarpsBySide and bcRef.dynamicFarpsBySide[ownerSide] or nil
		if not farps or #farps == 0 then return false, farpOwnership end
		local advanceCaptureMenu = itemId == 'advancecapture'
		local bestCommander
		if GlobalSettings.pvpEnabled == true then
			bestCommander = select(1, findNearestAvailableSupplyCommander(zoneObj, { heloOnly = advanceCaptureMenu, ownerSide = ownerSide }))
		else
			bestCommander = select(1, findNearestAvailableSupplyCommander(zoneObj, advanceCaptureMenu and { heloOnly = true } or nil))
		end
		local canUseFarp = bestCommander and ((not advanceCaptureMenu and bestCommander.type == 'surface') or bestCommander.unitCategory == Unit.Category.HELICOPTER)
		if GlobalSettings.pvpEnabled ~= true then
			return bcRef:_previewPveShopSupplyFarp(zoneObj, farps, bestCommander, canUseFarp, farpOwnership)
		end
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
		local hasDynamicShopSupplyFarp = bcRef:_hasDynamicShopSupplyFarpOption(zoneObj, ownerSide)
		local hasFallbackHeloFarp = (not bestCommander) and hasNearbyFriendlyDynamicFarp and (findNearestAvailableSupplyHeliCommander(zoneObj, ownerSide) ~= nil)
		return ((canUseFarp and hasFriendlyDynamicFarp) or hasFallbackHeloFarp or hasDynamicShopSupplyFarp) and true or false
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

if GlobalSettings.pvpEnabled ~= true then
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
end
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
local RED_ZONE_UPGRADE_ID = "redzoneupgrade"
local RED_ZONE_UPGRADE_COST = 3000

if GlobalSettings.pvpEnabled ~= true then
bc:registerShopItem(RED_ZONE_UPGRADE_ID, LTGet("SYRIA_SHOP_ITEM_RED_ZONE_UPGRADE"), RED_ZONE_UPGRADE_COST, function(sender)
	return bc:redZoneUpgradeAction()
end,
function(sender, params)
	return bc:redZoneUpgradeAction(params)
end)
end

if GlobalSettings.pvpEnabled ~= true then
local RED_MASS_ATTACK_ID = "redmassattack"
local RED_MASS_ATTACK_COST = 2500

local function redMassAttackAction()
	if not bc.triggerRedMassAttack then
		return LTGet("SYRIA_SHOP_MASS_ATTACK_UNAVAILABLE")
	end
	return bc:triggerRedMassAttack()
end

bc:registerShopItem(RED_MASS_ATTACK_ID, LTGet("SYRIA_SHOP_ITEM_RED_MASS_ATTACK"), RED_MASS_ATTACK_COST, redMassAttackAction)
end

local RED_STRATEGIC_BOMBER_ID = "strategicbomberRed"

if not GlobalSettings.pvpEnabled then
bc:registerShopItem(RED_STRATEGIC_BOMBER_ID, strategicBomberShopName, ShopPrices.strategicbomber, function(sender)
	return StrategicBomber.LaunchRed()
end, nil, 50)

end
local redWarehouseMenu = nil
bc:registerShopItem('redwarehouse', LTGet("WAREHOUSE_SHOP_RED_CREATE"), ShopPrices.redwarehouse, function(sender)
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
bc:registerShopItem('redwhrepair', LTGet("WAREHOUSE_SHOP_REPAIR"), ShopPrices.redwhrepair, function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end, function(sender, params)
	return bc:applyWarehouseRepair(params.zone, 1, params.now)
end)
-- end red shop

local infMenu=nil
local samItem
bc:registerShopItem('zinf',LTGet("SYRIA_SHOP_ITEM_UPGRADE_INFANTRY"),ShopPrices.zinf,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params,ownerSide)
	if GlobalSettings.pvpEnabled == true then return samItem.altAction(sender,params,ownerSide) end
	if params.zone and params.zone.side == 2 and not params.zone.suspended then
		local max, pvpExtraUnlocked
		if GlobalSettings.pvpEnabled == true then max, pvpExtraUnlocked = bc:getExtraUpgradeLimit(2)
		else max = 2 + (bc.globalExtraUnlock and 1 or 0) end
		if params.zone.upgradesUsed >= max then
			if not ((GlobalSettings.pvpEnabled ~= true and bc.globalExtraUnlock) or pvpExtraUnlocked) then
				return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED_EXTRA")
			end
			return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED")
		end
		if GlobalSettings.pvpEnabled == true then
			if not params.zone:addExtraSlot('blueInfantry') then return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED") end
		else
		params.zone:addExtraSlot('blueInfantry') -- checked
		end
		bc:refreshZoneLabel(params.zone.zone)
		if (GlobalSettings.pvpEnabled ~= true and bc.globalExtraUnlock) or pvpExtraUnlocked or params.zone.upgradesUsed < max then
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
		local max, pvpExtraUnlocked
		if GlobalSettings.pvpEnabled == true then max, pvpExtraUnlocked = bc:getExtraUpgradeLimit(2)
		else max = 2 + (bc.globalExtraUnlock and 1 or 0) end
		if params.zone.upgradesUsed >= max then
			if not ((GlobalSettings.pvpEnabled ~= true and bc.globalExtraUnlock) or pvpExtraUnlocked) then
				return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED_EXTRA")
			end
			return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED")
		end
		if GlobalSettings.pvpEnabled == true then
			if not params.zone:addExtraSlot(sender.upgradeTemplate) then return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED") end
		else
		params.zone:addExtraSlot(sender.upgradeTemplate) --checked
		end
		bc:refreshZoneLabel(params.zone.zone)
		local sys = sender.upgradeLabel
        if (GlobalSettings.pvpEnabled ~= true and bc.globalExtraUnlock) or pvpExtraUnlocked or params.zone.upgradesUsed < max then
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
		local max, pvpExtraUnlocked
		if GlobalSettings.pvpEnabled == true then max, pvpExtraUnlocked = bc:getExtraUpgradeLimit(2)
		else max = 2 + (bc.globalExtraUnlock and 1 or 0) end
		if params.zone.upgradesUsed >= max then
			if not ((GlobalSettings.pvpEnabled ~= true and bc.globalExtraUnlock) or pvpExtraUnlocked) then
				return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED_EXTRA")
			end
			return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED")
		end
		if GlobalSettings.pvpEnabled == true then
			if not params.zone:addExtraSlot('HiMars') then return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED") end
		else
		params.zone:addExtraSlot('HiMars')
		end
		bc:refreshZoneLabel(params.zone.zone)
		if (GlobalSettings.pvpEnabled ~= true and bc.globalExtraUnlock) or pvpExtraUnlocked or params.zone.upgradesUsed < max then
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
if not GlobalSettings.pvpEnabled then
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

end
bc.shopItems['smoke'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['smoke'].groupZoneSelector.refreshTags = { 'enemy_targets' }
if GlobalSettings.pvpEnabled == true then
	bc.shopItems['smoke'].groupZoneSelector.targetzonesideByCoalition = { [1] = 2, [2] = 1 }
	bc.shopItems['smoke'].groupZoneSelector.candidateBucketByCoalition = { [1] = 'blue_unsuspended', [2] = 'enemy_unsuspended' }
	bc.shopItems['smoke'].groupZoneSelector.refreshTagsByCoalition = { [1] = { 'friendly_targets' }, [2] = { 'enemy_targets' } }
end
bc.shopItems['flare'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['flare'].groupZoneSelector.refreshTags = { 'enemy_targets' }
if GlobalSettings.pvpEnabled == true then
	bc.shopItems['flare'].groupZoneSelector.targetzonesideByCoalition = { [1] = 2, [2] = 1 }
	bc.shopItems['flare'].groupZoneSelector.candidateBucketByCoalition = { [1] = 'blue_unsuspended', [2] = 'enemy_unsuspended' }
	bc.shopItems['flare'].groupZoneSelector.refreshTagsByCoalition = { [1] = { 'friendly_targets' }, [2] = { 'enemy_targets' } }
end
bc.shopItems['illum'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['illum'].groupZoneSelector.refreshTags = { 'enemy_targets' }
if GlobalSettings.pvpEnabled == true then
	bc.shopItems['illum'].groupZoneSelector.targetzonesideByCoalition = { [1] = 2, [2] = 1 }
	bc.shopItems['illum'].groupZoneSelector.candidateBucketByCoalition = { [1] = 'blue_unsuspended', [2] = 'enemy_unsuspended' }
	bc.shopItems['illum'].groupZoneSelector.refreshTagsByCoalition = { [1] = { 'friendly_targets' }, [2] = { 'enemy_targets' } }
end
if GlobalSettings.pvpEnabled == true then
    bc.shopItems['dynamiccap'].groupZoneSelector.candidateBucketByCoalition = { [1]='enemy_unsuspended', [2]='blue_unsuspended' }
    bc.shopItems['dynamiccap'].groupZoneSelector.targetzonesideByCoalition = { [1]=1, [2]=2 }
    bc.shopItems['dynamiccap'].groupZoneSelector.includeSuspended = true
    bc.shopItems['dynamiccap'].groupZoneSelector.refreshTagsByCoalition = { [1]={ 'enemy_targets' }, [2]={ 'friendly_targets' } }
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
	bc.shopItems['dynamictexaco'].groupZoneSelector.candidateBucket = nil
	bc.shopItems['dynamictexaco'].groupZoneSelector.candidateBucketByCoalition = { [2] = 'blue_visible' }
	bc.shopItems['dynamictexaco'].groupZoneSelector.targetzonesideByCoalition = { [1] = 1, [2] = 2 }
	bc.shopItems['dynamictexaco'].groupZoneSelector.extraPredicate = function(zoneObj) return zoneObj.active == true end
	bc.shopItems['dynamictexaco'].groupZoneSelector.refreshTags = { 'friendly_targets' }
else
bc.shopItems['dynamicarco'].groupZoneSelector.candidateBucket = 'blue_visible'
bc.shopItems['dynamicarco'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['dynamictexaco'].groupZoneSelector.candidateBucket = 'blue_visible'
bc.shopItems['dynamictexaco'].groupZoneSelector.refreshTags = { 'friendly_targets' }
end
if not GlobalSettings.pvpEnabled then
bc.shopItems['dynamiccas'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['dynamiccas'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['dynamicdecoy'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['dynamicdecoy'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['dynamicsead'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['dynamicsead'].groupZoneSelector.refreshTags = { 'enemy_targets' }
end
bc.shopItems['groundattack'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
if GlobalSettings.pvpEnabled == true then bc.shopItems['groundattack'].groupZoneSelector.candidateBucket = nil end
bc.shopItems['groundattack'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['groundattack'].groupZoneSelector.refreshTagsByCoalition = GlobalSettings.pvpEnabled == true and { [1] = { 'friendly_targets' }, [2] = { 'enemy_targets' } } or nil
if not GlobalSettings.pvpEnabled then
bc.shopItems['dynamicbomb'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['dynamicbomb'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['strategicbomber'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['strategicbomber'].groupZoneSelector.refreshTags = { 'enemy_targets', 'friendly_targets' }
end
if bc.shopItems['dynamicstatic'] and bc.shopItems['dynamicstatic'].groupZoneSelector then
	bc.shopItems['dynamicstatic'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
	bc.shopItems['dynamicstatic'].groupZoneSelector.refreshTags = { 'enemy_targets' }
end
bc.shopItems['supplies2'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['supplies2'].groupZoneSelector.refreshTags = { 'friendly_targets' }
if bc.shopItems['supplies'] and bc.shopItems['supplies'].groupZoneSelector then
	bc.shopItems['supplies'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
	bc.shopItems['supplies'].groupZoneSelector.refreshTags = { 'friendly_targets' }
	if GlobalSettings.pvpEnabled == true then
		local selector = bc.shopItems['supplies'].groupZoneSelector
		selector.targetzonesideByCoalition = { [1] = 1, [2] = 2 }
		selector.candidateBucketByCoalition = { [1] = 'enemy_unsuspended', [2] = 'blue_unsuspended' }
		selector.refreshTagsByCoalition = { [1] = { 'enemy_targets' }, [2] = { 'friendly_targets' } }
	end
end
if GlobalSettings.pvpEnabled ~= true then
bc.shopItems['jtac'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['jtac'].groupZoneSelector.refreshTags = { 'enemy_targets' }
end
bc.shopItems['9lineam'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['9lineam'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['9lineam'].groupZoneSelector.candidateBucketByCoalition = GlobalSettings.pvpEnabled == true and { [1] = 'blue_unsuspended', [2] = 'enemy_unsuspended' } or nil
bc.shopItems['9lineam'].groupZoneSelector.refreshTagsByCoalition = GlobalSettings.pvpEnabled == true and { [1] = { 'friendly_targets' }, [2] = { 'enemy_targets' } } or nil
bc.shopItems['9linefm'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['9linefm'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['9linefm'].groupZoneSelector.candidateBucketByCoalition = GlobalSettings.pvpEnabled == true and { [1] = 'blue_unsuspended', [2] = 'enemy_unsuspended' } or nil
bc.shopItems['9linefm'].groupZoneSelector.refreshTagsByCoalition = GlobalSettings.pvpEnabled == true and { [1] = { 'friendly_targets' }, [2] = { 'enemy_targets' } } or nil
if not GlobalSettings.pvpEnabled then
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
end
bc.shopItems['zinf'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['zinf'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['zsam'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['zsam'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['zhimars'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['zhimars'].groupZoneSelector.refreshTags = { 'friendly_targets' }
bc.shopItems['capture'].groupZoneSelector.candidateBucket = 'neutral_capture_targets'
bc.shopItems['capture'].groupZoneSelector.refreshTags = { 'neutral_capture_targets' }
if GlobalSettings.pvpEnabled ~= true then
bc.shopItems['advancecapture'].groupZoneSelector.candidateBucket = 'advance_capture_targets'
bc.shopItems['advancecapture'].groupZoneSelector.refreshTags = { 'advance_capture_targets' }
end
bc.shopItems['intel'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['intel'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['intel'].groupZoneSelector.refreshTagsByCoalition = {
	[1] = { 'friendly_targets' },
	[2] = { 'enemy_targets' },
}
bc.shopItems['zlogc'].groupZoneSelector.candidateBucket = 'blue_airbase_unsuspended'
bc.shopItems['zlogc'].groupZoneSelector.refreshTags = { 'warehouse_targets' }
if GlobalSettings.pvpEnabled == true then
	bc.shopItems['zlogc'].groupZoneSelector.targetzonesideByCoalition = { [1] = 1, [2] = 2 }
	bc.shopItems['zlogc'].groupZoneSelector.candidateBucketByCoalition = { [1] = 'enemy_unsuspended', [2] = 'blue_airbase_unsuspended' }
	bc.shopItems['zlogc'].groupZoneSelector.refreshTags = { 'warehouse_targets', 'friendly_targets', 'enemy_targets' }
	bc.shopItems['zwhrepair'].groupZoneSelector.targetzonesideByCoalition = { [1] = 1, [2] = 2 }
	bc.shopItems['zwhrepair'].groupZoneSelector.candidateBucket = nil
	bc.shopItems['zwhrepair'].groupZoneSelector.refreshTags = { 'warehouse_targets', 'friendly_targets', 'enemy_targets' }
end
if not GlobalSettings.pvpEnabled then
bc.shopItems['zwh50'].groupZoneSelector.candidateBucket = 'warehouse_targets'
bc.shopItems['zwh50'].groupZoneSelector.refreshTags = { 'warehouse_targets' }
end

local armMenu=nil
bc:registerShopItem('zarm',LTGet("SYRIA_SHOP_ITEM_UPGRADE_ARMOR"),ShopPrices.zarm,function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_ZONE")
end,
function(sender,params,ownerSide)
	if GlobalSettings.pvpEnabled == true then return samItem.altAction(sender,params,ownerSide) end
	if params.zone and params.zone.side==2 and not params.zone.suspended then
		local max, pvpExtraUnlocked
		if GlobalSettings.pvpEnabled == true then max, pvpExtraUnlocked = bc:getExtraUpgradeLimit(2)
		else max = 2 + (bc.globalExtraUnlock and 1 or 0) end
		if params.zone.upgradesUsed >= max then
			if not ((GlobalSettings.pvpEnabled ~= true and bc.globalExtraUnlock) or pvpExtraUnlocked) then
				return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED_EXTRA")
			end
			return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED")
		end
		local slotID = Era == 'Vietnam' and 'Blue Armor Vietnam'
			or (Era == 'Coldwar' and 'Blue Armor Coldwar' or 'Blue Armor Modern') -- checked
		if GlobalSettings.pvpEnabled == true then
			if not params.zone:addExtraSlot(slotID) then return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED") end
		else
		params.zone:addExtraSlot(slotID)
		end
		bc:refreshZoneLabel(params.zone.zone)
		if (GlobalSettings.pvpEnabled ~= true and bc.globalExtraUnlock) or pvpExtraUnlocked or params.zone.upgradesUsed < max then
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
	targetzoneside = 2,
	includeSuspended = false,
	sortPolicy = 'friendly_frontline',
	extraPredicate = function(zoneObj) return bc:isEligibleBlueZoneUpgradeTarget(zoneObj) end,
	emptyLabel = LTGet("SYRIA_SHOP_NO_ELIGIBLE_ZONE"),
}
bc.shopItems['zarm'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['zarm'].groupZoneSelector.refreshTags = { 'friendly_targets' }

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

Group.getByName('Blue SAM PATRIOT'):destroy()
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
		local max, pvpExtraUnlocked
		if GlobalSettings.pvpEnabled == true then max, pvpExtraUnlocked = bc:getExtraUpgradeLimit(2)
		else max = 2 + (bc.globalExtraUnlock and 1 or 0) end
		if params.zone.upgradesUsed >= max then
			if not ((GlobalSettings.pvpEnabled ~= true and bc.globalExtraUnlock) or pvpExtraUnlocked) then
				return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED_EXTRA")
			end
			return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED")
		end
		if GlobalSettings.pvpEnabled == true then
			if not params.zone:addExtraSlot('BlueGCI') then return LTGet("SYRIA_SHOP_ZONE_ALREADY_UPGRADED") end
		else
		params.zone:addExtraSlot('BlueGCI')
		end
		bc:refreshZoneLabel(params.zone.zone)
		bc:requestShopSelectorRefreshForCoalition(2, { 'zgci' })
		if (GlobalSettings.pvpEnabled ~= true and bc.globalExtraUnlock) or pvpExtraUnlocked or params.zone.upgradesUsed < max then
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
	replaceawacs   = 1000, -- Replace one lost AWACS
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
	replaceawacs   = 3, -- Replace one lost AWACS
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
end
if GlobalSettings.pvpEnabled ~= true then
bc:addShopItem(1, 'redmassattack', -1, 1) -- red AI mass airbase attack
end
bc:addShopItem(1, 'redwarehouse', -1, 3, ShopRankRequirements.redwarehouse) -- red AI rear supply depot
bc:addShopItem(1, 'redwhrepair', -1, 4, ShopRankRequirements.redwhrepair) -- red AI warehouse repair
if Era ~= 'Vietnam' then
bc:addShopItem(1, 'strategicbomberRed', -1, 2) -- red AI strategic bomber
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
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'dynamiccap', -1, 1, ShopRankRequirements.dynamiccap, ShopCats.AIAttack) end
bc:addShopItem(2, 'dynamiccas', -1, 2, ShopRankRequirements.dynamiccas, ShopCats.AIAttack) -- CAS Flight
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'dynamiccas', -1, 2, ShopRankRequirements.dynamiccas, ShopCats.AIAttack) end
bc:addShopItem(2, 'dynamicbomb', -1, 3, ShopRankRequirements.dynamicbomb, ShopCats.AIAttack) -- Bomber Flight
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'dynamicbomb', -1, 3, ShopRankRequirements.dynamicbomb, ShopCats.AIAttack) end
if GlobalSettings.pvpEnabled ~= true then
	bc:addShopItem(2, 'dynamicrunway', -1, 3.1, ShopRankRequirements.dynamicrunway, ShopCats.AIAttack)
end
bc:addShopItem(2, 'dynamicsead', -1, 4, ShopRankRequirements.dynamicsead, ShopCats.AIAttack) -- SEAD Flight
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'dynamicsead', -1, 4, ShopRankRequirements.dynamicsead, ShopCats.AIAttack) end
if Era ~= 'Vietnam' or (AvailableShopItems and AvailableShopItems.dynamicdecoy) then
bc:addShopItem(2, 'dynamicdecoy', -1, 5, ShopRankRequirements.dynamicdecoy, ShopCats.AIAttack) -- TALD DECOY Flight
end
bc:addShopItem(2, 'groundattack', -1, 7, ShopRankRequirements.groundattack, ShopCats.AIAttack)
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'groundattack', -1, 7, ShopRankRequirements.groundattack, ShopCats.AIAttack) end -- Ground attack convoy
bc:addShopItem(2, 'strategicbomber', -1, 8, ShopRankRequirements.strategicbomber, ShopCats.AIAttack) -- Strategic Bomber
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'strategicbomber', -1, 8, ShopRankRequirements.strategicbomber, ShopCats.AIAttack) end

bc:addShopItem(2, 'dynamicstatic', -1, 6, ShopRankRequirements.dynamicstatic, ShopCats.AIAttack) -- Static structure Flight
if StartNormal or not CustomFlags['StartNormalFalse'] then 
bc:addShopItem(2, 'cruisemsl', 12, 7, ShopRankRequirements.cruisemsl, ShopCats.AIAttack) -- Cruise missiles
end

-- Zone Upgrades
bc:addShopItem(2, 'zinf', -1, 1, ShopRankRequirements.zinf, ShopCats.ZoneUpgrades) -- add infantry to a zone
bc:addShopItem(2, 'zarm', -1, 2, ShopRankRequirements.zarm, ShopCats.ZoneUpgrades) -- add armour group to a zone
bc:addShopItem(2, 'zhawk', -1, 3, ShopRankRequirements.zhawk, ShopCats.ZoneUpgrades) -- HAWK system
if Era == 'Modern' or (AvailableShopItems and AvailableShopItems.zsam) then
	bc:addShopItem(2, 'zsam', -1, 4, ShopRankRequirements.zsam, ShopCats.ZoneUpgrades) -- NASAMS system
end
if Era == 'Modern' or (AvailableShopItems and AvailableShopItems.zcram) then
	bc:addShopItem(2, 'zcram', -1, 10, ShopRankRequirements.zcram, ShopCats.ZoneUpgrades) -- C-RAM
end
if GlobalSettings.pvpEnabled == true and bc.shopItems['zpantsir'] then
	bc:addShopItem(2, 'zpantsir', -1, 10.5, ShopRankRequirements.zcram, ShopCats.ZoneUpgrades)
end
if bc.shopItems['zirist'] then
	bc:addShopItem(2, 'zirist', -1, 4.5, ShopRankRequirements.zirist, ShopCats.ZoneUpgrades)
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
if Era ~= 'Vietnam' or (AvailableShopItems and AvailableShopItems.zgci) then
    bc:addShopItem(2, 'zgci', -1, 12, ShopRankRequirements.zgci, ShopCats.ZoneUpgrades) -- GCI station.
end

do
	for _, radar in ipairs({
		{source='Blue EWR', name='Blue EWR Upgrade', side=2},
		{source='Red EWR Fixed 1', name='Red EWR Upgrade', side=1},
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

if GlobalSettings.pvpEnabled == true then
	if Era == 'Modern' or (AvailableShopItems and AvailableShopItems.rzgci) then
		local source = _DATABASE.Templates.Groups['Red EWR Fixed 1']
		if source then
			assert(source.CoalitionID == coalition.side.RED, "Red GCI seed must be national Red")
			local template = UTILS.DeepCopy(source.Template)
			template.name = 'RedGCI'
			template.hidden, template.hiddenOnMFD, template.hiddenOnPlanner = false, false, false
			for index, unit in ipairs(template.units) do unit.name = 'RedGCI-unit-' .. tostring(index) end
			for _, task in ipairs(template.route.points[1].task.params.tasks) do
				if task.id == 'WrappedAction' and task.params.action.id == 'SetInvisible' then task.params.action.params.value = false end
			end
			GROUP:NewTemplate(template,coalition.side.RED,source.CategoryID,source.CountryID)
		end
	end
	local redDefenseSelector = {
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
		{ id='rzpantsir', template='Red SAM SHORAD Pantsir S1', label='Pantsir', tier='zcram', modernOnly=true },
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
			and (defense.id ~= 'rzpantsir' or PvPRedPantsir ~= false)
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

-- JTAC & Intel
bc:addShopItem(2, 'jtac', -1, 1, ShopRankRequirements.jtac, ShopCats.JTACIntel) -- Airborne JTAC mission
bc:addShopItem(2, 'smoke', -1, 2, ShopRankRequirements.smoke, ShopCats.JTACIntel) -- smoke on target
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'smoke', -1, 2, ShopRankRequirements.smoke, ShopCats.JTACIntel) end
bc:addShopItem(2, 'flare', -1, 3, ShopRankRequirements.flare, ShopCats.JTACIntel) -- flare on target
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'flare', -1, 3, ShopRankRequirements.flare, ShopCats.JTACIntel) end
bc:addShopItem(2, 'illum', -1, 4, ShopRankRequirements.illum, ShopCats.JTACIntel) -- illumination bomb
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'illum', -1, 4, ShopRankRequirements.illum, ShopCats.JTACIntel) end
bc:addShopItem(2, 'intel', -1, 5, ShopRankRequirements.intel, ShopCats.JTACIntel) -- Intel
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'intel', -1, 5, ShopRankRequirements.intel, ShopCats.JTACIntel) end
if GlobalSettings.pvpEnabled ~= true or Era ~= 'Vietnam' then
bc:addShopItem(2, '9lineam', -1, 6, ShopRankRequirements['9lineam'], ShopCats.JTACIntel) -- free jtac
bc:addShopItem(2, '9linefm', -1, 7, ShopRankRequirements['9linefm'], ShopCats.JTACIntel) -- free jtac
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, '9lineam', -1, 6, ShopRankRequirements['9lineam'], ShopCats.JTACIntel)
	bc:addShopItem(1, '9linefm', -1, 7, ShopRankRequirements['9linefm'], ShopCats.JTACIntel)
end
end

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
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'capture', -1, 1, ShopRankRequirements.capture, ShopCats.LogisticsStrategic)
	bc:addShopItem(1, 'supplies2', -1, 3, ShopRankRequirements.supplies2, ShopCats.LogisticsStrategic)
end
if AllowScriptedSupplies then
    bc:addShopItem(2, 'supplies', -1, 4, ShopRankRequirements.supplies, ShopCats.LogisticsStrategic) -- fully upgrade friendly zone
    if GlobalSettings.pvpEnabled == true then
        bc:addShopItem(1, 'supplies', -1, 4, ShopRankRequirements.supplies, ShopCats.LogisticsStrategic)
    end
end
bc:addShopItem(2, 'zlogc', -1, 5, ShopRankRequirements.zlogc, ShopCats.LogisticsStrategic) -- upgrade zone to logistic center
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'zlogc', -1, 5, ShopRankRequirements.zlogc, ShopCats.LogisticsStrategic) end
bc:addShopItem(2, 'zwhrepair', -1, 5.5, ShopRankRequirements.zlogc, ShopCats.LogisticsStrategic) -- repair warehouse
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'zwhrepair', -1, 5.5, ShopRankRequirements.zlogc, ShopCats.LogisticsStrategic) end
bc:addShopItem(2, 'zsup3', -1, 6, ShopRankRequirements.zsup3, ShopCats.LogisticsStrategic) -- add 3 supplies to a zone
if WarehouseLogistics then
    bc:addShopItem(2, 'zwh50', -1, 7, ShopRankRequirements.zwh50, ShopCats.LogisticsStrategic) -- resupply warehouse with 50
end

-- Other Support
bc:addShopItem(2, 'dynamicarco', 1, 1, ShopRankRequirements.dynamicarco, ShopCats.OtherSupport) -- Navy tanker
bc:addShopItem(2, 'dynamictexaco', 1, 2, ShopRankRequirements.dynamictexaco, ShopCats.OtherSupport) -- Airforce tanker
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'dynamicarco', 1, 1, ShopRankRequirements.dynamicarco, ShopCats.OtherSupport)
	bc:addShopItem(1, 'dynamictexaco', 1, 2, ShopRankRequirements.dynamictexaco, ShopCats.OtherSupport)
end
bc:addShopItem(2, 'farphere', -1, 3, ShopRankRequirements.farphere, ShopCats.OtherSupport) -- deploy FARP
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'farphere', -1, 3, ShopRankRequirements.farphere, ShopCats.OtherSupport)
end
supplyZones = {
	'Red Carrier',
	'Batumi',	
	'Kobuleti', 
	'Senaki', 
	'Kutaisi', 
	'India',
	'Sukhumi', 
	'Gudauta', 
	'Sochi',
	'Delta',
	'Charlie',
	'Bravo',
	'Gelendzhik',
	'Novorossiysk',
	'Anapa',
	'Krymsk',
	'Alpha',
	'Krasnodar-Center',
	'Krasnodar-Pashkovsky',
	'Echo',
	'Maykop',
	'Foxtrot',
	'Golf',
	'Hotel',
	'Mineralnye',
	'Nalchik',
	'Mozdok',
	'Beslan',
	'Juliett',
	'Kilo',
	'Lima',
	'Soganlug',
	'Tbilisi',
	'Vaziani'
}

TerritoryOverlayOuterDrawPushMeters = 500000

lc = LogisticCommander:new({battleCommander = bc, supplyZones = supplyZones})
if GlobalSettings.pvpEnabled then
	bc:initRunwayMissions(coalition.side.BLUE)
	bc:initRunwayMissions(coalition.side.RED)
else
	bc:initRunwayMissions()
end
if GlobalSettings.pvpEnabled then
	bc:initCasMissions(coalition.side.BLUE)
	bc:initCasMissions(coalition.side.RED)
else
	bc:initCasMissions()
end
if GlobalSettings.pvpEnabled then
	bc:initDeadMissions(coalition.side.BLUE)
	bc:initDeadMissions(coalition.side.RED)
else
	bc:initDeadMissions()
end
if GlobalSettings.pvpEnabled then
	bc:initSeadMissions(coalition.side.BLUE)
	bc:initSeadMissions(coalition.side.RED)
else
	bc:initSeadMissions()
end
if GlobalSettings.pvpEnabled then
	bc.reconMissionTracker = {nextSlotIndex = 1, scheduled = false}
	bc:initReconMissions(coalition.side.RED)
	bc:initReconMissions(coalition.side.BLUE)
else
	bc:initReconMissions()
end
bc.seadMissionRegularSlots = bc.seadMissionMaxSlots
bc.seadMissionDefenceReserveSlot = bc.seadMissionRegularSlots + 1
bc.seadMissionMaxSlots = bc.seadMissionDefenceReserveSlot
if GlobalSettings.pvpEnabled then
	bc:resetSeadMissionSlot(bc.seadMissionDefenceReserveSlot, coalition.side.BLUE)
	bc:resetSeadMissionSlot(bc.seadMissionDefenceReserveSlot, coalition.side.RED)
else
	bc:resetSeadMissionSlot(bc.seadMissionDefenceReserveSlot)
end
lc:init()

bc:loadFromDisk()
if not bc.shopItems['zirist'] then bc:removeShopItem(2, 'zirist') end
if not bc.shopItems['ziristpve'] then bc:removeShopItem(2, 'ziristpve') end
if GlobalSettings.pvpEnabled == true then
	zones.redcarrier.side = 0
	zones.redcarrier.active = false
	zones.hidden4.side, zones.hidden4.active = 0, false
	zones.hidden5.side, zones.hidden5.active = 0, false
	zones.hidden6.side, zones.hidden6.active = 0, false
	zones.hidden7.side, zones.hidden7.active = 0, false
end
-- Defense shop era availability also applies to restored shop entries.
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
elseif GlobalSettings.pvpEnabled and bc.saveLoaded then
    -- Older PvP saves used the fixed Red-Anapa / Blue-Vaziani orientation.
    StartNormal = false
    CustomFlags['StartNormalFalse'] = true
else
    CustomFlags['StartNormalFalse'] = not StartNormal
    StartNormal = not CustomFlags['StartNormalFalse']
end

if GlobalSettings.pvpEnabled then
    local startingPercent = bc.saveLoaded and CustomFlags.PvPStartingTerritoryPercent or nil
    if startingPercent == nil then
        startingPercent = bc.saveLoaded and 0 or (PvPStartingTerritoryPercent or 0)
    end
    assert(startingPercent == 0 or startingPercent == 20 or startingPercent == 30 or startingPercent == 40 or startingPercent == 50,
        "PvP starting territory must be20,30,40 or50 percent per coalition")
    CustomFlags.PvPStartingTerritoryPercent = startingPercent
    GlobalSettings.pvpStartingTerritoryPercent = startingPercent
    if startingPercent > 0 then
        local territoryCount = #pvpStartingTerritoryOrder[1] + #pvpStartingTerritoryOrder[2]
        local quota = math.floor(territoryCount * startingPercent / 100 + 0.5)
        for side, order in ipairs(pvpStartingTerritoryOrder) do
            for index, key in ipairs(order) do
                pvpStartingOwners[key] = index <= quota and side or 0
            end
        end
        -- Industrial sites follow their connected territorial region, outside its quota.
        pvpStartingOwners.miningfacility = pvpStartingOwners.batumi
        pvpStartingOwners.secrettechfacility = pvpStartingOwners.sukhumi
        pvpStartingOwners.insurgentcamp = pvpStartingOwners.india ~= 0 and pvpStartingOwners.india or pvpStartingOwners.isunderi
        pvpStartingOwners.ammonitiondepo = pvpStartingOwners.sochi
        pvpStartingOwners.tankfactory = pvpStartingOwners.krasnodarc ~= 0 and pvpStartingOwners.krasnodarc or pvpStartingOwners.holmskiy
    end
    -- Saved ownership wins; only fresh or newly added zones use the starting layout.
    for key, side in pairs(pvpStartingOwners) do
        local zoneObj = zones[key]
        if not bc.saveLoaded or not zonePersistance.zones[zoneObj.zone] then
            if StartNormal and side ~= 0 then side = 3 - side end
            zoneObj.side = side
            zoneObj._regularSupplyEfficiencySide = side
        end
        if startingPercent > 0 then zoneObj.NeutralAtStart = false end
    end
    kutaisiSuffix = (StartNormal == false) and '-OtherWay' or ''
    kutaisiSeadGrp = kutaisiSeadBase .. kutaisiSuffix
    kutaisiBombGrp = 'Kutaisi-bomb-Attack' .. kutaisiSuffix
end

local startNormalFalseAfterInit = not GlobalSettings.pvpEnabled and not StartNormal

if not bc.saveLoaded then
    applyRandomRedUpgrades()
    applyRandomBlueUpgrades()

    if GlobalSettings.pvpEnabled then
        zones.anapa.LogisticCenter = true
        zones.vaziani.LogisticCenter = true
        zones.anapa._regularSupplyStockSide = zones.anapa.side
        zones.anapa._regularSupplyReady = zones.anapa:_regularSupplyMaxStock()
        zones.vaziani._regularSupplyStockSide = zones.vaziani.side
        zones.vaziani._regularSupplyReady = zones.vaziani:_regularSupplyMaxStock()
    elseif not StartNormal then
        zones.soganlug.LogisticCenter = true
        zones.vaziani.LogisticCenter = true
        zones.tbilisi.LogisticCenter = true
		DestroyOnce = true
    else
        zones.anapa.LogisticCenter = true
		bc:addConnection("Gelendzhik","SAM-Bravo")
		DestroySamGolfOnce = true
    end
else
    applyRandomUpgradesForNewZonesOnly()
    if not GlobalSettings.pvpEnabled and StartNormal then
		bc:addConnection("Gelendzhik","SAM-Bravo")
    end
end

if GlobalSettings.pvpEnabled then
	bc:addConnection("Gelendzhik","SAM-Bravo")
end

if zones.insurgencygriddl22.side == 1 then
bc:addConnection("Krymsk", "Insurgency Grid DL22")
end
if zones.insurgencygridmn47.side == 1 then
bc:addConnection("Beslan", "Insurgency Grid MN47")
end
if zones.insurgencygridfj98.side == 1 then
bc:addConnection("Golf", "Insurgency Grid FJ98")
end
if zones.insurgencygridel70.side == 1 then
bc:addConnection("Maykop", "Insurgency Grid EL70")
end
bc:init()

if GlobalSettings.pvpEnabled then
	if zones.samalpha.suspended then zones.samalpha:resume() end
	if zones.sammike.suspended then zones.sammike:resume() end
end

if startNormalFalseAfterInit then
	bc:addConnection("Novorossiysk","SAM-Bravo")
	bc:addHiddenConnection("Soganlug", "Kutaisi")
	bc:RefreshConnectionsLines("Kutaisi")
end
if not GlobalSettings.pvpEnabled and DestroyOnce then
	
	zones.samlima:disableZone(true)
	zones.sammike:disableZone(true)
end
if not GlobalSettings.pvpEnabled and DestroySamGolfOnce then
	zones.samalpha:disableZone(true)
end

local batumiCarrierUnlock = CustomFlags['StartNormalFalse'] == true and zones.batumi.side == 2
local carriersShouldBeActive = Era ~= 'Vietnam' and (StartNormal or (GlobalSettings.pvpEnabled ~= true and not zones.redcarrier.active) or batumiCarrierUnlock)

if carriersShouldBeActive then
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
	bc:enableCarrierNavigation()
	if carriersShouldBeActive and (not bc.carrierNavigation or not next(bc.carrierNavigation)) then
		if batumiCarrierUnlock and (GlobalSettings.pvpEnabled == true or zones.redcarrier.active) then
			bc:deployCarrierNavigationArea("CVN72_AREA_BATUMI")
		elseif CustomFlags['StartNormalFalse'] == true then
			bc:deployCarrierNavigationArea("CVN72_AREA_SOCHI", true)
		else
			bc:deployCarrierNavigationArea("CVN72_AREA_NOVOROSSIYSK",true)
		end
	end
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_BATUMI", "Batumi", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_SOCHI", "Sochi", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_SOCHI", "Gudauta", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_SOCHI", "Delta", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_SOCHI", "Bravo", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_SOCHI", "Charlie", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_CHARLIE", "Charlie", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_CHARLIE", "Gelendzhik", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_CHARLIE", "Novorossiysk", true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_NOVOROSSIYSK", "Anapa", true)
end

if GlobalSettings.pvpEnabled == true then
bc:initHunter()
else
local HuntNumber = SplashDamage and math.random(8,15) or math.random(6,15)
local AirHuntNumber = math.random(4,8)
bc:initHunter(HuntNumber, AirHuntNumber)
SCHEDULER:New(nil, function() bc:_buildHunterBaseList() end, {}, 1)
end

SCHEDULER:New(nil, function() spawnAwacs(1,nil,10) end, {}, 10)
SCHEDULER:New(nil, function() spawnAwacs(2,nil,10) end, {}, 10)
if GlobalSettings.pvpEnabled == true then
    SCHEDULER:New(nil, function() spawnAwacs(3,nil,10) end, {}, 14)
    SCHEDULER:New(nil, function() spawnAwacs(4,nil,10) end, {}, 14)
end

AWACS_CFG = {
    [1] = { alt=30000, speed=350, hdg=270, leg=15, sep=150 }, -- red
    [2] = { alt=30000, speed=350, hdg=270, leg=15, sep=70 }   -- blue
}
if GlobalSettings.pvpEnabled == true then
    AWACS_CFG[1].sep = 150
    AWACS_CFG[2].sep = 150
end

if GlobalSettings.pvpEnabled == true then
	GlobalSettings.autoSuspendNmBlue = 100   		-- suspend blue zones deeper than this nm
	GlobalSettings.autoSuspendNmRed = 100   		-- suspend red zones deeper than this nm
	GlobalSettings.proximityWakeNm = 50		-- wake zones within this nm of enemy players

else
	GlobalSettings.autoSuspendNmBlue = 70   		-- suspend blue zones deeper than this nm
	GlobalSettings.autoSuspendNmRed = 95   		-- suspend red zones deeper than this nm
end


evc = EventCommander:new({ decissionFrequency=15*60, decissionVariance=10*60, skipChance = 15, strikeFrequency=5*60})
evc:init()
mc = MissionCommander:new({side = 2, battleCommander = bc, checkFrequency = 60})

DynamicHybridConfig = DynamicHybridConfig or {
	enabled = true,
	runOnce = true,
	airMaxNm = 150,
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
	forcedZoneCapabilities = {
		["Tyrini"] = { groundAttack = true },
		["Isunderi"] = { groundAttack = true },
		["Ambrolauri"] = { groundAttack = true },
		["Karaleti"] = { groundAttack = true },
		["Kvomo"] = { groundAttack = true },
		["Guso"] = { groundAttack = true },
		["Digora"] = { groundAttack = true },
		["ZHemtala"] = { groundAttack = true },
		["Terek"] = { groundAttack = true },
		["Revari"] = { groundAttack = true },
		["Chukuli"] = { groundAttack = false, heloCas = true },
		["Hurzuk"] = { groundAttack = false },
		["Mezmay"] = { groundAttack = true },
		["Hady"] = { groundAttack = true },
		["Holmskiy"] = { groundAttack = true },
		["Anastasia"] = { groundAttack = true },
		["Chiora"] = { groundAttack = true },
		["Khashuri"] = { groundAttack = true },
		["Sachhere"] = { groundAttack = true },
		["Luna"] = { groundAttack = true },
		["Tyra"] = { groundAttack = true },
		["Novopavlo"] = { groundAttack = true },
	},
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

----------------------------------------- Destroy SCUDS ---------------------------------------
local Scuds_COOLDOWN = 2700
local lastScuds_COOLDOWN  = -Scuds_COOLDOWN
Group.getByName('Maykop-Scuds'):destroy()
if GlobalSettings.pvpEnabled ~= true then
local maykopScudEvent = {
	id='scuds',
	action = function(event)
	RespawnGroup('Maykop-Scuds')
		RegisterGroupTarget('Maykop-Scuds',100,L10N:Get("SYRIA_MISSION_TARGET_DESTROY_SCUDS"),'scuds')
		timer.scheduleFunction(function(param, time)
			if IsGroupActive('Maykop-Scuds') then
				local scudGrp = GROUP:FindByName('Maykop-Scuds')
				local _,_,_,_,missilesLeft = scudGrp:GetAmmunition()
				if missilesLeft == 0 then return time + (45*60) end
				local tgts = {'Gudauta','Sochi','Sukhumi'}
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
					if bc:_fireAtResolvedZone(choice, nativeLauncher, false, 8) then return false end
					choice._idleAttackHold = true
				trigger.action.outTextForCoalition(2, L10N:Format("CA_EVENT_SCUDS_MAYKOP_LAUNCHING", choice.zone), 15)
					return true
				end, {nativeLauncher:getUnit(1):getPoint(), choice._cz.point})
			end
		end, {}, timer.getTime()+(20*60))
	end,
	canExecute = function(event)
		if event._idleAttackPendingLaunch then return false end
		if ActiveMission['scuds'] then return false end
		if timer.getTime()-lastScuds_COOLDOWN<Scuds_COOLDOWN then return false end
		if math.random(1,100) < 50 then return false end
		local gr = Group.getByName('Maykop-Scuds')
		if gr then return false end

		local maykop = bc:getZoneByName('Maykop')
		if maykop.side ~= 1 or (maykop.suspended and not maykop._idleSuspended) then return false end

		local triggers = {'Sukhumi', 'Sochi'}
		for _,v in ipairs(triggers) do
			local zone = bc:getZoneByName(v)
			if zone.side == 2 and (not zone.suspended or zone._idleSuspended) then
				return true
			end
		end
		
		return false
	end
}
evc:addEvent(maykopScudEvent)
mc:trackMission({
	idleAttackEvent = maykopScudEvent,
	title = LTGet("CA_MISSION_SCUDS_21_TITLE"),
	description = LTGet("CA_MISSION_SCUDS_MAYKOP_DESC"),
	messageStart = L10N:Get("CA_MISSION_SCUDS_MAYKOP_START"),
	messageEnd=function() lastScuds_COOLDOWN=timer.getTime() return L10N:Get("SYRIA_MISSION_SCUDS_END") end,
    startAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('scuds', 2)
    end,
	isActive = function()
		if not ActiveMission['scuds'] then return false end
		if Group.getByName('Maykop-Scuds') then return true end
		ActiveMission['scuds'] = nil
		return false
	end
})
end
------------------------------------- End of Destroy SCUDS ----------------------------------------
---------------------------------------- Intercept Cargo Plane ---------------------------------------
local Cargo_COOLDOWN = 2700
local lastCargo_COOLDOWN   = -Cargo_COOLDOWN
local cargoInterceptSuffix = (StartNormal == false) and '-OtherWay' or ''
Group.getByName('evt-cargointercept1'):destroy()
Group.getByName('evt-cargointercept2'):destroy()
Group.getByName('evt-cargointercept3'):destroy()
Group.getByName('evt-cargointercept4'):destroy()
Group.getByName('evt-cargointercept1-OtherWay'):destroy()
Group.getByName('evt-cargointercept2-OtherWay'):destroy()
Group.getByName('evt-cargointercept3-OtherWay'):destroy()
Group.getByName('evt-cargointercept4-OtherWay'):destroy()
if GlobalSettings.pvpEnabled ~= true then
evc:addEvent({
	id='cargointercept',
	action=function()
		local planes
		local maykop = bc.indexedZones['Maykop']
		local sochi = bc.indexedZones['Sochi']
		local anapa = bc.indexedZones['Anapa']
		local mineralnye = bc.indexedZones['Mineralnye']
		if maykop.side==1 and (not maykop.suspended or maykop._idleSuspended) then
			planes={'evt-cargointercept1' .. cargoInterceptSuffix}
		elseif sochi.side==1 and (not sochi.suspended or sochi._idleSuspended) then
			planes={'evt-cargointercept2' .. cargoInterceptSuffix}
		elseif anapa.side==1 and (not anapa.suspended or anapa._idleSuspended) then
			planes={'evt-cargointercept3' .. cargoInterceptSuffix}
		elseif mineralnye.side==1 and (not mineralnye.suspended or mineralnye._idleSuspended) then
			planes={'evt-cargointercept4' .. cargoInterceptSuffix}
		else
			return
		end
		RespawnGroup(planes[1])
		RegisterGroupTarget(planes[1],500,L10N:Get("SYRIA_MISSION_INTERCEPT_CARGO_TITLE"),'cargointercept')

	end,
	canExecute=function()
		if ActiveMission['cargointercept'] then return false end
		if timer.getTime() - lastCargo_COOLDOWN < Cargo_COOLDOWN then return false end
		if math.random(1,100)<70 then return false end
		if bc:getZoneByName('Maykop').side == 2 and bc:getZoneByName('Sochi').side == 2 and bc:getZoneByName('Anapa').side == 2 and bc:getZoneByName('Mineralnye').side == 2 then return false end
		return true
	end
})
mc:trackMission({
    title = LTGet("SYRIA_MISSION_INTERCEPT_CARGO_TITLE"),
    description = LTGet("CA_MISSION_INTERCEPT_CARGO_DESC"),
    messageStart = L10N:Get("SYRIA_MISSION_INTERCEPT_CARGO_START"),
    messageEnd =function() lastCargo_COOLDOWN=timer.getTime() return L10N:Get("SYRIA_MISSION_INTERCEPT_CARGO_END") end,
    startAction = function() 
        if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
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
        if Group.getByName('evt-cargointercept4') then return true end
        if Group.getByName('evt-cargointercept1-OtherWay') then return true end
        if Group.getByName('evt-cargointercept2-OtherWay') then return true end
        if Group.getByName('evt-cargointercept3-OtherWay') then return true end
        if Group.getByName('evt-cargointercept4-OtherWay') then return true end
		ActiveMission['cargointercept'] = nil
        return false
    end
})
end
------------------------------------ End of Intercept Cargo Plane ------------------------------------
---------------------------------------- Intercept Enemy Ships ---------------------------------------
local Ship_COOLDOWN = 2700
local lastShip_COOLDOWN   = -Ship_COOLDOWN
Group.getByName('evt-shiptercept1'):destroy()
Group.getByName('evt-shiptercept2'):destroy()
Group.getByName('evt-shiptercept3'):destroy()
local shipDieEvent = nil
local shipInterceptEvent = {
	id='shiptercept',
	action=function(event)
		local ships={'evt-shiptercept1','evt-shiptercept2','evt-shiptercept3'}
		local targets={'Gudauta','Sochi','Sukhumi'}
		local children={'Gudauta Red Infantry Group','Sochi Red Infantry Group','Sukhumi Red Infantry Group'}
		local choice=math.random(1,#ships)
		local target = choice == 2 and event._launchSochi or bc:getZoneByName(targets[choice])
		local owner = {side=1, zoneCommander=event._launchSource}
		event._launchSource, event._launchSochi = nil, nil
		local spawned
		owner.idleAttackIsActive = function()
			return (spawned and spawned:isExist() and spawned:getSize() > 0) or IsGroupActive(children[choice])
		end
		local function launch()
			if owner.zoneCommander.side ~= 1 or (owner.zoneCommander.suspended and not owner.zoneCommander._idleSuspended) then return false end
			local group = RespawnGroup(ships[choice])
			if not group then return false end
			spawned = group:GetDCSObject()
			RegisterGroupTarget(ships[choice],500,L10N:Get("SYRIA_MISSION_TARGET_DESTROY_CARGO_SHIP"),'shiptercept')
			return true
		end
		if target.side == 0 then return launch() end
		return mc:launchIdleAttack(event, owner, target, launch)
	end,
	canExecute=function(event)
		event._launchSource, event._launchSochi = nil, nil
		if event._idleAttackPendingLaunch then return false end
		if ActiveMission['shiptercept'] then return false end
		if timer.getTime() - lastShip_COOLDOWN < Ship_COOLDOWN then return false end
		if math.random(1,100)<70 then return false end
		local carrier = bc:getZoneByName('Red Carrier')
		if carrier.side~=2 or (carrier.suspended and not carrier._idleSuspended) then return false end
		local source = bc:getZoneByName('Novorossiysk')
		if source.side~=1 or (source.suspended and not source._idleSuspended) then return false end
		local target = bc:getZoneByName('Sochi')
		if target.side~=2 or (target.suspended and not target._idleSuspended) then return false end
		if Group.getByName('evt-shiptercept1') then return false end
		if Group.getByName('evt-shiptercept2') then return false end
		if Group.getByName('evt-shiptercept3') then return false end
		event._launchSource, event._launchSochi = source, target
		return true
	end
}
evc:addEvent(shipInterceptEvent)
mc:trackMission({
    title = LTGet("CA_MISSION_DESTROY_BATTLE_SHIPS_TITLE"),
    idleAttackEvent = shipInterceptEvent,
    description = LTGet("CA_MISSION_DESTROY_BATTLE_SHIPS_DESC"),
    messageStart = L10N:Get("CA_MISSION_DESTROY_BATTLE_SHIPS_START"),
	messageEnd =function() lastShip_COOLDOWN=timer.getTime() return L10N:Get("CA_MISSION_DESTROY_BATTLE_SHIPS_END") end,
    startAction = function()
        if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelGroupTargetMission('shiptercept', 2)
    end,
    isActive = function()
		if not ActiveMission['shiptercept'] then return false end
		if Group.getByName('evt-shiptercept1') then return true end
		if Group.getByName('evt-shiptercept2') then return true end
		if Group.getByName('evt-shiptercept3') then return true end
		ActiveMission['shiptercept'] = nil
		return false
    end
})
----------------------------------- End of Intercept Enemy Ships ---------------------------------
------------------------------------------------ Bomber event ---------------------------------------------
mc:trackMission({
	title = LTGet("SYRIA_MISSION_INTERCEPT_BOMBERS_TITLE"),
	description = function(T)
		local desc = LT(T):Get("SYRIA_MISSION_INTERCEPT_BOMBERS_DESC")
		local st = StrategicBomber.GetState(1)
		if st and not (GlobalSettings.pvpEnabled == true and st.shopItem) and st.spawnZone and st.targetZone then
			desc = desc .. "\n\n" .. LT(T):Format("SYRIA_MISSION_INTERCEPT_BOMBERS_DESC_DETAIL", st.spawnZone, st.targetZone)
		end
		return desc
	end,
	messageStart = function(T)
		local msg = LT(T):Get("SYRIA_MISSION_INTERCEPT_BOMBERS_START")
		local st = StrategicBomber.GetState(1)
		if st and not (GlobalSettings.pvpEnabled == true and st.shopItem) and st.spawnZone and st.targetZone then
			msg = msg .. "\n\n" .. LT(T):Format("SYRIA_MISSION_INTERCEPT_BOMBERS_START_DETAIL", st.spawnZone, st.targetZone)
		end
		return msg
	end,
	messageEnd=function(T)
		local st = GlobalSettings.pvpEnabled == true and StrategicBomber.GetState(1)
		if not (st and st.shopItem) then StrategicBomber.Clear(1) end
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
		local st = GlobalSettings.pvpEnabled == true and StrategicBomber.GetState(1)
		if not (st and st.shopItem) then bc:cancelGroupTargetMission('bomb', 2) end
	end,
	isActive = function()
		if GlobalSettings.pvpEnabled == true then
			local active, st = StrategicBomber.IsMissionActive(1)
			return active and not (st and st.shopItem)
		end
		return StrategicBomber.IsMissionActive(1)
	end
})

-------------------------------------------- End of Bomber event ------------------------------------------

---------------------------------------- Airstrike ---------------------------------------
local airstrike_COOLDOWN = 2700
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
	pveOnly = true,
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
---------------------------------------- End of airstrike --------------------------------------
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

end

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
end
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



end
seadTargets = {}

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

if GlobalSettings.pvpEnabled then
	mc:registerDeadMissions(coalition.side.RED)
	mc:registerDeadMissions(coalition.side.BLUE)
else
	mc:registerDeadMissions()
end


---------------------------------------------------------------------
--                         RECON MISSION                           --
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
				bc.reconMissions.cooldownByTarget[target] = timer.getTime() + 900
				startZoneIntel(target, 10 * 60, 2)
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

if GlobalSettings.pvpEnabled then
	for ownerSide = coalition.side.RED, coalition.side.BLUE do
		for slotIndex = 1, bc.reconMissionMaxSlots do RegisterDirectorReconMission(slotIndex, ownerSide) end
	end
else
for slotIndex = 1, bc.reconMissionMaxSlots do
	RegisterDirectorReconMission(slotIndex)
end
end
--                    End of RECON MISSION                         --
---------------------------------------------------------------------
--------------------- Artillery STRIKE MISSION ----------------------
mc:trackMission({
    title = LTGet("SYRIA_MISSION_ARTY_TITLE"),
    description = LTFormat("SYRIA_MISSION_ARTY_DESC", "Krymsk", "Alpha"),
    messageStart = L10N:Get("SYRIA_MISSION_ARTY_START"),
    messageEnd = L10N:Get("SYRIA_MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget(alphaAttackKrymskArty,250,L10N:Get("SYRIA_MISSION_ARTY_TITLE"),alphaAttackKrymskArty)
    end,
    endAction = function()
		bc:cancelGroupTargetMission(alphaAttackKrymskArty, 2)
    end,
    isActive = function()
        if not ActiveMission[alphaAttackKrymskArty] then return false end
        if Group.getByName(alphaAttackKrymskArty) then return true end
        ActiveMission[alphaAttackKrymskArty] = nil
        return false
    end
})

mc:trackMission({
    title = LTGet("SYRIA_MISSION_ARTY_TITLE"),
    description = LTFormat("SYRIA_MISSION_ARTY_DESC", "Anapa", "Krymsk"),
    messageStart = L10N:Get("SYRIA_MISSION_ARTY_START"),
    messageEnd = L10N:Get("SYRIA_MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('Krymsk-attack-Anapa-Arty',250,L10N:Get("SYRIA_MISSION_ARTY_TITLE"),'Krymsk-attack-Anapa-Arty')
    end,
    endAction = function()
		bc:cancelGroupTargetMission('Krymsk-attack-Anapa-Arty', 2)
    end,
    isActive = function()
        if not ActiveMission['Krymsk-attack-Anapa-Arty'] then return false end
        if Group.getByName('Krymsk-attack-Anapa-Arty') then return true end
        ActiveMission['Krymsk-attack-Anapa-Arty'] = nil
        return false
    end
})

mc:trackMission({
    title = LTGet("SYRIA_MISSION_ARTY_TITLE"),
    description = LTFormat("SYRIA_MISSION_ARTY_DESC", "Gelendzhik", "Novorossiysk"),
    messageStart = L10N:Get("SYRIA_MISSION_ARTY_START"),
    messageEnd = L10N:Get("SYRIA_MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget(novorossiyskAttackGelendzhikArty,250,L10N:Get("SYRIA_MISSION_ARTY_TITLE"),novorossiyskAttackGelendzhikArty)
    end,
    endAction = function()
		bc:cancelGroupTargetMission(novorossiyskAttackGelendzhikArty, 2)
    end,
    isActive = function()
        if not ActiveMission[novorossiyskAttackGelendzhikArty] then return false end
        if Group.getByName(novorossiyskAttackGelendzhikArty) then return true end
        ActiveMission[novorossiyskAttackGelendzhikArty] = nil
        return false
    end
})

mc:trackMission({
    title = LTGet("SYRIA_MISSION_ARTY_TITLE"),
    description = LTFormat("SYRIA_MISSION_ARTY_DESC", "Sukhumi", "Gudauta"),
    messageStart = L10N:Get("SYRIA_MISSION_ARTY_START"),
    messageEnd = L10N:Get("SYRIA_MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('Gudauta-attack-Sukhumi-Arty',250,L10N:Get("SYRIA_MISSION_ARTY_TITLE"),'Gudauta-attack-Sukhumi-Arty')
    end,
    endAction = function()
		bc:cancelGroupTargetMission('Gudauta-attack-Sukhumi-Arty', 2)
    end,
    isActive = function()
        if not ActiveMission['Gudauta-attack-Sukhumi-Arty'] then return false end
        if Group.getByName('Gudauta-attack-Sukhumi-Arty') then return true end
        ActiveMission['Gudauta-attack-Sukhumi-Arty'] = nil
        return false
    end
})

mc:trackMission({
    title = LTGet("SYRIA_MISSION_ARTY_TITLE"),
    description = LTFormat("SYRIA_MISSION_ARTY_DESC", "Maykop", "Foxtrot"),
    messageStart = L10N:Get("SYRIA_MISSION_ARTY_START"),
    messageEnd = L10N:Get("SYRIA_MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('Foxtrot-attack-Maykop-Arty',250,L10N:Get("SYRIA_MISSION_ARTY_TITLE"),'Foxtrot-attack-Maykop-Arty')
    end,
    endAction = function()
		bc:cancelGroupTargetMission('Foxtrot-attack-Maykop-Arty', 2)
    end,
    isActive = function()
        if not ActiveMission['Foxtrot-attack-Maykop-Arty'] then return false end
        if Group.getByName('Foxtrot-attack-Maykop-Arty') then return true end
        ActiveMission['Foxtrot-attack-Maykop-Arty'] = nil
        return false
    end
})

--[[ mc:trackMission({
    title = "Destroy artillery",
    description = "Artillery has been spotted heading towards Senaki from the direction of Kutaisi.\nDestroy them before they get in range.",
    messageStart = "New mission: Destroy artillery headed toward Senaki",
    messageEnd = "Mission ended: Destroy artillery",
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('Kutaisi-attack-Senaki-Arty',250,'Destroy artillery','Kutaisi-attack-Senaki-Arty')
    end,
    endAction = function()
    end,
    isActive = function()
        if not ActiveMission['Kutaisi-attack-Senaki-Arty'] then return false end
        if Group.getByName('Kutaisi-attack-Senaki-Arty') then return true end
        ActiveMission['Kutaisi-attack-Senaki-Arty'] = nil
        return false
    end
}) ]]

mc:trackMission({
    title = LTGet("SYRIA_MISSION_ARTY_TITLE"),
    description = LTFormat("SYRIA_MISSION_ARTY_DESC", "Mineralnye", "Nalchik"),
    messageStart = L10N:Get("SYRIA_MISSION_ARTY_START"),
    messageEnd = L10N:Get("SYRIA_MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('Nalchik-attack-Mineralnye-Arty',250,L10N:Get("SYRIA_MISSION_ARTY_TITLE"),'Nalchik-attack-Mineralnye-Arty')
    end,
    endAction = function()
		bc:cancelGroupTargetMission('Nalchik-attack-Mineralnye-Arty', 2)
    end,
    isActive = function()
        if not ActiveMission['Nalchik-attack-Mineralnye-Arty'] then return false end
        if Group.getByName('Nalchik-attack-Mineralnye-Arty') then return true end
        ActiveMission['Nalchik-attack-Mineralnye-Arty'] = nil
        return false
    end
})

mc:trackMission({
    title = LTGet("SYRIA_MISSION_ARTY_TITLE"),
    description = LTFormat("SYRIA_MISSION_ARTY_DESC", "Mozdok", "Nalchik"),
    messageStart = L10N:Get("SYRIA_MISSION_ARTY_START"),
    messageEnd = L10N:Get("SYRIA_MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('Nalchik-attack-Mozdok-Arty',250,L10N:Get("SYRIA_MISSION_ARTY_TITLE"),'Nalchik-attack-Mozdok-Arty')
    end,
    endAction = function()
		bc:cancelGroupTargetMission('Nalchik-attack-Mozdok-Arty', 2)
    end,
    isActive = function()
        if not ActiveMission['Nalchik-attack-Mozdok-Arty'] then return false end
        if Group.getByName('Nalchik-attack-Mozdok-Arty') then return true end
        ActiveMission['Nalchik-attack-Mozdok-Arty'] = nil
        return false
    end
})





---------------------------------------------------------------------
--                          CAP MISSION                            --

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



end

--                    End of CAP MISSION                           --
---------------------------------------------------------------------

---------------------------------------------------------------------
--                          CAS MISSION                            --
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
			return L10N:Get("MISSION_CAS_END")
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
--                    End of CAS MISSION                           --
---------------------------------------------------------------------
---------------------------------------------------------------------
--                     		ESCORT MISSION                         --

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

if GlobalSettings.pvpEnabled then
	for ownerSide = 1, 2 do
		for slotIndex = 1, bc.runwayMissionMaxSlots do
			RegisterDirectorRunwayMission(slotIndex, ownerSide)
		end
	end
else
for slotIndex = 1, bc.runwayMissionMaxSlots do
	RegisterDirectorRunwayMission(slotIndex)
end
end
---------------------------------------------------------------------
--                      END OF RUN WAY STRIKE MISSION              --



local sceneryList = {
  ["StrikeTarget"] = {SCENERY:FindByZoneName("StrikeTarget")},
  ["StrikeTarget1"] = {SCENERY:FindByZoneName("StrikeTarget1")},
  ["StrikeTarget2"] = {SCENERY:FindByZoneName("StrikeTarget2")},
  ["RightHandMan"] = {SCENERY:FindByZoneName("RightHandMan")},
  ["LefttHandMan"] = {SCENERY:FindByZoneName("LefttHandMan")},
  ["StrikeVaziani"] = {SCENERY:FindByZoneName("StrikeVaziani")},
  ["SamDeltaWarehouse"] = {SCENERY:FindByZoneName("SamDeltaWarehouse")},
  ["SamEchoWarehouse"] = {SCENERY:FindByZoneName("SamEchoWarehouse")},
  ["SamGolfWarehouse"] = {SCENERY:FindByZoneName("SamGolfWarehouse")},
  ["SamAlphaWarehouse"] = {SCENERY:FindByZoneName("SamAlphaWarehouse")},
  ["SamHotelWarehouse"] = {SCENERY:FindByZoneName("SamHotelWarehouse")},
  ["SamJuliettWarehouse"] = {SCENERY:FindByZoneName("SamJuliettWarehouse")},
  ["SamKiloWarehouse"] = {SCENERY:FindByZoneName("SamKiloWarehouse")},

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
--------------------------- Strike High value target ---------------------------
if GlobalSettings.pvpEnabled ~= true then
evc:addEvent({
	id = 'StrikeTarget',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['StrikeTarget'][1] or SCENERY:FindByZoneName('StrikeTarget')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "StrikeTarget"),30)
			return
		end
		RegisterScoreTarget('StrikeTarget',tgt,1000,L10N:Get("CA_TARGET_HIGH_VALUE_TARGET"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("CA_MISSION_STRIKE_HIGH_VALUE_MARKER"),p,2,false,false)
			MissionMarks['StrikeTarget'] = missionMarkId
		end
	end,
	canExecute = function()
	if CustomFlags["StrikeTarget"] then return false end
	if ActiveMission['StrikeTarget'] then return false end
	if bc:getZoneByName('Sochi').side ~= 2 and bc:getZoneByName('Gelendzhik').side ~= 2 then return false end
	return true
	end,
})
mc:trackMission({
	title = LTGet("CA_MISSION_STRIKE_HIGH_VALUE_TITLE"),
	description = LTGet("CA_MISSION_STRIKE_HIGH_VALUE_DESC"),
	messageStart = L10N:Get("CA_MISSION_STRIKE_HIGH_VALUE_START"),
	messageEnd = L10N:Get("CA_MISSION_STRIKE_HIGH_VALUE_END"),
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
	if CustomFlags["StrikeTarget"] then return false end
	if ActiveMission["StrikeTarget"] then return true end
	  return false
	end,
})
--------------------------end of strike high value target -----------------------------
--------------------------- Strike High value target 1 ---------------------------

evc:addEvent({
	id = 'StrikeTarget1',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['StrikeTarget1'][1] or SCENERY:FindByZoneName('StrikeTarget1')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "StrikeTarget1"),30)
			return
		end
		RegisterScoreTarget('StrikeTarget1',tgt,1000,L10N:Get("CA_TARGET_HIGH_VALUE_TARGET"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("CA_MISSION_STRIKE_ANOTHER_HIGH_VALUE_MARKER"),p,2,false,false)
			MissionMarks['StrikeTarget1'] = missionMarkId
		end
	end,
	canExecute = function()
	if CustomFlags["StrikeTarget1"] then return false end
	if ActiveMission['StrikeTarget1'] then return false end
	local zn = bc:getZoneByName('Kutaisi')
	local zn2 = bc:getZoneByName('Sochi')
	if zn.side ~= 2 and zn2.side ~= 2 then return false end
	return true
	end,
})
mc:trackMission({
	title = LTGet("CA_MISSION_STRIKE_ANOTHER_HIGH_VALUE_TITLE"),
	description = LTGet("CA_MISSION_STRIKE_ANOTHER_HIGH_VALUE_DESC"),
	messageStart = L10N:Get("CA_MISSION_STRIKE_ANOTHER_HIGH_VALUE_START"),
	messageEnd = L10N:Get("CA_MISSION_STRIKE_ANOTHER_HIGH_VALUE_END"),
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
	if CustomFlags["StrikeTarget1"] then return false end
	if ActiveMission['StrikeTarget1'] then return true end
	  return false
	end,
})
end
--------------------------end of strike high value target 1 -----------------------------
--------------------------- Strike High value target 2 ---------------------------
Group.getByName('Red SAM SHORAD SA-15 StrikeTarget2 Fixed'):destroy()
Group.getByName('Red SAM SHORAD SA-8 StrikeTarget2 Fixed'):destroy()
if GlobalSettings.pvpEnabled ~= true then
evc:addEvent({
	id='StrikeTarget2',
	StrikeMission = true,
	action = function()
		local groupname = nil
		if isRedTemplateEnabled("SA-15") then
			groupname = 'Red SAM SHORAD SA-15 StrikeTarget2 Fixed'
		elseif isRedTemplateEnabled("SA-8") then
			groupname = 'Red SAM SHORAD SA-8 StrikeTarget2 Fixed'
		end

		local tgt = sceneryList['StrikeTarget2'][1] or SCENERY:FindByZoneName('StrikeTarget2')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "StrikeTarget2"),30)
			return
		end

		if not groupname then return end
		RespawnGroup(groupname)
		RegisterScoreTarget('StrikeTarget2',tgt,500,L10N:Get("CA_TARGET_HIGH_VALUE_TARGET"),true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("CA_MISSION_STRIKE_HIGH_VALUE_MARKER"),p,2,false,false)
			MissionMarks['StrikeTarget2'] = missionMarkId
		end
	end,
	canExecute = function()
		if CustomFlags["StrikeTarget2"] == true then return false end
		if ActiveMission['StrikeTarget2'] then return false end
		if not isRedTemplateEnabled("SA-15") and not isRedTemplateEnabled("SA-8") then return false end
		local zn = bc:getZoneByName('Sukhumi')
		local zn2 = bc:getZoneByName('Tbilisi')
		if zn.side ~= 2 and zn2.side ~= 2 then return false end
		return true
end
})
mc:trackMission({
	title = LTGet("CA_MISSION_STRIKE_HIGH_VALUE_TITLE"),
	description = LTGet("CA_MISSION_STRIKE_HIGH_VALUE_GROUP_DESC"),
	messageStart = L10N:Get("CA_MISSION_STRIKE_HIGH_VALUE_GROUP_START"),
	messageEnd = L10N:Get("CA_MISSION_STRIKE_HIGH_VALUE_GROUP_END"),
    startAction = function()
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
	end,
	isActive = function()
		if CustomFlags["StrikeTarget2"] then return false end
		if ActiveMission['StrikeTarget2'] then return true end
		return false
	end,
})

end
-----------------------------end of strike high value target 2 -----------------------------
--------------------------- Strike Right Hand Man ---------------------------
Group.getByName('RightHandMan'):destroy()

local SecondManEvent = nil
if GlobalSettings.pvpEnabled ~= true then
evc:addEvent({
    id = 'RightHandMan',
	StrikeMission = true,
    action = function()
        RespawnGroup('RightHandMan')
		RegisterGroupTarget('RightHandMan',500,L10N:Get("CA_TARGET_HIGH_VALUE_GENERAL"),'RightHandMan',true)
    end,
    canExecute = function()
		if CustomFlags["RightHandMan"] == true then return false end
		if ActiveMission['RightHandMan'] then return false end
		local zn = bc:getZoneByName('Krymsk')
		local zn2 = bc:getZoneByName('Mineralnye')
		if zn.side ~= 2 and zn2.side ~= 2 then return false end
		if Group.getByName('RightHandMan') then return false end
        return true
    end
})

mc:trackMission({
	title = LTGet("CA_MISSION_KILL_HIGH_VALUE_GENERAL_TITLE"),
	description = LTGet("CA_MISSION_RIGHT_HAND_MAN_DESC"),

	messageStart = L10N:Get("CA_MISSION_KILL_HIGH_VALUE_GENERAL_START"),
	messageEnd = L10N:Get("CA_MISSION_KILL_HIGH_VALUE_GENERAL_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('RightHandMan')
	end,
	isActive = function()
		if CustomFlags["RightHandMan"] then return false end
		if not ActiveMission['RightHandMan'] then return false end
		if Group.getByName('RightHandMan') then return true end
		ActiveMission['RightHandMan'] = nil
		return false
	end
})
end
----------------------------end of strike right hand man ---------------------------
--------------------------- Strike Left Hand Man ---------------------------
Group.getByName('LefttHandMan'):destroy()
if GlobalSettings.pvpEnabled ~= true then
evc:addEvent({
	id = 'LefttHandMan',
	StrikeMission = true,
	action = function()
		RespawnGroup('LefttHandMan')
		RegisterGroupTarget('LefttHandMan',500,L10N:Get("CA_TARGET_HIGH_VALUE_GENERAL"),'LefttHandMan',true)
	end,
	canExecute = function()
		if CustomFlags["LefttHandMan"] == true then return false end
		if ActiveMission['LefttHandMan'] then return false end
		local zn = bc:getZoneByName('Maykop')
		local zn2 = bc:getZoneByName('Nalchik')
		if zn.side ~= 2 and zn2.side ~= 2 then return false end
		return true
	end
})

mc:trackMission({
	title = LTGet("CA_MISSION_KILL_HIGH_VALUE_GENERAL_TITLE"),
	description = LTGet("CA_MISSION_LEFT_HAND_MAN_DESC"),

	messageStart = L10N:Get("CA_MISSION_KILL_HIGH_VALUE_GENERAL_START"),
	messageEnd = L10N:Get("CA_MISSION_KILL_HIGH_VALUE_GENERAL_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelGroupTargetMission('LefttHandMan')
	end,
	isActive = function()
		if CustomFlags["LefttHandMan"] then return false end
		if not ActiveMission['LefttHandMan'] then return false end
		if Group.getByName('LefttHandMan') then return true end
		ActiveMission['LefttHandMan'] = nil
		return false
	end
})
end
------------------------------end of strike left hand man ---------------------------
--------------------------- Strike Vaziani ---------------------------
Group.getByName('StrikeVaziani'):destroy()
if GlobalSettings.pvpEnabled ~= true then
evc:addEvent({
	id = 'StrikeVaziani',
	StrikeMission = true,
	action = function()
	RespawnGroup('StrikeVaziani')
	RegisterGroupTarget('StrikeVaziani',1000,L10N:Get("CA_TARGET_VAZIANI_SUPPLY_WAREHOUSE"),'StrikeVaziani',true)
	end,
	canExecute = function()
		if CustomFlags["StartNormalFalse"] then return false end
		if CustomFlags["StrikeVaziani"] then return false end
		if ActiveMission['StrikeVaziani'] then return false end
		if bc:getZoneByName('Lima').side ~= 2 or bc:getZoneByName('Vaziani').side ~= 1 then return false end
		return true
	end})

mc:trackMission({
	title = LTGet("CA_MISSION_STRIKE_VAZIANI_TITLE"),
	description = LTGet("CA_MISSION_STRIKE_VAZIANI_DESC"),
	messageStart = L10N:Get("CA_MISSION_STRIKE_VAZIANI_START"),
	messageEnd = L10N:Get("CA_MISSION_STRIKE_VAZIANI_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('StrikeVaziani')
	end,
	isActive = function()
	if CustomFlags["StrikeVaziani"] then return false end
	if bc:getZoneByName('Vaziani').side ~= 1 then ActiveMission['StrikeVaziani'] = nil return false end
	if not ActiveMission['StrikeVaziani'] then return false end
	if Group.getByName('StrikeVaziani') then return true end
	ActiveMission['StrikeVaziani'] = nil
	  return false
	end,
})
--------------------------- end of Strike Vaziani ---------------------------
--------------------------------- SamDeltaWarehouse --------------------------------
evc:addEvent({
	id = 'SamDeltaWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['SamDeltaWarehouse'][1] or SCENERY:FindByZoneName('SamDeltaWarehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "SamDeltaWarehouse"),30)
			return
		end
		RegisterScoreTarget('SamDeltaWarehouse',tgt,500,L10N:Get("MISSION_STRIKE_DEFAULT_TITLE"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("CA_MISSION_STRIKE_SAM_DELTA_WAREHOUSE_TITLE"),p,2,false,false)
			MissionMarks['SamDeltaWarehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['SamDeltaWarehouse'] then return false end
	if CustomFlags["SamDeltaWarehouse"] then return false end
	local sukhumi = bc:getZoneByName('Sukhumi')
	if sukhumi.side ~= 1 or (sukhumi.suspended and not sukhumi._idleSuspended) then return false end
	local defence = bc:getZoneByName('SAM-Foxtrot')
	if defence.side ~= 1 or (defence.suspended and not defence._idleSuspended) then return false end
	if bc:getZoneByName('India').side ~= 2 and bc:getZoneByName('Sochi').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("CA_MISSION_STRIKE_SAM_DELTA_WAREHOUSE_TITLE"),
	description = LTGet("CA_MISSION_STRIKE_SAM_DELTA_WAREHOUSE_DESC"),
	messageStart = L10N:Get("CA_MISSION_STRIKE_SAM_DELTA_WAREHOUSE_START"),
	messageEnd = L10N:Get("CA_MISSION_STRIKE_SAM_DELTA_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('SamDeltaWarehouse')
	end,
	isActive = function()
		if CustomFlags["SamDeltaWarehouse"] then return false end
		if bc:getZoneByName('Sukhumi').side ~= 1 or bc:getZoneByName('SAM-Foxtrot').side ~= 1 then return false end
		if ActiveMission['SamDeltaWarehouse'] then return true end
		return false
	end
})
--------------------------------- end of SamDeltaWarehouse --------------------------------
--------------------------------- SamEchoWarehouse --------------------------------
evc:addEvent({
	id = 'SamEchoWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['SamEchoWarehouse'][1] or SCENERY:FindByZoneName('SamEchoWarehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "SamEchoWarehouse"),30)
			return
		end
		RegisterScoreTarget('SamEchoWarehouse',tgt,500,L10N:Get("MISSION_STRIKE_DEFAULT_TITLE"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("CA_MISSION_STRIKE_SAM_ECHO_WAREHOUSE_TITLE"),p,2,false,false)
			MissionMarks['SamEchoWarehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['SamEchoWarehouse'] then return false end
	if CustomFlags["SamEchoWarehouse"] then return false end
	local sochi = bc:getZoneByName('Sochi')
	if sochi.side ~= 1 or (sochi.suspended and not sochi._idleSuspended) then return false end
	local defence = bc:getZoneByName('SAM-Echo')
	if defence.side ~= 1 or (defence.suspended and not defence._idleSuspended) then return false end
	if bc:getZoneByName('Sukhumi').side ~= 2 and bc:getZoneByName('Maykop').side ~= 2 and bc:getZoneByName('Gelendzhik').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("CA_MISSION_STRIKE_SAM_ECHO_WAREHOUSE_TITLE"),
	description = LTGet("CA_MISSION_STRIKE_SAM_ECHO_WAREHOUSE_DESC"),
	messageStart = L10N:Get("CA_MISSION_STRIKE_SAM_ECHO_WAREHOUSE_START"),
	messageEnd = L10N:Get("CA_MISSION_STRIKE_SAM_ECHO_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('SamEchoWarehouse')
	end,
	isActive = function()
		if CustomFlags["SamEchoWarehouse"] then return false end
		if bc:getZoneByName('Sochi').side ~= 1 or bc:getZoneByName('SAM-Echo').side ~= 1 then return false end
		if ActiveMission['SamEchoWarehouse'] then return true end
		return false
	end
})
--------------------------------- end of SamEchoWarehouse --------------------------------
--------------------------------- SamGolfWarehouse --------------------------------
evc:addEvent({
	id = 'SamGolfWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['SamGolfWarehouse'][1] or SCENERY:FindByZoneName('SamGolfWarehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "SamGolfWarehouse"),30)
			return
		end
		RegisterScoreTarget('SamGolfWarehouse',tgt,500,L10N:Get("MISSION_STRIKE_DEFAULT_TITLE"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("CA_MISSION_STRIKE_SAM_GOLF_WAREHOUSE_TITLE"),p,2,false,false)
			MissionMarks['SamGolfWarehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['SamGolfWarehouse'] then return false end
	if CustomFlags["SamGolfWarehouse"] then return false end
	local anapa = bc:getZoneByName('Anapa')
	if anapa.side ~= 1 or (anapa.suspended and not anapa._idleSuspended) then return false end
	local defence = bc:getZoneByName('SAM-Alpha')
	if defence.side ~= 1 or (defence.suspended and not defence._idleSuspended) then return false end
	if bc:getZoneByName('Krasnodar-Center').side ~= 2 and bc:getZoneByName('Gelendzhik').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("CA_MISSION_STRIKE_SAM_GOLF_WAREHOUSE_TITLE"),
	description = LTGet("CA_MISSION_STRIKE_SAM_GOLF_WAREHOUSE_DESC"),
	messageStart = L10N:Get("CA_MISSION_STRIKE_SAM_GOLF_WAREHOUSE_START"),
	messageEnd = L10N:Get("CA_MISSION_STRIKE_SAM_GOLF_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('SamGolfWarehouse')
	end,
	isActive = function()
		if CustomFlags["SamGolfWarehouse"] then return false end
		if bc:getZoneByName('Anapa').side ~= 1 or bc:getZoneByName('SAM-Alpha').side ~= 1 then return false end
		if ActiveMission['SamGolfWarehouse'] then return true end
		return false
	end
})
--------------------------------- end of SamGolfWarehouse --------------------------------
--------------------------------- SamAlphaWarehouse --------------------------------
evc:addEvent({
	id = 'SamAlphaWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['SamAlphaWarehouse'][1] or SCENERY:FindByZoneName('SamAlphaWarehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "SamAlphaWarehouse"),30)
			return
		end
		RegisterScoreTarget('SamAlphaWarehouse',tgt,500,L10N:Get("MISSION_STRIKE_DEFAULT_TITLE"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("CA_MISSION_STRIKE_SAM_ALPHA_WAREHOUSE_TITLE"),p,2,false,false)
			MissionMarks['SamAlphaWarehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['SamAlphaWarehouse'] then return false end
	if CustomFlags["SamAlphaWarehouse"] then return false end
	local kobuleti = bc:getZoneByName('Kobuleti')
	if kobuleti.side ~= 1 or (kobuleti.suspended and not kobuleti._idleSuspended) then return false end
	local defence = bc:getZoneByName('SAM-India')
	if defence.side ~= 1 or (defence.suspended and not defence._idleSuspended) then return false end
	if bc:getZoneByName('Batumi').side ~= 2 and bc:getZoneByName('Kutaisi').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("CA_MISSION_STRIKE_SAM_ALPHA_WAREHOUSE_TITLE"),
	description = LTGet("CA_MISSION_STRIKE_SAM_ALPHA_WAREHOUSE_DESC"),
	messageStart = L10N:Get("CA_MISSION_STRIKE_SAM_ALPHA_WAREHOUSE_START"),
	messageEnd = L10N:Get("CA_MISSION_STRIKE_SAM_ALPHA_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('SamAlphaWarehouse')
	end,
	isActive = function()
		if CustomFlags["SamAlphaWarehouse"] then return false end
		if bc:getZoneByName('Kobuleti').side ~= 1 or bc:getZoneByName('SAM-India').side ~= 1 then return false end
		if ActiveMission['SamAlphaWarehouse'] then return true end
		return false
	end
})
--------------------------------- end of SamAlphaWarehouse --------------------------------
--------------------------------- SamHotelWarehouse --------------------------------
evc:addEvent({
	id = 'SamHotelWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['SamHotelWarehouse'][1] or SCENERY:FindByZoneName('SamHotelWarehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "SamHotelWarehouse"),30)
			return
		end
		RegisterScoreTarget('SamHotelWarehouse',tgt,500,L10N:Get("MISSION_STRIKE_DEFAULT_TITLE"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("CA_MISSION_STRIKE_SAM_HOTEL_WAREHOUSE_TITLE"),p,2,false,false)
			MissionMarks['SamHotelWarehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['SamHotelWarehouse'] then return false end
	if CustomFlags["SamHotelWarehouse"] then return false end
	local krasnodar = bc:getZoneByName('Krasnodar-Pashkovsky')
	if krasnodar.side ~= 1 or (krasnodar.suspended and not krasnodar._idleSuspended) then return false end
	local defence = bc:getZoneByName('SAM-Charlie')
	if defence.side ~= 1 or (defence.suspended and not defence._idleSuspended) then return false end
	if bc:getZoneByName('Krymsk').side ~= 2 and bc:getZoneByName('Maykop').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("CA_MISSION_STRIKE_SAM_HOTEL_WAREHOUSE_TITLE"),
	description = LTGet("CA_MISSION_STRIKE_SAM_HOTEL_WAREHOUSE_DESC"),
	messageStart = L10N:Get("CA_MISSION_STRIKE_SAM_HOTEL_WAREHOUSE_START"),
	messageEnd = L10N:Get("CA_MISSION_STRIKE_SAM_HOTEL_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('SamHotelWarehouse')
	end,
	isActive = function()
		if CustomFlags["SamHotelWarehouse"] then return false end
		if bc:getZoneByName('Krasnodar-Pashkovsky').side ~= 1 or bc:getZoneByName('SAM-Charlie').side ~= 1 then return false end
		if ActiveMission['SamHotelWarehouse'] then return true end
		return false
	end
})
--------------------------------- end of SamHotelWarehouse --------------------------------
--------------------------------- SamJuliettWarehouse --------------------------------
evc:addEvent({
	id = 'SamJuliettWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['SamJuliettWarehouse'][1] or SCENERY:FindByZoneName('SamJuliettWarehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "SamJuliettWarehouse"),30)
			return
		end
		RegisterScoreTarget('SamJuliettWarehouse',tgt,500,L10N:Get("MISSION_STRIKE_DEFAULT_TITLE"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("CA_MISSION_STRIKE_SAM_JULIETT_WAREHOUSE_TITLE"),p,2,false,false)
			MissionMarks['SamJuliettWarehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['SamJuliettWarehouse'] then return false end
	if CustomFlags["SamJuliettWarehouse"] then return false end
	local mineralnye = bc:getZoneByName('Mineralnye')
	if mineralnye.side ~= 1 or (mineralnye.suspended and not mineralnye._idleSuspended) then return false end
	local defence = bc:getZoneByName('SAM-Juliett')
	if defence.side ~= 1 or (defence.suspended and not defence._idleSuspended) then return false end
	if bc:getZoneByName('Golf').side ~= 2 and bc:getZoneByName('Nalchik').side ~= 2 and bc:getZoneByName('Mozdok').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("CA_MISSION_STRIKE_SAM_JULIETT_WAREHOUSE_TITLE"),
	description = LTGet("CA_MISSION_STRIKE_SAM_JULIETT_WAREHOUSE_DESC"),
	messageStart = L10N:Get("CA_MISSION_STRIKE_SAM_JULIETT_WAREHOUSE_START"),
	messageEnd = L10N:Get("CA_MISSION_STRIKE_SAM_JULIETT_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('SamJuliettWarehouse')
	end,
	isActive = function()
		if CustomFlags["SamJuliettWarehouse"] then return false end
		if bc:getZoneByName('Mineralnye').side ~= 1 or bc:getZoneByName('SAM-Juliett').side ~= 1 then return false end
		if ActiveMission['SamJuliettWarehouse'] then return true end
		return false
	end
})
--------------------------------- end of SamJuliettWarehouse --------------------------------
--------------------------------- SamKiloWarehouse --------------------------------
evc:addEvent({
	id = 'SamKiloWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['SamKiloWarehouse'][1] or SCENERY:FindByZoneName('SamKiloWarehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "SamKiloWarehouse"),30)
			return
		end
		RegisterScoreTarget('SamKiloWarehouse',tgt,500,L10N:Get("MISSION_STRIKE_DEFAULT_TITLE"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("CA_MISSION_STRIKE_SAM_KILO_WAREHOUSE_TITLE"),p,2,false,false)
			MissionMarks['SamKiloWarehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['SamKiloWarehouse'] then return false end
	if CustomFlags["SamKiloWarehouse"] then return false end
	local mozdok = bc:getZoneByName('Mozdok')
	if mozdok.side ~= 1 or (mozdok.suspended and not mozdok._idleSuspended) then return false end
	local defence = bc:getZoneByName('SAM-Kilo')
	if defence.side ~= 1 or (defence.suspended and not defence._idleSuspended) then return false end
	if bc:getZoneByName('Beslan').side ~= 2 and bc:getZoneByName('Mineralnye').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("CA_MISSION_STRIKE_SAM_KILO_WAREHOUSE_TITLE"),
	description = LTGet("CA_MISSION_STRIKE_SAM_KILO_WAREHOUSE_DESC"),
	messageStart = L10N:Get("CA_MISSION_STRIKE_SAM_KILO_WAREHOUSE_START"),
	messageEnd = L10N:Get("CA_MISSION_STRIKE_SAM_KILO_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('SamKiloWarehouse')
	end,
	isActive = function()
		if CustomFlags["SamKiloWarehouse"] then return false end
		if bc:getZoneByName('Mozdok').side ~= 1 or bc:getZoneByName('SAM-Kilo').side ~= 1 then return false end
		if ActiveMission['SamKiloWarehouse'] then return true end
		return false
	end
})
end
--------------------------------- end of SamKiloWarehouse --------------------------------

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
	if GlobalSettings.pvpEnabled then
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
   if GlobalSettings.pvpEnabled then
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
    if GlobalSettings.pvpEnabled then
        if checkAndGenerateRunwayMissions(time) then return time+300 else return time+120 end
    end
    if checkAndGenerateRunwayMissions() then
        return time+300
    else
        return time+120
    end
end,{},timer.getTime()+210) 
mc:init()

buildingCache = buildingCache or {}
for _, z in ipairs(bc:getZones()) do
	local c = CustomZone:getByName(z.zone)
	if c then c:getZoneBuildings() end
end
----------------------- END OF FLAGS --------------------------

airbaseStatics = {
	["India"] = {"Farpindiaammo", "Farpindiafuel", "Farpindiatent1", "Farpindiatent2", "Farpindiatent3", "Farpindiatent4", "Farpindiacommand", "Farpindiawind"},
    ["Delta"] = {"Farpdeltaammo", "Farpdeltafuel", "Farpdeltatent1", "Farpdeltatent2", "Farpdeltatent3", "Farpdeltatent4", "Farpdeltacommand", "Farpdeltawind"},
    ["Charlie"] = {"Farpcharliammo", "Farpcharliefuel", "Farpcharlietent1", "Farpcharlietent2", "Farpcharlietent3", "Farpcharlietent4", "Farpcharlicenter", "Farpcharliewind"},
    ["Bravo"] = {"Farpbravoammo", "Farpbravofuel", "Farpbravotent1", "Farpbravotent2", "Farpbravotent3", "Farpbravotent4", "Farpbravocenter", "Farpbravowind"},
    ["Alpha"] = {"Farpalphaammo", "Farpalphafuel", "Farpalphatent1", "Farpalphatent2", "Farpalphatent3", "Farpalphatent4", "Farpalphacommand", "Farpalphawind"},
    ["Echo"] = {"Farpechoammo", "Farpechofuel", "Farpechotent1", "Farpechotent2", "Farpechotent3", "Farpechotent4", "Farpechocommand", "Farpechowind"},
    ["Foxtrot"] = {"Farpfoxtrotammo", "Farpfoxtrotfuel", "Farpfoxtrottent1", "Farpfoxtrottent2", "Farpfoxtrottent3", "Farpfoxtrottent4", "Farpfoxtrotcommand", "Farpfoxtrotwind"},
    ["Golf"] = {"Farpgolfammo", "Farpgolffuel", "Farpgolftent1", "Farpgolftent2", "Farpgolftent3", "Farpgolftent4", "Farpgolfcommand", "Farpgolfwind"},
    ["Hotel"] = {"Farphotelammo", "Farphotelfuel", "Farphoteltent1", "Farphoteltent2", "Farphoteltent3", "Farphoteltent4", "Farphotelcommand", "Farphotelwind"},
    ["Anastasia"] = {"Farpanastasiaammo", "Farpanastasiafuel", "Farpanastasiatent1", "Farpanastasiatent2", "Farpanastasiatent3", "Farpanastasiatent4", "Farpanastasiacommand", "Farpanastasiawind"},
    ["Juliett"] = {"Farpjuliettammo", "Farpjuliettfuel", "Farpjulietttent1", "Farpjulietttent2", "Farpjulietttent3", "Farpjulietttent4", "Farpjuliettwind"},
    ["Kilo"] = {"Farpkiloammo", "Farpkilofuel", "Farpkilotent1", "Farpkilotent2", "Farpkilotent3", "Farpkilotent4", "Farpkilocommand", "Farpkilowind"},
    ["Lima"] = {"Farplimaammo", "Farplimafuel", "Farplimatent1", "Farplimatent2", "Farplimatent3", "Farplimatent4", "Farplimacommand", "Farplimawind"},
    ["Chukuli"] = {"Farpchukuliammo", "Farpchukulifuel", "Farpchukulitent1", "Farpchukulitent2", "Farpchukulitent3", "Farpchukulitent4", "Farpchukulicommand", "Farpchukuliwind"},
    ["Sachhere"] = {"Farpsachhereammo", "Farpsachherefuel", "Farpsachheretent1", "Farpsachheretent2", "Farpsachheretent3", "Farpsachheretent4", "Farpsachherecommand", "Farpsachherewind"},
    ["Khashuri"] = {"Farpkhashuriammo", "Farpkhashurifuel", "Farpkhashuritent1", "Farpkhashuritent2", "Farpkhashuritent3", "Farpkhashuritent4", "Farpkhashuricommand", "Farpkhashuriwind"},
    ["Terek"] = {"Farpterekammo", "Farpterekfuel", "Farpterektent1", "Farpterektent2", "Farpterektent3", "Farpterektent4", "Farpterekcommand", "Farpterekwind"},
    ["Holmskiy"] = {"Farpholmskiyammo", "Farpholmskiyfuel", "Farpholmskiytent1", "Farpholmskiytent2", "Farpholmskiytent3", "Farpholmskiytent4", "Farpholmskiycommand", "Farpholmskiywind"},
    ["Karaleti"] = {"Farpkaraletiammo", "Farpkaraletifuel", "Farpkaraletitent1", "Farpkaraletitent2", "Farpkaraletitent3", "Farpkaraletitent4", "Farpkaraleticommand", "Farpkaraletiwind"},
    ["Novopavlo"] = {"Farpnovopavloammo", "Farpnovopavlofuel", "Farpnovopavlotent1", "Farpnovopavlotent2", "Farpnovopavlotent3", "Farpnovopavlotent4", "Farpnovopavlocommand", "Farpnovopavlowind"},
    ["Luna"] = {"Farplunaammo", "Farplunafuel", "Farplunatent1", "Farplunatent2", "Farplunatent3", "Farplunatent4", "Farplunacommand", "Farplunawind"},
    ["Hady"] = {"Farphadyammo", "Farphadyfuel","farphadytent", "farphadywind"},
    ["Revari"] = {"Farprevariammo", "Farprevarifuel","farprevaritent", "farprevariwind"},
    ["Tyra"] = {"Farptyraammo", "Farptyrafuel", "farptyratent", "farptyrawind"},
    ["Isunderi"] = {"Farpisunderiammo", "Farpisunderifuel", "farpisunderitent", "farpisunderiwind"},
    ["Ambrolauri"] = {"Farpambrolauriammo", "Farpambrolaurifuel", "farpambrolauritent", "farpambrolauriwind"},
    ["Chiora"] = {"Farpchiorammo", "Farpchiorfuel", "farpchioratent", "farpchiorawind"},
    ["Guso"] = {"Farpgusoammo", "Farpgusofuel", "farpgusotent", "farpgusowind"},
    ["Kvomo"] = {"Farpkvomoammo", "Farpkvomofuel", "farpkvomotent", "farpkvomowind"},
    ["Tyrini"] = {"Farptyrammo", "Farptyrfuel", "farptyrtent", "farptyrwind"},
    ["Hurzuk"] = {"Farhurzukammo", "Farhurzukfuel", "farphurzuktent", "farphurzukwind"},
    ["RiverSide"] = {"Farpriversideammo", "Farpriversidefuel", "farpriversidetent", "farpriversidewind"},
    ["Mezmay"] = {"Farpmezmayammo", "Farpmezmayfuel", "Farpmezmaytent", "Farpmezmaywind"},
    ["ZHemtala"] = {"Farpzhemtalaammo", "Farpzhemtalafuel", "Farpzhemtalatent", "Farpzhemtalawind"},
    ["Digora"] = {"Farpdigoraammo", "Farpdigorafuel", "Farpdigoratent", "Farpdigorawind"},
	    
}

-- BEGIN CA TESTING AREA
if Testing then
	local testingZone = ZONE:New('testing')
	local testingTemplates = {
		'Testing light 7', 'Testing light 9', 'Testing light 4',
		'Testing light 6', 'Testing Light', 'Testing light 2',
		'Testing light 3', 'Testing light 8', 'Testing light 5',
		'Testing special 3', 'Testing Special 1', 'Testing mech 2',
		'Testing mech 3', 'Testing Special 2', 'Testing special 5',
		'Testing mech 1', 'Testing special 6', 'Testing special 4',
	}
	local testingGroups = {}
	local function spawnTestingGroup(target)
		local group
		if target.position then
			group = target.spawner:SpawnFromVec3(target.position)
			group:SetTask(group:TaskOrbit(target.position, target.position.y, target.speed), 1)
		else
			group = target.spawner:Spawn()
			group:OptionAlarmStateGreen()
		end
		group:OptionROEHoldFire()
		target.group = group
	end
	for _, templateName in ipairs(testingTemplates) do
		-- Hidden uses AIEN's existing exclusion, preserving Hold Fire.
		local target = { spawner = SPAWN:NewWithAlias(templateName, 'Hidden ' .. templateName) }
		target.spawner:OnBeforeTemplateSpawnGroup(function(_, template)
			template.hidden = false
		end)
		GROUP:FindByName(templateName):Destroy(false)
		spawnTestingGroup(target)
		testingGroups[#testingGroups + 1] = target
	end
	local testingAirTemplates = merge({
		BuildEnabledTemplateList(CapPlaneTemplate, RedCapPlaneEnabled),
		BuildEnabledTemplateList(CasPlaneTemplate, RedCasPlaneEnabled),
	})
	if #testingAirTemplates > 0 then
		for _, zoneName in ipairs({ 'testing air', 'testing air-2', 'testing air-1', 'testing air-3' }) do
			local zonePosition = ZONE:New(zoneName):GetVec3()
			for slot = 1, 2 do
				local target = {
					spawner = SPAWN:NewWithAlias(testingAirTemplates[1], 'Hidden ' .. zoneName .. ' ' .. slot),
					position = { x = zonePosition.x + (slot - 1) * 9260, y = zonePosition.y + 2000 + slot * 1000, z = zonePosition.z },
					speed = 220,
				}
				target.spawner:InitRandomizeTemplate(testingAirTemplates):InitSpeedMps(target.speed)
				target.spawner.SpawnTemplate.route.points[1].speed = target.speed
				target.spawner:OnBeforeTemplateSpawnGroup(function(_, template)
					for unitIndex, unit in ipairs(template.units) do
						local offset = (unitIndex - 1) * 500
						unit.x = target.position.x - offset
						unit.y = target.position.z + offset
						unit.alt = target.position.y + (unitIndex - 1) * 100
					end
				end)
				spawnTestingGroup(target)
				testingGroups[#testingGroups + 1] = target
			end
		end
	end
	SCHEDULER:New(nil, function()
		testingZone:RemoveJunk()
		for _, target in ipairs(testingGroups) do
			if target.group:CountAliveUnits() == 0 then
				spawnTestingGroup(target)
			end
		end
	end, {}, 600, 600)
end
-- END CA TESTING AREA

env.info("Mission Setup : is completed!")



