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
		blue = {'blueShip', 'blueShip', 'blueShip'},
		red = {'redShipS', 'redShipS-2', 'redShipS-1', 'redShipM', 'redShipM-1', 'redShipM-2', 'redShipL-1', 'redShipL', 'redShipL-2', 'redShipXL'}
	},
	blueships = {
		blue = {'blueShip'},
		red = {'redShipXL'}
	},
	airfield1 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Enemy Task forces', 'Red Armour Group', 'Red Armour Group 2', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8'}
	},
	
	airfieldStart = {
		blue = {'Blue Armor Modern', { n = 'Blue SAM NASAMS', p = true }},
		red = {}
	},
	airfield2 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces','Red SAM AAA 2', 'Red Armour Group', 'Red Armour Group 2', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19'}
	},
	airfield3 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard', 'Blue SAM HAWK'},
		red = {'Enemy Task forces', 'Red Armour Group 2', 'Red SAM AAA 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD Pantsir S1'}
	},
	airfield3Sahra = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard', 'Blue SAM HAWK'},
		red = {'Enemy Task forces', 'Red SAM AAA', 'Red Armour Group 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
	},
	airfield6 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS', 'Blue SAM PATRIOT'},
		red = {'Enemy Task forces', 'Red SAM AAA 2', 'Red Armour Group 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD Tor M2'}
	},
	airfield4 = {
		blue = {'blueInfantry','Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Enemy Task forces', 'Red Armour Group', 'Red Armour Group 2', 'Red SAM SHORAD Tor M2', 'Red SAM SHORAD Pantsir S1', 'Red SAM AAA', 'Red SAM SHORAD SA-8'}
	},
	Ramadi = {
		blue = {'blueInfantry','Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Enemy Task forces', 'Red Armour Group', 'Red Armour Group 2', 'Red SAM SHORAD Pantsir S1', 'Red SAM AAA', 'Red SAM AAA 3', 'Red SAM AAA 4'}
	},
	farp1 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red SAM AAA 2', 'Red Armour Group', 'Red Armour Group 2', 'Red SAM AAA', 'Red SAM SHORAD SA-8','Red SAM SHORAD SA-8'}
	},
	farp1Koya = {
		blue = {'Blue SAM NASAMS'},
		red = {'Red Armour Group', 'Red Armour Group 2', 'Red SAM AAA 2', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
	},
	farp1Dukan = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19', 'Red Armour Group', 'Red Armour Group 2', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8'}
	},
	farp1San = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Red SAM AAA 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19', 'Red Armour Group', 'Red Armour Group 2', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8'}
	},
	farp2 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red Armour Group', 'Red Armour Group 2', 'Red SAM AAA 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-8'}
	},
	mission2InsurgentCamp = {
		blue = {'blueInfantry', 'Blue Armor Modern'},
		red = {'Fixed-redInfantry', 'Fixed-redInfantry-manpad', 'Fixed-Red SAM AAA 2'}	
	},
	mission3 = {
		blue = {'blueInfantry', 'Blue Armor Modern'},
		red = {'Fixed-redArmor2', 'Fixed-redArmor1', 'Fixed-redInfantry2'}
	},
	mission3Uranium = {
		blue = {},
		red = {'Red SAM AAA Fixed Urainium', 'Red SAM AAA-Fixed Uranium', 'Uranium Factroy', 'Uranium Factroy 2', 'Uranium Factroy 3'}
	},
	mission4 = {
		blue = {'blueInfantry', 'Blue Armor Modern'},
		red = {'Enemy Task forces', 'Red SAM AAA 2', 'Red Armour Group', 'Red Armour Group 2', 'Red SAM AAA', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8'}
	},	
	BarzanGroup = {
	    blue = {'blueInfantry', { n = 'Blue SAM NASAMS', p = true }},
		red = {}
	},
	SamEastGroup = {
	    blue = {},
		red = {'Red SAM SA-11','Red SAM AAA', 'Red SAM SHORAD Tor M2'}
	},
	SamWestGroup = {
	    blue = {},
		red = {'Red SAM SHORAD SA-19', 'Red SAM SA-3', 'Red SAM SHORAD Tor M2'}
	},
	SamSouthGroup = {
		blue = {},
		red = {'Red SAM SA-11','Red SAM SHORAD Tor M2','Red SAM AAA', 'Red SAM SHORAD SA-8'}
	},
	RamadiSamGroup = {
	    blue = {},
		red = {'Red SAM SHORAD SA-8', 'Red SAM SA-2'}
	},
	KirkukCity = {
	    blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard', 'Blue SAM HAWK'},
		red = { 'Red SAM AAA Group Fixed', 'Kirkuk City Group Manpad Fixed2', 'Red Armour Group 2','Red SAM AAA 3', 'Red SAM AAA'}
	},
	hidden1Group = {
		blue = {},
		red = {'Hiddengroup1-Fixed', 'Hiddengroup1-Fixed3', 'Hiddengroup1-Fixed4', 'Hiddengroup1-Fixed5', 'Hiddengroup1-Fixed6', 
		'Hiddengroup1-Fixed7', 'Hiddengroup1-Fixed8', 'Hiddengroup1-Fixed9', 'Hiddengroup1-Fixed10', 'Hiddengroup1-Fixed11', 'Hiddengroup1-Fixed12', 
		'Hiddengroup1-Fixed13', 'Hiddengroup1-Fixed14', 'Hiddengroup1-Fixed15', 'Hiddengroup1-Fixed16', 'Hiddengroup1-Fixed1', 'Hiddengroup1-Fixed17',
		'Hiddengroup1-Fixed18', 'Hiddengroup1-Fixed19'}
	},
	hidden2Group = {
		blue = {},
		red = {'Hiddengroup2-Fixed1', 'Hiddengroup2-Fixed2', 'Hiddengroup2-Fixed3', 'Hiddengroup2-Fixed4', 'Hiddengroup2-Fixed5', 'Hiddengroup2-Fixed12',
		'Hiddengroup2-Fixed6', 'Hiddengroup2-Fixed7', 'Hiddengroup2-Fixed8', 'Hiddengroup2-Fixed9', 'Hiddengroup2-Fixed10', 'Hiddengroup2-Fixed11', 
		'Hiddengroup2-Fixed13'}
	},
	OutPostMission = {
		blue = {},
		red = {'OutPost-Mission-Fixed-1','OutPost-Mission-Fixed-2','OutPost-Mission-Fixed-3'}
	},
	ChamankiMission = {
		blue = {},
		red = {'Chamanki-Mission-Fixed-1','Red SAM SHORAD AAA Chamanki-Mission-Fixed-2','Chamanki-Mission-Fixed-3'}
	},
	KoyaMission = {
		blue = {},
		red = {'Koya-Mission-Fixed-1','Koya-Mission-Fixed-2','Koya-Mission-Fixed-3', 'Koya-Mission-Fixed-4'}
	},
	DukanMission = {
		blue = {},
		red = {'Dukan-Mission-Fixed-1','Dukan-Mission-Fixed-2','Dukan-Mission-Fixed-3', 'Dukan-Mission-Fixed-4', 'Dukan-Mission-Fixed-5', 'Dukan-Mission-Fixed-6', 
			'Red SAM AAA Fixed Dukhan-Mission Fixed-7'}
	},
	BarzanMission = {
		blue = {},
		red = {'Barzan-Mission-Fixed-1','Barzan-Mission-Fixed-2','Barzan-Mission-Fixed-3', 'Barzan-Mission-Fixed-4', 'Barzan-Mission-Fixed-5'}
	},
	RamadiMission = {
		blue = {},
		red = {'Ramadi-Mission-Fixed-1','Ramadi-Mission-Fixed-2','Ramadi-Mission-Fixed-3', 'Ramadi-Mission-Fixed-4', 'Ramadi-Mission-Fixed-5'}
	},
	hidden3Group = {
		blue = {},
		red = { 'Hiddengroup3-Fixed5', 'Hiddengroup3-Fixed6', 'Hiddengroup3-Fixed3', 'Hiddengroup3-Fixed7'}
	},
	EWRMantisNetwork = {
		blue = {},
		red = {'Red EWR Fixed 1', 'Red EWR Fixed 2', 'Red EWR Fixed 3'}
	},	
	MiningMission = {
		blue = {'blueInfantry', 'Blue Armor Modern'},
		red = {'Red SAM SA-3','Fixed Mining-manpad', 'Fixed Mining', 'Fixed Tripple A Mining'}
	},
	ChemSiteMission = {
		blue = {},
		red = {'Fixed-redArmor2-1', 'Fixed-redInfantry2-manpad', 'Armour Group Chemsite Fixed','chemsite1', 'chemsite2', 'chemsite3', 'chemsite4', 'chemsite5', 'chemsite6',
		'chemsite7', 'chemsite8'}
	},
	DuhukCityGroup = {
		blue = {'blueInfantry'},
		red = {'Duhuk-Group-Fixed', 'Duhuk Group Fixed 1','Duhuk Group Manpad Fixed', 'Duhuk Group Fixed 2', 'Duhuk Group Fixed 3'}
	},
	MosulCityGroup = {
		blue = {'Blue SAM NASAMS', 'Blue SAM AAA Gepard'},
		red = {'Red Armour Group', 'Red Armour Group 2', 'ManPad Group Fixed MosulCity', 'Red SAM AAA Fixed Mosul', 
		'AAA-Closed Fixed MosulCity-1'}
	},
	erbildefence = {
		blue = {},
		red = { 'Red SAM SA-6', 'Red SAM AAA Erbil Fixed'}
	},
	FaljuaCity = {
		blue = {'Blue SAM NASAMS'},
		red = {'Red SAM AAA Fallujah', 'Faluja-Fixed-Group3','Armour patrol Fixed'}
    },
	BaladGroup = {
		blue = {'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Red SAM SA-3', 'Red SAM SA-2','Red Armour Group', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-19'}
    },
	SahraDefence = {
		blue = {},
		red = {'Red SAM SHORAD SA-15', 'Red SAM SA-11','Red SAM AAA 3 Sahra Fixed','Red SAM AAA 4 Sahra Fixed'}
    },
	BaladDefence = {
		blue = {},
		red = {'Red SAM SHORAD SA-15', 'Red SAM SA-11', 'Red SAM AAA'}
    },
	borjoilFixed = {
		blue = {},
		red = {'Red SAM SA-6', 'Red SAM SHORAD SA-15','Red SAM SHORAD Tor M2', 'Enemy Task forces','Enemy ground forces', 'Borj Oil production_4', 'Borj Oil production_3', 
		'Borj Oil production_5', 'Borj Oil production_6', 'Borj Oil production_2', 'Borj Oil production_1'}
	},
	ScudsCityGroup = {
		blue = {},
		red = {'ScudCity-Fixed', 'ScudCity-Fixed-2','Red SAM AAA 4 Scud City Fixed','Red SAM AAA 3 Scud City Fixed'}
	},
	hidden5Group = {
	    blue = {},
		red = {'Hiddengroup5-Fixed-1', 'Hiddengroup5-Fixed-2', 'Hiddengroup5-Fixed7', 'Hiddengroup5-Fixed8'}
	}
}   

WaypointList = {
	['Bashur Airport'] = ' (1)',
	['Erbil Airport'] = ' (2)',
	Koya = ' (3)',
	Dukan = ' (4)',
	Sangasar = ' (5)',
	Barzan = ' (6)',
	Chamanki = ' (7)',
	OutPost = ' (8)',
	['Duhok City'] = ' (9)',
	['Mosul City'] = ' (10)',
	['Hammam Al Alil'] = ' (11)',
	['Tal Afar'] = ' (12)',
	['Al Tall'] = ' (13)',
	['Qayyarah Airfield'] = ' (14)',
	['Al Abbasi'] = ' (15)',
	['Kirkuk City'] = ' (16)',
	['Sulaimaniyah Airport'] = ' (17)',
	['Said Sadiq'] = ' ( 18)',
	Maydan = ' (19)',
	Sarqala = ' (20)',
	Khormato = ' (21)',
	['Al-Sahra Airport'] = ' (22)',
	['FOB Therethar'] = ' (23)',
	['Al-Asad Airbase'] = ' (24)',
	Ramadi = ' (25)',
	Fallujah = ' (26)',
	['FOB Samarra'] = ' (27)',
	['Balad Airbase'] = ' (28)',
	['Al-Salam Airbase'] = ' (29)',
}	

flavor = {
	miningfacility = L10N:Get("IRAQ_FLAVOR_MINING_FACILITY"),
	insurgentcamp = L10N:Get("IRAQ_FLAVOR_INSURGENT_CAMP"),
	secrettechfacility = L10N:Get("IRAQ_FLAVOR_SECRET_TECH_FACILITY"),
	uranium = L10N:Get("IRAQ_FLAVOR_URANIUM"),
	--------------
	bashurairport = L10N:Format("IRAQ_FLAVOR_WPT", 1),
	erbilairport = L10N:Format("IRAQ_FLAVOR_WPT", 2),
	erbildefence = 'WPT \n',
	barzan = L10N:Format("IRAQ_FLAVOR_WPT", 3),
	chamanki = L10N:Format("IRAQ_FLAVOR_WPT", 4),
	outpost = L10N:Format("IRAQ_FLAVOR_WPT", 5),
	duhokcity = L10N:Format("IRAQ_FLAVOR_WPT", 6),
	mosulcity = L10N:Format("IRAQ_FLAVOR_WPT", 7),
	hammam = L10N:Format("IRAQ_FLAVOR_WPT", 8),
	talafar = L10N:Format("IRAQ_FLAVOR_WPT", 9),
	altall = L10N:Format("IRAQ_FLAVOR_WPT", 10),
	qayyarah = L10N:Format("IRAQ_FLAVOR_WPT", 11),
	alabbasi = L10N:Format("IRAQ_FLAVOR_WPT", 12),
	kirkuk = L10N:Format("IRAQ_FLAVOR_WPT", 13),
	sulaimaniyah = L10N:Format("IRAQ_FLAVOR_WPT", 14),
	saidsadiq = L10N:Format("IRAQ_FLAVOR_WPT", 15),
	maydan = L10N:Format("IRAQ_FLAVOR_WPT", 16),
	sarqala = L10N:Format("IRAQ_FLAVOR_WPT", 17),
	khormato = L10N:Format("IRAQ_FLAVOR_WPT", 18),
	alsahra = L10N:Format("IRAQ_FLAVOR_WPT", 19),
	fobtherethar = L10N:Format("IRAQ_FLAVOR_WPT", 20),
	alasadairbase = L10N:Format("IRAQ_FLAVOR_WPT", 21),
	ramadi = L10N:Format("IRAQ_FLAVOR_WPT", 22),
	fallujah = L10N:Format("IRAQ_FLAVOR_WPT", 23),
	fobsamarra = L10N:Format("IRAQ_FLAVOR_WPT", 24),
	baladairbase = L10N:Format("IRAQ_FLAVOR_WPT", 25),
	alsalamairbase = L10N:Format("IRAQ_FLAVOR_WPT", 26),
	baladdefence = L10N:Get("IRAQ_FLAVOR_WPT_NA"),
	
	
	scudcity = L10N:Get("IRAQ_FLAVOR_SCUD_CITY"),

}

if Era == 'Vietnam' then
	FootholdSaveBaseName = 'FootHold_IRAQ_v0.1_Vietnam'
elseif Era == 'Coldwar' then
	FootholdSaveBaseName = 'FootHold_IRAQ_v0.1_Gulfwar'
else
	FootholdSaveBaseName = 'FootHold_IRAQ_v0.1'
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
	['Red Armour Group']   	= 'Red Armor Group6',
	['Red Armour Group 2']  = 'Red Armor Group8',
	['Red Armour Group 3']  = 'Red Armor Group7',
	['Armour Group Chemsite Fixed']  = 'Armour Group Chemsite Fixed-Coldwar',
	['blueHAWK']  = 'blueHAWK-Coldwar',
	['bluePD']  = 'bluePD_CW',
	['bluePD 2']  = 'blueHAWK-Coldwar',
	['bluePATRIOT']  = 'bluePATRIOT-Coldwar',
	['bluePD2']  = 'bluePD2-Coldwar',
	['Blue Armor Modern']  = 'Blue Armor Coldwar',
}

