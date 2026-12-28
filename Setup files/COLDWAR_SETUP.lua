env.info("Mission Setup : is loading.")

if Era == 'Vietnam' then
    env.info("Mission Setup : Vietnam Era selected.")
elseif Era =='Coldwar' then
    env.info("Mission Setup : Cold War Era selected.")
else
    env.info("Mission Setup : Modern Era selected.")
end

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

local function random(min,max) return min + math.random()*(max - min) end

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

WaypointList = {
    Bitburg = ' (1)',
    Spangdahlem = ' (2)',
    Hahn = ' (3)',
    Mendig = ' (4)',
    ['Mendig North FARP'] = ' (5)',
    ['Mendig East FARP'] = ' (6)',
    ['Baumholder FARP'] = ' (7)',
    Ramstein = ' (8)',
    ['Bad Durkheim'] = ' (9)',
    ['Walldorf FARP'] = ' (10)',
    ['Walldurn FARP'] = ' (11)',
    ['Giebelstadt'] = ' (12)',
    ['Airracing Frankfurt'] = ' (13)',
    Frankfurt = ' (14)',
    Fritzlar = ' (15)',
    Gelnhausen = ' (16)',
    ['Laubach FARP'] = ' (17)',
    Fulda = ' (18)',
    ['Salzungen FARP'] = ' (19)',
    Bindersleben = ' (20)',
    ['Naumburg FARP'] = ' (21)',
    Schkeuditz = ' (22)',
    Zerbst = ' (23)',
    Mahlwinkel = ' (24)',
    Braunschweig = ' (25)',
    Hannover = ' (26)',
    Fassberg = ' (27)',
    Scheessel = ' (28)',
    Bremen = ' (29)',
    Hamburg = ' (30)',
    Lubeck = ' (31)',
    Briest = ' (32)',
    ['Altes Lager'] = ' (33)',
    ['Wundsdorf FARP'] = ' (34)',
    Tegel = ' (35)',
    Werneuchen = ' (36)',
    Neuruppin = ' (37)',
    Templin = ' (38)',
    Larz = ' (39)',
    Parchim = ' (40)',
    Neubrandenburg = ' (41)',
    Tutow = ' (42)',
    Laage = ' (43)',
    Wismar = ' (44)',
    Garz = ' (45)',
    Peenemunde = ' (46)',
    Bornholm = ' (47)',
    Sturup = ' (48)',
    ['Kastrup City'] = ' (49)',
}

flavor = {

    bitburg = L10N:Format("COLDWAR_FLAVOR_WPT", 1),
    spangdahlem = L10N:Format("COLDWAR_FLAVOR_WPT", 2),
    hahn = L10N:Format("COLDWAR_FLAVOR_WPT", 3),
    mendig = L10N:Format("COLDWAR_FLAVOR_WPT", 4),
    mendignorth = L10N:Format("COLDWAR_FLAVOR_WPT", 5),
    mendigeast = L10N:Format("COLDWAR_FLAVOR_WPT", 6),
    baumholderfarp = L10N:Format("COLDWAR_FLAVOR_WPT", 7),
    ramstein = L10N:Format("COLDWAR_FLAVOR_WPT", 8),
    baddurkheim = L10N:Format("COLDWAR_FLAVOR_WPT", 9),
    walldorffarp = L10N:Format("COLDWAR_FLAVOR_WPT", 10),
    walldurnfarp = L10N:Format("COLDWAR_FLAVOR_WPT", 11),
    giebelstadt = L10N:Format("COLDWAR_FLAVOR_WPT", 12),
    airrcing = L10N:Format("COLDWAR_FLAVOR_WPT", 13),
    frankfurt = L10N:Format("COLDWAR_FLAVOR_WPT", 14),
    fritzlar = L10N:Format("COLDWAR_FLAVOR_WPT", 15),
    gelnhausen = L10N:Format("COLDWAR_FLAVOR_WPT", 16),
    laubachfarp = L10N:Format("COLDWAR_FLAVOR_WPT", 17),
    fulda = L10N:Format("COLDWAR_FLAVOR_WPT", 18),
    salzungenfarp = L10N:Format("COLDWAR_FLAVOR_WPT", 19),
    bindersleben = L10N:Format("COLDWAR_FLAVOR_WPT", 20),
    naumburgfarp = L10N:Format("COLDWAR_FLAVOR_WPT", 21),
    schkeuditz = L10N:Format("COLDWAR_FLAVOR_WPT", 22),
    zerbst = L10N:Format("COLDWAR_FLAVOR_WPT", 23),
    mahlwinkel = L10N:Format("COLDWAR_FLAVOR_WPT", 24),
    braunschweig = L10N:Format("COLDWAR_FLAVOR_WPT", 25),
    hannover = L10N:Format("COLDWAR_FLAVOR_WPT", 26),
    fassberg = L10N:Format("COLDWAR_FLAVOR_WPT", 27),
    scheessel = L10N:Format("COLDWAR_FLAVOR_WPT", 28),
    bremen = L10N:Format("COLDWAR_FLAVOR_WPT", 29),
    hamburg = L10N:Format("COLDWAR_FLAVOR_WPT", 30),
    lubeck = L10N:Format("COLDWAR_FLAVOR_WPT", 31),
    briest = L10N:Format("COLDWAR_FLAVOR_WPT", 32),
    alteslager = L10N:Format("COLDWAR_FLAVOR_WPT", 33),
    wundsdorffarp = L10N:Format("COLDWAR_FLAVOR_WPT", 34),
    tegel = L10N:Format("COLDWAR_FLAVOR_WPT", 35),
    werneuchen = L10N:Format("COLDWAR_FLAVOR_WPT", 36),
    neuruppin = L10N:Format("COLDWAR_FLAVOR_WPT", 37),
    templin = L10N:Format("COLDWAR_FLAVOR_WPT", 38),
    larz = L10N:Format("COLDWAR_FLAVOR_WPT", 39),
    parchim = L10N:Format("COLDWAR_FLAVOR_WPT", 40),
    neubrandenburg = L10N:Format("COLDWAR_FLAVOR_WPT", 41),
    tutow = L10N:Format("COLDWAR_FLAVOR_WPT", 42),
    laage = L10N:Format("COLDWAR_FLAVOR_WPT", 43),
    garz = L10N:Format("COLDWAR_FLAVOR_WPT", 44),
    peenemunde = L10N:Format("COLDWAR_FLAVOR_WPT", 45),
    sheizefactory = L10N:Get("COLDWAR_FLAVOR_SCHEISSE_FACTORY"),
    chemicalfactory = L10N:Get("COLDWAR_FLAVOR_CHEMICAL_FACTORY"),

}

FootholdSaveBaseName = (Era == 'Vietnam') and 'FootHold_Germany_Vietnam_V0.1' or ((Era == 'Coldwar') and 'FootHold_Germany_ColdWar_V0.1' or 'FootHold_Germany_Modern_V0.1')

local filepath = FootholdSaveBaseName .. '.lua'
if lfs then
  FootholdSavePath = FootholdSavePath or (lfs.writedir()..'Missions/Saves')
  lfs.mkdir(FootholdSavePath)
  filepath = FootholdSavePath .. '/' .. (FootholdSaveBaseName .. '.lua')
  env.info('Foothold - Save file path: '..filepath)
end

upgrades = {
	airfieldStart = {
		blue = {'Blue Armor Modern', { n = 'Blue SAM NASAMS', p = true }},
		red = {}
	},

	airfield1 = {
		blue = {'Blue SAM AAA Gepard', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy Task forces', 'Red Armour Group', 'Red Armour Group 3', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-8','Red SAM SHORAD SA-8', 'Red SAM SA-3'}
	},
	airfield2 = {
		blue = {'blueInfantry', 'Blue Armor Modern','Blue SAM NASAMS','Blue Armor Modern'},
		red = {'Enemy ground forces','Red SAM AAA 2', 'Red Armour Group', 'Red Armour Group 2', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD Tor M2', 'Red Arty', 'Red SAM SHORAD SA-19'}
	},
	airfield3 = {
		blue = {'Blue SAM AAA Gepard', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy Task forces', 'Red Armour Group 2','Red Armour Group 3', 'Red SAM AAA 2', 'Red SAM SHORAD Pantsir S1', 'Red SAM SHORAD Tor M2', 'Red SAM SHORAD SA-15','Red Arty'}
	},
	airfield4 = {
		blue = {'blueInfantry','Blue SAM NASAMS','Blue Armor Modern'},
		red = {'Enemy Task forces', 'Red Armour Group', 'Red Armour Group 2', 'Red SAM SHORAD Tor M2', 'Red SAM SHORAD SA-15', 'Red SAM AAA 2', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD Pantsir S1'}
	},
    Scheize = {
		blue = {'blueInfantry','Blue Armor Modern','Blue SAM HAWK'},
		red = {'Enemy Task forces', 'Red Armour Group', 'Red Armour Group 2', 'Red SAM SHORAD Tor M2', 'Red SAM SHORAD Tor M2', 'Red SAM AAA 2', 'Red SAM SHORAD SA-8', 'Red SAM AAA 3','Red SAM AAA 4','Scheize Factory building 1','Scheize Factory building 2'}
	},
	airfield6 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS',},
		red = {'Enemy Task forces', 'Red SAM AAA 2', 'Red Armour Group 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD Pantsir S1', 'Red SAM SHORAD Tor M2', 'Red SAM SHORAD Tor M2', 'Red SAM SA-10'}
	},--airfieldKastrup
	airfieldKastrup = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS',},
		red = {'Enemy Task forces', 'Red SAM AAA 2', 'Red Armour Group 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD Pantsir S1', 'Red SAM SHORAD Tor M2', 'Grisha Kastrup Fixed', 'Red SAM SA-6'}
	},
	airfield6Cold = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy Task forces', 'Red SAM AAA 2', 'Red Armour Group 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15', 'Red SAM SA-2'}
	},
	farp = {
		blue = {'Blue SAM AAA Gepard', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red Armour Group', 'Red Armour Group 2','Red SAM SHORAD SA-8', 'Red SAM AAA 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-8','Red Arty'}
	},
	farp1 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM HAWK'},
		red = {'Red SAM AAA 2', 'Red Armour Group','Red Arty','Red SAM SHORAD SA-15', 'Red SAM SHORAD Pantsir S1', 'Red SAM AAA 4','Red SAM AAA 3'}
	},
	farp2 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red Armour Group', 'Red Armour Group 2', 'Red SAM AAA 2', 'Red SAM SHORAD SA-19', 'Red Arty','Red SAM AAA 4','Red SAM AAA 3'}
	},
	SamAlpha = {
		blue = {},
		red = {'Red SAM SA-3'}
	},
	SamBravo = {
		blue = {},
		red = {'Red SAM SA-3'}
	},
	samCharlie = {
		blue = {},
		red = {'Red SAM SA-2','Red SAM SHORAD SA-13','Red SAM AAA 2'}
	},
	samDelta = {
		blue = {},
		red = {'Red SAM SA-11','Red SAM SHORAD SA-15','Red SAM AAA 2'}
	},
	samEcho = {
		blue = {},
		red = {'Red SAM SA-2','Red SAM SHORAD SA-19','Red SAM SHORAD SA-15','Red SAM AAA 2'}
	},
	samFoxtrot = {
		blue = {},
		red = {'Red SAM SA-2','Red SAM SHORAD SA-15','Red SAM AAA 2'}
	},
	samGolf = {
		blue = {},
		red = {'Red SAM SA-2','Red SAM SHORAD SA-15','Red SAM AAA 2'}
	},
	samHotel = {
		blue = {},
		red = {'Red SAM SA-11','Red SAM SHORAD SA-15','Red SAM AAA 2'}
	},
	samIndia = {
		blue = {},
		red = {'Red SAM SA-2','Red SAM SHORAD SA-8','Red SAM SHORAD SA-15','Red SAM AAA 2'}
	},
	samJuliett = {
		blue = {},
		red = {'Red SAM SA-2','Red SAM SHORAD SA-15','Red SAM SHORAD SA-8','Red SAM AAA 2'}
	},
	samKilo = {
		blue = {},
		red = {'Red SAM SA-11','Red SAM SHORAD SA-15','Red SAM AAA 2'}
	},
	samLima = {
		blue = {},
		red = {'Red SAM SA-10','Red SAM SHORAD SA-15','Red SAM AAA 2'}
	},
	samMike = {
		blue = {},
		red = {'Red SAM SA-11','Red SAM SHORAD SA-15','Red SAM AAA 2'}
	},
	Wismar = {
		blue = {'blueInfantry', 'Blue Armor Modern','Blue SAM NASAMS','Blue Armor Modern'},
		red = {'Grisha Fixed-1','Enemy ground forces','Red SAM AAA 2', 'Red Armour Group', 'Red Armour Group 2', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD Tor M2', 'Red Arty', 'Red SAM SHORAD SA-19'}
	},
	EWRMantisNet = {
		blue = {},
		red = {'Red EWR Fixed 1', 'Red EWR Fixed 2', 'Red EWR Fixed 3', 'Red EWR Fixed 4', 'Red EWR Fixed 5','Red EWR Fixed 6','Red EWR Fixed 7'}
	},
	hidden2 = {
		blue = {},
		red = {'Grisha Fixed'}
	},
	ship = {
		blue = {'Perry'},
		red = {'Grisha', 'Molniya', 'Rezky', 'Rezky','Molniya', 'Molniya', 'Molniya','Grisha','Grisha','Grisha'}
	},
	hiddensweden = {
		blue = {},
		red = {'Red SAM SA-11','Red SAM SA-11','Red SAM SHORAD SA-15','Red SAM SHORAD SA-15'}
	},
    --hiddensweden
    Chemical = {
		blue = {},
		red = {'Chemical building', 'Chemical building 2', 'Chemical building 3','Red SAM SHORAD SA-15', 'Chemical Factory building','Chemical Guairds infantry Fixed','Red SAM SHORAD SA-15', 'Chemical Factory building 2','Red SAM AAA Chemical Fixed',
    		'Chemical Factoy tank', 'Chemical Factoy tank 2', 'Chemical Factoy tank 3', 'Chemical Factoy tank 4','Red SAM AAA CHemical Fixed Mixed','Red Armour Group 2','Red SAM SA-6','Red SAM SA-3'}
	},
	hiddenground1 = {
		blue = {},
		red = {'hiddenground1-Fixed-1', 'hiddenground1-Fixed-2', 'hiddenground1-Fixed-3','hiddenground1-Fixed-4','hiddenground1-Fixed-5',
                'hiddenground1-Fixed-7','hiddenground1-Fixed-8','hiddenground1-Fixed-9', 'hiddenground1-Fixed-10','hiddenground1-Fixed-11','hiddenground1-Fixed-12',
                'hiddenground1-Fixed-13','hiddenground1-Fixed-14','hiddenground1-Fixed-15','hiddenground1-Fixed-16','hiddenground1-Fixed-17'}
	},
	hiddenground2 = {
		blue = {},
		red = {'hiddenground2-Fixed-1', 'hiddenground2-Fixed-2', 'hiddenground2-Fixed-3','hiddenground2-Fixed-4','hiddenground2-Fixed-5','hiddenground2-Fixed-6',
                'hiddenground2-Fixed-7','hiddenground2-Fixed-8','hiddenground2-Fixed-9','hiddenground2-Fixed-10','hiddenground2-Fixed-11'}
	},
	hiddenground6 = {
		blue = {},
		red = {'hiddenground6-Fixed-1', 'hiddenground6-Fixed-2', 'hiddenground6-Fixed-3', 'hiddenground6-Fixed-4' ,'hiddenground6-Fixed-5'}
	},	
	hiddenground7 = {
		blue = {},
		red = {'hiddenground7-Fixed-1', 'hiddenground7-Fixed-2', 'hiddenground7-Fixed-3'}
	},
	hiddenground8 = {
		blue = {},
		red = {'hiddenground8-Fixed-1', 'hiddenground8-Fixed-2', 'hiddenground8-Fixed-3','hiddenground8-Fixed-4','hiddenground8-Fixed-5', 'hiddenground8-Fixed-6', 'hiddenground8-Fixed-7'}
	},
	hiddenground9 = {
		blue = {},
		red = {'hiddenground9-Fixed-1', 'hiddenground9-Fixed-2', 'hiddenground9-Fixed-3', 'hiddenground9-Fixed-4'}
	},
	hiddenground10 = {
		blue = {},
		red = {'hiddenground10-Fixed-1', 'hiddenground10-Fixed-4'}
	},
	hiddenground11 = {
		blue = {},
		red = {'hiddenground11-Fixed-1', 'hiddenground11-Fixed-2', 'hiddenground11-Fixed-3', 'hiddenground11-Fixed-4'}
	},
	hiddenground12 = {
		blue = {},
		red = {'hiddenground12-Fixed-1', 'hiddenground12-Fixed-2', 'hiddenground12-Fixed-3'}
	},
	hiddenground13 = {
		blue = {},
		red = {'hiddenground13-Fixed-1', 'hiddenground13-Fixed-2', 'hiddenground13-Fixed-3'}
	},
	hiddenground14 = {
		blue = {},
		red = {'hiddenground14-Fixed-1', 'hiddenground14-Fixed-2', 'hiddenground14-Fixed-3', 'hiddenground14-Fixed-4', 'hiddenground14-Fixed-5', 'hiddenground14-Fixed-6','hiddenground14-Fixed-7'}
	},	
	hiddenground15 = {
		blue = {},
		red = {'hiddenground15-Fixed-1', 'hiddenground15-Fixed-2', 'hiddenground15-Fixed-3', 'hiddenground15-Fixed-4', 'hiddenground15-Fixed-5', 'hiddenground15-Fixed-6'}
	},	
	hiddenground3 = {
		blue = {},
		red = {'hiddenground3-Fixed-1', 'hiddenground3-Fixed-2', 'hiddenground3-Fixed-5','hiddenground3-Fixed-6',
		           'hiddenground3-Fixed-7','hiddenground3-Fixed-8','hiddenground3-Fixed-9','hiddenground3-Fixed-10','hiddenground3-Fixed-11'}
	},
	hiddenground4 = {
		blue = {},
		red = {'hiddenground4-Fixed-1', 'hiddenground4-Fixed-2', 'hiddenground4-Fixed-3','hiddenground4-Fixed-4','hiddenground4-Fixed-5','hiddenground4-Fixed-6',
                'hiddenground4-Fixed-7','hiddenground4-Fixed-8','hiddenground4-Fixed-9','hiddenground4-Fixed-10','hiddenground4-Fixed-11','hiddenground4-Fixed-12',
                'hiddenground4-Fixed-13','hiddenground4-Fixed-14','hiddenground4-Fixed-15','hiddenground4-Fixed-16','hiddenground4-Fixed-17'}
	},
	hiddenground5 = {
		blue = {},
		red = {'hiddenground5-Fixed-8','hiddenground5-Fixed-9','hiddenground5-Fixed-10','hiddenground5-Fixed-11','hiddenground5-Fixed-12',
			'hiddenground5-Fixed-13','hiddenground5-Fixed-14','hiddenground5-Fixed-15','hiddenground5-Fixed-16','hiddenground5-Fixed-17','hiddenground5-Fixed-18',
			'hiddenground5-Fixed-19','hiddenground5-Fixed-20','hiddenground5-Fixed-21','hiddenground5-Fixed-22','hiddenground5-Fixed-23','hiddenground5-Fixed-24',
			'hiddenground5-Fixed-25','hiddenground5-Fixed-26','hiddenground5-Fixed-27'}
	},
}

local cwSwap = {
	['Blue SAM NASAMS'] = 'Blue SAM HAWK',
	['Blue SAM AAA C-RAM'] = 'Blue SAM AAA Vulcan',
	['Red Armour Group 3']   = 'Red Armor Group6',
	['Red Armour Group 2']   = 'Red Armor Group7',
	['Red Armour Group']  = 'Red Armor Group8',
	['bluePD1']  = 'blueHAWK Coldwar',
	['bluePD']  = 'bluePD_CW',
	['bluePD 2']  = 'blueHAWK Coldwar',
	['blueHAWK']  = 'blueHAWK Coldwar',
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
	upgrades.airfield6 = upgrades.airfield6Cold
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
	"Blue SAM SHORAD Roland",
	"Blue SAM AAA Gepard",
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
	["SAM-Alpha"] = true,
	["SAM-Bravo"] = true,
	["SAM-Charlie"] = true,
	["SAM-Delta"] = true,
	["SAM-Echo"] = true,
	["SAM-Foxtrot"] = true,
	["SAM-Golf"] = true,
	["SAM-Hotel"] = true,
	["SAM-India"] = true,
	["SAM-Juliett"] = true,
	["SAM-Kilo"] = true,
	["SAM-Lima"] = true,
	["SAM-Mike"] = true,
}

ZoneSizeExclusions = {
	small = { "sa-10", "sa-11","sa-2","pantsir","tor m2" },
	SAMEasy = { "sa-10", "sa-11","sa-2","pantsir","tor m2" },
	SAMShoradEasy = { "sa-10", "sa-11","sa-2","pantsir","tor m2" },
	redarmycamp = { "sa-10", "sa-11","sa-2","pantsir","tor m2", "sa-15" ,"red sam aaa 3","red sam aaa 4"},
	medium = { "sa-10", "sa-11","pantsir"},
}

RandomUpgradeTemplates = {
	small = { sam = 0, shorad = {0,2}, aaa = {0,2}, ground = {0,3}, armor = {0,2}, arty = {0,2}, total = {4,6}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 20, ["Red SAM SHORAD Tor M2"] = 20 } },
	redarmycamp = { sam = 0, shorad = 0, aaa = 0, ground = {3,5}, armor = 0, arty = {0,5}, total = {6,8} },
	medium = { sam = {0,1}, shorad = {0,3}, aaa = {0,3}, ground = {0,3}, armor = {0,3}, arty = {0,3}, total = {4,9}, flakChance = 20, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 40, ["Red SAM SHORAD Tor M2"] = 40 } },
	big = { sam = {0,1}, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 50, flakSecondChance = 20, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
	extrabig = { sam = {0,2}, shorad = {0,4}, aaa = {0,2}, ground = {0,1}, armor = {0,2}, arty = {0,1}, total = {9,12}, flakChance = 60, flakSecondChance = 30, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 100, ["Red SAM SHORAD Tor M2"] = 100 } },
	sam = { sam = {0,1}, shorad = {0,2}, aaa = {0,2}, ground = 0, armor = 0, arty = 0, total = {5,5}, flakChance = 10, flakSecondChance = 0, flakMax = 1 },
	SAM = { sam = 1, shorad = {0,1}, aaa = {0,1}, ground = 0, armor = 0, arty = 0, total = {1,3}, flakChance = 0, flakSecondChance = 0, flakMax = 0 },
	SAMEasy = { sam = 1, shorad = {0,1}, aaa = {0,1}, ground = 0, armor = 0, arty = 0, total = {1,3}, flakChance = 0, flakSecondChance = 0, flakMax = 0, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 10, ["Red SAM SHORAD Tor M2"] = 10 } },
	SAMShorad = { sam = 1, shorad = {1,2}, aaa = {0,1}, ground = 0, armor = 0, arty = 0, total = {3,3}, flakChance = 0, flakSecondChance = 0, flakMax = 0, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
	hiddenshorad = { sam = {2,5}, shorad = {5,7}, aaa = 0, ground = 0, armor = 0, arty = 0, total = {7,12}, flakChance = 0, flakSecondChance = 0, flakMax = 0, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 0, ["Red SAM SHORAD Tor M2"] = 0 } },
	SAMShoradEasy = { sam = 1, shorad = {1,2}, aaa = {0,1}, ground = 0, armor = 0, arty = 0, total = {2,4}, flakChance = 0, flakSecondChance = 0, flakMax = 0, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 20, ["Red SAM SHORAD Tor M2"] = 20 } },
	SAMSweden = { sam = 2, shorad = {2,4}, aaa = 0, ground = 0, armor = 0, arty = 0, total = {4,6}, flakChance = 0, flakSecondChance = 0, flakMax = 0, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 60, ["Red SAM SHORAD Tor M2"] = 60 } },
	hiddenshorad2 = { sam = 0, shorad = {1,2}, aaa = 0, ground = 0, armor = 0, arty = 0, total = {1,2}, flakChance = 0, flakSecondChance = 0, flakMax = 0, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 0, ["Red SAM SHORAD Tor M2"] = 0 } },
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

bc = BattleCommander:new(filepath, 10, 60)

