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

local L10N = FH_L10N
local function LT(T) return T or L10N end
local function LTGet(key) return L10N:DeferredGet(key) end
local function LTFormat(key, ...) return L10N:DeferredFormat(key, ...) end
local ColdWarTechEra = (Era == 'Coldwar' or Era == 'Vietnam')

-- One-to-one template migration; existing zone and purchased-slot indices stay intact.
BlueUpgradeTemplateMigration = {
	['bluePD 2 Coldwar'] = 'Blue SAM HAWK',
	['blueHAWK-Coldwar'] = 'Blue SAM HAWK',
	['bluePATRIOT-Coldwar'] = 'Blue SAM PATRIOT',
	['bluePD2-Coldwar'] = 'Blue SAM AAA Gepard',
	['bluePD'] = 'Blue SAM HAWK',
	['BluePD'] = 'Blue SAM HAWK',
	['bluePD_CW'] = 'Blue SAM HAWK',
	['bluePD Coldwar'] = 'Blue SAM HAWK',
	['bluePD Coldwar-1'] = 'Blue SAM HAWK',
	['bluePD 2'] = 'Blue SAM HAWK',
	['blueHAWK'] = 'Blue SAM HAWK',
	['blueHAWK_CW'] = 'Blue SAM HAWK',
	['blueHAWK Coldwar'] = 'Blue SAM HAWK',
	['bluePD1'] = ColdWarTechEra and 'Blue SAM HAWK' or 'Blue SAM NASAMS',
	['bluePATRIOT'] = 'Blue SAM PATRIOT',
	['bSamIR'] = 'Blue SAM SHORAD Avenger',
	['bluePD2'] = 'Blue SAM AAA Gepard',
	['bluePD2 Coldwar'] = 'Blue SAM AAA Gepard',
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


upgrades = {
	ships = {
		blue = {'blueShip'},
		red = {'Molniya','Molniya','Rezky','Rezky','Neustrashimy','Neustrashimy'}
	},
	carrier = {
		blue = {'blueShip', 'blueShip', 'blueShip'},
		red = {'Molniya'}
	},
	airfield = {
		blue = {'blueInfantry','Blue SAM AAA Gepard', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8' , 'Red SAM AAA', 'Red Armour Group 2', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15','Red Armour Group 4','Red Arty 2'}
	},
	airfield2palmyra = {
		blue = {'blueInfantry','Blue SAM AAA Gepard', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces','Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8' , 'Red SAM AAA','Red Armour Group 2', 'Red SAM AAA 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19' , 'Red SAM SA-11'}
	},  
	
	airfield2 = {
		blue = {'blueInfantry','Blue SAM AAA Gepard', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces','Red Armor Group', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD Tor M2' ,'Red SAM AAA', 'Red SAM AAA 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19','Red Armour Group 2', 'Red Arty 2'}
	},  

	Incirlik = {
		blue = {'blueInfantry','Blue SAM AAA Gepard', { n = 'Blue SAM NASAMS', p = true }},
		red = {'Enemy ground forces','Red Armor Group', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD Tor M2' ,'Red SAM AAA', 'Red SAM AAA 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD Pantsir S1','Red Armour Group 2', 'Red Arty 2'}
	}, 

	airfield3 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces','Red SAM AAA', 'Red SAM AAA 2', 'Red SAM SHORAD Pantsir S1', 'Red SAM SHORAD Tor M2' , 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19' , 'Red SAM SA-6','Red Armour Group 4','Red Armour Group 3', 'Red Arty 2'}
	},							 
   	generic = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM AAA Gepard'},
		red = {'Enemy ground forces','Red Armour Group','Red Armour Group 2', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8','Red SAM AAA 2' }
	},
	deltafixed = {
		blue = {'Blue SAM AAA Gepard', 'Blue SAM HAWK'},
		red = { 'Red Armour Group', 'Red SAM SA-6','Red Armour Group 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-8','Red SAM SHORAD Pantsir S1'}
	},
	bravofixed = {
		blue = {'Blue SAM AAA Gepard', 'Blue SAM HAWK'},
		red = { 'Red Armour Group','Red SAM SHORAD Tor M2','Red Armour Group 2', 'Red SAM SHORAD SA-19','Red SAM SHORAD SA-8','Red SAM SA-3'}
	},
	juliettFixed = {
		blue = {'Blue SAM AAA Gepard', 'Blue SAM HAWK', 'Blue SAM NASAMS', 'Blue Armor Modern'},
		red = {'Red SAM AAA', 'Red SAM SHORAD SA-15', 'Red SAM AAA', 'Red SAM SA-2', 'Red SAM SHORAD SA-8'}
	},
	indiaFixed = {
		blue = {'Blue SAM AAA Gepard', 'Blue SAM HAWK', 'Blue SAM NASAMS'},
		red = {'Red SAM AAA', 'Red SAM AAA', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD Tor M2', 'Red SAM SA-2'}
	},
	HotelFixed = {
		blue = {'Blue SAM AAA Gepard', 'Blue SAM HAWK', 'Blue SAM NASAMS'},
		red = {'Red SAM SHORAD SA-19','Red SAM AAA Fixed Hotel', 'Red SAM SA-2', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-19'}
	},
	sa5 = {
		blue = {'Blue SAM AAA Gepard', 'Blue SAM NASAMS'},
		red = {'Red Armour Group','Red SAM AAA','Red SAM SHORAD SA-15','Red Armour Group 2','Red SAM SHORAD Tor M2',{ n = "Red SAM SA-5", p = true }}
	},
	insAirfield = {
		blue = {'blueInfantry','Blue SAM AAA Gepard', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces','Red Armour Group','Red SAM AAA', 'Red SAM AAA 2','Red SAM SHORAD SA-15','Red Armour Group 2', 'Red SAM AAA 2', 'Red Arty 2' }
	},
	insGeneric = {
		blue = {'blueInfantry','Blue SAM AAA Gepard', 'Blue Armor Modern'},
		red = {'Enemy ground forces','Red Armour Group','Red SAM AAA', 'Red SAM AAA 2','Red Armour Group 2','Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19' }
	},
	damupgrade = {
		blue = {'blueInfantry','Blue SAM AAA Gepard', 'Blue Armor Modern'},
		red = {'Enemy ground forces','Red Armour Group 3','Red SAM AAA 3', 'Red SAM AAA 4','Red Armour Group 4','Red SAM SHORAD Tor M2', 'Red SAM SHORAD SA-19' }
	},
	insGenericFoxtrotFixed = {
		blue = {'blueInfantry','Blue SAM AAA Gepard', 'Blue Armor Modern'},
		red = {'Red SAM AAA Fixed Foxtrot','Enemy ground forces','Red Armour Group','Enemy ground forces','Red SAM AAA 2','Red SAM SHORAD SA-8'}
	},
	insMaximum = {
		blue = {'blueInfantry'},
		red = {'Enemy ground forces','Red SAM AAA', 'Red SAM AAA 2', 'Enemy ground forces','Red Armour Group','Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19' ,'Red Armour Group 2','Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
	},
	insMinimum = {
		blue = {'blueInfantry','Blue SAM AAA Gepard'},
		red = {'Enemy ground forces','Red SAM AAA', 'Red SAM AAA 2','Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19' }
	},
	insSAM = {
		blue = {'Blue SAM AAA Gepard', 'Blue SAM HAWK', 'Blue SAM NASAMS'},
		red = {'Red SAM AAA', 'Red SAM AAA 2', 'Red Armour Group', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD SA-19' ,'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
	},
	ewr = {
		blue = {'blueInfantry'},
		red = {'Red EWR(p)','Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-8' }
	},
	ewrcharlie = {
		blue = {'blueInfantry'},
		red = { 'Red EWR(p)', 'Red SAM SHORAD SA-8', 'Red SAM SHORAD SA-15' }
	},
	milbase = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces','Red Armour Group', 'Red SAM SHORAD Tor M2', 'Red SAM SHORAD Pantsir S1' ,'Red SAM AAA','Red Armour Group 2'}
	},
	milbase2 = {
		blue = {'blueInfantry', 'Blue Armor Modern', 'Blue SAM NASAMS'},
		red = {'Enemy ground forces', 'Red SAM AAA', 'Red SAM AAA 2', 'Red SAM SHORAD SA-8','Red Armour Group 2', 'Red SAM AAA 3' ,'Red Armour Group 2','Red SAM AAA 4'}
	},
	bigSAM = {
		blue = {'blueAmmo', 'blueAmmo', 'blueAmmo', 'Blue SAM PATRIOT'},
		red = {'redAmmo','redAmmo', 'Red SAM SA-11'}
	},
	PapaFixed = {
		blue = {'blueAmmo', 'blueAmmo', 'blueAmmo', 'blueAmmo', 'blueAmmo', 'blueAmmo', 'Blue SAM NASAMS', 'Blue SAM HAWK'},
		red = {'Red SAM AAA', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15', 'Red SAM SA-11'}
	},
	radarstrike = {
		blue = {'blueInfantry'},
		red = {'redRadar'}
	},
	insOutpost = {
		blue = {'blueInfantry'},
		red = {'insOutpost'}
	},
	insAmbush = {
		blue = {'blueInfantry'},
		red = {'insAmbush'}
	},
	minimal = {
		blue = {'blueInfantry'},
		red = {'Enemy ground forces'}
	},
	bengurionDefence = {
		blue = {},
		red = {'Red SAM SHORAD SA-15',{ n = "Red SAM SA-10", p = true }, 'Red SAM SHORAD SA-19'}
	},
	SilkDefence = {
		blue = {},
		red = {'Silmworm Fixed 1','Red SAM AAA Silk Fixed','Red SAM SHORAD SA-15'}
	},
	ramatdavidDefence = {
		blue = {},
		red = {'Red SAM SHORAD SA-15','Red SAM SHORAD SA-19','Red SAM AAA','Red SAM SA-11'}
	},
	jordanDefence = {
		blue = {},
		red = {'Red SAM SA-2', 'Red SAM SA-2', 'Red SAM SA-2', 'Red SAM SHORAD SA-19', 'Red SAM AAA', 'Red SAM SHORAD SA-15'}
	},

	incirlikdefence = {
		blue = {},
		red = {'Red Armour Group 4','Red SAM SA-11','Red SAM SHORAD SA-19','Red SAM SHORAD SA-15'}
	},

	EwrHiddenNetwork = {
		blue = {},
		red = {'Red EWR north Fixed', 'Red EWR Cyprus Fixed', 'Red EWR-southeast Fixed', 'Red EWR-south Fixed', 'HQ Fixed', 'Red EWR Fixed', 'Red EWR Fixed 2',
		'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15'}
	},
	hidden2Group = {
		blue = {},
		red = {'hiddenground-Map-Template1', 'hiddenground-Map-Template1', 'hiddenground-Map-Template1', 'hiddenground-Map-Template1', 'hiddenground-Map-Template1', 'hiddenground-Map-Template1', 'hiddenground-Map-Template1', 'hiddenground-Map-Template1',
				'hiddenground-Map-Template1', 'hiddenground-Map-Template1','hiddenground-Map-Template1','hiddenground-Map-Template1','hiddenground-Map-Template1','hiddenground-Map-Template1','hiddenground-Map-Template1','hiddenground-Map-Template1','hiddenground-Map-Template1'
			,'hiddenground-Map-Template1','hiddenground-Map-Template1','hiddenground-Map-Template1'}
	},
	hidden3Group = {
		blue = {},
		red = {'hiddenground-Map-Template1', 'hiddenground-Map-Template1', 'hiddenground-Map-Template1', 'hiddenground-Map-Template1', 'hiddenground-Map-Template1', 'hiddenground-Map-Template1', 'hiddenground-Map-Template1', 'hiddenground-Map-Template1',
				'hiddenground-Map-Template1', 'hiddenground-Map-Template1','hiddenground-Map-Template1','hiddenground-Map-Template1','hiddenground-Map-Template1','hiddenground-Map-Template1','hiddenground-Map-Template1','hiddenground-Map-Template1','hiddenground-Map-Template1'
			,'hiddenground-Map-Template1','hiddenground-Map-Template1','hiddenground-Map-Template1'}
	},

	PolisPaphosHiddenGroup = {
		blue = {},
		red = {''}
	}

}


local cwSwap = {
	['Blue SAM NASAMS'] = 'Blue SAM HAWK',
	['Blue SAM AAA C-RAM'] = 'Blue SAM AAA Vulcan',
	['Red Armour Group']  									= 'Red Armor Group6',
	['Red Armour Group 2']  								= 'Red Armor Group7',
	['Red Armour Group 3']  								= 'Red Armor Group8',
	['Red Armour Group 4']  								= 'Red Armor Group9',
	['Red Arty 2']  										= 'Red Arty',
	['Neustrashimy']  										= 'Molniya',
	['Rezky']  												= 'Grisha',
	['bluePD2']  											= 'bluePD2 Coldwar',
	['bluePD 2']  										= 'blueHAWK_CW',
	['bluePD1']  											= 'bluePD Coldwar',
	['bluePD']  											= 'bluePD_CW',
	['Blue Armor Modern']  											= 'Blue Armor Coldwar',
	['blueHAWK']  											= 'blueHAWK_CW',
	['Red EWR north Fixed']								= 'Red EWR north Fixed Coldwar',
	['Red EWR Cyprus Fixed']							= 'Red EWR Cyprus Fixed Coldwar',
	['Red EWR-southeast Fixed']						= 'Red EWR-southeast Fixed Coldwar',
	['Red EWR-south Fixed']							= 'Red EWR-south Fixed Coldwar',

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
					t[k]=sub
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

if Era == 'Modern' and hasGroupTemplate('Red SAM HQ-7') then
	RandomRedPool[#RandomRedPool + 1] = 'Red SAM HQ-7'
end

RandomBluePool = {
	"blueInfantry",
	"Blue Armor Modern",
	"Blue SAM HAWK",
	"Blue SAM NASAMS",
	"Blue SAM SHORAD Avenger",
	"Blue SAM SHORAD Roland",
	"Blue SAM AAA Gepard",
	"Blue SAM AAA Vulcan",
	"Blue SAM AAA C-RAM",
}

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
	small = { sam = 0, shorad = {0,2}, aaa = {0,2}, ground = {0,2}, armor = {0,2}, arty = {0,1}, total = {3,4}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 20, ["Red SAM SHORAD Tor M2"] = 20 } },
	smallmedium = { sam = 0, shorad = {0,3}, aaa = {0,2}, ground = {0,2}, armor = {0,3}, arty = {0,1}, total = {3,5}, flakChance = 12, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 30, ["Red SAM SHORAD Tor M2"] = 30 } },
	medium = { sam = {0,1}, shorad = {0,3}, aaa = {0,3}, ground = {0,2}, armor = {0,3}, arty = {0,2}, total = {3,6}, flakChance = 15, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 40, ["Red SAM SHORAD Tor M2"] = 40 } },
	mediumbig = { sam = {0,1}, shorad = {0,4}, aaa = {0,3}, ground = {0,2}, armor = {0,4}, arty = {0,2}, total = {4,7}, flakChance = 30, flakSecondChance = 5, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 50, ["Red SAM SHORAD Tor M2"] = 50 } },
	big = { sam = {0,1}, shorad = {0,4}, aaa = {0,3}, ground = {0,2}, armor = {0,4}, arty = {0,2}, total = {4,8}, flakChance = 35, flakSecondChance = 8, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
	bignosam = { sam = 0, shorad = {0,4}, aaa = {0,3}, ground = {0,2}, armor = {0,4}, arty = {0,2}, total = {4,8}, flakChance = 35, flakSecondChance = 8, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
	extrabig = { sam = {1,2}, shorad = {0,5}, aaa = {0,4}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {6,9}, flakChance = 50, flakSecondChance = 20, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 100, ["Red SAM SHORAD Tor M2"] = 100 } },
	sam = { sam = 1, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {3,5}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
	shorad = { sam = 0, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {2,4}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 50, ["Red SAM SHORAD Tor M2"] = 50 } },
	shoradsmall = { sam = 0, shorad = 2, aaa = 0, ground = 0, armor = 0, arty = 0, total = 2, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 0, ["Red SAM SHORAD Tor M2"] = 0 } },
	sam2 = { sam = 1, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = {0,1}, arty = 0, total = {3,6}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 50, ["Red SAM SHORAD Tor M2"] = 50 } },
	samspecial = { sam = {2,3}, shorad = {0,4}, aaa = {0,3}, ground = 0, armor = 0, arty = 0, total = {5,8}, flakChance = 25, flakSecondChance = 8, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
}

RandomUpgradeTemplatesBlue = {
	small = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = 2 },
	smallmedium = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = 2 },
	medium = { sam = 0, ground = {0,1}, armor = {1,2}, aaa = {0,1}, shorad = {0,1}, total = {2,3} },
	mediumbig = { sam = 0, ground = {0,1}, armor = {1,2}, aaa = {0,1}, shorad = {0,1}, total = {2,3} },
	big = { sam = {0,1}, ground = {0,1}, armor = {1,2}, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
	extrabig = { sam = {0,1}, ground = {0,1}, armor = {1,2}, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
	bignosam = { sam = 0, ground = {0,1}, armor = {1,2}, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
	sam = { sam = {0,1}, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
	sam2 = { sam = {0,1}, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
	samspecial = { sam = {0,1}, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
}

RandomGroundGroups = true
RandomBlueGroups = true
AllowScriptedSupplies = AllowScriptedSupplies ~= false

-- Enemy ground forces, Red Armor Group, Red SAM SHORAD SA-8, Red SAM SA-3, Red SAM SHORAD SA-15, redSA5, Red EWR
-- Enemy ground forces, Red Armour Group, Red SAM SHORAD SA-19
-- blueInfantry, blueArmor, blueRed SAM SHORAD, blueHAWK, bluePATRIOT, bluePD
-- blueShip

flavor = {
    akrotiri = L10N:Format("SYRIA_FLAVOR_START_ZONE", 1),
    paphos = L10N:Format("SYRIA_FLAVOR_WPT", 2),
    polis = L10N:Format("SYRIA_FLAVOR_WPT", 3),
    karavostasi = L10N:Format("SYRIA_FLAVOR_WPT", 4),
    pinarbashi = L10N:Format("SYRIA_FLAVOR_WPT", 5),
    gecitkale = L10N:Format("SYRIA_FLAVOR_WPT", 6),
    ercan = L10N:Format("SYRIA_FLAVOR_WPT", 7),
    larnaca = L10N:Format("SYRIA_FLAVOR_WPT", 8),
    redcarrier = L10N:Format("SYRIA_FLAVOR_RED_CARRIER", 9),
    incirlik = L10N:Format("SYRIA_FLAVOR_WPT", 10),
    alpha = L10N:Format("SYRIA_FLAVOR_WPT", 11),
    hatay = L10N:Format("SYRIA_FLAVOR_WPT", 12),
    bravo = L10N:Format("SYRIA_FLAVOR_WPT", 13),
    charlie = L10N:Format("SYRIA_FLAVOR_EWR_SITE", 14),
    minakh = L10N:Format("SYRIA_FLAVOR_WPT", 15),
    aleppo = L10N:Format("SYRIA_FLAVOR_WPT", 16),
    delta = L10N:Format("SYRIA_FLAVOR_WPT", 17),
    taftanaz = L10N:Format("SYRIA_FLAVOR_HELO_SPAWNS", 18),
    powerplant = L10N:Format("SYRIA_FLAVOR_INCOME_180", 19),
    hotel = L10N:Format("SYRIA_FLAVOR_SAM_SITE", 20),
    alassad = L10N:Format("SYRIA_FLAVOR_WPT", 21),
    substationwest = L10N:Format("SYRIA_FLAVOR_STRIKE_TARGET_500", 22),
    victor = L10N:Format("SYRIA_FLAVOR_CRASHED_BLACKHAWK", 23),
    alduhur = L10N:Format("SYRIA_FLAVOR_PLANE_HELO_SPAWNS", 24),
    tango = L10N:Format("SYRIA_FLAVOR_INSURGENT_OUTPOST", 25),
    substationnorth = L10N:Format("SYRIA_FLAVOR_STRIKE_TARGET_500", 26),
    jirah = L10N:Format("SYRIA_FLAVOR_HELO_SPAWNS", 27),
    foxtrot = L10N:Format("SYRIA_FLAVOR_WPT", 28),
    durayhim = L10N:Format("SYRIA_FLAVOR_WPT", 29),
    papa = L10N:Format("SYRIA_FLAVOR_SA11_OR_PATRIOT", 30),
    factory = L10N:Format("SYRIA_FLAVOR_INCOME_180", 31),
    india = L10N:Format("SYRIA_FLAVOR_SAM_SITE", 32),
    romeo = L10N:Format("SYRIA_FLAVOR_WPT", 33),
    hama = L10N:Format("SYRIA_FLAVOR_WPT", 34),
    foblima = L10N:Format("SYRIA_FLAVOR_HELO_SPAWNS", 35),
    sierra = L10N:Format("SYRIA_FLAVOR_STRIKE_TARGET_500", 36),
    golf = L10N:Format("SYRIA_FLAVOR_WPT", 37),
    dam = L10N:Format("SYRIA_FLAVOR_INCOME_180", 38),
    tabqa = L10N:Format("SYRIA_FLAVOR_WPT", 39),
    tv = L10N:Format("SYRIA_FLAVOR_STRIKE_TARGET_500", 40),
    juliett = L10N:Format("SYRIA_FLAVOR_SAM_SITE", 41),
    november = L10N:Format("SYRIA_FLAVOR_WPT", 42),
    radio = L10N:Format("SYRIA_FLAVOR_STRIKE_TARGET_500", 43),
    kilo = L10N:Format("SYRIA_FLAVOR_EWR_SITE", 44),
    refinery = L10N:Format("SYRIA_FLAVOR_INCOME_180", 45),
    uniform = L10N:Format("SYRIA_FLAVOR_INSURGENT_OUTPOST", 46),
    fobmike = L10N:Format("SYRIA_FLAVOR_HELO_SPAWNS", 47),
    milbase = L10N:Format("SYRIA_FLAVOR_WPT", 48),
    oscar = L10N:Format("SYRIA_FLAVOR_WPT", 49),
    sa5 = L10N:Format("SYRIA_FLAVOR_WPT", 50),
    palmyra = L10N:Format("SYRIA_FLAVOR_WPT", 51),
    tiyas = L10N:Format("SYRIA_FLAVOR_WPT", 52),
    shayrat = L10N:Format("SYRIA_FLAVOR_STRIKE_TARGET_500", 53),
    renemouawad = L10N:Format("SYRIA_FLAVOR_WPT", 54),
    beirut = L10N:Format("SYRIA_FLAVOR_WPT", 55),
    rayak = L10N:Format("SYRIA_FLAVOR_WPT", 56),
    annasiriyah = L10N:Format("SYRIA_FLAVOR_WPT", 57),
    damascus = L10N:Format("SYRIA_FLAVOR_WPT", 58),
    roshpina = L10N:Format("SYRIA_FLAVOR_WPT", 59),
    ramatdavid = L10N:Format("SYRIA_FLAVOR_WPT", 60),
    thalah = L10N:Format("SYRIA_FLAVOR_WPT", 61),
    kinghussein = L10N:Format("SYRIA_FLAVOR_WPT", 62),
    princehassan = L10N:Format("SYRIA_FLAVOR_WPT", 63),
    muwaffaq = L10N:Format("SYRIA_FLAVOR_WPT", 64),
    marka = L10N:Format("SYRIA_FLAVOR_WPT", 65),
    bengurion = L10N:Format("SYRIA_FLAVOR_WPT", 66),

    benguriondefence = L10N:Format("SYRIA_FLAVOR_DEFENCE_ZONE", "Ben Gurion"),
    incirlikdefence = L10N:Format("SYRIA_FLAVOR_DEFENCE_ZONE", "Incirlik"),
    jordandefence = L10N:Format("SYRIA_FLAVOR_DEFENCE_ZONE", "Jordan"),
    ramatdaviddefence = L10N:Format("SYRIA_FLAVOR_DEFENCE_ZONE", "Ramat David"),
    silkworm = L10N:Get("SYRIA_FLAVOR_SILKWORM_SITE")
}


WaypointList = {
    Akrotiri = ' (1)',
    Paphos = ' (2)',
    Polis = ' (3)',
    Karavostasi = ' (4)',
    Pinarbashi = ' (5)',
    Gecitkale = ' (6)',
    Ercan = ' (7)',
    Larnaca = ' (8)',
    ["Red Carrier"] = ' (9)',
    Incirlik = ' (10)',
    ["FOB Alpha"] = ' (11)',
    Hatay = ' (12)',
    Bravo = ' (13)',
    Charlie = ' (14)',
    Minakh = ' (15)',
    Aleppo = ' (16)',
    Delta = ' (17)',
    Taftanaz = ' (18)',
    ["Power Plant"] = ' (19)',
    Hotel = ' (20)',
    ["Bassel Al-Assad"] = ' (21)',
    ["Substation West"] = ' (22)',
    Victor = ' (23)',
    ["Abu al-Duhur"] = ' (24)',
    Tango = ' (25)',
    ["Substation North"] = ' (26)',
    Jirah = ' (27)',
    Foxtrot = ' (28)',
    Durayhim = ' (29)',
    Papa = ' (30)',
    Factory = ' (31)',
	India = ' (32)',
    Romeo = ' (33)',
    Hama = ' (34)',
    ["FOB Lima"] = ' (35)',
    Sierra = ' (36)',
    Golf = ' (37)',
	Dam = ' (38)',
    Tabqa = ' (39)',
	["TV Tower"] = ' (40)',
    Juliett = ' (41)',
    November = ' (42)',
    ["Radio Tower"] = ' (43)',
    Kilo = ' (44)',
	Refinery = ' (45)',
	Uniform = ' (46)',
	["FOB Mike"] = ' (47)',
	["Military Base"] = ' (48)',
    Oscar = ' (49)',
    ["SA-5"] = ' (50)',
    Palmyra = ' (51)',
    Tiyas = ' (52)',
    Shayrat = ' (53)',
    ["Rene Mouawad"] = ' (54)',
    Beirut = ' (55)',
    Rayak = ' (56)',
    ["An Nasiriyah"] = ' (57)',
    Damascus = ' (58)',
    ["Rosh Pina"] = ' (59)',
    ["Ramat David"] = ' (60)',
    Thalah = ' (61)',
    ["King Hussein Air College"] = ' (62)',
    ["Prince Hassan"] = ' (63)',
    ["Muwaffaq Salti"] = ' (64)',
    Marka = ' (65)',
    ["Ben Gurion"] = ' (66)',
}

GlobalSettings.pvpEnabled = (PvP == true)
if Era == 'Modern' and GlobalSettings.pvpEnabled ~= true and hasGroupTemplate('Blue SAM IRIS-T SLM') then
	RandomBluePool[#RandomBluePool + 1] = 'Blue SAM IRIS-T SLM'
end
if GlobalSettings.pvpEnabled == true and Era ~= 'Vietnam' then
	upgrades.sa5.blue[2] = { n = 'Blue SAM PATRIOT', p = true }
end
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

FootholdSaveBaseName = (Era == 'Vietnam') and 'footholdSyria_Extended_0.1_vietnam' or ((Era == 'Coldwar') and 'footholdSyria_Extended_0.1_coldwar' or 'footholdSyria_Extended_0.1')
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

if GlobalSettings.pvpEnabled == true then
	local pvpBig = UTILS.DeepCopy(RandomUpgradeTemplatesBlue.big)
	local pvpBigNoSam = UTILS.DeepCopy(RandomUpgradeTemplatesBlue.bignosam)
	local pvpSam = UTILS.DeepCopy(RandomUpgradeTemplatesBlue.sam)
	pvpBig.total, pvpBigNoSam.total, pvpSam.total = {3,3}, {3,3}, {3,3}
	PvPBaseGarrisonProfiles = {
		none = RandomUpgradeTemplatesBlue.small,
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

bc = BattleCommander:new(filepath, 10, 60)

-- Syria 6.7.2 local road routes. Regenerate after layout or road network changes.
-- Includes all 70 regular zones regardless of ownership, suspension or front line.
-- Excludes hidden zones, carriers and -sam sites. IDs use numbered subzone suffixes.

-- 1. Approved directions between numbered subzones
-- Look up [zone][origin][destination] by the numbered suffixes.
-- 1 = Roam only, 2 = AIEN only, 3 = both. Missing directions are off-road.
-- A false zone has no approved direction. The reverse trip is independent.
-- Both use trips over 500 m and up to 3 NM, based on the subzone centres.
-- Roam keeps its either-end proximity rule and checks the 2x limit above 1 km.
-- AIEN includes both approaches in its 2x limit and rechecks them when moving.
bc.subZoneRoads = {
    ["Abu al-Duhur"] = {
        [1] = { [2]=3, [4]=3, [5]=3, [7]=3, [9]=3, [10]=3, [11]=3 },
        [2] = { [1]=3, [3]=3, [8]=3, [10]=3, [12]=3 },
        [3] = { [2]=3, [4]=3, [5]=3, [8]=3, [9]=1, [10]=3, [11]=3, [12]=3 },
        [4] = { [1]=3, [3]=3, [5]=1, [8]=3, [12]=3 },
        [5] = { [1]=3, [3]=3, [4]=1, [8]=3, [9]=3, [10]=1, [11]=1, [12]=3 },
        [6] = { [7]=3, [8]=3 },
        [7] = { [1]=3, [6]=3, [8]=3 },
        [8] = { [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [9]=3, [10]=3, [11]=3, [12]=3 },
        [9] = { [1]=3, [3]=1, [5]=3, [8]=3, [12]=1 },
        [10] = { [1]=3, [2]=3, [3]=3, [5]=1, [8]=3, [12]=3 },
        [11] = { [1]=3, [3]=3, [5]=1, [8]=3, [12]=3 },
        [12] = { [2]=3, [3]=3, [4]=3, [5]=3, [8]=3, [9]=1, [10]=3, [11]=3 },
    },
    ["Akrotiri"] = {
        [1] = { [3]=3, [5]=1, [6]=3, [7]=3, [8]=3, [10]=3 },
        [2] = { [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [10]=3 },
        [3] = { [1]=3, [2]=3, [4]=3, [5]=3, [7]=3, [8]=1 },
        [4] = { [2]=3, [3]=3, [6]=3, [7]=3, [8]=3, [10]=3 },
        [5] = { [1]=1, [2]=3, [3]=3, [6]=3, [7]=3, [8]=3, [10]=3 },
        [6] = { [1]=3, [2]=3, [4]=3, [5]=3, [7]=3, [8]=3, [10]=1 },
        [7] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [8]=3, [10]=3 },
        [8] = { [1]=3, [2]=3, [3]=1, [4]=3, [5]=3, [6]=3, [7]=3, [10]=1 },
        [10] = { [1]=3, [2]=3, [3]=1, [4]=3, [5]=3, [6]=1, [7]=3, [8]=1 },
    },
    ["Aleppo"] = {
        [1] = { [2]=1, [5]=3, [6]=1, [7]=3, [8]=3, [10]=3 },
        [2] = { [1]=1, [10]=1 },
        [3] = { [2]=1, [8]=3, [10]=3 },
        [4] = { [5]=1, [7]=1, [9]=1 },
        [5] = { [1]=3, [4]=1, [6]=1, [7]=3, [8]=3, [9]=1, [10]=3 },
        [6] = { [1]=1, [5]=3 },
        [7] = { [1]=3, [4]=1, [5]=3, [8]=3, [10]=3 },
        [8] = { [1]=3, [3]=3, [4]=3, [5]=3, [7]=3, [9]=1, [10]=1 },
        [9] = { [4]=1, [5]=1, [8]=1, [10]=1 },
        [10] = { [1]=3, [2]=1, [3]=3, [4]=3, [5]=3, [7]=3, [8]=1, [9]=1 },
    },
    ["An Nasiriyah"] = {
        [1] = { [7]=1 },
        [2] = { [3]=3, [5]=1, [8]=3, [9]=3 },
        [3] = { [2]=3, [8]=1, [9]=3 },
        [4] = { [6]=3, [7]=3 },
        [5] = { [2]=1, [9]=3 },
        [6] = { [4]=3, [7]=3 },
        [7] = { [1]=1, [4]=3, [6]=3 },
        [8] = { [2]=3, [3]=1, [9]=3 },
        [9] = { [2]=3, [3]=3, [5]=3, [8]=3 },
    },
    ["Bassel Al-Assad"] = {
        [1] = { [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=1, [8]=3, [9]=3, [10]=3, [12]=3, [13]=3, [14]=3 },
        [2] = { [1]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3 },
        [3] = { [1]=3, [2]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [14]=1 },
        [4] = { [1]=3, [2]=3, [3]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3 },
        [5] = { [1]=3, [2]=3, [3]=3, [4]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [12]=3, [13]=3, [14]=3 },
        [6] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [7]=1, [8]=1, [9]=1, [10]=3, [11]=3, [12]=3, [13]=3 },
        [7] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=1, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [13]=3 },
        [8] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=1, [7]=3, [10]=3, [11]=3, [12]=3, [13]=3 },
        [9] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=1, [7]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3 },
        [10] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [11]=1, [12]=3, [13]=3, [14]=3 },
        [11] = { [2]=3, [3]=3, [4]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=1, [12]=3, [13]=3, [14]=3 },
        [12] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [13]=3, [14]=3 },
        [13] = { [1]=3, [2]=3, [4]=3, [5]=3, [6]=3, [7]=1, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [14]=3 },
        [14] = { [1]=3, [2]=3, [3]=1, [4]=3, [5]=3, [9]=3, [10]=3, [11]=3, [12]=3, [13]=3 },
    },
    ["Beirut"] = {
        [1] = { [2]=1, [3]=3 },
        [2] = { [1]=1, [6]=1 },
        [3] = { [1]=3, [5]=1, [6]=3 },
        [5] = { [3]=1, [6]=1 },
        [6] = { [2]=1, [3]=3, [5]=1 },
    },
    ["Ben Gurion"] = {
        [1] = { [3]=3, [4]=3, [5]=3, [6]=3 },
        [3] = { [1]=3 },
        [4] = { [1]=3, [5]=3, [6]=1 },
        [5] = { [1]=3, [4]=3, [6]=1 },
        [6] = { [1]=3, [4]=1, [5]=1 },
    },
    ["Ben Gurion Defence"] = {
        [1] = { [2]=3, [3]=3, [4]=3, [5]=3 },
        [2] = { [1]=3, [3]=3, [4]=3, [5]=3 },
        [3] = { [1]=3, [2]=3, [4]=3, [5]=3 },
        [4] = { [1]=3, [2]=3, [3]=3, [5]=3 },
        [5] = { [1]=3, [2]=3, [3]=3, [4]=3 },
    },
    ["Bravo"] = {
        [1] = { [3]=1, [5]=3 },
        [2] = { [5]=3, [6]=3 },
        [3] = { [1]=1, [5]=3 },
        [4] = { [7]=3 },
        [5] = { [1]=3, [2]=3, [3]=3, [6]=3 },
        [6] = { [2]=3, [5]=3 },
        [7] = { [4]=3 },
    },
    ["Charlie"] = {
        [1] = { [2]=3, [3]=3, [5]=1 },
        [2] = { [1]=3, [3]=3 },
        [3] = { [1]=3, [2]=3 },
    },
    ["Dam"] = {
        [1] = { [2]=1, [5]=1, [6]=1 },
        [2] = { [4]=1, [5]=1, [7]=1 },
        [3] = { [8]=3 },
        [4] = { [2]=1, [5]=3, [7]=1 },
        [5] = { [1]=1, [2]=1, [4]=3 },
        [6] = { [1]=1 },
        [7] = { [2]=1, [4]=1 },
        [8] = { [3]=3 },
    },
    ["Damascus"] = {
        [1] = { [5]=3, [6]=3, [10]=3, [11]=3, [12]=3, [14]=3, [18]=3, [19]=3 },
        [2] = { [3]=1, [8]=1, [9]=1 },
        [3] = { [2]=1, [8]=3, [9]=3 },
        [4] = { [5]=3, [6]=1, [10]=3, [11]=3, [17]=3, [18]=3, [19]=3 },
        [5] = { [1]=3, [4]=3, [6]=3, [7]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3, [15]=3, [16]=3, [17]=3, [18]=3, [19]=3 },
        [6] = { [1]=3, [4]=1, [5]=3, [7]=3, [12]=3, [13]=3, [14]=3, [15]=3, [16]=3, [17]=1, [18]=3, [19]=3 },
        [7] = { [5]=3, [6]=3, [16]=3, [17]=3, [18]=3, [19]=3 },
        [8] = { [2]=1, [3]=3, [9]=3 },
        [9] = { [2]=1, [3]=3, [8]=3, [15]=1 },
        [10] = { [1]=3, [4]=3, [5]=3, [11]=1, [12]=3, [13]=3, [14]=3, [18]=3, [19]=3 },
        [11] = { [1]=3, [4]=3, [5]=3, [10]=1, [12]=3, [13]=3, [14]=3, [16]=3, [18]=3, [19]=3 },
        [12] = { [1]=3, [5]=3, [6]=3, [10]=3, [11]=3, [14]=3, [18]=3, [19]=3 },
        [13] = { [5]=3, [6]=3, [10]=3, [11]=3, [15]=1, [17]=3, [18]=3, [19]=3 },
        [14] = { [1]=3, [5]=3, [6]=3, [10]=3, [11]=3, [12]=3, [17]=3, [18]=3, [19]=3 },
        [15] = { [5]=3, [6]=3, [9]=3, [13]=1, [17]=3 },
        [16] = { [5]=3, [6]=3, [7]=3, [11]=3, [17]=3, [18]=3, [19]=3 },
        [17] = { [4]=3, [5]=3, [6]=1, [7]=3, [13]=3, [14]=3, [15]=3, [16]=3, [18]=3, [19]=3 },
        [18] = { [1]=3, [4]=3, [5]=3, [6]=3, [7]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3, [16]=3, [17]=3, [19]=1 },
        [19] = { [1]=3, [4]=3, [5]=3, [6]=3, [7]=3, [9]=1, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3, [16]=3, [17]=3, [18]=1 },
    },
    ["Delta"] = {
        [1] = { [6]=1, [7]=1, [10]=1 },
        [2] = { [3]=1, [9]=1, [11]=1 },
        [5] = { [6]=1, [7]=1, [10]=1 },
        [6] = { [1]=1, [5]=1, [7]=3, [8]=1, [12]=1 },
        [7] = { [1]=1, [5]=1, [6]=3, [8]=1, [10]=3, [12]=1 },
        [8] = { [7]=1 },
        [10] = { [1]=1, [5]=1, [7]=3, [8]=1, [12]=1 },
        [11] = { [2]=1, [4]=1 },
        [12] = { [10]=1 },
    },
    ["Durayhim"] = {
        [1] = { [3]=3, [4]=3, [5]=1, [6]=3, [7]=1, [9]=1, [10]=3 },
        [2] = { [3]=3, [4]=3, [6]=3, [7]=3, [8]=1, [10]=3 },
        [3] = { [1]=3, [2]=3, [4]=3, [5]=3, [6]=1, [7]=3, [8]=3, [9]=1, [10]=1 },
        [4] = { [1]=3, [2]=3, [3]=3, [5]=3, [6]=3, [7]=1, [8]=3, [9]=3, [10]=1 },
        [5] = { [3]=3, [4]=3, [7]=3, [8]=1, [9]=1, [10]=3 },
        [6] = { [1]=3, [2]=3, [3]=1, [4]=3, [7]=3, [8]=3, [10]=3 },
        [7] = { [1]=1, [2]=3, [3]=3, [4]=1, [5]=3, [6]=3, [9]=3, [10]=1 },
        [8] = { [2]=1, [3]=3, [4]=3, [5]=1, [6]=3, [9]=1, [10]=3 },
        [9] = { [4]=3, [5]=1, [7]=3, [10]=3 },
        [10] = { [1]=3, [2]=3, [3]=1, [4]=1, [5]=3, [6]=3, [7]=1, [8]=3, [9]=3 },
    },
    ["Ercan"] = {
        [1] = { [3]=3, [4]=3, [5]=3, [6]=1, [9]=1, [10]=3, [11]=3, [12]=3, [13]=3 },
        [3] = { [1]=3, [5]=3, [6]=3, [7]=3, [9]=3, [10]=3, [11]=3, [12]=1, [13]=1 },
        [4] = { [1]=3, [7]=3, [8]=3, [9]=3, [10]=1, [12]=1, [13]=3 },
        [5] = { [1]=3, [3]=3, [6]=3, [7]=3, [9]=3, [10]=1, [11]=3 },
        [6] = { [1]=1, [3]=3, [5]=3, [7]=3, [9]=3, [10]=1, [12]=1 },
        [7] = { [3]=3, [4]=3, [5]=3, [6]=3, [8]=3, [10]=1, [12]=3, [13]=3 },
        [8] = { [4]=3, [7]=3, [12]=3, [13]=3 },
        [9] = { [1]=1, [3]=3, [4]=3, [5]=3, [6]=3, [10]=3, [11]=3, [12]=3, [13]=3 },
        [10] = { [1]=3, [3]=3, [5]=1, [6]=1, [7]=1, [9]=3, [11]=1 },
        [11] = { [1]=3, [3]=3, [5]=3, [9]=3, [10]=1, [12]=1, [13]=1 },
        [12] = { [1]=3, [3]=1, [4]=1, [6]=1, [7]=3, [8]=3, [9]=3, [11]=1 },
        [13] = { [1]=3, [3]=1, [4]=3, [7]=3, [8]=3, [9]=3, [11]=1 },
    },
    ["FOB Alpha"] = {
        [1] = { [3]=1, [4]=1 },
        [2] = { [3]=3, [4]=3 },
        [3] = { [1]=1, [2]=3 },
        [4] = { [1]=1, [2]=3 },
    },
    ["FOB Lima"] = false,
    ["FOB Mike"] = {
        [1] = { [3]=1 },
        [3] = { [1]=1 },
    },
    ["Factory"] = {
        [1] = { [3]=1, [4]=3, [5]=3, [6]=3, [7]=3, [10]=1, [11]=3, [12]=3 },
        [2] = { [4]=3, [5]=3, [6]=3, [7]=3, [8]=1, [11]=3, [12]=3 },
        [3] = { [1]=1, [4]=3, [6]=3, [7]=3, [8]=3, [9]=1, [12]=3 },
        [4] = { [1]=3, [2]=3, [3]=3, [5]=3, [6]=3, [8]=3, [9]=1, [10]=3, [11]=3, [12]=3 },
        [5] = { [1]=3, [2]=3, [4]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3 },
        [6] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3 },
        [7] = { [1]=3, [2]=3, [3]=3, [5]=3, [6]=3, [9]=1, [10]=3, [11]=3, [12]=3 },
        [8] = { [2]=1, [3]=3, [4]=3, [5]=3, [6]=3, [9]=1, [10]=1, [11]=3, [12]=3 },
        [9] = { [3]=1, [5]=3, [6]=3, [8]=1, [11]=3, [12]=3 },
        [10] = { [1]=1, [4]=3, [5]=3, [6]=3, [7]=3, [8]=1, [11]=3, [12]=3 },
        [11] = { [1]=3, [2]=3, [4]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [12]=1 },
        [12] = { [1]=3, [2]=3, [3]=3, [4]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=1 },
    },
    ["Foxtrot"] = {
        [1] = { [6]=3, [8]=1, [9]=3, [13]=3, [14]=3, [15]=3 },
        [2] = { [3]=3, [4]=3, [7]=1, [8]=3, [11]=3, [12]=3, [13]=1 },
        [3] = { [2]=3, [8]=3, [10]=3, [11]=1, [13]=3, [14]=3 },
        [4] = { [2]=3, [10]=3, [11]=3, [12]=1 },
        [5] = { [4]=1, [6]=3, [7]=3, [8]=3, [15]=3 },
        [6] = { [1]=3, [5]=3, [7]=3, [8]=3, [9]=3, [15]=1, [16]=3 },
        [7] = { [2]=1, [5]=3, [6]=3, [10]=1, [12]=3, [13]=3, [14]=3, [15]=3, [16]=1 },
        [8] = { [1]=1, [2]=3, [3]=3, [5]=3, [6]=3, [7]=1, [9]=3, [10]=3, [13]=3, [14]=3, [15]=3 },
        [9] = { [1]=3, [6]=3, [8]=3, [15]=3, [16]=3 },
        [10] = { [3]=3, [4]=3, [7]=1, [8]=3, [11]=3, [12]=3, [13]=3 },
        [11] = { [2]=3, [3]=1, [4]=3, [10]=3, [13]=3 },
        [12] = { [2]=3, [4]=1, [7]=3, [10]=3 },
        [13] = { [1]=3, [2]=1, [3]=3, [7]=3, [8]=3, [10]=3, [11]=3, [14]=3 },
        [14] = { [1]=3, [3]=3, [7]=3, [8]=3, [13]=3 },
        [15] = { [1]=3, [5]=3, [6]=1, [7]=3, [8]=3, [9]=3, [16]=3 },
        [16] = { [6]=3, [7]=1, [9]=3, [15]=3 },
    },
    ["Gecitkale"] = {
        [1] = { [2]=1, [3]=3, [4]=3, [5]=3, [7]=3, [9]=3, [11]=3 },
        [2] = { [1]=1, [5]=3, [6]=3, [8]=1, [9]=3, [10]=1 },
        [3] = { [1]=3, [7]=3, [9]=3 },
        [4] = { [1]=3, [7]=3, [9]=3, [11]=1 },
        [5] = { [1]=3, [2]=3, [6]=3, [8]=3, [10]=3 },
        [6] = { [2]=3, [5]=3, [8]=1, [10]=3 },
        [7] = { [1]=3, [3]=3, [4]=3, [9]=3, [11]=3 },
        [8] = { [2]=1, [5]=3, [6]=1, [10]=1 },
        [9] = { [1]=3, [2]=3, [3]=3, [4]=3, [7]=3, [11]=3 },
        [10] = { [2]=1, [5]=3, [6]=3 },
        [11] = { [1]=3, [3]=1, [4]=1, [7]=3, [9]=3 },
    },
    ["Golf"] = {
        [1] = { [2]=3, [3]=1, [4]=3, [5]=3, [6]=1, [8]=1, [9]=3, [10]=1, [11]=1 },
        [2] = { [1]=3, [3]=1, [4]=3, [6]=1, [7]=3, [8]=3, [10]=1, [11]=3 },
        [3] = { [1]=1, [2]=1, [4]=3, [5]=3, [6]=1, [8]=1, [9]=1, [11]=1 },
        [4] = { [1]=3, [2]=3, [3]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3 },
        [5] = { [1]=3, [3]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3 },
        [6] = { [1]=1, [2]=1, [3]=1, [4]=3, [5]=3, [7]=1, [8]=3, [10]=1, [11]=3 },
        [7] = { [2]=3, [4]=3, [5]=3, [8]=1, [9]=1, [11]=1 },
        [8] = { [1]=1, [2]=3, [3]=1, [4]=3, [5]=3, [6]=3, [7]=1, [9]=3, [10]=1 },
        [9] = { [1]=3, [3]=1, [4]=3, [5]=3, [7]=1, [8]=3, [10]=1, [11]=3 },
        [10] = { [1]=1, [2]=1, [4]=3, [5]=3, [6]=1, [8]=1, [9]=1, [11]=1 },
        [11] = { [1]=1, [2]=3, [3]=1, [5]=3, [6]=3, [7]=1, [9]=3, [10]=1 },
    },
    ["Hama"] = {
        [1] = { [5]=3, [6]=3, [7]=1, [8]=3 },
        [2] = { [3]=3, [4]=3, [5]=1, [9]=3 },
        [3] = { [2]=3, [9]=3 },
        [4] = { [2]=3, [5]=1, [9]=3 },
        [5] = { [1]=3, [2]=1, [4]=1, [6]=1, [7]=3, [8]=1 },
        [6] = { [1]=3, [5]=1, [7]=1, [8]=3 },
        [7] = { [1]=1, [5]=3, [6]=1 },
        [8] = { [1]=3, [5]=1, [6]=3 },
        [9] = { [2]=3, [3]=3, [4]=3 },
    },
    ["Hatay"] = {
        [1] = { [3]=3, [6]=3, [13]=3, [16]=3, [17]=1 },
        [2] = { [3]=3, [5]=1, [6]=1, [12]=1, [13]=3, [16]=3, [17]=1 },
        [3] = { [1]=3, [2]=3, [5]=3, [6]=3, [7]=1, [10]=3, [12]=3, [13]=3, [16]=3, [17]=3 },
        [4] = { [8]=1, [9]=3, [10]=3, [15]=3 },
        [5] = { [2]=1, [3]=3, [6]=3, [12]=1, [16]=3, [17]=3 },
        [6] = { [1]=3, [2]=1, [3]=3, [5]=3, [12]=3, [13]=3, [16]=1, [17]=3 },
        [7] = { [3]=1, [8]=1, [10]=3 },
        [8] = { [4]=1, [7]=1, [9]=1, [10]=3, [14]=1, [15]=1 },
        [9] = { [4]=3, [8]=1, [10]=1, [15]=1 },
        [10] = { [3]=3, [4]=3, [7]=3, [8]=3, [9]=1, [15]=1, [16]=3, [17]=3 },
        [12] = { [2]=1, [3]=3, [5]=1, [6]=3, [13]=1, [16]=1, [17]=1 },
        [13] = { [1]=3, [2]=3, [3]=3, [6]=3, [12]=1, [16]=3 },
        [14] = { [8]=1, [15]=1 },
        [15] = { [4]=3, [7]=1, [8]=1, [9]=1, [10]=1, [14]=1 },
        [16] = { [1]=3, [2]=3, [3]=3, [5]=3, [6]=1, [10]=3, [12]=1, [13]=3, [17]=3 },
        [17] = { [1]=1, [2]=1, [3]=3, [5]=3, [6]=3, [7]=1, [9]=1, [10]=3, [12]=1, [16]=3 },
    },
    ["Hotel"] = {
        [1] = { [2]=3, [3]=1, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3, [15]=3, [16]=3, [17]=3 },
        [2] = { [1]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=1, [13]=3, [14]=3, [15]=3, [16]=3, [17]=3 },
        [3] = { [1]=1, [2]=3, [4]=3, [5]=1, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3, [15]=3, [16]=3, [17]=3 },
        [4] = { [2]=3, [3]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3, [15]=3, [16]=3, [17]=3 },
        [5] = { [1]=3, [2]=3, [3]=1, [4]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [13]=1, [14]=3, [15]=3, [16]=3, [17]=3 },
        [6] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [13]=1, [14]=3, [15]=3, [16]=3, [17]=3 },
        [7] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [8]=3, [10]=3, [11]=1, [12]=1, [13]=1, [14]=3, [15]=3, [16]=3, [17]=3 },
        [8] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [9]=3, [10]=1, [11]=3, [12]=3, [13]=3, [14]=3, [15]=3, [16]=3, [17]=3 },
        [9] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [8]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3, [15]=3, [16]=3, [17]=3 },
        [10] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=1, [9]=3, [11]=1, [12]=3, [13]=3, [14]=3, [15]=3, [16]=3, [17]=3 },
        [11] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=1, [8]=3, [9]=3, [10]=3, [13]=3, [14]=3, [15]=3, [16]=3, [17]=3 },
        [12] = { [1]=3, [2]=1, [3]=3, [4]=3, [5]=3, [6]=3, [7]=1, [8]=3, [9]=3, [10]=3, [13]=3, [14]=3, [15]=3, [16]=3, [17]=3 },
        [13] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=1, [6]=1, [7]=1, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [14]=3, [15]=3, [16]=3, [17]=3 },
        [14] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [13]=3, [15]=3, [16]=3, [17]=3 },
        [15] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3, [16]=3, [17]=3 },
        [16] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3, [15]=3, [17]=1 },
        [17] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3, [15]=3, [16]=1 },
    },
    ["Incirlik"] = {
        [1] = { [4]=3, [6]=3, [7]=1, [8]=1, [10]=3, [11]=1 },
        [2] = { [3]=3, [13]=3, [14]=3, [15]=3 },
        [3] = { [2]=3, [12]=3, [14]=3, [15]=3 },
        [4] = { [1]=3, [6]=3, [8]=1, [9]=1, [11]=3 },
        [6] = { [1]=3, [4]=3, [8]=1, [9]=1, [10]=3, [11]=1 },
        [7] = { [1]=1, [9]=1 },
        [8] = { [1]=1, [4]=1, [6]=1, [10]=1, [11]=1 },
        [9] = { [4]=1, [6]=1, [7]=1, [10]=1 },
        [10] = { [1]=3, [6]=3, [8]=1, [9]=1, [11]=1 },
        [11] = { [1]=1, [4]=3, [6]=1, [8]=1, [10]=1 },
        [12] = { [3]=3, [13]=3, [14]=3, [15]=3 },
        [13] = { [2]=3, [12]=3, [14]=3, [15]=1 },
        [14] = { [2]=3, [3]=3, [12]=3, [13]=3 },
        [15] = { [2]=3, [3]=3, [12]=3, [13]=1 },
    },
    ["Incirlik Defence"] = {
        [1] = { [2]=1 },
        [2] = { [1]=1 },
    },
    ["India"] = {
        [4] = { [7]=3, [8]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3, [16]=3, [18]=3, [19]=3, [21]=3 },
        [7] = { [4]=3, [8]=3, [9]=1, [10]=3, [11]=3, [12]=3, [16]=3, [17]=3, [18]=3, [21]=3 },
        [8] = { [4]=3, [7]=3, [9]=1, [11]=3, [12]=3, [16]=3, [17]=3, [18]=3 },
        [9] = { [7]=1, [8]=1, [16]=1, [17]=3, [20]=3, [21]=1, [22]=3 },
        [10] = { [4]=3, [7]=3, [11]=3, [12]=3, [16]=3, [18]=3, [19]=3, [21]=1 },
        [11] = { [4]=3, [7]=3, [8]=3, [10]=3, [12]=3, [13]=3, [14]=3, [16]=3, [18]=3, [19]=3 },
        [12] = { [4]=3, [7]=3, [8]=3, [10]=3, [11]=3, [13]=3, [14]=3, [16]=3, [18]=1, [19]=3, [21]=3 },
        [13] = { [4]=3, [11]=3, [12]=3, [14]=1, [18]=3, [19]=3 },
        [14] = { [4]=3, [11]=3, [12]=3, [13]=1, [18]=3, [19]=3 },
        [15] = { [17]=3, [20]=3, [22]=3 },
        [16] = { [4]=3, [7]=3, [8]=3, [9]=1, [10]=3, [11]=3, [12]=3, [17]=3, [18]=3, [21]=3 },
        [17] = { [7]=3, [8]=3, [9]=3, [15]=3, [16]=3 },
        [18] = { [4]=3, [7]=3, [8]=3, [10]=3, [11]=3, [13]=3, [14]=3, [16]=3, [19]=3, [21]=3 },
        [19] = { [4]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3, [18]=3, [21]=3 },
        [20] = { [9]=3, [15]=3, [22]=3 },
        [21] = { [4]=3, [7]=3, [9]=3, [10]=1, [12]=3, [16]=3, [18]=3, [19]=3 },
        [22] = { [9]=3, [15]=3, [20]=3 },
    },
    ["Jirah"] = {
        [1] = { [2]=3, [5]=3, [8]=3 },
        [2] = { [1]=3, [5]=3, [8]=3, [9]=3, [11]=3, [12]=3 },
        [3] = { [6]=3, [14]=1 },
        [4] = { [6]=3, [7]=1, [10]=3 },
        [5] = { [1]=3, [2]=3, [8]=1, [11]=3, [12]=3 },
        [6] = { [3]=3, [4]=3, [7]=3, [10]=3, [13]=3, [14]=3 },
        [7] = { [4]=1, [6]=3, [10]=1, [13]=1 },
        [8] = { [1]=3, [2]=3, [5]=1, [11]=3, [12]=3 },
        [9] = { [2]=3, [10]=3, [11]=1 },
        [10] = { [4]=3, [6]=3, [7]=1, [9]=3, [13]=1 },
        [11] = { [2]=3, [5]=3, [8]=3, [9]=1, [12]=3 },
        [12] = { [2]=3, [5]=3, [8]=3, [11]=3 },
        [13] = { [6]=3, [7]=1, [10]=1, [14]=3 },
        [14] = { [3]=1, [6]=3, [13]=3 },
    },
    ["Jordan Defence"] = {
        [1] = { [2]=3 },
        [2] = { [1]=3 },
    },
    ["Juliett"] = {
        [1] = { [2]=3, [3]=3, [8]=3, [14]=3, [15]=3 },
        [2] = { [1]=3, [3]=3, [6]=1, [14]=3, [15]=3 },
        [3] = { [1]=3, [2]=3, [8]=1 },
        [4] = { [5]=3, [9]=3, [10]=1, [14]=3 },
        [5] = { [4]=3, [6]=3, [14]=3, [15]=1 },
        [6] = { [5]=3, [14]=3 },
        [7] = { [11]=3, [12]=3, [13]=3 },
        [8] = { [1]=3, [3]=1 },
        [9] = { [4]=3, [10]=1 },
        [10] = { [14]=3 },
        [11] = { [7]=3, [9]=1, [12]=3 },
        [12] = { [7]=3, [11]=3, [13]=3 },
        [13] = { [7]=3, [12]=3 },
        [14] = { [1]=3, [2]=3, [4]=3, [5]=3, [6]=3, [10]=3, [15]=3 },
        [15] = { [1]=3, [2]=3, [5]=1, [14]=3 },
    },
    ["Karavostasi"] = {
        [1] = { [2]=3, [3]=1 },
        [2] = { [1]=3, [3]=3, [4]=3, [5]=3 },
        [3] = { [1]=1, [2]=3 },
        [4] = { [2]=3 },
        [5] = { [2]=3 },
    },
    ["Kilo"] = {
        [1] = { [3]=3, [5]=1, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3 },
        [2] = { [3]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3 },
        [3] = { [1]=3, [2]=3, [4]=1, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3 },
        [4] = { [3]=1, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3 },
        [5] = { [3]=3, [4]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3 },
        [6] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [7]=3, [8]=3, [10]=3, [11]=3 },
        [7] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [8]=3, [10]=3, [11]=3 },
        [8] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [9]=3, [10]=3 },
        [9] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [8]=3, [11]=3 },
        [10] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [11]=3 },
        [11] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [9]=3, [10]=3 },
    },
    ["King Hussein Air College"] = {
        [1] = { [3]=1, [13]=1 },
        [2] = { [6]=3 },
        [3] = { [1]=1, [4]=1, [5]=1, [7]=1, [9]=1, [12]=1, [13]=1 },
        [4] = { [7]=1 },
        [5] = { [3]=1, [7]=1, [9]=1, [10]=1, [12]=1, [13]=1 },
        [6] = { [2]=3, [11]=3 },
        [7] = { [4]=1, [5]=1, [9]=1, [13]=1 },
        [8] = { [9]=1, [10]=1, [13]=1 },
        [9] = { [3]=1, [4]=1, [5]=1, [7]=1, [8]=1, [10]=1 },
        [10] = { [5]=1, [8]=1, [9]=1, [13]=1 },
        [11] = { [6]=3 },
        [12] = { [3]=1 },
        [13] = { [1]=1, [3]=1, [5]=1, [7]=1, [8]=1, [10]=1 },
    },
    ["Larnaca"] = {
        [1] = { [2]=3, [3]=1, [4]=3, [6]=3, [7]=3 },
        [2] = { [1]=3, [3]=3, [4]=3, [7]=3 },
        [3] = { [1]=1, [2]=3, [4]=3 },
        [4] = { [1]=3, [2]=3, [3]=3, [6]=3, [7]=3 },
        [6] = { [1]=3, [4]=3 },
        [7] = { [1]=3, [2]=3, [3]=1, [4]=3 },
    },
    ["Marka"] = {
        [1] = { [3]=3, [4]=3, [5]=3, [6]=3 },
        [2] = { [7]=1 },
        [3] = { [1]=3, [5]=3, [6]=3, [7]=1 },
        [4] = { [1]=3, [5]=3, [6]=3, [7]=1 },
        [5] = { [1]=3, [3]=3, [4]=3, [6]=3, [7]=3 },
        [6] = { [1]=3, [3]=3, [4]=3, [5]=3 },
        [7] = { [3]=1, [5]=3 },
    },
    ["Military Base"] = {
        [1] = { [2]=3, [3]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3 },
        [2] = { [1]=3, [3]=3, [5]=3, [6]=3, [7]=3, [8]=1, [9]=3, [10]=3 },
        [3] = { [1]=3, [2]=3, [4]=3, [5]=1, [8]=1, [9]=1, [10]=1 },
        [4] = { [3]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3 },
        [5] = { [1]=3, [2]=3, [3]=1, [4]=3, [6]=3, [8]=3, [9]=3 },
        [6] = { [1]=3, [2]=3, [4]=3, [5]=3, [7]=1, [8]=1, [10]=3 },
        [7] = { [1]=3, [2]=3, [4]=3, [6]=1, [9]=1 },
        [8] = { [1]=3, [2]=1, [3]=1, [4]=3, [5]=3, [6]=1, [10]=3 },
        [9] = { [1]=3, [2]=3, [3]=1, [4]=3, [5]=3, [7]=1, [10]=3 },
        [10] = { [2]=3, [3]=1, [4]=3, [6]=3, [8]=3, [9]=3 },
    },
    ["Minakh"] = {
        [1] = { [2]=3, [4]=1, [6]=3, [10]=3, [12]=1, [13]=3 },
        [2] = { [1]=3, [3]=1, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=1, [11]=3, [12]=3, [13]=3, [14]=1, [15]=3 },
        [3] = { [2]=1, [4]=3, [5]=1, [6]=3, [7]=3, [8]=3, [9]=3, [11]=3, [12]=3, [13]=3, [15]=1 },
        [4] = { [1]=1, [2]=3, [3]=3, [5]=3, [6]=3, [8]=3, [9]=3, [10]=3, [11]=1, [13]=3, [14]=3, [15]=3 },
        [5] = { [2]=3, [3]=1, [4]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3 },
        [6] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [14]=3, [15]=3 },
        [7] = { [2]=3, [3]=3, [5]=3, [6]=3, [8]=3, [9]=3, [10]=3, [13]=3, [14]=1, [15]=3 },
        [8] = { [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=1, [9]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3, [15]=3 },
        [9] = { [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3, [15]=3 },
        [10] = { [1]=3, [2]=1, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [11]=3, [12]=3, [13]=3, [14]=1, [15]=3 },
        [11] = { [2]=3, [3]=3, [4]=1, [5]=3, [6]=3, [8]=3, [9]=3, [10]=3, [12]=3, [14]=3, [15]=3 },
        [12] = { [1]=1, [2]=3, [3]=3, [5]=3, [6]=3, [8]=3, [9]=3, [10]=3, [11]=3, [13]=3, [14]=3, [15]=3 },
        [13] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [7]=3, [8]=3, [9]=3, [10]=3, [12]=3, [14]=1, [15]=3 },
        [14] = { [2]=1, [4]=3, [5]=3, [6]=3, [7]=1, [8]=3, [9]=3, [10]=1, [11]=3, [12]=3, [13]=1, [15]=3 },
        [15] = { [2]=3, [3]=1, [4]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3 },
    },
    ["Muwaffaq Salti"] = {
        [1] = { [7]=1, [8]=1, [10]=1, [13]=1 },
        [2] = { [6]=1, [10]=1, [11]=1 },
        [3] = { [4]=3, [9]=3, [11]=1 },
        [4] = { [3]=3, [5]=1, [9]=3 },
        [5] = { [4]=1, [11]=1, [12]=1 },
        [6] = { [2]=1, [10]=1, [11]=1 },
        [7] = { [1]=1 },
        [8] = { [1]=1 },
        [9] = { [3]=3, [4]=3 },
        [10] = { [1]=1, [2]=1, [6]=1 },
        [11] = { [2]=1, [5]=1, [6]=1, [12]=1 },
        [12] = { [5]=1, [11]=1 },
        [13] = { [1]=1, [10]=1 },
    },
    ["November"] = {
        [1] = { [2]=3, [3]=1 },
        [2] = { [1]=3, [3]=1, [4]=1 },
        [3] = { [1]=1, [2]=1 },
        [4] = { [2]=1 },
    },
    ["Oscar"] = {
        [1] = { [2]=1, [3]=3, [4]=3, [5]=3, [6]=1, [7]=3, [8]=1, [9]=1, [10]=3, [11]=3, [12]=1, [13]=1, [14]=3, [15]=3 },
        [2] = { [1]=1, [3]=1, [4]=1, [5]=3, [6]=1, [7]=3, [10]=1, [11]=3, [12]=1, [13]=1, [14]=1, [15]=3 },
        [3] = { [1]=3, [2]=1, [4]=1, [5]=3, [7]=3, [8]=1, [9]=1, [11]=3, [12]=1, [13]=3 },
        [4] = { [1]=3, [2]=1, [3]=1, [5]=3, [6]=1, [7]=3, [8]=1, [9]=3, [10]=1, [11]=3, [12]=1, [13]=3, [14]=1 },
        [5] = { [1]=3, [2]=3, [3]=3, [4]=3, [6]=3, [7]=3, [8]=3, [9]=1, [10]=3, [11]=3, [12]=3, [13]=3, [14]=3, [15]=3 },
        [6] = { [1]=1, [2]=1, [4]=1, [5]=3, [7]=3, [9]=1, [10]=1, [11]=3, [12]=1, [13]=3, [14]=1, [15]=1 },
        [7] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [8]=3, [9]=3, [10]=1, [11]=1, [12]=3, [13]=3, [14]=1, [15]=1 },
        [8] = { [1]=1, [4]=1, [5]=3, [7]=3, [11]=3, [12]=1, [13]=3, [15]=3 },
        [9] = { [1]=1, [3]=1, [4]=3, [6]=1, [7]=3, [8]=1, [10]=1, [11]=3, [12]=1, [13]=1, [14]=1, [15]=3 },
        [10] = { [1]=3, [4]=1, [5]=3, [11]=1, [12]=1, [13]=3, [15]=1 },
        [11] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=1, [8]=3, [9]=3, [10]=1, [12]=3, [13]=3, [14]=3, [15]=1 },
        [12] = { [1]=1, [2]=1, [3]=1, [4]=1, [5]=3, [6]=1, [7]=3, [8]=1, [9]=1, [10]=1, [11]=3, [13]=3, [14]=1, [15]=1 },
        [13] = { [1]=1, [2]=1, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=1, [10]=3, [11]=3, [12]=3, [14]=3, [15]=3 },
        [14] = { [1]=3, [2]=1, [4]=1, [5]=3, [6]=1, [7]=1, [8]=1, [9]=1, [11]=3, [12]=1, [13]=3 },
        [15] = { [1]=3, [2]=3, [5]=3, [6]=1, [7]=1, [8]=3, [9]=3, [10]=1, [11]=1, [12]=1, [13]=3 },
    },
    ["Palmyra"] = {
        [1] = { [5]=3, [7]=3, [10]=3 },
        [2] = { [4]=3, [8]=3, [9]=1 },
        [3] = { [5]=3, [7]=3, [10]=3 },
        [4] = { [2]=3, [6]=1, [8]=3, [9]=3 },
        [5] = { [1]=3, [3]=3, [7]=3, [10]=3 },
        [6] = { [4]=1, [7]=3, [9]=1 },
        [7] = { [1]=3, [3]=3, [5]=3, [6]=3, [9]=1, [10]=3 },
        [8] = { [2]=3, [4]=3, [9]=1 },
        [9] = { [2]=1, [4]=3, [6]=1, [7]=1, [8]=1 },
        [10] = { [1]=3, [3]=3, [5]=3, [7]=3 },
    },
    ["Papa"] = {
        [1] = { [3]=1, [5]=1, [8]=3, [9]=1 },
        [2] = { [3]=1, [4]=1, [5]=1, [8]=3, [9]=1 },
        [3] = { [1]=1, [2]=1, [4]=1, [5]=1, [8]=1, [9]=1, [10]=1 },
        [4] = { [1]=1, [2]=1, [3]=1, [6]=1, [7]=1, [8]=3, [10]=1 },
        [5] = { [1]=1, [2]=1, [3]=1, [8]=3, [10]=1 },
        [6] = { [7]=1, [8]=3 },
        [7] = { [4]=1, [6]=1, [8]=3, [9]=1 },
        [8] = { [1]=3, [2]=3, [3]=1, [4]=3, [5]=3, [6]=3, [7]=3, [9]=3, [10]=3 },
        [9] = { [1]=1, [2]=1, [3]=1, [4]=1, [7]=1, [8]=3, [10]=1 },
        [10] = { [3]=1, [5]=1, [8]=3, [9]=1 },
    },
    ["Paphos"] = {
        [1] = { [3]=3, [4]=3, [6]=1, [7]=1, [8]=3, [9]=3, [10]=3, [11]=3, [12]=1, [14]=1, [15]=3, [16]=3 },
        [2] = { [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=1, [11]=1, [14]=1, [15]=3, [16]=3 },
        [3] = { [1]=3, [2]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=1, [11]=1, [12]=3, [16]=3 },
        [4] = { [1]=3, [2]=3, [3]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=1, [11]=3, [12]=3, [14]=3, [16]=3 },
        [5] = { [2]=3, [3]=3, [4]=3, [7]=1, [8]=3, [9]=3, [10]=3, [11]=3, [12]=1, [14]=3, [15]=3, [16]=3 },
        [6] = { [1]=1, [2]=3, [3]=3, [4]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=1, [14]=3, [15]=3, [16]=3 },
        [7] = { [1]=1, [2]=3, [3]=3, [4]=3, [5]=1, [6]=3, [8]=3, [9]=3, [10]=3, [11]=3, [12]=1, [14]=3, [15]=3, [16]=3 },
        [8] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [9]=3, [10]=3, [11]=3, [14]=3, [15]=3, [16]=3 },
        [9] = { [1]=3, [2]=3, [3]=1, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [10]=3, [11]=3, [12]=3, [14]=3, [15]=1, [16]=3 },
        [10] = { [1]=3, [2]=1, [4]=1, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [11]=1, [12]=3, [15]=1, [16]=1 },
        [11] = { [1]=3, [2]=1, [3]=1, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=1, [12]=1, [15]=3, [16]=3 },
        [12] = { [1]=1, [3]=3, [4]=3, [7]=1, [9]=3, [10]=3, [11]=1, [14]=1, [15]=3 },
        [14] = { [1]=1, [2]=1, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [12]=1, [15]=3, [16]=3 },
        [15] = { [1]=3, [2]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=1, [10]=1, [11]=3, [12]=3, [14]=3 },
        [16] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=1, [11]=3, [14]=3 },
    },
    ["Pinarbashi"] = {
        [1] = { [2]=3, [3]=3, [4]=1, [6]=3, [7]=3, [8]=3, [9]=1, [11]=3, [12]=3, [13]=1 },
        [2] = { [1]=3, [5]=1, [8]=3, [11]=3, [12]=3, [13]=3 },
        [3] = { [1]=3, [7]=1, [8]=3, [11]=3, [12]=1, [13]=3 },
        [4] = { [1]=1, [6]=3, [7]=3, [8]=3, [10]=3, [11]=3 },
        [5] = { [2]=1, [7]=3, [8]=3, [9]=3, [13]=1 },
        [6] = { [1]=3, [4]=3, [7]=3, [8]=1 },
        [7] = { [1]=3, [3]=1, [4]=3, [5]=3, [6]=3, [8]=3, [9]=3, [11]=3, [13]=3 },
        [8] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=1, [7]=3, [9]=1, [11]=3, [12]=3, [13]=3 },
        [9] = { [1]=1, [5]=3, [7]=3, [8]=1, [11]=1 },
        [10] = { [4]=3 },
        [11] = { [1]=3, [2]=3, [3]=3, [4]=3, [7]=3, [8]=3, [9]=1, [12]=3, [13]=3 },
        [12] = { [1]=3, [2]=3, [3]=1, [8]=3, [11]=3, [13]=3 },
        [13] = { [1]=1, [2]=3, [3]=3, [5]=1, [7]=3, [8]=3, [11]=3, [12]=3 },
    },
    ["Polis"] = {
        [1] = { [3]=1, [4]=3, [5]=1, [8]=1 },
        [2] = { [3]=1, [4]=3, [5]=1, [6]=1, [7]=3, [8]=3 },
        [3] = { [1]=1, [2]=1, [4]=3, [6]=1, [7]=1 },
        [4] = { [1]=3, [2]=3, [3]=3, [5]=3, [6]=3, [7]=3, [8]=3 },
        [5] = { [1]=1, [2]=1, [4]=3, [7]=1, [8]=3 },
        [6] = { [1]=1, [2]=1, [3]=1, [4]=3, [7]=3, [8]=3 },
        [7] = { [2]=3, [3]=1, [4]=3, [5]=1, [6]=3, [8]=3 },
        [8] = { [1]=1, [2]=3, [4]=3, [5]=3, [6]=3, [7]=3 },
    },
    ["Power Plant"] = {
        [1] = { [2]=1, [3]=3, [4]=3, [6]=3, [8]=1 },
        [2] = { [1]=1, [3]=3, [4]=3, [6]=3, [7]=1, [8]=3 },
        [3] = { [1]=3, [2]=3, [5]=1, [7]=1, [8]=3 },
        [4] = { [1]=3, [2]=3, [5]=1, [7]=1, [8]=3 },
        [5] = { [3]=1, [4]=1, [8]=1 },
        [6] = { [1]=3, [2]=3, [8]=3 },
        [7] = { [2]=1, [3]=1, [4]=1, [8]=1 },
        [8] = { [1]=1, [2]=3, [3]=3, [4]=3, [5]=1, [6]=3, [7]=1 },
    },
    ["Prince Hassan"] = {
        [1] = { [2]=3, [4]=3, [5]=3, [6]=3, [7]=1, [8]=3, [10]=3, [11]=3 },
        [2] = { [1]=3, [3]=3, [9]=3 },
        [3] = { [2]=3, [4]=3, [5]=1, [9]=3 },
        [4] = { [1]=3, [3]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3 },
        [5] = { [1]=3, [4]=3, [6]=3, [7]=3, [8]=3, [10]=3, [11]=3 },
        [6] = { [1]=3, [4]=3, [5]=3, [7]=3, [8]=3, [10]=3, [11]=1 },
        [7] = { [1]=1, [4]=3, [5]=3, [6]=3, [8]=1, [10]=3, [11]=3 },
        [8] = { [1]=3, [4]=3, [5]=3, [6]=3, [7]=1, [10]=3, [11]=3 },
        [9] = { [2]=3, [3]=3, [4]=3, [7]=1, [8]=1 },
        [10] = { [1]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [11]=3 },
        [11] = { [1]=3, [4]=3, [5]=3, [6]=1, [7]=3, [8]=3, [10]=3 },
    },
    ["Radio Tower"] = false,
    ["Ramat David"] = {
        [1] = { [3]=1, [4]=3, [6]=3, [7]=1, [8]=3 },
        [2] = { [3]=3, [4]=3, [6]=1, [7]=3, [8]=1, [9]=3 },
        [3] = { [1]=1, [2]=3, [4]=3, [5]=3, [6]=3, [7]=1, [8]=1, [9]=1 },
        [4] = { [1]=3, [2]=3, [3]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3 },
        [5] = { [3]=3, [4]=3, [6]=3, [7]=3, [8]=1, [9]=3 },
        [6] = { [1]=3, [2]=1, [3]=3, [4]=3, [5]=3, [7]=3, [8]=3, [9]=3 },
        [7] = { [1]=1, [2]=3, [3]=1, [4]=3, [5]=3, [6]=3, [8]=1, [9]=1 },
        [8] = { [1]=3, [2]=1, [3]=1, [4]=3, [5]=1, [6]=3, [7]=1 },
        [9] = { [2]=3, [3]=1, [4]=3, [5]=3, [6]=3, [7]=1 },
    },
    ["Ramat David Defence"] = {
        [1] = { [2]=1, [3]=3, [4]=1, [5]=1 },
        [2] = { [1]=1, [3]=3, [5]=1 },
        [3] = { [1]=3, [2]=3, [5]=3 },
        [4] = { [1]=1 },
        [5] = { [1]=1, [2]=1, [3]=3 },
    },
    ["Rayak"] = {
        [1] = { [6]=3, [7]=3, [12]=1, [13]=3 },
        [2] = { [3]=3, [8]=3, [9]=3, [10]=1, [11]=3 },
        [3] = { [2]=3, [8]=3, [9]=3 },
        [4] = { [5]=1, [9]=3, [10]=3, [11]=1 },
        [5] = { [3]=1, [4]=1, [9]=3, [11]=3 },
        [6] = { [1]=3, [7]=3, [12]=3, [13]=3 },
        [7] = { [1]=3, [6]=3, [11]=3, [12]=3 },
        [8] = { [2]=3, [3]=3, [9]=1, [10]=1, [11]=3 },
        [9] = { [2]=3, [3]=3, [4]=3, [5]=3, [8]=1, [10]=1, [11]=3 },
        [10] = { [2]=1, [3]=1, [4]=3, [8]=1, [9]=1, [11]=3 },
        [11] = { [2]=3, [4]=1, [5]=3, [7]=3, [8]=3, [9]=3, [10]=3, [13]=3 },
        [12] = { [1]=1, [6]=3, [7]=3 },
        [13] = { [1]=3, [6]=3, [11]=3 },
    },
    ["Refinery"] = {
        [1] = { [2]=3, [3]=3 },
        [2] = { [1]=3, [3]=3 },
        [3] = { [1]=3, [2]=3 },
    },
    ["Rene Mouawad"] = {
        [1] = { [6]=1, [7]=1 },
        [2] = { [3]=3, [4]=3, [5]=1, [6]=3, [8]=3 },
        [3] = { [2]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=1, [9]=1, [10]=3, [11]=3 },
        [4] = { [2]=3, [3]=3, [5]=1, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3 },
        [5] = { [2]=1, [3]=3, [4]=1, [7]=1, [8]=3, [9]=3 },
        [6] = { [1]=1, [2]=3, [3]=3, [4]=3, [7]=3, [8]=3 },
        [7] = { [1]=1, [3]=3, [4]=3, [5]=1, [6]=3, [8]=3, [11]=1 },
        [8] = { [2]=3, [3]=1, [4]=3, [5]=3, [6]=3, [7]=3, [9]=1, [10]=3, [11]=3 },
        [9] = { [3]=1, [4]=3, [5]=3, [8]=1, [10]=3 },
        [10] = { [3]=3, [4]=3, [8]=3, [9]=3 },
        [11] = { [3]=3, [4]=3, [7]=1, [8]=3 },
    },
    ["Romeo"] = false,
    ["Rosh Pina"] = {
        [1] = { [2]=3, [4]=3 },
        [2] = { [1]=3, [3]=3, [4]=3 },
        [3] = { [2]=3 },
        [4] = { [1]=3, [2]=3 },
    },
    ["SA-5"] = {
        [1] = { [2]=3, [3]=1, [4]=3 },
        [2] = { [1]=3, [3]=3, [4]=3 },
        [3] = { [1]=1, [2]=3, [4]=3, [5]=1 },
        [4] = { [1]=3, [2]=3, [3]=3, [5]=1 },
        [5] = { [3]=1, [4]=1 },
    },
    ["Shayrat"] = {
        [1] = { [7]=1 },
        [2] = { [5]=3, [7]=3 },
        [3] = { [4]=1, [5]=3, [6]=3, [11]=1 },
        [4] = { [3]=1, [5]=3, [6]=3, [7]=3, [9]=1 },
        [5] = { [2]=3, [3]=3, [4]=3, [6]=3, [7]=3 },
        [6] = { [3]=3, [4]=3, [5]=3, [7]=1, [12]=1 },
        [7] = { [1]=1, [2]=3, [4]=3, [5]=3 },
        [8] = { [9]=3 },
        [9] = { [4]=1, [8]=3 },
        [11] = { [3]=1 },
        [12] = { [6]=1 },
    },
    ["Sierra"] = {
        [1] = { [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=1, [12]=3 },
        [2] = { [1]=3, [3]=3, [4]=1, [5]=3, [6]=3, [7]=3, [8]=1, [9]=1, [10]=3, [12]=3 },
        [3] = { [1]=3, [2]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [12]=3 },
        [4] = { [1]=3, [2]=1, [3]=3, [5]=3, [6]=3, [7]=3, [9]=1, [12]=3 },
        [5] = { [1]=3, [2]=3, [3]=3, [4]=3, [6]=3, [7]=3, [9]=3, [10]=3, [12]=3 },
        [6] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [8]=3, [9]=3, [10]=3, [12]=3 },
        [7] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [8]=3, [9]=3 },
        [8] = { [1]=3, [2]=1, [3]=3, [4]=1, [6]=3, [7]=3, [9]=3, [12]=3 },
        [9] = { [1]=3, [2]=1, [3]=3, [4]=1, [5]=3, [6]=3, [7]=3, [8]=3, [10]=3, [12]=3 },
        [10] = { [2]=3, [3]=3, [5]=3, [6]=3, [9]=3, [11]=3, [12]=1 },
        [11] = { [10]=3 },
        [12] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [8]=3, [9]=3, [10]=1 },
    },
    ["Silkworm Site"] = {
        [1] = { [4]=1, [5]=3, [6]=3, [7]=3 },
        [2] = { [7]=3 },
        [3] = { [4]=3, [5]=3, [6]=3, [7]=3 },
        [4] = { [1]=1, [3]=3, [5]=3, [6]=3, [7]=3 },
        [5] = { [1]=3, [3]=3, [4]=3, [7]=3 },
        [6] = { [1]=3, [3]=3, [4]=3, [7]=1 },
        [7] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=1 },
    },
    ["Substation North"] = {
        [1] = { [3]=3, [4]=3, [5]=3, [6]=1, [8]=3 },
        [2] = { [3]=3, [4]=3, [6]=1, [8]=1 },
        [3] = { [1]=3, [2]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3 },
        [4] = { [1]=3, [2]=3, [5]=3, [6]=3, [7]=3, [8]=1, [9]=3 },
        [5] = { [1]=3, [3]=3, [4]=3, [6]=3, [7]=1, [8]=1, [9]=3 },
        [6] = { [1]=1, [2]=1, [3]=3, [4]=3, [5]=3, [7]=3, [8]=3, [9]=1 },
        [7] = { [3]=3, [4]=3, [5]=1, [6]=3, [8]=1 },
        [8] = { [1]=3, [2]=1, [3]=3, [4]=1, [5]=1, [6]=3, [7]=1, [9]=3 },
        [9] = { [3]=3, [4]=3, [5]=3, [6]=1, [8]=3 },
    },
    ["Substation West"] = false,
    ["TV Tower"] = {
        [1] = { [3]=1, [5]=1, [6]=1 },
        [2] = { [3]=1, [4]=3, [5]=1, [6]=1 },
        [3] = { [1]=1, [2]=1, [4]=1, [7]=1 },
        [4] = { [2]=3, [3]=1, [6]=1 },
        [5] = { [1]=1, [2]=1, [7]=1 },
        [6] = { [1]=1, [2]=1, [4]=1, [7]=1 },
        [7] = { [3]=1, [5]=1, [6]=1 },
    },
    ["Tabqa"] = {
        [1] = { [3]=3, [5]=3, [6]=3, [7]=3, [8]=3, [11]=3, [12]=1 },
        [2] = { [4]=3, [10]=3, [13]=3 },
        [3] = { [1]=3, [6]=3, [7]=1, [8]=3, [11]=1, [12]=3 },
        [4] = { [2]=3, [9]=3, [10]=1, [13]=3, [14]=3 },
        [5] = { [1]=3, [6]=3, [7]=1, [8]=3, [11]=3, [12]=3 },
        [6] = { [1]=3, [3]=3, [5]=3, [7]=3, [8]=3, [11]=3 },
        [7] = { [1]=3, [3]=1, [5]=1, [6]=3, [8]=3, [11]=1, [12]=3 },
        [8] = { [1]=3, [3]=3, [5]=3, [6]=3, [7]=3, [11]=1, [12]=3 },
        [9] = { [4]=3, [10]=3, [13]=3 },
        [10] = { [2]=3, [4]=1, [9]=3, [13]=3, [14]=3 },
        [11] = { [1]=3, [3]=1, [5]=3, [6]=3, [7]=1, [8]=1, [12]=3 },
        [12] = { [1]=1, [3]=3, [5]=3, [7]=3, [8]=3, [11]=3 },
        [13] = { [2]=3, [4]=3, [9]=3, [10]=3, [14]=3 },
        [14] = { [4]=3, [10]=3, [13]=3 },
    },
    ["Taftanaz"] = {
        [1] = { [2]=3, [3]=3, [4]=3, [5]=1, [6]=3, [7]=3, [9]=3, [10]=3 },
        [2] = { [1]=3, [3]=3, [4]=3, [5]=3, [6]=1, [7]=3, [8]=3, [9]=3, [11]=3 },
        [3] = { [1]=3, [2]=3, [4]=3, [5]=3, [7]=3, [8]=3, [9]=3, [11]=3 },
        [4] = { [1]=3, [2]=3, [3]=3, [5]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3 },
        [5] = { [1]=1, [2]=3, [3]=3, [4]=3, [6]=3, [7]=3, [8]=3, [9]=3, [10]=3, [11]=3 },
        [6] = { [1]=3, [2]=1, [4]=3, [5]=3, [7]=3, [8]=3, [9]=3, [10]=1, [11]=3 },
        [7] = { [1]=3, [2]=3, [3]=3, [4]=1, [5]=3, [6]=3, [8]=3, [9]=3, [10]=1 },
        [8] = { [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [9]=3, [10]=3, [11]=3 },
        [9] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3, [6]=3, [7]=3, [8]=3, [10]=3, [11]=3 },
        [10] = { [1]=3, [4]=3, [5]=3, [6]=1, [8]=3, [9]=3 },
        [11] = { [2]=3, [3]=3, [5]=3, [6]=3, [8]=3, [9]=3 },
    },
    ["Tango"] = {
        [1] = { [2]=3, [3]=3, [4]=3, [5]=3, [6]=3 },
        [2] = { [1]=3, [3]=3, [4]=3, [5]=3, [6]=3 },
        [3] = { [1]=3, [2]=3, [4]=3, [5]=3, [6]=3 },
        [4] = { [1]=3, [2]=3, [3]=3, [5]=3, [6]=3 },
        [5] = { [1]=3, [2]=3, [3]=3, [4]=3, [6]=3 },
        [6] = { [1]=3, [2]=3, [3]=3, [4]=3, [5]=3 },
    },
    ["Thalah"] = {
        [1] = { [5]=3, [8]=3 },
        [2] = { [3]=1, [4]=1, [6]=1, [9]=1 },
        [3] = { [2]=1, [4]=1 },
        [4] = { [2]=1, [3]=1, [6]=3, [9]=1 },
        [5] = { [1]=3, [7]=3, [8]=1 },
        [6] = { [2]=1, [4]=3 },
        [7] = { [5]=3, [8]=3 },
        [8] = { [1]=3, [5]=1, [7]=3 },
        [9] = { [2]=1, [4]=1 },
    },
    ["Tiyas"] = {
        [1] = { [2]=1, [12]=1 },
        [2] = { [3]=3, [4]=3, [5]=3, [6]=3, [14]=3, [15]=3, [16]=3 },
        [3] = { [2]=3, [4]=3, [6]=3, [7]=3, [8]=3, [11]=3, [13]=3, [14]=3, [15]=3, [16]=3, [18]=3 },
        [4] = { [2]=3, [3]=3, [5]=3, [6]=3, [7]=3, [8]=3, [11]=3, [13]=3, [14]=3, [16]=3, [18]=3 },
        [5] = { [2]=3, [4]=3, [7]=3, [8]=3, [11]=3, [13]=3, [14]=1, [15]=3, [16]=3, [18]=3 },
        [6] = { [2]=3, [3]=3, [4]=3, [7]=3, [8]=3, [11]=3, [13]=3, [14]=1, [16]=1, [18]=3 },
        [7] = { [2]=1, [3]=3, [4]=3, [5]=3, [6]=3, [8]=1, [10]=1, [14]=3, [15]=3, [16]=3, [17]=1 },
        [8] = { [3]=3, [4]=3, [5]=3, [6]=3, [14]=3, [15]=3, [16]=3 },
        [10] = { [7]=1, [17]=1 },
        [11] = { [3]=3, [4]=3, [5]=3, [6]=3, [14]=3, [15]=3, [16]=3, [17]=1 },
        [12] = { [17]=1 },
        [13] = { [3]=3, [4]=3, [5]=3, [6]=3, [9]=1, [14]=3, [15]=3, [16]=3 },
        [14] = { [2]=3, [3]=3, [4]=3, [5]=1, [6]=1, [7]=3, [8]=3, [11]=3, [13]=3, [15]=3, [16]=3, [18]=3 },
        [15] = { [2]=3, [3]=3, [5]=3, [7]=3, [8]=3, [11]=3, [13]=3, [14]=3, [16]=3, [18]=3 },
        [16] = { [2]=3, [3]=3, [4]=3, [5]=3, [6]=1, [7]=3, [8]=3, [11]=3, [13]=3, [14]=3, [15]=3, [18]=3 },
        [17] = { [7]=1, [10]=1, [11]=1, [12]=1 },
        [18] = { [3]=3, [4]=3, [5]=3, [6]=3, [14]=3, [15]=3, [16]=3 },
    },
    ["Uniform"] = {
        [1] = { [5]=1, [7]=3, [8]=3 },
        [2] = { [3]=1, [7]=3, [8]=3 },
        [3] = { [2]=1, [6]=3, [7]=3, [8]=3 },
        [5] = { [1]=1, [6]=1, [7]=3, [8]=3 },
        [6] = { [3]=3, [5]=1, [7]=3, [8]=3 },
        [7] = { [1]=3, [2]=3, [3]=3, [5]=3, [6]=3, [8]=3, [9]=3 },
        [8] = { [1]=3, [2]=3, [3]=3, [5]=3, [6]=3, [7]=3, [9]=1 },
        [9] = { [4]=1, [7]=3 },
    },
    ["Victor"] = false,
}