local vnSwap = {
	['Blue Armor Coldwar'] = 'Blue Armor Vietnam',
	['Enemy Task forces'] = 'Enemy task forces Vietnam',
	['Enemy ground forces'] = 'Enemy ground forces Vietnam',
	['Red Armour Group'] = 'Red Armor Group Vietnam 1',
	['Red Armour Group 2'] = 'Red Armor Group Vietnam 2',
	['Red Armour Group 3'] = 'Red Armor Group Vietnam 3',
	['Red Armour Group 4'] = 'Red Armor Group Vietnam 4',
	['Red Armor Group'] = 'Red Armor Group Vietnam 1',
	['Red Armor Group6'] = 'Red Armor Group Vietnam 1',
	['Red Armor Group7'] = 'Red Armor Group Vietnam 3',
	['Red Armor Group8'] = 'Red Armor Group Vietnam 2',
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

ZoneSizeExclusions = {
	small = { "sa-10", "sa-11","sa-2","pantsir","tor m2" },
	medium = { "sa-10", "sa-11","pantsir"},
}

RandomUpgradeTemplates = {
	small = { sam = 0, shorad = {0,2}, aaa = {0,2}, ground = {0,3}, armor = {0,2}, arty = {0,2}, total = {4,6}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 20, ["Red SAM SHORAD Tor M2"] = 20 } },
	smallmedium = { sam = 0, shorad = {0,3}, aaa = {0,2}, ground = {0,3}, armor = {0,3}, arty = {0,2}, total = {4,7}, flakChance = 12, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 30, ["Red SAM SHORAD Tor M2"] = 30 } },
	medium = { sam = {0,1}, shorad = {0,3}, aaa = {0,3}, ground = {0,3}, armor = {0,3}, arty = {0,3}, total = {4,9}, flakChance = 15, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 40, ["Red SAM SHORAD Tor M2"] = 40 } },
	mediumbig = { sam = {0,1}, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 30, flakSecondChance = 5, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 50, ["Red SAM SHORAD Tor M2"] = 50 } },
	big = { sam = {0,1}, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 35, flakSecondChance = 8, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
	bignosam = { sam = 0, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 35, flakSecondChance = 8, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
	extrabig = { sam = {1,2}, shorad = {0,5}, aaa = {0,4}, ground = {0,4}, armor = {0,4}, arty = {0,4}, total = {7,12}, flakChance = 50, flakSecondChance = 20, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 100, ["Red SAM SHORAD Tor M2"] = 100 } },
	sam = { sam = 1, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {5,5}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 10, ["Red SAM SHORAD Tor M2"] = 10 } },
	maybesam = { sam = {0,1}, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {2,5}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 30, ["Red SAM SHORAD Tor M2"] = 30 } },
	shorad = { sam = 0, shorad = {2,4}, aaa = 0, ground = 0, armor = 0, arty = 0, total = {2,4}, flakChance = 0, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 0, ["Red SAM SHORAD Tor M2"] = 0 } },
	shoradsmal = { sam = 0, shorad = {1,2}, aaa = 0, ground = 0, armor = 0, arty = 0, total = {1,2}, flakChance = 0, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 10, ["Red SAM SHORAD Tor M2"] = 10 } },
	sam2 = { sam = 1, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = {0,1}, arty = 0, total = {5,6}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 90, ["Red SAM SHORAD Tor M2"] = 90 } },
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
    ["Al Abbasi"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 1, [5] = 1, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [12] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [10] = 3, [11] = 3, [12] = 1 },
        [4] = { [1] = 1, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 1, [11] = 3, [12] = 3 },
        [5] = { [1] = 1, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [7] = { [1] = 1, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [6] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [8] = { [1] = 3, [2] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [12] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [10] = { [3] = 3, [4] = 1, [8] = 3, [9] = 3, [12] = 3 },
        [11] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [12] = 1 },
        [12] = { [1] = 3, [2] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 1 },
    },
    ["Al Tall"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [9] = 3, [10] = 1 },
        [2] = { [1] = 3, [3] = 3, [8] = 3, [10] = 1, [11] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [4] = { [1] = 3, [3] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [5] = { [1] = 3, [3] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [7] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [9] = 3, [10] = 1 },
        [8] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [9] = 3, [10] = 1, [11] = 3 },
        [9] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3 },
        [10] = { [1] = 1, [3] = 3, [4] = 3, [5] = 3, [9] = 2 },
        [11] = { [1] = 1, [2] = 3, [3] = 3, [4] = 3, [8] = 3, [9] = 3 },
    },
    ["Al-Asad Airbase"] = {
        [1] = { [3] = 1, [4] = 3, [12] = 3, [13] = 1 },
        [2] = { [6] = 1 },
        [3] = { [1] = 1, [5] = 3, [9] = 3, [12] = 1, [13] = 3 },
        [4] = { [1] = 3, [3] = 1, [5] = 3, [9] = 3, [12] = 1, [13] = 3 },
        [5] = { [3] = 3, [4] = 3, [9] = 1, [12] = 3 },
        [6] = { [2] = 1, [7] = 3, [8] = 3 },
        [7] = { [6] = 3, [8] = 1 },
        [8] = { [6] = 3, [7] = 1 },
        [9] = { [3] = 3, [4] = 3, [5] = 1, [12] = 3, [13] = 3 },
        [12] = { [1] = 3, [3] = 1, [4] = 1, [5] = 3, [9] = 3, [13] = 3 },
        [13] = { [1] = 1, [3] = 3, [4] = 3, [9] = 3, [12] = 3 },
    },
    ["Al-Sahra Airport"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [15] = 3, [16] = 3, [17] = 1, [18] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [15] = 3, [16] = 3, [18] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 1, [13] = 1, [14] = 3, [15] = 3, [16] = 3, [18] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [13] = 3, [14] = 3, [15] = 3, [16] = 3, [18] = 3 },
        [5] = { [3] = 3, [6] = 1, [10] = 3, [11] = 3, [12] = 3, [13] = 1, [14] = 3, [18] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [15] = 3, [16] = 3, [18] = 3 },
        [7] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [15] = 3, [16] = 3, [18] = 3 },
        [8] = { [1] = 1, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [13] = 3, [14] = 3, [15] = 3, [16] = 3, [18] = 3 },
        [9] = { [1] = 3, [2] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [13] = 3, [14] = 3, [15] = 3, [16] = 3, [18] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [15] = 3, [16] = 3, [18] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [12] = 3, [14] = 3, [15] = 3, [16] = 3, [18] = 3 },
        [12] = { [1] = 3, [2] = 3, [5] = 3, [6] = 3, [7] = 3, [10] = 3, [11] = 3, [13] = 3, [14] = 3, [15] = 3, [18] = 3 },
        [13] = { [1] = 3, [2] = 3, [3] = 1, [4] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [12] = 3, [14] = 3, [15] = 3, [16] = 3, [18] = 3 },
        [14] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [15] = 3, [16] = 3, [18] = 3 },
        [15] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [16] = 3 },
        [16] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [13] = 3, [14] = 3, [15] = 3, [18] = 3 },
        [17] = { [1] = 1 },
        [18] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [13] = 3, [14] = 3, [16] = 3 },
    },
    ["Al-Salam Airbase"] = {
        [1] = { [6] = 1 },
        [2] = { [7] = 3, [9] = 1 },
        [3] = { [10] = 3 },
        [4] = { [5] = 1, [7] = 1 },
        [5] = { [4] = 1, [7] = 1 },
        [6] = { [1] = 1, [7] = 3, [10] = 3 },
        [7] = { [2] = 3, [4] = 1, [5] = 1, [6] = 3, [9] = 3 },
        [8] = { [9] = 1 },
        [9] = { [2] = 1, [7] = 3, [8] = 1 },
        [10] = { [3] = 3, [6] = 3 },
    },
    ["Balad Airbase"] = {
        [1] = { [3] = 1, [4] = 3, [5] = 1 },
        [2] = { [8] = 1 },
        [3] = { [1] = 1, [4] = 3, [5] = 3 },
        [4] = { [1] = 3, [3] = 3, [5] = 3 },
        [5] = { [1] = 1, [3] = 3, [4] = 3 },
        [7] = { [8] = 3 },
        [8] = { [2] = 1, [7] = 3 },
    },
    ["Balad Defence"] = {
        [0] = { [1] = 1, [2] = 1 },
        [1] = { [0] = 1, [2] = 1 },
        [2] = { [0] = 1, [1] = 1 },
    },
    ["Barzan"] = {
        [1] = { [2] = 3 },
        [2] = { [1] = 3 },
    },
    ["Bashur Airport"] = {
        [1] = { [2] = 3, [3] = 3, [6] = 1, [7] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [2] = { [1] = 3, [3] = 3, [6] = 1, [9] = 3, [10] = 3, [11] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [10] = 1 },
        [4] = { [3] = 3, [5] = 3, [7] = 3, [8] = 3, [10] = 1 },
        [5] = { [3] = 3, [4] = 3, [7] = 3, [8] = 3, [9] = 1 },
        [6] = { [1] = 1, [2] = 1, [9] = 3, [11] = 1 },
        [7] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [8] = 3, [9] = 3, [10] = 1, [11] = 1 },
        [8] = { [3] = 3, [4] = 3, [5] = 3, [7] = 3, [10] = 1 },
        [9] = { [1] = 3, [2] = 3, [5] = 1, [6] = 3, [7] = 3, [10] = 3, [11] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 1, [4] = 1, [7] = 1, [8] = 1, [9] = 3, [11] = 3 },
        [11] = { [1] = 3, [2] = 3, [6] = 1, [7] = 1, [9] = 3, [10] = 3 },
    },
    ["Chamanki"] = {
        [1] = { [2] = 3, [3] = 1 },
        [2] = { [1] = 3, [3] = 3 },
        [3] = { [1] = 1, [2] = 3 },
    },
    ["Chemsite"] = {
        [1] = { [2] = 1 },
        [2] = { [1] = 1 },
    },
    ["Duhok City"] = {
        [1] = { [2] = 3, [4] = 3, [8] = 3 },
        [2] = { [1] = 3, [5] = 3, [8] = 3 },
        [3] = { [4] = 1, [5] = 1, [8] = 3 },
        [4] = { [1] = 3, [2] = 3, [6] = 3 },
        [5] = { [2] = 3, [3] = 3, [4] = 3 },
        [6] = { [4] = 3 },
        [7] = { [8] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [7] = 3 },
    },
    ["Dukan"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 1, [5] = 3, [6] = 3 },
        [3] = { [1] = 3, [2] = 3, [5] = 3, [6] = 3 },
        [4] = { [1] = 3, [2] = 1, [5] = 3, [6] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3 },
        [6] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3 },
    },
    ["Erbil Airport"] = {
        [1] = { [3] = 1, [7] = 1, [8] = 3, [10] = 3 },
        [2] = { [3] = 3, [7] = 1, [8] = 3, [9] = 1, [10] = 1 },
        [3] = { [1] = 1, [2] = 3, [5] = 3, [6] = 3, [9] = 1 },
        [5] = { [3] = 3, [6] = 3, [9] = 1 },
        [6] = { [3] = 3, [5] = 3, [9] = 1, [10] = 1 },
        [7] = { [1] = 1, [2] = 1, [3] = 1, [8] = 1, [10] = 1 },
        [8] = { [1] = 3, [2] = 3, [7] = 1, [10] = 1 },
        [9] = { [2] = 1, [6] = 1, [10] = 1 },
        [10] = { [1] = 3, [2] = 1, [6] = 1, [7] = 1, [8] = 1, [9] = 1 },
    },
    ["Erbil Defence"] = {
        [1] = { [2] = 3, [3] = 1, [4] = 1, [5] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3 },
        [3] = { [1] = 1, [2] = 3, [4] = 1, [5] = 3 },
        [4] = { [1] = 1, [2] = 3, [3] = 1, [5] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3 },
    },
    ["FOB Samarra"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 1 },
        [2] = { [1] = 1, [3] = 1, [4] = 1 },
        [3] = { [1] = 1, [2] = 1, [4] = 1 },
        [4] = { [1] = 1, [2] = 1, [3] = 1 },
    },
    ["FOB Therethar"] = false,
    ["Fallujah"] = {
        [1] = { [2] = 3, [5] = 1 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3 },
        [3] = { [2] = 3 },
        [4] = { [2] = 3, [5] = 3 },
        [5] = { [1] = 1, [2] = 3, [4] = 3 },
    },
    ["Hammam Al Alil"] = {
        [1] = { [2] = 3, [3] = 3, [5] = 3, [6] = 3, [8] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 1 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3 },
        [4] = { [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 1, [4] = 3, [8] = 3 },
        [6] = { [1] = 3, [3] = 3, [4] = 3 },
        [7] = { [1] = 1, [2] = 1, [3] = 3, [4] = 3 },
        [8] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3 },
    },
    ["InsurgentCamp"] = false,
    ["Khormato"] = {
        [1] = { [5] = 3, [6] = 3, [7] = 1, [8] = 3, [12] = 3 },
        [2] = { [3] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [14] = 1 },
        [3] = { [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 1, [10] = 3, [11] = 3 },
        [4] = { [2] = 1, [3] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 1 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [12] = 3, [14] = 1 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [14] = 3 },
        [7] = { [2] = 3, [3] = 3, [4] = 3, [6] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3, [14] = 3 },
        [8] = { [1] = 3, [2] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 3 },
        [9] = { [2] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [10] = 3, [11] = 3, [14] = 1 },
        [10] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [11] = 3 },
        [11] = { [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [12] = 1 },
        [12] = { [1] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [11] = 1 },
        [14] = { [2] = 1, [5] = 1, [6] = 3, [7] = 3, [9] = 1 },
    },
    ["Kirkuk City"] = {
        [1] = { [3] = 1, [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [10] = 3 },
        [2] = { [3] = 3, [4] = 1, [7] = 3, [9] = 3, [10] = 3 },
        [3] = { [1] = 1, [2] = 3, [4] = 3, [5] = 1, [6] = 3, [7] = 3, [9] = 3 },
        [4] = { [1] = 1, [2] = 1, [3] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3 },
        [5] = { [1] = 3, [3] = 1, [6] = 3, [7] = 3, [10] = 3 },
        [6] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 1, [10] = 3 },
        [8] = { [1] = 1, [6] = 3, [7] = 3 },
        [9] = { [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3 },
        [10] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3 },
    },
    ["Koya"] = {
        [1] = { [2] = 3, [4] = 1, [6] = 3, [7] = 3, [8] = 3, [10] = 1 },
        [2] = { [1] = 3, [5] = 1, [7] = 1, [8] = 1, [9] = 3, [10] = 3, [11] = 3 },
        [3] = { [5] = 1, [7] = 3, [8] = 3 },
        [4] = { [1] = 1, [5] = 1, [7] = 3, [8] = 3 },
        [5] = { [3] = 1, [4] = 1, [7] = 3, [8] = 3, [9] = 1, [11] = 1 },
        [6] = { [1] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [7] = { [3] = 3, [4] = 1, [5] = 3 },
        [8] = { [1] = 1, [3] = 3, [4] = 1, [5] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [9] = { [2] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3 },
        [10] = { [1] = 1, [2] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 1 },
        [11] = { [2] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 1 },
    },
    ["Maydan"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3 },
        [2] = { [1] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 1, [7] = 3, [8] = 1, [9] = 1 },
        [3] = { [1] = 3, [2] = 1, [4] = 1, [5] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 1 },
        [4] = { [1] = 3, [2] = 3, [3] = 1, [5] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 1 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [6] = { [1] = 3, [2] = 1, [3] = 1, [4] = 1, [5] = 3, [7] = 3, [8] = 3, [9] = 1 },
        [7] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3 },
        [8] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3 },
        [9] = { [1] = 3, [2] = 1, [3] = 1, [4] = 1, [5] = 3, [6] = 1, [7] = 3, [8] = 3 },
    },
    ["MiningFacility"] = false,
    ["Mosul City"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 1 },
        [2] = { [1] = 3, [3] = 3, [4] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3 },
        [4] = { [1] = 1, [2] = 3, [3] = 3 },
    },
    ["Oil production Site"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 1, [5] = 3, [6] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 1, [11] = 1, [12] = 1 },
        [2] = { [1] = 1, [3] = 1, [4] = 1, [5] = 3, [6] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 1, [11] = 1 },
        [3] = { [1] = 1, [2] = 1, [6] = 1, [7] = 1, [8] = 1, [10] = 1, [12] = 1 },
        [4] = { [1] = 1, [5] = 1, [6] = 1, [7] = 1, [11] = 1, [12] = 1 },
        [5] = { [1] = 3, [2] = 3, [4] = 1, [6] = 1, [7] = 3, [8] = 1, [9] = 1, [10] = 1, [12] = 3 },
        [6] = { [3] = 1, [4] = 1, [5] = 1, [9] = 1, [10] = 1 },
        [7] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 3, [6] = 1, [8] = 1, [9] = 3, [10] = 1, [11] = 1 },
        [8] = { [2] = 1, [7] = 1, [12] = 1 },
        [9] = { [1] = 1, [2] = 1, [5] = 1, [6] = 1, [7] = 3, [8] = 1, [11] = 1, [12] = 1 },
        [10] = { [1] = 1, [3] = 1, [5] = 1, [6] = 1, [7] = 1, [11] = 1, [12] = 1 },
        [11] = { [1] = 1, [2] = 1, [4] = 1, [7] = 1, [9] = 1, [12] = 1 },
        [12] = { [1] = 1, [3] = 1, [4] = 1, [5] = 3, [6] = 1, [8] = 1, [9] = 1, [10] = 1, [11] = 1 },
    },
    ["OutPost"] = false,
    ["Qayyarah Airfield"] = {
        [1] = { [2] = 1, [5] = 1, [6] = 1, [8] = 1 },
        [2] = { [1] = 1, [4] = 1, [5] = 3, [6] = 1 },
        [3] = { [4] = 1 },
        [4] = { [2] = 1, [3] = 1 },
        [5] = { [1] = 1, [2] = 3, [6] = 1 },
        [6] = { [1] = 1, [2] = 1, [5] = 1 },
        [7] = { [9] = 3 },
        [8] = { [1] = 1 },
        [9] = { [7] = 3 },
    },
    ["Ramadi"] = {
        [1] = { [6] = 1, [9] = 1 },
        [2] = { [5] = 1, [11] = 1 },
        [3] = { [9] = 1, [12] = 1 },
        [4] = { [6] = 3, [7] = 1, [10] = 1, [12] = 1 },
        [5] = { [2] = 1, [10] = 1 },
        [6] = { [1] = 1, [4] = 3, [10] = 3 },
        [7] = { [4] = 1, [8] = 3, [12] = 1 },
        [8] = { [7] = 3, [12] = 1 },
        [9] = { [1] = 1, [3] = 1 },
        [10] = { [4] = 1, [5] = 1, [6] = 3 },
        [11] = { [2] = 1 },
        [12] = { [3] = 1, [4] = 1, [7] = 1, [8] = 1 },
    },
    ["Ramadi SAM"] = {
        [1] = { [3] = 1, [4] = 1 },
        [2] = { [3] = 1 },
        [3] = { [1] = 1, [2] = 1, [4] = 3 },
        [4] = { [1] = 1, [3] = 3 },
    },
    ["SAM East"] = false,
    ["SAM South"] = {
        [1] = { [4] = 1, [5] = 1 },
        [2] = { [3] = 1, [5] = 1 },
        [3] = { [1] = 1, [2] = 1, [4] = 1 },
        [4] = { [1] = 1, [5] = 3 },
        [5] = { [1] = 1, [2] = 1, [4] = 3 },
    },
    ["SAM West"] = {
        [1] = { [2] = 1, [5] = 3 },
        [2] = { [1] = 1, [4] = 3, [5] = 1, [6] = 3, [7] = 3 },
        [3] = { [4] = 3, [7] = 1 },
        [4] = { [2] = 3, [3] = 3, [7] = 1 },
        [5] = { [1] = 3, [2] = 1 },
        [6] = { [2] = 3, [7] = 1 },
        [7] = { [2] = 3, [3] = 1, [4] = 1, [6] = 1, [8] = 1 },
        [8] = { [7] = 1 },
    },
    ["Sahra Defence"] = false,
    ["Said Sadiq"] = {
        [1] = { [3] = 3, [4] = 1, [5] = 3, [6] = 3, [7] = 1 },
        [2] = { [3] = 3, [4] = 3, [6] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [7] = 3 },
        [4] = { [1] = 1, [2] = 3, [3] = 3, [6] = 3, [7] = 1 },
        [5] = { [1] = 3, [3] = 3, [6] = 3, [7] = 3 },
        [6] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [7] = 3 },
        [7] = { [1] = 1, [3] = 3, [4] = 1, [5] = 3, [6] = 3 },
    },
    ["Sangasar"] = {
        [1] = { [2] = 1, [3] = 3, [5] = 3, [6] = 3 },
        [2] = { [1] = 1, [3] = 3, [4] = 1, [5] = 3, [6] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 1, [6] = 3 },
        [4] = { [2] = 1, [3] = 1, [5] = 3, [6] = 3 },
        [5] = { [1] = 3, [2] = 3, [4] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3 },
    },
    ["Sarqala"] = {
        [1] = { [4] = 1, [10] = 1 },
        [2] = { [6] = 1, [8] = 1, [9] = 1, [13] = 3 },
        [3] = { [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3, [13] = 3 },
        [4] = { [1] = 1, [7] = 1, [10] = 1 },
        [5] = { [3] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 1, [12] = 3, [13] = 3 },
        [6] = { [2] = 1, [3] = 3, [5] = 3, [9] = 3, [11] = 3, [12] = 1 },
        [7] = { [3] = 3, [4] = 1, [5] = 1, [8] = 3, [9] = 3, [12] = 3, [13] = 3 },
        [8] = { [2] = 1, [3] = 3, [5] = 3, [7] = 3, [11] = 3, [13] = 1 },
        [9] = { [2] = 1, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [11] = 3, [12] = 3 },
        [10] = { [4] = 1 },
        [11] = { [3] = 3, [5] = 1, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [12] = 3, [13] = 3 },
        [12] = { [3] = 3, [5] = 3, [6] = 1, [7] = 3, [9] = 3, [11] = 3, [13] = 3 },
        [13] = { [2] = 3, [3] = 3, [5] = 3, [7] = 3, [8] = 1, [11] = 3, [12] = 3 },
    },
    ["Scud City"] = false,
    ["SecretTechFacility"] = false,
    ["Sulaimaniyah Airport"] = {
        [1] = { [2] = 3, [5] = 3, [6] = 3, [13] = 3, [16] = 3, [18] = 1 },
        [2] = { [1] = 3, [5] = 3, [6] = 3, [9] = 3, [10] = 3, [17] = 1 },
        [3] = { [4] = 1, [8] = 3, [9] = 3, [10] = 3, [14] = 3 },
        [4] = { [3] = 1, [11] = 1 },
        [5] = { [1] = 3, [2] = 3, [6] = 3, [9] = 3, [10] = 3, [13] = 3, [16] = 3, [18] = 1 },
        [6] = { [1] = 3, [2] = 3, [5] = 3, [9] = 3, [10] = 3, [13] = 1, [17] = 1 },
        [7] = { [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 1, [15] = 3 },
        [8] = { [3] = 3, [9] = 3, [10] = 3, [11] = 3, [14] = 3 },
        [9] = { [2] = 3, [3] = 3, [4] = 1, [5] = 3, [6] = 3, [8] = 3, [10] = 3, [11] = 3, [13] = 3, [14] = 3, [15] = 3 },
        [10] = { [2] = 3, [3] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [11] = 3, [13] = 3, [15] = 3, [16] = 3 },
        [11] = { [4] = 1, [8] = 3, [9] = 3, [10] = 3, [14] = 3 },
        [12] = { [7] = 1, [16] = 1 },
        [13] = { [1] = 3, [5] = 3, [6] = 1, [7] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [15] = 3, [16] = 3 },
        [14] = { [3] = 3, [8] = 3, [9] = 3, [11] = 3, [15] = 3 },
        [15] = { [9] = 3, [10] = 3, [14] = 3 },
        [16] = { [1] = 3, [5] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 1, [13] = 3, [15] = 3 },
        [17] = { [2] = 1, [6] = 1, [18] = 3 },
        [18] = { [1] = 1, [5] = 1, [17] = 3 },
    },
    ["Tal Afar"] = {
        [1] = { [4] = 1, [8] = 3, [9] = 3 },
        [2] = { [5] = 1, [6] = 1, [7] = 1 },
        [3] = { [2] = 1, [4] = 1 },
        [4] = { [1] = 1, [3] = 1 },
        [5] = { [2] = 1, [7] = 3, [8] = 1 },
        [6] = { [2] = 1, [8] = 3, [9] = 3 },
        [7] = { [2] = 1, [5] = 3 },
        [8] = { [1] = 3, [5] = 1, [6] = 3 },
        [9] = { [1] = 3, [6] = 3, [8] = 1 },
    },
    ["Uranium enrichment Site"] = false,
}
bc.zoneHasRoad = {
    ["Al Abbasi"] = true,
    ["Al Tall"] = true,
    ["Al-Asad Airbase"] = true,
    ["Al-Sahra Airport"] = true,
    ["Al-Salam Airbase"] = true,
    ["Balad Airbase"] = true,
    ["Balad Defence"] = true,
    ["Barzan"] = true,
    ["Bashur Airport"] = true,
    ["Chamanki"] = true,
    ["Chemsite"] = true,
    ["Duhok City"] = true,
    ["Dukan"] = true,
    ["Erbil Airport"] = true,
    ["Erbil Defence"] = true,
    ["FOB Samarra"] = true,
    ["FOB Therethar"] = false,
    ["Fallujah"] = true,
    ["Hammam Al Alil"] = true,
    ["InsurgentCamp"] = true,
    ["Khormato"] = true,
    ["Kirkuk City"] = true,
    ["Koya"] = true,
    ["Maydan"] = true,
    ["MiningFacility"] = false,
    ["Mosul City"] = true,
    ["Oil production Site"] = true,
    ["OutPost"] = true,
    ["Qayyarah Airfield"] = true,
    ["Ramadi"] = true,
    ["Ramadi SAM"] = true,
    ["SAM East"] = false,
    ["SAM South"] = true,
    ["SAM West"] = true,
    ["Sahra Defence"] = true,
    ["Said Sadiq"] = true,
    ["Sangasar"] = true,
    ["Sarqala"] = true,
    ["Scud City"] = true,
    ["SecretTechFacility"] = true,
    ["Sulaimaniyah Airport"] = true,
    ["Tal Afar"] = true,
    ["Uranium enrichment Site"] = false,
}
bc.subZoneRoadPoints = {
    ["Al Tall-10"] = { x = 298770.34833715, z = -147387.84077005999, distance = 1667.8455450181498 },
    ["Al Tall-11"] = { x = 298853.04211903003, z = -149606.56331078001, distance = 156.94685224268616 },
    ["Al Tall-7"] = { x = 300669.55643709999, z = -149792.17533211, distance = 635.59389396534664 },
    ["Al Tall-8"] = { x = 299492.36306278, z = -148834.42503468, distance = 352.31208379613491 },
    ["Al Tall-9"] = { x = 301118.26470591, z = -149446.52014168, distance = 60.060531193459518 },
    ["Al-Asad Airbase-12"] = { x = 59491.127616559999, z = -165608.51356192, distance = 371.28357819416817 },
    ["Al-Asad Airbase-13"] = { x = 59348.981127241997, z = -162529.55318809001, distance = 121.0898745003833 },
    ["Khormato-14"] = { x = 179427.32959400999, z = 34376.783461981999, distance = 528.86769179774649 },
    ["Tal Afar-8"] = { x = 344288.65625896002, z = -156682.94935302, distance = 1159.3732124325277 },
}
-- END MEASURED SUBZONE ROADS
if RankingSystem then
bc.rankFile = (lfs and (lfs.writedir()..'Missions/Saves/Foothold_Ranks.lua')) or 'Foothold_Ranks.lua'
env.info('Foothold - Rank file path: '..bc.rankFile)
end
Hunt = true


zones = {

	bashurairport = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Bashur Airport', side=2, size='big', level=20, upgrades=upgrades.airfieldStart, crates={},flavorText=flavor.bashurairport}),
	erbilairport = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Erbil Airport', side=1, size='mediumbig', level=20, upgrades=upgrades.airfield2, crates={},flavorText=flavor.erbilairport}),
	mosulcity = ZoneCommander:new({facility='airbase', isHeloSpawn=true, zone='Mosul City', side=1, size='big', level=20, upgrades=upgrades.MosulCityGroup, crates={},flavorText=flavor.mosulcity}),
	hammam = ZoneCommander:new({facility='none', zone='Hammam Al Alil', side=1, size='medium', level=20, upgrades=upgrades.mission4, crates={},flavorText=flavor.hammam}),
	duhokcity = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Duhok City', side=1, level=20, upgrades=upgrades.DuhukCityGroup, crates={},flavorText=flavor.duhokcity}),
	talafar = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Tal Afar', side=1, size='medium', level=20, upgrades=upgrades.mission4, crates={},flavorText=flavor.talafar}),
	altall = ZoneCommander:new({facility='none', zone='Al Tall', side=1, size='medium', level=20, upgrades=upgrades.mission4, crates={},flavorText=flavor.altall}),
	qayyarah = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Qayyarah Airfield', side=1, size='medium', level=20, upgrades=upgrades.mission4, crates={},flavorText=flavor.qayyarah}),
	alabbasi = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Al Abbasi', side=1, size='medium', level=20, upgrades=upgrades.mission4, crates={},flavorText=flavor.alabbasi}),
	kirkuk = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Kirkuk City', side=1, size='medium', level=20, upgrades=upgrades.KirkukCity, crates={},flavorText=flavor.kirkuk}),
	sulaimaniyah = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Sulaimaniyah Airport', side=1, size='big', level=20, upgrades=upgrades.airfield3, crates={},flavorText=flavor.Sulaimaniyah}),
	saidsadiq = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Said Sadiq', side=1, size='big', level=20, upgrades=upgrades.airfield3, crates={},flavorText=flavor.saidsadiq}),
	alsahra = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Al-Sahra Airport', side=1, size='big', level=20, upgrades=upgrades.airfield3Sahra, crates={},flavorText=flavor.alsahra}),
	barzan = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Barzan', side=2, size='small', level=4, upgrades=upgrades.BarzanGroup, crates={},flavorText=flavor.barzan}),
	chamanki = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Chamanki', side=1, size='smallmedium', level=20, upgrades=upgrades.farp2, crates={},flavorText=flavor.chamanki}),
	outpost = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='OutPost', side=1, size='smallmedium', level=20, upgrades=upgrades.farp1, crates={},flavorText=flavor.outpost}),
	maydan = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Maydan', side=1, size='smallmedium', level=20, upgrades=upgrades.farp1, crates={},flavorText=flavor.maydan}),
	sarqala = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Sarqala', side=1, size='smallmedium', level=20, upgrades=upgrades.farp1, crates={},flavorText=flavor.sarqala}),
	khormato = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Khormato', side=1, size='smallmedium', level=20, upgrades=upgrades.farp1, crates={},flavorText=flavor.Khormato}),
	baladairbase = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Balad Airbase', side=1, size='big', level=20, upgrades=upgrades.BaladGroup, crates={},flavorText=flavor.baladairbase}),
	alsalamairbase = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Al-Salam Airbase', side=1, size='extrabig', level=20, upgrades=upgrades.airfield3, crates={},flavorText=flavor.alsalamairbase}),
	fallujah = ZoneCommander:new({facility='none', zone='Fallujah', side=1, size='medium', level=20, upgrades=upgrades.FaljuaCity, crates={},flavorText=flavor.fallujah}),
	ramadi = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Ramadi', side=1, size='medium', level=20, upgrades=upgrades.Ramadi, crates={},flavorText=flavor.ramadi}),
	alasadairbase = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Al-Asad Airbase', side=1, size='big', level=20, upgrades=upgrades.farp1, crates={},flavorText=flavor.alasadairbase}),
	koya = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Koya', side=1, size='smallmedium', level=20, upgrades=upgrades.farp1Koya, crates={},flavorText=flavor.Koya}),
	dukan = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Dukan', side=1, size='smallmedium', level=20, upgrades=upgrades.farp1Dukan, crates={},flavorText=flavor.dukan}),
	sangasar = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Sangasar', side=1, size='smallmedium', level=20, upgrades=upgrades.farp1San, crates={},flavorText=flavor.sangasar}),

	fobsamarra = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='FOB Samarra', side=0, size='small', level=20, upgrades=upgrades.farp1, crates={},flavorText=flavor.fobsamarra, NeutralAtStart=true}),
	fobtherethar = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='FOB Therethar', side=0, size='small', level=20, upgrades=upgrades.farp1, crates={},flavorText=flavor.fobtherethar, NeutralAtStart=true}),


	erbildefence = ZoneCommander:new({facility='none', zone='Erbil Defence', side=1, size='maybesam', level=20, upgrades=upgrades.erbildefence, crates={},flavorText=flavor.erbildefence}),
	sameast = ZoneCommander:new({facility='none', zone='SAM East', side=1, size='sam2', level=20, upgrades=upgrades.SamEastGroup, crates={},flavorText=flavor.sameast}),
	samwest = ZoneCommander:new({facility='none', zone='SAM West', side=1, size='sam2', level=20, upgrades=upgrades.SamWestGroup, crates={},flavorText=flavor.samwest}),
	samsouth = ZoneCommander:new({facility='none', zone='SAM South', side=1, size='sam2', level=20, upgrades=upgrades.SamSouthGroup, crates={},flavorText=flavor.samsouth}),
	sahradefence = ZoneCommander:new({facility='none', zone='Sahra Defence', side=1, size='sam2', level=20, upgrades=upgrades.SahraDefence, crates={},flavorText=flavor.sahradefence}),
	baladdefence = ZoneCommander:new({facility='none', zone='Balad Defence', side=1, size='sam2', level=20, upgrades=upgrades.BaladDefence, crates={},flavorText=flavor.baladdefence}),
	ramadisam = ZoneCommander:new({facility='none', zone='Ramadi SAM', side=1, size='sam2', level=20, upgrades=upgrades.RamadiSamGroup, crates={},flavorText=flavor.ramadisam}),


	oilsite = ZoneCommander:new({facility='none', zone='Oil production Site', side=1, size='big', level=10, upgrades=upgrades.borjoilFixed, crates={}, flavorText=flavor.oilsite, income=0.5}),
	miningfacility = ZoneCommander:new({facility='none', zone='MiningFacility', side=1, level=20,size='maybesam', upgrades=upgrades.MiningMission, crates={}, flavorText=flavor.miningfacility, income=0.4}),
	insurgentcamp = ZoneCommander:new({facility='none', zone='InsurgentCamp', side=1, level=20,size='shoradsmal', upgrades=upgrades.mission2InsurgentCamp, crates={}, flavorText=flavor.insurgentcamp, income=0.3}),
	secrettechfacility = ZoneCommander:new({facility='none', zone='SecretTechFacility', side=1,size='maybesam', level=20, upgrades=upgrades.mission3, crates={}, flavorText=flavor.secrettechfacility, income=0.5}),
	uranium = ZoneCommander:new({facility='none', zone='Uranium enrichment Site', side=1, level=20,size='sam', upgrades=upgrades.mission3Uranium, crates={}, flavorText=flavor.uranium}),
	chemsite = ZoneCommander:new({facility='none', zone='Chemsite', side=1, level=20, upgrades=upgrades.ChemSiteMission, crates={}, flavorText=flavor.Chemsite, income=0.3}),
	hidden1 = ZoneCommander:new({facility='none', zone='Hidden1', side=1, level=25, upgrades=upgrades.hidden1Group, crates={}, flavorText=flavor.hidden1}),
	hidden2 = ZoneCommander:new({facility='none', zone='Hidden2', side=0, level=20,size='shorad', upgrades=upgrades.hidden3Group, crates={}, flavorText=flavor.hidden2, NeutralAtStart=true}),
	hidden3 = ZoneCommander:new({facility='none', zone='Hidden3', side=1, level=25, upgrades=upgrades.hidden2Group, crates={}, flavorText=flavor.hidden3}),
	scudcity = ZoneCommander:new({facility='none', zone='Scud City', side=1, level=20, upgrades=upgrades.ScudsCityGroup, crates={},flavorText=flavor.scudcity}),
	hidden4 = ZoneCommander:new({facility='none', zone='Hidden4', side=1, level=20, upgrades=upgrades.EWRMantisNetwork, crates={},flavorText=flavor.hidden4}),
	hidden5 = ZoneCommander:new({facility='none', zone='Hidden5', side=0, size='shorad', level=20, upgrades=upgrades.hidden5Group, crates={},flavorText=flavor.hidden5, NeutralAtStart=true}),
	koyahidden = ZoneCommander:new({facility='none', zone='KoyaHidden', side=0, level=20, upgrades=upgrades.KoyaMission, crates={},flavorText=flavor.koyahidden, NeutralAtStart=true}),
	dukanhidden = ZoneCommander:new({facility='none', zone='DukanHidden', side=0, level=20, upgrades=upgrades.DukanMission, crates={},flavorText=flavor.dukanhidden, NeutralAtStart=true}),
	barzanhidden = ZoneCommander:new({facility='none', zone='BarzanHidden', side=0, level=20, upgrades=upgrades.BarzanMission, crates={},flavorText=flavor.barzanhidden, NeutralAtStart=true}),
	chamankihidden = ZoneCommander:new({facility='none', zone='ChamankiHidden', side=0, level=20, upgrades=upgrades.ChamankiMission, crates={},flavorText=flavor.chamankihidden, NeutralAtStart=true}),
	outposthidden = ZoneCommander:new({facility='none', zone='OutPostHidden', side=0, size='shoradsmal', level=20, upgrades=upgrades.OutPostMission, crates={},flavorText=flavor.outposthidden, NeutralAtStart=true}),
	ramadihidden = ZoneCommander:new({facility='none', zone='RamadiHidden', side=0, level=20, upgrades=upgrades.RamadiMission, crates={},flavorText=flavor.ramadihidden, NeutralAtStart=true}),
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