-- BEGIN MEASURED SUBZONE ROADS
bc.subZoneRoads = {
    ["Airracing Frankfurt"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3 },
        [2] = { [1] = 3, [5] = 3 },
        [3] = { [1] = 3, [5] = 3 },
        [4] = { [1] = 3, [5] = 3 },
        [5] = { [2] = 3, [3] = 3, [4] = 3 },
    },
    ["Altes Lager"] = {
        [1] = { [3] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [2] = { [3] = 1, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3 },
        [3] = { [1] = 1, [2] = 1, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [4] = { [1] = 1, [2] = 1, [3] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [12] = 3, [13] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 1, [12] = 3, [13] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [11] = 1, [12] = 3, [13] = 3 },
        [9] = { [1] = 3, [2] = 3, [5] = 3, [6] = 3, [11] = 3, [12] = 3, [13] = 3 },
        [10] = { [1] = 3, [2] = 3, [5] = 3, [6] = 3, [8] = 1, [12] = 3, [13] = 3 },
        [11] = { [1] = 3, [2] = 3, [5] = 3, [6] = 3, [8] = 1, [9] = 3, [12] = 1, [13] = 3 },
        [12] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 1 },
        [13] = { [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
    },
    ["Bad Durkheim"] = {
        [1] = { [2] = 1, [3] = 3, [4] = 3, [6] = 1, [7] = 1, [9] = 3 },
        [2] = { [1] = 1, [3] = 1, [4] = 1, [5] = 1, [7] = 1, [8] = 1, [9] = 1 },
        [3] = { [1] = 3, [2] = 1, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1 },
        [4] = { [1] = 3, [2] = 1, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1 },
        [5] = { [2] = 1 },
        [6] = { [1] = 1, [3] = 3, [4] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [7] = { [1] = 1, [2] = 1, [3] = 3, [4] = 3, [6] = 3, [8] = 3, [9] = 3 },
        [8] = { [2] = 1, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [9] = 3 },
        [9] = { [1] = 3, [2] = 1, [3] = 1, [4] = 1, [6] = 3, [7] = 3, [8] = 3 },
    },
    ["Baumholder FARP"] = {
        [1] = { [2] = 1, [3] = 3, [4] = 1, [6] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 1, [11] = 3, [12] = 1 },
        [2] = { [1] = 1, [3] = 3, [5] = 3, [6] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 1, [11] = 1, [12] = 3 },
        [4] = { [1] = 1, [3] = 3, [5] = 3, [6] = 3, [8] = 1, [9] = 1, [10] = 1, [11] = 1, [12] = 3 },
        [5] = { [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 1, [11] = 3, [12] = 1 },
        [6] = { [1] = 1, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [7] = 1, [9] = 3, [10] = 3, [11] = 3, [12] = 1 },
        [7] = { [1] = 1, [3] = 3, [5] = 3, [6] = 1, [9] = 3, [10] = 3, [11] = 3 },
        [8] = { [1] = 1, [2] = 3, [3] = 3, [4] = 1, [5] = 3, [9] = 3, [10] = 1, [11] = 3, [12] = 3 },
        [9] = { [1] = 1, [2] = 3, [3] = 3, [4] = 1, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [10] = 1, [12] = 3 },
        [10] = { [1] = 1, [2] = 3, [3] = 1, [4] = 1, [5] = 1, [6] = 3, [7] = 3, [8] = 1, [9] = 1, [11] = 1, [12] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 1, [12] = 3 },
        [12] = { [1] = 1, [3] = 3, [4] = 3, [5] = 1, [6] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
    },
    ["Bindersleben"] = {
        [1] = { [3] = 3, [11] = 3, [12] = 3, [13] = 3 },
        [2] = { [3] = 1, [6] = 1, [11] = 3, [12] = 3, [13] = 3, [14] = 3 },
        [3] = { [1] = 3, [2] = 1, [4] = 1, [6] = 3, [7] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3 },
        [4] = { [3] = 1 },
        [5] = { [6] = 3, [7] = 3, [8] = 1, [9] = 3, [10] = 3, [11] = 1, [13] = 1 },
        [6] = { [2] = 1, [3] = 3, [5] = 3, [8] = 1, [10] = 3, [13] = 3 },
        [7] = { [3] = 3, [5] = 3, [8] = 1, [9] = 3, [10] = 3, [13] = 3 },
        [8] = { [5] = 1, [6] = 1, [7] = 1, [9] = 3, [10] = 1, [11] = 1, [13] = 3 },
        [9] = { [3] = 1, [5] = 3, [7] = 3, [8] = 3, [10] = 3, [13] = 3, [14] = 1 },
        [10] = { [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [12] = 1, [14] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [8] = 1, [12] = 1, [13] = 3 },
        [12] = { [1] = 3, [2] = 3, [3] = 3, [10] = 1, [11] = 1, [13] = 3 },
        [13] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3, [14] = 3 },
        [14] = { [1] = 1, [2] = 3, [3] = 3, [9] = 1, [10] = 3, [13] = 3 },
    },
    ["Bitburg"] = {
        [1] = { [2] = 1, [4] = 3 },
        [2] = { [1] = 1 },
        [3] = { [4] = 1 },
        [4] = { [1] = 3, [3] = 1 },
    },
    ["Bornholm"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3 },
        [2] = { [1] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3 },
        [3] = { [1] = 1, [2] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [7] = 3, [9] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [7] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [9] = 3 },
        [8] = { [2] = 1 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [7] = 3 },
    },
    ["Braunschweig"] = {
        [1] = { [7] = 1, [9] = 1, [10] = 1 },
        [2] = { [5] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 1 },
        [3] = { [4] = 1, [5] = 3, [6] = 1, [8] = 3 },
        [4] = { [3] = 1, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 1 },
        [5] = { [2] = 3, [3] = 3, [4] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [6] = { [2] = 3, [3] = 1, [5] = 1, [8] = 3, [10] = 1 },
        [7] = { [1] = 1, [2] = 1, [4] = 3, [5] = 3, [8] = 3 },
        [8] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [10] = 3 },
        [9] = { [1] = 1, [2] = 1, [4] = 3, [5] = 3 },
        [10] = { [1] = 1, [4] = 1, [5] = 3, [6] = 1, [8] = 3 },
    },
    ["Bremen"] = {
        [1] = { [2] = 1, [3] = 3, [6] = 3, [7] = 1, [9] = 1 },
        [2] = { [1] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 3, [8] = 1, [9] = 3 },
        [3] = { [1] = 3, [2] = 1, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [4] = { [1] = 1, [3] = 3, [6] = 1, [8] = 1 },
        [5] = { [1] = 1, [3] = 3, [6] = 1, [8] = 1, [10] = 1 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [5] = 1, [8] = 3 },
        [7] = { [1] = 1 },
        [8] = { [2] = 1, [3] = 3, [5] = 1, [6] = 3, [10] = 1 },
        [9] = { [1] = 1, [2] = 3, [3] = 3 },
        [10] = { [1] = 1, [3] = 3, [5] = 1, [8] = 1, [9] = 1 },
    },
    ["Briest"] = {
        [1] = { [2] = 1, [4] = 1, [5] = 1, [7] = 1, [8] = 1, [10] = 1 },
        [2] = { [1] = 1, [4] = 1, [7] = 1, [8] = 1, [9] = 3, [10] = 3 },
        [3] = { [6] = 3, [8] = 3, [11] = 1 },
        [4] = { [1] = 1, [5] = 3, [7] = 3, [8] = 3 },
        [5] = { [1] = 1, [4] = 3, [6] = 1, [8] = 1, [10] = 1 },
        [6] = { [3] = 3, [5] = 1, [11] = 3 },
        [7] = { [1] = 1, [2] = 1, [4] = 3, [8] = 3, [9] = 1, [10] = 3 },
        [8] = { [1] = 1, [2] = 1, [3] = 3, [4] = 3, [5] = 1, [7] = 3, [9] = 3, [10] = 3, [11] = 1 },
        [9] = { [2] = 3, [8] = 3, [10] = 1 },
        [10] = { [1] = 1, [2] = 3, [5] = 1, [7] = 3, [8] = 3, [9] = 1 },
        [11] = { [3] = 1, [6] = 3, [8] = 1 },
    },
    ["Chemical Factory"] = {
        [1] = { [2] = 1, [5] = 1, [16] = 1 },
        [2] = { [1] = 1, [4] = 3, [5] = 1, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 1, [15] = 3 },
        [3] = { [4] = 3, [7] = 1, [8] = 1, [11] = 3, [12] = 3, [15] = 1, [16] = 3 },
        [4] = { [2] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 1, [11] = 3, [12] = 3, [13] = 1, [15] = 1, [16] = 3 },
        [5] = { [1] = 1, [2] = 1, [4] = 1, [11] = 3, [12] = 3, [13] = 1, [15] = 1, [16] = 3 },
        [6] = { [2] = 3, [4] = 3, [5] = 1, [7] = 1, [8] = 3, [9] = 1, [11] = 3, [12] = 1, [13] = 3, [14] = 3, [15] = 3 },
        [7] = { [4] = 3, [8] = 1, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [15] = 3, [16] = 1 },
        [8] = { [2] = 3, [4] = 3, [5] = 1, [6] = 3, [7] = 1, [11] = 3, [13] = 3, [14] = 3, [15] = 3 },
        [9] = { [2] = 3, [4] = 3, [6] = 1, [10] = 3, [11] = 1, [13] = 3, [14] = 3 },
        [10] = { [2] = 3, [4] = 1, [9] = 3, [11] = 1, [13] = 3, [14] = 1 },
        [11] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 1, [12] = 3, [13] = 3, [14] = 1, [15] = 3, [16] = 3 },
        [12] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 1, [7] = 3, [11] = 3, [13] = 3, [15] = 3, [16] = 3 },
        [13] = { [2] = 3, [4] = 1, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [15] = 3, [16] = 1 },
        [14] = { [6] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 1, [11] = 1, [16] = 1 },
        [15] = { [2] = 3, [3] = 1, [4] = 1, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [11] = 3, [12] = 3, [13] = 3, [16] = 3 },
        [16] = { [1] = 1, [3] = 3, [4] = 3, [5] = 3, [7] = 1, [11] = 3, [12] = 3, [13] = 1, [14] = 1, [15] = 3 },
    },
    ["Fassberg"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 1, [5] = 3, [6] = 3, [8] = 3 },
        [2] = { [1] = 3, [7] = 3, [8] = 3 },
        [3] = { [1] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [4] = { [6] = 1 },
        [5] = { [1] = 3, [6] = 1, [7] = 3 },
        [6] = { [1] = 3, [3] = 3, [4] = 1, [5] = 1, [7] = 3, [8] = 3 },
        [7] = { [2] = 3, [3] = 3, [4] = 1, [5] = 3, [6] = 3, [8] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [7] = 3 },
    },
    ["Frankfurt"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [6] = 3, [8] = 1, [9] = 3, [10] = 1, [12] = 3, [14] = 3 },
        [2] = { [1] = 3, [5] = 1, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 1, [12] = 3, [13] = 3, [14] = 3 },
        [3] = { [1] = 3, [5] = 1, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 1, [12] = 3, [13] = 3, [14] = 3 },
        [4] = { [1] = 3, [6] = 3, [8] = 3, [9] = 3, [13] = 3, [14] = 3 },
        [5] = { [2] = 1, [3] = 1 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [8] = 3, [12] = 3, [13] = 3 },
        [7] = { [2] = 1, [3] = 1 },
        [8] = { [1] = 1, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [9] = 3, [10] = 1, [12] = 3, [14] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [8] = 3, [10] = 1, [12] = 3, [13] = 3 },
        [10] = { [1] = 1, [2] = 1, [3] = 1, [8] = 1, [9] = 1, [12] = 1, [13] = 1, [14] = 1 },
        [12] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 1, [13] = 3, [14] = 3 },
        [13] = { [2] = 3, [3] = 3, [4] = 3, [6] = 3, [9] = 3, [10] = 1, [12] = 3, [14] = 3 },
        [14] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [8] = 3, [10] = 1, [12] = 3, [13] = 3 },
    },
    ["Fritzlar"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 1 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [5] = { [9] = 1 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [7] = { [1] = 1, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [8] = 3, [9] = 3, [11] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [8] = 3, [9] = 3, [11] = 3 },
        [11] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
    },
    ["Fulda"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 1, [9] = 1, [10] = 3, [11] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 1, [8] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [7] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [6] = 1, [7] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [6] = { [5] = 1, [11] = 1 },
        [7] = { [1] = 1, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [8] = 1, [11] = 3, [12] = 3 },
        [8] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 1, [9] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [9] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 1, [7] = 1, [8] = 1, [10] = 1, [11] = 1, [12] = 1 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [8] = 3, [9] = 1, [11] = 3, [12] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 1, [10] = 3, [12] = 3 },
        [12] = { [1] = 1, [2] = 3, [3] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3 },
    },
    ["Garz"] = {
        [1] = { [3] = 1, [12] = 1 },
        [2] = { [4] = 3, [5] = 3, [10] = 3, [11] = 3, [13] = 3, [14] = 3 },
        [3] = { [1] = 1, [4] = 1, [5] = 1, [10] = 1 },
        [4] = { [2] = 3, [3] = 1, [5] = 1, [6] = 1, [9] = 1, [10] = 3, [12] = 3 },
        [5] = { [2] = 3, [3] = 1, [11] = 3, [12] = 3, [13] = 3 },
        [6] = { [4] = 1, [7] = 3, [8] = 3, [11] = 1 },
        [7] = { [6] = 3, [8] = 3, [14] = 1 },
        [8] = { [6] = 3, [7] = 3 },
        [9] = { [4] = 1 },
        [10] = { [2] = 3, [3] = 1, [4] = 3, [11] = 3, [12] = 3, [13] = 3 },
        [11] = { [2] = 3, [5] = 3, [6] = 1, [10] = 3, [12] = 3 },
        [12] = { [1] = 1, [4] = 3, [5] = 3, [10] = 3, [11] = 3, [13] = 3, [14] = 3 },
        [13] = { [2] = 3, [5] = 3, [10] = 3, [12] = 3 },
        [14] = { [2] = 3, [7] = 1, [12] = 3 },
    },
    ["Gelnhausen"] = {
        [1] = { [6] = 1, [7] = 1 },
        [2] = { [1] = 1, [5] = 1, [6] = 3, [7] = 3, [9] = 1, [10] = 3 },
        [3] = { [4] = 1, [9] = 1, [10] = 3 },
        [4] = { [3] = 1, [5] = 1, [8] = 1, [9] = 1, [10] = 1 },
        [5] = { [2] = 1, [4] = 1, [10] = 1 },
        [6] = { [1] = 1, [2] = 3, [7] = 3, [8] = 3, [10] = 3 },
        [7] = { [1] = 1, [2] = 3, [3] = 1, [6] = 3, [8] = 3, [9] = 1, [10] = 3 },
        [8] = { [4] = 1, [6] = 3, [7] = 3, [10] = 3 },
        [9] = { [2] = 1, [3] = 1, [4] = 1, [7] = 1 },
        [10] = { [2] = 3, [3] = 3, [4] = 1, [5] = 1, [6] = 3, [7] = 3, [8] = 3 },
    },
    ["Giebelstadt"] = {
        [1] = { [2] = 3, [4] = 1, [5] = 3, [6] = 3, [9] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3 },
        [3] = { [2] = 3, [5] = 3, [6] = 3, [8] = 3 },
        [4] = { [1] = 1, [2] = 3, [5] = 3, [9] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [8] = 3, [9] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [9] = 3 },
        [8] = { [2] = 3, [3] = 3, [5] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 3 },
    },
    ["Hahn"] = {
        [1] = { [7] = 1, [9] = 3 },
        [2] = { [5] = 3, [8] = 3, [9] = 3 },
        [3] = { [6] = 3 },
        [4] = { [6] = 1, [7] = 1, [8] = 3, [9] = 3 },
        [5] = { [2] = 3, [8] = 3, [9] = 3 },
        [6] = { [3] = 3, [4] = 1, [7] = 1 },
        [7] = { [1] = 1, [4] = 1, [6] = 1 },
        [8] = { [1] = 1, [2] = 3, [4] = 3, [5] = 3, [7] = 1, [9] = 3 },
        [9] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 1, [7] = 1, [8] = 3 },
    },
    ["Hamburg"] = {
        [1] = { [8] = 1, [9] = 3, [10] = 3 },
        [2] = { [3] = 1 },
        [3] = { [2] = 1, [5] = 1, [6] = 3, [7] = 3, [9] = 3, [10] = 3 },
        [4] = { [5] = 1 },
        [5] = { [3] = 1, [4] = 1 },
        [6] = { [3] = 3, [7] = 1, [8] = 3, [10] = 3 },
        [7] = { [3] = 3, [6] = 1, [8] = 3, [10] = 3 },
        [8] = { [1] = 1, [6] = 3, [7] = 3 },
        [9] = { [1] = 3, [3] = 3 },
        [10] = { [1] = 3, [3] = 3, [6] = 3, [7] = 3 },
    },
    ["Hannover"] = {
        [1] = { [2] = 1, [4] = 3, [5] = 3, [6] = 1 },
        [2] = { [1] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 1 },
        [3] = { [2] = 1 },
        [4] = { [1] = 3, [2] = 3, [5] = 3, [6] = 3, [8] = 1, [9] = 1, [10] = 3 },
        [5] = { [1] = 3, [2] = 3, [4] = 3, [6] = 3, [8] = 3, [10] = 3 },
        [6] = { [1] = 1, [2] = 1, [4] = 3, [5] = 3 },
        [8] = { [4] = 1, [5] = 3, [9] = 3 },
        [9] = { [4] = 1, [8] = 3 },
        [10] = { [4] = 3, [5] = 3 },
    },
    ["Kastrup City"] = {
        [1] = { [3] = 1, [7] = 3 },
        [2] = { [7] = 3, [8] = 3, [10] = 3, [12] = 1 },
        [3] = { [1] = 1, [5] = 1, [7] = 3, [10] = 3, [12] = 3 },
        [4] = { [5] = 1, [7] = 3, [10] = 3, [12] = 3 },
        [5] = { [3] = 1, [4] = 1, [7] = 3, [10] = 3, [12] = 3 },
        [6] = { [8] = 3, [9] = 3, [13] = 3 },
        [7] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [8] = { [1] = 3, [2] = 3, [6] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [9] = { [6] = 3, [8] = 3, [11] = 3 },
        [10] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [11] = 3, [12] = 3 },
        [11] = { [7] = 3, [8] = 3, [9] = 3, [10] = 3, [13] = 3 },
        [12] = { [2] = 1, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [10] = 3 },
        [13] = { [6] = 3, [11] = 3 },
    },
    ["Laage"] = {
        [1] = { [2] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [10] = 1 },
        [2] = { [1] = 1, [3] = 1, [6] = 1, [7] = 1, [9] = 1 },
        [3] = { [2] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 1 },
        [4] = { [1] = 3, [6] = 3, [7] = 1, [9] = 3 },
        [5] = { [1] = 3, [2] = 1, [3] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [6] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [8] = 3, [9] = 3 },
        [7] = { [1] = 3, [2] = 1, [3] = 3, [4] = 1, [5] = 3, [8] = 3, [9] = 3 },
        [8] = { [1] = 1, [3] = 1, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3 },
        [9] = { [1] = 3, [2] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [10] = { [1] = 1, [7] = 1, [8] = 3, [11] = 1 },
        [11] = { [10] = 1, [12] = 3, [13] = 3 },
        [12] = { [11] = 3, [13] = 3 },
        [13] = { [11] = 3, [12] = 3 },
    },
    ["Larz"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 1, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [14] = 3, [15] = 1, [16] = 3, [17] = 3, [18] = 3, [19] = 3 },
        [2] = { [1] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 1, [14] = 3, [16] = 3, [18] = 3 },
        [3] = { [1] = 3, [2] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [14] = 3, [16] = 3, [17] = 3, [18] = 3, [19] = 3 },
        [4] = { [1] = 1, [7] = 1, [13] = 1, [19] = 1 },
        [5] = { [1] = 1, [7] = 1, [13] = 1, [14] = 1, [18] = 1, [19] = 1 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [14] = 3, [16] = 3, [17] = 3, [19] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [5] = 1, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [16] = 3, [17] = 3, [18] = 1, [19] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [12] = 3, [14] = 3, [16] = 3, [17] = 3, [18] = 3, [19] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [12] = 3, [14] = 3, [17] = 3, [18] = 3, [19] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [14] = 3, [16] = 3, [17] = 3, [18] = 3, [19] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [7] = 3, [12] = 3, [17] = 3, [18] = 3, [19] = 3 },
        [12] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [14] = 3, [17] = 3, [18] = 3, [19] = 3 },
        [13] = { [2] = 1, [4] = 1, [5] = 1, [17] = 1 },
        [14] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [12] = 3, [15] = 1, [16] = 3, [17] = 3, [18] = 3, [19] = 3 },
        [15] = { [1] = 1, [14] = 1 },
        [16] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [14] = 3, [17] = 3, [18] = 3, [19] = 3 },
        [17] = { [1] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 1, [14] = 3, [16] = 3, [18] = 3 },
        [18] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [7] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [14] = 3, [16] = 3, [17] = 3, [19] = 3 },
        [19] = { [1] = 3, [3] = 3, [4] = 1, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [14] = 3, [16] = 3, [18] = 3 },
    },
    ["Laubach FARP"] = {
        [1] = { [2] = 3, [3] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3, [13] = 3, [16] = 3, [17] = 1 },
        [2] = { [1] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 1, [12] = 3, [13] = 1, [14] = 3, [15] = 3, [16] = 3, [17] = 1, [18] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 1, [5] = 1, [6] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 1, [14] = 3, [15] = 3, [17] = 1 },
        [4] = { [3] = 1, [5] = 3, [6] = 3, [14] = 3, [15] = 3, [16] = 3, [18] = 1 },
        [5] = { [3] = 1, [4] = 3, [6] = 1, [12] = 1, [14] = 1, [16] = 1, [18] = 1 },
        [6] = { [2] = 3, [3] = 3, [4] = 3, [5] = 1, [7] = 1, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [14] = 3, [15] = 1, [16] = 3, [17] = 1, [18] = 3 },
        [7] = { [1] = 3, [2] = 3, [6] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [17] = 1 },
        [8] = { [1] = 3, [2] = 3, [7] = 3, [9] = 1, [12] = 3, [17] = 1 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 1, [10] = 1, [12] = 3, [13] = 1, [14] = 3, [15] = 3, [16] = 3, [18] = 3 },
        [10] = { [1] = 1, [3] = 3, [6] = 3, [7] = 3, [9] = 1, [11] = 3, [12] = 1, [14] = 3, [15] = 3, [16] = 3, [18] = 3 },
        [11] = { [1] = 3, [2] = 1, [3] = 3, [6] = 3, [7] = 3, [10] = 3, [12] = 1, [14] = 3, [15] = 3, [16] = 3, [18] = 3 },
        [12] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 1, [11] = 1, [14] = 3, [15] = 3, [16] = 3, [17] = 1, [18] = 3 },
        [13] = { [1] = 3, [2] = 1, [7] = 3, [9] = 1, [16] = 1, [17] = 1 },
        [14] = { [2] = 3, [3] = 3, [4] = 3, [5] = 1, [6] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 3, [16] = 3, [18] = 3 },
        [15] = { [2] = 3, [3] = 3, [4] = 3, [6] = 1, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [16] = 3, [17] = 1, [18] = 3 },
        [16] = { [1] = 3, [2] = 3, [4] = 3, [5] = 1, [6] = 3, [8] = 1, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 1, [14] = 3, [15] = 3, [17] = 1, [18] = 3 },
        [17] = { [1] = 1, [2] = 1, [3] = 1, [6] = 1, [7] = 1, [8] = 1, [12] = 1, [13] = 1, [15] = 1, [16] = 1, [18] = 1 },
        [18] = { [1] = 1, [2] = 3, [4] = 1, [5] = 1, [6] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [14] = 3, [15] = 3, [16] = 3, [17] = 1 },
    },
    ["Lubeck"] = {
        [1] = { [2] = 1, [3] = 3, [4] = 3, [5] = 1, [11] = 3, [13] = 3, [14] = 3, [15] = 3 },
        [2] = { [1] = 1, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [13] = 3, [14] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [15] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [12] = 3, [13] = 3, [14] = 3, [15] = 3 },
        [5] = { [1] = 1, [4] = 1 },
        [6] = { [2] = 3, [3] = 3, [4] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 3, [14] = 3, [15] = 3 },
        [7] = { [2] = 3, [3] = 3, [4] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 3, [14] = 3, [15] = 3 },
        [8] = { [9] = 1 },
        [9] = { [2] = 3, [3] = 3, [6] = 1, [7] = 1, [8] = 1, [10] = 1, [11] = 3, [12] = 3, [14] = 3, [15] = 3 },
        [10] = { [2] = 3, [3] = 3, [6] = 3, [7] = 3, [9] = 1, [11] = 1, [12] = 3, [13] = 1, [14] = 3, [15] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 1, [12] = 3, [13] = 3, [14] = 3, [15] = 3 },
        [12] = { [3] = 3, [4] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [14] = 3, [15] = 3 },
        [13] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [10] = 1, [11] = 3, [14] = 3, [15] = 3 },
        [14] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [15] = 3 },
        [15] = { [1] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3 },
    },
    ["Mahlwinkel"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 1, [5] = 3, [10] = 3, [11] = 3 },
        [2] = { [1] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 1, [11] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [9] = 1, [10] = 3, [11] = 3 },
        [4] = { [1] = 1, [3] = 1, [5] = 1, [10] = 3, [11] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [10] = 3, [11] = 3 },
        [6] = { [2] = 3, [3] = 3, [7] = 1, [10] = 3, [11] = 3 },
        [7] = { [1] = 1, [2] = 3, [3] = 3, [4] = 1, [6] = 1, [8] = 3, [9] = 3, [10] = 1, [11] = 1 },
        [8] = { [2] = 1, [7] = 3, [10] = 3, [11] = 3 },
        [9] = { [2] = 1, [3] = 1, [7] = 3, [10] = 3, [11] = 3 },
        [10] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [11] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 3 },
    },
    ["Mendig"] = {
        [1] = { [2] = 3, [4] = 1, [5] = 3, [6] = 3, [8] = 3 },
        [2] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 1, [9] = 3 },
        [4] = { [1] = 1, [2] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 1 },
        [5] = { [1] = 3, [2] = 3, [6] = 1, [8] = 3, [9] = 1 },
        [6] = { [1] = 3, [2] = 3, [4] = 3, [5] = 1, [7] = 3, [8] = 3, [9] = 3 },
        [7] = { [2] = 1, [4] = 1, [6] = 3 },
        [8] = { [1] = 3, [2] = 1, [4] = 3, [5] = 3, [6] = 3, [9] = 3 },
        [9] = { [2] = 3, [4] = 1, [5] = 1, [6] = 3, [8] = 3 },
    },
    ["Mendig East FARP"] = {
        [4] = { [5] = 3, [6] = 1 },
        [5] = { [4] = 3 },
        [6] = { [4] = 1 },
    },
    ["Mendig North FARP"] = {
        [1] = { [4] = 3, [5] = 3, [6] = 3 },
        [2] = { [3] = 1 },
        [3] = { [2] = 1, [5] = 1, [6] = 3 },
        [4] = { [1] = 3, [5] = 3 },
        [5] = { [1] = 3, [3] = 1, [4] = 3 },
        [6] = { [1] = 3, [3] = 3 },
    },
    ["Naumburg FARP"] = {
        [1] = { [5] = 1, [6] = 1, [14] = 1, [15] = 1 },
        [2] = { [3] = 1, [6] = 1, [7] = 3, [14] = 1 },
        [3] = { [2] = 1, [5] = 1, [6] = 1, [7] = 3, [14] = 1 },
        [4] = { [11] = 1, [15] = 1 },
        [5] = { [1] = 1, [3] = 1, [7] = 1, [8] = 3, [9] = 1, [13] = 1, [14] = 3, [16] = 3 },
        [6] = { [1] = 1, [2] = 1, [3] = 1, [8] = 3, [9] = 1, [13] = 1, [14] = 3, [15] = 3, [16] = 3 },
        [7] = { [2] = 3, [3] = 3, [5] = 1, [13] = 3 },
        [8] = { [5] = 3, [6] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 3, [14] = 3, [16] = 3 },
        [9] = { [5] = 1, [6] = 1, [8] = 1, [14] = 3, [15] = 1, [16] = 1 },
        [10] = { [8] = 3, [12] = 3, [16] = 3 },
        [11] = { [4] = 1, [8] = 3, [12] = 3, [16] = 3 },
        [12] = { [8] = 3, [10] = 3, [11] = 3, [16] = 3 },
        [13] = { [5] = 1, [6] = 1, [7] = 3 },
        [14] = { [1] = 1, [2] = 1, [3] = 1, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [15] = 3, [16] = 3 },
        [15] = { [1] = 1, [4] = 1, [6] = 3, [9] = 1, [14] = 3, [16] = 1 },
        [16] = { [5] = 3, [6] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 3, [14] = 3, [15] = 1 },
    },
    ["Neubrandenburg"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [15] = 3, [16] = 3, [17] = 3, [18] = 3 },
        [2] = { [1] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 1, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [16] = 3, [17] = 3, [18] = 3 },
        [3] = { [1] = 3, [2] = 1, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [15] = 1, [16] = 3, [17] = 3, [18] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 1, [5] = 3, [6] = 1, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [16] = 1, [17] = 3, [18] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 1, [13] = 3, [14] = 3, [15] = 3, [17] = 3, [18] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [5] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [13] = 3, [15] = 3, [17] = 3, [18] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 1, [12] = 3, [14] = 3, [15] = 3, [16] = 3, [17] = 3 },
        [8] = { [1] = 3, [2] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [15] = 3, [16] = 1, [17] = 3, [18] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 3, [14] = 3, [15] = 3, [16] = 3, [17] = 3, [18] = 3 },
        [10] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [15] = 3, [16] = 3, [17] = 3, [18] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [12] = 3, [14] = 3, [15] = 3, [16] = 3, [17] = 3 },
        [12] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [13] = 3, [15] = 3, [16] = 3, [17] = 3, [18] = 3 },
        [13] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [10] = 3, [12] = 3, [14] = 3, [15] = 3, [16] = 3 },
        [14] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [13] = 3, [15] = 3, [16] = 1, [17] = 3, [18] = 3 },
        [15] = { [1] = 3, [3] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [16] = 3, [17] = 3, [18] = 3 },
        [16] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 1, [15] = 3, [17] = 3, [18] = 3 },
        [17] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [14] = 3, [15] = 3, [16] = 3, [18] = 3 },
        [18] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [12] = 3, [14] = 3, [15] = 3, [16] = 3, [17] = 3 },
    },
    ["Neuruppin"] = {
        [1] = { [3] = 1, [6] = 1 },
        [2] = { [4] = 1, [5] = 1, [6] = 1 },
        [3] = { [1] = 1, [5] = 1, [6] = 1, [7] = 1 },
        [4] = { [2] = 1, [6] = 1, [7] = 1, [10] = 3 },
        [5] = { [2] = 1, [3] = 1 },
        [6] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [7] = 1 },
        [7] = { [3] = 1, [4] = 1, [6] = 1, [8] = 1, [9] = 1 },
        [8] = { [4] = 1, [7] = 1, [17] = 3 },
        [9] = { [4] = 1, [7] = 1, [10] = 1, [15] = 3, [17] = 3 },
        [10] = { [4] = 3, [9] = 1, [12] = 1, [13] = 1, [15] = 3, [17] = 3 },
        [11] = { [12] = 1, [15] = 1, [16] = 3 },
        [12] = { [11] = 1, [14] = 1 },
        [13] = { [15] = 3 },
        [14] = { [12] = 1 },
        [15] = { [8] = 1, [9] = 3, [10] = 3, [11] = 1, [13] = 3 },
        [16] = { [11] = 3 },
        [17] = { [8] = 3, [9] = 3, [10] = 3 },
    },
    ["Parchim"] = {
        [1] = { [9] = 3, [10] = 1 },
        [2] = { [3] = 1 },
        [3] = { [2] = 1, [5] = 1, [9] = 3, [10] = 1 },
        [4] = { [6] = 1 },
        [5] = { [3] = 1, [10] = 1, [11] = 1 },
        [6] = { [4] = 1, [9] = 3 },
        [7] = { [8] = 1, [9] = 3 },
        [8] = { [7] = 1 },
        [9] = { [1] = 3, [3] = 3, [6] = 3, [7] = 3 },
        [10] = { [1] = 1, [3] = 1, [5] = 1, [11] = 3 },
        [11] = { [5] = 1, [10] = 3 },
    },
    ["Peenemunde"] = {
        [2] = { [3] = 3, [5] = 1, [10] = 1, [14] = 1, [15] = 3, [16] = 3 },
        [3] = { [2] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [14] = 1, [15] = 3, [16] = 3 },
        [5] = { [2] = 1, [11] = 1 },
        [6] = { [7] = 3, [8] = 1, [9] = 3, [10] = 1, [11] = 1, [12] = 3, [15] = 1 },
        [7] = { [2] = 1, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [15] = 3, [16] = 3 },
        [8] = { [3] = 3, [6] = 1, [7] = 3, [9] = 3, [11] = 3, [12] = 3, [16] = 1 },
        [9] = { [3] = 3, [6] = 3, [7] = 3, [8] = 3, [11] = 3, [12] = 3, [13] = 3, [16] = 1 },
        [10] = { [2] = 1, [3] = 3, [6] = 1, [7] = 3, [12] = 1, [14] = 1, [15] = 3, [16] = 3 },
        [11] = { [3] = 3, [5] = 1, [6] = 1, [7] = 3, [8] = 3, [9] = 3, [12] = 3, [13] = 3, [15] = 1, [16] = 1 },
        [12] = { [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 1, [11] = 3, [13] = 3, [15] = 3, [16] = 3 },
        [13] = { [2] = 1, [7] = 3, [9] = 3, [11] = 3, [12] = 3, [16] = 1 },
        [14] = { [2] = 1, [10] = 1, [15] = 3 },
        [15] = { [2] = 3, [3] = 3, [6] = 1, [7] = 3, [10] = 3, [11] = 1, [12] = 3, [14] = 3, [16] = 3 },
        [16] = { [2] = 3, [3] = 3, [7] = 3, [8] = 1, [9] = 1, [10] = 3, [11] = 3, [12] = 3, [13] = 1, [14] = 1, [15] = 3 },
    },
    ["Ramstein"] = {
        [1] = { [6] = 3, [7] = 1, [8] = 1 },
        [2] = { [5] = 3, [6] = 1, [11] = 3 },
        [4] = { [5] = 1 },
        [5] = { [2] = 3, [4] = 1, [11] = 3 },
        [6] = { [1] = 3, [2] = 1, [8] = 1, [9] = 3, [10] = 3 },
        [7] = { [1] = 1, [8] = 3 },
        [8] = { [1] = 1, [6] = 1, [7] = 3 },
        [9] = { [6] = 3, [10] = 3 },
        [10] = { [6] = 3, [9] = 3 },
        [11] = { [2] = 3, [5] = 3 },
    },
    ["SAM-Alpha"] = false,
    ["SAM-Bravo"] = {
        [1] = { [3] = 1 },
        [2] = { [3] = 3, [4] = 3 },
        [3] = { [1] = 1, [2] = 3, [4] = 1 },
        [4] = { [2] = 3, [3] = 1 },
    },
    ["SAM-Charlie"] = {
        [1] = { [2] = 1 },
        [2] = { [1] = 1 },
    },
    ["SAM-Delta"] = false,
    ["SAM-Echo"] = false,
    ["SAM-Foxtrot"] = false,
    ["SAM-Golf"] = false,
    ["SAM-Hotel"] = false,
    ["SAM-India"] = false,
    ["SAM-Juliett"] = false,
    ["SAM-Kilo"] = false,
    ["SAM-Lima"] = {
        [1] = { [2] = 1 },
        [2] = { [1] = 1 },
    },
    ["Salzungen FARP"] = {
        [1] = { [3] = 3, [5] = 1, [6] = 3, [7] = 3, [9] = 3, [10] = 3 },
        [2] = { [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 1 },
        [3] = { [1] = 3, [2] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [4] = { [9] = 1, [11] = 1, [12] = 1 },
        [5] = { [1] = 1, [3] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 1, [12] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [6] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [8] = { [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3 },
        [9] = { [1] = 3, [2] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [10] = { [1] = 3, [2] = 1, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [12] = 3 },
        [11] = { [3] = 3, [4] = 1, [6] = 1, [9] = 3, [12] = 1 },
        [12] = { [3] = 3, [4] = 1, [5] = 1, [6] = 3, [9] = 3, [10] = 3, [11] = 1 },
    },
    ["Scheessel"] = {
        [1] = { [4] = 3, [5] = 3, [6] = 1, [7] = 3, [9] = 1, [10] = 3 },
        [3] = { [7] = 1 },
        [4] = { [1] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 1, [9] = 1, [10] = 3 },
        [5] = { [1] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 1, [10] = 3 },
        [6] = { [1] = 1, [4] = 3, [5] = 3, [7] = 3, [9] = 1, [10] = 1 },
        [7] = { [1] = 3, [3] = 1, [4] = 1, [5] = 3, [6] = 3, [9] = 1, [10] = 3 },
        [8] = { [4] = 1, [5] = 1 },
        [9] = { [1] = 1, [4] = 1, [5] = 1, [6] = 1, [7] = 1, [10] = 1 },
        [10] = { [1] = 3, [4] = 3, [5] = 3, [6] = 1, [7] = 3, [9] = 1 },
    },
    ["Schei\195\159e Factory"] = {
        [1] = { [4] = 3, [8] = 3, [11] = 3, [12] = 1 },
        [2] = { [3] = 1, [4] = 1, [5] = 3, [7] = 1, [8] = 1, [9] = 3, [11] = 1, [13] = 3 },
        [3] = { [2] = 1, [5] = 3 },
        [4] = { [1] = 3, [2] = 1, [5] = 1, [7] = 1, [8] = 3, [9] = 1, [10] = 1, [11] = 3, [13] = 1 },
        [5] = { [2] = 3, [3] = 3, [4] = 1, [6] = 3, [7] = 3, [9] = 3, [10] = 1, [12] = 3, [13] = 3 },
        [6] = { [5] = 3, [11] = 1, [12] = 3, [13] = 1 },
        [7] = { [2] = 1, [4] = 1, [5] = 3, [8] = 1, [10] = 1 },
        [8] = { [1] = 3, [2] = 1, [4] = 3, [7] = 1, [9] = 1, [11] = 3 },
        [9] = { [2] = 3, [4] = 1, [5] = 3, [8] = 1 },
        [10] = { [4] = 1, [5] = 1, [7] = 1, [13] = 1 },
        [11] = { [1] = 3, [2] = 1, [4] = 3, [6] = 1, [8] = 3, [12] = 1 },
        [12] = { [1] = 1, [5] = 3, [6] = 3, [11] = 1 },
        [13] = { [2] = 3, [3] = 1, [4] = 1, [5] = 3, [6] = 1, [10] = 1, [12] = 1 },
    },
    ["Schkeuditz"] = {
        [1] = { [2] = 1, [4] = 3, [5] = 3, [6] = 3, [9] = 1, [10] = 1 },
        [2] = { [1] = 1, [4] = 1, [5] = 1 },
        [3] = { [4] = 3, [5] = 3, [6] = 3 },
        [4] = { [1] = 3, [2] = 1, [3] = 3, [5] = 1, [6] = 3, [9] = 3, [10] = 1 },
        [5] = { [1] = 3, [2] = 1, [3] = 3, [4] = 1, [6] = 3, [9] = 3 },
        [6] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [9] = 3 },
        [7] = { [8] = 1, [11] = 1 },
        [8] = { [7] = 1, [11] = 1 },
        [9] = { [1] = 1, [4] = 3, [5] = 3, [6] = 3 },
        [10] = { [1] = 1, [4] = 1 },
        [11] = { [7] = 1, [8] = 1 },
    },
    ["Spangdahlem"] = {
        [1] = { [3] = 3, [4] = 3 },
        [2] = { [8] = 1 },
        [3] = { [1] = 3, [5] = 1, [6] = 1, [8] = 3 },
        [4] = { [1] = 3, [6] = 1, [7] = 1, [8] = 3 },
        [5] = { [3] = 1, [6] = 1, [7] = 1 },
        [6] = { [3] = 1, [4] = 1, [5] = 1 },
        [7] = { [4] = 1, [5] = 1 },
        [8] = { [2] = 1, [3] = 3, [4] = 3 },
    },
    ["Sturup"] = {
        [1] = { [2] = 1, [3] = 3, [4] = 3, [10] = 3, [11] = 3 },
        [2] = { [1] = 1, [3] = 3, [4] = 3, [6] = 1, [10] = 3, [11] = 1, [12] = 1 },
        [3] = { [1] = 3, [2] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [4] = { [1] = 3, [2] = 3, [10] = 1, [11] = 1, [12] = 3 },
        [5] = { [12] = 1 },
        [6] = { [2] = 1 },
        [7] = { [8] = 3, [9] = 3 },
        [8] = { [7] = 3, [9] = 1, [13] = 3 },
        [9] = { [7] = 3, [8] = 1, [13] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [11] = 3, [12] = 3 },
        [11] = { [1] = 3, [2] = 1, [3] = 3, [4] = 1, [10] = 3, [12] = 1 },
        [12] = { [2] = 1, [3] = 3, [4] = 3, [5] = 1, [10] = 3, [11] = 1 },
        [13] = { [8] = 3, [9] = 3 },
    },
    ["Tegel"] = {
        [1] = { [9] = 1 },
        [2] = { [3] = 3, [7] = 3, [11] = 3 },
        [3] = { [2] = 3, [4] = 1, [7] = 3, [9] = 1, [10] = 3 },
        [4] = { [3] = 1, [6] = 3, [7] = 3, [9] = 3 },
        [5] = { [6] = 3, [7] = 3 },
        [6] = { [2] = 1, [4] = 3, [5] = 3, [7] = 3, [8] = 3 },
        [7] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [11] = 1 },
        [8] = { [6] = 3, [7] = 3 },
        [9] = { [1] = 1, [3] = 1, [4] = 3, [10] = 1 },
        [10] = { [3] = 3, [9] = 1, [11] = 3 },
        [11] = { [2] = 3, [7] = 1, [10] = 3 },
    },
    ["Templin"] = {
        [1] = { [5] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [2] = { [3] = 1, [6] = 1 },
        [3] = { [2] = 1, [4] = 1, [5] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3 },
        [4] = { [3] = 1, [6] = 1 },
        [5] = { [1] = 3, [3] = 3, [6] = 3, [7] = 3, [9] = 3, [11] = 3 },
        [6] = { [2] = 1, [4] = 1, [5] = 3, [7] = 1, [8] = 3, [10] = 3, [11] = 3 },
        [7] = { [3] = 3, [5] = 3, [6] = 1, [8] = 3, [10] = 3, [11] = 1 },
        [8] = { [1] = 3, [3] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [9] = { [1] = 3, [5] = 3, [8] = 3, [10] = 3 },
        [10] = { [1] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3 },
        [11] = { [3] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 3, [10] = 3 },
    },
    ["Tutow"] = {
        [1] = { [2] = 1, [6] = 1 },
        [2] = { [1] = 1, [3] = 3, [4] = 1, [6] = 3, [7] = 3, [8] = 3 },
        [3] = { [1] = 1, [2] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 1 },
        [4] = { [2] = 1, [3] = 3, [6] = 3, [7] = 1, [9] = 1 },
        [5] = { [6] = 3, [7] = 3 },
        [6] = { [1] = 1, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 1, [8] = 3, [10] = 3, [11] = 3 },
        [7] = { [1] = 1, [2] = 3, [3] = 3, [4] = 1, [5] = 3, [6] = 1, [8] = 3, [9] = 1, [10] = 3, [11] = 3 },
        [8] = { [2] = 3, [3] = 3, [6] = 3, [7] = 3, [9] = 1, [10] = 3, [11] = 3 },
        [9] = { [7] = 1, [8] = 1, [11] = 3 },
        [10] = { [6] = 3, [7] = 3, [8] = 3, [11] = 3 },
        [11] = { [1] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
    },
    ["Walldorf FARP"] = {
        [2] = { [3] = 3, [5] = 3, [7] = 1 },
        [3] = { [2] = 3, [4] = 1 },
        [4] = { [3] = 1, [5] = 1, [6] = 1, [7] = 1 },
        [5] = { [2] = 3, [4] = 1, [7] = 1 },
        [6] = { [4] = 1, [7] = 1 },
        [7] = { [2] = 1, [4] = 1, [5] = 1, [6] = 1 },
    },
    ["Walldurn FARP"] = {
        [1] = { [2] = 1, [4] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 1, [11] = 1, [13] = 1, [14] = 1, [15] = 1, [16] = 1 },
        [2] = { [1] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 1, [11] = 1, [12] = 1, [13] = 1, [14] = 1, [15] = 1, [16] = 1 },
        [3] = { [2] = 1, [4] = 1, [7] = 1, [10] = 1, [11] = 1, [13] = 1, [14] = 1, [16] = 1 },
        [4] = { [1] = 1, [2] = 1, [3] = 1, [5] = 3, [6] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 3, [11] = 1, [13] = 3, [14] = 1, [15] = 3, [16] = 3 },
        [5] = { [2] = 1, [4] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 1, [13] = 3, [14] = 3, [15] = 3, [16] = 3 },
        [6] = { [2] = 1, [4] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 1, [11] = 1, [13] = 1, [14] = 1, [15] = 1, [16] = 1 },
        [7] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 1, [8] = 1, [9] = 1, [10] = 1, [11] = 1, [13] = 1, [14] = 1 },
        [8] = { [1] = 1, [2] = 1, [4] = 1, [5] = 3, [6] = 1, [7] = 1, [10] = 1, [11] = 1, [13] = 3, [14] = 3, [15] = 3, [16] = 3 },
        [9] = { [1] = 1, [2] = 1, [4] = 1, [5] = 3, [6] = 1, [7] = 1, [10] = 3, [11] = 3, [13] = 3, [14] = 3, [15] = 3, [16] = 3 },
        [10] = { [1] = 1, [2] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 1, [7] = 1, [8] = 1, [9] = 3, [11] = 1, [13] = 1, [14] = 1, [15] = 1 },
        [11] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 3, [6] = 1, [7] = 1, [8] = 1, [9] = 3, [10] = 1, [12] = 3, [13] = 3, [14] = 3, [16] = 1 },
        [12] = { [5] = 1, [11] = 3, [13] = 3, [14] = 3 },
        [13] = { [1] = 1, [2] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 1, [7] = 1, [8] = 3, [9] = 3, [11] = 3, [12] = 3, [14] = 3, [15] = 1, [16] = 1 },
        [14] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 3, [6] = 1, [7] = 1, [8] = 3, [9] = 3, [10] = 1, [11] = 3, [12] = 3, [13] = 3, [16] = 1 },
        [15] = { [1] = 1, [2] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 1, [8] = 3, [9] = 3, [10] = 1, [13] = 1, [16] = 1 },
        [16] = { [1] = 1, [2] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 1, [8] = 3, [9] = 3, [11] = 1, [12] = 1, [13] = 1, [14] = 1, [15] = 1 },
    },
    ["Werneuchen"] = {
        [1] = { [4] = 3, [5] = 3, [6] = 1, [7] = 3 },
        [2] = { [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3 },
        [3] = { [2] = 1, [4] = 3, [5] = 3, [6] = 1, [7] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 1, [7] = 3, [8] = 1, [15] = 1 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [7] = 3 },
        [6] = { [1] = 1, [2] = 3, [3] = 1, [4] = 1 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [8] = 1 },
        [8] = { [4] = 1, [7] = 1 },
        [10] = { [11] = 3, [12] = 3, [13] = 3 },
        [11] = { [10] = 3, [12] = 3, [14] = 3 },
        [12] = { [10] = 3, [11] = 3, [13] = 3, [14] = 3 },
        [13] = { [10] = 3, [12] = 3, [14] = 3 },
        [14] = { [11] = 3, [12] = 3, [13] = 3 },
        [15] = { [4] = 1 },
    },
    ["Wismar"] = {
        [1] = { [2] = 1, [3] = 3, [4] = 3, [5] = 1, [6] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [2] = { [3] = 3, [4] = 3, [5] = 1, [6] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [3] = { [1] = 3, [2] = 3, [5] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [4] = { [1] = 3, [2] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 1 },
        [5] = { [1] = 1, [2] = 1, [3] = 1, [6] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 1, [11] = 1 },
        [6] = { [1] = 1, [2] = 1, [4] = 1, [5] = 1, [8] = 1, [12] = 1 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [8] = 3, [9] = 3, [10] = 3, [12] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [6] = 1, [7] = 3, [9] = 3, [10] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [6] = 1, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [9] = 3, [10] = 3 },
        [12] = { [1] = 3, [2] = 3, [4] = 1, [6] = 1, [7] = 3, [9] = 3, [10] = 3 },
    },
    ["Wundsdorf FARP"] = {
        [1] = { [2] = 1, [3] = 1, [5] = 3, [7] = 1, [8] = 3 },
        [2] = { [1] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [3] = { [1] = 1, [2] = 3, [4] = 3, [5] = 1, [7] = 3, [8] = 1 },
        [4] = { [1] = 1, [2] = 3, [3] = 3, [5] = 1, [7] = 1 },
        [5] = { [1] = 1, [2] = 3, [3] = 1, [4] = 1, [7] = 1, [8] = 3 },
        [6] = { [1] = 1, [2] = 3, [8] = 1 },
        [7] = { [1] = 1, [2] = 3, [3] = 3, [4] = 1, [5] = 1 },
        [8] = { [1] = 3, [2] = 3, [3] = 1, [5] = 3, [6] = 1 },
    },
    ["Zerbst"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [15] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [14] = 3, [15] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [14] = 3, [15] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [14] = 3, [15] = 3 },
        [5] = { [8] = 3, [9] = 1 },
        [6] = { [7] = 1, [8] = 1, [11] = 3, [12] = 3, [13] = 3 },
        [7] = { [6] = 1, [8] = 1, [9] = 1 },
        [8] = { [5] = 3, [6] = 1, [7] = 1, [9] = 1, [10] = 1, [11] = 1 },
        [9] = { [5] = 1, [7] = 1, [8] = 1, [10] = 3 },
        [10] = { [8] = 1, [9] = 3 },
        [11] = { [6] = 3, [8] = 1, [12] = 3, [13] = 3 },
        [12] = { [6] = 3, [11] = 3, [13] = 3 },
        [13] = { [6] = 3, [11] = 3, [12] = 3, [15] = 1 },
        [14] = { [2] = 3, [3] = 3, [4] = 3, [15] = 1 },
        [15] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [13] = 1, [14] = 1 },
    },
}
bc.zoneHasRoad = {
    ["Airracing Frankfurt"] = true,
    ["Altes Lager"] = true,
    ["Bad Durkheim"] = true,
    ["Baumholder FARP"] = true,
    ["Bindersleben"] = true,
    ["Bitburg"] = true,
    ["Bornholm"] = true,
    ["Braunschweig"] = true,
    ["Bremen"] = true,
    ["Briest"] = true,
    ["Chemical Factory"] = true,
    ["Fassberg"] = true,
    ["Frankfurt"] = true,
    ["Fritzlar"] = true,
    ["Fulda"] = true,
    ["Garz"] = true,
    ["Gelnhausen"] = true,
    ["Giebelstadt"] = true,
    ["Hahn"] = true,
    ["Hamburg"] = true,
    ["Hannover"] = true,
    ["Kastrup City"] = true,
    ["Laage"] = true,
    ["Larz"] = true,
    ["Laubach FARP"] = true,
    ["Lubeck"] = true,
    ["Mahlwinkel"] = true,
    ["Mendig"] = true,
    ["Mendig East FARP"] = true,
    ["Mendig North FARP"] = true,
    ["Naumburg FARP"] = true,
    ["Neubrandenburg"] = true,
    ["Neuruppin"] = true,
    ["Parchim"] = true,
    ["Peenemunde"] = true,
    ["Ramstein"] = true,
    ["SAM-Alpha"] = true,
    ["SAM-Bravo"] = true,
    ["SAM-Charlie"] = true,
    ["SAM-Delta"] = true,
    ["SAM-Echo"] = true,
    ["SAM-Foxtrot"] = true,
    ["SAM-Golf"] = true,
    ["SAM-Hotel"] = true,
    ["SAM-India"] = true,
    ["SAM-Juliett"] = true,
    ["SAM-Kilo"] = true,
    ["SAM-Lima"] = true,
    ["Salzungen FARP"] = true,
    ["Scheessel"] = true,
    ["Schei\195\159e Factory"] = true,
    ["Schkeuditz"] = true,
    ["Spangdahlem"] = true,
    ["Sturup"] = true,
    ["Tegel"] = true,
    ["Templin"] = true,
    ["Tutow"] = true,
    ["Walldorf FARP"] = true,
    ["Walldurn FARP"] = true,
    ["Werneuchen"] = true,
    ["Wismar"] = true,
    ["Wundsdorf FARP"] = true,
    ["Zerbst"] = true,
}
bc.subZoneRoadPoints = {
    ["Frankfurt-12"] = { x = -442403.54897306999, z = -856921.77584854001, distance = 37.922094620355615 },
    ["Frankfurt-13"] = { x = -440463.11997980002, z = -855595.09772813995, distance = 299.35010346913026 },
    ["Frankfurt-14"] = { x = -441558.81205017999, z = -852668.07521684002, distance = 67.686536465240366 },
    ["Hannover-10"] = { x = -188758.22836099999, z = -730496.73897939001, distance = 197.54069889587876 },
    ["Hannover-8"] = { x = -188014.49293536, z = -730555.89311889, distance = 237.58195171045483 },
    ["Hannover-9"] = { x = -187701.52495650999, z = -731698.75496406003, distance = 294.48052957193772 },
    ["Peenemunde-10"] = { x = -35217.241716069002, z = -435125.81320352998, distance = 300.73370744695387 },
    ["Peenemunde-11"] = { x = -37352.183086767, z = -436425.64229629998, distance = 274.22632231505349 },
    ["Peenemunde-12"] = { x = -37391.862574749997, z = -436973.76693078998, distance = 270.52564722727419 },
    ["Peenemunde-13"] = { x = -36681.474157780998, z = -434116.53589046001, distance = 175.3708875990298 },
    ["Peenemunde-14"] = { x = -34966.763983650002, z = -436088.03900173999, distance = 427.33016025117837 },
    ["Peenemunde-15"] = { x = -35197.47853416, z = -434993.00785944, distance = 299.01430595073293 },
    ["Peenemunde-16"] = { x = -36038.382450694, z = -434790.93128606997, distance = 88.291499374948017 },
    ["Peenemunde-6"] = { x = -38270.062735514999, z = -435149.42345395999, distance = 356.04817202940353 },
    ["Peenemunde-7"] = { x = -38370.919195297, z = -435594.64233876002, distance = 77.934469988135476 },
    ["Peenemunde-8"] = { x = -36262.365724091003, z = -434120.85152781999, distance = 195.95297479815326 },
    ["Peenemunde-9"] = { x = -35864.113818928003, z = -434161.00645733002, distance = 382.20167327778211 },
    ["Werneuchen-10"] = { x = -206790.81498318, z = -452325.95133567997, distance = 393.10761101008779 },
    ["Werneuchen-11"] = { x = -206766.19293875, z = -452904.61365305999, distance = 135.40927728027592 },
    ["Werneuchen-12"] = { x = -207046.63450787999, z = -453655.06976525002, distance = 190.75277940269871 },
    ["Werneuchen-13"] = { x = -206761.94917735999, z = -452612.35033341998, distance = 427.44653487514626 },
    ["Werneuchen-14"] = { x = -206769.57917822999, z = -451997.37232601998, distance = 96.516235491187615 },
}
-- END MEASURED SUBZONE ROADS
if RankingSystem then
bc.rankFile = (lfs and (lfs.writedir()..'Missions/Saves/Foothold_Ranks.lua')) or 'Foothold_Ranks.lua'
env.info('Foothold - Rank file path: '..bc.rankFile)
end
Hunt = true

zones = {
	
    bitburg         = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Bitburg',            size='big',         side=2, level=25, upgrades=upgrades.airfieldStart,   crates={},flavorText=flavor.bitburg}),
    spangdahlem     = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Spangdahlem',        size='big',         side=2, level=25, upgrades=upgrades.airfieldStart,   crates={},flavorText=flavor.spangdahlem}),
    hahn            = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Hahn',               size='big',         side=1, level=25, upgrades=upgrades.airfield2,       crates={},flavorText=flavor.hahn, noLongRangeSam=true}),
    airrcing        = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Airracing Frankfurt',size='small',       side=1, level=25, upgrades=upgrades.farp,            crates={},flavorText=flavor.airrcing}),
    mendig          = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Mendig',             size='medium',      side=1, level=25, upgrades=upgrades.airfield2,       crates={},flavorText=flavor.mendig}),
    mendignorth     = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Mendig North FARP',  size='small',       side=1, level=25, upgrades=upgrades.farp,            crates={},flavorText=flavor.mendignorth}),
    mendigeast      = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Mendig East FARP',   size='small',       side=1, level=25, upgrades=upgrades.farp,            crates={},flavorText=flavor.mendigeast}),
    baumholderfarp  = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Baumholder FARP',    size='small',       side=1, level=25, upgrades=upgrades.farp,            crates={},flavorText=flavor.baumholderfarp}),
    ramstein        = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Ramstein',           size='big',         side=1, level=25, upgrades=upgrades.airfield1,       crates={},flavorText=flavor.ramstein,income=0.1}),
    baddurkheim     = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Bad Durkheim',       size='medium',      side=1, level=25, upgrades=upgrades.airfield1,       crates={},flavorText=flavor.baddurkheim}),
    walldorffarp    = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Walldorf FARP',      size='small',       side=1, level=25, upgrades=upgrades.farp,            crates={},flavorText=flavor.walldorffarp}),
    walldurnfarp    = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Walldurn FARP',      size='small',       side=1, level=25, upgrades=upgrades.farp2,           crates={},flavorText=flavor.walldurnfarp}),
	giebelstadt     = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Giebelstadt',        size='medium',      side=1, level=25, upgrades=upgrades.airfield1,       crates={},flavorText=flavor.giebelstadt}),
    frankfurt       = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Frankfurt',          size='extrabig',    side=1, level=25, upgrades=upgrades.airfield1,       crates={},flavorText=flavor.frankfurt,income=0.2}),
    gelnhausen      = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Gelnhausen',         size='medium',      side=1, level=25, upgrades=upgrades.airfield2,       crates={},flavorText=flavor.gelnhausen}),
    laubachfarp     = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Laubach FARP',       size='small',       side=1, level=25, upgrades=upgrades.airfield4,       crates={},flavorText=flavor.laubachfarp}), --Gütersloh
    fulda           = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Fulda',              size='medium',      side=1, level=25, upgrades=upgrades.farp2,           crates={},flavorText=flavor.fulda}),
    fritzlar        = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Fritzlar',           size='medium',      side=1, level=25, upgrades=upgrades.farp2,           crates={},flavorText=flavor.fritzlar}),
    salzungenfarp   = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Salzungen FARP',     size='small',       side=1, level=25, upgrades=upgrades.farp2,           crates={},flavorText=flavor.salzungenfarp}),
    bindersleben    = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Bindersleben',       size='big',         side=1, level=25, upgrades=upgrades.airfield1,       crates={},flavorText=flavor.bindersleben,income=0.1}),
    naumburgfarp    = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Naumburg FARP',      size='small',       side=1, level=25, upgrades=upgrades.farp2,           crates={},flavorText=flavor.naumburgfarp}),
    schkeuditz      = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Schkeuditz',         size='big',         side=1, level=25, upgrades=upgrades.airfield3,       crates={},flavorText=flavor.schkeuditz,income=0.2}),
    zerbst          = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Zerbst',             size='medium',      side=1, level=25, upgrades=upgrades.airfield2,       crates={},flavorText=flavor.zerbst}), -- kommit hit
    mahlwinkel      = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Mahlwinkel',         size='big',         side=1, level=25, upgrades=upgrades.airfield1,       crates={},flavorText=flavor.mahlwinkel,income=0.1}),
    briest          = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Briest',             size='small',       side=1, level=25, upgrades=upgrades.farp1,           crates={},flavorText=flavor.briest}),
    alteslager      = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Altes Lager',        size='medium',      side=1, level=25, upgrades=upgrades.farp2,           crates={},flavorText=flavor.alteslager}),
    wundsdorffarp   = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Wundsdorf FARP',     size='small',       side=1, level=25, upgrades=upgrades.farp2,           crates={},flavorText=flavor.wundsdorffarp}),
    tegel           = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Tegel',              size='big',         side=1, level=25, upgrades=upgrades.airfield1,       crates={},flavorText=flavor.tegel,income=0.2}),
    werneuchen      = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Werneuchen',         size='medium',      side=1, level=25, upgrades=upgrades.airfield2,       crates={},flavorText=flavor.werneuchen}),
    templin         = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Templin',            size='medium',      side=1, level=25, upgrades=upgrades.airfield4,       crates={},flavorText=flavor.templin}),
    neuruppin       = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Neuruppin',          size='medium',      side=1, level=25, upgrades=upgrades.airfield1,       crates={},flavorText=flavor.neuruppin}),
    hannover        = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Hannover',           size='extrabig',    side=1, level=25, upgrades=upgrades.airfield2,       crates={},flavorText=flavor.hannover,income=2}),
    scheessel       = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Scheessel',          size='medium',      side=1, level=25, upgrades=upgrades.airfield3,       crates={},flavorText=flavor.scheessel}),
    bremen          = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Bremen',             size='big',         side=1, level=25, upgrades=upgrades.airfield1,       crates={},flavorText=flavor.bremen}),
    hamburg         = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Hamburg',            size='extrabig',    side=1, level=25, upgrades=upgrades.airfield4,       crates={},flavorText=flavor.hamburg,income=0.1}),
    braunschweig    = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Braunschweig',       size='medium',      side=1, level=25, upgrades=upgrades.airfield3,       crates={},flavorText=flavor.braunschweig}),
    fassberg        = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Fassberg',           size='medium',      side=1, level=25, upgrades=upgrades.airfield2,       crates={},flavorText=flavor.fassberg}),
    lubeck          = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Lubeck',             size='big',         side=1, level=25, upgrades=upgrades.airfield6,       crates={},flavorText=flavor.lubeck}),
    laage           = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Laage',              size='medium',      side=1, level=25, upgrades=upgrades.airfield2,       crates={},flavorText=flavor.laage}),
    wismar          = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Wismar',             size='medium',      side=1, level=25, upgrades=upgrades.Wismar,       	 crates={},flavorText=flavor.wismar}),
    tutow           = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Tutow',              size='medium',      side=1, level=25, upgrades=upgrades.airfield3,       crates={},flavorText=flavor.tutow}),
    peenemunde      = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Peenemunde',         size='medium',      side=1, level=25, upgrades=upgrades.airfield3,       crates={},flavorText=flavor.peenemunde,income=0.1}),
    garz            = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Garz',               size='medium',      side=1, level=25, upgrades=upgrades.airfield2,       crates={},flavorText=flavor.garz}),
    neubrandenburg  = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Neubrandenburg',     size='medium',      side=1, level=25, upgrades=upgrades.airfield3,       crates={},flavorText=flavor.neubrandenburg}),
    parchim         = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Parchim',            size='medium',      side=1, level=25, upgrades=upgrades.airfield4,       crates={},flavorText=flavor.parchim}),
    larz            = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Larz',               size='medium',      side=1, level=25, upgrades=upgrades.airfield2,       crates={},flavorText=flavor.larz}),
    bornholm        = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Bornholm',           size='medium',      side=1, level=25, upgrades=upgrades.airfield3,       crates={},flavorText=flavor.bornholm}),
    sturup          = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Sturup',             size='medium',      side=1, level=25, upgrades=upgrades.airfield2,       crates={},flavorText=flavor.sturup,income=0.1}),
    kastrup         = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Kastrup City',       size='extrabig',    side=1, level=25, upgrades=upgrades.airfieldKastrup, crates={},flavorText=flavor.kastrup,income=2}),
    ostersjon       = ZoneCommander:new({facility='none', zone='Östersjön',         	      				side=1, level=25, upgrades=upgrades.ship, 			 crates={},flavorText=flavor.ostersjon,income=2}),
    redarmycamp     = ZoneCommander:new({facility='none', zone='Red Army Camp',   	size='redarmycamp', side=1, level=20, upgrades=upgrades.farp,       	 crates={}, flavorText=flavor.redarmycamp,NeutralAtStart=true,Popup=true}),
    insurgencycamp  = ZoneCommander:new({facility='none', zone='Insurgency Camp',   	size='redarmycamp', side=1, level=20, upgrades=upgrades.farp,       	 crates={}, flavorText=flavor.insurgencycamp,NeutralAtStart=true,Popup=true}),


    samalpha        = ZoneCommander:new({facility='none', zone='SAM-Alpha',          side=1, size='SAMEasy', level=20, upgrades=upgrades.SamAlpha,        crates={}, flavorText=flavor.samalpha}),
    sambravo        = ZoneCommander:new({facility='none', zone='SAM-Bravo',          side=1, size='SAMEasy', level=20, upgrades=upgrades.SamBravo,        crates={}, flavorText=flavor.SamBravo}),
    samcharlie      = ZoneCommander:new({facility='none', zone='SAM-Charlie',        side=1, size='SAMShoradEasy', level=20, upgrades=upgrades.samCharlie,      crates={}, flavorText=flavor.samcharlie}),
	samdelta        = ZoneCommander:new({facility='none', zone='SAM-Delta',          side=1, size='SAMShorad', level=20, upgrades=upgrades.samDelta,        crates={}, flavorText=flavor.samdelta}),
	samecho         = ZoneCommander:new({facility='none', zone='SAM-Echo',           side=1, size='SAMShorad', level=20, upgrades=upgrades.samEcho,         crates={}, flavorText=flavor.samecho}),
	samfoxtrot      = ZoneCommander:new({facility='none', zone='SAM-Foxtrot',        side=1, size='SAMShorad', level=20, upgrades=upgrades.samFoxtrot,      crates={}, flavorText=flavor.samfoxtrot}),
	samgolf         = ZoneCommander:new({facility='none', zone='SAM-Golf',           side=1, size='SAMShorad', level=20, upgrades=upgrades.samGolf,         crates={}, flavorText=flavor.samgolf}),
	samhotel        = ZoneCommander:new({facility='none', zone='SAM-Hotel',          side=1, size='SAMShorad', level=20, upgrades=upgrades.samHotel,        crates={}, flavorText=flavor.samhotel}),
    samindia        = ZoneCommander:new({facility='none', zone='SAM-India',          side=1, size='SAMShorad', level=20, upgrades=upgrades.samIndia,        crates={}, flavorText=flavor.samindia}),
	samjuliett      = ZoneCommander:new({facility='none', zone='SAM-Juliett',        side=1, size='SAMShorad', level=20, upgrades=upgrades.samJuliett,      crates={}, flavorText=flavor.samjuliett}),
	samkilo         = ZoneCommander:new({facility='none', zone='SAM-Kilo',           side=1, size='SAMShorad', level=20, upgrades=upgrades.samKilo,         crates={}, flavorText=flavor.samkilo,}),
	samlima         = ZoneCommander:new({facility='none', zone='SAM-Lima',           side=1, size='SAMShorad', level=20, upgrades=upgrades.samLima,         crates={}, flavorText=flavor.samlima,}),
	sammike         = ZoneCommander:new({facility='none', zone='SAM-Mike',           side=1, size='SAMShorad', level=20, upgrades=upgrades.samMike,         crates={}, flavorText=flavor.sammike,NeutralAtStart=true, Popup=true}),
    
    hidden1         = ZoneCommander:new({facility='none', zone='Hidden1',            side=1, level=20, upgrades=upgrades.EWRMantisNet,    crates={}, flavorText=flavor.hidden1}),
    hidden2         = ZoneCommander:new({facility='none', zone='Hidden2',            side=1, level=20, upgrades=upgrades.hidden2,         crates={}, flavorText=flavor.hidden2}),
    hiddenground1   = ZoneCommander:new({facility='none', zone='HiddenGround1',      side=1, level=20, upgrades=upgrades.hiddenground1,  crates={}, flavorText=flavor.hiddenground1}),
    hiddenground2   = ZoneCommander:new({facility='none', zone='HiddenGround2',      side=0, level=20, upgrades=upgrades.hiddenground2,  crates={}, flavorText=flavor.hiddenground2, NeutralAtStart=true}),
    hiddenground3   = ZoneCommander:new({facility='none', zone='HiddenGround3',      side=0, level=20,size='hiddenshorad2', upgrades=upgrades.hiddenground3,  crates={}, flavorText=flavor.hiddenground3, NeutralAtStart=true}),
    hiddenground4   = ZoneCommander:new({facility='none', zone='HiddenGround4',      side=0, level=20, upgrades=upgrades.hiddenground4,  crates={}, flavorText=flavor.hiddenground4, NeutralAtStart=true}),
    hiddenground5   = ZoneCommander:new({facility='none', zone='HiddenGround5',      side=0, level=35,size='hiddenshorad', upgrades=upgrades.hiddenground5,  crates={}, flavorText=flavor.hiddenground5, NeutralAtStart=true}),
    hiddenground6   = ZoneCommander:new({facility='none', zone='HiddenGround6',      side=0, level=35, upgrades=upgrades.hiddenground6,  crates={}, flavorText=flavor.hiddenground6, NeutralAtStart=true}),
    hiddenground7   = ZoneCommander:new({facility='none', zone='HiddenGround7',      side=0, level=35, upgrades=upgrades.hiddenground7,  crates={}, flavorText=flavor.hiddenground7, NeutralAtStart=true}),
    hiddenground8   = ZoneCommander:new({facility='none', zone='HiddenGround8',      side=0, level=35, upgrades=upgrades.hiddenground8,  crates={}, flavorText=flavor.hiddenground8, NeutralAtStart=true}),
    hiddenground9   = ZoneCommander:new({facility='none', zone='HiddenGround9',      side=0, level=35, upgrades=upgrades.hiddenground9,  crates={}, flavorText=flavor.hiddenground9, NeutralAtStart=true}),
    hiddenground10   = ZoneCommander:new({facility='none', zone='HiddenGround10',      side=0, level=35,size='hiddenshorad2', upgrades=upgrades.hiddenground10,  crates={}, flavorText=flavor.hiddenground10, NeutralAtStart=true}),
    hiddenground11   = ZoneCommander:new({facility='none', zone='HiddenGround11',      side=0, level=35, upgrades=upgrades.hiddenground11,  crates={}, flavorText=flavor.hiddenground11, NeutralAtStart=true}),
    hiddenground12   = ZoneCommander:new({facility='none', zone='HiddenGround12',      side=0, level=35, upgrades=upgrades.hiddenground12,  crates={}, flavorText=flavor.hiddenground12, NeutralAtStart=true}),
    hiddenground13   = ZoneCommander:new({facility='none', zone='HiddenGround13',      side=0, level=35, upgrades=upgrades.hiddenground13,  crates={}, flavorText=flavor.hiddenground13, NeutralAtStart=true}),
    hiddenground14   = ZoneCommander:new({facility='none', zone='HiddenGround14',      side=0, level=35, upgrades=upgrades.hiddenground14,  crates={}, flavorText=flavor.hiddenground14, NeutralAtStart=true}),
    hiddenground15   = ZoneCommander:new({facility='none', zone='HiddenGround15',      side=0, level=35, upgrades=upgrades.hiddenground15,  crates={}, flavorText=flavor.hiddenground15, NeutralAtStart=true}),
    hiddensweden    = ZoneCommander:new({facility='none', zone='HiddenSweden',       side=0, size='SAMSweden', level=35, upgrades=upgrades.hiddensweden,   crates={}, flavorText=flavor.hiddensweden, NeutralAtStart=true}),

    sheizefactory   = ZoneCommander:new({facility='none', zone='Scheiße Factory',     side=1, level=20, upgrades=upgrades.Scheize,        crates={}, flavorText=flavor.sheizefactory, income=0.4}),
    chemicalfactory = ZoneCommander:new({facility='none', zone='Chemical Factory',    side=1,size='SAMShorad', level=20, upgrades=upgrades.Chemical,       crates={}, flavorText=flavor.chemicalfactory, income=0.3}),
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
	InsurgentConvoy = {
    
    "InsurgentConvoy 1",
    "InsurgentConvoy 2",
	}
	AntiShipPlaneTemplate = {
	--"Viggen_Blue",
	"Hornet_Anti_Ship"
	}

function CasAltitude() return math.random(15,25)*1000 end
function CapAltitude() return math.random(22,32)*1000 end
function SeadAltitude() return math.random(25,33)*1000 end
function RunwayStrikeAltitude() return math.random(23,28)*1000 end


zones.bitburg:addGroups({
	--GroupCommander:new({name='Bitburg-supply-Hahn', mission='supply', template='HeloSupplyTemplate', targetzone='Hahn'}),
	DirectorCapability:new({name='Bitburg-supply-Hahn', mission='supply', template='PlaneSupplyTemplate', targetzone='Hahn'}),
    DirectorCapability:new({name='Bitburg-supply-Hahn-Warehouse', mission='supply', template='PlaneSupplyTemplate',MissionType ='Warehouse', targetzone='Hahn'}),
	DirectorCapability:new({name='Bitburg-supply-Frankfurt', mission='supply', template='PlaneSupplyTemplate', targetzone='Frankfurt'}),
	DirectorCapability:new({name='Bitburg-supply-Ramstein', mission='supply', template='PlaneSupplyTemplate', targetzone='Ramstein'}),
	DirectorCapability:new({name='Bitburg-supply-Ramstein-Warehouse', mission='supply', template='PlaneSupplyTemplate',MissionType ='Warehouse', targetzone='Ramstein'}),
	DirectorCapability:new({name='Bitburg-attack-Hahn-Cas', mission='attack', template='CasHeloTemplate',MissionType='CAS', targetzone='Hahn'}),
	DirectorCapability:new({name='Bitburg-attack-Mendig-East-Cap', mission='attack', template='CapPlaneTemplate',MissionType='CAP', targetzone='Mendig East FARP', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Bitburg-supply-Spangdahlem', mission='supply', template='HeloSupplyTemplate', targetzone='Spangdahlem'}),
})

zones.hahn:addGroups({
    DirectorCapability:new({name='Hahn-supply-Frankfurt-Warehouse', mission='supply', template='PlaneSupplyTemplate',MissionType ='Warehouse', targetzone='Frankfurt'}),
	DirectorCapability:new({name='Hahn-supply-Mendig', mission='supply', template='HeloSupplyTemplate', targetzone='Mendig'}),
	DirectorCapability:new({name='Hahn-supply-Baumholder FARP', mission='supply', template='HeloSupplyTemplate', targetzone='Baumholder FARP'}),
	DirectorCapability:new({name='Hahn-supply-Airracing Frankfurt', mission='supply', template='HeloSupplyTemplate', targetzone='Airracing Frankfurt'}),
	DirectorCapability:new({name='Hahn-patrol-Airracing-Frankfurt-Cap', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='Airracing Frankfurt', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Hahn-attack-Baumholder FARP-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Baumholder FARP', Altitude = CasAltitude(), Bluecondition = function() return not zones.samalpha.active end}),
	DirectorCapability:new({name='Hahn-attack-Ramstein-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Ramstein', Altitude = CasAltitude(), Bluecondition = function() return not zones.samalpha.active end}),
	DirectorCapability:new({name='Hahn-attack-Mendig North-Cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Mendig North FARP'}),
	DirectorCapability:new({name='Hahn-attack-Spangdahlem-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Spangdahlem',Altitude = CasAltitude()}),
	DirectorCapability:new({name='Hahn-attack-Baumholder FARP-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Baumholder FARP'}),
	DirectorCapability:new({name='Hahn-attack-Mendig-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Mendig'}),
})

zones.mendig:addGroups({
	DirectorCapability:new({name='Mendig-supply-Mendig North FARP-Convoy', mission='supply',template='SupplyConvoy', targetzone='Mendig North FARP', type='surface'}),
	DirectorCapability:new({name='Mendig-supply-Mendig East FARP-Convoy', mission='supply',template='SupplyConvoy', targetzone='Mendig East FARP', type='surface'}),
	DirectorCapability:new({name='Mendig-attack-Hahn-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Hahn', type='surface', SetActiveMission = true}),
	DirectorCapability:new({name='Mendig-supply-Spangdahlem', mission='supply',template='HeloSupplyTemplate', targetzone='Spangdahlem'}),
	DirectorCapability:new({name='Mendig-attack-Hahn-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Hahn'}),
})

zones.mendigeast:addGroups({
	DirectorCapability:new({name='Mendig East FARP-supply-Mendig-Convoy', mission='supply',template='SupplyConvoy', targetzone='Mendig', type='surface'}),
	DirectorCapability:new({name='Mendig East FARP-supply-Mendig North FARP-Convoy', mission='supply',template='SupplyConvoy', targetzone='Mendig North FARP', type='surface'}),
	DirectorCapability:new({name='Mendig East FARP-attack-Mendig', mission='attack',template='AttackConvoy', targetzone='Mendig', type='surface'}),
	DirectorCapability:new({name='Mendig East FARP-attack-Mendig North FARP', mission='attack',template='AttackConvoy', targetzone='Mendig North FARP', type='surface'}),
	DirectorCapability:new({name='Mendig East FARP-attack-Hahn', mission='attack',template='CasHeloTemplate', MissionType='CAS', targetzone='Hahn'})
})

zones.baumholderfarp:addGroups({
	DirectorCapability:new({name='Baumholder-supply-Ramstein', mission='supply', template='HeloSupplyTemplate', targetzone='Ramstein'}),
	--GroupCommander:new({name='Baumholder-supply-SAM-Alpha', mission='supply', template='SupplyConvoy', targetzone='SAM-Alpha', type='surface'}),
	DirectorCapability:new({name='Baumholder FARP-attack-Hahn-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Hahn'}),
})

zones.ramstein:addGroups({
    DirectorCapability:new({name='Ramstein-patrol-Hahn-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Hahn', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Ramstein-patrol-Frankfurt-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Frankfurt', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Ramstein-patrol-Ramstein-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Ramstein', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Ramstein-patrol-Baumholder-FARP-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Baumholder FARP', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Ramstein-patrol-Gelnhausen-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Gelnhausen', Altitude = CapAltitude()}),
	
    DirectorCapability:new({name='Ramstein-attack-Hahn-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Hahn', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Ramstein-attack-Hahn-2-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Hahn', Altitude = CapAltitude()}),

	
    DirectorCapability:new({name='Ramstein-CAS-attack-Frankfurt',template='CasPlaneTemplate',MissionType='CAS', mission='attack', targetzone='Frankfurt', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Ramstein-CAS-attack-Hahn',template='CasPlaneTemplate',MissionType='CAS', mission='attack', targetzone='Hahn', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Ramstein-CAS-attack-Walldurn FARP',template='CasPlaneTemplate',MissionType='CAS', mission='attack', targetzone='Walldurn FARP', Altitude = CasAltitude(), Bluecondition = function() return zones.baddurkheim.side ~= 1 end}),
	DirectorCapability:new({name='Ramstein-CAS-attack-Giebelstadt',template='CasPlaneTemplate',MissionType='CAS', mission='attack', targetzone='Giebelstadt', Altitude = CasAltitude(), Bluecondition = function() return zones.walldurnfarp.side ~= 1 end}),
	DirectorCapability:new({name='Ramstein-CAS-attack-Bad Durkheim',template='CasHeloTemplate',MissionType='CAS', mission='attack', targetzone='Bad Durkheim'}),
	
    DirectorCapability:new({name='Ramstein-supply-Baumholder-Convoy', mission='supply', template='SupplyConvoy', targetzone='Baumholder FARP', type='surface'}),
	DirectorCapability:new({name='Ramstein-supply-Bad Durkheim', mission='supply', template='HeloSupplyTemplate', targetzone='Bad Durkheim'})
})

zones.baddurkheim:addGroups({
	DirectorCapability:new({name='Bad-Durkheim-supply-ramstein', mission='supply', template='HeloSupplyTemplate', targetzone='Ramstein', ForceFromGround=true}),
	DirectorCapability:new({name='Bad-Durkheim-supply-Walldorf', mission='supply', template='HeloSupplyTemplate', targetzone='Walldorf FARP', ForceFromGround=true}),
	DirectorCapability:new({name='Bad Durkheim-attack-Ramstein-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Ramstein',ForceFromGround=true}),
	DirectorCapability:new({name='Bad Durkheim-attack-Walldorf FARP-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Walldorf FARP',ForceFromGround=true}),
})

zones.walldorffarp:addGroups({
	DirectorCapability:new({name='Walldorf FARP-supply-Bad Durkheim-Convoy', mission='supply', template='SupplyConvoy', targetzone='Bad Durkheim', type='surface'}),
	DirectorCapability:new({name='Walldorf FARP-supply-Walldurn', mission='supply', template='HeloSupplyTemplate', targetzone='Walldurn FARP'}),
	DirectorCapability:new({name='Walldorf FARP-attack-Bad Durkheim-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Bad Durkheim'}),
})

zones.walldurnfarp:addGroups({
	DirectorCapability:new({name='Walldurn FARP-supply-Walldorf', mission='supply', template='HeloSupplyTemplate', targetzone='Walldorf FARP'}),
	DirectorCapability:new({name='Walldurn FARP-supply-Giebelstadt', mission='supply', template='HeloSupplyTemplate', targetzone='Giebelstadt'}),
	DirectorCapability:new({name='Walldurn FARP-attack-Giebelstadt-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Giebelstadt'}),
})

zones.giebelstadt:addGroups({
	DirectorCapability:new({name='Giebelstadt-attack-Frankfurt-Cas', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Frankfurt',Altitude = CasAltitude()}),
	DirectorCapability:new({name='Giebelstadt-attack-Frankfurt-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Frankfurt',Altitude = CapAltitude()}),
	DirectorCapability:new({name='Giebelstadt-patrol-Frankfurt-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Frankfurt',Altitude = CapAltitude()}),
	DirectorCapability:new({name='Giebelstadt-attack-Gelnhausen-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Gelnhausen',Altitude = CapAltitude()}),
	DirectorCapability:new({name='Giebelstadt-patrol-Gelnhausen-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Gelnhausen',Altitude = CapAltitude()}),

	DirectorCapability:new({name='Giebelstadt-patrol-Bad Durkheim-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Bad Durkheim',Altitude = CapAltitude()}),
	DirectorCapability:new({name='Giebelstadt-patrol-Ramstein-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Ramstein',Altitude = CapAltitude()}),
	DirectorCapability:new({name='Giebelstadt-attack-Ramstein-Cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Ramstein',Altitude = CapAltitude()}),
	DirectorCapability:new({name='Giebelstadt-attack-Hahn-Cas', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Hahn',Altitude = CasAltitude()}),
	DirectorCapability:new({name='Giebelstadt-attack-Hahn-rwy', mission='attack',template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Hahn',Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='Giebelstadt-attack-Walldorf FARP', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Walldorf FARP'}),
	DirectorCapability:new({name='Giebelstadt-supply-Walldurn FARP', mission='supply', template='HeloSupplyTemplate', targetzone='Walldurn FARP'}),
	DirectorCapability:new({name='Giebelstadt-attack-Walldurn FARP-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Walldurn FARP'}),
})

zones.airrcing:addGroups({
	DirectorCapability:new({name='Airracing Frankfurt-attack-Mendig-Cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Mendig'}),
	DirectorCapability:new({name='Airracing Frankfurt-attack-Frankfurt-Cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Frankfurt'}),
	DirectorCapability:new({name='Airracing Frankfurt-supply-Frankfurt', mission='supply', template='HeloSupplyTemplate', targetzone='Frankfurt'})
})

zones.frankfurt:addGroups({
	DirectorCapability:new({name='Frankfurt-attack-Fulda-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Fulda', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Frankfurt-attack-Fulda-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Fulda', Altitude = CasAltitude()}),

	DirectorCapability:new({name='Frankfurt-patrol-Fulda-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Fulda', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Frankfurt-patrol-Hahn-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Hahn', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Frankfurt-patrol-Frankfurt-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Frankfurt', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Frankfurt-patrol-Mendig-East-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Mendig East FARP', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Frankfurt-patrol-Ramstein-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Ramstein', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Frankfurt-patrol-Bindersleben-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Gelnhausen', Altitude = CapAltitude()}),
	
    DirectorCapability:new({name='Frankfurt-Attack-Hahn-CAS', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Hahn', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Frankfurt-Attack-Hahn-Mendig-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Mendig', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Frankfurt-Attack-Hahn-Mendig East-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Mendig East FARP', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Frankfurt-Attack-Hahn-rwy', mission='attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone='Hahn', Altitude = RunwayStrikeAltitude()}),

    DirectorCapability:new({name='Frankfurt-supply-Hahn', mission='supply', template='HeloSupplyTemplate', targetzone='Hahn'}),
	DirectorCapability:new({name='Frankfurt-supply-Airracing-frankfurt-Convoy', mission='supply', template='SupplyConvoy', targetzone='Airracing Frankfurt', type='surface'}),
    DirectorCapability:new({name='Frankfurt-supply-Gelnhausen', mission='supply', template='HeloSupplyTemplate', targetzone='Gelnhausen'}),
	DirectorCapability:new({name='Frankfurt-supply-Bindersleben', mission='supply', template='PlaneSupplyTemplate', targetzone='Bindersleben'}),
	DirectorCapability:new({name='Frankfurt-supply-Schkeuditz', mission='supply', template='PlaneSupplyTemplate', targetzone='Schkeuditz'}),
	DirectorCapability:new({name='Frankfurt-attack-Gelnhausen-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Gelnhausen'}),
})

zones.fritzlar:addGroups({
	DirectorCapability:new({name='Fritzlar-supply-Frankfurt', mission='supply', template='HeloSupplyTemplate', targetzone='Frankfurt'})
})

zones.gelnhausen:addGroups({
	DirectorCapability:new({name='Gelnhausen-supply-Frankfurt', mission='supply', template='SupplyConvoy', targetzone='Frankfurt', type='surface'}),
	DirectorCapability:new({name='Gelnhausen-attack-Frankfurt', mission='attack', template='AttackConvoy', targetzone='Frankfurt', type='surface'}),
	DirectorCapability:new({name='Gelnhausen-supply-Laubach FARP', mission='supply', template='HeloSupplyTemplate', targetzone='Laubach FARP'}),
	DirectorCapability:new({name='Gelnhausen-supply-SAM-Bravo', mission='supply', template='SupplyConvoy', targetzone='SAM-Bravo', type='surface', condition = function(self) if self.side == 1 then return not CustomFlags["SamBravoWarehouse"] end end}),
	DirectorCapability:new({name='Gelnhausen-attack-Frankfurt-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Frankfurt'}),
})

zones.laubachfarp:addGroups({
    DirectorCapability:new({name='Laubach FARP-attack-frankfurt-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Frankfurt', type='surface', SetActiveMission = true}),
	DirectorCapability:new({name='Laubach FARP-supply-Gelnhausen', mission='supply', template='HeloSupplyTemplate', targetzone='Gelnhausen'}),
	DirectorCapability:new({name='Laubach FARP-supply-Fulda', mission='supply', template='HeloSupplyTemplate', targetzone='Fulda'})
})

zones.fulda:addGroups({
	DirectorCapability:new({name='Fulda-supply-Laubach FARP', mission='supply', template='HeloSupplyTemplate', targetzone='Laubach FARP'}),
	DirectorCapability:new({name='Fulda-supply-Salzungen FARP', mission='supply', template='HeloSupplyTemplate', targetzone='Salzungen FARP'}),
	DirectorCapability:new({name='Fulda-attack-Gelnhausen', mission='attack', template='CasHeloTemplate',MissionType='CAS', targetzone='Gelnhausen'}),
	DirectorCapability:new({name='Fulda-attack-Salzungen FARP', mission='attack', template='CasHeloTemplate',MissionType='CAS', targetzone='Salzungen FARP'}),
	DirectorCapability:new({name='Fulda-attack-Gelnhausen-Convoy', mission='attack', template='AttackConvoy', targetzone='Gelnhausen', type='surface'})
})

zones.salzungenfarp:addGroups({
	DirectorCapability:new({name='Salzungen FARP-supply-Fulda', mission='supply', template='HeloSupplyTemplate', targetzone='Fulda'}),
	DirectorCapability:new({name='Salzungen FARP-supply-Bindersleben', mission='supply', template='HeloSupplyTemplate', targetzone='Bindersleben'}),
	DirectorCapability:new({name='Salzungen FARP-supply-SAM-Charlie', mission='supply', template='SupplyConvoy', targetzone='SAM-Charlie', type='surface', condition = function(self) if self.side == 1 then return not CustomFlags["SamCharlieWarehouse"] end end}),
	DirectorCapability:new({name='Salzungen FARP-Attack-Fulda', mission='attack', template='AttackConvoy', targetzone='Fulda', type='surface'}),
	DirectorCapability:new({name='Salzungen FARP-attack-Laubach FARP', mission='attack', template='AttackConvoy', targetzone='Laubach FARP', type='surface'}),
	DirectorCapability:new({name='Salzungen FARP-attack-Fulda-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Fulda'}),
})

zones.bindersleben:addGroups({
	DirectorCapability:new({name='Bindersleben-patrol-Salzungen FARP-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Salzungen FARP', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Bindersleben-patrol-Bindersleben-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Bindersleben', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Bindersleben-patrol-Gelnhausen-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Gelnhausen', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Bindersleben-attack-frankfurt-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Frankfurt', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Bindersleben-patrol-frankfurt-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Frankfurt', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Bindersleben-attack-Gelnhausen-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Gelnhausen', Altitude = CapAltitude()}),

	DirectorCapability:new({name='Bindersleben-patrol-Fulda-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Fulda', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Bindersleben-patrol-schkeuditz-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Naumburg FARP', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Bindersleben-attack-Schkeuditz-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Schkeuditz', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Bindersleben-attack-Frankfurt-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Frankfurt', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Bindersleben-attack-Frankfurt-rwy', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Frankfurt', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='Bindersleben-patrol-Fritzlar-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Fritzlar', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Bindersleben-attack-Fulda-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Fulda'}),
	DirectorCapability:new({name='Bindersleben-attack-Fulda-CasPlane', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Fulda', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Bindersleben-attack-Fulda-rwy', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Fulda', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='Bindersleben-supply-Salzungen FARP', mission='supply', template='HeloSupplyTemplate', targetzone='Salzungen FARP'}),
	DirectorCapability:new({name='Bindersleben-supply-Naumburg FARP', mission='supply', template='HeloSupplyTemplate', targetzone='Naumburg FARP'})
})

zones.naumburgfarp:addGroups({
	DirectorCapability:new({name='Naumburg FARP-supply-Bindersleben', mission='supply', template='HeloSupplyTemplate', targetzone='Bindersleben'}),
	DirectorCapability:new({name='Naumburg FARP-supply-Schkeuditz', mission='supply', template='HeloSupplyTemplate', targetzone='Schkeuditz'}),
	DirectorCapability:new({name='Naumburg FARP-attack-Bindersleben', mission='attack', template='AttackConvoy', targetzone='Bindersleben',type='surface'}),
	DirectorCapability:new({name='Naumburg FARP-attack-Schkeuditz-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Schkeuditz'}),
})

zones.schkeuditz:addGroups({
	DirectorCapability:new({name='Schkeuditz-patrol-Naumburg FARP-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Naumburg FARP', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Schkeuditz-attack-Naumburg FARP-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Naumburg FARP', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Schkeuditz-patrol-Schkeuditz-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Schkeuditz', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Schkeuditz-patrol-Bindersleben-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Bindersleben', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Schkeuditz-attack-Bindersleben-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Bindersleben', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Schkeuditz-attack-Bindersleben-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Bindersleben', Altitude = CasAltitude()}),
	
    
    DirectorCapability:new({name='Schkeuditz-attack-Salzungen-FARP-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Salzungen FARP', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Schkeuditz-attack-Fulda-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Salzungen FARP', Altitude = CasAltitude()}),

	DirectorCapability:new({name='Schkeuditz-attack-Naumburg FARP-Cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Naumburg FARP'}),
	
    DirectorCapability:new({name='Schkeuditz-attack-Naumburg FARP', mission='attack', template='AttackConvoy', targetzone='Naumburg FARP', type='surface'}),

    
    DirectorCapability:new({name='Schkeuditz-supply-Zerbst', mission='supply', template='HeloSupplyTemplate', targetzone='Zerbst'}),
	DirectorCapability:new({name='Schkeuditz-supply-Tegel', mission='supply', template='PlaneSupplyTemplate', targetzone='Tegel'}),
	DirectorCapability:new({name='Schkeuditz-supply-Braunschweig', mission='supply', template='PlaneSupplyTemplate', targetzone='Braunschweig'}),
	DirectorCapability:new({name='Schkeuditz-supply-Hannover', mission='supply', template='PlaneSupplyTemplate', targetzone='Hannover'}),
	DirectorCapability:new({name='Schkeuditz-supply-SAM-Delta', mission='supply', template='SupplyConvoy', targetzone='SAM-Delta', type='surface', condition = function(self) if self.side == 1 then return not CustomFlags["SamDeltaWarehouse"] end end}),
})

zones.zerbst:addGroups({
	DirectorCapability:new({name='Zerbst-patrol-Schkeuditz-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Schkeuditz', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Zerbst-attack-Schkeuditz-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Schkeuditz', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Zerbst-attack-Frankfurt-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Frankfurt', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Zerbst-patrol-Mahlwinkel-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Mahlwinkel', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Zerbst-attack-Mahlwinkel-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Mahlwinkel', Altitude = CapAltitude()}),

	DirectorCapability:new({name='Zerbst-attack-Schkeuditz-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Schkeuditz', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Zerbst-attack-Mahlwinkel-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Mahlwinkel'}),

	DirectorCapability:new({name='Zerbst-attack-Schkeuditz-rwy', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Schkeuditz', Altitude = RunwayStrikeAltitude()}),

	DirectorCapability:new({name='Zerbst-attack-Bindersleben-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Bindersleben', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Zerbst-attack-Bindersleben-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Bindersleben', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Zerbst-attack-Bindersleben-rwy', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Bindersleben', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='Zerbst-patrol-Bindersleben-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Bindersleben', Altitude = CapAltitude()}),

	DirectorCapability:new({name='Zerbst-attack-Naumburg FARP-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Naumburg FARP', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Zerbst-attack-Naumburg FARP-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Naumburg FARP', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Zerbst-patrol-Naumburg FARP-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Naumburg FARP', Altitude = CapAltitude()}),

	DirectorCapability:new({name='Zerbst-supply-Schkeuditz', mission='supply', template='HeloSupplyTemplate', targetzone='Schkeuditz'}),
	DirectorCapability:new({name='Zerbst-supply-Mahlwinkel', mission='supply', template='HeloSupplyTemplate', targetzone='Mahlwinkel'})
})

zones.mahlwinkel:addGroups({
	DirectorCapability:new({name='Mahlwinkel-attack-Naumburg FARP-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Naumburg FARP', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mahlwinkel-attack-Zerbst-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Zerbst', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Mahlwinkel-attack-Zerbst-RunwayStrike', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Schkeuditz', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='Mahlwinkel-attack-Zerbst-Convoy', mission='attack',template='AttackConvoy', targetzone='Zerbst', type='surface'}),
	DirectorCapability:new({name='Mahlwinkel-supply-Zerbst', mission='supply', template='HeloSupplyTemplate', targetzone='Zerbst'}),
	DirectorCapability:new({name='Mahlwinkel-supply-Briest', mission='supply', template='HeloSupplyTemplate', targetzone='Briest'}),
	DirectorCapability:new({name='Mahlwinkel-supply-Braunschweig', mission='supply', template='HeloSupplyTemplate', targetzone='Braunschweig'}),
	DirectorCapability:new({name='Mahlwinkel-attack-Zerbst', mission='attack', template='CasPlaneTemplate',MissionType='CAS', targetzone='Zerbst', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Mahlwinkel-supply-SAM-Echo', mission='supply', template='SupplyConvoy', targetzone='SAM-Echo', type='surface', condition = function(self) if self.side == 1 then return not CustomFlags["MahlwinkelWarehouse"] end end}),
	DirectorCapability:new({name='Mahlwinkel-patrol-Bindersleben-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Bindersleben', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mahlwinkel-patrol-Schkeuditz', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='Schkeuditz', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mahlwinkel-patrol-Zerbst', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Zerbst', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Mahlwinkel-attack-Briest-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Briest'}),
	DirectorCapability:new({name='Mahlwinkel-attack-Zerbst-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Zerbst'}),
	DirectorCapability:new({name='Mahlwinkel-attack-Zerbst-Arty',mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250,targetzone='Zerbst',type='surface',SetActiveMission=true,artilleryRangeNm=8}),

})

zones.braunschweig:addGroups({
	DirectorCapability:new({name='Braunschweig-supply-Mahlwinkel', mission='supply', template='HeloSupplyTemplate', targetzone='Mahlwinkel'}),
	DirectorCapability:new({name='Braunschweig-supply-Hannover', mission='supply', template='HeloSupplyTemplate', targetzone='Hannover'}),
	DirectorCapability:new({name='Braunschweig-attack-Hannover-Cas', mission='attack', template='CasHeloTemplate',MissionType='CAS', targetzone='Hannover'}),
	DirectorCapability:new({name='Braunschweig-attack-Mahlwinkel-Cas', mission='attack', template='CasHeloTemplate',MissionType='CAS', targetzone='Mahlwinkel'}),
})

zones.hannover:addGroups({
	DirectorCapability:new({name='Hannover-patrol-Braunschweig-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Braunschweig', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Hannover-supply-Braunschweig', mission='supply', template='HeloSupplyTemplate', targetzone='Braunschweig'}),
	DirectorCapability:new({name='Hannover-supply-Fassberg', mission='supply', template='HeloSupplyTemplate', targetzone='Fassberg'}),
	DirectorCapability:new({name='Hannover-attack-Mahlwinkel-Cas', mission='attack', template='CasPlaneTemplate',MissionType='CAS', targetzone='Mahlwinkel', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Hannover-attack-Zerbst-Cas', mission='attack', template='CasPlaneTemplate',MissionType='CAS', targetzone='Zerbst', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Hannover-supply-SAM-Golf', mission='supply', template='SupplyConvoy', targetzone='SAM-Golf', type='surface', Redcondition=function() return CustomFlags["HannoverSupply"] ~= true end}),
	DirectorCapability:new({name='Hannover-supply-SAM-Foxtrot', mission='supply', template='SupplyConvoy', targetzone='SAM-Foxtrot', type='surface', Redcondition=function() return CustomFlags["HannoverSupply"] ~= true end}),
	DirectorCapability:new({name='Hannover-attack-Braunschweig-Arty', mission='attack', template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Braunschweig', type='surface', SetActiveMission = true}),
})

zones.fassberg:addGroups({
	DirectorCapability:new({name='Fassberg-patrol-Fassberg-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Braunschweig', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Fassberg-patrol-Mahlwinkel-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Mahlwinkel', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Fassberg-attack-Mahlwinkel-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Mahlwinkel', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Fassberg-attack-Mahlwinkel-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Mahlwinkel', Altitude = CasAltitude()}),

	DirectorCapability:new({name='Fassberg-patrol-Neuruppin-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Neuruppin', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Fassberg-attack-Neuruppin-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Neuruppin', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Fassberg-attack-Neuruppin-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Neuruppin', Altitude = CasAltitude()}),

	DirectorCapability:new({name='Fassberg-supply-Hannover', mission='supply', template='HeloSupplyTemplate', targetzone='Hannover'}),
	DirectorCapability:new({name='Fassberg-supply-Scheessel', mission='supply', template='HeloSupplyTemplate', targetzone='Scheessel'}),
	DirectorCapability:new({name='Fassberg-supply-Bremen', mission='supply', template='PlaneSupplyTemplate', targetzone='Bremen'}),
	DirectorCapability:new({name='Fassberg-attack-Scheessel-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Scheessel'}),
})

zones.scheessel:addGroups({
	DirectorCapability:new({name='Scheessel-supply-Fassberg', mission='supply', template='HeloSupplyTemplate', targetzone='Fassberg'}),
	DirectorCapability:new({name='Scheessel-supply-Bremen', mission='supply', template='HeloSupplyTemplate', targetzone='Bremen'}),
	DirectorCapability:new({name='Scheessel-supply-Hamburg', mission='supply', template='HeloSupplyTemplate', targetzone='Hamburg'}),
    DirectorCapability:new({name='Scheessel-attack-Bremen', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Bremen'}),
	DirectorCapability:new({name='Scheessel-attack-Fassberg-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Fassberg'}),
})

zones.bremen:addGroups({
	DirectorCapability:new({name='Bremen-supply-Scheessel', mission='supply', template='HeloSupplyTemplate', targetzone='Scheessel'}),
	DirectorCapability:new({name='Bremen-attack-Scheessel', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Scheessel'}),
	DirectorCapability:new({name='Bremen-supply-SAM-Hotel', mission='supply',template='SupplyConvoy', targetzone='SAM-Hotel', type='surface'}),
	DirectorCapability:new({name='Bremen-attack-Scheessel-Arty', mission='attack', template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Scheessel', type='surface', SetActiveMission = true}),

})

zones.hamburg:addGroups({
	DirectorCapability:new({name='Hamburg-patrol-Hannover-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Hannover', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Hamburg-patrol-Fassberg-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Fassberg', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Hamburg-patrol-Parchim-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Parchim', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Hamburg-attack-Bremen', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Bremen', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Hamburg-attack-Fassberg', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Fassberg', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Hamburg-attack-Hannover', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Hannover', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Hamburg-attack-Parchim', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Parchim', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Hamburg-attack-Braunschweig', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Braunschweig', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Hamburg-supply-Scheessel', mission='supply', template='HeloSupplyTemplate', targetzone='Scheessel'}),
	DirectorCapability:new({name='Hamburg-supply-Lubeck', mission='supply', template='HeloSupplyTemplate', targetzone='Lubeck'}),
	DirectorCapability:new({name='Hamburg-supply-Bornholm', mission='supply', template='PlaneSupplyTemplate', targetzone='Bornholm'}),
	DirectorCapability:new({name='Hamburg-attack-Lubeck-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Lubeck'}),
})

zones.lubeck:addGroups({
	DirectorCapability:new({name='Lubeck-patrol-Templin-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Templin', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Lubeck-patrol-Fassberg-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Fassberg', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Lubeck-patrol-Scheessel-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Scheessel', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Lubeck-attack-Hannover-Cas', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Hannover', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Lubeck-supply-Hamburg', mission='supply', template='HeloSupplyTemplate', targetzone='Hamburg'}),
	DirectorCapability:new({name='Lubeck-supply-Laage', mission='supply', template='HeloSupplyTemplate', targetzone='Laage'}),
	DirectorCapability:new({name='Lubeck-attack-Hamburg-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Hamburg'}),
	DirectorCapability:new({name='Lubeck-attack-Wismar-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Wismar', type='surface', SetActiveMission = true}),

})

zones.briest:addGroups({
	DirectorCapability:new({name='Briest-supply-Mahlwinkel', mission='supply', template='HeloSupplyTemplate', targetzone='Mahlwinkel'}),
	DirectorCapability:new({name='Briest-supply-Altes Lager', mission='supply', template='HeloSupplyTemplate', targetzone='Altes Lager'}),
	DirectorCapability:new({name='Briest-attack-Mahlwinkel', mission='attack', template='CasHeloTemplate',MissionType='CAS', targetzone='Mahlwinkel'})
})

zones.alteslager:addGroups({
    DirectorCapability:new({name='Altes Lager-supply-Briest', mission='supply', template='HeloSupplyTemplate', targetzone='Briest'}),
    DirectorCapability:new({name='Altes Lager-supply-Wundsdorf FARP', mission='supply', template='HeloSupplyTemplate', targetzone='Wundsdorf FARP'}),
    DirectorCapability:new({name='Altes Lager-patrol-Schkeuditz-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Schkeuditz', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Altes Lager-attack-Schkeuditz-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Schkeuditz', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Altes Lager-attack-Schkeuditz-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Schkeuditz', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Altes-Lager-attack-Schkeuditz', mission='attack', template='CasHeloTemplate',MissionType='CAS', targetzone='Schkeuditz'}),
	DirectorCapability:new({name='Altes Lager-attack-Wundsdorf FARP-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Wundsdorf FARP'}),
})

zones.wundsdorffarp:addGroups({
DirectorCapability:new({name='Wundsdorf FARP-supply-Altes Lager', mission='supply', template='SupplyConvoy', targetzone='Altes Lager', type='surface'}),
    DirectorCapability:new({name='Wundsdorf FARP-attack-Tegel', mission='attack', template='AttackConvoy', targetzone='Tegel', type='surface'}),
    DirectorCapability:new({name='Wundsdorf FARP-attack-Tegel-Arty', mission='attack', template='ArtilleryConvoyShort',MissionType='ARTY',Reward=250, targetzone='Tegel', type='surface'}),
    DirectorCapability:new({name='Wundsdorf FARP-supply-Tegel', mission='supply', template='HeloSupplyTemplate', targetzone='Tegel'}),
	DirectorCapability:new({name='Wundsdorf FARP-attack-Altes Lager-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Altes Lager'}),
	DirectorCapability:new({name='Wundsdorf FARP-attack-Tegel-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Tegel'}), -- new
})

zones.tegel:addGroups({
    DirectorCapability:new({name='Tegel-supply-Neuruppin', mission='supply', template='HeloSupplyTemplate', targetzone='Neuruppin'}),
    DirectorCapability:new({name='Tegel-supply-Werneuchen', mission='supply', template='HeloSupplyTemplate', targetzone='Werneuchen'}),
    DirectorCapability:new({name='Tegel-supply-SAM-India', mission='supply', template='SupplyConvoy', targetzone='SAM-India', type='surface'}),
    DirectorCapability:new({name='Tegel-patrol-Mahlwinkel-Cap', mission='patrol', template='CapPlaneTemplate',MissionType='CAP', targetzone='Mahlwinkel', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Tegel-patrol-Zerbst-Cap', mission='patrol', template='CapPlaneTemplate',MissionType='CAP', targetzone='Zerbst', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Tegel-attack-Altes Lager-Cas', mission='attack', template='CasPlaneTemplate',MissionType='CAS', targetzone='Altes Lager', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Tegel-attack-Neuruppin-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Neuruppin'}),	-- new
    DirectorCapability:new({name='Tegel-attack-Wundsdorf FARP-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Wundsdorf FARP'}), -- new
})


zones.werneuchen:addGroups({
    DirectorCapability:new({name='Werneuchen-supply-Tegel', mission='supply', template='HeloSupplyTemplate', targetzone='Tegel'}),
    DirectorCapability:new({name='Werneuchen-attack-Tegel', mission='attack', template='AttackConvoy', targetzone='Tegel', type='surface'}),
	DirectorCapability:new({name='werneuchen-attack-Zerbst-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Zerbst', Altitude = CasAltitude()}),
	DirectorCapability:new({name='werneuchen-attack-Zerbst-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Zerbst', Altitude = CapAltitude()}),
	DirectorCapability:new({name='werneuchen-attack-Zerbst-helocas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Wundsdorf FARP'}),

})


zones.neuruppin:addGroups({
    DirectorCapability:new({name='Neuruppin-supply-Templin', mission='supply', template='HeloSupplyTemplate', targetzone='Templin'}),
    DirectorCapability:new({name='Neuruppin-supply-Larz', mission='supply', template='HeloSupplyTemplate', targetzone='Larz'}),
    DirectorCapability:new({name='Neuruppin-attack-Mahlwinkel-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Mahlwinkel', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Neuruppin-attack-Tegel-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Tegel', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Neuruppin-supply-SAM-Juliett', mission='supply', template='SupplyConvoy', targetzone='SAM-Juliett', type='surface', condition = function(self) if self.side == 1 then return not CustomFlags["SamJuliettWarehouse"] end end}),
	DirectorCapability:new({name='Neuruppin-attack-Larz-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Larz'}),
	DirectorCapability:new({name='Neuruppin-attack-Tegel-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Tegel'}),
	DirectorCapability:new({name='Neuruppin-attack-Templin-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Templin'}),
	DirectorCapability:new({name='Neuruppin-attack-Templin-cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Templin', Altitude = CapAltitude()}), -- new
	DirectorCapability:new({name='Neuruppin-patrol-Templin-cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Templin', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Neuruppin-patrol-Neuruppin-cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Neuruppin', Altitude = CapAltitude()}),
})

zones.templin:addGroups({
    DirectorCapability:new({name='Templin-supply-Neuruppin', mission='supply', template='HeloSupplyTemplate', targetzone='Neuruppin'}),
	DirectorCapability:new({name='Templin-attack-Neuruppin-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Neuruppin'}),
	DirectorCapability:new({name='Templin-attack-Altes-Lager-cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Altes Lager', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Templin-attack-Tegel-cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Tegel', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Templin-attack-Altes-Lager-cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Altes Lager', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Templin-patrol-Altes-Lager-cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Altes Lager', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Templin-patrol-Mahlwinkel-cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Mahlwinkel', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Templin-attack-Mahlwinkel-cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Mahlwinkel', Altitude = CapAltitude()}),

	DirectorCapability:new({name='Templin-patrol-Briest-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Briest', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Templin-attack-Briest-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Briest', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Templin-attack-Briest-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Briest', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Templin-attack-Neuruppin-Arty',mission='attack',template='ArtilleryConvoyShort',MissionType='ARTY',Reward=250,targetzone='Neuruppin',type='surface',SetActiveMission=true,artilleryRangeNm=2}),


})

zones.larz:addGroups({
    DirectorCapability:new({name='Larz-supply-Parchim', mission='supply', template='HeloSupplyTemplate', targetzone='Parchim'}),
    DirectorCapability:new({name='Larz-supply-Neuruppin', mission='supply', template='HeloSupplyTemplate', targetzone='Neuruppin'}),
    DirectorCapability:new({name='Larz-supply-Neubrandenburg', mission='supply', template='HeloSupplyTemplate', targetzone='Neubrandenburg'}),
    DirectorCapability:new({name='Larz-patrol-Mahlwinkel-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Mahlwinkel', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Larz-patrol-Templin-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Templin', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Larz-attack-Templin-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Templin'}),
	DirectorCapability:new({name='Larz-attack-Neubrandenburg-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Neubrandenburg'}),
	DirectorCapability:new({name='Larz-attack-Neuruppin-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Neuruppin'}),
    

})

zones.parchim:addGroups({
    DirectorCapability:new({name='Parchim-supply-Larz', mission='supply', template='HeloSupplyTemplate', targetzone='Larz'}),
    DirectorCapability:new({name='Parchim-patrol-Parchim', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Parchim', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Parchim-attack-Larz-Cas', mission='attack', template='CasPlaneTemplate',MissionType='CAS', targetzone='Larz', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Parchim-supply-SAM-Kilo', mission='supply', template='SupplyConvoy', targetzone='SAM-Kilo',type='surface', Redcondition=function() return CustomFlags["ParchimSupply"] ~= true end}),
    DirectorCapability:new({name='Parchim-attack-Mahlwinkel', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Mahlwinkel', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Parchim-patrol-Mahlwinkel', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Mahlwinkel', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Parchim-patrol-Briest', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Briest', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Parchim-attack-Briest', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Briest', Altitude = CapAltitude()}),
})

zones.neubrandenburg:addGroups({
    DirectorCapability:new({name='Neubrandenburg-supply-Larz', mission='supply', template='HeloSupplyTemplate', targetzone='Larz'}),
    DirectorCapability:new({name='Neubrandenburg-supply-Tutow', mission='supply', template='HeloSupplyTemplate', targetzone='Tutow'}),
    DirectorCapability:new({name='Neubrandenburg-attack-Neuruppin-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Neuruppin', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Neubrandenburg-attack-Templin-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Templin', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Neubrandenburg-attack-Larz-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Larz'}),
    DirectorCapability:new({name='Neubrandenburg-patrol-Neubrandenburg-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Neubrandenburg', Altitude = CapAltitude()}),

})

zones.tutow:addGroups({
    DirectorCapability:new({name='Tutow-supply-Garz', mission='supply', template='HeloSupplyTemplate', targetzone='Garz'}),
    DirectorCapability:new({name='Tutow-supply-Laage', mission='supply', template='HeloSupplyTemplate', targetzone='Laage'}),
    DirectorCapability:new({name='Tutow-supply-Peenemunde', mission='supply', template='HeloSupplyTemplate', targetzone='Peenemunde'}),
    DirectorCapability:new({name='Tutow-supply-Neubrandenburg', mission='supply', template='HeloSupplyTemplate', targetzone='Neubrandenburg'}),
    DirectorCapability:new({name='Tutow-patrol-Larz-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Larz', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Tutow-patrol-Laage-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Laage', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tutow-attack-Peenemunde-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Peenemunde'}),
})

zones.laage:addGroups({
    DirectorCapability:new({name='Laage-supply-Tutow', mission='supply', template='HeloSupplyTemplate', targetzone='Tutow'}),
    DirectorCapability:new({name='Laage-attack-Parchim', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Parchim', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Laage-attack-Lubeck-Cas',template='CasPlaneTemplate',MissionType='CAS', mission='attack', targetzone='Lubeck', Altitude = CasAltitude(), condition=function() return zones.laage.side == zones.wismar.side end }),
    DirectorCapability:new({name='Laage-attack-Larz', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Larz', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Laage-supply-SAM-Lima', mission='supply', template='SupplyConvoy', targetzone='SAM-Lima', type='surface', condition = function(self) if self.side == 1 then return not CustomFlags["SamLimaWarehouse"] end end}),
	DirectorCapability:new({name='Laage-patrol-Lubeck-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Lubeck', Altitude=CapAltitude(), condition=function() return zones.laage.side == zones.wismar.side end }),
	DirectorCapability:new({name='Laage-patrol-Larz-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Larz', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Laage-patrol-Parchim-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Parchim', Altitude = CapAltitude()})
})

zones.wismar:addGroups({
    DirectorCapability:new({name='Wismar-supply-Laage-Convoy', mission='supply',template='SupplyConvoy', targetzone='Laage',type='surface', Redcondition=function() return true end}),
    DirectorCapability:new({name='Wismar-supply-Laage', mission='supply',template='HeloSupplyTemplate', targetzone='Laage', Bluecondition=function() return true end}),
    DirectorCapability:new({name='Wismar-attack-Laage-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Laage', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Wismar-attack-Lubeck-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Lubeck', type='surface', SetActiveMission = true}),

})

zones.garz:addGroups({
    DirectorCapability:new({name='Garz-attack-Neubrandenburg', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Neubrandenburg', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Garz-attack-Templin', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Templin', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Garz-patrol-Neuruppin-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Neuruppin', Altitude = CapAltitude()})
})

zones.peenemunde:addGroups({
	DirectorCapability:new({name='Peenemunde-supply-Tutow', mission='supply', template='HeloSupplyTemplate', targetzone='Tutow'}),
    DirectorCapability:new({name='Peenemunde-attack-Larz-RunwayStrike', mission='attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone='Larz', Altitude = RunwayStrikeAltitude()}),
    DirectorCapability:new({name='Peenemunde-attack-Tutow-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Tutow'}),
    DirectorCapability:new({name='Peenemunde-attack-OsterSjon-AntiShip', mission='attack', template='AntiShipPlaneTemplate', MissionType='ANTISHIP', targetzone='Östersjön'}),
})

zones.sturup:addGroups({
    DirectorCapability:new({name='Sturup-supply-Bornholm', mission='supply',template='PlaneSupplyTemplate', targetzone='Bornholm'}),
    DirectorCapability:new({name='Sturup-supply-Peenemunde', mission='supply',template='PlaneSupplyTemplate', targetzone='Peenemunde'}),
    DirectorCapability:new({name='Sturup-attack-Garz-Cap', mission='attack',template='CapPlaneTemplate',MissionType='CAP', targetzone='Garz', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Sturup-attack-Kastrup City-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Kastrup City'}),
})

zones.bornholm:addGroups({
    DirectorCapability:new({name='bornholm-supply-Peenemunde', mission='supply',template='HeloSupplyTemplate', targetzone='Peenemunde'}),
    DirectorCapability:new({name='bornholm-attack-Laage-Cap', mission='attack',template='CapPlaneTemplate',MissionType='CAP', targetzone='Laage', Altitude = CapAltitude()}),
    DirectorCapability:new({name='bornholm-attack-Neubrandenburg-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Neubrandenburg', Altitude = CasAltitude()}),
    DirectorCapability:new({name='bornholm-patrol-Peenemunde-CAP', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='Peenemunde', Altitude = CapAltitude()}),
    DirectorCapability:new({name='bornholm-attack-Peenemunde-rwn', mission='attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone='Peenemunde', Altitude = RunwayStrikeAltitude()}),
    DirectorCapability:new({name='bornholm-attack-Tutow-rwn', mission='attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone='Tutow', Altitude = RunwayStrikeAltitude()}),
})

zones.kastrup:addGroups({
    DirectorCapability:new({name='Kastrup-supply-Bornholm', mission='supply',template='HeloSupplyTemplate', targetzone='Sturup'}),
    DirectorCapability:new({name='Kastrup-attack-Bornholm-Cap', mission='attack',template='CapPlaneTemplate',MissionType='CAP', targetzone='Bornholm', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Kastrup-patrol-Bornholm-Cap', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='Bornholm', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Kastrup-patrol-Bornholm-Cap-2', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='Bornholm', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Kastrup-patrol-Sturup-Cap', mission='patrol',template='CapPlaneTemplate',MissionType='CAP', targetzone='Sturup', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Kastrup-attack-Hamburg-rwn', mission='attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone='Hamburg', Altitude = RunwayStrikeAltitude()}),
    DirectorCapability:new({name='Kastrup-attack-Lubeck-rwn', mission='attack',template='RunwayStrikePlaneTemplate',MissionType='RUNWAYSTRIKE', targetzone='Lubeck', Altitude = RunwayStrikeAltitude()}),
    DirectorCapability:new({name='Kastrup-attack-Lubeck-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Lubeck', Altitude = CasAltitude()}),
    DirectorCapability:new({name='Kastrup City-attack-Sturup-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Sturup'}),
})


for i,v in pairs(zones) do
	bc:addZone(v)
end


zones.spangdahlem.LogisticCenter = true
zones.bitburg.LogisticCenter = true



zones.bitburg.airbaseName = 'Bitburg'
zones.spangdahlem.airbaseName = 'Spangdahlem'
zones.hahn.airbaseName = 'Hahn'
zones.mendig.airbaseName = 'Mendig'
zones.mendignorth.airbaseName = 'H FRG 34'
zones.mendigeast.airbaseName = 'H FRG 40'
zones.frankfurt.airbaseName = 'Frankfurt'	
zones.fritzlar.airbaseName = 'Fritzlar'	
zones.baumholderfarp.airbaseName = 'H FRG 51'
zones.airrcing.airbaseName = 'Airracing Frankfurt'
zones.ramstein.airbaseName = 'Ramstein'
zones.ramstein.c130DeliveryOrigin = "dynamic"
zones.baddurkheim.airbaseName = 'Bad Durkheim'
zones.walldorffarp.airbaseName = 'Walldorf'
zones.walldurnfarp.airbaseName = 'H FRG 47'
zones.giebelstadt.airbaseName = 'Giebelstadt'
zones.gelnhausen.airbaseName = 'Gelnhausen'
zones.laubachfarp.airbaseName = 'H FRG 38'
zones.fulda.airbaseName = 'Fulda'
zones.salzungenfarp.airbaseName = 'H Med GDR 14'
zones.bindersleben.airbaseName = 'Bindersleben'
zones.bindersleben.c130DeliveryOrigin = "fixed"
zones.naumburgfarp.airbaseName = 'H GDR 25'
zones.schkeuditz.airbaseName = 'Schkeuditz'
zones.zerbst.airbaseName = 'Zerbst'
zones.mahlwinkel.airbaseName = 'Mahlwinkel'	
zones.mahlwinkel.c130DeliveryOrigin = "fixed"
zones.alteslager.airbaseName = 'Altes Lager'
zones.wundsdorffarp.airbaseName = 'H GDR 24'
zones.tegel.airbaseName = 'Tegel'
zones.tegel.c130DeliveryOrigin = "fixed"
zones.werneuchen.airbaseName = 'Werneuchen'
zones.neuruppin.airbaseName = 'Neuruppin'
zones.templin.airbaseName = 'Templin'
zones.templin.c130DeliveryOrigin = "fixed"
zones.larz.airbaseName = 'Larz'
zones.parchim.airbaseName = 'Parchim'
zones.parchim.c130DeliveryOrigin = "fixed"
zones.neubrandenburg.airbaseName = 'Neubrandenburg'
zones.tutow.airbaseName = 'Tutow'
zones.tutow.c130DeliveryOrigin = "fixed"
zones.laage.airbaseName = 'Laage'
zones.peenemunde.airbaseName = 'Peenemunde'
zones.peenemunde.c130DeliveryOrigin = "fixed"
zones.garz.airbaseName = 'Garz'
zones.braunschweig.airbaseName = 'Braunschweig'	
zones.braunschweig.c130DeliveryOrigin = "fixed"
zones.hannover.airbaseName = 'Hannover'	
zones.fassberg.airbaseName = 'Fassberg'	
zones.scheessel.airbaseName = 'H FRG 17'
zones.bremen.airbaseName = 'Bremen'	
zones.bremen.c130DeliveryOrigin = "fixed"
zones.hamburg.airbaseName = 'Hamburg'	
zones.bornholm.airbaseName = 'Bornholm'
zones.bornholm.c130DeliveryOrigin = "fixed"
zones.sturup.airbaseName = 'Sturup'
zones.sturup.c130DeliveryOrigin = "dynamic"
zones.kastrup.airbaseName = 'Kastrup'
zones.briest.airbaseName = 'Briest'
zones.wismar.airbaseName = 'Wismar'
zones.lubeck.airbaseName = 'Lubeck'


bc:addConnection("Bitburg","Spangdahlem")
bc:addConnection("Spangdahlem","Hahn")
bc:addConnection("Hahn","Airracing Frankfurt")
bc:addConnection("Hahn","Mendig")
bc:addConnection("Mendig","Mendig North FARP")
bc:addConnection("Mendig North FARP","Mendig East FARP")
bc:addConnection("Hahn","Baumholder FARP")
bc:addConnection("Baumholder FARP","SAM-Alpha")
bc:addConnection("Airracing Frankfurt","Frankfurt")
bc:addConnection("Frankfurt","Fritzlar")
bc:addConnection("Fritzlar","Scheiße Factory")
bc:addConnection("Frankfurt","Gelnhausen")
bc:addConnection("Gelnhausen","SAM-Bravo")
bc:addConnection("Gelnhausen","Laubach FARP")
bc:addConnection("Laubach FARP","Fulda")
bc:addConnection("Fulda","Salzungen FARP")
bc:addConnection("Salzungen FARP","SAM-Charlie")
bc:addConnection("Salzungen FARP","Bindersleben")
bc:addConnection("Bindersleben","Naumburg FARP")
bc:addConnection("Naumburg FARP","Schkeuditz")
bc:addConnection("Schkeuditz","Zerbst")
bc:addConnection("Schkeuditz","SAM-Delta")
bc:addConnection("Schkeuditz","Chemical Factory")
bc:addConnection("Zerbst","Mahlwinkel")
bc:addConnection("Mahlwinkel","Braunschweig")
bc:addConnection("Mahlwinkel","SAM-Echo")
bc:addConnection("Braunschweig","Hannover")
bc:addConnection("Hannover","Fassberg")
bc:addConnection("Hannover","SAM-Golf")
bc:addConnection("Hannover","SAM-Foxtrot")
bc:addConnection("Fassberg","Scheessel")
bc:addConnection("Scheessel","Bremen")
bc:addConnection("Scheessel","Hamburg")
bc:addConnection("Scheessel","SAM-Hotel")
bc:addConnection("Bremen","SAM-Hotel")
bc:addConnection("Hamburg","Lubeck")
bc:addConnection("Mahlwinkel","Briest")
bc:addConnection("Briest","Altes Lager")
bc:addConnection("Briest","SAM-India")
bc:addConnection("Altes Lager","Wundsdorf FARP")
bc:addConnection("Wundsdorf FARP","Tegel")
bc:addConnection("Tegel","Werneuchen")
bc:addConnection("Tegel","Neuruppin")
bc:addConnection("Neuruppin","Templin")
bc:addConnection("Neuruppin","SAM-Juliett")
bc:addConnection("Neuruppin","Larz")
bc:addConnection("Larz","Parchim")
bc:addConnection("Parchim","SAM-Kilo")
bc:addConnection("Larz","Neubrandenburg")
bc:addConnection("Neubrandenburg","Tutow")
bc:addConnection("Tutow","Laage")
bc:addConnection("Laage","SAM-Lima")
bc:addConnection("Laage","Wismar")
bc:addConnection("Lubeck","Wismar")
bc:addConnection("Tutow","Peenemunde")
bc:addConnection("Tutow","Garz")

bc:addConnection("Peenemunde","Östersjön")
bc:addConnection("Östersjön","Bornholm")
bc:addConnection("Östersjön","Sturup")
bc:addConnection("Bornholm","Sturup")
bc:addConnection("Sturup","Kastrup City")

bc:addConnection("Baumholder FARP","Ramstein")
bc:addConnection("Ramstein","Bad Durkheim")
bc:addConnection("Bad Durkheim","Walldorf FARP")
bc:addConnection("Walldorf FARP","Walldurn FARP")
bc:addConnection("Walldurn FARP","Giebelstadt")
bc:addHiddenConnection("Peenemunde","Bornholm")
bc:addHiddenConnection("Schkeuditz","Altes Lager")
bc:addHiddenConnection("Zerbst","Altes Lager")
bc:addHiddenConnection("Zerbst","Braunschweig")
bc:addHiddenConnection("Braunschweig","Fassberg")
bc:addHiddenConnection("Zerbst","Briest")
bc:addHiddenConnection("Neuruppin","Parchim")

TheaterInfrastructure = {
	{
		id = "gelnhausen_sam_bravo_warehouse",
		flag = "SamBravoWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Gelnhausen",
		targetZones = { "SAM-Bravo" },
	},
	{
		id = "salzungen_sam_charlie_warehouse",
		flag = "SamCharlieWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Salzungen FARP",
		targetZones = { "SAM-Charlie" },
	},
	{
		id = "schkeuditz_sam_delta_warehouse",
		flag = "SamDeltaWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Schkeuditz",
		targetZones = { "SAM-Delta" },
	},
	{
		id = "mahlwinkel_sam_echo_warehouse",
		flag = "MahlwinkelWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Mahlwinkel",
		targetZones = { "SAM-Echo" },
	},
	{
		id = "hannover_sam_network",
		flag = "HannoverSupply",
		effect = "regional_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Hannover",
		targetZones = { "SAM-Foxtrot", "SAM-Golf" },
	},
	{
		id = "neuruppin_sam_juliett_warehouse",
		flag = "SamJuliettWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Neuruppin",
		targetZones = { "SAM-Juliett" },
	},
	{
		id = "parchim_sam_kilo_warehouse",
		flag = "ParchimSupply",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Parchim",
		targetZones = { "SAM-Kilo" },
	},
	{
		id = "laage_sam_lima_warehouse",
		flag = "SamLimaWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Laage",
		targetZones = { "SAM-Lima" },
	},
}

TheaterRegions = {
	{
		id = "bornholm",
		kind = "island",
		name = "Bornholm",
		zones = {
			{ name = "Bornholm", role = "core" },
		},
	},
}

TheaterAreas = {
	{
		id = "western_airbases",
		kind = "air_network",
		name = "Western Airbases",
		zones = {
			{ name = "Bitburg", role = "foothold" },
			{ name = "Spangdahlem", role = "hub" },
			{ name = "Hahn", role = "gateway" },
			{ name = "Mendig", role = "hub" },
			{ name = "Mendig North FARP", role = "support" },
			{ name = "Mendig East FARP", role = "support" },
			{ name = "Baumholder FARP", role = "gateway" },
			{ name = "SAM-Alpha", role = "defence" },
			{ name = "Ramstein", role = "hub" },
			{ name = "Bad Durkheim", role = "approach" },
			{ name = "Walldorf FARP", role = "support" },
			{ name = "Walldurn FARP", role = "support" },
			{ name = "Giebelstadt", role = "hub" },
		},
	},
	{
		id = "rhine_main_fulda",
		kind = "strategic_corridor",
		name = "Rhine-Main and Fulda",
		zones = {
			{ name = "Airracing Frankfurt", role = "approach" },
			{ name = "Frankfurt", role = "hub" },
			{ name = "Gelnhausen", role = "gateway" },
			{ name = "SAM-Bravo", role = "defence" },
			{ name = "Laubach FARP", role = "support" },
			{ name = "Fulda", role = "gateway" },
			{ name = "Fritzlar", role = "support" },
			{ name = "Scheiße Factory", role = "resource" },
		},
	},
	{
		id = "thuringia_leipzig",
		kind = "air_network",
		name = "Thuringia and Leipzig",
		zones = {
			{ name = "Salzungen FARP", role = "gateway" },
			{ name = "SAM-Charlie", role = "defence" },
			{ name = "Bindersleben", role = "hub" },
			{ name = "Naumburg FARP", role = "approach" },
			{ name = "Schkeuditz", role = "hub" },
			{ name = "SAM-Delta", role = "defence" },
			{ name = "Chemical Factory", role = "resource" },
		},
	},
	{
		id = "elbe_junction",
		kind = "strategic_corridor",
		name = "Elbe Junction",
		zones = {
			{ name = "Zerbst", role = "gateway" },
			{ name = "Mahlwinkel", role = "hub" },
			{ name = "SAM-Echo", role = "defence" },
			{ name = "Red Army Camp", role = "support" },
			{ name = "Briest", role = "gateway" },
		},
	},
	{
		id = "northern_germany",
		kind = "air_network",
		name = "Northern Germany",
		zones = {
			{ name = "Braunschweig", role = "gateway" },
			{ name = "Hannover", role = "hub" },
			{ name = "SAM-Foxtrot", role = "defence" },
			{ name = "SAM-Golf", role = "defence" },
			{ name = "Fassberg", role = "hub" },
			{ name = "Scheessel", role = "gateway" },
			{ name = "Bremen", role = "hub" },
			{ name = "SAM-Hotel", role = "defence" },
			{ name = "Hamburg", role = "hub" },
			{ name = "Lubeck", role = "gateway" },
		},
	},
	{
		id = "berlin_air_network",
		kind = "air_network",
		name = "Berlin Air Network",
		zones = {
			{ name = "Altes Lager", role = "approach" },
			{ name = "Wundsdorf FARP", role = "support" },
			{ name = "Tegel", role = "hub" },
			{ name = "SAM-India", role = "defence" },
			{ name = "Werneuchen", role = "hub" },
			{ name = "Neuruppin", role = "gateway" },
			{ name = "Templin", role = "hub" },
			{ name = "SAM-Juliett", role = "defence" },
		},
	},
	{
		id = "mecklenburg_baltic",
		kind = "coastal_air_network",
		name = "Mecklenburg and Baltic Coast",
		zones = {
			{ name = "Larz", role = "gateway" },
			{ name = "Parchim", role = "hub" },
			{ name = "SAM-Kilo", role = "defence" },
			{ name = "Insurgency Camp", role = "support" },
			{ name = "Neubrandenburg", role = "hub" },
			{ name = "Tutow", role = "gateway" },
			{ name = "Laage", role = "hub" },
			{ name = "SAM-Lima", role = "defence" },
			{ name = "Wismar", role = "gateway" },
			{ name = "Garz", role = "approach" },
			{ name = "Peenemunde", role = "gateway" },
			{ name = "SAM-Mike", role = "defence" },
		},
	},
	{
		id = "baltic_crossing",
		kind = "island_network",
		name = "Baltic Crossing",
		regions = { "bornholm" },
		zones = {
			{ name = "Östersjön", role = "gateway" },
			{ name = "Sturup", role = "hub" },
			{ name = "Kastrup City", role = "hub" },
		},
	},
}



zones.samalpha:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_SAM_DESTROYED"),20)
end, 'disablesamalpha', nil, {disablesZone = true})


zones.sambravo:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_SAM_DESTROYED"),20)
end, 'disablesambravo', nil, {disablesZone = true})

zones.samcharlie:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_SAM_DESTROYED"),20)
end, 'disablesamcharlie', nil, {disablesZone = true})

zones.samdelta:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_SAM_DESTROYED"),20)
end, 'disablesamdelta', nil, {disablesZone = true})

zones.samecho:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_SAM_DESTROYED"),20)
end, 'disablesamecho', nil, {disablesZone = true})

zones.samfoxtrot:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_SAM_DESTROYED"),20)
end, 'disablesamfoxtrot', nil, {disablesZone = true})

zones.samgolf:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_SAM_DESTROYED"),20)
end, 'disablesamgolf', nil, {disablesZone = true})

zones.samhotel:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_SAM_DESTROYED"),20)
end, 'disablesamhotel', nil, {disablesZone = true})

zones.samindia:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_SAM_DESTROYED"),20)
end, 'disablesamindia', nil, {disablesZone = true})

zones.samjuliett:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_SAM_DESTROYED"),20)
end, 'disablesamjuliett', nil, {disablesZone = true})

zones.samkilo:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_SAM_DESTROYED"),20)
end, 'disablesamkilo', nil, {disablesZone = true})

zones.samlima:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_SAM_DESTROYED"),20)
end, 'disablesamlima', nil, {disablesZone = true})

zones.sammike:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_SAM_DESTROYED"),20)
end, 'disablesammike', nil, {disablesZone = true})

zones.sheizefactory:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_SCHEISSE_FACTORY_DESTROYED"),20)
end, 'disablesheizefactory', nil, {disablesZone = true})

zones.chemicalfactory:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_CHEMICAL_FACTORY_DESTROYED"),20)
end, 'disableschemicalfactory', nil, {disablesZone = true})

zones.redarmycamp:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_RED_ARMY_CAMP_DESTROYED"),20)
end, 'disablesredarmycamp', nil, {disablesZone = true})

zones.insurgencycamp:registerTrigger('lost', function(event, sender) 
	sender:disableZone(true)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_INSURGENCY_CAMP_DESTROYED"),20)
end, 'disablesredarmycamp', nil, {disablesZone = true})

------------------------------ capture attack events ------------------------------


Group.getByName('Hahn-arty-Attack-Group'):destroy()
zones.hahn:registerTrigger('captured', function(_, zone)
    if zone ~= zones.hahn then return end
	local kr = bc:getZoneByName('Hahn')
	if kr.side == 2 and not CustomFlags['hahncaptured'] then
		if not IsGroupActive('Hahn-arty-Attack-Group') then
			Respawn.Group('Hahn-arty-Attack-Group')
            CustomFlags['hahncaptured'] = true
            timer.scheduleFunction(function()
            trigger.action.outTextForCoalition(2, L10N:Get("COLDWAR_EVENT_HAHN_ARTY_ATTACK"), 30)
            trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
            end, {}, timer.getTime() + 180)
		end
	
    timer.scheduleFunction(function()
    trigger.action.outTextForCoalition(2, L10N:Get("COLDWAR_EVENT_HAHN_ARTY_FOUND"), 30)
    end, {}, timer.getTime() + math.random(360, 480))
end
end, 'hahncaptured')


Group.getByName('Salzungen FARP-attack-Fulda'):destroy()
zones.fulda:registerTrigger('captured', function(_, zone)
    if zone ~= zones.fulda then return end
	local kr = bc:getZoneByName('Fulda')
	if kr.side == 2 and not CustomFlags['fuldacaptured'] then
		if not IsGroupActive('Salzungen FARP-attack-Fulda') then
			Respawn.Group('Salzungen FARP-attack-Fulda')
            CustomFlags['fuldacaptured'] = true
            timer.scheduleFunction(function()
            trigger.action.outTextForCoalition(2, L10N:Get("COLDWAR_EVENT_FULDA_HELO_ATTACK"), 30)
            trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
            end, {}, timer.getTime() + 60)
		end
	end
end, 'fuldacaptured')

Group.getByName('Schkeuditz-Sead-Attack'):destroy()
Group.getByName('Schkeuditz-Sead-Attack-Coldwar'):destroy()
Group.getByName('Schkeuditz-bomb-Attack'):destroy()
zones.schkeuditz:registerTrigger('captured', function(_, zone)
    if zone ~= zones.schkeuditz then return end
	local kr = bc:getZoneByName('Schkeuditz')
	if kr.side == 2 and not CustomFlags['schkeuditzcaptured'] then
		if not IsGroupActive('Schkeuditz-Sead-Attack') then
			Respawn.Group('Schkeuditz-bomb-Attack')
            local seadGrp = ColdWarTechEra and 'Schkeuditz-Sead-Attack-Coldwar' or 'Schkeuditz-Sead-Attack'
            Respawn.Group(seadGrp)
            CustomFlags['schkeuditzcaptured'] = true
            timer.scheduleFunction(function()
            local bomber = StartBomberAuftrag('SchkeuditzBomber', 'Schkeuditz-bomb-Attack', "Schkeuditz", nil)
            trigger.action.outTextForCoalition(2, L10N:Get("COLDWAR_EVENT_SCHKEUDITZ_ASSAULT"), 30)
            trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
            end, {}, timer.getTime() + 10)
		end
	end
end, 'schkeuditzcaptured')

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

local mahlwinkelTakeoffs = {}
local function launchMahlwinkelCAS(zone, name, now)
	if zone.side ~= 1 or bc:isRunwayPlaneSpawnBlocked(zone.zone, now) then return end
	local native = Respawn.Group(name)
	if native then watchEventTakeoff(mahlwinkelTakeoffs, GROUP:FindByName(name), native, zone, now) end
end

Group.getByName('Mahlwinkel-arty-Attack-Group'):destroy()
Group.getByName('Mahlwinkel-CAS-Attack-Group'):destroy()
Group.getByName('Mahlwinkel-CAS-Attack-Group 2'):destroy()
zones.mahlwinkel:registerTrigger('captured', function(_, zone)
    if zone ~= zones.mahlwinkel then return end
	local kr = bc:getZoneByName('Mahlwinkel')
	if kr.side == 2 and not CustomFlags['mahlwinkelcaptured'] then
		if not IsGroupActive('Mahlwinkel-arty-Attack-Group') then
			Respawn.Group('Mahlwinkel-arty-Attack-Group')
			local now = timer.getTime()
			launchMahlwinkelCAS(zones.larz, 'Mahlwinkel-CAS-Attack-Group', now)
			launchMahlwinkelCAS(zones.tegel, 'Mahlwinkel-CAS-Attack-Group 2', now)
            CustomFlags['mahlwinkelcaptured'] = true
            timer.scheduleFunction(function()
            --trigger.action.outTextForCoalition(2, "The enemy have launched an assault on Mahlwinkel!!\n\nThey have deployed long range Artillery and unknown bandits inbound!", 30)
            trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
			RegisterGroupTarget('Mahlwinkel-arty-Attack-Group',250,L10N:Get("COLDWAR_TARGET_MAHLWINKEL_ARTILLERY"),'Mahlwinkel-arty-Attack-Group',true)
            end, {}, timer.getTime() + 60)
		end
	
    timer.scheduleFunction(function()
    trigger.action.outTextForCoalition(2, L10N:Get("COLDWAR_EVENT_MAHLWINKEL_ARTY_FOUND"), 30)
        end, {}, timer.getTime() + math.random(360, 480))
    end
end, 'mahlwinkelcaptured')

Group.getByName('Breman-Forces-attack 2'):destroy()
Group.getByName('Breman-Forces-attack'):destroy()
zones.bremen:registerTrigger('captured', function(_, zone)
    if zone ~= zones.bremen then return end
	local kr = bc:getZoneByName('Bremen')
	if kr.side == 2 and not CustomFlags['bremencaptured'] then
		if not IsGroupActive('Breman-Forces-attack') then
			Respawn.Group('Breman-Forces-attack')
			Respawn.Group('Breman-Forces-attack 2')
            CustomFlags['bremencaptured'] = true
            timer.scheduleFunction(function()
            trigger.action.outTextForCoalition(2, L10N:Get("COLDWAR_EVENT_BREMEN_AMBUSH"), 30)
            trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
            end, {}, timer.getTime() + 10)
		end
	end
end, 'bremencaptured')

Group.getByName('Tegel-Attack-Group'):destroy()
zones.tegel:registerTrigger('captured', function(_, zone)
    if zone ~= zones.tegel then return end
	local kr = bc:getZoneByName('Tegel')
	if kr.side == 2 and not CustomFlags['tegelcaptured'] then
		if zones.neuruppin.side == 2 and not IsGroupActive('Tegel-Attack-Group') then
			if not Respawn.Group('Tegel-Attack-Group') then return end
            CustomFlags['tegelcaptured'] = true
            timer.scheduleFunction(function()
            trigger.action.outTextForCoalition(2, L10N:Get("COLDWAR_EVENT_TEGEL_ARTY_BRACE"), 30)
            trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
            end, {}, timer.getTime() + 60)
		end
	end
end, 'tegelcaptured')

Group.getByName('Neuruppin-Attack-Group'):destroy()
zones.neuruppin:registerTrigger('captured', function(_, zone)
    if zone ~= zones.neuruppin then return end
	local kr = bc:getZoneByName('Neuruppin')
	if kr.side == 2 and not CustomFlags['neuruppincaptured'] then
		local spawned
		if zones.larz.side == 1 and not IsGroupActive('Neuruppin-Attack-Group') then
			spawned = Respawn.Group('Neuruppin-Attack-Group')
		end
		if zones.templin.side == 1 and not IsGroupActive('Neuruppin-Attack-Group-2') then
			spawned = Respawn.Group('Neuruppin-Attack-Group-2') or spawned
		end
		if not spawned then return end
		CustomFlags['neuruppincaptured'] = true
		timer.scheduleFunction(function()
			trigger.action.outTextForCoalition(2, L10N:Get("COLDWAR_EVENT_NEURUPPIN_GROUND_ASSAULT"), 30)
			trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
		end, {}, timer.getTime() + 60)
	end
end, 'neuruppincaptured')

Group.getByName('Larz-Forces-attack'):destroy()
zones.larz:registerTrigger('captured', function(_, zone)
    if zone ~= zones.larz then return end
	local kr = bc:getZoneByName('Larz')
	if kr.side == 2 and not CustomFlags['larzcaptured'] then
		if not IsGroupActive('Larz-Forces-attack') then
			Respawn.Group('Larz-Forces-attack')
            CustomFlags['larzcaptured'] = true
            timer.scheduleFunction(function()
            trigger.action.outTextForCoalition(2, L10N:Get("COLDWAR_EVENT_LARZ_SCUD_BRACE"), 30)
            trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
            end, {}, timer.getTime() + 60)
		end
	end
end, 'larzcaptured')



missions = {
        ["Baumholder FARP"] = {	
        zone = "Baumholder FARP",
        missionGroup = "BaumholderFARPEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Baumholder FARP"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Baumholder FARP"),
        TargetZone = "Ramstein",
        radius = 1000,
        MissionType = "Escort",
        flag = 101,
		ActivateZone = "hiddenground6"
    },
    ["Bad Durkheim"] = {	
        zone = "Bad Durkheim",
        missionGroup = "BadDurkheimEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Bad Durkheim"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Bad Durkheim"),
        TargetZone = "Walldorf FARP",
		radius = 2000,
        MissionType = "Escort",
		flag = 101,
		ActivateZone = "hiddenground7"
    },
    ["Gelnhausen"] = {	
        zone = "Gelnhausen",
        missionGroup = "GelnhausenEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Gelnhausen"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Gelnhausen"),
        TargetZone = "Laubach FARP",
		radius = 5,
        MissionType = "Escort",
		flag = 111,
		ActivateZone = "hiddenground12"
    },
    ["Walldurn FARP"] = {	
        zone = "Walldurn FARP",
        missionGroup = "WalldurnFarpEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Walldurn FARP"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Walldurn FARP"),
        TargetZone = "Giebelstadt",
        radius = 5,
        MissionType = "Escort",
		flag = 121,
		ActivateZone = "hiddenground8"
    },
    ["Laubach FARP"] = {	
        zone = "Laubach FARP",
        missionGroup = "LaubachFARPEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Laubach FARP"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Laubach FARP"),
        TargetZone = "Fulda",
        radius = 2000,
        MissionType = "Escort",
		flag = 131,
		ActivateZone = "hiddenground13"
    },
    ["Altes Lager"] = {	
        zone = "Altes Lager",
        missionGroup = "AltesLagerEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Altes Lager"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Altes Lager"),
        TargetZone = "Wundsdorf FARP",
        radius = 5,
        MissionType = "Escort",
		flag = 141,
		ActivateZone = "hiddenground9"
    },
    ["Wundsdorf FARP"] = {	
        zone = "Wundsdorf FARP",
        missionGroup = "WundsdorfFARPEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Wundsdorf FARP"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Wundsdorf FARP"),
        TargetZone = "Tegel",
        radius = 5,
        MissionType = "Escort",
		flag = 151,
		ActivateZone = "hiddenground10"
    },
    ["Tegel"] = {	
        zone = "Tegel",
        missionGroup = "TegelEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Tegel"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Tegel"),
        TargetZone = "Werneuchen",
        radius = 5,
        MissionType = "Escort",
        flag = 161,
		ActivateZone = "hiddenground11"
    },
    ["Scheessel"] = {	
        zone = "Scheessel",
        missionGroup = "ScheesselEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Scheessel"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Scheessel"),
        TargetZone = "Bremen",
        radius = 5,
        MissionType = "Escort",
        flag = 171,
		ActivateZone = "hiddenground15"
    },
    ["Naumburg FARP"] = {	
        zone = "Naumburg FARP",
        missionGroup = "NaumburgFARPEscortGroup",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Naumburg FARP"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Naumburg FARP"),
        TargetZone = "Schkeuditz",
        radius = 5,
        MissionType = "Escort",
        flag = 181,
		ActivateZone = "hiddenground14"
    },
}
for _, data in pairs(missions) do
    if data.missionGroup and Group.getByName(data.missionGroup) then
        Group.getByName(data.missionGroup):destroy()
    else
        env.info("Mission group not found: " .. data.missionGroup)
        trigger.action.outText("Mission group not found: " .. data.missionGroup, 15)
    end
end
function SpawnFriendlyAssets()

    if zones.hannover.side == 2 and IsGroupActive('Grisha Fixed') then
        destroyGroupIfActive('Grisha Fixed')
    end
    if Era == 'Vietnam' then
        destroyGroupIfActive('CVN-72')
        destroyGroupIfActive('Tarawa')
    elseif zones.ostersjon.side == 2 then
        if not IsGroupActive('CVN-72') then
            activateGroupIfNotActive('CVN-72')
            activateGroupIfNotActive('Tarawa')
            timer.scheduleFunction(function()
            checkWeaponsList('CVN-72')
            checkWeaponsList('Tarawa')
            checkWeaponsList('Shell')
			refreshBeacons()
        end, {}, timer.getTime() + 5)
        end
    end

	if zones.peenemunde.side == 2 or zones.ostersjon.side == 0 then
		zones.hiddensweden:MakeZoneRedAndUpgrade()
	end

 	if not zones.sammike.isAwaken and zones.peenemunde.side == 2 and not peenemundeStarted then
		peenemundeStarted = true
		timer.scheduleFunction(function()
		zones.sammike:AwakenZoneAndUpgrade()
		trigger.action.outTextForCoalition(2, L10N:Get("COLDWAR_EVENT_SAM_MIKE_INTEL"), 30)
		trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
		bc:addConnection("Peenemunde", "SAM-Mike")
		bc:buildConnectionMap()
		bc:RefreshConnectionsLines("Peenemunde")
		end, {}, timer.getTime() + 30)
	end

	if not zones.insurgencycamp.isAwaken and zones.parchim.side == 2 and not zones.samkilo.active and not insurgencycampStarted then
		insurgencycampStarted = true
		timer.scheduleFunction(function()
		zones.insurgencycamp:AwakenZoneAndUpgrade()
		trigger.action.outTextForCoalition(2, L10N:Get("COLDWAR_EVENT_INSURGENCY_CAMP_INTEL"), 30)
		trigger.action.outSoundForCoalition(2, 'WarningSound.ogg')
		bc:addConnection("Parchim", "Insurgency Camp")
		bc:buildConnectionMap()
		bc:RefreshConnectionsLines("Parchim")
		end, {}, timer.getTime() + 30)
	end

end


timer.scheduleFunction(SpawnFriendlyAssets, {}, timer.getTime() + 5)


function checkAndDisableFriendlyZones()

  if zones.frankfurt.side == 2 and not CustomFlags['hiddenground2'] then
            zones.hiddenground2:MakeZoneRedAndUpgrade()
            CustomFlags['hiddenground2'] = true
    end
    if zones.bindersleben.side == 2 and not CustomFlags['hiddenground3'] then
            zones.hiddenground3:MakeZoneRedAndUpgrade()
            CustomFlags['hiddenground3'] = true
    end
    if zones.zerbst.side == 2 and not CustomFlags['hiddenground4'] then
            zones.hiddenground4:MakeZoneRedAndUpgrade()
            CustomFlags['hiddenground4'] = true
    end
    if zones.tegel.side == 2 and not CustomFlags['hiddenground5'] then
            zones.hiddenground5:MakeZoneRedAndUpgrade()
            CustomFlags['hiddenground5'] = true
    end
    if zones.baddurkheim.side == 2 and zones.ramstein.side == 2 and zones.giebelstadt.side == 2 and zones.hiddenground1.side == 1 then
        zones.hiddenground1:DestroyHiddenZone()
    end
    if zones.bindersleben.side == 2 and zones.hiddenground2.side == 1 then
        zones.hiddenground2:DestroyHiddenZone()
    end
    if zones.zerbst.side == 2 and zones.hiddenground3.side == 1 then
        zones.hiddenground3:DestroyHiddenZone()
    end
    if zones.werneuchen.side == 2 and zones.hiddenground4.side == 1 then
        zones.hiddenground4:DestroyHiddenZone()
    end
end
timer.scheduleFunction(checkAndDisableFriendlyZones, {}, timer.getTime() + 10)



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


SCHEDULER:New(nil,function()
	checkMissionComplete(nil, nil)
    local roamPrefixes = {
        "Red Armour Group",
        "Red Armor Group",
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
		"Grisha #",
		"Molniya #",
		"Rezky #",
		"FacLa #",
		"MissileBoat #",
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
end,{},5,0)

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
}

local function mergeDefaults(defaults, overrides)
  local out = {}
  for k, v in pairs(defaults) do out[k] = v end
  for k, v in pairs(overrides or {}) do out[k] = v end
  return out
end

ShopPrices = mergeDefaults(SHOP_PRICE_DEFAULTS, ShopPrices)
ShopRankRequirements = mergeDefaults(SHOP_RANK_DEFAULTS, ShopRankRequirements)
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
Group.getByName('ca-tanks-Coldwar'):destroy()
Group.getByName('ca-tanks'):destroy()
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

-- new menu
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
--end of menu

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

	trigger.action.outTextForCoalition(2, L10N:Get("SYRIA_SHOP_CAP_REQUESTED"), 20)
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
---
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
		attackAltitudeFt = ColdWarTechEra and 12000 or 30000,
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
			'Bitburg',
			'Spangdahlem',
			'Ramstein',
			'Frankfurt',
			'Schkeuditz',
			'Zerbst',
			'Mahlwinkel',
			'Hannover',
			'Fassberg',
			'Hamburg',
			'Briest',
			'Altes Lager',
			'Tegel',
			'Werneuchen',
			'Neuruppin',
			'Templin',
			'Larz',
			'Parchim',
			'Laage',
			'Garz',
			'Peenemunde',
			'Bornholm',
			'Sturup',
			'Kastrup City',
		},
		recoveryMinRunwayLengthMeters = 1962,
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
---------------------------------------------END DYNAMIC SHOP ------------------------------------------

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
		return LTGet("SYRIA_SHOP_MASS_ATTACK_UNAVAILABLE")
	end
	return bc:triggerRedMassAttack()
end

bc:registerShopItem(RED_MASS_ATTACK_ID, LTGet("SYRIA_SHOP_ITEM_RED_MASS_ATTACK"), RED_MASS_ATTACK_COST, redMassAttackAction)

local RED_STRATEGIC_BOMBER_ID = "strategicbomberRed"

bc:registerShopItem(RED_STRATEGIC_BOMBER_ID, strategicBomberShopName, ShopPrices.strategicbomber, function(sender)
	return StrategicBomber.LaunchRed()
end, nil, 50)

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
	if params.zone and params.zone.side==2 and not params.zone.suspended then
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
Group.getByName('Blue SAM PATRIOT'):destroy()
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
}

-- first value below is how much in stock, the second number value is the ranking in the shop menu list, the third is the new ranking system.

bc:addShopItem(1, 'redzoneupgrade', -1, 1) -- red AI zone upgrade
bc:addShopItem(1, 'redmassattack', -1, 2) -- red AI mass airbase attack
bc:addShopItem(1, 'redwarehouse', -1, 3) -- red AI rear supply depot
bc:addShopItem(1, 'redwhrepair', -1, 4) -- red AI warehouse repair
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
    'Bitburg',
    'Spangdahlem',
    'Hahn',
    'Airracing Frankfurt',
    'Mendig',
    'Mendig North FARP',
    'Mendig East FARP',
    'Baumholder FARP',
    'Ramstein',
    'Bad Durkheim',
    'Walldorf FARP',
    'Walldurn FARP',
    'Giebelstadt',
    'Frankfurt',
    'Gelnhausen',
    'Laubach FARP',
    'Fulda',
    'Fritzlar',
    'Salzungen FARP',
    'Bindersleben',
    'Naumburg FARP',
    'Schkeuditz',
    'Zerbst',
    'Mahlwinkel',
    'Briest',
    'Altes Lager',
    'Wundsdorf FARP',
    'Tegel',
    'Werneuchen',
    'Templin',
    'Neuruppin',
    'Hannover',
    'Scheessel',
    'Bremen',
    'Hamburg',
    'Braunschweig',
    'Fassberg',
    'Lubeck',
    'Laage',
    'Tutow',
    'Peenemunde',
    'Garz',
    'Neubrandenburg',
    'Parchim',
    'Larz',
    'Bornholm',
    'Sturup',
    'Kastrup City',
	'Wismar',
	'Östersjön',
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

bc:loadFromDisk()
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

if zones.redarmycamp.side == 1 then
bc:addConnection("Mahlwinkel", "Red Army Camp")
end
if zones.sammike.side == 1 then
bc:addConnection("Peenemunde", "SAM-Mike")
end
if zones.insurgencycamp.side == 1 then
bc:addConnection("Parchim", "Insurgency Camp")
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
startWarehousePersistence()
local HuntNumber = SplashDamage and math.random(10,20) or math.random(8,16)
local AirHuntNumber = math.random(4,8)
bc:initHunter(HuntNumber, AirHuntNumber)
SCHEDULER:New(nil, function() bc:_buildHunterBaseList() end, {}, 1)

SCHEDULER:New(nil, function() spawnAwacs(1,nil,10) end, {}, 3)
SCHEDULER:New(nil, function() spawnAwacs(2,nil,10) end, {}, 4)

AWACS_CFG = {
    [1] = { alt=30000, speed=350, hdg=270, leg=15, sep=100 }, -- red
    [2] = { alt=30000, speed=350, hdg=270, leg=15, sep=60 }   -- blue
}

GlobalSettings.autoSuspendNmBlue = 80   		-- suspend blue zones deeper than this nm
GlobalSettings.autoSuspendNmRed = 110   		-- suspend red zones deeper than this nm

evc = EventCommander:new({ decissionFrequency=10*60, decissionVariance=10*60, skipChance = 10, strikeFrequency=5*60})
mc = MissionCommander:new({side = 2, battleCommander = bc, checkFrequency = 60})

DynamicHybridConfig = DynamicHybridConfig or {
	enabled = true,
	runOnce = true,
	enablePatrol = false,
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
	log = true,
}
bc:startDynamicHybridFiller(DynamicHybridConfig)

redDirector = Director:new({ battleCommander = bc, side = coalition.side.RED, config = { log = false } })
redDirector:init()
blueDirector = Director:new({ battleCommander = bc, side = coalition.side.BLUE, config = { log = false } })
blueDirector:init()

if RedReactiveConfig.enabled then
	bc:startRedReactiveCounterpressure(RedReactiveConfig)
end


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

------------------------------------------------------ EVENT Intercept enemy airstrike --------------------------------------------------------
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
		RegisterGroupTarget(groupName,250,L10N:Get("COLDWAR_TARGET_INTERCEPT_BOMBERS"),'cas')
	end,
})

mc:trackMission({
	title = LTGet("COLDWAR_MISSION_INTERCEPT_AIRSTRIKE_TITLE"),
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
		local msg = LT(T):Get("COLDWAR_MISSION_INTERCEPT_AIRSTRIKE_START")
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
		return LT(T):Get("COLDWAR_MISSION_INTERCEPT_AIRSTRIKE_END")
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

------------------------------------------------------ Defend Missions --------------------------------------------------------
local FRANKFURT_COOLDOWN = 1800
local lastFrankfurtEnd   = -FRANKFURT_COOLDOWN
FrankfurtForce = {
    ['Bindersleben'] = { plane=true,
        ColdWarTechEra and 'Bindersleben-Attack-Frankfurt-Event ColdWar'
                       or 'Bindersleben-Attack-Frankfurt-Event'
    },
    ['Schkeuditz'] = { plane=true,
        ColdWarTechEra and 'Schkeuditz-Frankfurt-Bomber ColdWar'
                       or 'Schkeuditz-Frankfurt-Bomber'
    },
	['Fulda'] = { 'Fulda-attack-frankfurt-event' },
    
}
for i,v in pairs(FrankfurtForce) do
	for _,v2 in ipairs(v) do
		Group.getByName(v2):destroy()
	end
end
local frankfurtAttackEvent = {
	pendingTakeoffs = {},
	id='FrankfurtAttack',
	idleAttackIsActive = function()
		return IsGroupActive('Frankfurt-Infantry-Attack-Group')
	end,
	action = function(event)
		local sources, target = event._launchSources, event._launchTarget
		event._launchSources, event._launchTarget = nil, nil
		local firstOwner
		for _, source in ipairs(sources) do
			source.liveGroups = {}
			local owner = {side=1, zoneCommander=source.zone, idleAttackIsActive=function()
				for _, group in ipairs(source.liveGroups) do if group:isExist() and group:getSize() > 0 then return true end end
				return source.zone.zone == 'Fulda' and event:idleAttackIsActive() or false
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
        local now = timer.getTime()
        if now - lastFrankfurtEnd < FRANKFURT_COOLDOWN then return false end
		if math.random(1,100) < 30 then return false end
		
		local target = bc:getZoneByName('Frankfurt')
		if target.side ~= 2 or (target.suspended and not target._idleSuspended) then return false end
		
		local canAttack = false
		local sources = {}
		for i,v in pairs(FrankfurtForce) do
			local source = bc:getZoneByName(i)
			if source.side == 1 and (not v.plane or not bc:isRunwayPlaneSpawnBlocked(i, now)) then
				sources[#sources+1] = {zone=source, groups=v}
				if not source.suspended or source._idleSuspended then canAttack = true end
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
evc:addEvent(frankfurtAttackEvent)

mc:trackMission({
	title = LTGet("COLDWAR_MISSION_DEFEND_FRANKFURT_TITLE"),
	idleAttackEvent = frankfurtAttackEvent,
	description = LTGet("COLDWAR_MISSION_DEFEND_FRANKFURT_DESC"),
	messageStart = LTGet("COLDWAR_MISSION_DEFEND_FRANKFURT_START"),
	messageEnd = function(T) lastFrankfurtEnd = timer.getTime() return LT(T):Get("COLDWAR_MISSION_DEFEND_FRANKFURT_END") end,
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
		checkEventTakeoffs(frankfurtAttackEvent.pendingTakeoffs)
		for i,v in pairs(FrankfurtForce) do
			for _,v2 in ipairs(v) do
				if Group.getByName(v2) then return true end
			end
		end
		
		return false
	end
})

-----------------------------------------------------------------------------------------------



-- Templin-attack-Neuruppin-Arty
--------------------------------   EVENT Cargo intercept -------------------------------------------
local Cargo_COOLDOWN = 1800
local lastCargo_COOLDOWN   = -Cargo_COOLDOWN
Group.getByName('evt-cargointercept1'):destroy()
Group.getByName('evt-cargointercept2'):destroy()
Group.getByName('evt-cargointercept3'):destroy()
local cargoDieEvent=nil
evc:addEvent({
	id='cargointercept',
	action=function()
		local planes
		local mahlwinkel = bc.indexedZones['Mahlwinkel']
		local hannover = bc.indexedZones['Hannover']
		local peenemunde = bc.indexedZones['Peenemunde']
		if mahlwinkel.side==1 and (not mahlwinkel.suspended or mahlwinkel._idleSuspended) then
			planes={'evt-cargointercept1'}
		elseif hannover.side==1 and (not hannover.suspended or hannover._idleSuspended) then
			planes={'evt-cargointercept2'}
		elseif peenemunde.side==1 and (not peenemunde.suspended or peenemunde._idleSuspended) then
			planes={'evt-cargointercept3'}
		else
			return
		end

		RespawnGroup(planes[1])
		RegisterGroupTarget(planes[1],250,L10N:Get("COLDWAR_TARGET_INTERCEPT_CARGO_PLANE"),'cargointercept')
	end,
	canExecute=function()
        if ActiveMission['cargointercept'] then return false end
        if timer.getTime() - lastCargo_COOLDOWN < Cargo_COOLDOWN then return false end
		if math.random(1,100)<50 then return false end
		if Group.getByName('evt-cargointercept1') then return false end
		if Group.getByName('evt-cargointercept2') then return false end
		if Group.getByName('evt-cargointercept3') then return false end
		return true
	end
})
mc:trackMission({
    title = LTGet("COLDWAR_MISSION_INTERCEPT_CARGO_TITLE"),
    description = function(T)
		if Group.getByName('evt-cargointercept1') then
			return LT(T):Get("COLDWAR_MISSION_INTERCEPT_CARGO_DESC_MAHLWINKEL")
		elseif Group.getByName('evt-cargointercept2') then
			return LT(T):Get("COLDWAR_MISSION_INTERCEPT_CARGO_DESC_HANNOVER")
		elseif Group.getByName('evt-cargointercept3') then
			return LT(T):Get("COLDWAR_MISSION_INTERCEPT_CARGO_DESC_PEENEMUNDE")
		else
			return LT(T):Get("COLDWAR_MISSION_INTERCEPT_CARGO_DESC_INACTIVE")
		end
	end,
    messageStart = LTGet("COLDWAR_MISSION_INTERCEPT_CARGO_START"),
    messageEnd =function(T) lastCargo_COOLDOWN=timer.getTime() return LT(T):Get("COLDWAR_MISSION_INTERCEPT_CARGO_END") end,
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

----------------------------------------------------- End of EVENT Cargo intercept --------------------------------------------------------
local sceneryList = {
  ["KommandantGunter"] = {SCENERY:FindByZoneName("KommandantGunter")},
  ["StrikeTarget1"] = {SCENERY:FindByZoneName("StrikeTarget1")},
  ["NaziReunion"] = {SCENERY:FindByZoneName("NaziReunion")},
  ["HannoverSupply"] = {SCENERY:FindByZoneName("HannoverSupply")},
  ["Striketarget2"] = {SCENERY:FindByZoneName("Striketarget2")},
  ["Striketarget3"] = {SCENERY:FindByZoneName("Striketarget3")},
  ["MahlwinkelWarehouse"] = {SCENERY:FindByZoneName("MahlwinkelWarehouse")},
  ["SamBravoWarehouse"] = {SCENERY:FindByZoneName("SamBravoWarehouse")},
  ["SamCharlieWarehouse"] = {SCENERY:FindByZoneName("SamCharlieWarehouse")},
  ["SamDeltaWarehouse"] = {SCENERY:FindByZoneName("SamDeltaWarehouse")},
  ["SamLimaWarehouse"] = {SCENERY:FindByZoneName("SamLimaWarehouse")},
  ["SamJuliettWarehouse"] = {SCENERY:FindByZoneName("SamJuliettWarehouse")},
  ["AccurateMaps"] = {SCENERY:FindByZoneName("AccurateMaps")},
  ["TotallyCivilian"] = {SCENERY:FindByZoneName("TotallyCivilian")},
  ["ArtilleryAarehouse"] = {SCENERY:FindByZoneName("ArtilleryAarehouse")},
  ["Committee"] = {SCENERY:FindByZoneName("Committee")},
  ["Propaganda"] = {SCENERY:FindByZoneName("Propaganda")},
  ["ParchimSupply"] = {SCENERY:FindByZoneName("ParchimSupply")},
  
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
-------------------------------------------------------- Hannover Supply --------------------------------------------------------
evc:addEvent({
	id = 'HannoverSupply',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['HannoverSupply'][1] or SCENERY:FindByZoneName('HannoverSupply')
		if not tgt then
			trigger.action.outText('HannoverSupply scenery missing',30)
			return
		end
		RegisterScoreTarget('HannoverSupply',tgt,300,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
        local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
        if p then
            missionMarkId = missionMarkId + 1
            trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_HANNOVER_SUPPLY_MARK"),p,2,false,false)
            MissionMarks['HannoverSupply'] = missionMarkId
        end
	end,
	canExecute = function()
		if CustomFlags['HannoverSupply'] then return false end
		if ActiveMission['HannoverSupply'] then return false end
		local hannover = bc:getZoneByName('Hannover')
		if hannover.side ~= 1 or (hannover.suspended and not hannover._idleSuspended) then return false end
		local braunschweig = bc:getZoneByName('Braunschweig')
		if braunschweig.side ~= 2 or (braunschweig.suspended and not braunschweig._idleSuspended) then return false end
		return true
	end

})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_HANNOVER_SUPPLY_TITLE"),
	description = function(T) return LT(T):Format("COLDWAR_MISSION_STRIKE_SUPPLY_STORAGE_DESC", LT(T):Get("COLDWAR_MISSION_HANNOVER_SUPPLY_MARK"), "32 U ND 47006 12542", "N 52°27'39\" E 09°41'30\"", "N 52°27.661' E 09°41.511'", "168 feet", "300") end,
	messageStart = LTGet("COLDWAR_MISSION_HANNOVER_SUPPLY_START"),
	messageEnd = LTGet("COLDWAR_MISSION_HANNOVER_SUPPLY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelScoreTargetMission('HannoverSupply')
	end,
	isActive = function()
	if CustomFlags["HannoverSupply"] then return false end
	if bc:getZoneByName('Hannover').side ~= 1 or (not bc:getZoneByName('SAM-Golf').active and not bc:getZoneByName('SAM-Foxtrot').active) then return false end
    if ActiveMission['HannoverSupply'] then return true end
	  return false
	end,
})

evc:addEvent({
	id = 'ParchimSupply',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['ParchimSupply'][1] or SCENERY:FindByZoneName('ParchimSupply')
		if not tgt then
			trigger.action.outText('ParchimSupply scenery missing',30)
			return
		end
		RegisterScoreTarget('ParchimSupply',tgt,300,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
        local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
        if p then
            missionMarkId = missionMarkId + 1
            trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_PARCHIM_SUPPLY_MARK"),p,2,false,false)
            MissionMarks['ParchimSupply'] = missionMarkId
        end
	end,
	canExecute = function()
		if CustomFlags['ParchimSupply'] then return false end
		if ActiveMission['ParchimSupply'] then return false end
		if bc:getZoneByName('Parchim').side ~= 1 or not bc:getZoneByName('SAM-Kilo').active then return false end
		if bc:getZoneByName('Neuruppin').side ~= 2 and bc:getZoneByName('Tutow').side ~= 2 and bc:getZoneByName('Mahlwinkel').side ~= 2 then return false end
		return true
	end

})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_PARCHIM_SUPPLY_TITLE"),
	description = function(T) return LT(T):Format("COLDWAR_MISSION_STRIKE_SUPPLY_STORAGE_DESC", LT(T):Get("COLDWAR_MISSION_PARCHIM_SUPPLY_MARK"), "32 U PE 86978 23248", "N 53°25'30\" E 11°48'51\"", "N 53°25.504' E 11°48.850'", "175 feet", "300") end,
	messageStart = LTGet("COLDWAR_MISSION_PARCHIM_SUPPLY_START"),
	messageEnd = LTGet("COLDWAR_MISSION_PARCHIM_SUPPLY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelScoreTargetMission('ParchimSupply')
	end,
	isActive = function()
	if CustomFlags["ParchimSupply"] then return false end
	if bc:getZoneByName('Parchim').side ~= 1 or (not bc:getZoneByName('SAM-Kilo').active) then return false end
    if ActiveMission['ParchimSupply'] then return true end
	  return false
	end,
})


mc:trackMission({
	title = LTGet("COLDWAR_MISSION_MAHLWINKEL_ASSAULT_TITLE"),
	description = LTGet("COLDWAR_MISSION_MAHLWINKEL_ASSAULT_DESC"),
	messageStart = LTGet("COLDWAR_MISSION_MAHLWINKEL_ASSAULT_START"),
	messageEnd = LTGet("COLDWAR_MISSION_MAHLWINKEL_ASSAULT_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "WarningSound.ogg")
        end
    end,
	endAction = function()
	bc:cancelGroupTargetMission('Mahlwinkel-arty-Attack-Group')
	trigger.action.outSoundForCoalition(2, "ding.ogg")
	trigger.action.outTextForCoalition(2,L10N:Get("COLDWAR_EVENT_RED_ARMY_CAMP_INTEL"),30)
	zones.redarmycamp:AwakenZoneAndUpgrade()
	bc:addConnection("Mahlwinkel", "Red Army Camp")
	bc:buildConnectionMap()
	bc:RefreshConnectionsLines("Mahlwinkel")
	end,
	isActive = function()
		checkEventTakeoffs(mahlwinkelTakeoffs)
		if CustomFlags["Mahlwinkel-arty-Attack-Group"] then return false end
		if not ActiveMission["Mahlwinkel-arty-Attack-Group"] then return false end
		if Group.getByName("Mahlwinkel-arty-Attack-Group") then return true end
		ActiveMission["Mahlwinkel-arty-Attack-Group"] = nil
		return false
	end,
})

--         
--Mahlwinkel-arty-Attack-Group
-------------------------------------------------- End of Hannover Supply ----------------------------------------------------
--------------------------------------------------  MahlWinkel Warehouse ----------------------------------------------------
evc:addEvent({
	id = 'MahlwinkelWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['MahlwinkelWarehouse'][1] or SCENERY:FindByZoneName('MahlwinkelWarehouse')
		if not tgt then
			trigger.action.outText('MahlwinkelWarehouse scenery missing',30)
			return
		end
		RegisterScoreTarget('MahlwinkelWarehouse',tgt,300,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
        local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
        if p then
            missionMarkId = missionMarkId + 1
            trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_MAHLWINKEL_WAREHOUSE_MARK"),p,2,false,false)
            MissionMarks['MahlwinkelWarehouse'] = missionMarkId
        end
	end,
	canExecute = function()
		if CustomFlags['MahlwinkelWarehouse'] then return false end
		if ActiveMission['MahlwinkelWarehouse'] then return false end
		if bc:getZoneByName('Zerbst').side ~= 2 then return false end
		if bc:getZoneByName('Mahlwinkel').side ~= 1 then return false end
		if not bc:getZoneByName('SAM-Echo').active then return false end
		return true
	end

})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_MAHLWINKEL_WAREHOUSE_TITLE"),
	description = function(T) return LT(T):Format("COLDWAR_MISSION_STRIKE_SUPPLY_STORAGE_DESC", LT(T):Get("COLDWAR_MISSION_MAHLWINKEL_WAREHOUSE_MARK"), "32 U PD 91653 07258", "N 52°22'55\" E 11°48'57\"", "N 52°22.919' E 11°48.962'", "159 feet", "300") end,
	messageStart = LTGet("COLDWAR_MISSION_MAHLWINKEL_WAREHOUSE_START"),
	messageEnd = LTGet("COLDWAR_MISSION_MAHLWINKEL_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelScoreTargetMission('MahlwinkelWarehouse')
	end,
	isActive = function()
	if CustomFlags["MahlwinkelWarehouse"] then return false end
	if bc:getZoneByName('Mahlwinkel').side ~= 1 or (not bc:getZoneByName('SAM-Echo').active) then return false end
    if ActiveMission['MahlwinkelWarehouse'] then return true end
	  return false
	end,
})
------------------------------------------------------ End of Mahlwinkel Warehouse ----------------------------------------------------
--------------------------------------------------  Sam Bravo Warehouse ----------------------------------------------------
evc:addEvent({
	id = 'SamBravoWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['SamBravoWarehouse'][1] or SCENERY:FindByZoneName('SamBravoWarehouse')
		if not tgt then
			trigger.action.outText('SamBravoWarehouse scenery missing',30)
			return
		end
		RegisterScoreTarget('SamBravoWarehouse',tgt,300,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
        local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
        if p then
            missionMarkId = missionMarkId + 1
            trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_SAM_BRAVO_WAREHOUSE_MARK"),p,2,false,false)
            MissionMarks['SamBravoWarehouse'] = missionMarkId
        end
	end,
	canExecute = function()
		if CustomFlags['SamBravoWarehouse'] then return false end
		if ActiveMission['SamBravoWarehouse'] then return false end
		if bc:getZoneByName('Airracing Frankfurt').side ~= 2 and bc:getZoneByName('Giebelstadt').side ~= 2 then return false end
		if bc:getZoneByName('Gelnhausen').side ~= 1 then return false end
		if bc:getZoneByName('SAM-Bravo').side ~= 1 then return false end
		return true
	end

})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_SAM_BRAVO_WAREHOUSE_TITLE"),
	description = function(T) return LT(T):Format("COLDWAR_MISSION_STRIKE_SINGLE_SAM_WAREHOUSE_DESC", LT(T):Get("COLDWAR_MISSION_SAM_BRAVO_WAREHOUSE_MARK"), "SAM-Bravo", "32 U NA 12261 60819", "N 50°11'57\" E 9°10'18\"", "N 50°11.966' E 9°10.308'", "417 feet", "300") end,
	messageStart = LTGet("COLDWAR_MISSION_SAM_BRAVO_WAREHOUSE_START"),
	messageEnd = LTGet("COLDWAR_MISSION_SAM_BRAVO_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelScoreTargetMission('SamBravoWarehouse')
	end,
	isActive = function()
	if CustomFlags["SamBravoWarehouse"] then return false end
	if bc:getZoneByName('Gelnhausen').side ~= 1 or bc:getZoneByName('SAM-Bravo').side ~= 1 then return false end
    if ActiveMission['SamBravoWarehouse'] then return true end
	  return false
	end,
})
------------------------------------------------------ End of Sam Bravo Warehouse ----------------------------------------------------
--------------------------------------------------  Sam Charlie Warehouse ----------------------------------------------------
evc:addEvent({
	id = 'SamCharlieWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['SamCharlieWarehouse'][1] or SCENERY:FindByZoneName('SamCharlieWarehouse')
		if not tgt then
			trigger.action.outText('SamCharlieWarehouse scenery missing',30)
			return
		end
		RegisterScoreTarget('SamCharlieWarehouse',tgt,300,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
        local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
        if p then
            missionMarkId = missionMarkId + 1
            trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_SAM_CHARLIE_WAREHOUSE_MARK"),p,2,false,false)
            MissionMarks['SamCharlieWarehouse'] = missionMarkId
        end
	end,
	canExecute = function()
		if CustomFlags['SamCharlieWarehouse'] then return false end
		if ActiveMission['SamCharlieWarehouse'] then return false end
		if bc:getZoneByName('Gelnhausen').side ~= 2 then return false end
		if bc:getZoneByName('Salzungen FARP').side ~= 1 then return false end
		if bc:getZoneByName('SAM-Charlie').side ~= 1 then return false end
		return true
	end

})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_SAM_CHARLIE_WAREHOUSE_TITLE"),
	description = function(T) return LT(T):Format("COLDWAR_MISSION_STRIKE_SINGLE_SAM_WAREHOUSE_DESC", LT(T):Get("COLDWAR_MISSION_SAM_CHARLIE_WAREHOUSE_MARK"), "SAM-Charlie", "32 U NB 85720 29427", "N 50°48'36\" E 10°13'00\"", "N 50°48.613' E 10°13.000'", "843 feet", "300") end,
	messageStart = LTGet("COLDWAR_MISSION_SAM_CHARLIE_WAREHOUSE_START"),
	messageEnd = LTGet("COLDWAR_MISSION_SAM_CHARLIE_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelScoreTargetMission('SamCharlieWarehouse')
	end,
	isActive = function()
	if CustomFlags["SamCharlieWarehouse"] then return false end
	if bc:getZoneByName('Salzungen FARP').side ~= 1 or bc:getZoneByName('SAM-Charlie').side ~= 1 then return false end
    if ActiveMission['SamCharlieWarehouse'] then return true end
	  return false
	end,
})
------------------------------------------------------ End of Sam Charlie Warehouse ----------------------------------------------------
--------------------------------------------------  Sam Delta Warehouse ----------------------------------------------------
evc:addEvent({
	id = 'SamDeltaWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['SamDeltaWarehouse'][1] or SCENERY:FindByZoneName('SamDeltaWarehouse')
		if not tgt then
			trigger.action.outText('SamDeltaWarehouse scenery missing',30)
			return
		end
		RegisterScoreTarget('SamDeltaWarehouse',tgt,300,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
        local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
        if p then
            missionMarkId = missionMarkId + 1
            trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_SAM_DELTA_WAREHOUSE_MARK"),p,2,false,false)
            MissionMarks['SamDeltaWarehouse'] = missionMarkId
        end
	end,
	canExecute = function()
		if CustomFlags['SamDeltaWarehouse'] then return false end
		if ActiveMission['SamDeltaWarehouse'] then return false end
		if bc:getZoneByName('Bindersleben').side ~= 2 then return false end
		if bc:getZoneByName('Schkeuditz').side ~= 1 then return false end
		if bc:getZoneByName('SAM-Delta').side ~= 1 then return false end
		return true
	end

})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_SAM_DELTA_WAREHOUSE_TITLE"),
	description = function(T) return LT(T):Format("COLDWAR_MISSION_STRIKE_SINGLE_SAM_WAREHOUSE_DESC", LT(T):Get("COLDWAR_MISSION_SAM_DELTA_WAREHOUSE_MARK"), "SAM-Delta", "33 U UT 07405 00320", "N 51°25'16\" E 12°13'47\"", "N 51°25.279' E 12°13.793'", "421 feet", "300") end,
	messageStart = LTGet("COLDWAR_MISSION_SAM_DELTA_WAREHOUSE_START"),
	messageEnd = LTGet("COLDWAR_MISSION_SAM_DELTA_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelScoreTargetMission('SamDeltaWarehouse')
	end,
	isActive = function()
	if CustomFlags["SamDeltaWarehouse"] then return false end
	if bc:getZoneByName('Schkeuditz').side ~= 1 or bc:getZoneByName('SAM-Delta').side ~= 1 then return false end
    if ActiveMission['SamDeltaWarehouse'] then return true end
	  return false
	end,
})
------------------------------------------------------ End of Sam Delta Warehouse ----------------------------------------------------
--------------------------------------------------  Sam Lima Warehouse ----------------------------------------------------
evc:addEvent({
	id = 'SamLimaWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['SamLimaWarehouse'][1] or SCENERY:FindByZoneName('SamLimaWarehouse')
		if not tgt then
			trigger.action.outText('SamLimaWarehouse scenery missing',30)
			return
		end
		RegisterScoreTarget('SamLimaWarehouse',tgt,300,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
        local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
        if p then
            missionMarkId = missionMarkId + 1
            trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_SAM_LIMA_WAREHOUSE_MARK"),p,2,false,false)
            MissionMarks['SamLimaWarehouse'] = missionMarkId
        end
	end,
	canExecute = function()
		if CustomFlags['SamLimaWarehouse'] then return false end
		if ActiveMission['SamLimaWarehouse'] then return false end
		if bc:getZoneByName('Parchim').side ~= 2 and bc:getZoneByName('Lubeck').side ~= 2 and bc:getZoneByName('Larz').side ~= 2 and bc:getZoneByName('Wismar').side ~= 2 then return false end
		if bc:getZoneByName('Laage').side ~= 1 then return false end
		if bc:getZoneByName('SAM-Lima').side ~= 1 then return false end
		return true
	end

})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_SAM_LIMA_WAREHOUSE_TITLE"),
	description = function(T) return LT(T):Format("COLDWAR_MISSION_STRIKE_SINGLE_SAM_WAREHOUSE_DESC", LT(T):Get("COLDWAR_MISSION_SAM_LIMA_WAREHOUSE_MARK"), "SAM-Lima", "33 U UV 22906 78826", "N 53°55'39\" E 12°18'09\"", "N 53°55.650' E 12°18.162'", "115 feet", "300") end,
	messageStart = LTGet("COLDWAR_MISSION_SAM_LIMA_WAREHOUSE_START"),
	messageEnd = LTGet("COLDWAR_MISSION_SAM_LIMA_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelScoreTargetMission('SamLimaWarehouse')
	end,
	isActive = function()
	if CustomFlags["SamLimaWarehouse"] then return false end
	if bc:getZoneByName('Laage').side ~= 1 or bc:getZoneByName('SAM-Lima').side ~= 1 then return false end
    if ActiveMission['SamLimaWarehouse'] then return true end
	  return false
	end,
})
------------------------------------------------------ End of Sam Lima Warehouse ----------------------------------------------------
--------------------------------------------------  Sam Juliett Warehouse ----------------------------------------------------
evc:addEvent({
	id = 'SamJuliettWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['SamJuliettWarehouse'][1] or SCENERY:FindByZoneName('SamJuliettWarehouse')
		if not tgt then
			trigger.action.outText('SamJuliettWarehouse scenery missing',30)
			return
		end
		RegisterScoreTarget('SamJuliettWarehouse',tgt,300,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
        local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
        if p then
            missionMarkId = missionMarkId + 1
            trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_SAM_JULIETT_WAREHOUSE_MARK"),p,2,false,false)
            MissionMarks['SamJuliettWarehouse'] = missionMarkId
        end
	end,
	canExecute = function()
		if CustomFlags['SamJuliettWarehouse'] then return false end
		if ActiveMission['SamJuliettWarehouse'] then return false end
		if bc:getZoneByName('Mahlwinkel').side ~= 2 and bc:getZoneByName('Tegel').side ~= 2 then return false end
		if bc:getZoneByName('Neuruppin').side ~= 1 then return false end
		if bc:getZoneByName('SAM-Juliett').side ~= 1 then return false end
		return true
	end

})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_SAM_JULIETT_WAREHOUSE_TITLE"),
	description = function(T) return LT(T):Format("COLDWAR_MISSION_STRIKE_SINGLE_SAM_WAREHOUSE_DESC", LT(T):Get("COLDWAR_MISSION_SAM_JULIETT_WAREHOUSE_MARK"), "SAM-Juliett", "33 U UU 52592 67038", "N 52°55'57\" E 12°48'24\"", "N 52°55.963' E 12°48.406'", "148 feet", "300") end,
	messageStart = LTGet("COLDWAR_MISSION_SAM_JULIETT_WAREHOUSE_START"),
	messageEnd = LTGet("COLDWAR_MISSION_SAM_JULIETT_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelScoreTargetMission('SamJuliettWarehouse')
	end,
	isActive = function()
	if CustomFlags["SamJuliettWarehouse"] then return false end
	if bc:getZoneByName('Neuruppin').side ~= 1 or bc:getZoneByName('SAM-Juliett').side ~= 1 then return false end
    if ActiveMission['SamJuliettWarehouse'] then return true end
	  return false
	end,
})
------------------------------------------------------ End of Sam Juliett Warehouse ----------------------------------------------------
------------------------------------------------------- Accurate Maps --------------------------------------------------------
evc:addEvent({
	id = 'AccurateMaps',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['AccurateMaps'][1] or SCENERY:FindByZoneName('AccurateMaps')
		if not tgt then
			trigger.action.outText('AccurateMaps scenery missing',30)
			return
		end
		RegisterScoreTarget('AccurateMaps',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
        local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
        if p then
            missionMarkId = missionMarkId + 1
            trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_ACCURATE_MAPS_MARK"),p,2,false,false)
            MissionMarks['AccurateMaps'] = missionMarkId
        end
	end,
	canExecute = function()
		if CustomFlags['AccurateMaps'] then return false end
		if ActiveMission['AccurateMaps'] then return false end
		if bc:getZoneByName('Walldorf FARP').side ~= 2 then return false end
		return true
	end
})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_ACCURATE_MAPS_TITLE"),
	description = LTGet("COLDWAR_MISSION_ACCURATE_MAPS_DESC"),
	messageStart = LTGet("COLDWAR_MISSION_ACCURATE_MAPS_START"),
	messageEnd = LTGet("COLDWAR_MISSION_ACCURATE_MAPS_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelScoreTargetMission('AccurateMaps')
	end,
	isActive = function()
	if CustomFlags["AccurateMaps"] then return false end
	if bc:getZoneByName('Walldorf FARP').side ~= 2 then return false end
    if ActiveMission['AccurateMaps'] then return true end
	  return false
	end,
})
------------------------------------------------------- End Accurate Maps --------------------------------------------------------
------------------------------------------------------- Totally Civilian --------------------------------------------------------
evc:addEvent({
	id = 'TotallyCivilian',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['TotallyCivilian'][1] or SCENERY:FindByZoneName('TotallyCivilian')
		if not tgt then
			trigger.action.outText('TotallyCivilian scenery missing',30)
			return
		end
		RegisterScoreTarget('TotallyCivilian',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
        local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
        if p then
            missionMarkId = missionMarkId + 1
            trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_TOTALLY_CIVILIAN_MARK"),p,2,false,false)
            MissionMarks['TotallyCivilian'] = missionMarkId
        end
	end,
	canExecute = function()
		if CustomFlags['TotallyCivilian'] then return false end
		if ActiveMission['TotallyCivilian'] then return false end
		if bc:getZoneByName('Mahlwinkel').side ~= 2 then return false end
		return true
	end
})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_TOTALLY_CIVILIAN_TITLE"),
	description = LTGet("COLDWAR_MISSION_TOTALLY_CIVILIAN_DESC"),
	messageStart = LTGet("COLDWAR_MISSION_TOTALLY_CIVILIAN_START"),
	messageEnd = LTGet("COLDWAR_MISSION_TOTALLY_CIVILIAN_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelScoreTargetMission('TotallyCivilian')
	end,
	isActive = function()
	if CustomFlags["TotallyCivilian"] then return false end
    if ActiveMission['TotallyCivilian'] then return true end
	  return false
	end,
})
------------------------------------------------------- End Totally Civilian --------------------------------------------------------
------------------------------------------------------- Peaceful Artillery --------------------------------------------------------
evc:addEvent({
	id = 'ArtilleryAarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['ArtilleryAarehouse'][1] or SCENERY:FindByZoneName('ArtilleryAarehouse')
		if not tgt then
			trigger.action.outText('ArtilleryAarehouse scenery missing',30)
			return
		end
		RegisterScoreTarget('ArtilleryAarehouse',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
        local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
        if p then
            missionMarkId = missionMarkId + 1
            trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_PEACEFUL_ARTILLERY_MARK"),p,2,false,false)
            MissionMarks['ArtilleryAarehouse'] = missionMarkId
        end
	end,
	canExecute = function()
		if CustomFlags['ArtilleryAarehouse'] then return false end
		if ActiveMission['ArtilleryAarehouse'] then return false end
		if bc:getZoneByName('Hahn').side ~= 2 then return false end
		return true
	end
})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_PEACEFUL_ARTILLERY_TITLE"),
	description = LTGet("COLDWAR_MISSION_PEACEFUL_ARTILLERY_DESC"),
	messageStart = LTGet("COLDWAR_MISSION_PEACEFUL_ARTILLERY_START"),
	messageEnd = LTGet("COLDWAR_MISSION_PEACEFUL_ARTILLERY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelScoreTargetMission('ArtilleryAarehouse')
	end,
	isActive = function()
	if CustomFlags["ArtilleryAarehouse"] then return false end
    if ActiveMission['ArtilleryAarehouse'] then return true end
	  return false
	end,
})
------------------------------------------------------- End Peaceful Artillery --------------------------------------------------------
------------------------------------------------------- Committee --------------------------------------------------------
evc:addEvent({
	id = 'Committee',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['Committee'][1] or SCENERY:FindByZoneName('Committee')
		if not tgt then
			trigger.action.outText('Committee scenery missing',30)
			return
		end
		RegisterScoreTarget('Committee',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
        local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
        if p then
            missionMarkId = missionMarkId + 1
            trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_COMMITTEE_MARK"),p,2,false,false)
            MissionMarks['Committee'] = missionMarkId
        end
	end,
	canExecute = function()
		if CustomFlags['Committee'] then return false end
		if ActiveMission['Committee'] then return false end
		if bc:getZoneByName('Fassberg').side ~= 2 and bc:getZoneByName('Wismar').side ~= 2 then return false end
		return true
	end
})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_COMMITTEE_TITLE"),
	description = LTGet("COLDWAR_MISSION_COMMITTEE_DESC"),
	messageStart = LTGet("COLDWAR_MISSION_COMMITTEE_START"),
	messageEnd = LTGet("COLDWAR_MISSION_COMMITTEE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelScoreTargetMission('Committee')
	end,
	isActive = function()
	if CustomFlags["Committee"] then return false end
    if ActiveMission['Committee'] then return true end
	  return false
	end,
})
------------------------------------------------------- End Committee --------------------------------------------------------
------------------------------------------------------- Morale Enhancement Vehicle --------------------------------------------------------
Group.getByName('MoraleTruck'):destroy()
evc:addEvent({
	id = 'MoraleTruck',
	StrikeMission = true,
	action = function()
		RespawnGroup('MoraleTruck')
        RegisterGroupTarget('MoraleTruck',500,L10N:Get("COLDWAR_TARGET_MORALE_TRUCK"),'MoraleTruck',true)
	end,
	canExecute = function()
		if CustomFlags['MoraleTruck'] then return false end
		if ActiveMission['MoraleTruck'] then return false end
		if IsGroupActive('MoraleTruck') then return false end
		if bc:getZoneByName('Bindersleben').side ~= 2 then return false end
		return true
	end
})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_MORALE_TRUCK_TITLE"),
	description = LTGet("COLDWAR_MISSION_MORALE_TRUCK_DESC"),
	messageStart = LTGet("COLDWAR_MISSION_MORALE_TRUCK_START"),
	messageEnd = LTGet("COLDWAR_MISSION_MORALE_TRUCK_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('MoraleTruck')
	end,
	isActive = function()
		if CustomFlags["MoraleTruck"] then return false end
        if not ActiveMission['MoraleTruck'] then return false end
        if Group.getByName('MoraleTruck') then return true end
        ActiveMission['MoraleTruck'] = nil
        CustomFlags["MoraleTruck"] = true
		return false
	end
})
------------------------------------------------------- End Morale Enhancement Vehicle --------------------------------------------------------
------------------------------------------------------- Colonel Clipboard --------------------------------------------------------
Group.getByName('ColonelClipboard'):destroy()
Group.getByName('ColonelClipboardManpadGroup'):destroy()
evc:addEvent({
	id = 'ColonelClipboard',
	StrikeMission = true,
	action = function()
		RespawnGroup('ColonelClipboard')
		if isRedTemplateEnabled("MANPAD") then
			RespawnGroup('ColonelClipboardManpadGroup')
		end
        RegisterGroupTarget('ColonelClipboard',500,L10N:Get("COLDWAR_TARGET_COLONEL_CLIPBOARD"),'ColonelClipboard',true)
	end,
	canExecute = function()
		if CustomFlags['ColonelClipboard'] then return false end
		if ActiveMission['ColonelClipboard'] then return false end
		if IsGroupActive('ColonelClipboard') then return false end
		if bc:getZoneByName('Wundsdorf FARP').side ~= 2 then return false end
		return true
	end
})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_COLONEL_CLIPBOARD_TITLE"),
	description = LTGet("COLDWAR_MISSION_COLONEL_CLIPBOARD_DESC"),
	messageStart = LTGet("COLDWAR_MISSION_COLONEL_CLIPBOARD_START"),
	messageEnd = LTGet("COLDWAR_MISSION_COLONEL_CLIPBOARD_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('ColonelClipboard')
	end,
	isActive = function()
		if CustomFlags["ColonelClipboard"] then return false end
        if not ActiveMission['ColonelClipboard'] then return false end
        if Group.getByName('ColonelClipboard') then return true end
        ActiveMission['ColonelClipboard'] = nil
        CustomFlags["ColonelClipboard"] = true
		return false
	end
})
------------------------------------------------------- End Colonel Clipboard --------------------------------------------------------
------------------------------------------------------- Nazi reunion --------------------------------------------------------
evc:addEvent({
	id = 'NaziReunion',
	StrikeMission = true,
	action = function()
		ActiveMission['NaziReunion'] = true
		RespawnGroup('NaziGroup')
		local tgt = sceneryList['NaziReunion'][1] or SCENERY:FindByZoneName('NaziReunion')
		if not tgt then
			trigger.action.outText('NaziReunion scenery missing',30)
			return
		end
		RegisterScoreTarget('NaziReunion',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_NAZI_REUNION_MARK"),p,2,false,false)
			MissionMarks['NaziReunion'] = missionMarkId
		end
	end,
	canExecute = function()
		if CustomFlags['NaziReunion'] then return false end
		if ActiveMission['NaziReunion'] then return false end
		if bc:getZoneByName('Bremen').side ~= 2 then return false end
		return true
	end
})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_NAZI_REUNION_TITLE"),
	description = LTGet("COLDWAR_MISSION_NAZI_REUNION_DESC"),
	messageStart = LTGet("COLDWAR_MISSION_NAZI_REUNION_START"),
	messageEnd = LTGet("COLDWAR_MISSION_NAZI_REUNION_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelScoreTargetMission('NaziReunion')
	end,
	isActive = function()
	if CustomFlags["NaziReunion"] then return false end
    if ActiveMission['NaziReunion'] then return true end
	  return false
	end,
})
--------------------------------------------- End Nazi reunion ---------------------------------------------------

------------------------------------------------------- Striketarget2 --------------------------------------------------------
evc:addEvent({
	id = 'Striketarget2',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['Striketarget2'][1] or SCENERY:FindByZoneName('Striketarget2')
		if not tgt then
			trigger.action.outText('Striketarget2 scenery missing',30)
			return
		end
		RegisterScoreTarget('Striketarget2',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
        local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
        if p then
            missionMarkId = missionMarkId + 1
            trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_KILL_COMMANDER_MARK"),p,2,false,false)
            MissionMarks['Striketarget2'] = missionMarkId
        end
	end,
	canExecute = function()
		if CustomFlags['Striketarget2'] then return false end
		if ActiveMission['Striketarget2'] then return false end
		if bc:getZoneByName('Hahn').side ~= 2 then return false end
		return true
	end
})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_KILL_COMMANDER_TITLE"),
	description = LTGet("COLDWAR_MISSION_KILL_COMMANDER_DESC"),
	messageStart = LTGet("COLDWAR_MISSION_KILL_COMMANDER_START"),
	messageEnd = LTGet("COLDWAR_MISSION_KILL_COMMANDER_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
	if CustomFlags["Striketarget2"] then return false end
    if ActiveMission['Striketarget2'] then return true end
	  return false
	end,
})
--------------------------------------------- End striketarget2 ---------------------------------------------------
--------------------------------------------- striketarget3 ---------------------------------------------------
evc:addEvent({
	id = 'Striketarget3',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['Striketarget3'][1] or SCENERY:FindByZoneName('Striketarget3')
		if not tgt then
			trigger.action.outText('Striketarget3 scenery missing',30)
			return
		end
		RegisterScoreTarget('Striketarget3',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
        local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
        if p then
            missionMarkId = missionMarkId + 1
            trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_KILL_GENERAL_MARK"),p,2,false,false)
            MissionMarks['Striketarget3'] = missionMarkId
        end
		RespawnGroup('Red SAM AAA 7 Fixed')
	end,
	canExecute = function()
		if CustomFlags['Striketarget3'] then return false end
		if ActiveMission['Striketarget3'] then return false end
		if bc:getZoneByName('Altes Lager').side ~= 2 or bc:getZoneByName('Schkeuditz').side ~= 2 then return false end
		return true
	end
})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_KILL_GENERAL_TITLE"),
	description = LTGet("COLDWAR_MISSION_KILL_GENERAL_DESC"),
	messageStart = LTGet("COLDWAR_MISSION_KILL_GENERAL_START"),
	messageEnd = LTGet("COLDWAR_MISSION_KILL_GENERAL_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
	if CustomFlags["Striketarget3"] then return false end
    if ActiveMission['Striketarget3'] then return true end
	  return false
	end,
})


------------------------------------------ Kill Kommandant Günter ------------------------------------------------
Group.getByName('KommandantGunter'):destroy()
evc:addEvent({
	id = 'kommandantgunter',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['KommandantGunter'][1] or SCENERY:FindByZoneName('KommandantGunter')
		if not tgt then
			trigger.action.outText('KommandantGunter scenery missing',30)
			return
		end
		RespawnGroup('KommandantGunter')
        RegisterScoreTarget('KommandantGunter',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_KILL_GUNTER_MARK"),p,2,false,false)
			MissionMarks['KommandantGunter'] = missionMarkId
		end
	end,
	canExecute = function()
		if CustomFlags['KommandantGunter'] then return false end
		if ActiveMission['KommandantGunter'] then return false end
		local mahlwinkel = bc:getZoneByName('Mahlwinkel')
		if mahlwinkel.side ~= 2 or (mahlwinkel.suspended and not mahlwinkel._idleSuspended) then return false end
		return true
	end
})

mc:trackMission({
	title = LTGet("COLDWAR_MISSION_KILL_GUNTER_TITLE"),
	description = LTGet("COLDWAR_MISSION_KILL_GUNTER_DESC"),
	messageStart = LTGet("COLDWAR_MISSION_KILL_GUNTER_START"),
	messageEnd = LTGet("COLDWAR_MISSION_KILL_GUNTER_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelScoreTargetMission('KommandantGunter')
	end,
	isActive = function()
		if CustomFlags["KommandantGunter"] then return false end
        if not ActiveMission['KommandantGunter'] then return false end
        if Group.getByName('KommandantGunter') then return true end
        ActiveMission['KommandantGunter'] = nil
		return false
	end
})
------------------------------------- End Kill Kommandant Günter -----------------------------------------
----------------------------------- Strike enemy communication tower -------------------------------------
evc:addEvent({
	id = 'StrikeTarget1',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['StrikeTarget1'][1] or SCENERY:FindByZoneName('StrikeTarget1')
		if not tgt then
			trigger.action.outText('StrikeTarget1 scenery missing',30)
			return
		end
		RegisterScoreTarget('StrikeTarget1',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
        local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
        if p then
            missionMarkId = missionMarkId + 1
            trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_COMMS_TOWER_MARK"),p,2,false,false)
            MissionMarks['StrikeTarget1'] = missionMarkId
        end
	end,
	canExecute = function()
		if CustomFlags['StrikeTarget1'] then return false end
		if ActiveMission['StrikeTarget1'] then return false end
		if bc:getZoneByName('Fritzlar').side ~= 2 or bc:getZoneByName('Hannover').side ~= 2 then return false end
		return true
	end
})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_COMMS_TOWER_TITLE"),
	description = LTGet("COLDWAR_MISSION_COMMS_TOWER_DESC"),
	messageStart = LTGet("COLDWAR_MISSION_COMMS_TOWER_START"),
	messageEnd = LTGet("COLDWAR_MISSION_COMMS_TOWER_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
	if CustomFlags["StrikeTarget1"] then return false end
    if ActiveMission['StrikeTarget1'] then return true end
	  return false
	end,
})

------------------------------------- End Strike enemy communication tower -----------------------------------------
-------------------------------------  Propaganda Broadcast Center -----------------------------------------
evc:addEvent({
	id = 'Propaganda',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['Propaganda'][1] or SCENERY:FindByZoneName('Propaganda')
		if not tgt then
			trigger.action.outText('Propaganda scenery missing',30)
			return
		end
		RegisterScoreTarget('Propaganda',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
        local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
        if p then
            missionMarkId = missionMarkId + 1
            trigger.action.markToCoalition(missionMarkId,L10N:Get("COLDWAR_MISSION_PROPAGANDA_MARK"),p,2,false,false)
            MissionMarks['Propaganda'] = missionMarkId
        end
	end,
	canExecute = function()
		if CustomFlags['Propaganda'] then return false end
		if ActiveMission['Propaganda'] then return false end
		if bc:getZoneByName('Zerbst').side ~= 2 or bc:getZoneByName('Neuruppin').side ~= 2 then return false end
		return true
	end
})
mc:trackMission({
	title = LTGet("COLDWAR_MISSION_PROPAGANDA_TITLE"),
	description = LTGet("COLDWAR_MISSION_PROPAGANDA_DESC"),
	messageStart = LTGet("COLDWAR_MISSION_PROPAGANDA_START"),
	messageEnd = LTGet("COLDWAR_MISSION_PROPAGANDA_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
	if CustomFlags["Propaganda"] then return false end
    if ActiveMission['Propaganda'] then return true end
	  return false
	end,
})
Group.getByName('EnemScuds'):destroy()
local germanyScudEvent = {
	id='scuds',
	StrikeMission = true,
	action = function(event)
		RespawnGroup('EnemScuds')
        RegisterGroupTarget('EnemScuds',250,L10N:Get("COLDWAR_TARGET_DESTROY_SCUDS"),'ScudsIsDestroyed',true)

		timer.scheduleFunction(function()
			if IsGroupActive('EnemScuds') then
                local scudGrp = GROUP:FindByName('EnemScuds')
                local _,_,_,_,missilesLeft = scudGrp:GetAmmunition()
                 if missilesLeft == 0 then return timer.getTime() + (45*60) end
				local tgts={'Frankfurt','Giebelstadt','Walldurn FARP','Walldorf FARP','Bad Durkheim','Ramstein','Hahn','Gelnhausen'}
				local valid={}
				for _,v in ipairs(tgts) do
					local zone = bc:getZoneByName(v)
					if zone.side == 2 and (not zone.suspended or zone._idleSuspended) then valid[#valid+1]=zone end
				end
				if #valid==0 then return timer.getTime()+(10*60) end

				local choice=valid[math.random(1,#valid)]
				local nativeLauncher = scudGrp:GetDCSObject()
				local owner = {side=1, idleAttackIsActive=function()
					return nativeLauncher:isExist() and nativeLauncher:getSize() > 0
				end}
				mc:launchIdleAttack(event, owner, choice, function()
					if not nativeLauncher:isExist() or nativeLauncher:getSize() == 0 then return false end
					if bc:_fireAtResolvedZone(choice, nativeLauncher, false, 8) then return false end
					choice._idleAttackHold = true
				trigger.action.outTextForCoalition(2,L10N:Format("COLDWAR_EVENT_SCUDS_LAUNCHING", choice.zone),15)
					return true
				end, {nativeLauncher:getUnit(1):getPoint(), choice._cz.point})
			end
			return timer.getTime()+(45*60)
		end,{},timer.getTime()+(20*60))
	end,
	canExecute = function(event)
		if event._idleAttackPendingLaunch then return false end
		if CustomFlags["ScudsIsDestroyed"] then return false end
        if ActiveMission['ScudsIsDestroyed'] then return false end
        if IsGroupActive('EnemScuds') then return false end
		local triggers={'Frankfurt','Walldorf FARP','Giebelstadt','Gelnhausen'}
		for _,v in ipairs(triggers) do
			local zone = bc:getZoneByName(v)
			if zone.side == 2 and (not zone.suspended or zone._idleSuspended) then return true end
		end
		return false
	end
}
evc:addEvent(germanyScudEvent)
mc:trackMission({
	idleAttackEvent = germanyScudEvent,
    title = LTGet("COLDWAR_MISSION_DESTROY_SCUDS_TITLE"),
	description = LTGet("COLDWAR_MISSION_DESTROY_SCUDS_DESC"),
    messageStart = LTGet("COLDWAR_MISSION_DESTROY_SCUDS_START"),
    messageEnd = LTGet("COLDWAR_MISSION_DESTROY_SCUDS_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('ScudsIsDestroyed')
    end,
    isActive = function()
        if CustomFlags["ScudsIsDestroyed"] then return false end
        if not ActiveMission['ScudsIsDestroyed'] then return false end
        if Group.getByName('EnemScuds') then return true end
        ActiveMission['ScudsIsDestroyed'] = nil
        CustomFlags["ScudsIsDestroyed"] = true
        return false
    end
})

Group.getByName('ConstructionGroup'):destroy()
Group.getByName('ConstructionGroupManPad'):destroy()
evc:addEvent({
	id='ConstructionGroup',
	StrikeMission = true,
	action = function()
		RespawnGroup('ConstructionGroup')
	if isRedTemplateEnabled("MANPAD") then
		RespawnGroup('ConstructionGroupManPad')
	end
		RegisterGroupTarget('ConstructionGroup',500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),'ConstructionGroup',true)
	end,
	canExecute = function()
	if CustomFlags["ConstructionGroup"] then return false end
	if ActiveMission["ConstructionGroup"] then return false end
	if Group.getByName('ConstructionGroup') then return false end
	if bc:getZoneByName('Frankfurt').side ~= 2 or bc:getZoneByName('Mendig').side ~= 2 then return false end
	return true
end
})

mc:trackMission({
	title = LTGet("COLDWAR_MISSION_CONSTRUCTION_SITE_TITLE"),
	description = LTGet("COLDWAR_MISSION_CONSTRUCTION_SITE_DESC"),
	messageStart = LTGet("COLDWAR_MISSION_CONSTRUCTION_SITE_START"),
	messageEnd = LTGet("COLDWAR_MISSION_CONSTRUCTION_SITE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelGroupTargetMission('ConstructionGroup')
	end,
	isActive = function()
		if CustomFlags["ConstructionGroup"] then return false end
		if not ActiveMission["ConstructionGroup"] then return false end
		if Group.getByName('ConstructionGroup') then return true end
		ActiveMission["ConstructionGroup"] = nil
		return false
		end
})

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
    messageEnd = function(T) return LT(T):Get("MISSION_CAP_END") end,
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
		messageEnd = function(T) return LT(T):Get("MISSION_CAS_END") end,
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
		trigger.action.outTextForGroup(groupID, L10N:FormatForGroup(groupID, "COLDWAR_MISSION_ESCORT_ACTIVE_PENDING", mission.zone, mission.TargetZone), 30)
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
        messageStart = function(T) return LT(T):Format("MISSION_ESCORT_START", mission.TargetZone) end,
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
--                      END OF RUN WAY STRIKE MISSION              --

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
		local wp = WaypointList[resupplyTarget2] or ""
		return LT(T):Format("SYRIA_DYNAMIC_RESUPPLY_TITLE", resupplyTarget2, wp)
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
		local wp = WaypointList[attackTarget2] or ""
		return LT(T):Format("SYRIA_DYNAMIC_ATTACK_TITLE", attackTarget2, wp)
	end,
	description = function(T)
		local wp = WaypointList[attackTarget2] or ""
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
	messageStart = function(T)
		local target = bc.reconMissions.slots[slotIndex].targetZone
		if not target then return LT(T):Get("SYRIA_DYNAMIC_RECON_START_EMPTY") end
		local wp = WaypointList[target] or ""
		return LT(T):Format("SYRIA_DYNAMIC_RECON_START", target, wp)
	end,
	messageEnd = function(T)
		local slot = bc.reconMissions.slots[slotIndex]
		if slot.completed and slot.targetZone and slot.winner then
			return LT(T):Format("SYRIA_DYNAMIC_RECON_END_BY", slot.targetZone, slot.winner)
		end
		if slot.targetZone then
			return LT(T):Format("SYRIA_DYNAMIC_RECON_END_TARGET", slot.targetZone)
		end
		return LT(T):Get("SYRIA_DYNAMIC_RECON_END")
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
evc:init()



buildingCache = buildingCache or {}
for _, z in ipairs(bc:getZones()) do
	local c = CustomZone:getByName(z.zone)
	if c then c:getZoneBuildings() end
end

airbaseStatics = {
}

-------------------------- END OF FLAGS --------------------------

env.info("Mission Setup : is completed!")