-- 2. Road presence inside each main zone
-- A road can exist even if no numbered subzone pair qualifies for a route.
bc.zoneHasRoad = {
    ["Abu al-Duhur"]=true, ["Akrotiri"]=true, ["Aleppo"]=true, ["An Nasiriyah"]=true,
    ["Bassel Al-Assad"]=true, ["Beirut"]=true, ["Ben Gurion"]=true, ["Ben Gurion Defence"]=true,
    ["Bravo"]=true, ["Charlie"]=true, ["Dam"]=true, ["Damascus"]=true, ["Delta"]=true, ["Durayhim"]=true,
    ["Ercan"]=true, ["FOB Alpha"]=true, ["FOB Lima"]=true, ["FOB Mike"]=true, ["Factory"]=true,
    ["Foxtrot"]=true, ["Gecitkale"]=true, ["Golf"]=true, ["Hama"]=true, ["Hatay"]=true, ["Hotel"]=true,
    ["Incirlik"]=true, ["Incirlik Defence"]=true, ["India"]=true, ["Jirah"]=true,
    ["Jordan Defence"]=true, ["Juliett"]=true, ["Karavostasi"]=true, ["Kilo"]=true,
    ["King Hussein Air College"]=true, ["Larnaca"]=true, ["Marka"]=true, ["Military Base"]=true,
    ["Minakh"]=true, ["Muwaffaq Salti"]=true, ["November"]=true, ["Oscar"]=true, ["Palmyra"]=true,
    ["Papa"]=true, ["Paphos"]=true, ["Pinarbashi"]=true, ["Polis"]=true, ["Power Plant"]=true,
    ["Prince Hassan"]=true, ["Radio Tower"]=true, ["Ramat David"]=true, ["Ramat David Defence"]=true,
    ["Rayak"]=true, ["Refinery"]=true, ["Rene Mouawad"]=true, ["Romeo"]=true, ["Rosh Pina"]=true,
    ["SA-5"]=true, ["Shayrat"]=true, ["Sierra"]=true, ["Silkworm Site"]=true, ["Substation North"]=true,
    ["Substation West"]=true, ["TV Tower"]=true, ["Tabqa"]=true, ["Taftanaz"]=true, ["Tango"]=true,
    ["Thalah"]=true, ["Tiyas"]=true, ["Uniform"]=true, ["Victor"]=true,
}