function CasAltitude() return math.random(15,25)*1000 end
function CapAltitude() return math.random(22,32)*1000 end
function SeadAltitude() return math.random(25,33)*1000 end
function RunwayStrikeAltitude() return math.random(23,28)*1000 end

zones.bashurairport:addGroups({
    DirectorCapability:new({name='Bashur-Airport-supply-Erbil', mission='supply',template='HeloSupplyTemplate', targetzone='Erbil Airport'}),
    DirectorCapability:new({name='Bashur-Airport-supply-Barzan', mission='supply',template='HeloSupplyTemplate', targetzone='Barzan'}),
})
zones.barzan:addGroups({
    GroupCommander:new({name='Barzan-supply-Chamanki', mission='supply', targetzone='Chamanki'}), -- special case, non dynamic template
})
zones.chamanki:addGroups({
    GroupCommander:new({name='Chamanki-supply-OutPost', mission='supply', targetzone='OutPost'}), -- special case, non dynamic template
})
zones.outpost:addGroups({
    DirectorCapability:new({name='OutPost-attack-Chamanki-convoy', mission='attack',template='AttackConvoy', targetzone='Chamanki', type='surface'}),
    DirectorCapability:new({name='OutPost-supply-Chamanki-convoy', mission='supply',template='SupplyConvoy', targetzone='Chamanki', type='surface'}),
    DirectorCapability:new({name='OutPost-supply-DuhokCity', mission='supply',template='HeloSupplyTemplate', targetzone='Duhok City', NotCargo=true}) -- special case, non dynamic template
})
zones.erbilairport:addGroups({
    DirectorCapability:new({name='Erbil-supply-Mosul', mission='supply',template='HeloSupplyTemplate', targetzone='Mosul City'}),
    DirectorCapability:new({name='Erbil-supply-Bashur Airport', mission='supply',template='HeloSupplyTemplate', targetzone='Bashur Airport'}),
    DirectorCapability:new({name='Erbil-supply-Kirkuk', mission='supply',template='HeloSupplyTemplate', targetzone='Kirkuk City'}),
    DirectorCapability:new({name='Erbil-supply-Koya', mission='supply',template='HeloSupplyTemplate', targetzone='Koya'}),
    DirectorCapability:new({name='Erbil-supply-Qayyarah', mission='supply',template='PlaneSupplyTemplate', targetzone='Qayyarah Airfield'}),
    --GroupCommander:new({name='Erbil-supply-Kirkuk', mission='supply',template='PlaneSupplyTemplate', targetzone='Kirkuk City'}),
    DirectorCapability:new({name='Erbil-supply-Sulaimaniyah', mission='supply',template='PlaneSupplyTemplate', targetzone='Sulaimaniyah Airport'}),
    DirectorCapability:new({name='Erbil-patrol-sulaimaniyah-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Sulaimaniyah Airport', Altitude = CapAltitude()}),
    DirectorCapability:new({name='Erbil-supply-erbil-defence-convoy', mission='supply',template='SupplyConvoy', targetzone='Erbil Defence', type='surface'})
})
zones.koya:addGroups({
    DirectorCapability:new({name='Koya-attack-Erbil', mission='attack',template='AttackConvoy', targetzone='Erbil Airport', type='surface'}),
	DirectorCapability:new({name='Koya-attack-Erbil-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Erbil Airport', type='surface',SetActiveMission = true}), -- ME zone: Arty-Koya-Erbil Airport
    DirectorCapability:new({name='Koya-supply-Dukan', mission='supply',template='HeloSupplyTemplate', targetzone='Dukan'})
})
zones.sangasar:addGroups({
    DirectorCapability:new({name='Sangasar-supply-Dukan', mission='supply',template='HeloSupplyTemplate', targetzone='Dukan'}),
	DirectorCapability:new({name='Sangasar-attack-Dukan-Arty', mission='attack',template='ArtilleryConvoyShort',MissionType='ARTY',Reward=250, targetzone='Dukan', type='surface',SetActiveMission = true}) -- ME zone: Arty-Sangasar-Dukan
})
zones.dukan:addGroups({
    DirectorCapability:new({name='Dukan-supply-Sangasar', mission='supply',template='HeloSupplyTemplate', targetzone='Sangasar'}),
    DirectorCapability:new({name='Dukan-supply-Koya', mission='supply',template='SupplyConvoy', targetzone='Koya', type='surface'}),
})
zones.mosulcity:addGroups({
    DirectorCapability:new({name='Mosul-supply-Tal-Afar', mission='supply',template='HeloSupplyTemplate', targetzone='Tal Afar'}),
    --GroupCommander:new({name='Mosul-supply-Qayyarah', mission='supply',template='HeloSupplyTemplate', targetzone='Qayyarah Airfield'}),
    DirectorCapability:new({name='Mosul-supply-Duhok-City', mission='supply',template='HeloSupplyTemplate', targetzone='Duhok City'}),
    DirectorCapability:new({name='Mosul-supply-Al-Tall', mission='supply',template='HeloSupplyTemplate', targetzone='Al Tall'}),
    DirectorCapability:new({name='Mosul-supply-Erbil', mission='supply',template='HeloSupplyTemplate', targetzone='Erbil Airport'}),
    DirectorCapability:new({name='Mosul-supply-hamam', mission='supply',template='HeloSupplyTemplate', targetzone='Hammam Al Alil'}),
    DirectorCapability:new({name='Mosul-attack-Erbil-Cas', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Erbil Airport'})
})
zones.duhokcity:addGroups({
    DirectorCapability:new({name='Duhuk-supply-MosulCity', mission='supply',template='SupplyConvoy', targetzone='Mosul City', type='surface'}),
    DirectorCapability:new({name='Duhuk-supply-Outpost', mission='supply',template='SupplyConvoy', targetzone='OutPost', type='surface'})
})
zones.talafar:addGroups({
	DirectorCapability:new({name='Tal-Afar-supply-MoslulCity-Convoy', mission='supply',template='SupplyConvoy', targetzone='Mosul City', type='surface'}),
	DirectorCapability:new({name='Tal Afar-attack-mosul', mission='attack',template='CasHeloTemplate',MissionType='CAS', targetzone='Mosul City'})
})
zones.altall:addGroups({
	DirectorCapability:new({name='Al-Tall-attack-Tal-Afar-Arty', mission='attack',template='ArtilleryConvoyShort',MissionType='ARTY',Reward=250, targetzone='Tal Afar', type='surface',SetActiveMission = true}) -- ME zone: Arty-Al Tall-Tal Afar
})
zones.kirkuk:addGroups({
	DirectorCapability:new({name='Kirkuk-supply-Khormato', mission='supply',template='HeloSupplyTemplate', targetzone='Khormato'}),
	DirectorCapability:new({name='Kirkuk-supply-Sarqala', mission='supply',template='HeloSupplyTemplate', targetzone='Sarqala'}),
	DirectorCapability:new({name='Kirkuk-supply-Maydan', mission='supply',template='HeloSupplyTemplate', targetzone='Maydan'}),
	DirectorCapability:new({name='Kirkuk-supply-Said-Sadiq', mission='supply',template='HeloSupplyTemplate', targetzone='Said Sadiq'}),
	DirectorCapability:new({name='Kirkuk-supply-Sulaimaniyah', mission='supply',template='HeloSupplyTemplate', targetzone='Sulaimaniyah Airport'}),
	DirectorCapability:new({name='Kirkuk-supply-Al-Abbasi', mission='supply',template='HeloSupplyTemplate', targetzone='Al Abbasi'}),
	DirectorCapability:new({name='Kirkuk-supply-Al-Sahra-Airport', mission='supply',template='HeloSupplyTemplate', targetzone='Al-Sahra Airport'}),
	DirectorCapability:new({name='Kirkuk-supply-Balad Airbase', mission='supply',template='PlaneSupplyTemplate', targetzone='Balad Airbase'}),
	DirectorCapability:new({name='Kirkuk-attack-Al-Abbasi-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Al Abbasi', type='surface',SetActiveMission = true}), -- ME zone: Arty-Kirkuk City-Al Abbasi
	DirectorCapability:new({name='Kirkuk-patrol-erbil-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Erbil Airport', Altitude = CapAltitude()})
})
zones.alsahra:addGroups({
	DirectorCapability:new({name='Sahra-supply-Balad Airbase', mission='supply',template='HeloSupplyTemplate', targetzone='Balad Airbase'}),
	DirectorCapability:new({name='Sahra-supply-Al-Asad Airbase', mission='supply',template='HeloSupplyTemplate', targetzone='Al-Asad Airbase'}),
	DirectorCapability:new({name='Sahra-supply-Kirkuk', mission='supply',template='HeloSupplyTemplate', targetzone='Kirkuk City'}),
	DirectorCapability:new({name='Sahra-supply-Al-Abbasi', mission='supply',template='HeloSupplyTemplate', targetzone='Al Abbasi'}),
	DirectorCapability:new({name='Sahra-supply-Khormato', mission='supply',template='HeloSupplyTemplate', targetzone='Khormato'}),
	DirectorCapability:new({name='Sahra-patrol-kirkuk-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Kirkuk City', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Sahra-attack-Erbil', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Erbil Airport', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Sahra-attack-Erbil-2', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Erbil Airport', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Sahra-attack-Erbil2', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Erbil Airport', Altitude = CapAltitude()}),
	DirectorCapability:new({name='sahra-attack-erbil-cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Erbil Airport',Altitude = CasAltitude()}),
	DirectorCapability:new({name='Sahra-supply-sahra-defence', mission='supply',template='SupplyConvoy', targetzone='Sahra Defence', type='surface'})
})
zones.maydan:addGroups({
	DirectorCapability:new({name='Maydan-supply-Kirkuk', mission='supply',template='HeloSupplyTemplate', targetzone='Kirkuk City'}),
	DirectorCapability:new({name='Maydan-supply-Sarqala', mission='supply',template='HeloSupplyTemplate', targetzone='Sarqala'}),
	DirectorCapability:new({name='Maydan-supply-Said-Sadiq', mission='supply',template='HeloSupplyTemplate', targetzone='Said Sadiq'}),
	DirectorCapability:new({name='Maydan-attack-Said-Sadiq-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Said Sadiq', type='surface',SetActiveMission = true}) -- ME zone: Arty-Maydan-Said Sadiq
})
zones.saidsadiq:addGroups({
	DirectorCapability:new({name='Said-Sadiq-supply-Sulaimaniyah-Convoy', mission='supply',template='SupplyConvoy', targetzone='Sulaimaniyah Airport', type='surface'}),
	DirectorCapability:new({name='Said-Sadiq-supply-Sulaimaniyah', mission='supply',template='HeloSupplyTemplate', targetzone='Sulaimaniyah Airport'}),
	DirectorCapability:new({name='Said-Sadiq-supply-maydan', mission='supply',template='HeloSupplyTemplate', targetzone='Maydan'}),
	DirectorCapability:new({name='Said-Sadiq-attack-Sulaimaniyah-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Sulaimaniyah Airport', type='surface',SetActiveMission = true}) -- ME zone: Arty-Said Sadiq-Sulaimaniyah Airport
})
zones.khormato:addGroups({
	DirectorCapability:new({name='Khormato-supply-Kirkuk', mission='supply',template='SupplyConvoy', targetzone='Kirkuk City', type='surface'}),
	DirectorCapability:new({name='Khormato-supply-Sarqala', mission='supply',template='SupplyConvoy', targetzone='Sarqala', type='surface'}),
	DirectorCapability:new({name='Khormato-supply-Al-Sahra', mission='supply',template='HeloSupplyTemplate', targetzone='Al-Sahra Airport'}),
	DirectorCapability:new({name='Khormato-attack-Sarqala-Arty', mission='attack',template='ArtilleryConvoyShort',MissionType='ARTY',Reward=250, targetzone='Sarqala', type='surface',SetActiveMission = true}), -- ME zone: Arty-Khormato-Sarqala
	DirectorCapability:new({name='Khormato-patrol-said', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Said Sadiq', Altitude = CapAltitude()})
})
zones.fallujah:addGroups({
	DirectorCapability:new({name='Faljuta-supply-ramadi', mission='supply',template='SupplyConvoy', targetzone='Ramadi', type='surface'}),
	DirectorCapability:new({name='Fallujah-attack-Ramadi-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Ramadi', type='surface',SetActiveMission = true}) -- ME zone: Arty-Fallujah-Ramadi
})
zones.alabbasi:addGroups({
	DirectorCapability:new({name='alabbasi-supply-Qayyarah-Airfield', mission='supply',template='HeloSupplyTemplate', targetzone='Qayyarah Airfield'}),
	DirectorCapability:new({name='alabbasi-supply-Kirkuk City', mission='supply',template='HeloSupplyTemplate', targetzone='Kirkuk City'}),
	DirectorCapability:new({name='Al-Abbasi-attack-Qayyarah-Arty', mission='attack',template='ArtilleryConvoyShort',MissionType='ARTY',Reward=250, targetzone='Qayyarah Airfield', type='surface',SetActiveMission = true}) -- ME zone: Arty-Al Abbasi-Qayyarah Airfield
})
zones.sulaimaniyah:addGroups({
	DirectorCapability:new({name='Sulaimaniyah-supply-Saidsadiq-convoy', mission='supply',template='SupplyConvoy', targetzone='Said Sadiq', type='surface'}),
	DirectorCapability:new({name='Sulaimaniyah-attack-erbil', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Erbil Airport', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Sulaimaniyah-attack-erbil2', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Erbil Airport', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Sulaimaniyah-attack-sahra-cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Al-Sahra Airport', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Sulaimaniyah-supply-maydan', mission='supply',template='HeloSupplyTemplate', targetzone='Maydan'}),
	DirectorCapability:new({name='Sulaimaniyah-supply-Erbil', mission='supply',template='PlaneSupplyTemplate', targetzone='Erbil Airport'}),
	DirectorCapability:new({name='Sulaimaniyah-supply-Mosul', mission='supply',template='PlaneSupplyTemplate', targetzone='Mosul City'}),
	DirectorCapability:new({name='Sulaimaniyah-supply-Sahra', mission='supply',template='PlaneSupplyTemplate', targetzone='Al-Sahra Airport'}),
})
zones.qayyarah:addGroups({
	DirectorCapability:new({name='Qayyarah-patrol-mosulCity-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Mosul City', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Qayyarah-attack-erbilAirport-Cas', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Erbil Airport', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Qayyarah-supply-al-tall', mission='supply',template='HeloSupplyTemplate', targetzone='Al Tall'}),
	DirectorCapability:new({name='Qayyarah-supply-Hammam', mission='supply',template='HeloSupplyTemplate', targetzone='Hammam Al Alil'}),
	DirectorCapability:new({name='Qayyarah-supply-Al-Abbasi', mission='supply',template='HeloSupplyTemplate', targetzone='Al Abbasi'}),
	DirectorCapability:new({name='Qayyarah-attack-Al-Tall-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Al Tall', type='surface',SetActiveMission = true}) -- ME zone: Arty-Qayyarah Airfield-Al Tall
})
zones.sarqala:addGroups({
	DirectorCapability:new({name='Sarqala-supply-Khormato-Convoy', mission='supply',template='SupplyConvoy', targetzone='Khormato', type='surface'}),
	DirectorCapability:new({name='Sarqala-supply-Khormato', mission='supply',template='HeloSupplyTemplate', targetzone='Khormato'}),
	DirectorCapability:new({name='Sarqala-attack-Maydan-Arty', mission='attack',template='ArtilleryConvoyShort',MissionType='ARTY',Reward=250, targetzone='Maydan', type='surface',SetActiveMission = true}) -- ME zone: Arty-Sarqala-Maydan
})
zones.baladairbase:addGroups({
	DirectorCapability:new({name='Balad Airbase-supply-Sahra', mission='supply',template='HeloSupplyTemplate', targetzone='Al-Salam Airbase'}),
	DirectorCapability:new({name='Balad Airbase-Balad-Defence', mission='supply',template='SupplyConvoy', targetzone='Balad Defence',type='surface'}),
	DirectorCapability:new({name='Balad-Airbase-patrol-Sahra-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Al-Sahra Airport', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Balad-Airbase-patrol-kirkuk', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Kirkuk City', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Balad Airbase-supply-Fallujah', mission='supply',template='HeloSupplyTemplate', targetzone='Fallujah'}),
	DirectorCapability:new({name='Balad Airbase-attack-Sahra-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Al-Sahra Airport', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Balad Airbase-attack-Sarqala-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Sarqala', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Balad Airbase-Khormato-Sarqala-Cas', mission='attack',template='CasPlaneTemplate',MissionType='CAS', targetzone='Khormato', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Balad Airbase-supply-Al-Sahra', mission='supply',template='PlaneSupplyTemplate', targetzone='Al-Sahra Airport'}),
	DirectorCapability:new({name='Balad Airbase-supply-al-asad', mission='supply',template='PlaneSupplyTemplate', targetzone='Al-Asad Airbase'})
})

zones.alasadairbase:addGroups({
	DirectorCapability:new({name='Al-Asad Airbase-supply-Ramadi', mission='supply',template='HeloSupplyTemplate', targetzone='Ramadi'}),
	DirectorCapability:new({name='asad-patrol-sahra-Cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Al-Sahra Airport', Altitude = CapAltitude()}),
	DirectorCapability:new({name='asad-attack-sahra-RunwayStrike', mission='attack',template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Al-Sahra Airport', Altitude = RunwayStrikeAltitude()}),
})

zones.ramadi:addGroups({
	DirectorCapability:new({name='Ramadi-supply-Fallujah', mission='supply',template='SupplyConvoy', targetzone='Fallujah', type='surface'}),
	DirectorCapability:new({name='Ramadi-supply-ramadi-sam', mission='supply',template='SupplyConvoy', targetzone='Ramadi SAM', type='surface'})
})

zones.alsalamairbase:addGroups({
	DirectorCapability:new({name='Salam-Airbase-supply-samwest', mission='supply',template='SupplyConvoy', targetzone='SAM West', type='surface'}),
	DirectorCapability:new({name='Salam-Airbase-supply-sameast', mission='supply',template='SupplyConvoy', targetzone='SAM East', type='surface'}),
	DirectorCapability:new({name='Salam-Airbase-supply-SAM South', mission='supply',template='SupplyConvoy', targetzone='SAM South', type='surface'}),
	DirectorCapability:new({name='Al-Salam Airbase-supply-Fallujah', mission='supply',template='SupplyConvoy', targetzone='Fallujah', type='surface'}),
	DirectorCapability:new({name='Salam-Airbase-supply-Balad Airbase', mission='supply',template='PlaneSupplyTemplate', targetzone='Balad Airbase'}),
	DirectorCapability:new({name='Al-Salam-Airbase-attack-Balad-Airbase-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Balad Airbase', type='surface',SetActiveMission = true}), -- ME zone: Arty-Al-Salam Airbase-Balad Airbase
	DirectorCapability:new({name='Salam-patrol-sahra-cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Al-Sahra Airport', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Salam-patrol-Balad-cap', mission='patrol',template='CapPlaneTemplate', MissionType='CAP', targetzone='Balad Airbase', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Salam-attack-balad-cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Balad Airbase', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Salam-attack-balad-cas', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Balad Airbase', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Salam-attack-sahra-cap', mission='attack',template='CapPlaneTemplate', MissionType='CAP', targetzone='Al-Sahra Airport', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Salam-attack-sahra-cas', mission='attack',template='CasPlaneTemplate', MissionType='CAS', targetzone='Al-Sahra Airport', Altitude = CasAltitude()}),
})


for i,v in pairs(zones) do
	bc:addZone(v)
end

zones.bashurairport.LogisticCenter = true

zones.barzan.LogisticCenter = true

zones.bashurairport.airbaseName = 'Bashur Airport'
zones.bashurairport.c130DeliveryOrigin = "fixed"
zones.erbilairport.airbaseName = 'Erbil International Airport'
zones.qayyarah.airbaseName = 'Qayyarah Airfield West'
zones.sulaimaniyah.airbaseName = 'Sulaimaniyah International Airport'
zones.sulaimaniyah.c130DeliveryOrigin = "dynamic"
zones.alsahra.airbaseName = 'Al-Sahra Airport'
zones.alsahra.c130DeliveryOrigin = "fixed"
zones.barzan.airbaseName = 'Barzan'
zones.chamanki.airbaseName = 'Chamanki'
zones.outpost.airbaseName = 'OutPost'
zones.fobsamarra.airbaseName = 'FOB Samarra'
zones.fobtherethar.airbaseName = 'FOB Therethar'
zones.saidsadiq.airbaseName = 'Said Sadiq'
zones.maydan.airbaseName = 'Maydan'
zones.sarqala.airbaseName = 'Sarqala'
zones.alabbasi.airbaseName = 'Al Abbasi'
zones.talafar.airbaseName = 'Tal Afar'
zones.duhokcity.airbaseName = 'Duhok City'
zones.khormato.airbaseName = 'Khormato'
zones.mosulcity.airbaseName = 'Mosul International Airport'
zones.mosulcity.c130DeliveryOrigin = "fixed"
zones.alsalamairbase.airbaseName = 'Al-Salam Airbase'
zones.ramadi.airbaseName = 'Ramadi'
zones.baladairbase.airbaseName = 'Balad Airbase'
zones.alasadairbase.airbaseName = 'Al-Asad Airbase'
zones.kirkuk.airbaseName = 'Kirkuk International Airport'
zones.kirkuk.c130DeliveryOrigin = "fixed"
zones.dukan.airbaseName = 'Dukan'
zones.koya.airbaseName = 'Koya'


bc:addConnection("Bashur Airport","Erbil Airport")
bc:addConnection("Barzan","Chamanki")
bc:addConnection("Chamanki","OutPost")
bc:addConnection("OutPost","Duhok City")
bc:addConnection("Erbil Airport","Erbil Defence")
bc:addConnection("Duhok City","Mosul City")
bc:addConnection("Erbil Airport","Barzan")
bc:addConnection("Erbil Airport","Koya")
bc:addConnection("Koya","Dukan")
bc:addConnection("Dukan","Sangasar")
bc:addConnection("Mosul City","Hammam Al Alil")
bc:addConnection("Mosul City","Tal Afar")
bc:addConnection("Tal Afar","Al Tall")
bc:addConnection("Al Tall","Qayyarah Airfield")
bc:addConnection("Qayyarah Airfield","Chemsite")
bc:addConnection("Qayyarah Airfield","Al Abbasi")
bc:addConnection("Al Abbasi","Kirkuk City")
bc:addConnection("Kirkuk City","Sulaimaniyah Airport")
bc:addConnection("Sulaimaniyah Airport","Said Sadiq")
bc:addConnection("Said Sadiq","Maydan")
bc:addConnection("Maydan","Sarqala")
bc:addConnection("Sarqala","Khormato")
bc:addConnection("Khormato","Al-Sahra Airport")
bc:addConnection("Al-Sahra Airport","FOB Therethar")
bc:addConnection("Al-Sahra Airport","Sahra Defence")
bc:addConnection("FOB Therethar","Al-Asad Airbase")
bc:addConnection("Al-Asad Airbase","Ramadi")


bc:addConnection("FOB Samarra","Balad Airbase")
bc:addConnection("Balad Airbase","Al-Salam Airbase")
bc:addConnection("Balad Airbase","Balad Defence")
bc:addConnection("Balad Airbase","SecretTechFacility")
bc:addConnection("Al-Salam Airbase","SAM East")
bc:addConnection("Al-Salam Airbase","SAM West")
bc:addConnection("Al-Salam Airbase","SAM South")
bc:addConnection("Al-Salam Airbase","Oil production Site")
bc:addConnection("Al-Salam Airbase","Uranium enrichment Site")
bc:addConnection("Oil production Site","Scud City")
bc:addConnection("Ramadi","Fallujah")
bc:addConnection("Ramadi","FOB Samarra")

bc:addConnection("Ramadi","Ramadi SAM")
bc:addConnection("Al-Asad Airbase","InsurgentCamp")
bc:addConnection("Qayyarah Airfield","MiningFacility")
bc:addHiddenConnection("Balad Airbase","Kirkuk City")
bc:addHiddenConnection("Balad Airbase","Sulaimaniyah Airport")
bc:addHiddenConnection("Balad Airbase","Al Abbasi")
bc:addHiddenConnection("Balad Airbase","Al-Sahra Airport")
bc:addHiddenConnection("Balad Airbase","Al-Asad Airbase")
bc:addHiddenConnection("Balad Airbase","Maydan")
bc:addHiddenConnection("Balad Airbase","Khormato")
bc:addHiddenConnection("Al-Sahra Airport","Al Abbasi")
bc:addHiddenConnection("Al-Sahra Airport","Kirkuk City")
bc:addHiddenConnection("Al-Sahra Airport","Sulaimaniyah Airport")
bc:addHiddenConnection("Al-Sahra Airport","Qayyarah Airfield")
bc:addHiddenConnection("Al-Sahra Airport","Erbil Airport")
bc:addHiddenConnection("Kirkuk City","Erbil Airport")
bc:addHiddenConnection("Kirkuk City","Mosul City")
bc:addHiddenConnection("Kirkuk City","Qayyarah Airfield")
bc:addHiddenConnection("Mosul City","Erbil Airport")
bc:addHiddenConnection("Al-Salam Airbase","Ramadi")
bc:addHiddenConnection("Al-Salam Airbase","Fallujah")
bc:addHiddenConnection("Al-Salam Airbase","Al-Sahra Airport")
bc:addHiddenConnection("Al-Salam Airbase","Khormato")
bc:addHiddenConnection("Al-Salam Airbase","Sarqala")
bc:addHiddenConnection("Al-Salam Airbase","Al-Asad Airbase")
bc:addHiddenConnection("Mosul City","Al Tall")
bc:addHiddenConnection("Sulaimaniyah Airport","Erbil Airport")
bc:addHiddenConnection("Sulaimaniyah Airport","InsurgentCamp")
bc:addHiddenConnection("Qayyarah Airfield","Hammam Al Alil")
bc:addHiddenConnection("Qayyarah Airfield","Tal Afar")
bc:addHiddenConnection("Qayyarah Airfield","Erbil Airport")

TheaterInfrastructure = {}
TheaterRegions = {
	{
		id = "erbil_air_network",
		kind = "air_network",
		name = "Erbil Air Network",
		zones = {
			{ name = "Erbil Airport", role = "core" },
			{ name = "Erbil Defence", role = "defence" },
			{ name = "Koya", role = "member" },
			{ name = "Dukan", role = "member" },
			{ name = "Sangasar", role = "member" },
		},
	},
	{
		id = "nineveh_corridor",
		kind = "strategic_corridor",
		name = "Nineveh Corridor",
		zones = {
			{ name = "Mosul City", role = "core" },
			{ name = "Hammam Al Alil", role = "member" },
			{ name = "Tal Afar", role = "member" },
			{ name = "Al Tall", role = "member" },
			{ name = "Qayyarah Airfield", role = "member" },
		},
	},
	{
		id = "kirkuk_sulaimaniyah_network",
		kind = "air_network",
		name = "Kirkuk and Sulaimaniyah",
		zones = {
			{ name = "Al Abbasi", role = "foothold" },
			{ name = "Kirkuk City", role = "core" },
			{ name = "Sulaimaniyah Airport", role = "member" },
			{ name = "Said Sadiq", role = "member" },
			{ name = "Maydan", role = "member" },
			{ name = "Sarqala", role = "member" },
			{ name = "Khormato", role = "member" },
		},
	},
	{
		id = "sahra_air_defence",
		kind = "air_defence",
		name = "Al-Sahra Air Defence",
		zones = {
			{ name = "Al-Sahra Airport", role = "core" },
			{ name = "Sahra Defence", role = "defence" },
		},
	},
	{
		id = "ramadi_air_defence",
		kind = "air_defence",
		name = "Ramadi Air Defence",
		zones = {
			{ name = "Ramadi", role = "core" },
			{ name = "Ramadi SAM", role = "defence" },
		},
	},
	{
		id = "balad_air_defence",
		kind = "air_defence",
		name = "Balad Air Defence",
		zones = {
			{ name = "Balad Airbase", role = "core" },
			{ name = "Balad Defence", role = "defence" },
		},
	},
	{
		id = "baghdad_air_defence",
		kind = "air_defence",
		name = "Baghdad Air Defence",
		zones = {
			{ name = "Al-Salam Airbase", role = "core" },
			{ name = "SAM East", role = "defence" },
			{ name = "SAM West", role = "defence" },
			{ name = "SAM South", role = "defence" },
		},
	},
}
TheaterAreas = {
	{
		id = "kurdistan_foothold",
		kind = "mountain_corridor",
		name = "Kurdistan Foothold",
		regions = { "erbil_air_network" },
		zones = {
			{ name = "Bashur Airport", role = "hub" },
			{ name = "Barzan", role = "gateway" },
			{ name = "Chamanki", role = "approach" },
			{ name = "OutPost", role = "approach" },
			{ name = "Duhok City", role = "gateway" },
		},
	},
	{
		id = "nineveh",
		kind = "strategic_corridor",
		name = "Nineveh",
		regions = { "nineveh_corridor" },
		zones = {
			{ name = "Chemsite", role = "resource" },
			{ name = "MiningFacility", role = "resource" },
		},
	},
	{
		id = "kirkuk_sulaimaniyah",
		kind = "air_network",
		name = "Kirkuk and Sulaimaniyah",
		regions = { "kirkuk_sulaimaniyah_network" },
	},
	{
		id = "sahra_gateway",
		kind = "strategic_corridor",
		name = "Al-Sahra Gateway",
		regions = { "sahra_air_defence" },
		zones = {
			{ name = "FOB Therethar", role = "gateway" },
		},
	},
	{
		id = "western_iraq",
		kind = "strategic_corridor",
		name = "Western Iraq",
		regions = { "ramadi_air_defence" },
		zones = {
			{ name = "Al-Asad Airbase", role = "hub" },
			{ name = "InsurgentCamp", role = "support" },
			{ name = "Fallujah", role = "gateway" },
			{ name = "FOB Samarra", role = "gateway" },
		},
	},
	{
		id = "baghdad",
		kind = "strategic_hinterland",
		name = "Baghdad and Central Iraq",
		regions = {
			"balad_air_defence",
			"baghdad_air_defence",
		},
		zones = {
			{ name = "SecretTechFacility", role = "infrastructure" },
			{ name = "Oil production Site", role = "resource" },
			{ name = "Uranium enrichment Site", role = "infrastructure" },
			{ name = "Scud City", role = "infrastructure" },
		},
	},
}


zones.secrettechfacility:addCriticalObject('SecretTechFacility1')
zones.secrettechfacility:addCriticalObject('SecretTechFacility2')
zones.secrettechfacility:addCriticalObject('SecretTechFacility3')
zones.secrettechfacility:addCriticalObject('SecretTechFacility4')
zones.secrettechfacility:addCriticalObject('SecretTechFacility5')

missions = {
    Barzan = {	
        zone = "Barzan",
        missionGroup = "MissionGroupBarzan",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Barzan"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Barzan"),
        TargetZone = "Chamanki",
        MissionType = "Escort",
		radius = 2000,
		flag = 101,
		ActivateZone = "barzanhidden"
    },
    Chamanki = {
        zone = "Chamanki",
        missionGroup = "MissionGroupChamanki",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Chamanki"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Chamanki"),
        TargetZone = "OutPost",
        MissionType = "Escort",
		radius = 2000,
		flag = 111,
		ActivateZone = "chamankihidden"
    },
    OutPost = {	
        zone = "OutPost",
        missionGroup = "MissionGroupOutpost",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Outpost"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Outpost"),
        TargetZone = "Duhok City",
        MissionType = "Escort",
		radius = 2500,
		flag = 121,
		ActivateZone = "outposthidden"
    },
	Ramadi = {	
        zone = "Ramadi",
        missionGroup = "MissionGroupRamadi",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Ramadi"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Ramadi"),
        TargetZone = "Fallujah",
        MissionType = "Escort",
		radius = 3000,
		flag = 131,
		ActivateZone = "ramadihidden"
    },
	Koya = {
        zone = "Koya",
        missionGroup = "MissionGroupKoya",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Koya"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Koya"),
        TargetZone = "Dukan",
        MissionType = "Escort",
		radius = 3000,
		flag = 141,
		ActivateZone = "koyahidden"
    },
	Dukan = {
        zone = "Dukan",
        missionGroup = "MissionGroupDukan",
        menuTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Dukan"),
        missionTitle = LTFormat("CA_MISSION_GROUND_ESCORT_TITLE", "Dukan"),
        TargetZone = "Sangasar",
        MissionType = "Escort",
		radius = 3000,
		flag = 151,
		ActivateZone = "dukanhidden"
    }
}

function SpawnFriendlyAssets()

end
SCHEDULER:New(nil,SpawnFriendlyAssets,{},5,0)


function checkAndDisableFriendlyZones()


	if zones.kirkuk.side == 2 or zones.sulaimaniyah.side == 2 and not zones.hidden2.firstCaptureByRed then
		zones.hidden2:MakeZoneRedAndUpgrade()
		zones.hidden1:DestroyHiddenZone()
	end
	if zones.alsahra.side == 2 and not zones.hidden5.firstCaptureByRed then
		zones.hidden5:MakeZoneRedAndUpgrade()
		zones.hidden3:DestroyHiddenZone()
	end	
end

SCHEDULER:New(nil,checkAndDisableFriendlyZones,{},3,0)

zones.chemsite:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
end, 'disablechemsite1', nil, {disablesZone = true})


zones.chemsite:registerTrigger('destroyed', function(event, sender) 
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("IRAQ_EVENT_CHEMICAL_SITE_DESTROYED"),20)
end, 'disablechemsite2')

zones.miningfacility:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("IRAQ_EVENT_MINING_FACILITY_CLEARED"),20)
end, 'disableminingfacility', nil, {disablesZone = true})


zones.secrettechfacility:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
end, 'disablesecrettechfacility1', nil, {disablesZone = true})

zones.secrettechfacility:registerTrigger('destroyed', function(event, sender) 
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("IRAQ_EVENT_SECRET_TECH_DISABLED"),20)
end, 'disablesecrettechfacility2')

zones.oilsite:registerTrigger('destroyed', function(event, sender)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("IRAQ_EVENT_OIL_PRODUCTION_DISABLED"),20)
end, 'disableoilsite')

zones.uranium:registerTrigger('destroyed', function(event, sender)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("IRAQ_EVENT_URANIUM_ENRICHMENT_DISABLED"),20)
end, 'disableuranium')

zones.scudcity:registerTrigger('destroyed', function(event, sender)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("IRAQ_EVENT_SCUD_CITY_DESTROYED"),20)
end, 'disablescudcity')

zones.insurgentcamp:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("IRAQ_EVENT_INSURGENT_CAMP_DESTROYED"),20)
end, 'disableinsurgentcamp', nil, {disablesZone = true})

zones.erbildefence:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("IRAQ_EVENT_ENEMY_SAM_DESTROYED"),20)
end, 'disableerbildefencesambravo', nil, {disablesZone = true})

zones.sameast:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("IRAQ_EVENT_ENEMY_SAM_DESTROYED"),20)
end, 'disablesameastsamcharlie', nil, {disablesZone = true})

zones.samwest:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("IRAQ_EVENT_ENEMY_SAM_DESTROYED"),20)
end, 'disablesamwestsamdelta', nil, {disablesZone = true})

zones.samsouth:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("IRAQ_EVENT_ENEMY_SAM_DESTROYED"),20)
end, 'disablesamsouthsamecho', nil, {disablesZone = true})

zones.ramadisam:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("IRAQ_EVENT_ENEMY_SAM_DESTROYED"),20)
end, 'disabledisableramadisam', nil, {disablesZone = true})

zones.sahradefence:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("IRAQ_EVENT_ENEMY_SAM_DESTROYED"),20)
end, 'disablesahradefence', nil, {disablesZone = true})

zones.baladdefence:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("IRAQ_EVENT_ENEMY_SAM_DESTROYED"),20)
end, 'disablebaladdefence', nil, {disablesZone = true})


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
		'Red Armour Group',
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
	if not DisableZonePatrol then bc:roamGroupsToLocalSubZone(roamPrefixes, 30, nil, { groupMin = 10, groupMax = 45, zoneMin = 120, zoneMax = 360, cycleMin = 420, cycleMax = 720 }) end