-- 3. Extra road points for approved routes
-- Only endpoints absent from the existing startup road cache. Values are in metres.
-- Keep these separate so they do not change spawn or convoy eligibility.
bc.subZoneRoadPoints = {
    ["Akrotiri-10"] = { x=-35313.34659, z=-267837.20413, distance=121.01633 },
    ["Bravo-3"] = { x=160367.44518, z=51215.87941, distance=1330.84644 },
    ["Ercan-3"] = { x=25821.13011, z=-217435.45564, distance=131.75508 },
    ["Ercan-4"] = { x=25676.92974, z=-218654.78388, distance=12.38626 },
    ["Ercan-5"] = { x=25702.06550, z=-216998.73927, distance=166.34008 },
    ["Ercan-6"] = { x=25357.93565, z=-217459.36894, distance=166.60978 },
    ["Ercan-7"] = { x=22976.47639, z=-219206.45058, distance=181.84608 },
    ["Ercan-8"] = { x=22706.61803, z=-218612.98330, distance=214.05166 },
    ["Ercan-9"] = { x=24027.75257, z=-215653.95850, distance=33.11847 },
    ["Ercan-10"] = { x=25317.91018, z=-216504.55785, distance=270.30638 },
    ["Ercan-11"] = { x=25250.95807, z=-217459.82919, distance=213.05528 },
    ["Ercan-12"] = { x=25539.91715, z=-218213.99488, distance=99.02485 },
    ["Ercan-13"] = { x=26011.91106, z=-218230.39575, distance=42.25664 },
    ["Foxtrot-4"] = { x=116283.05970, z=211611.51913, distance=1150.20297 },
    ["Foxtrot-12"] = { x=114375.06582, z=213519.53179, distance=1119.94127 },
    ["Golf-3"] = { x=76641.23226, z=215835.83741, distance=1154.51384 },
    ["Golf-7"] = { x=75892.97425, z=216104.16952, distance=1099.64019 },
    ["Golf-10"] = { x=76236.90953, z=215950.14031, distance=1473.94156 },
    ["Hatay-12"] = { x=146496.14195, z=39907.14242, distance=306.34781 },
    ["Hatay-13"] = { x=148189.08410, z=40477.55038, distance=209.75261 },
    ["Hatay-15"] = { x=149237.64525, z=39441.00999, distance=37.65693 },
    ["Hatay-16"] = { x=146283.99625, z=39107.39328, distance=241.50071 },
    ["Hatay-17"] = { x=147039.42378, z=40812.07305, distance=72.49444 },
    ["Incirlik-6"] = { x=222539.17632, z=-36435.18747, distance=172.55482 },
    ["Incirlik-10"] = { x=222663.80562, z=-34699.94191, distance=151.58437 },
    ["Incirlik-11"] = { x=222233.71360, z=-35844.28388, distance=220.87934 },
    ["Incirlik-12"] = { x=222280.11005, z=-33396.21724, distance=118.72015 },
    ["Incirlik-13"] = { x=220019.06851, z=-36534.84288, distance=83.50715 },
    ["Incirlik-14"] = { x=219016.73437, z=-35387.55433, distance=103.37535 },
    ["Incirlik-15"] = { x=219040.60454, z=-35753.67668, distance=183.30104 },
    ["India-4"] = { x=30469.36628, z=72663.29806, distance=327.05471 },
    ["India-7"] = { x=29824.47875, z=74509.14566, distance=405.50614 },
    ["India-8"] = { x=28572.49638, z=75437.02786, distance=339.83016 },
    ["India-9"] = { x=29682.39496, z=76076.73075, distance=334.18367 },
    ["India-10"] = { x=33575.25473, z=71112.56640, distance=282.57320 },
    ["India-11"] = { x=28793.28819, z=70540.40225, distance=97.38019 },
    ["India-12"] = { x=30063.82135, z=70522.99537, distance=184.93241 },
    ["India-13"] = { x=27660.07299, z=68356.50076, distance=332.48013 },
    ["India-14"] = { x=27050.80689, z=69137.05180, distance=144.47790 },
    ["India-15"] = { x=28742.72891, z=76804.13973, distance=139.48521 },
    ["India-16"] = { x=29394.80966, z=74770.47304, distance=140.67517 },
    ["India-17"] = { x=26288.51277, z=75979.51455, distance=379.81561 },
    ["India-18"] = { x=31407.91364, z=71480.64093, distance=328.86370 },
    ["India-19"] = { x=32704.82704, z=69707.78592, distance=321.13539 },
    ["India-20"] = { x=31371.01509, z=77662.93819, distance=374.32905 },
    ["India-21"] = { x=34236.44199, z=72622.33798, distance=127.06640 },
    ["India-22"] = { x=33501.68728, z=75879.27796, distance=378.64605 },
    ["Juliett-2"] = { x=16455.81282, z=161957.73765, distance=1173.30800 },
    ["Juliett-6"] = { x=19865.18244, z=161939.76930, distance=1593.70716 },
    ["Juliett-8"] = { x=13653.30596, z=167568.64655, distance=1247.52658 },
    ["Juliett-9"] = { x=13685.25136, z=169164.94128, distance=1090.55857 },
    ["Juliett-10"] = { x=15794.30258, z=167996.85536, distance=2219.40214 },
    ["Oscar-2"] = { x=36728.11979, z=255489.62008, distance=1031.62841 },
    ["Oscar-3"] = { x=36728.11979, z=255489.62008, distance=1444.83617 },
    ["Oscar-6"] = { x=36728.11979, z=255489.62008, distance=1401.39227 },
    ["Oscar-8"] = { x=36728.11979, z=255489.62008, distance=1543.24781 },
    ["Oscar-9"] = { x=37344.77091, z=257503.53162, distance=1109.34975 },
    ["Oscar-10"] = { x=36728.11979, z=255489.62008, distance=1615.35654 },
    ["Oscar-14"] = { x=36728.11979, z=255489.62008, distance=1160.04817 },
    ["Papa-1"] = { x=62373.74798, z=127377.94198, distance=1050.67816 },
    ["Papa-2"] = { x=62081.98896, z=127356.27769, distance=1231.63106 },
    ["Papa-10"] = { x=62352.45934, z=127374.64457, distance=1774.71962 },
    ["Paphos-14"] = { x=-17115.02021, z=-314393.87746, distance=167.09392 },
    ["Paphos-15"] = { x=-17574.07615, z=-314601.42468, distance=101.26755 },
    ["Paphos-16"] = { x=-17854.43283, z=-314338.96100, distance=60.46243 },
    ["Sierra-4"] = { x=56309.73845, z=193765.83638, distance=1773.18896 },
    ["Tiyas-2"] = { x=-58188.67420, z=156964.33975, distance=1652.41208 },
    ["Tiyas-8"] = { x=-58189.72845, z=156703.42299, distance=1263.83039 },
    ["Tiyas-11"] = { x=-58433.37130, z=158000.18855, distance=1094.66109 },
    ["Tiyas-13"] = { x=-58296.93963, z=156012.71743, distance=1092.14222 },
    ["Tiyas-18"] = { x=-58367.01735, z=155852.80075, distance=1631.66894 },
}

if RankingSystem then
bc.rankFile = (lfs and (lfs.writedir()..'Missions/Saves/Foothold_Ranks.lua')) or 'Foothold_Ranks.lua'
env.info('Foothold - Rank file path: '..bc.rankFile)
end
Hunt = GlobalSettings.pvpEnabled ~= true

-- RemoveSouthSyria support begin
local configuredRemoveSouthSyria = RemoveSouthSyria == true
local configuredStartFromIncirlik = GlobalSettings.pvpEnabled ~= true and StartNormal == true and StartFromIncirlik == true
local SOUTH_SYRIA_ZONE_NAMES = {
	'Beirut',
	'Rayak',
	'An Nasiriyah',
	'Damascus',
	'Rosh Pina',
	'Ramat David',
	'Thalah',
	'King Hussein Air College',
	'Prince Hassan',
	'Muwaffaq Salti',
	'Marka',
	'Ben Gurion',
	'Ben Gurion Defence',
	'Ramat David Defence',
	'Jordan Defence',
	'Hidden4',
}
local SOUTH_SYRIA_ZONE_SET = {}
for _, zoneName in ipairs(SOUTH_SYRIA_ZONE_NAMES) do
	SOUTH_SYRIA_ZONE_SET[zoneName] = true
end
local SOUTH_SYRIA_UPGRADE_SET = {
	['Red EWR-south Fixed'] = true,
	['Red EWR-south Fixed Coldwar'] = true,
	['HQ Fixed'] = true,
}

local function removeArrayEntries(array, predicate)
	for i = #array, 1, -1 do
		if predicate(array[i]) then
			table.remove(array, i)
		end
	end
end

local function removeSouthSyriaFromTheaterContainers(containers)
	for i = #containers, 1, -1 do
		local container = containers[i]
		if container.zones then
			removeArrayEntries(container.zones, function(member)
				return SOUTH_SYRIA_ZONE_SET[member.name] == true
			end)
			if #container.zones == 0 then
				table.remove(containers, i)
			end
		end
	end
end

local function resolveRemoveSouthSyria()
	if bc.saveLoaded then
		if CustomFlags['RemoveSouthSyria'] == nil then
			CustomFlags['RemoveSouthSyria'] = false
		end
	else
		CustomFlags['RemoveSouthSyria'] = configuredRemoveSouthSyria
	end
	RemoveSouthSyria = CustomFlags['RemoveSouthSyria'] == true
	return RemoveSouthSyria
end

local function applyRemoveSouthSyria()
	if not RemoveSouthSyria then return false end

	local removedZoneObjects = {}
	for _, zoneName in ipairs(SOUTH_SYRIA_ZONE_NAMES) do
		local removedZone = bc:unregisterZone(zoneName)
		if removedZone then
			removedZoneObjects[removedZone] = true
		end
	end
	for zoneKey, zone in pairs(zones) do
		if removedZoneObjects[zone] then
			zones[zoneKey] = nil
		end
	end

	for _, zone in ipairs(bc.zones) do
		for _, upgradeList in pairs({ zone.upgrades and zone.upgrades.red, zone.randomUpgradesRed, zone._configuredStaticUpgrades }) do
			removeArrayEntries(upgradeList, function(entry)
				local entryName = type(entry) == 'table' and (entry.n or entry.name or entry[1]) or entry
				return SOUTH_SYRIA_UPGRADE_SET[entryName] == true
			end)
		end
		removeArrayEntries(zone.groups, function(groupCommander)
			return SOUTH_SYRIA_ZONE_SET[groupCommander.targetzone] == true
		end)
	end

	removeArrayEntries(supplyZones, function(zoneName)
		return SOUTH_SYRIA_ZONE_SET[zoneName] == true
	end)
	for zoneName in pairs(SOUTH_SYRIA_ZONE_SET) do
		supplyZonesSet[zoneName] = nil
	end
	local blueBomberConfig = StrategicBomber.GetConfig(coalition.side.BLUE)
	removeArrayEntries(blueBomberConfig.recoveryZones, function(zoneName)
		return SOUTH_SYRIA_ZONE_SET[zoneName] == true
	end)

	removeArrayEntries(TheaterInfrastructure, function(infrastructure)
		if SOUTH_SYRIA_ZONE_SET[infrastructure.sourceZone] then return true end
		for _, targetZone in ipairs(infrastructure.targetZones or {}) do
			if SOUTH_SYRIA_ZONE_SET[targetZone] then return true end
		end
		return false
	end)

	removeSouthSyriaFromTheaterContainers(TheaterRegions)
	removeSouthSyriaFromTheaterContainers(TheaterAreas)

	bc:markReindexCombatFilterDirty()
	bc:markSupplyCacheDirty()
	return true
end

local function anyRegisteredZoneBlue(...)
	for i = 1, select('#', ...) do
		local zone = bc:getZoneByName(select(i, ...))
		if zone and zone.side == coalition.side.BLUE then return true end
	end
	return false
end
-- RemoveSouthSyria support end