end,{},30,0)

-----------------------------------------------DYNAMIC SHOP ------------------------------------------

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
			'Erbil Airport',
			'Qayyarah Airfield',
			'Sulaimaniyah Airport',
			'Al-Sahra Airport',
			'Al-Salam Airbase',
			'Balad Airbase',
			'Al-Asad Airbase',
		},
		recoveryMinRunwayLengthMeters = 2195,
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


Group.getByName('ewAircraft'):destroy()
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
	if params.zone and (not params.zone.suspended or params.zone._idleSuspended) then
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
	if params.zone and params.zone.side == 2 then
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

-----------------------------------------------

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
if UseStatics == true then
end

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
    "Bashur Airport",
    "Erbil Airport",
    "Mosul City",
    "Hammam Al Alil",
    "Duhok City",
    "Tal Afar",
    "Al Tall",
    "Qayyarah Airfield",
    "Al Abbasi",
    "Kirkuk City",
    "Sulaimaniyah Airport",
    "Said Sadiq",
    "Al-Sahra Airport",
    "Barzan",
    "Chamanki",
    "OutPost",
    "Maydan",
    "Sarqala",
    "Khormato",
    "Balad Airbase",
    "Al-Salam Airbase",
    "Fallujah",
    "Ramadi",
    "Al-Asad Airbase",
    "FOB Samarra",
    "FOB Therethar",
    "Erbil Defence",
    "SAM East",
    "SAM West",
    "SAM South",
    "Ramadi SAM",
	"Koya",
	"Dukan",
	"Sangasar"
}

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
bc:buildConnectionMap()
DynamicConvoy.InitTargetTails(15)
DynamicConvoy.InitRoadPathCacheFromCommanders(GroupCommanders)
PrecomputeLandingSpots()
BuildAirbaseParkingClusterCache()
Frontline.BuildFromZones(bc.indexedZones)
Frontline.ReindexZoneCalcs()
bc:buildCapSpawnBuckets()
startWarehousePersistence()
local HuntNumber = SplashDamage and math.random(8,15) or math.random(6,15)
local AirHuntNumber = math.random(4,8)
bc:initHunter(HuntNumber, AirHuntNumber)
SCHEDULER:New(nil, function() bc:_buildHunterBaseList() end, {}, 1)

SCHEDULER:New(nil, function() spawnAwacs(1,nil,10) end, {}, 5)
SCHEDULER:New(nil, function() spawnAwacs(2,nil,10) end, {}, 6)

AWACS_CFG = {
    [1] = { alt=30000, speed=350, hdg=270, leg=15, sep=100 }, -- red
    [2] = { alt=30000, speed=350, hdg=270, leg=15, sep=75 }   -- blue
}

GlobalSettings.autoSuspendNmBlue = 80   		-- suspend blue zones deeper than this nm
GlobalSettings.autoSuspendNmRed = 90   		-- suspend red zones deeper than this nm
evc = EventCommander:new({ decissionFrequency=30*60, decissionVariance=30*60, skipChance = 15, strikeFrequency=5*60})
mc = MissionCommander:new({side = 2, battleCommander = bc, checkFrequency = 60})

DynamicHybridConfig = DynamicHybridConfig or {
	enabled = true,
	runOnce = true,
	enablePatrol = false,
	airMaxNm = 120,
	heloCasMaxNm = 40,
	minGroundAttackNm = 10,
	surfaceMaxNm = 40,
	minTargetNm = 10,
	filterDelaySec = 5,
	minCapAttackNm = 35,
	minPlaneAttackNm = 25,
	minHeloAttackNm = 15,
	minSeadAttackNm = 40,
	minLongRangeSeadAttackNm = 60,
	forcedZoneCapabilities = {
		["Mosul City"] = { groundAttack = true },
		["Sulaimaniyah Airport"] = { groundAttack = true },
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
evc:init()


local iraqScudEvent = {
	id='scuds',
	action = function(event)
		local source = bc.indexedZones['Scud City']
		local sourceOwner = {side=1, zoneCommander=source}
		sourceOwner.idleAttackIsActive = function()
			return not fired and sourceOwner.nativeGroup and sourceOwner.nativeGroup:isExist() and sourceOwner.nativeGroup:getSize() > 0 or false
		end
		mc:launchIdleAttack(event, sourceOwner, source, function()
			sourceOwner.nativeGroup = Group.getByName('ScudCity-Fixed')
			if not sourceOwner.nativeGroup then return false end
			timer.scheduleFunction(function(param, time)
				local launcher = Group.getByName('ScudCity-Fixed')
				if launcher then
					local tgts = {'Al-Salam Airbase', 'Fallujah', 'Ramadi', 'Al-Asad Airbase', 'Al-Sahra Airport',
						'Khormato', 'Sarqala', 'Maydan'}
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
						if bc:_fireAtResolvedZone(choice, nativeLauncher, true, 8) then return false end
						choice._idleAttackHold = true
					fired = true
					trigger.action.outTextForCoalition(2, L10N:Format("IRAQ_EVENT_SCUDS_LAUNCHING", choice.zone), 15)
						return true
					end, {nativeLauncher:getUnit(1):getPoint(), choice._cz.point})
				end
			end, {}, timer.getTime()+(20*60))
			return true
		end, {source._cz.point})
	end,
	canExecute = function(event)
		if event._idleAttackPendingLaunch then return false end
		if fired then return false end
		local source = bc:getZoneByName('Scud City')
		local ScudGroup = GROUP:FindByName('ScudCity-Fixed')
		if not ScudGroup and not source._idleSuspended then return false end
		if source.side ~= 1 or (source.suspended and not source._idleSuspended) then return false end
		local triggers = {'Balad Airbase', 'Al-Sahra Airport', 'Khormato', 'Sarqala'}
		for _,v in ipairs(triggers) do
			local zone = bc:getZoneByName(v)
			if zone.side == 2 and (not zone.suspended or zone._idleSuspended) then
				return true
			end
		end
		return false
	end
}
evc:addEvent(iraqScudEvent)

mc:trackMission({idleAttackEvent=iraqScudEvent, isActive=function() return false end})


local CargoIntercept_COOLDOWN = 1800
local lastCargoIntercept_COOLDOWN  = -CargoIntercept_COOLDOWN
Group.getByName('evt-cargointercept1'):destroy()
Group.getByName('evt-cargointercept2'):destroy()
Group.getByName('evt-cargointercept3'):destroy()
local cargoDieEvent = nil
evc:addEvent({
	id = 'cargointercept',
	action = function()
		local planes
		local balad = bc.indexedZones['Balad Airbase']
		local qayyarah = bc.indexedZones['Qayyarah Airfield']
		local alSahra = bc.indexedZones['Al-Sahra Airport']
		if balad.side == 1 and (not balad.suspended or balad._idleSuspended) then
			planes = { 'evt-cargointercept1' }
		elseif qayyarah.side == 1 and (not qayyarah.suspended or qayyarah._idleSuspended) then
			planes = { 'evt-cargointercept2' }
		elseif alSahra.side == 1 and (not alSahra.suspended or alSahra._idleSuspended) then
			planes = { 'evt-cargointercept3' }
		else
			return
		end
		RespawnGroup(planes[1])
		local u = Group.getByName(planes[1]):getUnit(1)
		if u then RegisterUnitTarget(u:getName(),250,L10N:Get("SYRIA_MISSION_INTERCEPT_CARGO_TITLE"),'cargointercept') end
	end,
	canExecute = function()
		if ActiveMission['cargointercept'] then return false end
		if timer.getTime() - lastCargoIntercept_COOLDOWN < CargoIntercept_COOLDOWN then return false end
		if math.random(1,100) < 70 then return false end
		local balad = bc.indexedZones['Balad Airbase']
		local qayyarah = bc.indexedZones['Qayyarah Airfield']
		local alSahra = bc.indexedZones['Al-Sahra Airport']
		if (balad.side == 2 and qayyarah.side == 2 and alSahra.side == 2)
		or (balad.suspended and not balad._idleSuspended
		and qayyarah.suspended and not qayyarah._idleSuspended
		and alSahra.suspended and not alSahra._idleSuspended) then return false end
		if Group.getByName('evt-cargointercept1') then return false end
		if Group.getByName('evt-cargointercept2') then return false end
		if Group.getByName('evt-cargointercept3') then return false end
		return true
	end
})

mc:trackMission({
    title = LTGet("SYRIA_MISSION_INTERCEPT_CARGO_TITLE"),
    description = LTGet("IRAQ_MISSION_INTERCEPT_CARGO_DESC"),
    messageStart = L10N:Get("SYRIA_MISSION_INTERCEPT_CARGO_START"),
    messageEnd =function() lastCargoIntercept_COOLDOWN=timer.getTime() return L10N:Get("SYRIA_MISSION_INTERCEPT_CARGO_END") end,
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
		bc:cancelGroupTargetMission('cas', 2)
    end,
	isActive = function()
		if not ActiveMission['cas'] then return false end
		if Group.getByName(attackGrp) then return true end
		ActiveMission['cas'] = nil
		return false
	end
})
local sceneryList = {
  ["RightHandMan"] = {SCENERY:FindByZoneName("RightHandMan")},
  ["StrikeTarget"] = {SCENERY:FindByZoneName("StrikeTarget")},
  ["StrikeTarget1"] = {SCENERY:FindByZoneName("StrikeTarget1")},
  ["StrikeTarget2"] = {SCENERY:FindByZoneName("StrikeTarget2")},
  ["StrikeTarget3"] = {SCENERY:FindByZoneName("StrikeTarget3")},
  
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

-- mission Al-Baghdadi associate
Group.getByName('KanaqinConvoy'):destroy()
Group.getByName('KanaqinConvoy-1'):destroy()
Group.getByName('KanaqinConvoy-2'):destroy()
evc:addEvent({
	id='FindHimInKanaqin',
	StrikeMission = true,
	action = function()
		RespawnGroup('KanaqinConvoy')
		RespawnGroup('KanaqinConvoy-1')
		local setBluePlayers = SET_CLIENT:New():FilterCategories({ "plane", "helicopter" }):FilterCoalitions("blue"):FilterActive(true):FilterStart()
		local convoyZone = ZONE:New("ConvoyZone")
		convoyZone:Trigger(setBluePlayers)

		function convoyZone:OnAfterEnteredZone(From, Event, To, Client)
			if not Client or not Client:IsAlive() then return end
			trigger.action.setUserFlag("ConvoyMove", 1)
		end
	end,
	canExecute = function()
		if CustomFlags["FindHimInKanaqin"] then return false end
		if ActiveMission['FindHimInKanaqin'] then return false end
		if Group.getByName('KanaqinConvoy') then return false end
		if bc:getZoneByName('Kirkuk City').side ~= 2 and bc:getZoneByName('Balad Airbase').side ~= 2 then return false end
		return true
end
})

mc:trackMission({
	title = LTGet("IRAQ_MISSION_BAGHDADI_ASSOCIATE_TITLE"),
	description = LTGet("IRAQ_MISSION_BAGHDADI_ASSOCIATE_DESC"),
	messageStart = L10N:Get("IRAQ_MISSION_BAGHDADI_ASSOCIATE_START"),
	messageEnd = L10N:Get("IRAQ_MISSION_BAGHDADI_ASSOCIATE_END"),
	startAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
		bc:cancelGroupTargetMission('FindHimInKanaqin')
	end,
	missionFail = function()
		if not IsGroupActive('KanaqinConvoy') and IsGroupActive('KanaqinConvoy-1') then
			trigger.action.outTextForCoalition(2, L10N:Get("IRAQ_MISSION_CONVOY_DESTROYED_FAILED"), 10)
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
			bc:cancelGroupTargetMission('FindHimInKanaqin')
			destroyGroupIfActive('KanaqinConvoy-2')
			destroyGroupIfActive('KanaqinConvoy-1')
			return true
		end
		return false
	end,
	isActive = function()
		if CustomFlags["FindHimInKanaqin"] then return false end
		if bc:getZoneByName('Al-Sahra Airport').side ~= 2 and bc:getZoneByName('Balad Airbase').side ~= 2 then return false end
		if not ActiveMission['FindHimInKanaqin'] then return false end
		if Group.getByName('KanaqinConvoy') then return true end
		if Group.getByName('KanaqinConvoy-1') then return true end
		if Group.getByName('KanaqinConvoy-2') then return true end
		ActiveMission['FindHimInKanaqin'] = nil
		return false
	end
})
-- end of Al-Baghdadi associate

-- strike target 2

Group.getByName('Red SAM SHORAD SA-8 StrikeTarget2'):destroy()
evc:addEvent({
	id='StrikeTarget2',
	StrikeMission = true,
	action = function()
	local tgt = sceneryList['StrikeTarget2'][1] or SCENERY:FindByZoneName('StrikeTarget2')
	if not tgt then
		trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "StrikeTarget2"),30)
		return
	end
		if isRedTemplateEnabled("SA-8") then
			RespawnGroup('Red SAM SHORAD SA-8 StrikeTarget2')
		end
		RegisterScoreTarget('StrikeTarget2',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("IRAQ_MISSION_HIGH_VALUE_2_MARKER"),p,2,false,false)
			MissionMarks['StrikeTarget2'] = missionMarkId
		end
	end,
	canExecute = function()
		if CustomFlags["StrikeTarget2"] then return false end
		if ActiveMission['StrikeTarget2'] then return false end
		if bc:getZoneByName('Al-Sahra Airport').side ~= 2 then return false end
		return true
	end
})