zones = {
	akrotiri = ZoneCommander:new({zone='Akrotiri', side=(StartNormal and not configuredStartFromIncirlik) and 2 or 1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, size='bignosam', level=20, upgrades=upgrades.airfield, crates={}, flavorText=flavor.akrotiri}),
    paphos = ZoneCommander:new({zone='Paphos', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, size='bignosam', level=20, upgrades=upgrades.airfield, crates={}, flavorText=flavor.paphos}),
    polis = ZoneCommander:new({zone='Polis', side=1, facility='farp', isHeloSpawn=true, level=20,size='small', upgrades=upgrades.insSAM, crates={}, flavorText=flavor.polis}),
	karavostasi = ZoneCommander:new({zone='Karavostasi', side=1, facility='farp', isHeloSpawn=true, level=20,size='small', upgrades=upgrades.milbase2, crates={}, flavorText=flavor.karavostasi}),
    larnaca = ZoneCommander:new({zone='Larnaca', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, size='bignosam', level=20, upgrades=upgrades.airfield, crates={}, flavorText=flavor.larnaca}),
    ercan = ZoneCommander:new({zone='Ercan', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, size='bignosam', level=20, upgrades=upgrades.airfield, crates={}, flavorText=flavor.ercan}),
    pinarbashi = ZoneCommander:new({zone='Pinarbashi', side=1, facility='airbase', isHeloSpawn=true, size='bignosam', level=20, upgrades=upgrades.airfield, crates={}, flavorText=flavor.pinarbashi}),
	gecitkale = ZoneCommander:new({zone='Gecitkale', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, size='bignosam', level=20, upgrades=upgrades.airfield, crates={}, flavorText=flavor.gecitkale}),
	incirlik = ZoneCommander:new({zone='Incirlik', side=configuredStartFromIncirlik and 2 or 1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, level=20,size='big', upgrades=upgrades.Incirlik, crates={}, flavorText=flavor.incirlik}),
	hatay = ZoneCommander:new({zone='Hatay', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, size='bignosam', level=20, upgrades=upgrades.airfield, crates={}, flavorText=flavor.hatay}),
	minakh = ZoneCommander:new({zone='Minakh', side=1, facility='airbase', isHeloSpawn=true, level=20, size='bignosam', upgrades=upgrades.airfield2, crates={}, flavorText=flavor.minakh}),
	aleppo = ZoneCommander:new({zone='Aleppo', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, size='bignosam', level=20, upgrades=upgrades.airfield, crates={}, flavorText=flavor.aleppo}),
	taftanaz = ZoneCommander:new({zone='Taftanaz', side=1, facility='farp', isHeloSpawn=true, level=20, size='bignosam', upgrades=upgrades.airfield2, crates={}, flavorText=flavor.taftanaz}),
	jirah = ZoneCommander:new({zone='Jirah', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, level=20,size='mediumbig', upgrades=upgrades.insAirfield, crates={}, flavorText=flavor.jirah}),
	tabqa = ZoneCommander:new({zone='Tabqa', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, level=20, upgrades=upgrades.insAirfield, crates={}, flavorText=flavor.tabqa}),
	alduhur = ZoneCommander:new({zone='Abu al-Duhur', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, level=20, upgrades=upgrades.airfield3, crates={}, flavorText=flavor.alduhur}),
	alassad = ZoneCommander:new({zone='Bassel Al-Assad', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, size='bignosam', level=20, upgrades=upgrades.airfield, crates={}, flavorText=flavor.alassad,customSuspendNmRed = ((CustomFlags['StartNormalFalse'] == false) or (CustomFlags['StartNormalFalse'] == nil and StartNormal)) and 100 or nil}),
	hama = ZoneCommander:new({zone='Hama', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, level=20, size='bignosam', upgrades=upgrades.airfield2, crates={}, flavorText=flavor.hama}),
	palmyra = ZoneCommander:new({zone='Palmyra', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, level=20,size='extrabig', upgrades=upgrades.airfield2palmyra, crates={}, flavorText=flavor.palmyra}),
	powerplant = ZoneCommander:new({zone='Power Plant', side=1, facility='none',size='smallmedium', level=20, upgrades=upgrades.generic, crates={}, flavorText=flavor.powerplant, income=0.5}),
	alpha = ZoneCommander:new({zone='FOB Alpha', side=1, facility='farp', isHeloSpawn=true, level=20, upgrades=upgrades.minimal, crates={}, flavorText=flavor.alpha}),
	bravo = ZoneCommander:new({zone='Bravo', side=1, facility='none', level=20, upgrades=upgrades.bravofixed, crates={}, flavorText=flavor.bravo}),
	charlie = ZoneCommander:new({zone='Charlie', side=1, facility='none',size='small', level=20, upgrades=upgrades.ewrcharlie, crates={}, flavorText=flavor.charlie}),
	delta = ZoneCommander:new({zone='Delta', side=1, facility='none', level=20,size='sam2', upgrades=upgrades.deltafixed, crates={}, flavorText=flavor.delta}),
	redcarrier = ZoneCommander:new({zone='Red Carrier', side=1, facility='carrier', isHeloSpawn=Era ~= 'Vietnam' and true or nil, level=20, upgrades=upgrades.ships, crates={}, flavorText=flavor.redcarrier}),
	foxtrot = ZoneCommander:new({zone='Foxtrot', side=1, facility='farp', isHeloSpawn=true, level=20,size='medium', upgrades=upgrades.insGenericFoxtrotFixed, crates={}, flavorText=flavor.foxtrot,customSuspendNmBlue = 60}),
	golf = ZoneCommander:new({zone='Golf', side=1, facility='none', level=20, upgrades=upgrades.insSAM, crates={}, flavorText=flavor.golf}),
	hotel = ZoneCommander:new({zone='Hotel', side=1, facility='farp', isHeloSpawn=true, level=20,size='sam', upgrades=upgrades.HotelFixed, crates={}, flavorText=flavor.hotel,customSuspendNmRed = ((CustomFlags['StartNormalFalse'] == false) or (CustomFlags['StartNormalFalse'] == nil and StartNormal)) and 130 or nil}),
	india = ZoneCommander:new({zone='India', side=1, facility='farp', isHeloSpawn=true, level=20,size='sam', upgrades=upgrades.indiaFixed, crates={}, flavorText=flavor.india}),
	juliett = ZoneCommander:new({zone='Juliett', side=1, facility='farp', isHeloSpawn=true, level=20,size='sam', upgrades=upgrades.juliettFixed, crates={}, flavorText=flavor.juliett}),
	kilo = ZoneCommander:new({zone='Kilo', side=1, facility='none', level=20, upgrades=upgrades.ewr, crates={}, flavorText=flavor.kilo}),
	foblima = ZoneCommander:new({zone='FOB Lima', side=0, facility='none', isHeloSpawn=true, level=20, upgrades=upgrades.minimal, crates={}, flavorText=flavor.foblima, NeutralAtStart=true,customSuspendNmBlue = 60}),
	fobmike = ZoneCommander:new({zone='FOB Mike', side=0, facility='none', isHeloSpawn=true, level=20, upgrades=upgrades.minimal, crates={}, flavorText=flavor.fobmike, NeutralAtStart=true,customSuspendNmBlue = 60}),
	november = ZoneCommander:new({zone='November', side=1, facility='ground', level=20,size='smallmedium', upgrades=upgrades.generic, crates={}, flavorText=flavor.november}),
	oscar = ZoneCommander:new({zone='Oscar', side=1, facility='none', level=20, upgrades=upgrades.insMinimum, crates={}, flavorText=flavor.oscar, customSuspendNmBlue = 48}),
	papa = ZoneCommander:new({zone='Papa', side=1, facility='none', level=20, upgrades=upgrades.PapaFixed, crates={}, flavorText=flavor.papa}),
	romeo = ZoneCommander:new({zone='Romeo', side=1, facility='ground', level=20, upgrades=upgrades.generic, crates={}, flavorText=flavor.romeo}),
	sierra = ZoneCommander:new({zone='Sierra', side=1, facility='none', level=20, upgrades=upgrades.radarstrike, crates={}, flavorText=flavor.sierra}),
	tango = ZoneCommander:new({zone='Tango', side=1, facility='none', level=20, upgrades=upgrades.insOutpost, crates={}, flavorText=flavor.tango}),
	uniform = ZoneCommander:new({zone='Uniform', side=1, facility='none', level=20, upgrades=upgrades.insOutpost, crates={}, flavorText=flavor.uniform}),
	victor = ZoneCommander:new({zone='Victor', side=1, facility='none', level=20, upgrades=upgrades.insAmbush, crates={}, flavorText=flavor.victor}),
	substationnorth = ZoneCommander:new({zone='Substation North', side=1, facility='none', level=20, upgrades=upgrades.insMinimum, crates={}, flavorText=flavor.substationnorth}),
	durayhim = ZoneCommander:new({zone='Durayhim', side=1, facility='farp', isHeloSpawn=true, level=20, upgrades=upgrades.insGeneric, crates={}, flavorText=flavor.durayhim}),
	dam = ZoneCommander:new({zone='Dam', side=1, facility='ground', level=20,size='smallmedium', upgrades=upgrades.damupgrade, crates={}, flavorText=flavor.dam, income=0.5}),
	tv = ZoneCommander:new({zone='TV Tower', side=1, facility='none', level=20, upgrades=upgrades.insMinimum, crates={}, flavorText=flavor.tv}),
	sa5 = ZoneCommander:new({zone='SA-5', side=1, facility='none', level=20,size='sam', upgrades=upgrades.sa5, crates={}, flavorText=flavor.sa5, customSuspendNmRed = 100}),
	milbase = ZoneCommander:new({zone='Military Base', side=1, facility='farp', isHeloSpawn=true, level=20, upgrades=upgrades.milbase, crates={}, flavorText=flavor.milbase,customSuspendNmBlue = 60}),
	refinery = ZoneCommander:new({zone='Refinery', side=1, facility='ground', level=20,size='smallmedium', upgrades=upgrades.generic, crates={}, flavorText=flavor.refinery, income=0.5,customSuspendNmBlue = 70}),
	factory = ZoneCommander:new({zone='Factory', side=1, facility='ground', level=20,size='smallmedium', upgrades=upgrades.generic, crates={}, flavorText=flavor.factory, income=0.5}),
	substationwest = ZoneCommander:new({zone='Substation West', side=1, facility='none', level=20,size='smallmedium', upgrades=upgrades.generic, crates={}, flavorText=flavor.substationwest}),
	radio = ZoneCommander:new({zone='Radio Tower', side=1, facility='none', isHeloSpawn=true, level=20,size='smallmedium', upgrades=upgrades.generic, crates={}, flavorText=flavor.radio}),
	renemouawad = ZoneCommander:new({zone='Rene Mouawad', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, size='medium', level=20, upgrades=upgrades.airfield, crates={}, flavorText=flavor.renemouawad}),
	beirut = ZoneCommander:new({zone='Beirut', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, size='medium', level=20, upgrades=upgrades.airfield, crates={}, flavorText=flavor.beirut}),
	rayak = ZoneCommander:new({zone='Rayak', side=1, facility='airbase', isHeloSpawn=true, size='bignosam', level=20, upgrades=upgrades.airfield, crates={}, flavorText=flavor.rayak}),
	tiyas = ZoneCommander:new({zone='Tiyas', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, level=20,size='medium', upgrades=upgrades.generic, crates={}, flavorText=flavor.tiyas}),
	damascus = ZoneCommander:new({zone='Damascus', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, size='bignosam', level=20, upgrades=upgrades.airfield, crates={}, flavorText=flavor.damascus}),
	annasiriyah = ZoneCommander:new({zone='An Nasiriyah', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, level=20, size='bignosam', upgrades=upgrades.airfield2, crates={}, flavorText=flavor.annasiriyah, customSuspendNmRed = 80,customSuspendNmBlue = 70}),
	thalah = ZoneCommander:new({zone='Thalah', side=1, facility='airbase', isHeloSpawn=true, level=20, size='bignosam', upgrades=upgrades.airfield2, crates={}, flavorText=flavor.thalah}),

	kinghussein = ZoneCommander:new({zone='King Hussein Air College', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, size='medium', level=20, upgrades=upgrades.airfield, crates={}, flavorText=flavor.kinghussein}),
	muwaffaq = ZoneCommander:new({zone='Muwaffaq Salti', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, level=20, size='bignosam', upgrades=upgrades.airfield2, crates={}, flavorText=flavor.muwaffaq}),
	princehassan = ZoneCommander:new({zone='Prince Hassan', side=1, facility='airbase', isHeloSpawn=true, level=20, size='bignosam', upgrades=upgrades.airfield2, crates={}, flavorText=flavor.princehassan}),
	bengurion = ZoneCommander:new({zone='Ben Gurion', side=StartNormal and 1 or 2, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, level=20, size=StartNormal and 'medium' or 'bignosam', upgrades=upgrades.airfield2, crates={}, flavorText=flavor.bengurion}),
	ramatdavid = ZoneCommander:new({zone='Ramat David', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, level=20, size='medium', upgrades=upgrades.airfield2, crates={}, flavorText=flavor.ramatdavid}),
	roshpina = ZoneCommander:new({zone='Rosh Pina', side=1, facility='airbase', isHeloSpawn=true, level=20, size='bignosam', upgrades=upgrades.airfield2, crates={}, flavorText=flavor.roshpina}),
	marka = ZoneCommander:new({zone='Marka', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, level=20, size='bignosam', upgrades=upgrades.airfield2, crates={}, flavorText=flavor.marka}),
	shayrat = ZoneCommander:new({zone='Shayrat', side=1, facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, size='bignosam', level=20, upgrades=upgrades.airfield, crates={}, flavorText=flavor.shayrat}),


	benguriondefence = ZoneCommander:new({zone='Ben Gurion Defence', side=1, facility='none',size='sam', level=20, upgrades=upgrades.bengurionDefence, crates={}, flavorText=flavor.benguriondefence}),
	ramatdaviddefence = ZoneCommander:new({zone='Ramat David Defence', side=1, facility='none', level=20,size='sam', upgrades=upgrades.ramatdavidDefence, crates={}, flavorText=flavor.ramatdaviddefence}),
	jordandefence = ZoneCommander:new({zone='Jordan Defence',size='samspecial', side=1, facility='none', level=20, upgrades=upgrades.jordanDefence, crates={}, flavorText=flavor.jordandefence}),
	incirlikdefence = ZoneCommander:new({zone='Incirlik Defence', side=1, facility='none',size='sam', level=20, upgrades=upgrades.incirlikdefence, crates={}, flavorText=flavor.incirlikdefence,customSuspendNm = ((CustomFlags['StartNormalFalse'] == false) or (CustomFlags['StartNormalFalse'] == nil and StartNormal)) and 140 or nil}),

	silkworm = ZoneCommander:new({zone='Silkworm Site', side=1, facility='none', size='shorad', level=3, upgrades=upgrades.SilkDefence, crates={}, flavorText=flavor.silkworm}),
	hiddenewr = ZoneCommander:new({zone='HiddenEWR', side=1, facility='none', size='shoradsmall', level=25, upgrades=upgrades.EwrHiddenNetwork, crates={}, flavorText=flavor.hidden1}),
	hidden2 = ZoneCommander:new({zone='Hidden2', side=0, facility='none', level=25, upgrades=upgrades.hidden2Group, crates={}, flavorText=flavor.hidden2, NeutralAtStart=true}),
	hidden3 = ZoneCommander:new({zone='Hidden3', side=0, facility='none', level=25, upgrades=upgrades.hidden3Group, crates={}, flavorText=flavor.hidden3, NeutralAtStart=true}),
	hidden4 = ZoneCommander:new({zone='Hidden4', side=0, facility='none', level=25, upgrades=upgrades.hidden2Group, crates={}, flavorText=flavor.hidden4, NeutralAtStart=true}),
-- Escort mission

}

local pvpVictoryZones, pvpStartingOwners, pvpStartingTerritoryOrder

-- National fixed radar owners.
if GlobalSettings.pvpEnabled == true then
	zones.hiddenewr.upgrades = { blue={}, red={'Red EWR Fixed Pvp'} }
	zones.hiddenewr.isHidden = true
	zones.hiddenewr.size = nil
	zones.hiddenewr.level = 1
	zones.blueEwr = ZoneCommander:new({zone='HiddenBlueEWR', side=2, facility='none', level=10,
		upgrades={blue={'Blue EWR Fixed Pvp', 'Blue EWR Fixed Pvp-1', 'Blue EWR Fixed Pvp-2', 'Blue EWR Fixed Pvp-3', 'Blue EWR Fixed Pvp-4', 'Blue EWR Fixed Pvp-5'}, red={}}, crates={}, isHidden=true})
end
-- End national fixed radar owners.

-- Guaranteed SAMs apply only to these starting Blue zones.
if GlobalSettings.pvpEnabled ~= true and zones.akrotiri.side == 2 then
	zones.akrotiri.upgrades.blue[3] = { n = zones.akrotiri.upgrades.blue[3], p = true }
end
if GlobalSettings.pvpEnabled ~= true and zones.bengurion.side == 2 then
	zones.bengurion.upgrades.blue[3] = { n = zones.bengurion.upgrades.blue[3], p = true }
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
	AntiShipPlaneTemplate = {
	--"Viggen_Blue",
	"Hornet_Anti_Ship"
	}

function CasAltitude() return math.random(15,25)*1000 end
function CapAltitude() return math.random(22,32)*1000 end
function SeadAltitude() return math.random(25,33)*1000 end
function RunwayStrikeAltitude() return math.random(23,28)*1000 end

zones.akrotiri:addGroups({
	DirectorCapability:new({name='Akrotiri-supply-Paphos', mission='supply', template='HeloSupplyTemplate', targetzone='Paphos'}),
	DirectorCapability:new({name='Akrotiri-supply-Ercan', mission='supply', template='PlaneSupplyTemplate', targetzone='Ercan'}),
	DirectorCapability:new({name='Akrotiri-supply-Larnaca', mission='supply', template='PlaneSupplyTemplate', targetzone='Larnaca'}),
	
	DirectorCapability:new({name='Akrotiri-patrol-Larnaca', mission='patrol', template='CapPlaneTemplate',MissionType='CAP', targetzone='Larnaca', Altitude = CapAltitude()}),
	
	DirectorCapability:new({name='Akrotiri-attack-Larnaca', mission='attack', template='CapPlaneTemplate',MissionType='CAP', targetzone='Larnaca', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Akrotiri-patrol-Paphos', mission='patrol', template='CapPlaneTemplate',MissionType='CAP', targetzone='Paphos', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Akrotiri-attack-Ercan', mission='attack', template='CapPlaneTemplate',MissionType='CAP', targetzone='Ercan', Altitude = CapAltitude()}),

	DirectorCapability:new({name='Akrotiri-attack-Paphos-Cas', mission='attack', template='CasHeloTemplate',MissionType='CAS', targetzone='Paphos'}),
	DirectorCapability:new({name='Akrotiri-attack-Ercan-Cas', mission='attack', template='CasPlaneTemplate',MissionType='CAS', targetzone='Ercan', Altitude = CasAltitude()}),

})