mc:trackMission({
	title = LTGet("IRAQ_MISSION_HIGH_VALUE_2_TITLE"),
	description = LTGet("IRAQ_MISSION_HIGH_VALUE_2_DESC"),
	messageStart = L10N:Get("IRAQ_MISSION_HIGH_VALUE_2_START"),
	messageEnd = L10N:Get("IRAQ_MISSION_HIGH_VALUE_2_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
		if CustomFlags["StrikeTarget2"] then return false end
		if ActiveMission['StrikeTarget2'] then return true end
		return false
	end,
})

-- end of strike target 2
---------------------------------- strike target 3 -----------------------------------------------
-- RightHandMan Strike Target 0
Group.getByName('StrikeTarget3Group'):destroy()
Group.getByName('Red SAM SA-6 Fixed StrikeTarget3'):destroy()
Group.getByName('Red SAM SHORAD SA-8 Fixed StrikeTarget3'):destroy()
local Alqam = nil
evc:addEvent({
	id='StrikeTarget3',
	StrikeMission = true,
	action = function()
		RespawnGroup('StrikeTarget3Group')
		RegisterGroupTarget('StrikeTarget3Group',250,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),'StrikeTarget3',true)
	end,
	canExecute = function()
		if CustomFlags["StrikeTarget3"] then return false end
		if ActiveMission['StrikeTarget3'] then return false end
		if bc:getZoneByName('Al-Asad Airbase').side ~= 2 then return false end
		if Group.getByName('StrikeTarget3Group') then return false end
		return true
	end
})

mc:trackMission({
	title = LTGet("IRAQ_MISSION_SADDAM_ASSOCIATE_TITLE"),
	description = LTGet("IRAQ_MISSION_SADDAM_ASSOCIATE_DESC"),
	messageStart = L10N:Get("IRAQ_MISSION_SADDAM_ASSOCIATE_START"),
	messageEnd = L10N:Get("IRAQ_MISSION_SADDAM_ASSOCIATE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelGroupTargetMission('StrikeTarget3')
		if isRedTemplateEnabled("SA-6") then
			RespawnGroup('Red SAM SA-6 Fixed StrikeTarget3')
		end
		if isRedTemplateEnabled("SA-8") then
			RespawnGroup('Red SAM SHORAD SA-8 Fixed StrikeTarget3')
		end
	end,
	isActive = function()
		if CustomFlags["StrikeTarget3"] then return false end
		if bc:getZoneByName('Al-Asad Airbase').side ~= 2 then return false end
		if not ActiveMission['StrikeTarget3'] then return false end
		if Group.getByName('StrikeTarget3Group') then return true end
		ActiveMission['StrikeTarget3'] = nil
		return false
	end
})
-- end of strike target 3
---------------------------------- strike target 1 -----------------------------------------------

evc:addEvent({
	id = 'StrikeTarget1',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['StrikeTarget1'][1] or SCENERY:FindByZoneName('StrikeTarget1')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "StrikeTarget1 scenery"),30)
			return
		end
		RegisterScoreTarget('StrikeTarget1',tgt,500,L10N:Get("CA_TARGET_HIGH_VALUE_TARGET"),true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),p,2,false,false)
			MissionMarks['StrikeTarget1'] = missionMarkId
		end
	end,
	canExecute = function()
		if CustomFlags['StrikeTarget1'] then return false end
		if ActiveMission['StrikeTarget1'] then return false end
		if bc:getZoneByName('Qayyarah Airfield').side ~= 2 then return false end
		local alSahra = bc:getZoneByName('Al-Sahra Airport')
		if alSahra.side ~= 1 or (alSahra.suspended and not alSahra._idleSuspended) then return false end
		return true
	end
})

mc:trackMission({
	title = LTGet("CA_MISSION_STRIKE_HIGH_VALUE_TITLE"),
	description = LTGet("IRAQ_MISSION_HIGH_VALUE_1_DESC"),
	messageStart = L10N:Get("CA_MISSION_STRIKE_HIGH_VALUE_GROUP_START"),
	messageEnd = L10N:Get("CA_MISSION_STRIKE_HIGH_VALUE_GROUP_END"),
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
	if ActiveMission['StrikeTarget1'] then return true end
	if CustomFlags["StrikeTarget1"] then return false end
	  return false
	end,
})
---------------------------------- END strike target 1 -----------------------------------------------
-- mission find the general
Group.getByName('GeneralKillConvoy'):destroy()
Group.getByName('StrikeTargetInfantry'):destroy()
evc:addEvent({
	id='StrikeTarget',
	StrikeMission = true,
	action = function()
		RespawnGroup('GeneralKillConvoy')
		local setBluePlayers = SET_CLIENT:New():FilterCategories({ "plane", "helicopter" }):FilterCoalitions("blue"):FilterActive(true):FilterStart()
		local convoyZone = ZONE:New("ConvoyZone2")
		convoyZone:Trigger(setBluePlayers)

		function convoyZone:OnAfterEnteredZone(From, Event, To, Client)
			if not Client or not Client:IsAlive() then return end
			trigger.action.setUserFlag("ConvoyMove2", 1)
		end
	end,
	canExecute = function()
		if CustomFlags["StrikeTarget"] then return false end
		if ActiveMission['StrikeTarget'] then return false end
		if math.random(1,100) < 50 then return false end
		local sulaimaniyah = bc:getZoneByName('Sulaimaniyah Airport')
		if sulaimaniyah.side ~= 2 or (sulaimaniyah.suspended and not sulaimaniyah._idleSuspended) then return false end
		return true
	end
})