zones.paphos:addGroups({
	DirectorCapability:new({name='Paphos-supply-Polis', mission='supply', template='HeloSupplyTemplate', targetzone='Polis'}),
	DirectorCapability:new({name='Paphos-attack-Polis', mission='attack', template='CasHeloTemplate',MissionType='CAS', targetzone='Polis'}),
	DirectorCapability:new({name='Paphos-attack-Pinarbashi-Cas', mission='attack', template='CasPlaneTemplate',MissionType='CAS', targetzone='Pinarbashi', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Paphos-supply-Akrotiri', mission='supply', template='HeloSupplyTemplate', targetzone='Akrotiri'}),

})


zones.polis:addGroups({
	DirectorCapability:new({name='Polis-supply-Paphos', mission='supply', template='HeloSupplyTemplate', targetzone='Paphos'}),
	DirectorCapability:new({name='Polis-supply-Karavostasi', mission='supply', template='HeloSupplyTemplate', targetzone='Karavostasi'}),
	DirectorCapability:new({name='Polis-attack-Paphos', mission='attack', template='AttackConvoy', targetzone='Paphos', type='surface'}),
})

zones.karavostasi:addGroups({
	DirectorCapability:new({name='karavostasi-supply-Polis', mission='supply', template='HeloSupplyTemplate', targetzone='Polis'}),
	DirectorCapability:new({name='karavostasi-supply-Pinarbashi', mission='supply', template='HeloSupplyTemplate', targetzone='Pinarbashi'}),

	DirectorCapability:new({name='karavostasi-attack-Pinarbashi-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Pinarbashi'}),
	DirectorCapability:new({name='karavostasi-attack-Paphos-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Paphos'}),
	DirectorCapability:new({name='karavostasi-attack-Polis-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Polis'}),

	DirectorCapability:new({name='karavostasi-attack-Polis-convoy', mission='attack', template='AttackConvoy', targetzone='Polis', type='surface'}),
})

zones.pinarbashi:addGroups({
	DirectorCapability:new({name='Pinarbashi-supply-Karavostasi', mission='supply', template='HeloSupplyTemplate', targetzone='Karavostasi'}),
	DirectorCapability:new({name='Pinarbashi-supply-Gecitkale', mission='supply', template='SupplyConvoy', targetzone='Gecitkale', type='surface'}),
	DirectorCapability:new({name='Pinarbashi-supply-Ercan', mission='supply', template='HeloSupplyTemplate', targetzone='Ercan'}),
	DirectorCapability:new({name='Pinarbashi-attack-Karavostasi-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Karavostasi'}),

})

zones.ercan:addGroups({
	DirectorCapability:new({name='Ercan-supply-Larnaca', mission='supply', template='HeloSupplyTemplate', targetzone='Larnaca'}),
	DirectorCapability:new({name='Ercan-supply-Gecitkale', mission='supply', template='HeloSupplyTemplate', targetzone='Gecitkale'}),
	DirectorCapability:new({name='Ercan-attack-Incirlik', mission='attack', template='CapPlaneTemplate',MissionType='CAP', targetzone='Incirlik', Altitude = CapAltitude(), Bluecondition = function() return zones.redcarrier.side == 2 end}),
	DirectorCapability:new({name='Ercan-patrol-Ercan-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Ercan', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Ercan-attack-Paphos-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Paphos', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Ercan-patrol-Paphos-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Paphos', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Ercan-patrol-Karavostasi-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Karavostasi', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Ercan-attack-Paphos-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Paphos', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Ercan-attack-Polis-CAS', mission='attack', template='CasPlaneTemplate', targetzone='Polis',MissionType='CAS', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Ercan-attack-Pinarbashi', mission='attack', template='AttackConvoy', targetzone='Pinarbashi', type='surface'}),
	

})

zones.gecitkale:addGroups({
	DirectorCapability:new({name='Gecitkale-supply-Ercan', mission='supply', template='HeloSupplyTemplate', targetzone='Ercan'}),
	DirectorCapability:new({name='Gecitkale-supply-Pinarbashi', mission='supply', template='HeloSupplyTemplate', targetzone='Pinarbashi'}),
	DirectorCapability:new({name='Gecitkale-supply-Larnaca', mission='supply', template='HeloSupplyTemplate', targetzone='Larnaca'}),
	DirectorCapability:new({name='Gecitkale-supply-Incirlik', mission='supply', template='PlaneSupplyTemplate', targetzone='Incirlik',AllowSupplyLaunchFromSuspendedZone = true}),
	DirectorCapability:new({name='Gecitkale-supply-Bassel Al-Assad', mission='supply', template='PlaneSupplyTemplate', targetzone='Bassel Al-Assad',AllowSupplyLaunchFromSuspendedZone = true}),
	DirectorCapability:new({name='Gecitkale-patrol-Red carrier', mission='patrol', template='CapPlaneTemplate',MissionType='CAP', targetzone='Red Carrier', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Gecitkale-patrol-Paphos', mission='patrol', template='CapPlaneTemplate',MissionType='CAP', targetzone='Paphos', Altitude = CapAltitude()}),
	--GroupCommander:new({name='Gecitkale-supply-Carrier', mission='supply', template='HeloSupplyTemplate', targetzone='Red Carrier'}),
	DirectorCapability:new({name='Gecitkale-attack-Pinarbashi-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Pinarbashi'}),
	DirectorCapability:new({name='Gecitkale-attack-Paphos-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Paphos', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Gecitkale-attack-Paphos-rwy', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Paphos', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='Gecitkale-attack-Akrotiri-rwy', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Akrotiri', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='Gecitkale-attack-Ercan-Convoy', mission='attack', template='AttackConvoy', targetzone='Ercan', type='surface'}),
	GroupCommander:new({name='Gecitkale-supply-Carrier-Boat', mission='supply', targetzone='Red Carrier', type='surface'}),

})


zones.larnaca:addGroups({
	DirectorCapability:new({name='Larnaca-supply-Bassel Al-Assad', mission='supply', template='PlaneSupplyTemplate', targetzone='Bassel Al-Assad'}),
	DirectorCapability:new({name='Larnaca-patrol-Larnaca-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Larnaca', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Larnaca-attack-Paphos-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Paphos', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Larnaca-attack-Polis-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Polis', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Larnaca-attack-Red Carrier-AntiShip', mission='attack', template='AntiShipPlaneTemplate', MissionType='ANTISHIP', targetzone='Red Carrier', Altitude = 15000}),
	DirectorCapability:new({name='Larnaca-supply-Akrotiri', mission='supply', template='HeloSupplyTemplate', targetzone='Akrotiri'}),

})

zones.incirlik:addGroups({
	DirectorCapability:new({name='Incirlik-supply-Hatay', mission='supply', template='PlaneSupplyTemplate', targetzone='Hatay'}),
	DirectorCapability:new({name='Incirlik-supply-Bassel Al-Assad', mission='supply', template='PlaneSupplyTemplate', targetzone='Bassel Al-Assad'}),
	--GroupCommander:new({name='Incirlik-supply-Aleppo', mission='supply', template='PlaneSupplyTemplate', targetzone='Aleppo'}),
	DirectorCapability:new({name='Incirlik-supply-FOB Alpha', mission='supply', template='HeloSupplyTemplate', targetzone='FOB Alpha'}),
	DirectorCapability:new({name='Incirlik-supply-Incirlik-Defence', mission='supply', template='SupplyConvoy', targetzone='Incirlik Defence', type='surface', Redcondition = function() return not CustomFlags["IncirlikWarehouse"] end}),
	--GroupCommander:new({name='Incirlik-supply-Carrier', mission='supply', template='HeloSupplyTemplate', targetzone='Red Carrier', Bluecondition = function() return true end}),
	DirectorCapability:new({name='Incirlik-patrol-Incirlik-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Incirlik', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Incirlik-patrol-Carrier-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Red Carrier', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Incirlik-attack-Gecitkale-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Gecitkale', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Incirlik-attack-Hatay-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Hatay', Altitude = CasAltitude()}),
})

zones.hatay:addGroups({
	DirectorCapability:new({name='Hatay-supply-Minakh', mission='supply', template='HeloSupplyTemplate', targetzone='Minakh'}),
	DirectorCapability:new({name='Hatay-supply-Taftanaz', mission='supply', template='HeloSupplyTemplate', targetzone='Taftanaz'}),
	DirectorCapability:new({name='Hatay-supply-Al-Assad', mission='supply', template='HeloSupplyTemplate', targetzone='Bassel Al-Assad'}),
	DirectorCapability:new({name='Hatay-supply-Bravo', mission='supply', template='HeloSupplyTemplate', targetzone='Bravo'}),
	DirectorCapability:new({name='Hatay-patrol-Hatay-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Hatay', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Hatay-attack-Incirlik-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Incirlik', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Hatay-attack-Taftanaz-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Taftanaz'}),
	DirectorCapability:new({name='Hatay-attack-Minakh-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Minakh', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Hatay-attack-Jirah-RunwayStrike', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', Airbase='Incirlik', targetzone='Jirah', Altitude = RunwayStrikeAltitude(), Bluecondition = function() return zones.aleppo.side == 2 end}),
	DirectorCapability:new({name='Hatay-attack-al-Duhur-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Abu al-Duhur', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Hatay-attack-Minakh-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Minakh', type='surface',SetActiveMission = true}),

})

zones.durayhim:addGroups({
	DirectorCapability:new({name='Durayhim-attack-Duhur-1', mission='attack', template='AttackConvoy', targetzone='Abu al-Duhur', type='surface'}),
	DirectorCapability:new({name='Durayhim-attack-Duhur-2', mission='attack', template='AttackConvoy', targetzone='Abu al-Duhur', type='surface'}),
	DirectorCapability:new({name='Durayhim-attack-Duhur-3', mission='attack', template='AttackConvoy', targetzone='Abu al-Duhur', type='surface'})
})

zones.minakh:addGroups({
	DirectorCapability:new({name='Minakh-supply-Hatay', mission='supply', template='HeloSupplyTemplate', targetzone='Hatay'}),
	DirectorCapability:new({name='Minakh-supply-Aleppo', mission='supply', template='HeloSupplyTemplate', targetzone='Aleppo'}),
	DirectorCapability:new({name='Minakh-supply-Charlie', mission='supply', template='HeloSupplyTemplate', targetzone='Charlie'}),
	DirectorCapability:new({name='Minakh-attack-Taftanaz-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Taftanaz'}),
	DirectorCapability:new({name='Minakh-attack-Aleppo-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Aleppo'})
})

zones.aleppo:addGroups({
	DirectorCapability:new({name='Aleppo-supply-Minakh', mission='supply', template='HeloSupplyTemplate', targetzone='Minakh'}),
	DirectorCapability:new({name='Aleppo-supply-Hatay', mission='supply', template='PlaneSupplyTemplate', targetzone='Hatay'}),
	DirectorCapability:new({name='Aleppo-supply-Bassel Al-Assad', mission='supply', template='PlaneSupplyTemplate', targetzone='Bassel Al-Assad'}),
	DirectorCapability:new({name='Aleppo-supply-Taftanaz', mission='supply', template='HeloSupplyTemplate', targetzone='Taftanaz'}),
	DirectorCapability:new({name='Aleppo-supply-Jirah', mission='supply', template='HeloSupplyTemplate', targetzone='Jirah'}),
	DirectorCapability:new({name='Aleppo-supply-Duhur', mission='supply', template='HeloSupplyTemplate', targetzone='Abu al-Duhur'}),
	DirectorCapability:new({name='Aleppo-supply-Delta', mission='supply', template='HeloSupplyTemplate', targetzone='Delta'}),
	DirectorCapability:new({name='Aleppo-patrol-Taftanaz-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Taftanaz', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Aleppo-patrol-Duhur-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Abu al-Duhur', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Aleppo-attack-Bravo-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Bravo', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Aleppo-attack-Duhur', mission='attack', template='AttackConvoy', targetzone='Abu al-Duhur', type='surface'}),
	DirectorCapability:new({name='Aleppo-attack-Duhur-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Abu al-Duhur'}),
})

zones.taftanaz:addGroups({
	DirectorCapability:new({name='Taftanaz-supply-Hatay', mission='supply', template='HeloSupplyTemplate', targetzone='Hatay', condition = function(self) return not (self.side == 1 and CustomFlags["TaftanazWarehouse"])end}),
	DirectorCapability:new({name='Taftanaz-supply-Aleppo', mission='supply', template='HeloSupplyTemplate', targetzone='Aleppo', condition = function(self) return not (self.side == 1 and CustomFlags["TaftanazWarehouse"])end}),
	DirectorCapability:new({name='Taftanaz-supply-Duhur', mission='supply', template='HeloSupplyTemplate', targetzone='Abu al-Duhur', condition = function(self) return not (self.side == 1 and CustomFlags["TaftanazWarehouse"])end}),
	DirectorCapability:new({name='Taftanaz-supply-Delta', mission='supply', template='HeloSupplyTemplate', targetzone='Delta', condition = function(self) return not (self.side == 1 and CustomFlags["TaftanazWarehouse"])end}),
	DirectorCapability:new({name='Taftanaz-supply-Power Plant', mission='supply', template='HeloSupplyTemplate', targetzone='Power Plant', condition = function(self) return not (self.side == 1 and CustomFlags["TaftanazWarehouse"])end}),


	DirectorCapability:new({name='Taftanaz-attack-Hatay-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Hatay'}),
	DirectorCapability:new({name='Taftanaz-attack-Minakh-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Minakh'}),
	DirectorCapability:new({name='Taftanaz-attack-Duhur-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Abu al-Duhur'}),
	DirectorCapability:new({name='Taftanaz-attack-Power Plant-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Power Plant'})
})

zones.juliett:addGroups({
	DirectorCapability:new({name='Juliett-supply-Refinery', mission='supply', template='HeloSupplyTemplate', targetzone='Refinery'})
})

local jirahAttackAleppoSurfaceArty = Era == 'Vietnam' and 'Jirah-attack-Aleppo-surface VT' or 'Jirah-attack-Aleppo-surface'
local jirahAttackDurayhimArty = Era == 'Vietnam' and 'Jirah-attack-Durayhim VT' or 'Jirah-attack-Durayhim'
zones.jirah:addGroups({
	DirectorCapability:new({name='Jirah-supply-Aleppo', mission='supply', template='HeloSupplyTemplate', targetzone='Aleppo'}),
	DirectorCapability:new({name='Jirah-supply-Tabqa', mission='supply', template='HeloSupplyTemplate', targetzone='Tabqa'}),
	DirectorCapability:new({name='Jirah-supply-Duhur', mission='supply', template='HeloSupplyTemplate', targetzone='Abu al-Duhur'}),
	DirectorCapability:new({name='Jirah-supply-Durayhim', mission='supply', template='HeloSupplyTemplate', targetzone='Durayhim'}),
	DirectorCapability:new({name='Jirah-supply-foxtrot', mission='supply', template='HeloSupplyTemplate', targetzone='Foxtrot'}),
	DirectorCapability:new({name='Jirah-patrol-Hama-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Hama', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Jirah-attack-Hatay-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Hatay', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Jirah-attack-Aleppo-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Aleppo', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Jirah-attack-Duhur-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Abu al-Duhur', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Jirah-attack-Tabqa-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Tabqa'}),
	DirectorCapability:new({name='Jirah-attack-Juliett-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Juliett', Altitude = CasAltitude()}),
	GroupCommander:new({name=jirahAttackAleppoSurfaceArty, mission='attack', targetzone='Aleppo', type='surface', FixedArty = true, SetActiveMission = true}),
	GroupCommander:new({name=jirahAttackDurayhimArty, mission='attack', targetzone='Durayhim', type='surface', FixedArty = true, SetActiveMission = true}),
	DirectorCapability:new({name='Jirah-attack-Tabqa-Surface', mission='attack', targetzone='Tabqa',template='AttackConvoy', type='surface'}),
})

zones.tabqa:addGroups({
	DirectorCapability:new({name='Tabqa-supply-Jirah', mission='supply', template='HeloSupplyTemplate', targetzone='Jirah'}),
	DirectorCapability:new({name='Tabqa-supply-Foxtrot', mission='supply', template='HeloSupplyTemplate', targetzone='Foxtrot'}),
	DirectorCapability:new({name='Tabqa-supply-Golf', mission='supply', template='HeloSupplyTemplate', targetzone='Golf'}),
	DirectorCapability:new({name='Tabqa-supply-Dam', mission='supply', template='HeloSupplyTemplate', targetzone='Dam'}),
	DirectorCapability:new({name='Tabqa-supply-Millbase', mission='supply', template='HeloSupplyTemplate', targetzone='Military Base'}),
	DirectorCapability:new({name='Tabqa-supply-Juliett', mission='supply', template='HeloSupplyTemplate', targetzone='Juliett'}),
	DirectorCapability:new({name='Tabqa-supply-Oscar', mission='supply', template='HeloSupplyTemplate', targetzone='Oscar'}),
	DirectorCapability:new({name='Tabqa-patrol-Tabqa-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Tabqa', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tabqa-patrol-Palmyra-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Palmyra', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tabqa-attack-Palmyra-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Palmyra', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tabqa-attack-Foxtrot-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Foxtrot', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Tabqa-attack-Golf-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Golf'}),
	DirectorCapability:new({name='Tabqa-attack-Dam-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Dam'}),
	DirectorCapability:new({name='Tabqa-attack-Millbase-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Military Base', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Tabqa-attack-Taftanaz-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Taftanaz', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tabqa-attack-Jirah', mission='attack', template='AttackConvoy', targetzone='Jirah', type='surface', Redcondition = function () return not zones.dam.active end}),
})

zones.milbase:addGroups({
	DirectorCapability:new({name='Milbase-supply-Oscar', mission='supply', template='SupplyConvoy', targetzone='Oscar', type='surface'}),
	DirectorCapability:new({name='Milbase-supply-Palmyra', mission='supply', template='HeloSupplyTemplate', targetzone='Palmyra'}),
	DirectorCapability:new({name='Milbase-attack-Juliett', mission='attack', template='AttackConvoy', targetzone='Juliett', type='surface'}),
	DirectorCapability:new({name='Milbase-attack-Juliett-2', mission='attack', template='AttackConvoy', targetzone='Juliett', type='surface'}),
	DirectorCapability:new({name='Milbase-attack-Palmyra', mission='attack', template='AttackConvoy', targetzone='Palmyra', type='surface'}),
	DirectorCapability:new({name='Milbase-attack-Refinery', mission='attack', template='AttackConvoy', targetzone='Refinery', type='surface'}),
})

zones.alduhur:addGroups({
	DirectorCapability:new({name='Alduhur-supply-Aleppo', mission='supply', template='HeloSupplyTemplate', targetzone='Aleppo'}),
	DirectorCapability:new({name='Alduhur-supply-Taftanaz', mission='supply', template='HeloSupplyTemplate', targetzone='Taftanaz'}),
	DirectorCapability:new({name='Alduhur-supply-Jirah', mission='supply', template='HeloSupplyTemplate', targetzone='Jirah'}),
	DirectorCapability:new({name='Alduhur-supply-Hama', mission='supply', template='HeloSupplyTemplate', targetzone='Hama'}),
	DirectorCapability:new({name='Alduhur-supply-Al-Assad', mission='supply', template='HeloSupplyTemplate', targetzone='Bassel Al-Assad'}),
	DirectorCapability:new({name='Alduhur-supply-India', mission='supply', template='HeloSupplyTemplate', targetzone='India'}),
	DirectorCapability:new({name='Alduhur-supply-Factory', mission='supply', template='HeloSupplyTemplate', targetzone='Factory'}),
	DirectorCapability:new({name='Alduhur-supply-November', mission='supply', template='HeloSupplyTemplate', targetzone='November'}),
	DirectorCapability:new({name='Alduhur-supply-Papa', mission='supply', template='SupplyConvoy', targetzone='Papa', type='surface', condition = function(self) return not (self.side == 1 and CustomFlags["SA11WareHouse"]) end}),
	DirectorCapability:new({name='Alduhur-patrol-Al-Assad-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Bassel Al-Assad', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Alduhur-patrol-Duhur-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Abu al-Duhur', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Alduhur-attack-Al-Assad-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Bassel Al-Assad'}),
	DirectorCapability:new({name='Alduhur-attack-Factory-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Factory'}),
})

zones.alassad:addGroups({
	DirectorCapability:new({name='Alassad-supply-Hama', mission='supply', template='HeloSupplyTemplate', targetzone='Hama'}),
	DirectorCapability:new({name='Alassad-supply-Duhur', mission='supply', template='HeloSupplyTemplate', targetzone='Abu al-Duhur'}),
	DirectorCapability:new({name='Alassad-supply-Hatay', mission='supply', template='PlaneSupplyTemplate', targetzone='Hatay'}),
	DirectorCapability:new({name='Alassad-supply-Hotel', mission='supply', template='HeloSupplyTemplate', targetzone='Hotel', condition = function(self) if self.side == 1 then return not CustomFlags["AssadWarehouse"] end end}),
	DirectorCapability:new({name='Alassad-supply-Incirlik', mission='supply', template='PlaneSupplyTemplate', targetzone='Incirlik'}),
	DirectorCapability:new({name='Alassad-supply-Gecitkale', mission='supply', template='PlaneSupplyTemplate', targetzone='Gecitkale',AllowSupplyLaunchFromSuspendedZone = true}),
	DirectorCapability:new({name='Alassad-supply-Romeo', mission='supply', template='HeloSupplyTemplate', targetzone='Romeo'}),
	DirectorCapability:new({name='Alassad-patrol-Carrier-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Red Carrier', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Alassad-patrol-Hotel-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Hotel', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Alassad-patrol-Al-Assad-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Bassel Al-Assad', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Alassad-patrol-India-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='India', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Alassad-attack-Larnaca-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Larnaca', Altitude = CasAltitude(), Redcondition = function() return zones.redcarrier.side ~= 2 end}),
	DirectorCapability:new({name='Alassad-attack-Ercan-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Ercan', Altitude = CasAltitude(), Redcondition = function() return zones.redcarrier.side ~= 2 end}),
	DirectorCapability:new({name='Alassad-attack-Ercan-RunwayStrike', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Ercan', Altitude = RunwayStrikeAltitude(), Redcondition = function() return zones.redcarrier.side ~= 2 end}),
	DirectorCapability:new({name='Alassad-attack-Hatay-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Hatay', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Alassad-attack-Palmyra-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Palmyra', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Alassad-patrol-Palmyra-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Palmyra', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Alassad-attack-Hama-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Hama', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Alassad-patrol-Hama-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Hama', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Alassad-attack-Rene-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Rene Mouawad', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Alassad-patrol-Rene-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Rene Mouawad', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Alassad-attack-al-Duhur-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Abu al-Duhur', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Alassad-attack-Red Carrier-AntiShip', mission='attack', template='AntiShipPlaneTemplate', MissionType='ANTISHIP', targetzone='Red Carrier', Altitude = 15000}),

})

zones.hama:addGroups({
	DirectorCapability:new({name='Hama-supply-Al-Assad', mission='supply', template='HeloSupplyTemplate', targetzone='Bassel Al-Assad'}),
	DirectorCapability:new({name='Hama-supply-Duhur', mission='supply', template='HeloSupplyTemplate', targetzone='Abu al-Duhur'}),
	DirectorCapability:new({name='Hama-supply-Palmyra', mission='supply', template='HeloSupplyTemplate', targetzone='Palmyra'}),
	DirectorCapability:new({name='Hama-supply-India', mission='supply', template='HeloSupplyTemplate', targetzone='India'}),
	DirectorCapability:new({name='Hama-supply-November', mission='supply', template='HeloSupplyTemplate', targetzone='November'}),
	DirectorCapability:new({name='Hama-supply-Romeo', mission='supply', template='HeloSupplyTemplate', targetzone='Romeo'}),
	DirectorCapability:new({name='Hama-patrol-Kilo-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Kilo', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Hama-patrol-India-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='India', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Hama-patrol-Hama-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Hama', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Hama-attack-Factory-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Factory'}),
	DirectorCapability:new({name='Hama-attack-Romeo-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Romeo'}),
	DirectorCapability:new({name='Hama-attack-Duhur-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Abu al-Duhur', Altitude = CasAltitude()})
})

zones.november:addGroups({
	GroupCommander:new({name='November-attack-Duhur', mission='attack', targetzone='Abu al-Duhur', type='surface', FixedArty = true, SetActiveMission = true}),
	GroupCommander:new({name='November-attack-Hama', mission='attack', targetzone='Hama', type='surface', FixedArty = true, SetActiveMission = true}),
	GroupCommander:new({name='November-attack-India', mission='attack', targetzone='India', type='surface', FixedArty = true, SetActiveMission = true}),
})

zones.palmyra:addGroups({
	DirectorCapability:new({name='Palmyra-supply-Hama', mission='supply', template='HeloSupplyTemplate', targetzone='Hama'}),
	DirectorCapability:new({name='Palmyra-supply-SA5', mission='supply', template='HeloSupplyTemplate', targetzone='SA-5', condition = function(self) if self.side == 1 then return not CustomFlags["SA5Warehouse"] end end}),
	DirectorCapability:new({name='Palmyra-supply-Millbase', mission='supply', template='HeloSupplyTemplate', targetzone='Military Base'}),
	DirectorCapability:new({name='Palmyra-supply-Refinery', mission='supply', template='HeloSupplyTemplate', targetzone='Refinery'}),
	DirectorCapability:new({name='Palmyra-supply-Tiyas', mission='supply', template='HeloSupplyTemplate', targetzone='Tiyas'}),
	DirectorCapability:new({name='Palmyra-patrol-SA5-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='SA-5', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Palmyra-patrol-Refinery-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Refinery', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Palmyra-patrol-Palmyra-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Palmyra', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Palmyra-attack-Hama-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Hama', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Palmyra-attack-Tabqa-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Tabqa', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Palmyra-attack-Refinery-surface', mission='attack', template='AttackConvoy', targetzone='Refinery', type='surface'}),
	DirectorCapability:new({name='Palmyra-attack-Hama-surface', mission='attack', template='AttackConvoy', targetzone='Hama', type='surface'}),
	DirectorCapability:new({name='Palmyra-attack-Tiyas-Cap', mission='attack', template='CapPlaneTemplate',MissionType='CAP', targetzone='Tiyas', Altitude = CapAltitude(), Bluecondition = function() return end}),
	DirectorCapability:new({name='Palmyra-attack-Tiyas-Cas', mission='attack', template='CasHeloTemplate',MissionType='CAS', targetzone='Tiyas', Bluecondition = function() return end}),

})

zones.tiyas:addGroups({
	DirectorCapability:new({name='Tiyas-supply-Palmyra', mission='supply', template='HeloSupplyTemplate', targetzone='Palmyra'}),
	DirectorCapability:new({name='Tiyas-attack-Palmyra-cas', mission='attack', template='CasHeloTemplate',MissionType='CAS', targetzone='Palmyra'}),
	DirectorCapability:new({name='Tiyas-supply-Shayrat', mission='supply', template='HeloSupplyTemplate', targetzone='Shayrat'}),
	DirectorCapability:new({name='Tiyas-attack-Palmyra', mission='attack', template='AttackConvoy', targetzone='Palmyra', type='surface'}),
	DirectorCapability:new({name='Tiyas-attack-An Nasiriyah-Cap', mission='attack', template='CapPlaneTemplate',MissionType='CAP', targetzone='An Nasiriyah', Altitude = CapAltitude(), Bluecondition = function() return end}),
	DirectorCapability:new({name='Tiyas-patrol-Refinery-Cap', mission='patrol', template='CapPlaneTemplate',MissionType='CAP', targetzone='Refinery', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Tiyas-attack-Shayrat-Arty', mission='attack', template='ArtilleryConvoyLong', MissionType='ARTY', targetzone='Shayrat', type='surface',SetActiveMission = true,artilleryRangeNm = 7}),

})

zones.refinery:addGroups({
	DirectorCapability:new({name='Refinery-supply-Palmyra', mission='supply', template='SupplyConvoy', targetzone='Palmyra', type='surface'}),
	DirectorCapability:new({name='Refinery-supply-Juliett', mission='supply', template='SupplyConvoy', targetzone='Juliett', type='surface'}),
	DirectorCapability:new({name='Refinery-attack-Palmyra', mission='attack', template='AttackConvoy', targetzone='Palmyra', type='surface'}),
	DirectorCapability:new({name='Refinery-attack-Palmyra-Arty', mission='attack', template='ArtilleryConvoyLong', MissionType='ARTY', targetzone='Palmyra', type='surface',SetActiveMission = true,artilleryRangeNm = 7}),

})

zones.factory:addGroups({
	DirectorCapability:new({name='Factory-supply-Hama', mission='supply', template='SupplyConvoy', targetzone='Hama', type='surface'})
})

zones.romeo:addGroups({
	DirectorCapability:new({name='Romeo-supply-Factory', mission='supply', template='SupplyConvoy', targetzone='Factory', type='surface'}),
	DirectorCapability:new({name='Romeo-supply-Hama', mission='supply', template='SupplyConvoy', targetzone='Hama', type='surface'}),
	DirectorCapability:new({name='Romeo-attack-Factory-Attack', mission='attack', template='AttackConvoy', targetzone='Factory', type='surface'}),
	DirectorCapability:new({name='Romeo-attack-Hama-Attack', mission='attack', template='AttackConvoy', targetzone='Hama', type='surface'})
})


zones.alpha:addGroups({
	DirectorCapability:new({name='Alpha-supply-Hatay', mission='supply', template='HeloSupplyTemplate', targetzone='Hatay'})
})

zones.dam:addGroups({
	DirectorCapability:new({name='Dam-attack-Jirah', mission='attack', template='AttackConvoy', targetzone='Jirah', type='surface'}),
	DirectorCapability:new({name='Dam-attack-Foxtrot', mission='attack', template='AttackConvoy', targetzone='Foxtrot', type='surface'})
})

zones.beirut:addGroups({
	DirectorCapability:new({name='Beirut-supply-Rene-Mouawad', mission='supply', template='HeloSupplyTemplate', targetzone='Rene Mouawad'}),
	DirectorCapability:new({name='Beirut-patrol-beirut-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Beirut', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Beirut-attack-beirut-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Beirut', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Beirut-patrol-Rene Mouawad-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Rene Mouawad', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Beirut-attack-Rosh Pina-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Rosh Pina', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Beirut-attack-Rene Mouawad-CAS', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Rene Mouawad', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Beirut-attack-Rayak-CAS', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Rayak'}),
	DirectorCapability:new({name='Beirut-supply-Rayak', mission='supply', template='HeloSupplyTemplate', targetzone='Rayak'}),
	DirectorCapability:new({name='Beirut-supply-Tiyas', mission='supply', template='PlaneSupplyTemplate', targetzone='Tiyas'}),
	DirectorCapability:new({name='Beirut-supply-Shayrat', mission='supply', template='PlaneSupplyTemplate', targetzone='Shayrat'}),
	DirectorCapability:new({name='Beirut-attack-Rayak-Convoy', mission='attack', template='AttackConvoy', targetzone='Rayak', type='surface'}),
	DirectorCapability:new({name='Beirut-attack-Rayak-Arty', mission='attack',template='ArtilleryConvoyShort',MissionType='ARTY',Reward=250, targetzone='Rayak', type='surface', SetActiveMission = true}),

})

zones.renemouawad:addGroups({
	DirectorCapability:new({name='Renemouawad-supply-Shayrat', mission='supply', template='HeloSupplyTemplate', targetzone='Shayrat'}),
	DirectorCapability:new({name='Renemouawad-patrol-Kilo-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Kilo', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Renemouawad-patrol-Renemouawad-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Rene Mouawad', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Renemouawad-patrol-Shayrat-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Shayrat', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Renemouawad-attack-An Nasiriyah-Cap', mission='attack', template='CapPlaneTemplate',MissionType='CAP', targetzone='An Nasiriyah', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Renemouawad-attack-Shayrat-Cap', mission='attack', template='CapPlaneTemplate',MissionType='CAP', targetzone='Shayrat', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Renemouawad-attack-Shayrat-CAS', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Shayrat', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Renemouawad-attack-Shayrat-RunwayStrike', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Shayrat', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='Renemouawad-supply-Beirut', mission='supply', template='HeloSupplyTemplate', targetzone='Beirut'}),

})


zones.shayrat:addGroups({
	DirectorCapability:new({name='Shayrat-supply-Rene Mouawad', mission='supply', template='HeloSupplyTemplate', targetzone='Rene Mouawad'}),
	DirectorCapability:new({name='Shayrat-supply-An-Nasiriyah', mission='supply', template='HeloSupplyTemplate', targetzone='An Nasiriyah'}),
	DirectorCapability:new({name='Shayrat-supply-Tiyas', mission='supply', template='HeloSupplyTemplate', targetzone='Tiyas'}),
	DirectorCapability:new({name='Shayrat-attack-Palmyra-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Palmyra', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Shayrat-attack-Hama-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Hama', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Shayrat-attack-Hama-Cas', mission='attack', template='CasPlaneTemplate',MissionType='CAS', targetzone='Hama', Altitude = CasAltitude()}),

	DirectorCapability:new({name='Shayrat-patrol-Shayrat-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Shayrat', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Shayrat-patrol-Palmyra-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Palmyra', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Shayrat-attack-Palmyra-Cap-2', mission='attack', template='CapPlaneTemplate',MissionType='CAP', targetzone='Palmyra', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Shayrat-attack-Palmyra-CAS', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Palmyra', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Shayrat-attack-Palmyra-RunwayStrike', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Palmyra', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='Shayrat-attack-Tiyas-Arty', mission='attack', template='ArtilleryConvoyLong', MissionType='ARTY', targetzone='Tiyas', type='surface',SetActiveMission = true,artilleryRangeNm = 7}),

})

zones.marka:addGroups({
	DirectorCapability:new({name='Marka-Supply-King-hussein-air-college', mission='supply', template='HeloSupplyTemplate', targetzone='King Hussein Air College'}),
	DirectorCapability:new({name='Marka-Supply-Muwaffaq-Salti', mission='supply', template='HeloSupplyTemplate', targetzone='Muwaffaq Salti'}),
	DirectorCapability:new({name='Marka-Supply-Prince-Hassan', mission='supply', template='HeloSupplyTemplate', targetzone='Prince Hassan'}),
	DirectorCapability:new({name='Marka-Supply-Ben-Gurion', mission='supply', template='HeloSupplyTemplate', targetzone='Ben Gurion'}),
	DirectorCapability:new({name='Marka-attack-King-hussein', mission='attack', template='AttackConvoy', targetzone='King Hussein Air College', type='surface'}),
	DirectorCapability:new({name='Marka-patrol-king-hussein-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Thalah', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Marka-attack-king-hussein-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='King Hussein Air College', Altitude = CapAltitude()})
})
zones.kinghussein:addGroups({
	DirectorCapability:new({name='King-hussein-air-college-supply-Marka', mission='supply', template='HeloSupplyTemplate', targetzone='Marka'}),
	DirectorCapability:new({name='King-hussein-air-college-supply-Prince-Hassan', mission='supply', template='HeloSupplyTemplate', targetzone='Prince Hassan'}),
	DirectorCapability:new({name='King-hussein-air-college-supply-Muwaffaq-Salti', mission='supply', template='HeloSupplyTemplate', targetzone='Muwaffaq Salti'}),
	DirectorCapability:new({name='King-hussein-air-college-supply-Thalah', mission='supply', template='HeloSupplyTemplate', targetzone='Thalah'}),
	DirectorCapability:new({name='King-hussein-air-college-supply-Ben-Gurion', mission='supply', template='HeloSupplyTemplate', targetzone='Ben Gurion'}),
	DirectorCapability:new({name='King-hussein-air-college-attack-Damascus-Cas', mission='attack', template='CasPlaneTemplate',MissionType='CAS', targetzone='Damascus', Altitude = CasAltitude()}),
	DirectorCapability:new({name='King-hussein-air-college-attack-Prince Hassan-Cap', mission='attack', template='CapPlaneTemplate',MissionType='CAP', targetzone='Prince Hassan', Altitude = CapAltitude()}),
	DirectorCapability:new({name='King-hussein-air-college-attack-Ben-Gurion-Cap', mission='attack', template='CapPlaneTemplate',MissionType='CAP', targetzone='Ben Gurion', Altitude = CapAltitude()}),
	DirectorCapability:new({name='King-hussein-air-college-patrol-Prince Hassan-Cap', mission='patrol', template='CapPlaneTemplate',MissionType='CAP', targetzone='Prince Hassan', Altitude = CapAltitude()}),
	DirectorCapability:new({name='King-hussein-air-college-patrol-Thalah-Cap', mission='patrol', template='CapPlaneTemplate',MissionType='CAP', targetzone='Thalah', Altitude = CapAltitude()}),
	DirectorCapability:new({name='King-hussein-air-college-attack-An Nasiriyah-Cas', mission='attack', template='CasPlaneTemplate',MissionType='CAS', targetzone='An Nasiriyah', Altitude = CasAltitude()}),
	DirectorCapability:new({name='King-hussein-air-college-attack-Ramat David-Cas', mission='attack', template='CasPlaneTemplate',MissionType='CAS', targetzone='Ramat David', Altitude = CasAltitude()}),
	DirectorCapability:new({name='King-hussein-air-college-attack-Damascus-RunwayStrike', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Damascus', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='King-hussein-air-college-attack-Ramat David-RunwayStrike', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Ramat David', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='King-hussein-air-college-attack-Thalah-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='Thalah', type='surface',artilleryRangeNm= 7,SetActiveMission = true}),

})
zones.princehassan:addGroups({
	DirectorCapability:new({name='Hassan-supply-Muwaffaq', mission='supply', template='HeloSupplyTemplate', targetzone='Muwaffaq Salti'}),
	DirectorCapability:new({name='Hassan-supply-Marka', mission='supply', template='HeloSupplyTemplate', targetzone='Marka'}),
	DirectorCapability:new({name='Hassan-supply-King-hussein-air-college', mission='supply', template='HeloSupplyTemplate', targetzone='King Hussein Air College'})
})

zones.rayak:addGroups({
	DirectorCapability:new({name='Rayak-supply-Nasiriyah', mission='supply', template='HeloSupplyTemplate', targetzone='An Nasiriyah'}),
	DirectorCapability:new({name='Rayak-supply-Beirut', mission='supply', template='HeloSupplyTemplate', targetzone='Beirut'}),
	DirectorCapability:new({name='Rayak-attack-Beirut', mission='attack', template='AttackConvoy', targetzone='Beirut', type='surface'}),
	DirectorCapability:new({name='Rayak-attack-Beirut-Arty', mission='attack',template='ArtilleryConvoyShort',MissionType='ARTY',Reward=250, targetzone='Beirut', type='surface', SetActiveMission = true}),

})

zones.annasiriyah:addGroups({
	DirectorCapability:new({name='Nasiriyah-supply-Damascus', mission='supply', template='HeloSupplyTemplate', targetzone='Damascus', ForceFromGround = true}),
	DirectorCapability:new({name='Nasiriyah-supply-Shayrat', mission='supply', template='HeloSupplyTemplate', targetzone='Shayrat',ForceFromGround = true}),
	DirectorCapability:new({name='Nasiriyah-supply-Rayak', mission='supply', template='HeloSupplyTemplate', targetzone='Rayak',ForceFromGround = true}),
	DirectorCapability:new({name='Nasiriyah-attack-Tiyas-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Tiyas', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Nasiriyah-attack-Rayak-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Rayak',ForceFromGround = true}),
	DirectorCapability:new({name='Nasiriyah-attack-Palmyra-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Palmyra', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Nasiriyah-attack-Beirut', mission='attack', template='AttackConvoy', targetzone='Beirut', type ='surface'}),
})

zones.damascus:addGroups({
	DirectorCapability:new({name='Damascus-supply-Roshpina', mission='supply', template='HeloSupplyTemplate', targetzone='Rosh Pina'}),
	DirectorCapability:new({name='Damascus-supply-An Nasiriyah', mission='supply', template='HeloSupplyTemplate', targetzone='An Nasiriyah'}),
	DirectorCapability:new({name='Damascus-patrol-Nasiriyah-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='An Nasiriyah', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Damascus-patrol-Damascus-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Damascus', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Damascus-patrol-Beirut-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Beirut', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Damascus-attack-King Hussein-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='King Hussein Air College', Altitude = CasAltitude()}),

	DirectorCapability:new({name='Damascus-attack-Nasiriyah-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='An Nasiriyah', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Damascus-attack-Beirut-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Beirut', Altitude = CapAltitude()}),

	DirectorCapability:new({name='Damascus-attack-Beirut-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Beirut', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Damascus-attack-Rayak-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Rayak', Altitude = CasAltitude()}),

})

zones.thalah:addGroups({
	DirectorCapability:new({name='Thalah-supply-king-Hussein', mission='supply', template='HeloSupplyTemplate', targetzone='King Hussein Air College'}),
	DirectorCapability:new({name='Thalah-supply-Ramat-David', mission='supply', template='HeloSupplyTemplate', targetzone='Ramat David'}),
	DirectorCapability:new({name='Thalah-supply-Ben-Gurion', mission='supply', template='HeloSupplyTemplate', targetzone='Ben Gurion'}),
	DirectorCapability:new({name='Thalah-attack-Damascus-CasHelo', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Damascus'}),
	DirectorCapability:new({name='Thalah-attack-king-Hussein-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='King Hussein Air College', type='surface',artilleryRangeNm= 7,SetActiveMission = true}),

})

zones.roshpina:addGroups({
	DirectorCapability:new({name='Roshpina-supply-Ramat-David', mission='supply', template='HeloSupplyTemplate', targetzone='Ramat David'}),
	DirectorCapability:new({name='Roshpina-supply-Damascus', mission='supply', template='HeloSupplyTemplate', targetzone='Damascus'}),

})

zones.ramatdavid:addGroups({
	DirectorCapability:new({name='Ramatdavid-supply-Rosh-Pina', mission='supply', template='HeloSupplyTemplate', targetzone='Rosh Pina'}),
	DirectorCapability:new({name='Ramatdavid-supply-Thalah', mission='supply', template='HeloSupplyTemplate', targetzone='Thalah'}),
	DirectorCapability:new({name='Ramatdavid-supply-Ben-Gurion', mission='supply', template='HeloSupplyTemplate', targetzone='Ben Gurion'}),
	DirectorCapability:new({name='Ramatdavid-attack-Rosh Pina', mission='attack', template='AttackConvoy', targetzone='Rosh Pina', type='surface'}),
	DirectorCapability:new({name='Ramatdavid-supply-Ramat David Defence', mission='supply', template='SupplyConvoy', targetzone='Ramat David Defence', type='surface', Redcondition = function() return not CustomFlags["DavidWarehouse"] end}),
	DirectorCapability:new({name='Ramatdavid-attack-Damascus-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Damascus', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Ramatdavid-attack-King Hussein-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='King Hussein Air College', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Ramatdavid-attack-Marka-Cap', mission='attack', template='CapPlaneTemplate', MissionType='CAP', targetzone='Marka', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Ramatdavid-patrol-Damascus-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Damascus', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Ramatdavid-attack-Damascus-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='Damascus', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Ramatdavid-attack-Damascus-Rnwy', mission='attack', template='RunwayStrikePlaneTemplate', MissionType='RUNWAYSTRIKE', targetzone='Damascus', Altitude = RunwayStrikeAltitude()}),
	DirectorCapability:new({name='Ramatdavid-patrol-Rosh-Pina-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Rosh Pina', Altitude = CapAltitude()}),
})

zones.muwaffaq:addGroups({
	DirectorCapability:new({name='Muwaffaq-supply-Prince-Hassan', mission='supply', template='HeloSupplyTemplate', targetzone='Prince Hassan'}),
	DirectorCapability:new({name='Muwaffaq-supply-Marka', mission='supply', template='HeloSupplyTemplate', targetzone='Marka'}),
	DirectorCapability:new({name='Muwaffaq-patrol-king-Hussein-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='King Hussein Air College', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Muwaffaq-attack-king-Hussein-Cas', mission='attack', template='CasPlaneTemplate', MissionType='CAS', targetzone='King Hussein Air College', Altitude = CasAltitude()}),
	DirectorCapability:new({name='Muwaffaq-attack-Prince Hassan-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='King Hussein Air College'}),
	DirectorCapability:new({name='Muwaffaq-patrol-king-Marka-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Marka', Altitude = CapAltitude()}),
	
})

zones.bengurion:addGroups({
	DirectorCapability:new({name='Ben-Gurion-supply-Ramat-David', mission='supply', template='HeloSupplyTemplate', targetzone='Ramat David'}),
	DirectorCapability:new({name='Ben-Gurion-supply-Marka', mission='supply', template='HeloSupplyTemplate', targetzone='Marka'}),
	DirectorCapability:new({name='Ben-Gurion-supply-Thalah', mission='supply', template='HeloSupplyTemplate', targetzone='Thalah'}),
	DirectorCapability:new({name='Ben-Gurion-supply-King-Hussein-Air-College', mission='supply', template='HeloSupplyTemplate', targetzone='King Hussein Air College'}),
	DirectorCapability:new({name='Ben-Gurion-patrol-Ben-Gurion-Cap', mission='patrol', template='CapPlaneTemplate', MissionType='CAP', targetzone='Ben Gurion', Altitude = CapAltitude()}),
	DirectorCapability:new({name='Ben-Gurion-supply-Damascus', mission='supply', template='PlaneSupplyTemplate', targetzone='Damascus'}),
	DirectorCapability:new({name='Ben-Gurion-supply-Muwaffaq', mission='supply', template='PlaneSupplyTemplate', targetzone='Muwaffaq Salti'}),
	DirectorCapability:new({name='Ben-Gurion-supply-Marka-Plane', mission='supply', template='PlaneSupplyTemplate', targetzone='Marka'}),
})

	local CarrierNavRefreshZones = {
		["Beirut"] = true,
		["Rosh Pina"] = true,
		["Palmyra"] = true,
		["Rene Mouawad"] = true,
		["Ramat David"] = true,
		["Red Carrier"] = true,
		["Silkworm Site"] = true,
	}
if GlobalSettings.pvpEnabled == true then
	CarrierNavRefreshZones["Incirlik"] = true
	CarrierNavRefreshZones["Bassel Al-Assad"] = true
end

local function deployStartFromIncirlikCarrier()
	RespawnGroup("CVN-72")
	RespawnGroup("CVN-74")
	RespawnGroup("Tarawa")
	bc:deployCarrierNavigationArea("CVN72_AREA_RED_CARRIER")
end

function SpawnFriendlyAssets(changedZone)
	if GlobalSettings.pvpEnabled == true then
		if Era == 'Vietnam' then return end
		if changedZone and not CarrierNavRefreshZones[changedZone] then return end
		local incirlikBlue = zones.incirlik.side == coalition.side.BLUE
		local basselBlue = zones.alassad.side == coalition.side.BLUE
		local incirlikSouthBlue = incirlikBlue and not StartNormal
		local redCarrierBlue = basselBlue or (StartNormal and incirlikBlue)
		local reneBlue = zones.renemouawad.side == coalition.side.BLUE
		local beirutBlue = not RemoveSouthSyria and zones.beirut.side == coalition.side.BLUE
		local ramatBlue = not RemoveSouthSyria and zones.ramatdavid.side == coalition.side.BLUE
		local reverse = not StartNormal
		local route = StartNormal and {
			"CVN72_AREA_INCIRLIK_SOUTH", "CVN72_AREA_RED_CARRIER", "CVN72_AREA_RENE",
			"CVN72_AREA_BEIRUT", "CVN72_AREA_RAMAT",
		} or {
			"CVN72_AREA_RAMAT", "CVN72_AREA_BEIRUT", "CVN72_AREA_RENE",
			"CVN72_AREA_RED_CARRIER", "CVN72_AREA_INCIRLIK_SOUTH",
		}
		local availability = {
			CVN72_AREA_INCIRLIK_SOUTH = { available = incirlikSouthBlue, autoMove = incirlikSouthBlue, reverse = reverse },
			CVN72_AREA_RED_CARRIER = { available = redCarrierBlue, autoMove = redCarrierBlue, reverse = true },
			CVN72_AREA_RENE = { available = reneBlue, autoMove = reneBlue, reverse = reverse },
			CVN72_AREA_BEIRUT = { available = beirutBlue, autoMove = beirutBlue, reverse = reverse },
			CVN72_AREA_RAMAT = { available = ramatBlue, autoMove = ramatBlue, reverse = reverse },
			CVN72_AREA_CYPRUS_SOUTH = false,
			CVN72_AREA_TRANSITION = false,
		}
		bc:setCarrierNavigationAutoRoute(route)
		bc:setCarrierNavigationAreaAvailability(availability, false)
		if not bc.carrierNavigation or not next(bc.carrierNavigation) then
			for _, area in ipairs(route) do
				if availability[area].available then
					bc:deployCarrierNavigationArea(area)
					break
				end
			end
		end
		return
	end

	if zones.alpha.side == 2 and not zones.alpha.suspended then
		activateGroupIfNotActive('FOB ALPHA')
		activateGroupIfNotActive('Naval-2')		
	end
	if zones.silkworm.active and zones.redcarrier.side == 0 and not MessageSent then
		MessageSent = true
		trigger.action.outText(L10N:Get("SYRIA_SETUP_SILKWORM_BLOCKING"), 15)
		trigger.action.outSoundForCoalition(2, "admin.wav")
	end
	
	if zones.hidden2.side == 1 and zones.hidden2.active then
		if zones.incirlik.side == 2 and zones.alduhur.side == 2 then
			zones.hidden2:DestroyHiddenZone()
		end
	elseif zones.hidden2.side == 0 and (
	(zones.incirlik.side == 2 and zones.alduhur.side ~= 2) or
	(zones.incirlik.side ~= 2 and zones.alduhur.side == 2) ) then
		zones.hidden2:MakeZoneRedAndUpgrade()
	end
	if zones.hidden3.side == 1 and zones.hidden3.active then
		if zones.alduhur.side == 2 and zones.palmyra.side == 2 then
			zones.hidden3:DestroyHiddenZone()
		end
	elseif zones.hidden3.side == 0 and (
	(zones.alduhur.side == 2 and zones.palmyra.side ~= 2) or
	(zones.alduhur.side ~= 2 and zones.palmyra.side == 2) ) then
		zones.hidden3:MakeZoneRedAndUpgrade()
	end

	if not RemoveSouthSyria then
		if zones.hidden4.side == 1 and zones.hidden4.active then
			if zones.annasiriyah.side == 2 and zones.bengurion.side == 2 then
				zones.hidden4:DestroyHiddenZone()
			end
		elseif zones.hidden4.side == 0 and (
		(zones.annasiriyah.side == 2 and zones.bengurion.side ~= 2) or
		(zones.annasiriyah.side ~= 2 and zones.bengurion.side == 2) ) then
			zones.hidden4:MakeZoneRedAndUpgrade()
		end
	end

	if zones.redcarrier.side == 2 then zones.redcarrier:disableZone(true) end

	if Era == 'Vietnam' then return end

	if changedZone and not CarrierNavRefreshZones[changedZone] then return end

	local redCarrierBlue = not bc:getZoneByName("Red Carrier").active and not bc:getZoneByName("Silkworm Site").active

	if RemoveSouthSyria then
		if CustomFlags['StartNormalFalse'] == true then
			local reneBlue = bc:getZoneByName("Rene Mouawad").side == coalition.side.BLUE
			local beirutAvailable = not redCarrierBlue
			local reneAvailable = reneBlue and redCarrierBlue
			bc:setCarrierNavigationAutoRoute({
				"CVN72_AREA_BEIRUT",
				"CVN72_AREA_RENE",
				"CVN72_AREA_RED_CARRIER",
			})

			bc:setCarrierNavigationAreaAvailability({
				CVN72_AREA_BEIRUT = {
					available = beirutAvailable,
					reverse = true,
					autoMove = beirutAvailable,
				},
				CVN72_AREA_RENE = {
					available = reneAvailable,
					reverse = true,
					autoMove = reneAvailable,
				},
				CVN72_AREA_RED_CARRIER = {
					available = redCarrierBlue,
					autoMove = redCarrierBlue,
				},
				CVN72_AREA_RAMAT = false,
				CVN72_AREA_INCIRLIK_SOUTH = false,
				CVN72_AREA_CYPRUS_SOUTH = false,
				CVN72_AREA_TRANSITION = false,
			}, false)

			if not bc.carrierNavigation or not next(bc.carrierNavigation) then
				if reneAvailable then
					bc:deployCarrierNavigationArea("CVN72_AREA_RENE")
				elseif beirutAvailable then
					bc:deployCarrierNavigationArea("CVN72_AREA_BEIRUT")
				elseif redCarrierBlue then
					bc:deployCarrierNavigationArea("CVN72_AREA_RED_CARRIER")
				end
			end
		elseif StartFromIncirlik then
			local reneAvailable = bc:getZoneByName("Palmyra").side == coalition.side.BLUE and redCarrierBlue
			bc:setCarrierNavigationAutoRoute({
				"CVN72_AREA_RED_CARRIER",
				"CVN72_AREA_RENE",
			})

			bc:setCarrierNavigationAreaAvailability({
				CVN72_AREA_RED_CARRIER = {
					available = redCarrierBlue,
					autoMove = redCarrierBlue,
				},
				CVN72_AREA_RENE = {
					available = reneAvailable,
					autoMove = reneAvailable,
				},
				CVN72_AREA_BEIRUT = false,
				CVN72_AREA_RAMAT = false,
				CVN72_AREA_INCIRLIK_SOUTH = false,
				CVN72_AREA_CYPRUS_SOUTH = false,
				CVN72_AREA_TRANSITION = false,
			}, false)

			if (not bc.carrierNavigation or not next(bc.carrierNavigation)) and redCarrierBlue then
				deployStartFromIncirlikCarrier()
			end
		else
			local palmyraBlue = bc:getZoneByName("Palmyra").side == coalition.side.BLUE
			bc:setCarrierNavigationAutoRoute({
				"CVN72_AREA_CYPRUS_SOUTH",
				"CVN72_AREA_RED_CARRIER",
				"CVN72_AREA_RENE",
			})

			bc:setCarrierNavigationAreaAvailability({
				CVN72_AREA_CYPRUS_SOUTH = true,
				CVN72_AREA_RENE = {
					available = palmyraBlue,
					autoMove = palmyraBlue,
				},
				CVN72_AREA_RED_CARRIER = {
					available = redCarrierBlue,
					via = "CVN72_AREA_TRANSITION",
					viaFrom = "CVN72_AREA_CYPRUS_SOUTH",
					entry = 2,
					autoMove = redCarrierBlue,
				},
				CVN72_AREA_INCIRLIK_SOUTH = {
					available = redCarrierBlue,
				},
				CVN72_AREA_TRANSITION = {
					available = redCarrierBlue,
					transit = true,
				},
				CVN72_AREA_BEIRUT = false,
				CVN72_AREA_RAMAT = false,
			}, false)
		end
		return
	end

	if StartFromIncirlik then
		local reneAvailable = bc:getZoneByName("Palmyra").side == coalition.side.BLUE and redCarrierBlue
		local beirutAvailable = bc:getZoneByName("Beirut").side == coalition.side.BLUE and redCarrierBlue
		local ramatAvailable = bc:getZoneByName("Ramat David").side == coalition.side.BLUE and redCarrierBlue
		bc:setCarrierNavigationAutoRoute({
			"CVN72_AREA_RED_CARRIER",
			"CVN72_AREA_RENE",
			"CVN72_AREA_BEIRUT",
			"CVN72_AREA_RAMAT",
		})

		bc:setCarrierNavigationAreaAvailability({
			CVN72_AREA_RED_CARRIER = {
				available = redCarrierBlue,
				autoMove = redCarrierBlue,
			},
			CVN72_AREA_RENE = {
				available = reneAvailable,
				autoMove = reneAvailable,
			},
			CVN72_AREA_BEIRUT = {
				available = beirutAvailable,
				autoMove = beirutAvailable,
			},
			CVN72_AREA_RAMAT = {
				available = ramatAvailable,
				autoMove = ramatAvailable,
			},
			CVN72_AREA_INCIRLIK_SOUTH = false,
			CVN72_AREA_CYPRUS_SOUTH = false,
			CVN72_AREA_TRANSITION = false,
		}, false)

		if (not bc.carrierNavigation or not next(bc.carrierNavigation)) and redCarrierBlue then
			deployStartFromIncirlikCarrier()
		end
	elseif CustomFlags['StartNormalFalse'] == true then
		bc:setCarrierNavigationAutoRoute({
			"CVN72_AREA_RAMAT",
			"CVN72_AREA_BEIRUT",
			"CVN72_AREA_RENE",
			"CVN72_AREA_RED_CARRIER",
		})

		local reneAvailable = bc:getZoneByName("Beirut").side == 2 and redCarrierBlue
		local beirutAvailable = bc:getZoneByName("Rosh Pina").side == 2
		bc:setCarrierNavigationAreaAvailability({
			CVN72_AREA_RAMAT = true,

			CVN72_AREA_RENE = {
				available = reneAvailable,
				reverse = true,
				autoMove = reneAvailable
			},

			CVN72_AREA_BEIRUT = {
				available = beirutAvailable,
				reverse = true,
				autoMove = beirutAvailable,
			},

			CVN72_AREA_RED_CARRIER = {
				available = redCarrierBlue,
				autoMove = redCarrierBlue,
			},
			CVN72_AREA_INCIRLIK_SOUTH = redCarrierBlue,
			CVN72_AREA_CYPRUS_SOUTH = false,
			CVN72_AREA_TRANSITION = false,
		}, false)
	else
		bc:setCarrierNavigationAutoRoute({
			"CVN72_AREA_CYPRUS_SOUTH",
			"CVN72_AREA_RED_CARRIER",
			"CVN72_AREA_RENE",
			"CVN72_AREA_BEIRUT",
			"CVN72_AREA_RAMAT",
		})

		local reneAvailable = bc:getZoneByName("Palmyra").side == 2
		local beirutAvailable = bc:getZoneByName("Beirut").side == 2
		local ramatAvailable = bc:getZoneByName("Ramat David").side == 2
		bc:setCarrierNavigationAreaAvailability({
			CVN72_AREA_CYPRUS_SOUTH = true,
			CVN72_AREA_RENE = {
				available = reneAvailable,
				autoMove = reneAvailable,
			},
			CVN72_AREA_BEIRUT = {
				available = beirutAvailable,
				autoMove = beirutAvailable,
			},
			CVN72_AREA_RAMAT = {
				available = ramatAvailable,
				autoMove = ramatAvailable,
			},
			CVN72_AREA_RED_CARRIER = {
				available = redCarrierBlue,
				via = "CVN72_AREA_TRANSITION",
				viaFrom = "CVN72_AREA_CYPRUS_SOUTH",
				entry = 2,
				autoMove = redCarrierBlue,
			},
			CVN72_AREA_INCIRLIK_SOUTH = {
				available = redCarrierBlue,
			},

			CVN72_AREA_TRANSITION = {
				available = redCarrierBlue,
				transit = true,
			},
		}, false)
	end
end

function checkAndDisableFriendlyZones()
end

--SCHEDULER:New(nil,checkAndDisableFriendlyZones,{},3,0)

zones.powerplant:addCriticalObject('PowerPlant1')
zones.powerplant:addCriticalObject('PowerPlant2')

zones.substationnorth:addCriticalObject('substation3')
zones.substationnorth:addCriticalObject('substation4')

zones.substationwest:addCriticalObject('substationW1')
zones.substationwest:addCriticalObject('substationW2')

zones.dam:addCriticalObject('dam1')
zones.dam:addCriticalObject('dam2')

zones.refinery:addCriticalObject('ref1')
zones.refinery:addCriticalObject('ref2')
zones.refinery:addCriticalObject('ref3')
zones.refinery:addCriticalObject('ref4')

zones.factory:addCriticalObject('factory1')
zones.factory:addCriticalObject('factory2')
zones.factory:addCriticalObject('factory3')
zones.factory:addCriticalObject('factory4')

zones.tv:addCriticalObject('tv1')
zones.tv:addCriticalObject('tv2')

zones.radio:addCriticalObject('radioTower1')

zones.milbase:addCriticalObject('com_center')
zones.milbase:addCriticalObject('ammo_depot')

local oscarStaticObjects = {
	'Static FARP Tent-21',
	'Static FARP Tent-22',
	'Static FARP Tent-23',
	'Static FARP Tent-24',
	'Static FARP Tent-25',
	'Static SSM SS-1C Scud-B-1',
	'Static SSM SS-1C Scud-B-2',
	'Static SSM SS-1C Scud-B-3',
	'Static Truck ZIL-135',
	'Static Truck ZIL-135-2',
}

local function destroyOscarStatics()
	for _, staticName in ipairs(oscarStaticObjects) do
		local static = StaticObject.getByName(staticName)
		if static then static:destroy() end
	end
end

zones.oscar:registerTrigger('lost', function()
	destroyOscarStatics()
end, 'oscarstaticcleanup')


zones.incirlik.airbaseName = 'Incirlik'
zones.incirlik.c130DeliveryOrigin = "dynamic"
zones.minakh.airbaseName = 'Minakh'
zones.alduhur.airbaseName = 'Abu al-Duhur'
zones.alduhur.c130DeliveryOrigin = "fixed"
zones.hatay.airbaseName = 'Hatay'
zones.hatay.c130DeliveryOrigin = "fixed"
zones.alassad.airbaseName = 'Bassel Al-Assad'
zones.hama.airbaseName = 'Hama'
zones.hama.c130DeliveryOrigin = "fixed"
zones.jirah.airbaseName = 'Jirah'
zones.tabqa.airbaseName = 'Tabqa'
zones.tabqa.c130DeliveryOrigin = "fixed"
zones.aleppo.airbaseName = 'Aleppo'
zones.taftanaz.airbaseName = 'Taftanaz'
zones.palmyra.airbaseName = 'Palmyra'
zones.palmyra.c130DeliveryOrigin = "fixed"
zones.foblima.airbaseName = 'FOB LIMA'
zones.fobmike.airbaseName = 'FOB MIKE'
zones.foxtrot.airbaseName = 'FOB FOXTROT'
zones.juliett.airbaseName = 'FOB JULIETT'
zones.milbase.airbaseName = 'FOB Military Base'
zones.india.airbaseName = 'FOB INDIA'
zones.polis.airbaseName = 'FOB POLIS'
zones.karavostasi.airbaseName = 'FOB KARAVOSTASI'
zones.durayhim.airbaseName = 'HS05'
zones.hotel.airbaseName = 'FOB HOTEL'
zones.thalah.airbaseName = "Tha'lah"
zones.bengurion.airbaseName = 'Ben Gurion'
zones.bengurion.c130DeliveryOrigin = "dynamic"
zones.ramatdavid.airbaseName = 'Ramat David'
zones.ramatdavid.c130DeliveryOrigin = "fixed"
zones.marka.airbaseName = 'Marka'
zones.kinghussein.airbaseName = 'King Hussein Air College'
zones.princehassan.airbaseName = 'Prince Hassan'
zones.muwaffaq.airbaseName = 'Muwaffaq Salti'
zones.muwaffaq.c130DeliveryOrigin = "dynamic"
zones.roshpina.airbaseName = 'Rosh Pina'

zones.damascus.airbaseName = 'Damascus'
zones.damascus.c130DeliveryOrigin = "dynamic"
zones.annasiriyah.airbaseName = 'An Nasiriyah'
zones.rayak.airbaseName = 'Rayak'
zones.beirut.airbaseName = "Beirut-Rafic Hariri"
zones.beirut.c130DeliveryOrigin = "dynamic"
zones.renemouawad.airbaseName = 'Rene Mouawad'
zones.renemouawad.c130DeliveryOrigin = "fixed"
zones.shayrat.airbaseName = 'Shayrat'
zones.tiyas.airbaseName = "Tiyas"


zones.paphos.airbaseName = 'Paphos'
zones.paphos.c130DeliveryOrigin = "dynamic"
zones.pinarbashi.airbaseName = 'Pinarbashi'
zones.ercan.airbaseName = 'Ercan'
zones.ercan.c130DeliveryOrigin = "dynamic"
zones.gecitkale.airbaseName = 'Gecitkale'
zones.gecitkale.c130DeliveryOrigin = "dynamic"
zones.larnaca.airbaseName = "Larnaca"
zones.larnaca.c130DeliveryOrigin = "dynamic"
zones.akrotiri.airbaseName = 'Akrotiri'
zones.akrotiri.c130DeliveryOrigin = "dynamic"
-- Preserve the aircraft list previously selected by the disabled Carrier Group zone.
bc.aircraftListSideByAirbase = { ["CVN-72"] = 0 }
--zones.redcarrier.airbaseName = 'CVN-73'

local AirBaseToDisable = {
	"HMed00",
	"HMed26",
	"HMed09",
	"HMed28",
	"HS04",
	"Palmachim",
	"HI01",
	"HI02",
	"HI08",
	"HI09",
	"HI11",
	"HI12",
	"HI13",
	"HI15",
	"HI26",
	"HI22",
	"HS15",
	"HS02",
	"HS03",
	"HS05",
	"HS06",
	"HS07",
	"HS17",
	"HS18",
	"HS20",
	"Marj as Sultan South",
	"Marj as Sultan North",
	"Qabr as Sitt",
	"Tel Nof",
	"H_med_orig_01",
	"H_med_orig_09",
	"HT02",
	"HStad01",
	"HStad03",
	"Adana Sakirpasa",
	"Chukurova",
}
for i, v in ipairs(AirBaseToDisable) do
	local ab = Airbase.getByName(v)
	if ab then
		if ab:autoCaptureIsOn() then ab:autoCapture(false) end
		ab:setCoalition(0)
	end
end


-- National industrial cores.
if GlobalSettings.pvpEnabled == true then
	for _, zoneObj in ipairs({ zones.powerplant, zones.factory, zones.dam, zones.refinery }) do
		local cores = zoneObj.criticalObjects
		zoneObj.industryCores = {}
		for _, name in ipairs(cores) do
			zoneObj.industryCores[name] = true
			zoneObj.upgrades.blue[#zoneObj.upgrades.blue + 1] = name
			zoneObj.upgrades.red[#zoneObj.upgrades.red + 1] = name
			zoneObj._configuredStaticUpgrades[#zoneObj._configuredStaticUpgrades + 1] = name
		end
		zoneObj.criticalObjects = {}
		zoneObj:_cacheUpgradeStatics()
		for _, name in ipairs(cores) do
			assert(zoneObj:_getTrackedStaticBaseName(name) == name, "Missing Syria industrial core: " .. name)
		end
	end
end
-- End national industrial cores.

for i,v in pairs(zones) do
	bc:addZone(v)
end

missions = {
}

bc:addConnection("Incirlik","Hatay")
bc:addConnection("Incirlik","Incirlik Defence")
bc:addConnection("Incirlik","FOB Alpha")
bc:addConnection("FOB Alpha","Hatay")
bc:addConnection("Hatay","Taftanaz")
bc:addConnection("Hatay","Minakh")
bc:addConnection("Hatay","Bravo")
bc:addConnection("Hatay","Bassel Al-Assad")
bc:addConnection("Minakh","Aleppo")
bc:addConnection("Minakh","Charlie")


bc:addConnection("Aleppo","Delta")
bc:addConnection("Aleppo","Jirah")
bc:addConnection("Aleppo","Abu al-Duhur")
bc:addConnection("Taftanaz","Abu al-Duhur")
bc:addConnection("Taftanaz","Delta")
bc:addConnection("Taftanaz","Power Plant")
bc:addConnection("Jirah","Tabqa")
bc:addConnection("Jirah","Abu al-Duhur")
bc:addConnection("Bassel Al-Assad","Hama")
bc:addConnection("Bassel Al-Assad","Hotel")
bc:addConnection("Abu al-Duhur","Hama")
bc:addConnection("Abu al-Duhur","Bassel Al-Assad")
bc:addConnection("Hama","Palmyra")
bc:addConnection("Hama","India")
bc:addConnection("India","Abu al-Duhur")
bc:addConnection("SA-5","Palmyra")
bc:addConnection("Jirah","Durayhim")
bc:addConnection("Jirah","Foxtrot")
bc:addConnection("Tabqa","Foxtrot")
bc:addConnection("Tabqa","Golf")
bc:addConnection("Tabqa","Dam")
bc:addConnection("Military Base","Palmyra")
bc:addConnection("Military Base","Tabqa")

bc:addConnection("Juliett","Tabqa")
bc:addConnection("Palmyra", "Refinery")
bc:addConnection("Juliett", "Refinery")
bc:addConnection("Abu al-Duhur", "Factory")
bc:addConnection("Abu al-Duhur", "November")
bc:addConnection("Hama", "November")
bc:addConnection("Oscar", "Tabqa")
bc:addConnection("Oscar", "Military Base")
bc:addConnection("Abu al-Duhur", "Papa")
bc:addConnection("Romeo", "Hama")
bc:addConnection("Bassel Al-Assad", "Romeo", true)
bc:addConnection("Red Carrier","Incirlik")
bc:addConnection("Red Carrier","Bassel Al-Assad")
--bc:addConnection("Bassel Al-Assad","Incirlik")
bc:addConnection("Akrotiri","Paphos")
bc:addConnection("Paphos","Polis")
bc:addConnection("Polis","Karavostasi")
bc:addConnection("Karavostasi", "Pinarbashi")

bc:addConnection("Pinarbashi","Gecitkale")
bc:addConnection("Gecitkale","Ercan")
bc:addConnection("Ercan","Larnaca")
bc:addConnection("Larnaca","Red Carrier")
bc:addConnection("Gecitkale","Silkworm Site")




bc:addConnection("Palmyra","Tiyas")
bc:addConnection("Tiyas","Shayrat")
bc:addConnection("Shayrat","Rene Mouawad")
bc:addConnection("Rene Mouawad","Beirut")
bc:addConnection("Beirut","Rayak")
bc:addConnection("Rayak","An Nasiriyah")


bc:addConnection("An Nasiriyah","Damascus")
bc:addConnection("Damascus","Rosh Pina")
bc:addConnection("Rosh Pina","Ramat David")
bc:addConnection("Ramat David","Ramat David Defence")
bc:addConnection("Ramat David","Thalah")



bc:addConnection("Thalah","King Hussein Air College")
bc:addConnection("King Hussein Air College","Prince Hassan")
bc:addConnection("Prince Hassan","Muwaffaq Salti")
bc:addConnection("Muwaffaq Salti","Marka")
bc:addConnection("Marka","Ben Gurion")
bc:addConnection("Ben Gurion","Ben Gurion Defence")
bc:addConnection("Gecitkale","Incirlik")

bc:addHiddenConnection("King Hussein Air College","Marka")
bc:addHiddenConnection("Ben Gurion","King Hussein Air College")
bc:addHiddenConnection("Ramat David","Ben Gurion")
bc:addHiddenConnection("Gecitkale","Bassel Al-Assad")
--bc:addHiddenConnection("Gecitkale","Incirlik")
bc:addHiddenConnection("An Nasiriyah","Palmyra")
bc:addHiddenConnection("Rene Mouawad","Hama")
bc:addHiddenConnection("Shayrat","Hama")

TheaterInfrastructure = {
	{
		id = "incirlik_defence_warehouse",
		flag = "IncirlikWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Incirlik",
		targetZones = { "Incirlik Defence" },
	},
	{
		id = "taftanaz_warehouse",
		flag = "TaftanazWarehouse",
		effect = "regional_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Taftanaz",
		targetZones = {
			"Hatay",
			"Aleppo",
			"Abu al-Duhur",
			"Delta",
			"Power Plant",
		},
	},
	{
		id = "assad_hotel_warehouse",
		flag = "AssadWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Bassel Al-Assad",
		targetZones = { "Hotel" },
	},
	{
		id = "palmyra_sa5_warehouse",
		flag = "SA5Warehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Palmyra",
		targetZones = { "SA-5" },
	},
	{
		id = "ramat_david_defence_warehouse",
		flag = "DavidWarehouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Ramat David",
		targetZones = { "Ramat David Defence" },
	},
	{
		id = "abu_al_duhur_papa_warehouse",
		flag = "SA11WareHouse",
		effect = "defence_supply",
		side = coalition.side.RED,
		scope = "routes",
		sourceZone = "Abu al-Duhur",
		targetZones = { "Papa" },
	},
}

TheaterRegions = {
	{
		id = "cyprus",
		kind = "island",
		name = "Cyprus",
		zones = {
			{ name = "Akrotiri", role = "foothold" },
			{ name = "Paphos", role = "member" },
			{ name = "Polis", role = "member" },
			{ name = "Karavostasi", role = "member" },
			{ name = "Pinarbashi", role = "member" },
			{ name = "Gecitkale", role = "core" },
			{ name = "Ercan", role = "member" },
			{ name = "Larnaca", role = "member" },
			{ name = "Silkworm Site", role = "defence" },
		},
	},
}

TheaterAreas = {
	{
		id = "cyprus",
		kind = "island_network",
		name = "Cyprus",
		regions = { "cyprus" },
	},
	{
		id = "cilicia",
		kind = "air_network",
		name = "Turkey",
		zones = {
			{ name = "Incirlik", role = "hub", bluePriority = 35 },
			{ name = "Incirlik Defence", role = "defence" },
			{ name = "FOB Alpha", role = "approach" },
			{ name = "Hatay", role = "hub" },
			{ name = "Bravo", role = "support" },
		},
	},
	{
		id = "aleppo",
		kind = "air_network",
		name = "Northwest Syria",
		zones = {
			{ name = "Minakh", role = "gateway" },
			{ name = "Charlie", role = "support" },
			{ name = "Aleppo", role = "hub" },
			{ name = "Taftanaz", role = "hub" },
			{ name = "Delta", role = "approach" },
			{ name = "Power Plant", role = "resource" },
			{ name = "Abu al-Duhur", role = "hub" },
			{ name = "Jirah", role = "hub" },
			{ name = "Durayhim", role = "support" },
			{ name = "Tango", role = "support" },
			{ name = "Substation North", role = "infrastructure" },
			{ name = "Victor", role = "support" },
			{ name = "Papa", role = "defence" },
		},
	},
	{
		id = "euphrates",
		kind = "river_corridor",
		name = "Northeast Syria and Euphrates",
		zones = {
			{ name = "Tabqa", role = "hub" },
			{ name = "Foxtrot", role = "approach" },
			{ name = "Golf", role = "defence" },
			{ name = "Dam", role = "resource" },
			{ name = "Military Base", role = "gateway" },
			{ name = "Oscar", role = "approach" },
			{ name = "Juliett", role = "defence" },
			{ name = "Refinery", role = "resource" },
			{ name = "Sierra", role = "infrastructure" },
			{ name = "TV Tower", role = "infrastructure" },
			{ name = "FOB Mike", role = "support" },
		},
	},
	{
		id = "western_syria",
		kind = "air_network",
		name = "Western Syria",
		zones = {
			{ name = "Bassel Al-Assad", role = "hub" },
			{ name = "Hotel", role = "defence" },
			{ name = "Hama", role = "hub" },
			{ name = "India", role = "defence" },
			{ name = "Factory", role = "resource" },
			{ name = "November", role = "gateway" },
			{ name = "Romeo", role = "approach" },
			{ name = "Substation West", role = "infrastructure" },
			{ name = "FOB Lima", role = "support" },
		},
	},
	{
		id = "central_syria",
		kind = "desert_air_network",
		name = "Central Syria",
		zones = {
			{ name = "Palmyra", role = "hub" },
			{ name = "SA-5", role = "defence" },
			{ name = "Tiyas", role = "hub" },
			{ name = "Shayrat", role = "hub" },
			{ name = "Kilo", role = "support" },
			{ name = "Radio Tower", role = "infrastructure" },
			{ name = "Uniform", role = "support" },
		},
	},
	{
		id = "levant_corridor",
		kind = "coastal_corridor",
		name = "Lebanon",
		zones = {
			{ name = "Rene Mouawad", role = "hub" },
			{ name = "Beirut", role = "hub" },
			{ name = "Rayak", role = "gateway" },
		},
	},
	{
		id = "southern_syria",
		kind = "strategic_corridor",
		name = "Southern Syria",
		zones = {
			{ name = "An Nasiriyah", role = "hub" },
			{ name = "Damascus", role = "hub" },
			{ name = "Thalah", role = "gateway" },
		},
	},
	{
		id = "israel",
		kind = "air_network",
		name = "Israel",
		zones = {
			{ name = "Rosh Pina", role = "gateway" },
			{ name = "Ramat David", role = "hub" },
			{ name = "Ramat David Defence", role = "defence" },
			{ name = "Ben Gurion", role = "hub" },
			{ name = "Ben Gurion Defence", role = "defence" },
		},
	},
	{
		id = "jordan",
		kind = "air_network",
		name = "Jordan",
		zones = {
			{ name = "King Hussein Air College", role = "hub" },
			{ name = "Prince Hassan", role = "support" },
			{ name = "Muwaffaq Salti", role = "hub" },
			{ name = "Marka", role = "hub" },
			{ name = "Jordan Defence", role = "defence" },
		},
	},
}

if GlobalSettings.pvpEnabled == true then
	L10N:Register("EN", { PVP_MISSION_WINNER = "%s coalition wins!" })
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
			trigger.action.outText(winnerMessage .. "\n\n" .. L10N:Get("SYRIA_SETUP_MISSION_COMPLETE_RESTART"), 120)
			bc._persistenceResetPending = true
			Utils.saveTable(bc.saveFile, 'zonePersistance', {})
			if resetSaveFileAndFarp then
				resetSaveFileAndFarp()
			end
			timer.scheduleFunction(function()
				trigger.action.setUserFlag(endingFlag, true)
			end, {}, timer.getTime() + 5)
		else
			trigger.action.outText(winnerMessage .. "\n\n" .. L10N:Get("SYRIA_SETUP_MISSION_COMPLETE_MENU"), 120)
			local subMenu = missionCommands.addSubMenuForCoalition(winningSide, L10N:Get("SYRIA_SETUP_RESTART_MENU"), nil)
			missionCommands.addCommandForCoalition(winningSide, L10N:Get("COMMON_YES"), subMenu, function()
				bc._persistenceResetPending = true
				Utils.saveTable(bc.saveFile, 'zonePersistance', {})
				if resetSaveFileAndFarp then
					resetSaveFileAndFarp()
				end
				trigger.action.outText(L10N:Get("SYRIA_SETUP_RESTARTING_NOW"), 120)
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
			trigger.action.outText(missionFailed and "Mission failed, Server restarting..." or L10N:Get("SYRIA_SETUP_MISSION_COMPLETE_RESTART"), 120)
			bc._persistenceResetPending = true
			Utils.saveTable(bc.saveFile, 'zonePersistance', {})
			if resetSaveFileAndFarp then
			resetSaveFileAndFarp()
			end
			timer.scheduleFunction(function()
				trigger.action.setUserFlag(181, true)
			end, {}, timer.getTime() + 5)
		else
				trigger.action.outText(L10N:Get("SYRIA_SETUP_MISSION_COMPLETE_MENU"), 120)
				local subMenu = missionCommands.addSubMenuForCoalition(2, L10N:Get("SYRIA_SETUP_RESTART_MENU"), nil)
				missionCommands.addCommandForCoalition(2, L10N:Get("COMMON_YES"), subMenu, function()
						bc._persistenceResetPending = true
						Utils.saveTable(bc.saveFile, 'zonePersistance', {})
						if resetSaveFileAndFarp then
						resetSaveFileAndFarp()
						end
					trigger.action.outText(L10N:Get("SYRIA_SETUP_RESTARTING_NOW"), 120)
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


SCHEDULER:New(nil,function()
	checkMissionComplete(nil, nil)
	bc.roamYieldToAIEN = true
	local roamPrefixes = {
		"Red Armour Group",
		"Red Armor Group",
		"Red Mech group",
		"Red Special",
		"Red SAM AAA 5 #",
		"Red SAM AAA 2 #",
		"Red SAM AAA #",
		"Red SAM AAA 6 #",
		"Red SAM AAA 7 #",
		"Red SAM AAA 8 #",
		"Red SAM AAA 9 #",
		"Red SAM AAA 10 #",
		"Red SAM SHORAD",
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
	if not DisableZonePatrol then bc:roamGroupsToLocalSubZone(roamPrefixes, 30, { "Dam" }, { groupMin = 10, groupMax = 45, zoneMin = 120, zoneMax = 360, cycleMin = 420, cycleMax = 720 }) end
	bc:roamGroupsToLocalSubZone({
		"Molniya #",
		"Rezky #",
		"Grisha #",
		"Neustrashimy #",
		"MissileBoat #",
		"FacLa #",
	}, 30, nil, { groupMin = 60, groupMax = 180, zoneMin = 120, zoneMax = 360, cycleMin = 3600, cycleMax = 3600, carrierRangeNm = 90 })
end,{},5,0)

if GlobalSettings.pvpEnabled ~= true then
zones.charlie:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("SYRIA_SETUP_EWR_DESTROYED"),20)
end, 'disablecharlie', nil, {disablesZone = true})

zones.redcarrier:registerTrigger('lost', function(event, sender)
	sender:disableZone(true)
end, 'disableredcarrier', nil, {disablesZone = true})

zones.kilo:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("SYRIA_SETUP_EWR_DESTROYED"),20)
end, 'disablekilo', nil, {disablesZone = true})

zones.substationnorth:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
end, 'disablesubn1', nil, {disablesZone = true})

zones.substationnorth:registerTrigger('destroyed', function(event, sender)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("SYRIA_SETUP_SUBSTATION_DISABLED"),20)
end, 'disablesubn2')

zones.tv:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
end, 'disabletv1', nil, {disablesZone = true})

zones.tv:registerTrigger('destroyed', function(event, sender)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("SYRIA_SETUP_TV_TOWER_DISABLED"),20)
end, 'disabletv2')

zones.substationwest:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
end, 'disablesubw1', nil, {disablesZone = true})

zones.substationwest:registerTrigger('destroyed', function(event, sender)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("SYRIA_SETUP_SUBSTATION_DISABLED"),20)
end, 'disablesubw2')

zones.radio:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
end, 'disableradio1', nil, {disablesZone = true})

zones.radio:registerTrigger('destroyed', function(event, sender)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("SYRIA_SETUP_RADIO_TOWER_DISABLED"),20)
end, 'disableradio2')

zones.sierra:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
end, 'disableradar1', nil, {disablesZone = true})

zones.sierra:registerTrigger('destroyed', function(event, sender)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("SYRIA_SETUP_RADAR_DISABLED"),20)
end, 'disableradar2')

zones.tango:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
end, 'disableins1', nil, {disablesZone = true})

zones.tango:registerTrigger('destroyed', function(event, sender)
	bc:addFunds(2,1000)
	trigger.action.outTextForCoalition(2,L10N:Get("SYRIA_SETUP_INSURGENTS_CLEARED"),20)
end, 'disableins2')

zones.uniform:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
end, 'disableins3', nil, {disablesZone = true})

zones.uniform:registerTrigger('destroyed', function(event, sender)
	bc:addFunds(2,1000)
	trigger.action.outTextForCoalition(2,L10N:Get("SYRIA_SETUP_INSURGENTS_CLEARED"),20)
end, 'disableins4')

zones.victor:registerTrigger('lost', function(event, sender) 
	sender:disableZone()
end, 'disableins5', nil, {disablesZone = true})

zones.victor:registerTrigger('destroyed', function(event, sender)
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Get("SYRIA_SETUP_BLACKHAWK_RESCUED"),20)
end, 'disableins6')

--------------------------------------- cutsom disable ''''''''''''''''''''''''''''''''''''''''''

zones.benguriondefence:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SETUP_DEFENCES_DESTROYED", "Ben Gurion"),20)
end, 'disablebenguriondefence', nil, {disablesZone = true})

zones.ramatdaviddefence:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SETUP_DEFENCES_DESTROYED", "Ramat David"),20)
end, 'disableramatdaviddefence', nil, {disablesZone = true})

zones.jordandefence:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SETUP_DEFENCES_DESTROYED", "Jordan"),20)
end, 'disablejordandefence', nil, {disablesZone = true})

zones.incirlikdefence:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Format("SYRIA_SETUP_DEFENCES_DESTROYED", "Incirlik"),20)
end, 'disableincirlikdefence', nil, {disablesZone = true})

zones.silkworm:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,200)
	trigger.action.outTextForCoalition(2,L10N:Get("SYRIA_SETUP_SILKWORM_DESTROYED"),20)
end, 'disablesilkworm', nil, {disablesZone = true})
end


--------------------------------------- cutsom disable ''''''''''''''''''''''''''''''''''''''''''

local SHOP_PRICE_DEFAULTS = {
  smoke         = 20,
  flare         = 20,
  illum         = 100,
  dynamiccap    = 500,
  dynamicarco   = 1000,
  dynamictexaco = 1000,
  replaceawacs  = 1000, -- Replace one lost AWACS
  dynamiccas    = 1000,
  dynamicdecoy  = 300,
  dynamicsead   = 500,
  dynamicbomb   = 500,
  dynamicrunway = 500,
  strategicbomber = 1500,
  groundattack  = 1000,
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


if GlobalSettings.pvpEnabled == true then
	destroyGroupIfActive('cruise1')
end
bc:addMonitoredROE('cruise1')
local cruiseMissileTargetMenu = nil
bc:registerShopItem('cruisemsl', LTGet("SYRIA_SHOP_ITEM_CRUISE_MISSILE"), ShopPrices.cruisemsl, function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function (sender, params)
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
        local ownerSide = (GlobalSettings.pvpEnabled == true and knownOwnerSide) or 2
        if not AllowScriptedSupplies and not isCarrierZoneName(zoneObj.zone) then
            local farps = bcRef.dynamicFarpsBySide and bcRef.dynamicFarpsBySide[ownerSide] or nil
            if not farps or #farps == 0 then return false end
            local bestCommander
            if GlobalSettings.pvpEnabled == true then
                bestCommander = select(1, findNearestAvailableSupplyCommander(zoneObj, { ownerSide = ownerSide }))
            else
                bestCommander = select(1, findNearestAvailableSupplyCommander(zoneObj))
            end
            local canUseFarp = bestCommander and (bestCommander.type == 'surface' or bestCommander.unitCategory == Unit.Category.HELICOPTER)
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
        end
        return false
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
if GlobalSettings.pvpEnabled == true then
    local selector = bc.shopItems['supplies'].groupZoneSelector
    selector.targetzonesideByCoalition = { [1] = 1, [2] = 2 }
    selector.candidateBucketByCoalition = { [1] = 'enemy_unsuspended', [2] = 'blue_unsuspended' }
    selector.refreshTagsByCoalition = { [1] = { 'enemy_targets' }, [2] = { 'friendly_targets' } }
end
end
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

	trigger.action.outTextForCoalition(2, L10N:Get("SYRIA_SHOP_CAP_REQUESTED"), 10)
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
        return function(T)
			local Tr = LT(T)
			return Tr:Format("SYRIA_SHOP_MISSION_STILL_PROGRESS", Tr:Get("SYRIA_SHOP_LABEL_DECOY"))
		end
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
            return function(T)
				local Tr = LT(T)
				return Tr:Format("SYRIA_SHOP_MISSION_STILL_PROGRESS", Tr:Get("SYRIA_SHOP_LABEL_DECOY"))
			end
        end
        local minNM, attackOffsetNM = getMinNMForZone(params.zone.zone)
        local closestBlue, dist = findClosestBlueZoneOutside(params.zone.zone, minNM)
        if not closestBlue then
            return function(T)
				local Tr = LT(T)
				return Tr:Format("SYRIA_SHOP_NO_FRIENDLY_SPAWN", Tr:Get("SYRIA_SHOP_LABEL_DECOY"))
			end
        end
        local offset = (dist and dist < minNM) and (minNM - dist) or 0
		spawnDecoyAt(closestBlue, params.zone.zone, offset, nil, params.pushMode, attackOffsetNM)
        return
    else
        return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
    end
end, nil, decoyRows and 'DECOY' or nil, decoyRows)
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
        return function(T)
			local Tr = LT(T)
			return Tr:Format("SYRIA_SHOP_MISSION_STILL_PROGRESS", Tr:Get("SYRIA_SHOP_LABEL_BOMB"))
		end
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
			'Akrotiri',
			'Paphos',
			'Gecitkale',
			'Ercan',
			'Larnaca',
			'Bassel Al-Assad',
			'Incirlik',
			'Aleppo',
			'Damascus',
			'Beirut',
			'Ben Gurion',
			'Marka',
			'Muwaffaq Salti',
			'Abu al-Duhur',
			'Hama',
			'Hatay',
			'Jirah',
			'King Hussein Air College',
			'Palmyra',
			'Prince Hassan',
			'Ramat David',
			'Rayak',
			'Rene Mouawad',
			'Shayrat',
			'Tabqa',
			'Tiyas',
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

---------------------------------------------END DYNAMIC SHOP ------------------------------------------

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
----------------------------------- START own 9 line jtac AM START ----------------------------------
jtacZones = {}
local jtacTargetMenu2 = nil
local droneAM
Group.getByName('JTAC9lineamColdwar'):destroy()
Group.getByName('JTAC9lineam'):destroy()
if GlobalSettings.pvpEnabled ~= true then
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
end

  ------------------------------ END 9 line jtac AM END ----------------------------------
  ----------------------------- START 9 line jtac fm START ---------------------------
Group.getByName('JTAC9linefmColdwar'):destroy()
Group.getByName('JTAC9linefm'):destroy()
local jtacTargetMenu3 = nil
local droneFM
if GlobalSettings.pvpEnabled ~= true then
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
end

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
bc:registerShopItem('groundattack', LTGet("SYRIA_SHOP_ITEM_GROUND_ATTACK"), ShopPrices.groundattack,
function(sender)
	return LTGet("SYRIA_SHOP_CHOOSE_TARGET_ZONE")
end,
function(sender, params)
	if GlobalSettings.pvpEnabled == true then
		return bc:launchPlayerGroundAttack(params.zone, params.allowFarp, params._shopPurchaseContext)
	end
	if params.zone and params.zone.side == 1 and not params.zone.suspended and not isCarrierZoneName(params.zone.zone) then
		return bc:launchPlayerGroundAttack(params.zone, params.allowFarp)
	else
		return LTGet("SYRIA_SHOP_CAN_ONLY_TARGET_ENEMY")
	end
end)
bc.shopItems['groundattack'].groupZoneSelector = {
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
    return bc:requestCaptureMission(params.zone, params)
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

-- end of red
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

bc.shopItems['smoke'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['smoke'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['flare'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['flare'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['illum'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['illum'].groupZoneSelector.refreshTags = { 'enemy_targets' }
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
bc.shopItems['dynamicbomb'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['dynamicbomb'].groupZoneSelector.refreshTags = { 'enemy_targets' }
end
if GlobalSettings.pvpEnabled ~= true then
bc.shopItems['strategicbomber'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['strategicbomber'].groupZoneSelector.refreshTags = { 'enemy_targets', 'friendly_targets' }
end
bc.shopItems['groundattack'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['groundattack'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['cruisemsl'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['cruisemsl'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['supplies2'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
bc.shopItems['supplies2'].groupZoneSelector.refreshTags = { 'friendly_targets' }
if bc.shopItems['supplies'] and bc.shopItems['supplies'].groupZoneSelector then
	bc.shopItems['supplies'].groupZoneSelector.candidateBucket = 'blue_unsuspended'
	bc.shopItems['supplies'].groupZoneSelector.refreshTags = { 'friendly_targets' }
end
if GlobalSettings.pvpEnabled ~= true then
bc.shopItems['jtac'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['jtac'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['9lineam'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['9lineam'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['9linefm'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['9linefm'].groupZoneSelector.refreshTags = { 'enemy_targets' }
end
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
	dynamiccap    = 500,  -- CAP Flight
	dynamicarco   = 1000,  -- Dynamic Tanker (Drogue)
	dynamictexaco = 1000,  -- Dynamic Tanker (Boom)
	replaceawacs  = 1000, -- Replace one lost AWACS
	dynamiccas    = 1000, -- CAS Flight
	dynamicdecoy  = 300,  -- TALD DECOY Flight
	dynamicsead   = 500,  -- SEAD Flight
	dynamicbomb   = 500,  -- Bomber Flight
	strategicbomber = 1500, -- Strategic Bomber
	groundattack  = 1000, -- Ground attack convoy
	cruisemsl     = 800,  -- Cruise Missile Strike
	supplies2     = 200,  -- Resupply friendly Zone
	supplies      = 1000, -- Fully Upgrade Friendly Zone
	jtac          = 500,  -- MQ-9 Reaper JTAC mission
	["9lineam"]   = 0,    -- Jtac 9line AM
	["9linefm"]   = 0,    -- Jtac 9line FM
	armor         = 100,  -- Deploy armor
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
	dynamiccap     = 2,  -- CAP Flight
	dynamiccas     = 5,  -- CAS Flight
	dynamicbomb    = 4,  -- Bomber Flight
	strategicbomber = 6, -- Strategic Bomber
	dynamicsead    = 4,  -- SEAD Flight
	groundattack   = 5,  -- Ground attack convoy
	dynamicdecoy   = 1,  -- TALD DECOY Flight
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


-- first value below is how much in stock, the second number value is the ranking in the shop menu list, the third is the new ranking system.

if GlobalSettings.pvpEnabled ~= true then
bc:addShopItem(1, 'redzoneupgrade', -1, 1) -- red AI zone upgrade
bc:addShopItem(1, 'redmassattack', -1, 1) -- red AI mass airbase attack
bc:addShopItem(1, 'redwarehouse', -1, 3) -- red AI rear supply depot
bc:addShopItem(1, 'redwhrepair', -1, 4) -- red AI warehouse repair
if Era ~= 'Vietnam' then
bc:addShopItem(1, 'strategicbomberRed', -1, 2) -- red AI strategic bomber
end
end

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
end
if GlobalSettings.pvpEnabled ~= true then
	bc:addShopItem(2, 'dynamicrunway', -1, 3.1, ShopRankRequirements.dynamicrunway, ShopCats.AIAttack)
end
if Era ~= 'Vietnam' then
end
bc:addShopItem(2, 'dynamicsead', -1, 4, ShopRankRequirements.dynamicsead, ShopCats.AIAttack) -- SEAD Flight
if GlobalSettings.pvpEnabled == true then
	bc:addShopItem(1, 'dynamicsead', -1, 4, ShopRankRequirements.dynamicsead, ShopCats.AIAttack)
end
if Era ~= 'Vietnam' or (AvailableShopItems and AvailableShopItems.dynamicdecoy) then
bc:addShopItem(2, 'dynamicdecoy', -1, 5, ShopRankRequirements.dynamicdecoy, ShopCats.AIAttack) -- TALD DECOY Flight
end
bc:addShopItem(2, 'groundattack', -1, 6, ShopRankRequirements.groundattack, ShopCats.AIAttack) -- Ground attack convoy
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'groundattack', -1, 6, ShopRankRequirements.groundattack, ShopCats.AIAttack) end
bc:addShopItem(2, 'cruisemsl', 12, 7, ShopRankRequirements.cruisemsl, ShopCats.AIAttack) -- Cruise missiles
bc:addShopItem(2, 'strategicbomber', -1, 8, ShopRankRequirements.strategicbomber, ShopCats.AIAttack) -- Strategic Bomber
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'strategicbomber', -1, 8, ShopRankRequirements.strategicbomber, ShopCats.AIAttack) end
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

-- National paid radar templates.
do
	for _, radar in ipairs({
		{source='Blue EWR', name='Blue EWR Upgrade', side=2},
		{source='Red EWR Fixed', name='Red EWR Upgrade', side=1},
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
			-- Blue fixed templates are authored in the mission; only Red needs a generated identity before load.
			if radar.side == 1 then
				local fixedTemplate = UTILS.DeepCopy(template)
				fixedTemplate.name = 'Red EWR Fixed Pvp'
				fixedTemplate.units[1].name = fixedTemplate.name .. '-unit-1'
				GROUP:NewTemplate(fixedTemplate,radar.side,source.CategoryID,source.CountryID)
			end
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
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'smoke', -1, 2, ShopRankRequirements.smoke, ShopCats.JTACIntel) end
bc:addShopItem(2, 'flare', -1, 3, ShopRankRequirements.flare, ShopCats.JTACIntel) -- flare on target
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'flare', -1, 3, ShopRankRequirements.flare, ShopCats.JTACIntel) end
bc:addShopItem(2, 'illum', -1, 4, ShopRankRequirements.illum, ShopCats.JTACIntel) -- illumination bomb
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'illum', -1, 4, ShopRankRequirements.illum, ShopCats.JTACIntel) end
bc:addShopItem(2, 'intel', -1, 5, ShopRankRequirements.intel, ShopCats.JTACIntel) -- Intel
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'intel', -1, 5, ShopRankRequirements.intel, ShopCats.JTACIntel) end
bc:addShopItem(2, '9lineam', -1, 6, ShopRankRequirements["9lineam"], ShopCats.JTACIntel) -- free jtac
bc:addShopItem(2, '9linefm', -1, 7, ShopRankRequirements["9linefm"], ShopCats.JTACIntel) -- free jtac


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
bc:addShopItem(2, 'zsup3', -1, 6, ShopRankRequirements.zsup3, ShopCats.LogisticsStrategic) -- add 3 supplies to a zone
bc:addShopItem(2, 'zwhrepair', -1, 5.5, ShopRankRequirements.zlogc, ShopCats.LogisticsStrategic) -- repair warehouse
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'zwhrepair', -1, 5.5, ShopRankRequirements.zlogc, ShopCats.LogisticsStrategic) end
if WarehouseLogistics or GlobalSettings.pvpEnabled == true then
bc:addShopItem(2, 'zlogc', -1, 5, ShopRankRequirements.zlogc, ShopCats.LogisticsStrategic) -- upgrade zone to logistic center
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'zlogc', -1, 5, ShopRankRequirements.zlogc, ShopCats.LogisticsStrategic) end
end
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
if GlobalSettings.pvpEnabled == true then bc:addShopItem(1, 'farphere', -1, 3, ShopRankRequirements.farphere, ShopCats.OtherSupport) end


supplyZones = {
    'FOB Alpha', 
    'Incirlik', 
    'FOB Lima', 
    'FOB Mike', 
    'Taftanaz', 
    'Abu al-Duhur', 
    'Jirah',
    'Minakh',
    'Aleppo',
    'Tabqa',
    'Bassel Al-Assad',
    'Hama',
    'Palmyra',
    'Hatay',
    'India',
    'Juliett',
    'Military Base',
    'Akrotiri',
    'Paphos',
    'Polis',
    'Karavostasi',
    'Larnaca',
    'Ercan',
    'Pinarbashi',
    'Gecitkale',
    'Bravo',
    'Charlie',
    'Red Carrier',
    'Foxtrot',
    'Golf',
    'Hotel',
    'Juliett',
    'Kilo',
    'Sierra',
    'Tango',
    'Uniform',
    'Victor',
    'Durayhim',
    'Dam',
    'TV Tower',
    'Rene Mouawad',
    'Beirut',
    'Rayak',
    'Tiyas',
    'Damascus',
    'An Nasiriyah',
    'Thalah',
    'King Hussein Air College',
    'Muwaffaq Salti',
    'Prince Hassan',
    'Ben Gurion',
    'Ramat David',
    'Rosh Pina',
    'Marka',
    'Shayrat'
}

TerritoryOverlayOuterDrawPushMeters = 30000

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

if zones.oscar.side ~= 1 then destroyOscarStatics() end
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

resolveRemoveSouthSyria()
applyRemoveSouthSyria()

if bc.saveLoaded and CustomFlags['StartNormalFalse'] ~= nil then
    StartNormal = not CustomFlags['StartNormalFalse']
else
    CustomFlags['StartNormalFalse'] = not StartNormal
    StartNormal = not CustomFlags['StartNormalFalse']
end

if bc.saveLoaded then
	if CustomFlags['StartFromIncirlik'] == nil then
		CustomFlags['StartFromIncirlik'] = false
	end
else
	CustomFlags['StartFromIncirlik'] = StartNormal and configuredStartFromIncirlik
end
StartFromIncirlik = GlobalSettings.pvpEnabled ~= true and StartNormal and CustomFlags['StartFromIncirlik'] == true

-- National fixed radar positions.
if GlobalSettings.pvpEnabled == true then
	-- Blue keeps its scattered Mission Editor positions; place the generated Red site for this orientation.
	for _, radar in ipairs({
		{source='Red EWR Upgrade', name='Red EWR Fixed Pvp', side=1, anchor=StartNormal and 'Red EWR-southeast Fixed' or 'Red EWR north Fixed'},
	}) do
		local source = _DATABASE.Templates.Groups[radar.source]
		local anchor = _DATABASE.Templates.Groups[radar.anchor].Template.units[1]
		local template = UTILS.DeepCopy(source.Template)
		local unit = template.units[1]
		local dx, dy = anchor.x - unit.x, anchor.y - unit.y
		template.name, template.x, template.y = radar.name, anchor.x, anchor.y
		unit.name, unit.x, unit.y, unit.heading = radar.name .. '-unit-1', anchor.x, anchor.y, anchor.heading
		for _, point in ipairs(template.route.points) do
			point.x, point.y = point.x + dx, point.y + dy
		end
		GROUP:NewTemplate(template,radar.side,source.CategoryID,source.CountryID)
	end
end
-- End national fixed radar positions.

-- PvP starting territory (after saved removal/orientation resolution).
if GlobalSettings.pvpEnabled then
	pvpStartingTerritoryOrder = RemoveSouthSyria and {
		[1] = {
			'incirlik', 'incirlikdefence', 'alpha', 'hatay', 'bravo',
			'alassad', 'hotel', 'taftanaz', 'delta', 'alduhur', 'papa', 'november',
			'india', 'foblima', 'aleppo', 'minakh',
		},
		[2] = {
			'palmyra', 'sa5', 'milbase', 'tiyas', 'hama', 'romeo',
			'shayrat', 'renemouawad', 'tabqa', 'juliett', 'fobmike',
			'jirah', 'durayhim', 'foxtrot', 'golf', 'oscar',
		},
	} or {
		[1] = {
			'incirlik', 'incirlikdefence', 'alpha', 'hatay', 'bravo',
			'minakh', 'aleppo', 'taftanaz', 'delta', 'alduhur',
			'papa', 'november', 'alassad', 'hotel', 'hama', 'romeo', 'india',
			'foblima', 'jirah', 'durayhim', 'tabqa', 'golf', 'juliett', 'foxtrot',
		},
		[2] = {
			'palmyra', 'sa5', 'tiyas', 'shayrat', 'renemouawad', 'beirut', 'rayak',
			'annasiriyah', 'damascus', 'roshpina', 'ramatdavid', 'ramatdaviddefence',
			'thalah', 'kinghussein', 'jordandefence', 'princehassan',
			'muwaffaq', 'marka', 'bengurion', 'benguriondefence',
			'milbase', 'oscar', 'fobmike',
		},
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
		{ 'powerplant', 'taftanaz' }, { 'factory', 'alduhur' },
		{ 'dam', 'tabqa' }, { 'refinery', 'palmyra' },
	}) do
		local zoneObj, parent = zones[region[1]], zones[region[2]]
		if not bc.saveLoaded or not zonePersistance.zones[zoneObj.zone] then
			zoneObj.side = parent.side
			zoneObj._regularSupplyEfficiencySide = parent.side
		end
	end
	for _, key in ipairs({
		'redcarrier', 'hidden2', 'hidden3', 'charlie', 'kilo',
		'substationnorth', 'substationwest', 'tv', 'radio', 'sierra',
		'tango', 'uniform', 'victor', 'silkworm',
		-- Cyprus has only the Incirlik mainland gateway; keep both PvP fronts on the mainland.
		'akrotiri', 'paphos', 'polis', 'karavostasi', 'larnaca', 'ercan', 'pinarbashi', 'gecitkale',
	}) do
		zones[key].side, zones[key].active = 0, false
	end
	if not RemoveSouthSyria then zones.hidden4.side, zones.hidden4.active = 0, false end
	for _, zoneObj in ipairs({ zones.incirlikdefence, zones.sa5 }) do
		zoneObj.active = true
		zoneObj.customSuspendNm = 1000
		zoneObj.noIdleSuspend = true
	end
	bc:addConnection('FOB Lima', 'India')
	bc:addConnection('FOB Mike', 'Military Base')
	if not RemoveSouthSyria then bc:addConnection('Jordan Defence', 'King Hussein Air College') end
end

-- PvE start progression.
if GlobalSettings.pvpEnabled ~= true and not StartNormal then
	for _, upgradeList in pairs({ zones.hiddenewr.upgrades.red, zones.hiddenewr.randomUpgradesRed, zones.hiddenewr._configuredStaticUpgrades }) do
		removeArrayEntries(upgradeList, function(entry)
			local entryName = type(entry) == 'table' and (entry.n or entry.name or entry[1]) or entry
			return SOUTH_SYRIA_UPGRADE_SET[entryName] == true
		end)
	end
end

if GlobalSettings.pvpEnabled ~= true and not bc.saveLoaded and RemoveSouthSyria and not StartNormal then
	zones.palmyra.side = coalition.side.BLUE
end

if GlobalSettings.pvpEnabled ~= true and CustomFlags['StartNormalFalse'] == true then
	if not RemoveSouthSyria then
		zones.thalah.size = 'medium'
		zones.marka.size = 'medium'
		zones.roshpina.size = 'medium'
		zones.muwaffaq.size = 'medium'
		zones.princehassan.size = 'medium'
	end
	zones.akrotiri.size = 'extrabig'
	zones.paphos.size = 'big'
	zones.polis.size = 'smallmedium'
	zones.karavostasi.size = 'smallmedium'
	zones.pinarbashi.size = 'big'
	zones.gecitkale.size = 'big'
	zones.ercan.size = 'big'
	zones.larnaca.size = 'big'
end

if GlobalSettings.pvpEnabled ~= true and RemoveSouthSyria then
	zones.palmyra.LogisticCenter = true
end

if not bc.saveLoaded then
    applyRandomRedUpgrades()
    applyRandomBlueUpgrades()

    if GlobalSettings.pvpEnabled then
		zones.incirlik.LogisticCenter = true
		zones.palmyra.LogisticCenter = true
		zones.incirlik._regularSupplyStockSide = zones.incirlik.side
		zones.incirlik._regularSupplyReady = zones.incirlik:_regularSupplyMaxStock()
		zones.palmyra._regularSupplyStockSide = zones.palmyra.side
		zones.palmyra._regularSupplyReady = zones.palmyra:_regularSupplyMaxStock()
    elseif not StartNormal then
		if not RemoveSouthSyria then
			zones.bengurion.LogisticCenter = true
		end
		DestroyOnce=true
    else
		if StartFromIncirlik then
			zones.incirlik.LogisticCenter = true
		else
			zones.akrotiri.LogisticCenter = true
		end
    end
else
	applyRandomUpgradesForNewZonesOnly()
end

bc:init()
if GlobalSettings.pvpEnabled then
	if zones.incirlikdefence.suspended then zones.incirlikdefence:resume() end
	if zones.sa5.suspended then zones.sa5:resume() end
end
if StartFromIncirlik then
	zones.incirlikdefence:disableZone(true)
end
if StartFromIncirlik and (not bc.carrierNavigation or not next(bc.carrierNavigation)) then
	destroyGroupIfActive('CVN-72')
	destroyGroupIfActive('CVN-74')
	destroyGroupIfActive('Tarawa')
end
if GlobalSettings.pvpEnabled ~= true and not bc.saveLoaded and RemoveSouthSyria and not StartNormal then
	zones.sa5:disableZone(true)
end
if GlobalSettings.pvpEnabled ~= true and not StartNormal then
	if not RemoveSouthSyria then
		bc:addConnection("Ramat David", "Ben Gurion")
		bc:addConnection("Thalah", "Ben Gurion")
		bc:addConnection("King Hussein Air College", "Ben Gurion")
		bc:addConnection("Palmyra", "An Nasiriyah")
		bc:RefreshConnectionsLines("Ben Gurion")
		bc:RefreshConnectionsLines("An Nasiriyah")
	end
	bc:addConnection("Hama","Rene Mouawad")
	bc:RefreshConnectionsLines("Rene Mouawad")
	zones.silkworm:disableZone(true)
end
	if RemoveSouthSyria or (GlobalSettings.pvpEnabled ~= true and not StartNormal) then
		destroyGroupIfActive('Red EWR-south Fixed Coldwar')
		destroyGroupIfActive('Red EWR-south Fixed')
		destroyGroupIfActive('HQ Fixed')
		CustomFlags["EWRSouth"] = true
	end
	if DestroyOnce then
		if not RemoveSouthSyria then
			zones.benguriondefence:disableZone(true)
		end
		zones.silkworm:disableZone(true)
		if Era ~= 'Vietnam' and not RemoveSouthSyria then
			bc:deployCarrierNavigationArea("CVN72_AREA_RAMAT", true)
		end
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
DynamicConvoy.InitTargetTails(16)
DynamicConvoy.InitRoadPathCacheFromCommanders(GroupCommanders)
PrecomputeLandingSpots()
BuildAirbaseParkingClusterCache()
Frontline.BuildFromZones(bc.indexedZones)
Frontline.ReindexZoneCalcs()
bc:buildCapSpawnBuckets()
startWarehousePersistence()
if Era ~= 'Vietnam' then
	bc:enableCarrierNavigation()
	if GlobalSettings.pvpEnabled == true then
		bc:addCarrierNavigationSuspendConnection("CVN72_AREA_INCIRLIK_SOUTH", "Incirlik", "occupied")
		bc:addCarrierNavigationSuspendConnection("CVN72_AREA_RED_CARRIER", "Bassel Al-Assad", "occupied")
		bc:addCarrierNavigationSuspendConnection("CVN72_AREA_RENE", "Rene Mouawad", "occupied")
		if not RemoveSouthSyria then
			bc:addCarrierNavigationSuspendConnection("CVN72_AREA_BEIRUT", "Beirut", "occupied")
			bc:addCarrierNavigationSuspendConnection("CVN72_AREA_RAMAT", "Ramat David", "occupied")
		end
	else
	if not bc.carrierNavigation or not next(bc.carrierNavigation) then
		if not StartFromIncirlik then
			if CustomFlags['StartNormalFalse'] == true then
				if not RemoveSouthSyria then
					bc:deployCarrierNavigationArea("CVN72_AREA_RAMAT", true)
				end
			else
				bc:deployCarrierNavigationArea("CVN72_AREA_CYPRUS_SOUTH")
			end
		end
	end
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_RED_CARRIER", "Hotel",true)
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_RED_CARRIER", "Incirlik",true) -- for Test
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_RED_CARRIER", "Bassel Al-Assad",true)
	if not RemoveSouthSyria then
		bc:addCarrierNavigationSuspendConnection("CVN72_AREA_RAMAT", "Ben Gurion", "occupied")
		bc:addCarrierNavigationSuspendConnection("CVN72_AREA_RAMAT", "Ramat David", "occupied")
	end
	--[[ bc:addCarrierNavigationSuspendConnection("CVN72_AREA_BEIRUT", "Larnaca", "true")
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_BEIRUT", "Akrotiri", "true")
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_BEIRUT", "Silkworm Site", "true")
	bc:addCarrierNavigationSuspendConnection("CVN72_AREA_RED_CARRIER", "Gecitkale", "true") ]]
	--bc:addCarrierNavigationSuspendConnection("CVN72_AREA_INCIRLIK_SOUTH", "Incirlik")
	end
else
	destroyGroupIfActive('CVN-72')
	destroyGroupIfActive('CVN-74')
	destroyGroupIfActive('Tarawa')
end
-- PvP Hunter admission.
if GlobalSettings.pvpEnabled == true then
bc:initHunter()
else
local HuntNumber = SplashDamage and math.random(10,15) or math.random(8,15)
local AirHuntNumber = math.random(4,8)
bc:initHunter(HuntNumber, AirHuntNumber)
SCHEDULER:New(nil, function() bc:_buildHunterBaseList() end, {}, 1)
end

SCHEDULER:New(nil, function() spawnAwacs(1,nil,10) end, {}, 5)
SCHEDULER:New(nil, function() spawnAwacs(2,nil,10) end, {}, 6)
if GlobalSettings.pvpEnabled == true then
    SCHEDULER:New(nil, function() spawnAwacs(3,nil,10) end, {}, 14)
    SCHEDULER:New(nil, function() spawnAwacs(4,nil,10) end, {}, 14)
end

AWACS_CFG = {
    [1] = { alt=30000, speed=350, hdg=270, leg=15, sep=150 }, -- red
    [2] = { alt=30000, speed=350, hdg=270, leg=15, sep=65 }   -- blue
}
if GlobalSettings.pvpEnabled == true then
    AWACS_CFG[1].sep = 150
    AWACS_CFG[2].sep = 150
end


-- National suspension policy.
if GlobalSettings.pvpEnabled == true then
	GlobalSettings.autoSuspendNmBlue = 100
	GlobalSettings.autoSuspendNmRed = 100
	GlobalSettings.proximityWakeNm = 50
else
GlobalSettings.autoSuspendNmBlue = 90   		-- suspend blue zones deeper than this nm
GlobalSettings.autoSuspendNmRed = 90   		-- suspend red zones deeper than this nm
end
evc = EventCommander:new({ decissionFrequency=15*60, decissionVariance=10*60, skipChance = 15, strikeFrequency=5*60})
if GlobalSettings.pvpEnabled ~= true then
	evc:init()
else
	timer.scheduleFunction(evc.scheduleStrikeDecission, evc, timer.getTime() + evc.strikeFrequency)
end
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
	forcedZoneCapabilities = {
		['Aleppo'] = { groundAttack=true },
		['An Nasiriyah'] = { groundAttack=true },
		['Beirut'] = { groundAttack=true },
		['Dam'] = { groundAttack=true },
		['Durayhim'] = { groundAttack=true },
		['Ercan'] = { groundAttack=true },
		['Gecitkale'] = { groundAttack=true },
		['Jirah'] = { groundAttack=true },
		['Karavostasi'] = { groundAttack=true },
		['Marka'] = { groundAttack=true },
		['Military Base'] = { groundAttack=true },
		['Palmyra'] = { groundAttack=true },
		['Polis'] = { groundAttack=true },
		['Ramat David'] = { groundAttack=true },
		['Rayak'] = { groundAttack=true },
		['Refinery'] = { groundAttack=true },
		['Romeo'] = { groundAttack=true },
		['Tiyas'] = { groundAttack=true },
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
--------------------------------------- Oscar Scuds ---------------------------------------
Group.getByName('oscar-scud-1'):destroy()
if GlobalSettings.pvpEnabled ~= true then
local oscarScudEvent = {
	id='scuds',
	action = function(event)
		local source = event._launchSource
		event._launchSource = nil
		 RespawnGroup('oscar-scud-1')
		RegisterGroupTarget('oscar-scud-1',100,L10N:Get("SYRIA_MISSION_TARGET_DESTROY_SCUDS"),'scuds')
		timer.scheduleFunction(function(param, time)
			if IsGroupActive('oscar-scud-1') then
				local scudGrp = GROUP:FindByName('oscar-scud-1')
				local _,_,_,_,missilesLeft = scudGrp:GetAmmunition()
				if missilesLeft == 0 then return time + (45*60) end
				local tgts = {
					'Hatay',
					'Abu al-Duhur',
					'Hama',
					'Jirah',
					'Aleppo',
					'Taftanaz',
					'Palmyra',
					'Bassel Al-Assad'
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
				local launcher = scudGrp:GetDCSObject()
				local owner = {side=1, zoneCommander=source, idleAttackIsActive=function()
					return launcher:isExist() and launcher:getSize() > 0
				end}
				mc:launchIdleAttack(event, owner, choice, function()
					if not launcher:isExist() or launcher:getSize() == 0 then return false end
					if bc:_fireAtResolvedZone(choice, launcher, false, 8) then return false end
					choice._idleAttackHold = true
					trigger.action.outTextForCoalition(2, L10N:Format("SYRIA_EVENT_SCUDS_LAUNCHING", choice.zone), 15)
					return true
				end)
			end
		end, {}, timer.getTime()+(20*60))
	end,
	canExecute = function(event)
		event._launchSource = nil
		if event._idleAttackPendingLaunch then return false end
		if ActiveMission['scuds'] then return false end
		local gr = Group.getByName('oscar-scud-1')
		if gr then return false end
		
		local source = bc:getZoneByName('Oscar')
		if source.side ~= 1 then return false end
		
		local triggers = {'Abu al-Duhur', 'Aleppo', 'Palmyra', 'Hama'}
		for _,v in ipairs(triggers) do
			local zone = bc:getZoneByName(v)
			if zone.side == 2 and (not zone.suspended or zone._idleSuspended) then
				event._launchSource = source
				return true
			end
		end
		
		return false
	end
}
evc:addEvent(oscarScudEvent)
mc:trackMission({
    title = LTGet("SYRIA_MISSION_SCUDS_TITLE"),
    idleAttackEvent = oscarScudEvent,
    description = LTGet("SYRIA_MISSION_SCUDS_DESC"),
    messageStart = LTGet("SYRIA_MISSION_SCUDS_START"),
    messageEnd = LTGet("SYRIA_MISSION_SCUDS_END"),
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
		if Group.getByName('oscar-scud-1') then return true end
		ActiveMission['scuds'] = nil
		return false
    end
})

end
--------------------------------------- End of Oscar Scuds ---------------------------------------
-------------------------------------------- Airstrike --------------------------------------------
local airstrike_COOLDOWN = 1800
local enemyStrikeGroups = BuildEnabledTemplateList(
	ColdWarTechEra and {'evt-attackcw'} or {'evt-attack', 'evt-attackcw', 'evt-attack-option 2'},
	RedEnemyStrikePlaneEnabled
)
local modernStrikeGroups = #enemyStrikeGroups > 1 and RedEnemyStrikePlaneEnabled['evt-attackcw'] == true
	and BuildEnabledTemplateList({'evt-attack', 'evt-attack-option 2'}, RedEnemyStrikePlaneEnabled)
local airstrikeGroup = enemyStrikeGroups[1] or 'evt-attack'
local activeAirstrikeGroup = nil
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
if GlobalSettings.pvpEnabled ~= true then
local tacticalAirstrikeEvent = evc:addTacticalAirstrikeEvent(redDirector, mc, {
	pickOptions = airstrikePickOptions,
	groups = enemyStrikeGroups,
	cooldown = airstrike_COOLDOWN,
	currentGroupName = function() return airstrikeGroup end,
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
		airstrikeGroup = groups[math.random(1, #groups)]
		activeAirstrikeGroup = airstrikeGroup
		local spawned = Respawn.SpawnAtPoint(activeAirstrikeGroup, spawnPoint, heading, 5, airstrikeAltitudeFt, nil, true)
		if not spawned then activeAirstrikeGroup = nil end
		return spawned, activeAirstrikeGroup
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
		if activeAirstrikeGroup
			and Group.getByName(activeAirstrikeGroup)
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
		if activeAirstrikeGroup
			and Group.getByName(activeAirstrikeGroup)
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
		if Group.getByName(airstrikeGroup) then return true end
		activeAirstrikeGroup = nil
		ActiveMission['cas'] = nil
		return false
	end
})
end
-------------------------------------------- End of Airstrike -----------------------------------------
------------------------------------------------ Bomber event ---------------------------------------------
if GlobalSettings.pvpEnabled ~= true then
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

end
-------------------------------------------- End of Bomber event ------------------------------------------

------------------------------------------------- Ship event ----------------------------------------------
local Ship_COOLDOWN = 1800
local lastShip_COOLDOWN   = -Ship_COOLDOWN
Group.getByName('evt-shiptercept1'):destroy()
Group.getByName('evt-shiptercept2'):destroy()
Group.getByName('evt-shiptercept3'):destroy()
local shipDieEvent = nil

if GlobalSettings.pvpEnabled ~= true then
evc:addEvent({
  id = 'shiptercept',
  action = function()
    local ships = {'evt-shiptercept1','evt-shiptercept2','evt-shiptercept3'}
    local choice = math.random(1,#ships)
    RespawnGroup(ships[choice])
		RegisterGroupTarget(ships[choice],500,L10N:Get("SYRIA_MISSION_TARGET_DESTROY_CARGO_SHIP"),'shiptercept')
  end,
  canExecute = function()
	if ActiveMission['shiptercept'] then return false end
	if timer.getTime() - lastShip_COOLDOWN < Ship_COOLDOWN then return false end
    if math.random(1, 100) < 70 then return false end
    if bc:getZoneByName('Red Carrier').side ~= 1 then return false end
    if bc:getZoneByName('Bassel Al-Assad').side ~= 1 then return false end
    if Group.getByName('evt-shiptercept1') then return false end
    if Group.getByName('evt-shiptercept2') then return false end
    if Group.getByName('evt-shiptercept3') then return false end
    return true
  end
})
mc:trackMission({
    title = LTGet("SYRIA_MISSION_DESTROY_CARGO_SHIP_TITLE"),
    description = LTGet("SYRIA_MISSION_DESTROY_CARGO_SHIP_DESC"),
    messageStart = LTGet("SYRIA_MISSION_DESTROY_CARGO_SHIP_START"),
    messageEnd =function(T) lastShip_COOLDOWN=timer.getTime() return LT(T):Get("SYRIA_MISSION_DESTROY_CARGO_SHIP_END") end,
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "radio2.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('shiptercept')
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


end
-------------------------------------------- End of Ship event ---------------------------------------------
------------------------------------------------- Cargo event ---------------------------------------------
local Cargo_COOLDOWN = 1800
local lastCargo_COOLDOWN   = -Cargo_COOLDOWN
Group.getByName('evt-cargointercept1'):destroy()
Group.getByName('evt-cargointercept2'):destroy()
Group.getByName('evt-cargointercept3'):destroy()
if GlobalSettings.pvpEnabled ~= true then
evc:addEvent({
	id='cargointercept',
	action = function()
		local planes = {'evt-cargointercept1','evt-cargointercept2','evt-cargointercept3'}
		local choice = math.random(1,#planes)
		RespawnGroup(planes[choice])
		RegisterGroupTarget(planes[choice],500,L10N:Get("SYRIA_MISSION_INTERCEPT_CARGO_TITLE"),'cargointercept')
	end,
	canExecute = function()
		if ActiveMission['cargointercept'] then return false end
		if timer.getTime() - lastCargo_COOLDOWN < Cargo_COOLDOWN then return false end
		if math.random(1,100) < 70 then return false end
		local redCarrier = bc:getZoneByName('Red Carrier')
		if redCarrier.side ~= 1 or (redCarrier.suspended and not redCarrier._idleSuspended) then return false end
		local basselAlAssad = bc:getZoneByName('Bassel Al-Assad')
		if basselAlAssad.side ~= 1 or (basselAlAssad.suspended and not basselAlAssad._idleSuspended) then return false end
		return true
	end
})
mc:trackMission({
    title = LTGet("SYRIA_MISSION_INTERCEPT_CARGO_TITLE"),
    description = LTGet("SYRIA_MISSION_INTERCEPT_CARGO_DESC"),
    messageStart = LTGet("SYRIA_MISSION_INTERCEPT_CARGO_START"),
    messageEnd =function(T) lastCargo_COOLDOWN=timer.getTime() return LT(T):Get("SYRIA_MISSION_INTERCEPT_CARGO_END") end,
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
end
------------------------------------------ End of Cargo event -----------------------------------------
-------------------------------------------- Duhur attack ---------------------------------------------
duhurForce = {
	['Aleppo'] = { 'evt-aleppo-duhur-attack' , 'evt-aleppo-duhur-deploy-1', 'evt-aleppo-duhur-deploy-2', 'evt-aleppo-duhur-deploy-3'},
	['Tabqa'] = { plane=true, 'evt-tabqa-duhur-sead' },
	['November'] = { 'evt-november-duhur-arty', 'evt-november-duhur-arty2' },
	['Hama']            = { plane=true, ColdWarTechEra and 'evt-hama-duhur-cas-coldwar' or 'evt-hama-duhur-cas' },
	['Bassel Al-Assad'] = { plane=true, ColdWarTechEra and 'evt-bassel-duhur-sead-Coldwar' or 'evt-bassel-duhur-sead' },
}
for i,v in pairs(duhurForce) do
	for _,v2 in ipairs(v) do
		Group.getByName(v2):destroy()
	end
end
if GlobalSettings.pvpEnabled ~= true then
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

local duhurAttackEvent = {
	pendingTakeoffs = {},
	id='duhurattack',
	idleAttackIsActive = function()
		return IsGroupActive('evt-duhur-inf1') or IsGroupActive('evt-duhur-inf2') or IsGroupActive('evt-duhur-inf3')
	end,
	action = function(event)
		local sources, target = event._launchSources, event._launchTarget
		event._launchSources, event._launchTarget = nil, nil
		local papa = bc:getZoneByName('Papa')
		local papaCount = Utils.getTableSize(papa.built)
		local firstOwner
		for _, source in ipairs(sources) do
			source.liveGroups, source.papaGroups = {}, {}
			local owner = {side=1, zoneCommander=source.zone}
			owner.idleAttackIsActive = function()
				for _, group in ipairs(source.liveGroups) do if group:isExist() and group:getSize() > 0 then return true end end
				return source.zone.zone == 'Aleppo' and event:idleAttackIsActive() or false
			end
			if not firstOwner then firstOwner = owner else mc:holdIdleAttack(event, owner, target) end
			if papa.side == 2 and papa.active and (not papa.suspended or papa._idleSuspended)
				and (source.zone.zone == 'November' or (source.zone.zone == 'Tabqa' and papaCount == 6)
					or (source.zone.zone == 'Hama' and papaCount == 7)) then
				local papaOwner = {side=1, zoneCommander=source.zone, idleAttackIsActive=function()
					for _, group in ipairs(source.papaGroups) do if group:isExist() and group:getSize() > 0 then return true end end
					return false
				end}
				mc:holdIdleAttack(event, papaOwner, papa)
			end
		end
		return mc:launchIdleAttack(event, firstOwner, target, function()
			local spawned = false
			local now = timer.getTime()
			for _, source in ipairs(sources) do
				if source.zone.side == 1 and (not source.zone.suspended or source.zone._idleSuspended)
					and (not source.groups.plane or not bc:isRunwayPlaneSpawnBlocked(source.zone.zone, now)) then
					for _, name in ipairs(source.groups) do
						local group = RespawnGroup(name)
						if group then
							local native = group:GetDCSObject()
							source.liveGroups[#source.liveGroups+1] = native
							if source.groups.plane then watchEventTakeoff(event.pendingTakeoffs, group, native, source.zone, now) end
							if name == 'evt-november-duhur-arty2' or source.zone.zone == 'Hama' or source.zone.zone == 'Tabqa' then
								source.papaGroups[#source.papaGroups+1] = native
							end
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
		if math.random(1,100) < 60 then return false end

		local targetZone = bc:getZoneByName('Abu al-Duhur')
		if targetZone.side ~= 2 or (targetZone.suspended and not targetZone._idleSuspended) then return false end

		local sources = {}
		for i,v in pairs(duhurForce) do
			local zone = bc:getZoneByName(i)
			if zone.side == 1 and (not zone.suspended or zone._idleSuspended)
				and (not v.plane or not bc:isRunwayPlaneSpawnBlocked(i)) then
				sources[#sources+1] = {zone=zone, groups=v}
			end
			
			for _,v2 in ipairs(v) do
				if Group.getByName(v2) then return false end
			end
		end
		if #sources == 0 then return false end
		event._launchSources, event._launchTarget = sources, targetZone
		return true
	end
}
evc:addEvent(duhurAttackEvent)
mc:trackMission({
    title = LTGet("SYRIA_MISSION_DEFEND_DUHUR_TITLE"),
    idleAttackEvent = duhurAttackEvent,
    description = LTGet("SYRIA_MISSION_DEFEND_DUHUR_DESC"),
    messageStart = LTGet("SYRIA_MISSION_DEFEND_DUHUR_START"),
    messageEnd = LTGet("SYRIA_MISSION_DEFEND_DUHUR_END"),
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
        checkEventTakeoffs(duhurAttackEvent.pendingTakeoffs)
        for i, v in pairs(duhurForce) do
            for _, v2 in ipairs(v) do
                if Group.getByName(v2) then return true end
            end
        end
        return false
    end
})

end
------------------------------------End of Duhur attack --------------------------------------
------------------------------------ Convoy intercept ----------------------------------------
Group.getByName('GroundConvoy1'):destroy()
Group.getByName('GroundConvoy2'):destroy()
Group.getByName('GroundConvoy3'):destroy()
local Convoyintercept = nil
if GlobalSettings.pvpEnabled ~= true then
evc:addEvent({
	id='Convoyintercept',
	StrikeMission = true,
	action = function()
		local convoy = {'GroundConvoy1','GroundConvoy2','GroundConvoy3'}
		local target = {
			GroundConvoy1 = 'GroundConvoyInfantry',
			GroundConvoy2 = 'GroundConvoyInfantry2',
			GroundConvoy3 = 'GroundConvoyInfantry3'
		}
		local name = convoy[math.random(1, #convoy)]
		RespawnGroup(name)
		-- RegisterGroupTarget is done inside the doscript of the convoy groups.
	end,
	canExecute = function()
		if CustomFlags['Convoyintercept'] then return false end
		if ActiveMission['Convoyintercept'] then return false end
		if math.random(1,100) < 50 then return false end
		local pinarbashi = bc:getZoneByName('Pinarbashi')
		if pinarbashi.side ~= 1 or (pinarbashi.suspended and not pinarbashi._idleSuspended) then return false end
		if Group.getByName('GroundConvoy1') then return false end
		if Group.getByName('GroundConvoy2') then return false end
		if Group.getByName('GroundConvoy3') then return false end
		return true
	end
})


mc:trackMission({
    title = LTGet("SYRIA_MISSION_FIND_GENERAL_TITLE"),
    description = LTGet("SYRIA_MISSION_FIND_GENERAL_DESC"),
    messageStart = LTGet("SYRIA_MISSION_FIND_GENERAL_START"),
    messageEnd = LTGet("SYRIA_MISSION_FIND_GENERAL_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "radio1.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('Convoyintercept')
    end,
    isActive = function()
		if CustomFlags['Convoyintercept'] then return false end
		if not ActiveMission['Convoyintercept'] then return false end
        if Group.getByName('GroundConvoy1') then return true end
        if Group.getByName('GroundConvoy2') then return true end
        if Group.getByName('GroundConvoy3') then return true end
        ActiveMission['Convoyintercept'] = nil
        return false
    end
})
end
-------------------------------- End of Convoy intercept -----------------------------

local sceneryList
if GlobalSettings.pvpEnabled ~= true then
sceneryList = {
    ["StrikeTarget"] = {SCENERY:FindByZoneName("StrikeTarget")},
    ["StrikeTarget1"] = {SCENERY:FindByZoneName("StrikeTarget1")},
    ["StrikeTarget2"] = {SCENERY:FindByZoneName("StrikeTarget2")},
    ["StrikeKonya1"] = {SCENERY:FindByZoneName("StrikeKonya1")},
    ["StrikeKonya2"] = {SCENERY:FindByZoneName("StrikeKonya2")},
    ["EnemyHideout"] = {SCENERY:FindByZoneName("EnemyHideout")},
    ["ComTower"] = {SCENERY:FindByZoneName("ComTower")},
    ["ComTower2"] = {SCENERY:FindByZoneName("ComTower2")},
    ["TaftanazWarehouse"] = {SCENERY:FindByZoneName("TaftanazWarehouse")},
    ["SA5Warehouse"] = {SCENERY:FindByZoneName("SA5Warehouse")},
    ["AssadWarehouse"] = {SCENERY:FindByZoneName("AssadWarehouse")},
    ["DavidWarehouse"] = {SCENERY:FindByZoneName("DavidWarehouse")},
    ["SA11WareHouse"] = {SCENERY:FindByZoneName("SA11WareHouse")},
    ["IncirlikWarehouse"] = {SCENERY:FindByZoneName("IncirlikWarehouse")},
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
------------------------------------ custom missions --------------------------------
-------------------------------- Strike the enemy hideout -------------------------

evc:addEvent({
	id = 'EnemyHideout',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['EnemyHideout'][1] or SCENERY:FindByZoneName('EnemyHideout')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "EnemyHideout"),30)
			return
		end
		RegisterScoreTarget('EnemyHideout',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("SYRIA_MISSION_STRIKE_ENEMY_HIDEOUT_TITLE"),p,2,false,false)
			MissionMarks['EnemyHideout'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['EnemyHideout'] then return false end
	if CustomFlags["EnemyHideout"] then return false end
	if bc:getZoneByName('Hatay').side ~= 2 or bc:getZoneByName('Abu al-Duhur').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("SYRIA_MISSION_STRIKE_ENEMY_HIDEOUT_TITLE"),
	description = LTGet("SYRIA_MISSION_STRIKE_ENEMY_HIDEOUT_DESC"),
	messageStart = LTGet("SYRIA_MISSION_STRIKE_ENEMY_HIDEOUT_START"),
	messageEnd = LTGet("SYRIA_MISSION_STRIKE_ENEMY_HIDEOUT_END"),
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
	if CustomFlags["EnemyHideout"] then return false end
	if ActiveMission['EnemyHideout'] then return true end
	return false
	end
})

-------------------------------- Enemy communication tower -------------------------

evc:addEvent({
	id = 'ComTower',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['ComTower'][1] or SCENERY:FindByZoneName('ComTower')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "ComTower"),30)
			return
		end
		RegisterScoreTarget('ComTower',tgt,1000,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("SYRIA_MISSION_STRIKE_COM_TOWER_TITLE"),p,2,false,false)
			MissionMarks['ComTower'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['ComTower'] then return false end
	if CustomFlags["ComTower"] then return false end
	if bc:getZoneByName('Incirlik').side ~= 2 and bc:getZoneByName('Pinarbashi').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("SYRIA_MISSION_STRIKE_COM_TOWER_TITLE"),
	description = LTGet("SYRIA_MISSION_STRIKE_COM_TOWER_DESC"),
	messageStart = LTGet("SYRIA_MISSION_STRIKE_COM_TOWER_START"),
	messageEnd = LTGet("SYRIA_MISSION_STRIKE_COM_TOWER_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('ComTower')
	end,
	isActive = function()
	if CustomFlags["ComTower"] then return false end
	if ActiveMission['ComTower'] then return true end
	return false
	end
})

-------------------------------- Enemy communications relay ------------------------

evc:addEvent({
	id = 'ComTower2',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['ComTower2'][1] or SCENERY:FindByZoneName('ComTower2')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "ComTower2"),30)
			return
		end
		if isRedTemplateEnabled("SA-2") then
			RespawnGroup('Red SAM SA-2 Fixed ComTower2')
		end
		RegisterScoreTarget('ComTower2',tgt,1000,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("SYRIA_MISSION_STRIKE_COM_TOWER_2_TITLE"),p,2,false,false)
			MissionMarks['ComTower2'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['ComTower2'] then return false end
	if CustomFlags["ComTower2"] then return false end
	if bc:getZoneByName('Hatay').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("SYRIA_MISSION_STRIKE_COM_TOWER_2_TITLE"),
	description = function(translator)
		local T = translator or L10N
		local description = T:Get("SYRIA_MISSION_STRIKE_COM_TOWER_2_DESC")
		if isRedTemplateEnabled("SA-2") then
			description = description .. "\n\n" .. T:Get("SYRIA_MISSION_STRIKE_COM_TOWER_2_SAM_WARNING")
		end
		return description
	end,
	messageStart = LTGet("SYRIA_MISSION_STRIKE_COM_TOWER_2_START"),
	messageEnd = LTGet("SYRIA_MISSION_STRIKE_COM_TOWER_2_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('ComTower2')
	end,
	isActive = function()
	if CustomFlags["ComTower2"] then return false end
	if ActiveMission['ComTower2'] then return true end
	return false
	end
})


--------------------------------- TaftanazWarehouse --------------------------------

evc:addEvent({
	id = 'TaftanazWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['TaftanazWarehouse'][1] or SCENERY:FindByZoneName('TaftanazWarehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "TaftanazWarehouse"),30)
			return
		end
		RegisterScoreTarget('TaftanazWarehouse',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"), true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("SYRIA_MISSION_STRIKE_TAFTANAZ_WAREHOUSE_TITLE"),p,2,false,false)
			MissionMarks['TaftanazWarehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['TaftanazWarehouse'] then return false end
	if CustomFlags["TaftanazWarehouse"] then return false end
	local taftanaz = bc:getZoneByName('Taftanaz')
	if taftanaz.side ~= 1 or (taftanaz.suspended and not taftanaz._idleSuspended) then return false end
	if bc:getZoneByName('Hatay').side ~= 2 and bc:getZoneByName('Abu al-Duhur').side ~= 2 and bc:getZoneByName('Bassel Al-Assad').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("SYRIA_MISSION_STRIKE_TAFTANAZ_WAREHOUSE_TITLE"),
	description = LTGet("SYRIA_MISSION_STRIKE_TAFTANAZ_WAREHOUSE_DESC"),
	messageStart = LTGet("SYRIA_MISSION_STRIKE_TAFTANAZ_WAREHOUSE_START"),
	messageEnd = LTGet("SYRIA_MISSION_STRIKE_TAFTANAZ_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('TaftanazWarehouse')
	end,
	isActive = function()
	if CustomFlags["TaftanazWarehouse"] then return false end
	if bc:getZoneByName("Taftanaz").side ~= 1 then return false end
	if ActiveMission['TaftanazWarehouse'] then return true end
	return false
	end
})
---------------------------------- Al Duhur SA-11 Warehouse ---------------------

evc:addEvent({
	id = 'SA11WareHouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['SA11WareHouse'][1] or SCENERY:FindByZoneName('SA11WareHouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "SA11WareHouse"),30)
			return
		end
		RegisterScoreTarget('SA11WareHouse',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("SYRIA_MISSION_STRIKE_ABU_DUHUR_PAPA_WAREHOUSE_MARK"),p,2,false,false)
			MissionMarks['SA11WareHouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['SA11WareHouse'] then return false end
	if CustomFlags["SA11WareHouse"] then return false end
	if bc:getZoneByName('Abu al-Duhur').side ~= 1 or bc:getZoneByName('Papa').side ~= 1 then return false end
	if bc:getZoneByName('Hatay').side ~= 2 and bc:getZoneByName('Tabqa').side ~= 2 and bc:getZoneByName('Bassel Al-Assad').side ~= 2 and bc:getZoneByName('Palmyra').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("SYRIA_MISSION_STRIKE_ABU_DUHUR_PAPA_WAREHOUSE_TITLE"),
	description = LTGet("SYRIA_MISSION_STRIKE_ABU_DUHUR_PAPA_WAREHOUSE_DESC"),
	messageStart = LTGet("SYRIA_MISSION_STRIKE_ABU_DUHUR_PAPA_WAREHOUSE_START"),
	messageEnd = LTGet("SYRIA_MISSION_STRIKE_ABU_DUHUR_PAPA_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('SA11WareHouse')
	end,
	isActive = function()
	if CustomFlags["SA11WareHouse"] then return false end
	if bc:getZoneByName('Abu al-Duhur').side ~= 1 or bc:getZoneByName('Papa').side ~= 1 then return false end
	if ActiveMission['SA11WareHouse'] then return true end
	return false
	end
})
----------------------------------- Incirlik Warehouse -----------------------------
evc:addEvent({
	id = 'IncirlikWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['IncirlikWarehouse'][1] or SCENERY:FindByZoneName('IncirlikWarehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "IncirlikWarehouse"),30)
			return
		end
		RegisterScoreTarget('IncirlikWarehouse',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("SYRIA_MISSION_STRIKE_INCIRLIK_WAREHOUSE_TITLE"),p,2,false,false)
			MissionMarks['IncirlikWarehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['IncirlikWarehouse'] then return false end
	if CustomFlags["IncirlikWarehouse"] then return false end
	if bc:getZoneByName('Incirlik').side ~= 1 or not bc:getZoneByName('Incirlik Defence').active then return false end
	if bc:getZoneByName('Red Carrier').side ~= 2 and bc:getZoneByName('Hatay').side ~= 2 and bc:getZoneByName('Gecitkale').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("SYRIA_MISSION_STRIKE_INCIRLIK_WAREHOUSE_TITLE"),
	description = LTGet("SYRIA_MISSION_STRIKE_INCIRLIK_WAREHOUSE_DESC"),
	messageStart = LTGet("SYRIA_MISSION_STRIKE_INCIRLIK_WAREHOUSE_START"),
	messageEnd = LTGet("SYRIA_MISSION_STRIKE_INCIRLIK_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('IncirlikWarehouse')
	end,
	isActive = function()
	if CustomFlags["IncirlikWarehouse"] then return false end
	if bc:getZoneByName('Incirlik').side ~= 1 or not bc:getZoneByName('Incirlik Defence').active then return false end
	if ActiveMission['IncirlikWarehouse'] then return true end
	return false
	end
})

---------------------------------- Destroy DAM ---------------------------------
evc:addEvent({
	id = 'DamFactory',
	StrikeMission = true,
		action = function()
		local z = zones.dam
		if not z then return end
		RegisterStaticGroup('DamFactories', z, 1000, L10N:Get("SYRIA_MISSION_TARGET_DAM_FACTORIES"), 'DamFactories',true)
	end,
	canExecute = function()
		if ActiveMission['DamFactories'] then return false end
		if CustomFlags['DamFactories'] then return false end
		local dam = bc:getZoneByName('Dam')
		if dam.side ~= 1 or (dam.suspended and not dam._idleSuspended) then return false end
		local abu = bc:getZoneByName('Abu al-Duhur')
		local palmyra = bc:getZoneByName('Palmyra')
		if abu.side ~= 2 and palmyra.side ~= 2 then return false end
		return true
	end,
})

mc:trackMission({
	title = LTGet("SYRIA_MISSION_STRIKE_DAM_FACTORIES_TITLE"),
	description = LTGet("SYRIA_MISSION_STRIKE_DAM_FACTORIES_DESC"),
	messageStart = LTGet("SYRIA_MISSION_STRIKE_DAM_FACTORIES_START"),
	messageEnd = LTGet("SYRIA_MISSION_STRIKE_DAM_FACTORIES_END"),
	startAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
		bc:cancelGroupTargetMission('DamFactories')
	end,
	isActive = function()
		if CustomFlags['DamFactories'] then return false end
		if bc:getZoneByName('Dam').side ~= 1 then return false end
		if ActiveMission['DamFactories'] then return true end
		return false
	end
})

--------------------------------- Refinery --------------------------------
evc:addEvent({
	id = 'RefineryFactory',
	StrikeMission = true,
		action = function()
		local z = zones.refinery
		if not z then return end
		RegisterStaticGroup('RefineryFactories', z, 500, L10N:Get("SYRIA_MISSION_TARGET_REFINERY_FACTORIES"), 'RefineryFactories')
	end,
	canExecute = function()
		if ActiveMission['RefineryFactories'] then return false end
		if CustomFlags['RefineryFactories'] then return false end
		local refinery = bc:getZoneByName('Refinery')
		if refinery.side ~= 1 or (refinery.suspended and not refinery._idleSuspended) then return false end
		local abu = bc:getZoneByName('Abu al-Duhur')
		local palmyra = bc:getZoneByName('Palmyra')
		if abu.side ~= 2 and palmyra.side ~= 2 then return false end
		return true
	end,
})


mc:trackMission({
	title = LTGet("SYRIA_MISSION_STRIKE_REFINERY_FACTORIES_TITLE"),
	description = LTGet("SYRIA_MISSION_STRIKE_REFINERY_FACTORIES_DESC"),
	messageStart = LTGet("SYRIA_MISSION_STRIKE_REFINERY_FACTORIES_START"),
	messageEnd = LTGet("SYRIA_MISSION_STRIKE_REFINERY_FACTORIES_END"),
	startAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
		bc:cancelGroupTargetMission('RefineryFactories')
	end,
	isActive = function()
		if CustomFlags['RefineryFactories'] then return false end
		if bc:getZoneByName('Refinery').side ~= 1 then return false end
		if ActiveMission['RefineryFactories'] then return true end
		return false
	end
})
--------------------------------- SA5Warehouse --------------------------------
evc:addEvent({
	id = 'SA5Warehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['SA5Warehouse'][1] or SCENERY:FindByZoneName('SA5Warehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "SA5Warehouse"),30)
			return
		end
		RegisterScoreTarget('SA5Warehouse',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("SYRIA_MISSION_STRIKE_PALMYRA_SA5_TITLE"),p,2,false,false)
			MissionMarks['SA5Warehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['SA5Warehouse'] then return false end
	if CustomFlags["SA5Warehouse"] then return false end
	local palmyra = bc:getZoneByName('Palmyra')
	if palmyra.side ~= 1 or (palmyra.suspended and not palmyra._idleSuspended) then return false end
	local sa5 = bc:getZoneByName('SA-5')
	if sa5.side ~= 1 or (sa5.suspended and not sa5._idleSuspended) then return false end
	if not anyRegisteredZoneBlue('Abu al-Duhur', 'An Nasiriyah', 'Damascus') then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("SYRIA_MISSION_STRIKE_PALMYRA_SA5_TITLE"),
	description = LTGet("SYRIA_MISSION_STRIKE_PALMYRA_SA5_DESC"),
	messageStart = LTGet("SYRIA_MISSION_STRIKE_PALMYRA_SA5_START"),
	messageEnd = LTGet("SYRIA_MISSION_STRIKE_PALMYRA_SA5_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('SA5Warehouse')
	end,
	isActive = function()
		if CustomFlags["SA5Warehouse"] then return false end
		if bc:getZoneByName('Palmyra').side ~= 1 or bc:getZoneByName('SA-5').side ~= 1 then return false end
		if ActiveMission['SA5Warehouse'] then return true end
		return false
	end
})
------------------------------------- David warehouse --------------------------------
if not RemoveSouthSyria then
evc:addEvent({
	id = 'DavidWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['DavidWarehouse'][1] or SCENERY:FindByZoneName('DavidWarehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "DavidWarehouse"),30)
			return
		end
		RegisterScoreTarget('DavidWarehouse',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("SYRIA_MISSION_STRIKE_RAMAT_DAVID_WAREHOUSE_TITLE"),p,2,false,false)
			MissionMarks['DavidWarehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['DavidWarehouse'] then return false end
	if CustomFlags["DavidWarehouse"] then return false end
	local ramatDavid = bc:getZoneByName('Ramat David')
	if ramatDavid.side ~= 1 or (ramatDavid.suspended and not ramatDavid._idleSuspended) then return false end
	if not bc:getZoneByName('Ramat David Defence').active then return false end
	if bc:getZoneByName('An Nasiriyah').side ~= 2 and bc:getZoneByName('Ben Gurion').side ~= 2 and bc:getZoneByName('Beirut').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("SYRIA_MISSION_STRIKE_RAMAT_DAVID_WAREHOUSE_TITLE"),
	description = LTGet("SYRIA_MISSION_STRIKE_RAMAT_DAVID_WAREHOUSE_DESC"),
	messageStart = LTGet("SYRIA_MISSION_STRIKE_RAMAT_DAVID_WAREHOUSE_START"),
	messageEnd = LTGet("SYRIA_MISSION_STRIKE_RAMAT_DAVID_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('DavidWarehouse')
	end,
	isActive = function()
		if CustomFlags["DavidWarehouse"] then return false end
		if bc:getZoneByName('Ramat David').side ~= 1 or not bc:getZoneByName('Ramat David Defence').active then return false end
		if ActiveMission['DavidWarehouse'] then return true end
		return false
	end
})
end
------------------------------------- AssadWarehouse warehouse --------------------------------
evc:addEvent({
	id = 'AssadWarehouse',
	StrikeMission = true,
	action = function()
		local tgt = sceneryList['AssadWarehouse'][1] or SCENERY:FindByZoneName('AssadWarehouse')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "AssadWarehouse"),30)
			return
		end
		RegisterScoreTarget('AssadWarehouse',tgt,500,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
	local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("SYRIA_MISSION_STRIKE_BASSEL_WAREHOUSE_MARK"),p,2,false,false)
			MissionMarks['AssadWarehouse'] = missionMarkId
		end
	end,
	canExecute = function()
	if ActiveMission['AssadWarehouse'] then return false end
	if CustomFlags["AssadWarehouse"] then return false end
	if bc:getZoneByName('Bassel Al-Assad').side ~= 1 or bc:getZoneByName('Hotel').side ~= 1 then return false end
	if bc:getZoneByName('Rene Mouawad').side ~= 2 and bc:getZoneByName('Hatay').side ~= 2 and bc:getZoneByName('Gecitkale').side ~= 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("SYRIA_MISSION_STRIKE_BASSEL_WAREHOUSE_TITLE"),
	description = LTGet("SYRIA_MISSION_STRIKE_BASSEL_WAREHOUSE_DESC"),
	messageStart = LTGet("SYRIA_MISSION_STRIKE_BASSEL_WAREHOUSE_START"),
	messageEnd = LTGet("SYRIA_MISSION_STRIKE_BASSEL_WAREHOUSE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelScoreTargetMission('AssadWarehouse')
	end,
	isActive = function()
		if CustomFlags["AssadWarehouse"] then return false end
		if bc:getZoneByName('Bassel Al-Assad').side ~= 1 or not bc:getZoneByName('Hotel').active then return false end
		if ActiveMission['AssadWarehouse'] then return true end
		return false
	end
})
-------------------------------- Strike the rebels --------------------------------


end
Group.getByName('StrikeTargetGroup'):destroy()
if GlobalSettings.pvpEnabled ~= true then
evc:addEvent({
	id='StrikeTarget',
	StrikeMission = true,
	action = function()
	RespawnGroup('StrikeTargetGroup')
	RegisterGroupTarget('StrikeTargetGroup',250,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),'StrikeTarget',true)
	end,
	canExecute = function()
		if ActiveMission['StrikeTarget'] then return false end
		if CustomFlags["StrikeTarget"] then return false end
		if Group.getByName('StrikeTargetGroup') then return false end
		local gecitkale =  bc:getZoneByName('Gecitkale')
		local hatay =  bc:getZoneByName('Hatay')
		local bassel =  bc:getZoneByName('Bassel Al-Assad')
		if gecitkale.side ~= 2 and hatay.side ~= 2 and bassel.side ~= 2 then return false end
	return true
end
})
mc:trackMission({
	title = LTGet("SYRIA_MISSION_STRIKE_REBELES_TITLE"),
	description = LTGet("SYRIA_MISSION_STRIKE_REBELES_ADANA_DESC"),
	messageStart = LTGet("SYRIA_MISSION_STRIKE_REBELES_START"),
	messageEnd = LTGet("SYRIA_MISSION_STRIKE_REBELES_END_REWARD"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelGroupTargetMission('StrikeTarget')
	end,
	isActive = function()
	if CustomFlags["StrikeTarget"] then return false end
	if not ActiveMission['StrikeTarget'] then return false end
	if Group.getByName('StrikeTargetGroup') then return true end
	ActiveMission['StrikeTarget'] = nil
	return false
	end,
})

end
Group.getByName('StrikeTargetGroup1'):destroy()
if GlobalSettings.pvpEnabled ~= true then
evc:addEvent({
	id='StrikeTarget1',
	StrikeMission = true,
	action = function()
	RespawnGroup('StrikeTargetGroup1')
	RegisterGroupTarget('StrikeTargetGroup1',250,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),'StrikeTarget1',true)
	end,
	canExecute = function()
		if ActiveMission['StrikeTarget1'] then return false end
		if math.random(1,100) < 70 then return false end
		if Group.getByName('StrikeTargetGroup1') then return false end
		if CustomFlags["StrikeTarget1"] then return false end
		if bc:getZoneByName('Hatay').side ~= 2 and bc:getZoneByName('Palmyra').side ~= 2 and bc:getZoneByName('Bassel Al-Assad').side ~= 2 then return false end	
		return true
	end
})
mc:trackMission({
	title = LTGet("SYRIA_MISSION_STRIKE_REBELES_TITLE"),
	description = LTGet("SYRIA_MISSION_STRIKE_REBELES_ALEPPO_DESC"),
	messageStart = LTGet("SYRIA_MISSION_STRIKE_REBELES_START"),
	messageEnd = LTGet("SYRIA_MISSION_STRIKE_REBELES_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelGroupTargetMission('StrikeTarget1')
	end,
	isActive = function()
	if CustomFlags["StrikeTarget1"] then return false end
	if not ActiveMission['StrikeTarget1'] then return false end
	if Group.getByName('StrikeTargetGroup1') then return true end
	ActiveMission['StrikeTarget1'] = nil
	return false
	end,
})

end
Group.getByName('StrikeTargetGroup2'):destroy()
Group.getByName('StrikeTargetGroup3'):destroy()
Group.getByName('Red SAM SA-3 Fixed Event'):destroy()
if GlobalSettings.pvpEnabled ~= true then
evc:addEvent({
	id='StrikeTarget2',
	StrikeMission = true,
	action = function()
		RespawnGroup('StrikeTargetGroup2')
		RespawnGroup('StrikeTargetGroup3')
		RegisterGroupTarget('StrikeTargetGroup2',750,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),'StrikeTarget2',true)
	end,
	canExecute = function()
		if CustomFlags["StrikeTarget2"] then return false end
		if ActiveMission['StrikeTarget2'] then return false end
		if bc:getZoneByName('Abu al-Duhur').side ~= 2 and bc:getZoneByName('Rene Mouawad').side ~= 2 and bc:getZoneByName('Shayrat').side ~= 2 and bc:getZoneByName('Bassel Al-Assad').side ~= 2 then return false end
		if Group.getByName('StrikeTargetGroup2') then return false end
		
		return true
	end
})

mc:trackMission({
	title = LTGet("SYRIA_MISSION_STRIKE_GENERAL_TITLE"),
	description = LTGet("SYRIA_MISSION_STRIKE_GENERAL_DESC"),
	messageStart = LTGet("SYRIA_MISSION_STRIKE_GENERAL_START"),
	messageEnd = LTGet("SYRIA_MISSION_STRIKE_GENERAL_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelGroupTargetMission('StrikeTarget2')
		if isRedTemplateEnabled("SA-3") then
			RespawnGroup('Red SAM SA-3 Fixed Event')
		end
	end,
	isActive = function()
		if CustomFlags["StrikeTarget2"] then return false end
		if not ActiveMission['StrikeTarget2'] then return false end
		if Group.getByName('StrikeTargetGroup2') then return true end
		ActiveMission['StrikeTarget2'] = nil
		return false
	end
})

-------------------------------- Destroy EWR --------------------------------
if not RemoveSouthSyria then
evc:addEvent({
	id='EWRSouth',
	StrikeMission = true,
	action = function()
		RegisterGroupTarget('Red EWR-south Fixed',1000,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),'EWRSouth',true)
	end,
	canExecute = function()
		if CustomFlags["EWRSouth"] then return false end
		if ActiveMission['EWRSouth'] then return false end
		if not Group.getByName('Red EWR-south Fixed') then return false end 
		if bc:getZoneByName('Beirut').side ~= 2 then return false end
		if bc:getZoneByName('Ben Gurion').side ~= 1 then return false end

		return true
	end
})

mc:trackMission({
	title = LTGet("SYRIA_MISSION_DEEP_STRIKE_EWR_TITLE"),
	description = LTGet("SYRIA_MISSION_DEEP_STRIKE_EWR_SOUTH_DESC"),
	messageStart = LTGet("SYRIA_MISSION_BEHIND_LINES_START"),
	messageEnd = LTGet("SYRIA_MISSION_BEHIND_LINES_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelGroupTargetMission('EWRSouth')
	end,
	isActive = function()
		if CustomFlags["EWRSouth"] then return false end
		if bc:getZoneByName('Beirut').side ~= 2 then return false end
		if ActiveMission['EWRSouth'] then return true end
		return false
	end
})
end

-------------------------------- Destroy EWR 2 --------------------------------
evc:addEvent({
	id='EWRSA5',
	StrikeMission = true,
	action = function()
		RegisterGroupTarget('Red EWR-southeast Fixed',1000,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),'EWRSA5',true)
	end,
	canExecute = function()
		if CustomFlags["EWRSA5"] then return false end
		if ActiveMission['EWRSA5'] then return false end
		if not Group.getByName('Red EWR-southeast Fixed') then return false end 
		if not anyRegisteredZoneBlue('Abu al-Duhur', 'Hama', 'An Nasiriyah') then return false end
		if bc:getZoneByName('SA-5').side ~= 1 then return false end
		return true
	end
})

mc:trackMission({
	title = LTGet("SYRIA_MISSION_DEEP_STRIKE_EWR_TITLE"),
	description = LTGet("SYRIA_MISSION_DEEP_STRIKE_EWR_SA5_DESC"),
	messageStart = LTGet("SYRIA_MISSION_BEHIND_LINES_START"),
	messageEnd = LTGet("SYRIA_MISSION_BEHIND_LINES_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
		bc:cancelGroupTargetMission('EWRSA5')
	end,
	isActive = function()
		if CustomFlags["EWRSA5"] then return false end
		if bc:getZoneByName('Abu al-Duhur').side ~= 2 and bc:getZoneByName('Hama').side ~= 2 then return false end
		if bc:getZoneByName('SA-5').side ~= 1 then return false end
		if ActiveMission['EWRSA5'] then return true end
		return false
	end
})

-------------------------------- Deep strike at Konya --------------------------------
local konyaSamType = nil
local konyaSamGroup = nil
if isRedTemplateEnabled("SA-10") then
	konyaSamType = "SA-10"
	konyaSamGroup = 'Red SAM SA-10 Konya Fixed'
elseif isRedTemplateEnabled("SA-2") then
	konyaSamType = "SA-2"
	konyaSamGroup = 'Red SAM SA-2 Konya Fixed'
end

if konyaSamType then
evc:addEvent({
	id = 'StrikeKonya',
	StrikeMission = true,
	action = function()
		local tgt1 = sceneryList['StrikeKonya1'][1] or SCENERY:FindByZoneName('StrikeKonya1')
		local tgt2 = sceneryList['StrikeKonya2'][1] or SCENERY:FindByZoneName('StrikeKonya2')
		if not tgt1 or not tgt2 then
			if not tgt1 then
				trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "StrikeKonya1"),30)
			end
			if not tgt2 then
				trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "StrikeKonya2"),30)
			end
			return
		end

		RespawnGroup(konyaSamGroup)
		RegisterScoreTarget('StrikeKonya',tgt1,2000,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)
		RegisterScoreTarget('StrikeKonya',tgt2,2000,L10N:Get("SYRIA_MISSION_TARGET_STRIKE_MISSION"),true)

		local marks = {}
		for _, tgt in ipairs({tgt1, tgt2}) do
			local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
			if p then
				missionMarkId = missionMarkId + 1
				trigger.action.markToCoalition(missionMarkId,L10N:Get("SYRIA_MISSION_STRIKE_KONYA_TITLE"),p,2,false,false)
				marks[#marks + 1] = missionMarkId
			end
		end
		MissionMarks['StrikeKonya'] = marks
	end,
	canExecute = function()
		if ActiveMission['StrikeKonya'] then return false end
		if CustomFlags["StrikeKonya"] then return false end
		if bc:getZoneByName('Incirlik').side ~= 2 then return false end
		return true
	end,
})

mc:trackMission({
	title = LTGet("SYRIA_MISSION_STRIKE_KONYA_TITLE"),
	description = function(translator)
		local T = translator or L10N
		return T:Format("SYRIA_MISSION_STRIKE_KONYA_DESC", konyaSamType)
	end,
	messageStart = LTGet("SYRIA_MISSION_STRIKE_KONYA_START"),
	messageEnd = LTGet("SYRIA_MISSION_STRIKE_KONYA_END"),
	startAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "ding.ogg")
		end
	end,
	endAction = function()
		if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
			trigger.action.outSoundForCoalition(2, "cancel.ogg")
		end
		bc:cancelScoreTargetMission('StrikeKonya')
	end,
	isActive = function()
		if CustomFlags["StrikeKonya"] then return false end
		if ActiveMission['StrikeKonya'] then return true end
		return false
	end,
})
end
-------------------------------- Destroy artillery --------------------------------

mc:trackMission({
    title = LTGet("SYRIA_MISSION_ARTY_TITLE"),
    description = LTFormat("SYRIA_MISSION_ARTY_DESC", "Aleppo", "Jirah"),
    messageStart = LTGet("SYRIA_MISSION_ARTY_START"),
    messageEnd = LTGet("SYRIA_MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget(jirahAttackAleppoSurfaceArty,100,L10N:Get("SYRIA_MISSION_ARTY_TITLE"),jirahAttackAleppoSurfaceArty)
    end,
    endAction = function()
		bc:cancelGroupTargetMission(jirahAttackAleppoSurfaceArty, 2)
    end,
    isActive = function()
		if not ActiveMission[jirahAttackAleppoSurfaceArty] then return false end
		if Group.getByName(jirahAttackAleppoSurfaceArty) then return true end
		ActiveMission[jirahAttackAleppoSurfaceArty] = nil
		return false
    end
})

mc:trackMission({
    title = LTGet("SYRIA_MISSION_ARTY_TITLE"),
    description = LTFormat("SYRIA_MISSION_ARTY_DESC", "Durayhim", "Jirah"),
    messageStart = LTGet("SYRIA_MISSION_ARTY_START"),
    messageEnd = LTGet("SYRIA_MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget(jirahAttackDurayhimArty,100,L10N:Get("SYRIA_MISSION_ARTY_TITLE"),jirahAttackDurayhimArty)
    end,
    endAction = function()
		bc:cancelGroupTargetMission(jirahAttackDurayhimArty, 2)
    end,
    isActive = function()
		if not ActiveMission[jirahAttackDurayhimArty] then return false end
		if Group.getByName(jirahAttackDurayhimArty) then return true end
		ActiveMission[jirahAttackDurayhimArty] = nil
		return false
    end
})

mc:trackMission({
    title = LTGet("SYRIA_MISSION_ARTY_TITLE"),
    description = LTFormat("SYRIA_MISSION_ARTY_DESC", "Abu al-Duhur", "November"),
    messageStart = LTGet("SYRIA_MISSION_ARTY_START"),
    messageEnd = LTGet("SYRIA_MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('November-attack-Duhur',100,L10N:Get("SYRIA_MISSION_ARTY_TITLE"),'November-attack-Duhur')
    end,
    endAction = function()
		bc:cancelGroupTargetMission('November-attack-Duhur', 2)
    end,
    isActive = function()
		if not ActiveMission['November-attack-Duhur'] then return false end
		if Group.getByName('November-attack-Duhur') then return true end
		ActiveMission['November-attack-Duhur'] = nil
		return false
    end
})

mc:trackMission({
    title = LTGet("SYRIA_MISSION_ARTY_TITLE"),
    description = LTFormat("SYRIA_MISSION_ARTY_DESC", "India", "November"),
    messageStart = LTGet("SYRIA_MISSION_ARTY_START"),
    messageEnd = LTGet("SYRIA_MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('November-attack-India',100,L10N:Get("SYRIA_MISSION_ARTY_TITLE"),'November-attack-India')
    end,
    endAction = function()
		bc:cancelGroupTargetMission('November-attack-India', 2)
    end,
    isActive = function()
		if not ActiveMission['November-attack-India'] then return false end
		if Group.getByName('November-attack-India') then return true end
		ActiveMission['November-attack-India'] = nil
		return false
    end
})

mc:trackMission({
	title = LTGet("SYRIA_MISSION_ARTY_TITLE"),
	description = LTFormat("SYRIA_MISSION_ARTY_DESC", "Hama", "November"),
	messageStart = LTGet("SYRIA_MISSION_ARTY_START"),
	messageEnd = LTGet("SYRIA_MISSION_ARTY_END"),
	startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('November-attack-Hama',100,L10N:Get("SYRIA_MISSION_ARTY_TITLE"),'November-attack-Hama')
    end,
    endAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "cancel.ogg")
        end
		bc:cancelGroupTargetMission('November-attack-Hama', 2)
    end,
	isActive = function()
		if not ActiveMission['November-attack-Hama'] then return false end
		if Group.getByName('November-attack-Hama') then return true end
		ActiveMission['November-attack-Hama'] = nil
		return false
	end
})

end
------------------------------------ End of custom missions --------------------------------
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

-- National Dead descriptors.
if GlobalSettings.pvpEnabled == true then
	mc:registerDeadMissions(coalition.side.RED)
	mc:registerDeadMissions(coalition.side.BLUE)
else
mc:registerDeadMissions()
end
-- End national dead descriptors.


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
    title = function(T) return LT(T):Get("MISSION_CAP_TITLE") end,
    description = function(T)
		local Tr = LT(T)
        if not next(capKillsByPlayer) then
            return Tr:Format("MISSION_CAP_DESCRIPTION_EMPTY", capTargetPlanes)
        else
            local scoreboard = Tr:Get("MISSION_CAP_SCOREBOARD_HEADER")
            for playerName, kills in pairs(capKillsByPlayer) do
                scoreboard = scoreboard .. string.format("%s: %d\n", playerName, kills)
            end
            return Tr:Format("MISSION_CAP_DESCRIPTION_WITH_SCORE", capTargetPlanes, scoreboard)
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



end
-- End national cap descriptors.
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
--                    End of CAS MISSION                           --
---------------------------------------------------------------------

---------------------------------------------------------------------
--                         RECON MISSION                           --
-- National Recon descriptors.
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
-- End national recon descriptors.
--                    End of RECON MISSION                         --
---------------------------------------------------------------------

---------------------------------------------------------------------
--                     		ESCORT MISSION                         --

function generateEscortMission(zoneName, groupName, groupID, group, mission)
    if GlobalSettings.pvpEnabled == true then return false end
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
		trigger.action.outTextForGroup(groupID, T:Format("SYRIA_ESCORT_ACTIVE_PENDING", mission.zone, mission.TargetZone), 30)
        return
    end
	if mc.missionFlags[zoneName] then
			trigger.action.outSoundForGroup(groupID, "ding.ogg")
			trigger.action.outTextForGroup(groupID, T:Format("SYRIA_ESCORT_SPECIAL_AVAILABLE", mission.zone, mission.TargetZone), 30)
		return
	end

    mc:trackMission({
        MainTitle = function(T) return LT(T):Get("MISSION_ESCORT_TITLE") end,
        title = function(T) return LT(T):Get("MISSION_ESCORT_TITLE") end,
		titleBefore = function(self)
			self.notified = true
			trigger.action.outSoundForGroup(groupID, "ding.ogg")
			trigger.action.outTextForGroup(groupID, T:Format("SYRIA_ESCORT_SPECIAL_AVAILABLE", mission.zone, mission.TargetZone), 30)
		 end,
        description = function(T) return LT(T):Format("SYRIA_ESCORT_DESC", mission.TargetZone) end,
        isEscortMission = true,
        accept = false,
        missionGroup = mission.missionGroup,
        zoneName = zoneName,
        messageStart = function(T) return LT(T):Format("SYRIA_ESCORT_START", mission.TargetZone) end,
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
-- End national runway descriptors.
--                      END OF RUN WAY STRIKE MISSION              --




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
	if not hadThirdAttack then
		local thirdAttackDemand = blueDirector:hasBlueThirdAttackDemand(timer.getAbsTime())
		if thirdAttackDemand then
			generateAttackMission(thirdAttackDemand)
		end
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


buildingCache = buildingCache or {}
for _, z in ipairs(bc:getZones()) do
	local c = CustomZone:getByName(z.zone)
	if c then c:getZoneBuildings() end
end

--configure zone messages 


airbaseStatics = {
    ["FOB HOTEL"] = {"FarpHotelammo", "Farphotelfuel", "Farphoteltent1", "Farphoteltent2", "Farphoteltent3", "Farphoteltent4", "Farphotelcommand", "Farphotelwind"},
    ["FOB LIMA"] = {"Farplimaammo", "Farplimafuel", "Farplimatent1", "Farplimatent2", "Farplimatent3", "Farplimatent4", "Farplimatent5", "Farplimatent6", "Farplimatent7", "Farplimacommand", "Farplimawind"},
    ["FOB INDIA"] = {"Fobindiaammo", "Fobindiafuel", "Fobindiatent1", "Fobindiatent2", "Fobindiatent3", "Fobindiatent4", "Fobindiacommand", "Fobindiawind"},
    ["FOB MIKE"] = {"FobMikeAmmo", "FobMikeFuel", "FobMiketent1", "FobMiketent2", "FobMiketent3", "FobMiketent4", "FobMiketent5", "FobMiketent6", "FobMiketent7", 
	"FobMiketent8", "FobMiketent9", "FobMikeTower1", "FobMikeTower2", "FobMikeTower3", "FobMikeTower4", "FobMikeHelo1", "FobMikeHelo2", "FobMikeHelo3", "FobMikeHelo4", 
	"FobMikeWind", "FobMikeGenerator"},
	["FOB Military Base"] = {"Millbaseammo", "Millbasefuel", "Millbasetent1", "Millbasetent2", "Millbasetent3", "Millbasetent4", "Millbasetentcommand", "Millbasetentwind"},
	["FOB POLIS"] = {"fobtowerammo", "fobtowerfuel", "fobtowertent1", "fobtowertent2", "fobtowertent3", "fobtowertent4", "fobtowercommand", "fobtowerwind"},
	["FOB FOXTROT"] = {"fobfoxtrotammo", "fobfoxtrotfuel", "fobfoxtrottent1", "fobfoxtrottent2", "fobfoxtrottent3", "fobfoxtrottent4", "fobfoxtrotcommand", "fobfoxtrotwind"},
	["FOB JULIETT"] = {"fobjuliettammo", "fobjuliettfuel", "fobjulietttent1", "fobjulietttent2", "fobjulietttent3", "fobjulietttent4", "fobjuliettcommand", "fobjuliettwind"},
	["FOB KARAVOSTASI"] = {"FOBKARAVOSTASIAmmo", "FOBKARAVOSTASIFuel", "FOBKARAVOSTASItent1", "FOBKARAVOSTASItent2", "FOBKARAVOSTASItent3", "FOBKARAVOSTASItent4", "FOBKARAVOSTAScommand", "FOBKARAVOSTASWind"},
	
}


env.info("Mission Setup : is completed!")