mc:trackMission({
	title = LTGet("IRAQ_MISSION_BAGHDADI_KALAR_TITLE"),
	description = LTGet("IRAQ_MISSION_BAGHDADI_KALAR_DESC"),
	messageStart = L10N:Get("IRAQ_MISSION_BAGHDADI_KALAR_START"),
	messageEnd = L10N:Get("IRAQ_MISSION_BAGHDADI_KALAR_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('StrikeTarget')
	end,
	missionFail = function()
		if not IsGroupActive('GeneralKillConvoy') and IsGroupActive('StrikeTargetInfantry') then
			trigger.action.outTextForCoalition(2, L10N:Get("IRAQ_MISSION_TARGET_LOCATION_UNKNOWN_FAILED"), 15)
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
			bc:cancelGroupTargetMission('StrikeTarget')
			return true
		end
		return false
	end,
	isActive = function()
		if CustomFlags["StrikeTarget"] then return false end
		if not ActiveMission['StrikeTarget'] then return false end
		if Group.getByName('GeneralKillConvoy') then return true end
		ActiveMission['StrikeTarget'] = nil
		return false
	end
})

-- end of the find the general

-- RightHandMan Strike Target 0
Group.getByName('RightHandMan'):destroy()
Group.getByName('Red SAM SA-3 Fixed Righthand'):destroy()
evc:addEvent({
	id='RightHandMan',
	StrikeMission = true,
	action = function()
		RespawnGroup('RightHandMan')
		RegisterGroupTarget('RightHandMan',250,L10N:Get("IRAQ_TARGET_RIGHT_HAND_MAN"),'RightHandMan',true)
	end,
	canExecute = function()
		if CustomFlags["RightHandMan"] then return false end
		if ActiveMission['RightHandMan'] then return false end
		local erbil = bc:getZoneByName('Erbil Airport')
		if erbil.side ~= 2 or (erbil.suspended and not erbil._idleSuspended) then return false end
		if Group.getByName('RightHandMan') then return false end
		return true
	end
})

mc:trackMission({
	title = LTGet("IRAQ_MISSION_RIGHT_HAND_MAN_TITLE"),
	description = LTGet("IRAQ_MISSION_RIGHT_HAND_MAN_DESC"),
	messageStart = L10N:Get("IRAQ_MISSION_RIGHT_HAND_MAN_START"),
	messageEnd = L10N:Get("IRAQ_MISSION_RIGHT_HAND_MAN_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelGroupTargetMission('RightHandMan')
		if isRedTemplateEnabled("SA-3") then
			RespawnGroup('Red SAM SA-3 Fixed Righthand')
		end
	end,
	isActive = function()
		if CustomFlags["RightHandMan"] then return false end
		if not ActiveMission['RightHandMan'] then return false end
		if Group.getByName('RightHandMan') then return true end
		ActiveMission['RightHandMan'] = nil
		return false
	end
})
------------------------end of Second man mission----------------------------------

Group.getByName('All-Tall-Artillery'):destroy()
local tallArtilleryEvent = {
	id='Artillery',
	action = function(event)
		RespawnGroup('All-Tall-Artillery')
		timer.scheduleFunction(function(param, time)
			local launcher = Group.getByName('All-Tall-Artillery')
			if launcher then
				local tgts = {'Tal Afar', 'Mosul City', 'Hammam Al Alil'}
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
					if bc:_fireAtResolvedZone(choice, nativeLauncher, true, 48) then return false end
					choice._idleAttackHold = true
				trigger.action.outTextForCoalition(2, L10N:Format("IRAQ_EVENT_ARTILLERY_LAUNCHING", "Al-Tall", choice.zone), 15)
					return true
				end, {nativeLauncher:getUnit(1):getPoint(), choice._cz.point})
			end
		end, {}, timer.getTime()+(20*60))
	end,
	canExecute = function(event)
		if event._idleAttackPendingLaunch then return false end
		if math.random(1,100) < 70 then return false end
		local gr = Group.getByName('All-Tall-Artillery')
		if gr then return false end
		
		if bc:getZoneByName('Al Tall').side ~= 1 then return false end
		
		local triggers = {'Mosul City', 'Tal Afar', 'Hammam Al Alil'}
		for _,v in ipairs(triggers) do
			local zone = bc:getZoneByName(v)
			if zone.side == 2 and (not zone.suspended or zone._idleSuspended) then
				return true
			end
		end
		
		return false
	end
}
evc:addEvent(tallArtilleryEvent)
mc:trackMission({
	idleAttackEvent = tallArtilleryEvent,
	title = LTGet("SYRIA_MISSION_ARTY_TITLE"),
	description = function(T) return LT(T):Format("IRAQ_MISSION_ARTY_FROM_DESC", "Al-Tall") end,
	messageStart = L10N:Format("IRAQ_MISSION_ARTY_CONVOY_START", "Al-Tall"),
	messageEnd = L10N:Get("SYRIA_MISSION_ARTY_END"),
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
		local gr = Group.getByName('All-Tall-Artillery')
		if gr then return true end
		return false
	end
})


Group.getByName('Khormato-Artillery'):destroy()
local khormatoArtilleryEvent = {
	id='Artillery2',
	action = function(event)
		RespawnGroup('Khormato-Artillery')
		RegisterGroupTarget('Khormato-Artillery',250,L10N:Get("SYRIA_MISSION_ARTY_TITLE"),'Artillery2')
		timer.scheduleFunction(function(param, time)
			local launcher = Group.getByName('Khormato-Artillery')
			if launcher then
				local tgts = {'Kirkuk City', 'Sulaimaniyah Airport'}
				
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
					if bc:_fireAtResolvedZone(choice, nativeLauncher, true, 48) then return false end
					choice._idleAttackHold = true
				trigger.action.outTextForCoalition(2, L10N:Format("IRAQ_EVENT_ARTILLERY_LAUNCHING", "Khormato", choice.zone), 15)
					return true
				end, {nativeLauncher:getUnit(1):getPoint(), choice._cz.point})
			end
		end, {}, timer.getTime()+(20*60))
	end,
	canExecute = function(event)
		if event._idleAttackPendingLaunch then return false end
		if ActiveMission['Artillery2'] then return false end
		if math.random(1,100) < 70 then return false end
		local gr = Group.getByName('Khormato-Artillery')
		if gr then return false end
		local khormato = bc:getZoneByName('Khormato')
		if khormato.side ~= 1 or (khormato.suspended and not khormato._idleSuspended) then return false end
		local triggers = {'Kirkuk City', 'Sulaimaniyah Airport'}
		for _,v in ipairs(triggers) do
			local zone = bc:getZoneByName(v)
			if zone.side == 2 and (not zone.suspended or zone._idleSuspended) then
				return true
			end
		end
		return false
	end
}
evc:addEvent(khormatoArtilleryEvent)

mc:trackMission({
	idleAttackEvent = khormatoArtilleryEvent,
	title = LTGet("SYRIA_MISSION_ARTY_TITLE"),
	description = function(T) return LT(T):Format("IRAQ_MISSION_ARTY_FROM_DESC", "Khormato") end,
	messageStart = L10N:Format("IRAQ_MISSION_ARTY_CONVOY_START", "Khormato"),
	messageEnd = L10N:Get("SYRIA_MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('Artillery2', 2)
    end,
	isActive = function()
		if not ActiveMission['Artillery2'] then return false end
		if Group.getByName('Khormato-Artillery') then return true end
		ActiveMission['Artillery2'] = nil
		return false
	end
})


Group.getByName('Balad-attack-Al-Sahra Airport-event'):destroy()
Group.getByName('Balad-attack-Khormato-event'):destroy()
Group.getByName('Balad-attack-Sarqala-event'):destroy()
Group.getByName('Balad-attack-Maydan-event'):destroy()

local heloHuntEvent = {
    id = 'helohunt',
    action = function(event)
        local groupsAndTargets = {
            {group = 'Balad-attack-Al-Sahra Airport-event', target = 'Al-Sahra Airport'},
            {group = 'Balad-attack-Khormato-event', target = 'Khormato'},
            {group = 'Balad-attack-Sarqala-event', target = 'Sarqala'},
            {group = 'Balad-attack-Maydan-event', target = 'Maydan'}}

		local source, triggerZone = event._launchSource, event._launchTrigger
		event._launchSource, event._launchTrigger = nil, nil
		local firstOwner, firstTarget
        for _, entry in ipairs(groupsAndTargets) do
			local target = entry.target == triggerZone.zone and triggerZone or bc:getZoneByName(entry.target)
			if target.side == 2 and target.active and (not target.suspended or target._idleSuspended) then
				local owner = {side=1, zoneCommander=source, idleAttackIsActive=function()
					return entry.liveNative and entry.liveNative:isExist() and entry.liveNative:getSize() > 0 or false
				end}
				if not firstOwner then firstOwner, firstTarget = owner, target else mc:holdIdleAttack(event, owner, target) end
			end
        end
		if not firstOwner then return false end
		return mc:launchIdleAttack(event, firstOwner, firstTarget, function()
			if source.side ~= 1 or (source.suspended and not source._idleSuspended) then return false end
			local spawned = false
			for _, entry in ipairs(groupsAndTargets) do
				entry.liveGroup = RespawnGroup(entry.group)
				if entry.liveGroup then
					entry.liveNative = entry.liveGroup:GetDCSObject()
					RegisterGroupTarget(entry.group,250,L10N:Get("IRAQ_MISSION_HELO_HUNT_TITLE"),'helohunt')
					spawned = true
				end
			end
			return spawned
		end)
    end,
    canExecute = function(event)
		event._launchSource, event._launchTrigger = nil, nil
		if event._idleAttackPendingLaunch then return false end
		if ActiveMission['helohunt'] then return false end
        if math.random(1, 100) < 70 then return false end
		local source = bc:getZoneByName('Balad Airbase')
        if source.side ~= 1 or (source.suspended and not source._idleSuspended) then return false end
        local triggers = {'Al-Sahra Airport', 'Khormato', 'Sarqala', 'Maydan'}
        for _, v in ipairs(triggers) do
			local target = bc:getZoneByName(v)
            if target.side == 2 and (not target.suspended or target._idleSuspended) then
				event._launchSource, event._launchTrigger = source, target
                return true
            end
        end
        return false
    end
}
evc:addEvent(heloHuntEvent)
mc:trackMission({
    title = LTGet("IRAQ_MISSION_HELO_HUNT_TITLE"),
    idleAttackEvent = heloHuntEvent,
    description = LTGet("IRAQ_MISSION_HELO_HUNT_DESC"),
    messageStart = L10N:Get("IRAQ_MISSION_HELO_HUNT_START"),
    messageEnd = L10N:Get("IRAQ_MISSION_HELO_HUNT_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('helohunt', 2)
    end,
    isActive = function()
		if not ActiveMission['helohunt'] then return false end
        local groups = {'Balad-attack-Al-Sahra Airport-event',
            'Balad-attack-Khormato-event','Balad-attack-Sarqala-event',
            'Balad-attack-Maydan-event'}
        for _, groupName in ipairs(groups) do
            if Group.getByName(groupName) then
                return true
            end
        end
		ActiveMission['helohunt'] = nil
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



buildingCache = buildingCache or {}
for _, z in ipairs(bc:getZones()) do
	local c = CustomZone:getByName(z.zone)
	if c then c:getZoneBuildings() end
end


airbaseStatics = {
    ["Duhok City"] = {"DuhikTruck", "DuhikTruck2", "DuhikTruck3", "Duhikstatic1", "Duhikstatic2", "Duhikstatic3", "Duhikstatic4", "Duhikstatic5", 
	"Duhikstatic6", "Duhikstatic7", "Duhikstatic8", "Duhikstatic9", "Duhikstatic10", "Duhikstatic11", "Duhikstatic12", "Duhikstatic13", "Duhikstatic14", "DuhukAmmo", 
    "DuhukFuel", "DuhikJeep", "DuhukWind"},
	["Chamanki"] = {"ChamankiAmmo", "ChamankiFuel", "ChamankiTent1", "ChamankiTent2", "ChamankiTent3", "ChamankiTent4", "ChamankiTent5", "ChamankiTent6", 
	"ChamankiTent7", "ChamankiTent8", "ChamankiTent9", "ChamankiWind"},
	["OutPost"] = {"OutPostAmmo", "OutPostfuel", "OutPosttent1", "OutPosttent2", "OutPostWind"},
	["FOB Samarra"] = {"FOBSamaraammo", "FOBSamarafuel", "FOBSamaratent1", "FOBSamaratent2", "FOBSamaratent3", "FOBSamaratent4", "FOBSamaratent5", "FOBSamaratent6", "FOBSamaratent7", 
	"FOBSamaratent8", "FOBSamaratent9", "FOBSamaraTower1", "FOBSamaraTower2", "FOBSamaraTower3", "FOBSamaraTower4", "FOBSamaraHelo1", "FOBSamaraHelo2", "FOBSamaraHelo3", "FOBSamaraHelo4", 
	"FOBSamaraWind", "FOBSamaraGenerator"},
	["FOB Therethar"] = {"FOBTheretharammo", "FOBTheretharfuel", "FOBTherethartent1", "FOBTherethartent2", "FOBTherethartent3", "FOBTherethartent4", "FOBTherethartent5", "FOBTherethartent6", "FOBTherethartent7", 
	"FOBTherethartent8", "FOBTherethartent9", "FOBTheretharTower1", "FOBTheretharTower2", "FOBTheretharTower3", "FOBTheretharTower4", "FOBTheretharHelo1", "FOBTheretharHelo2", "FOBTheretharHelo3", "FOBTheretharHelo4", 
	"FOBTheretharWind", "FOBTheretharGenerator"},
	["Said Sadiq"] = {"SaidSadiqammo", "SaidSadiqFuel", "SaidSadiqtent1", "SaidSadiqtent2", "SaidSadiqtent3", "SaidSadiqtent4", "SaidSadiqcommand", "SaidSadiqwind"},
	["Maydan"] = {"Maydanammo", "MaydanFuel", "Maydantent1", "Maydantent2", "Maydantent3", "Maydantent4", "Maydancommand", "Maydanwind"},
	["Sarqala"] = {"Sarqalaammo", "SarqalaFuel", "Sarqalatent1", "Sarqalatent2", "Sarqalatent3", "Sarqalatent4", "Sarqalacommand", "Sarqalawind"},
	["Khormato"] = {"Khormatoammo", "KhormatoFuel", "Khormatotent1", "Khormatotent2", "Khormatotent3", "Khormatotent4", "Khormatocommand", "Khormatowind"},
	["Al Abbasi"] = {"Abbasiammo", "AbbasiFuel", "Abbasitent1", "Abbasient2", "Abbasiwind"},
	["Tal Afar"] = {"Talafarammo", "TalafarFuel", "Talafartent1", "Talafartent2", "Talafartent3", "Talafartent4", "Talafarcommand", "Talafarwind"},
    ["Ramadi"] = {"Ramadiammo", "Ramadifuel", "Ramaditent1", "Ramaditent2", "Ramaditent3", "Ramaditent4", "Ramaditent5", "Ramaditent6", "Ramaditent7", 
	"Ramaditent8", "Ramaditent9", "RamadiTower1", "RamadiTower2", "RamadiTower3", "RamadiTower4", "RamadiHelo1", "RamadiHelo2", "RamadiHelo3", "RamadiHelo4", 
	"RamadiWind", "RamadiGenerator"},
    ["Koya"] = {"KoyaTruck", "KoyaTruck2", "KoyaTruck3", "Koyatent", "Koyatent2", "Koyatent3", "Koyasandbag1", "Koyasandbag2", "Koyasandbag3", 
	"Koyasandbag4", "Koyasandbag5", "Koyasandbag6", "Koyasandbag7", "Koyasandbag8", "Koyasandbag9", "Koyasandbag10", "Koyasandbag11", "KoyaAmmo", "Koyafuel", 
	"KoyaJeep", "KoyaWind"},
    ["Dukan"] = {"Dukantent", "Dukantent2", "DukanFuel", "DukanAmmo", "DukanWind"},
}

env.info("Mission Setup : is completed!")
