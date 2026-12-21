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

-----------------------------begin upgrade (this is what determines what spawns at each target location)---------------------------
upgrades = {
	airfieldStart = {
		blue = {'Blue Armor Modern', { n = 'Blue SAM NASAMS', p = true }, 'Blue SAM PATRIOT'},
		red = {}
	},
    airfield = {
        blue = { "blueInfantry", "Blue SAM SHORAD Avenger", "Blue SAM HAWK", "Blue Armor Modern"},
        red = { "Enemy ground forces","Red SAM AAA", "Red Armour Group", "Red Armour Group 2", "Red SAM SA-3", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15", "Red Arty 2"}
    },
    airfield2 = {
        blue = { "blueInfantry", "blueInfantry", "Blue SAM HAWK", "Blue Armor Modern"},
        red = { "Enemy ground forces","Red SAM AAA", "Red Armour Group", "Red Armour Group 2", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15", "Red SAM SHORAD Tor M2"}
    },
    airfield3 = {
        blue = { "blueInfantry", "Blue SAM SHORAD Avenger", "Blue SAM HAWK", "Blue Armor Modern"},
        red = { "Enemy ground forces","Red SAM AAA", "Red Armour Group", "Red Armour Group 2",  "Red SAM SA-6", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15",  "Red SAM SHORAD Pantsir S1"}
    },
    farp = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM SHORAD Avenger"},
        red = { "Enemy ground forces", "Red SAM AAA", "Red SAM SHORAD SA-19", "Red Armour Group 2", "Red Armour Group", "Red SAM AAA 3" , "Red Arty 1"}
    },
    checkpoints1 = {
        blue = { "Blue Armor Modern", "Blue SAM SHORAD Avenger"},
        red = { "Enemy ground forces", "Red SAM AAA 4", "Red SAM SHORAD SA-19", "Red Armour Group", "Red SAM AAA 3" , "Red Arty 2"}
    },
    checkpoints2 = {
        blue = { "Blue Armor Modern", "Blue SAM SHORAD Avenger"},
        red = { "Enemy ground forces", "Enemy ground forces", "Red SAM SHORAD SA-13", "Red SAM AAA 3", "Red SAM AAA 4" , "Red Arty 3"}
    },
    checkpoints3 = {
        blue = { "Blue Armor Modern", "Blue SAM SHORAD Avenger"},
        red = { "Enemy ground forces", "Red SAM AAA", "Red SAM SHORAD SA-8", "Red SAM SHORAD SA-19", "Red SAM AAA 2", "Red Arty 1"}
    },
    checkpoints4 = {
        blue = { "Blue Armor Modern", "Blue SAM SHORAD Avenger"},
        red = { "Enemy ground forces", "Red SAM AAA", "Red SAM SHORAD SA-15", "Red SAM AAA 2", "Enemy ground forces"}
    },
    checkpoints5 = {
        blue = { "Blue Armor Modern", "blueInfantry"},
        red = { "Enemy ground forces", "Red SAM AAA", "Enemy ground forces", "Red SAM AAA 2" , "Red Arty 3"}
    },
    checkpoints6 = {
        blue = { "Blue Armor Modern", "blueInfantry"},
        red = { "Enemy ground forces", "Red SAM SHORAD SA-13", "Red SAM AAA 2", "Red SAM AAA" , "Red Arty 2"}
    },
    farp2 = {
        blue = { "blueInfantry", "Blue Armor Modern", "Blue SAM SHORAD Avenger"},
        red = { "Red SAM SHORAD SA-8","Red SAM AAA", "Red Armour Group", "Red SAM SHORAD SA-19", "Red Armour Group 2", "Red SAM SHORAD SA-19","Red SAM SHORAD SA-15", "Red Arty 2"}
    },
    farp3 = {
        blue = { "blueInfantry","blueInfantry", "Blue Armor Modern", "Blue SAM HAWK"},
        red = { "Enemy ground forces","Red SAM AAA", "Red Armour Group","Red SAM SHORAD SA-19", "Red SAM SHORAD SA-19","Red SAM AAA 3", "Red SAM AAA 4", "Red Armour Group 2", "Red SAM SHORAD SA-15", "Red SAM SHORAD SA-15"}
    },
	HiddenSam1 = {
		blue = {},
		red = {'Red SAM SA-6', "Red SAM AAA", "Red SAM AAA",}
	},
	HiddenSam2 = {
		blue = {},
		red = {"Red SAM SHORAD SA-19", "Red SAM SHORAD SA-8",}
	},
	HiddenSam3 = {
		blue = {},
		red = {'Red SAM SA-3', 'Red SAM SHORAD SA-8', "Red SAM AAA", }
	},
	HiddenSam4 = {
		blue = {},
		red = {"Red SAM AAA", "Red SAM AAA 3", "Enemy ground forces",}
	},
	EWRMantisNet = {
		blue = {},
		red = {'Red EWR Camp Bastion Fixed', 'Red EWR Nimroz Fixed', 'Red EWR Jamsheed Fixed', 'Red EWR Chaghcharan Fixed', 'Red EWR Bagram Fixed','Red EWR Sharana Fixed','Red EWR Farah Fixed'}
	},
    convoy = {
        blue = { "blueInfantry" },
        red = { "Enemy ground forces","Red SAM AAA", "Red Armour Group 2", "Red SAM SHORAD SA-19", "Red SAM SHORAD SA-19","Red Armour Group", "Red SAM SHORAD SA-8" }
    },
	samfixedalpha = {
		blue = {},
		red = { 'Red Armour Group', 'Red SAM SA-6', 'Red Armour Group 2', 'Red SAM SHORAD SA-19', 'Red SAM SHORAD Pantsir S1',  'Red SAM SHORAD SA-15', 'Red SAM SA-10'}
	},
	samfixedbravo = {
		blue = {},
		red = { 'Red Armour Group', 'Red SAM SA-6', 'Red Armour Group 2', 'Red SAM SHORAD Tor M2', 'Red SAM SHORAD SA-15', 'Red SAM SA-10' }
	},
	samfixedcharlie = {
		blue = {},
		red = { 'Red Armour Group', 'Red SAM SA-6', 'Red Armour Group 2', 'Red SAM SHORAD Tor M2', 'Red SAM SHORAD SA-15', 'Red SAM SHORAD SA-15', 'Red SAM SA-10' }
	},
	samfixeddelta = {
		blue = {},
		red = { 'Red Armour Group', 'Red SAM SA-6', 'Red Armour Group 2',  'Red SAM SHORAD SA-15', 'Red SAM SHORAD Pantsir S1',  'Red SAM SHORAD SA-15',  'Red SAM SA-10' }
	},	
	samjamsheed = {
		blue = {},
		red = {  'Red SAM Manpad Jamsheed IsNotShown-1',  'Red SAM Manpad Jamsheed IsNotShown-2', 'Red SAM Manpad Jamsheed IsNotShown-3', 'Red SAM manpad Jamsheed IsNotShown-4', 'Red SAM manpad Jamsheed IsNotShown-5','Red SAM manpad Jamsheed IsNotShown-6', 'Red SAM AAA Jamsheed IsNotShown', 'Red SAM AAA Jamsheed IsNotKnown-2' }
	},
	hidden2Group = {
		blue = {},
		red = {'hiddenground-Map-Template1', 'hiddenground-Map-Template2', 'hiddenground-Map-Template1', 'hiddenground-Map-Template2', 'hiddenground-Map-Template1', 'hiddenground-Map-Template2', 'hiddenground-Map-Template1', 'hiddenground-Map-Template2',
				'hiddenground-Map-Template1', 'hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2'
			,'hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1'}
	},
	hidden3Group = {
		blue = {},
		red = {'hiddenground-Map-Template1', 'hiddenground-Map-Template2', 'hiddenground-Map-Template1', 'hiddenground-Map-Template2', 'hiddenground-Map-Template1', 'hiddenground-Map-Template2', 'hiddenground-Map-Template1', 'hiddenground-Map-Template2',
				'hiddenground-Map-Template1', 'hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2'
			,'hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1'}
	},
	hidden4Group = {
		blue = {},
		red = {'hiddenground-Map-Template1', 'hiddenground-Map-Template2', 'hiddenground-Map-Template1', 'hiddenground-Map-Template2', 'hiddenground-Map-Template1', 'hiddenground-Map-Template2', 'hiddenground-Map-Template1', 'hiddenground-Map-Template2',
				'hiddenground-Map-Template1', 'hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1','hiddenground-Map-Template2'
			,'hiddenground-Map-Template1','hiddenground-Map-Template2','hiddenground-Map-Template1'}
	},
	
}

------------------------------------end upgrades section------------------------------------------
--------------------------------begin flavor section (this is what gives a hint or description of the zone to the player)-----------------------------------
flavor = {
    kandahar           	  = L10N:Format("AF_FLAVOR_KANDAHAR", 1),
    alpha              	  = L10N:Format("AF_FLAVOR_ALPHA", 2),
    bost               	  = L10N:Format("AF_FLAVOR_BOST", 3),
    campbastion        	  = L10N:Format("AF_FLAVOR_CAMP_BASTION", 4),
    dwyer              	  = L10N:Format("AF_FLAVOR_DWYER", 5),
    nimroz             	  = L10N:Format("AF_FLAVOR_NIMROZ", 6),
    farah              	  = L10N:Format("AF_FLAVOR_FARAH", 7),
    shindand           	  = L10N:Format("AF_FLAVOR_SHINDAND", 8),
    herat              	  = L10N:Format("AF_FLAVOR_HERAT", 9),
    qalainaw           	  = L10N:Format("AF_FLAVOR_QALA_I_NAW", 10),
    maymanazahiraddin  	  = L10N:Format("AF_FLAVOR_MAYMANA_ZAHIRADDIN", 11),
    chaghcharan        	  = L10N:Format("AF_FLAVOR_CHAGHCHARAN", 12),
    bamyan             	  = L10N:Format("AF_FLAVOR_BAMYAN", 13),
    bagram             	  = L10N:Format("AF_FLAVOR_BAGRAM", 14),
    kabul              	  = L10N:Format("AF_FLAVOR_KABUL", 15),
    checkpointkabulw   	  = L10N:Format("AF_FLAVOR_CHECKPOINT_KABUL_W", 16),
    kabulsouth         	  = L10N:Format("AF_FLAVOR_CHECKPOINT_KABUL_S", 17),
    checkpointkabule   	  = L10N:Format("AF_FLAVOR_CHECKPOINT_KABUL_E", 18),
    fobkunar           	  = L10N:Format("AF_FLAVOR_FOB_KUNAR", 19),
    jalalabad          	  = L10N:Format("AF_FLAVOR_JALALABAD", 20),
    gardez             	  = L10N:Format("AF_FLAVOR_GARDEZ", 21),
    delta              	  = L10N:Format("AF_FLAVOR_CHECKPOINT_DELTA", 22),
    ghazniheliport     	  = L10N:Format("AF_FLAVOR_GHAZNI_HELIPORT", 23),
    sharana            	  = L10N:Format("AF_FLAVOR_SHARANA", 24),
    charlie            	  = L10N:Format("AF_FLAVOR_CHECKPOINT_CHARLIE", 25),
    bravo              	  = L10N:Format("AF_FLAVOR_CHECKPOINT_BRAVO", 26),
    tarinkot           	  = L10N:Format("AF_FLAVOR_TARINKOT", 27),
    insurgentqalat        = L10N:Get("AF_FLAVOR_INSURGENT_QALAT"),
    insurgentdelaram      = L10N:Get("AF_FLAVOR_INSURGENT_DELARAM"),
    insurgentchimozay     = L10N:Get("AF_FLAVOR_INSURGENT_CHIMOZAY"),
    insurgentnili         = L10N:Get("AF_FLAVOR_INSURGENT_NILI"),
    insurgentalpha        = L10N:Get("AF_FLAVOR_INSURGENT_ALPHA"),
    insurgentqarabagh     = L10N:Get("AF_FLAVOR_INSURGENT_QARABAGH"),
    insurgentasadabad     = L10N:Get("AF_FLAVOR_INSURGENT_ASADABAD"),
    insurgentkunar        = L10N:Get("AF_FLAVOR_INSURGENT_KUNAR"),
    insurgentsarobi       = L10N:Get("AF_FLAVOR_INSURGENT_SAROBI"),
    insurgentmountain     = L10N:Get("AF_FLAVOR_INSURGENT_MOUNTAIN"),
	faridbasharat   	  = L10N:Get("AF_FLAVOR_FOB_FARID_BASHARAT"),
	ahmadshahmassoud 	  = L10N:Get("AF_FLAVOR_FOB_AHMAD_SHAH_MASSOUD"),
	ismailkhan    		  = L10N:Get("AF_FLAVOR_FOB_ISMAIL_KHAN"),
	hamidkarzai   		  = L10N:Get("AF_FLAVOR_FOB_HAMID_KARZAI"),
	javidbasharat 		  = L10N:Get("AF_FLAVOR_FOB_JAVID_BASHARAT"),
	shank         		  = L10N:Get("AF_FLAVOR_FOB_SHANK"),
	lagman        		  = L10N:Get("AF_FLAVOR_FOB_LAGMAN"),
	bostick       		  = L10N:Get("AF_FLAVOR_FOB_BOSTICK"),
	delaram        		  = L10N:Get("AF_FLAVOR_FOB_DELARAM"),
	jamsheed       		  = L10N:Get("AF_FLAVOR_FOB_JAMSHEED"),
	fenty        		  = L10N:Get("AF_FLAVOR_FOB_FENTY"),
	samalpha			  = L10N:Get("AF_FLAVOR_SAM_ALPHA"),
	sambravo			  = L10N:Get("AF_FLAVOR_SAM_BRAVO"),
	samcharlie			  = L10N:Get("AF_FLAVOR_SAM_CHARLIE"),
	--samdelta			  = L10N:Get("AF_FLAVOR_SAM_DELTA"),
	samjamsheed			  = L10N:Get("AF_FLAVOR_SAM_JAMSHEED"),
	urgoon				  = L10N:Get("AF_FLAVOR_URGOON"),
	khost				  = L10N:Get("AF_FLAVOR_KHOST"),
	hidden				  = L10N:Get("AF_FLAVOR_HIDDEN"),

}
-----------------------------------end flavor section------------------------------------------
---------------------------begin waypoint list (this is what gives each waypoint a number on the map)-------------------------
WaypointList = {
    Kandahar                   		   = ' (1)',
    ["Checkpoint Alpha"]       		   = ' (2)',
    Bost                       		   = ' (3)',
    ["Camp Bastion"]           		   = ' (4)',
    Dwyer                      		   = ' (5)',
    Nimroz                     		   = ' (6)',
    Farah                      		   = ' (7)',
    Shindand                   		   = ' (8)',
    Herat                      		   = ' (9)',
    ["Qala i Naw"]                     = ' (10)',
    ["Maymana Zahiraddin Faryabi"]     = ' (11)',
    Chaghcharan                 	   = ' (12)',
    Bamyan                      	   = ' (13)',
    Bagram                      	   = ' (14)',
    Kabul                       	   = ' (15)',
    ["Checkpoint Kabul W"]      	   = ' (16)',
    ["Checkpoint Kabul S"]  	       = ' (17)',
    ["Checkpoint Kabul E"]      	   = ' (18)',
    ["FOB Kunar"]               	   = ' (19)',
    Jalalabad                   	   = ' (20)',
    Gardez                      	   = ' (21)',
    ["Checkpoint Delta"]        	   = ' (22)',
    ["Ghazni Heliport"]         	   = ' (23)',
    Sharana                     	   = ' (24)',
    ["Checkpoint Charlie"]      	   = ' (25)',
    ["Checkpoint Bravo"]        	   = ' (26)',
    Tarinkot                    	   = ' (27)',
}
-----------------end waypoint number section------------------------------------------

---------------------------begin coldwar swap section---------------------------------
FootholdSaveBaseName = (Era == 'Vietnam') and 'foothold_afghanistan_Vietnam' or ((Era == 'Coldwar') and 'foothold_afghanistan_Coldwar' or 'foothold_afghanistan')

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
----------------------end coldwar swap section-----------------------


supplyZones = {
	'Bamyan',
    'Bagram',
    'Kabul',
    'Kandahar',
    'Herat',
    'Shindand',
    'Farah',
    'Nimroz',
    'Bost',
    'Camp Bastion',
    'Dwyer',
    'Gardez',
    'Jalalabad',
    'Ghazni Heliport',
    'Sharana',
    'Tarinkot',
    'Qala i Naw',
    'Maymana Zahiraddin Faryabi',
    'Chaghcharan',
    'FOB Kunar',
    'Checkpoint Alpha',
    'Checkpoint Bravo',
    'Checkpoint Charlie',
    'Checkpoint Delta',
    'Checkpoint Kabul W',
    'Checkpoint Kabul S',
    'Checkpoint Kabul E',
    'FOB-Jamsheed',  
    'FOB-Bostick',  
    'FOB-Lagman',  
    'FOB-Shank',  
    'FOB-Javid Basharat',  
    'FOB-Hamid Karzai',  
    'FOB-Ismail Khan',  
	'FOB-Ahmad Shah Massoud',  
    'FOB-Farid Basharat',  
	'FOB-Delaram',  
	'FOB-Fenty',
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
------------------------begin coldwar swaps (this section swaps fixed assets for coldwar)-----------------------------
if ColdWarTechEra then
	deepSwap(upgrades,cwSwap)
end

if Era == 'Vietnam' then
	deepSwap(upgrades,vnSwap)
end


---------------------------end coldwar fixed swaps -----------------------------------------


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
	"Red Arty 4",
	"Red Arty 5",
	"Red Arty 6",
	"Red Arty 7",
	"Red Arty 8",

	-- Arty
	"Red Arty",
	"Red Arty 2",
	"Red Arty 3",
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
	-- "Blue SAM SHORAD Avenger",
	"Blue SAM HAWK",
	"Blue SAM NASAMS",
	"Blue SAM SHORAD Avenger",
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
	medium = { sam = {0,1}, shorad = {0,3}, aaa = {0,3}, ground = {0,3}, armor = {0,3}, arty = {0,3}, total = {5,9}, flakChance = 15, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 40, ["Red SAM SHORAD Tor M2"] = 40 } },
	mediumbig = { sam = {0,1}, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 30, flakSecondChance = 5, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 50, ["Red SAM SHORAD Tor M2"] = 50 } },
	big = { sam = {0,1}, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 35, flakSecondChance = 8, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
	bignosam = { sam = 0, shorad = {0,4}, aaa = {0,3}, ground = {0,3}, armor = {0,4}, arty = {0,3}, total = {5,10}, flakChance = 35, flakSecondChance = 8, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 70, ["Red SAM SHORAD Tor M2"] = 70 } },
	extrabig = { sam = {1,2}, shorad = {0,5}, aaa = {0,4}, ground = {0,4}, armor = {0,4}, arty = {0,4}, total = {7,12}, flakChance = 50, flakSecondChance = 20, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 100, ["Red SAM SHORAD Tor M2"] = 100 } },
	sam = { sam = 1, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {5,5}, flakChance = 10, flakSecondChance = 0, flakMax = 1 },
	sam2 = { sam = 1, shorad = {1,2}, aaa = {1,2}, ground = 0, armor = {0,1}, arty = 0, total = {5,6}, flakChance = 10, flakSecondChance = 0, flakMax = 1, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 30, ["Red SAM SHORAD Tor M2"] = 30 } },
	samspecial = { sam = 3, shorad = {1,3}, aaa = {1,2}, ground = 0, armor = 0, arty = 0, total = {6,8}, flakChance = 25, flakSecondChance = 8, flakMax = 2, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 100, ["Red SAM SHORAD Tor M2"] = 100 } },
	insurgent = { sam = 0, shorad = {1,3}, aaa = {1,2}, ground = {1,2}, armor = 0, arty = 0, total = {6,7}, flakChance = 0, flakSecondChance = 0, flakMax = 0, RandomRedPickKeepChance = { ["Red SAM SHORAD Pantsir S1"] = 0, ["Red SAM SHORAD Tor M2"] = 0 } },
}

RandomUpgradeTemplatesBlue = {
	small = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = 2 },
	smallmedium = { sam = 0, ground = {0,1}, armor = {1,2}, aaa = {0,1}, shorad = {0,1}, total = 2 },
	medium = { sam = 0, ground = {0,1}, armor = {0,1}, aaa = {0,1}, shorad = {0,1}, total = {2,3} },
	mediumbig = { sam = 0, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {2,3} },
	big = { sam = {0,1}, ground = {0,1}, armor = {1,2}, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
	extrabig = { sam = {0,1}, ground = {0,1}, armor = {1,2}, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
	bignosam = { sam = 0, ground = {0,1}, armor = {1,2}, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
	sam = { sam = {0,1}, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
	sam2 = { sam = {0,1}, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {3,4} },
	samspecial = { sam = {0,1}, ground = {0,1}, armor = 1, aaa = {0,1}, shorad = {0,1}, total = {4,4} },
    insurgent = { sam = 0, shorad = {1,3}, aaa = {1,2}, ground = {1,2}, armor = 0, arty = 0, total = {4,4} },
}

RandomGroundGroups = true
RandomBlueGroups = true
AllowScriptedSupplies = AllowScriptedSupplies ~= false

bc = BattleCommander:new(filepath, 10, 60)

-- BEGIN MEASURED SUBZONE ROADS
bc.subZoneRoads = {
    ["Bagram"] = {
        [1] = { [7] = 1, [8] = 3, [9] = 3, [10] = 1, [12] = 3 },
        [2] = { [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [3] = { [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [11] = 1, [12] = 3 },
        [4] = { [2] = 3, [3] = 3, [6] = 3, [9] = 3 },
        [5] = { [2] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [12] = 3 },
        [6] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [12] = 3 },
        [7] = { [1] = 1, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [12] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 1, [12] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [11] = 3, [12] = 3 },
        [10] = { [1] = 1, [7] = 3, [8] = 3, [12] = 3 },
        [11] = { [2] = 3, [3] = 1, [8] = 1, [9] = 3, [12] = 3 },
        [12] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
    },
    ["Bamyan"] = {
        [1] = { [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 1 },
        [2] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3 },
        [4] = { [1] = 3, [2] = 3, [5] = 3, [6] = 3, [10] = 3, [12] = 3 },
        [5] = { [1] = 3, [2] = 3, [4] = 3, [6] = 3, [7] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [6] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 1, [11] = 3, [12] = 3 },
        [7] = { [1] = 3, [2] = 3, [5] = 1, [6] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [8] = { [1] = 3, [6] = 3, [12] = 3 },
        [9] = { [1] = 3, [2] = 3, [6] = 3, [10] = 1, [12] = 3 },
        [10] = { [4] = 3, [5] = 3, [7] = 3, [9] = 1, [11] = 3, [12] = 3 },
        [11] = { [1] = 3, [5] = 3, [6] = 3, [7] = 3, [10] = 3, [12] = 3 },
        [12] = { [1] = 1, [2] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
    },
    ["Bost"] = {
        [1] = { [4] = 1, [7] = 1, [8] = 3, [9] = 3, [10] = 3 },
        [2] = { [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [3] = { [1] = 1, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [4] = { [1] = 1, [2] = 3, [3] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [5] = { [3] = 3, [4] = 1, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [6] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [7] = { [1] = 1, [2] = 3, [3] = 3, [5] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [10] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [12] = 3 },
        [11] = { [2] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
        [12] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
    },
    ["Camp Bastion"] = {
        [1] = { [3] = 1, [4] = 3, [5] = 3, [6] = 3, [8] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [2] = { [3] = 3, [4] = 1 },
        [3] = { [1] = 1, [2] = 3 },
        [4] = { [1] = 3, [2] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [5] = { [1] = 3, [4] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [6] = { [1] = 3, [4] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [7] = { [4] = 3, [5] = 3, [6] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [8] = { [1] = 1, [4] = 3, [5] = 3, [6] = 3, [10] = 1, [11] = 3, [12] = 3 },
        [9] = { [4] = 1, [5] = 3, [6] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [10] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [12] = 1 },
        [11] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [12] = 1 },
        [12] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 1, [11] = 1 },
    },
    ["Chaghcharan"] = {
        [1] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3 },
        [2] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 1, [6] = 3, [11] = 3, [12] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 1, [5] = 1, [6] = 3, [10] = 1, [11] = 3, [12] = 3 },
        [5] = { [1] = 3, [2] = 3, [4] = 1, [6] = 3, [7] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [7] = { [5] = 3, [6] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3 },
        [8] = { [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [9] = { [5] = 1, [6] = 3, [7] = 1, [8] = 3, [10] = 3, [11] = 3 },
        [10] = { [4] = 1, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3 },
        [11] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [12] = 3 },
        [12] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3, [11] = 3 },
    },
    ["Checkpoint Alpha"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 1 },
        [2] = { [1] = 3, [3] = 3, [4] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3 },
        [4] = { [1] = 1, [2] = 3, [3] = 3 },
    },
    ["Checkpoint Bravo"] = {
        [1] = { [4] = 1, [5] = 3, [6] = 1 },
        [2] = { [3] = 3, [5] = 1, [6] = 1 },
        [3] = { [2] = 3, [4] = 1 },
        [4] = { [1] = 1, [3] = 1 },
        [5] = { [1] = 3, [2] = 1 },
        [6] = { [1] = 1, [2] = 1 },
    },
    ["Checkpoint Charlie"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [2] = { [1] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [10] = 3, [11] = 1 },
        [3] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 1 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [5] = { [1] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [10] = 1 },
        [6] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [7] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [8] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [8] = { [1] = 3, [2] = 1, [4] = 3, [5] = 1, [6] = 3, [7] = 3, [9] = 1, [10] = 3, [11] = 1, [12] = 1 },
        [9] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 1, [8] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 1 },
        [11] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [10] = 3, [12] = 1 },
        [12] = { [1] = 3, [3] = 1, [4] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [10] = 1, [11] = 1 },
    },
    ["Checkpoint Delta"] = {
        [1] = { [2] = 3, [3] = 1, [5] = 1, [7] = 1, [8] = 3, [10] = 1 },
        [2] = { [1] = 3, [3] = 1, [4] = 1, [5] = 1, [6] = 3, [7] = 1, [9] = 3, [10] = 1 },
        [3] = { [1] = 1, [2] = 1, [4] = 1, [6] = 1, [8] = 1, [9] = 1 },
        [4] = { [2] = 1, [3] = 1, [5] = 1, [8] = 1 },
        [5] = { [1] = 1, [2] = 1, [4] = 1, [6] = 1, [8] = 1, [9] = 1, [10] = 1 },
        [6] = { [2] = 3, [3] = 1, [5] = 1, [8] = 1, [10] = 1 },
        [7] = { [1] = 1, [2] = 1, [8] = 1 },
        [8] = { [1] = 3, [3] = 1, [4] = 1, [5] = 1, [6] = 1, [7] = 1, [9] = 1, [10] = 1 },
        [9] = { [2] = 3, [3] = 1, [5] = 1, [8] = 1 },
        [10] = { [1] = 1, [2] = 1, [5] = 1, [6] = 1, [8] = 1 },
    },
    ["Checkpoint Kabul E"] = {
        [1] = { [3] = 3, [5] = 3, [6] = 3 },
        [2] = { [9] = 1, [10] = 3, [12] = 3 },
        [3] = { [1] = 3, [7] = 1, [9] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [4] = { [9] = 1, [10] = 3, [12] = 3 },
        [5] = { [1] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [6] = { [1] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [7] = { [3] = 1, [5] = 3, [6] = 3 },
        [8] = { [6] = 3, [9] = 1, [12] = 3 },
        [9] = { [2] = 1, [3] = 1, [4] = 1, [5] = 3, [6] = 3, [8] = 1, [11] = 1 },
        [10] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3 },
        [11] = { [3] = 3, [5] = 3, [6] = 3, [9] = 1 },
        [12] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3 },
    },
    ["Checkpoint Kabul S"] = {
        [1] = { [2] = 3, [6] = 3, [7] = 1, [8] = 1, [10] = 3, [11] = 3 },
        [2] = { [1] = 3, [3] = 1, [4] = 1, [5] = 3, [7] = 1, [8] = 1 },
        [3] = { [2] = 1, [4] = 1, [7] = 1, [9] = 1, [11] = 1 },
        [4] = { [2] = 1, [3] = 1, [5] = 3, [6] = 3, [8] = 1, [9] = 1, [10] = 1, [11] = 1 },
        [5] = { [2] = 3, [4] = 3, [7] = 1, [10] = 3, [11] = 3 },
        [6] = { [1] = 3, [4] = 3, [10] = 1 },
        [7] = { [1] = 1, [2] = 1, [3] = 1, [5] = 1, [8] = 1, [9] = 1, [10] = 1 },
        [8] = { [1] = 1, [2] = 1, [4] = 1, [7] = 1, [9] = 1, [10] = 1, [11] = 1 },
        [9] = { [3] = 1, [4] = 1, [7] = 1, [8] = 1, [10] = 1, [11] = 3 },
        [10] = { [1] = 3, [4] = 1, [5] = 3, [6] = 1, [7] = 1, [8] = 1, [9] = 1 },
        [11] = { [1] = 3, [3] = 1, [4] = 1, [5] = 3, [8] = 1, [9] = 3 },
    },
    ["Checkpoint Kabul W"] = {
        [1] = { [2] = 1, [5] = 1, [6] = 1, [8] = 1, [9] = 3 },
        [2] = { [1] = 1, [3] = 3, [4] = 1, [7] = 3, [8] = 3, [9] = 1, [11] = 1, [12] = 3 },
        [3] = { [2] = 3, [5] = 1, [7] = 1, [8] = 1, [9] = 3, [12] = 3 },
        [4] = { [2] = 1, [5] = 1, [6] = 1, [7] = 3, [8] = 3, [10] = 3, [11] = 1, [12] = 3 },
        [5] = { [1] = 1, [3] = 1, [4] = 1, [7] = 3, [8] = 3, [10] = 3, [12] = 3 },
        [6] = { [1] = 1, [4] = 1, [8] = 3, [12] = 3 },
        [7] = { [2] = 3, [3] = 1, [4] = 3, [5] = 3, [8] = 3, [9] = 1 },
        [8] = { [1] = 1, [2] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [9] = { [1] = 3, [2] = 1, [3] = 3, [8] = 3 },
        [10] = { [3] = 1, [4] = 3, [5] = 3, [8] = 3, [9] = 1 },
        [11] = { [2] = 1, [4] = 1, [8] = 3 },
        [12] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 1 },
    },
    ["Dwyer"] = {
        [1] = { [7] = 3, [9] = 1, [10] = 3, [12] = 1 },
        [2] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3 },
        [3] = { [2] = 3, [4] = 3, [5] = 3, [6] = 3 },
        [4] = { [2] = 3, [3] = 3, [6] = 3 },
        [5] = { [2] = 3, [3] = 3, [6] = 3 },
        [6] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 1, [12] = 1 },
        [7] = { [1] = 3, [6] = 1, [8] = 1, [9] = 1, [10] = 3 },
        [8] = { [7] = 1, [10] = 3, [12] = 1 },
        [9] = { [1] = 1, [7] = 1, [12] = 1 },
        [10] = { [1] = 3, [7] = 3, [8] = 3, [12] = 3 },
        [12] = { [1] = 1, [6] = 1, [8] = 1, [9] = 1, [10] = 3 },
    },
    ["FOB Kunar"] = {
        [1] = { [3] = 3, [4] = 3, [7] = 3, [8] = 1, [9] = 3, [10] = 3 },
        [2] = { [3] = 3, [5] = 3, [8] = 1, [9] = 3, [10] = 3 },
        [3] = { [1] = 3, [2] = 3, [6] = 3 },
        [4] = { [1] = 3, [8] = 1 },
        [5] = { [2] = 3 },
        [6] = { [3] = 3, [8] = 1 },
        [7] = { [1] = 3 },
        [8] = { [1] = 1, [2] = 1, [4] = 1, [6] = 1 },
        [9] = { [1] = 3, [2] = 3 },
        [10] = { [1] = 3, [2] = 3 },
    },
    ["FOB-Ahmad Shah Massoud"] = {
        [1] = { [2] = 3, [3] = 3, [7] = 3, [8] = 3 },
        [2] = { [1] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3 },
        [3] = { [1] = 3, [5] = 3, [8] = 1 },
        [4] = { [2] = 3, [6] = 1, [7] = 3 },
        [5] = { [2] = 3, [3] = 3, [6] = 1, [7] = 3 },
        [6] = { [4] = 1, [5] = 1, [7] = 1, [8] = 1 },
        [7] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [8] = 1 },
        [8] = { [1] = 3, [2] = 3, [3] = 1, [7] = 1 },
    },
    ["FOB-Bostick"] = {
        [9] = { [6] = 1, [7] = 1 },
    },
    ["FOB-Delaram"] = {
        [1] = { [3] = 3, [4] = 1, [5] = 3, [6] = 3, [8] = 1, [9] = 3, [10] = 1 },
        [2] = { [3] = 3, [5] = 1, [6] = 3, [8] = 1, [9] = 3, [10] = 1 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [4] = { [1] = 1, [3] = 3, [5] = 1, [6] = 3, [8] = 1, [9] = 1 },
        [5] = { [1] = 3, [2] = 1, [3] = 3, [4] = 1, [6] = 1, [7] = 1 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [7] = 3, [8] = 1, [10] = 1 },
        [7] = { [3] = 3, [5] = 1, [6] = 3, [8] = 1, [9] = 3 },
        [8] = { [1] = 1, [2] = 1, [3] = 3, [4] = 1, [6] = 1, [7] = 1, [9] = 1 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [7] = 3, [8] = 1, [10] = 1 },
        [10] = { [1] = 1, [2] = 1, [3] = 3, [6] = 1, [9] = 1 },
    },
    ["FOB-Farid Basharat"] = {
        [1] = { [4] = 1, [6] = 1, [7] = 1, [10] = 1 },
        [2] = { [4] = 1, [5] = 1, [7] = 1, [8] = 1, [9] = 1 },
        [3] = { [4] = 1, [5] = 1, [6] = 1, [7] = 1, [10] = 1 },
        [4] = { [1] = 1, [2] = 1, [3] = 1, [5] = 1, [6] = 1, [9] = 1, [10] = 1 },
        [5] = { [2] = 1, [3] = 1, [4] = 1, [6] = 1, [10] = 1 },
        [6] = { [1] = 1, [3] = 1, [4] = 1, [5] = 1, [7] = 1, [8] = 1, [9] = 1 },
        [7] = { [1] = 1, [2] = 1, [3] = 1, [6] = 1, [9] = 1, [10] = 1 },
        [8] = { [2] = 1, [6] = 1, [9] = 1, [10] = 1 },
        [9] = { [2] = 1, [4] = 1, [6] = 1, [7] = 1, [8] = 1, [10] = 1 },
        [10] = { [1] = 1, [3] = 1, [4] = 1, [5] = 1, [7] = 1, [8] = 1, [9] = 1 },
    },
    ["FOB-Fenty"] = {
        [1] = { [2] = 1, [3] = 1 },
        [2] = { [1] = 1, [3] = 1 },
        [3] = { [1] = 1, [2] = 1 },
    },
    ["FOB-Hamid Karzai"] = {
        [1] = { [3] = 1 },
        [2] = { [3] = 3, [5] = 3 },
        [3] = { [1] = 1, [2] = 3, [4] = 3 },
        [4] = { [3] = 3, [5] = 1 },
        [5] = { [2] = 3, [4] = 1 },
    },
    ["FOB-Ismail Khan"] = false,
    ["FOB-Jamsheed"] = false,
    ["FOB-Javid Basharat"] = {
        [1] = { [2] = 1, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 1, [10] = 3 },
        [2] = { [1] = 1, [4] = 1, [5] = 3, [6] = 3, [8] = 1, [10] = 3 },
        [3] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 1, [9] = 1, [10] = 3 },
        [4] = { [2] = 1, [3] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 1, [10] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [7] = 1, [8] = 3, [9] = 3, [10] = 1 },
        [7] = { [1] = 3, [2] = 1, [4] = 3, [5] = 3, [6] = 1, [8] = 3, [9] = 1, [10] = 3 },
        [8] = { [1] = 1, [2] = 1, [3] = 1, [5] = 3, [6] = 3, [7] = 3, [10] = 3 },
        [9] = { [1] = 1, [3] = 1, [4] = 1, [5] = 3, [6] = 3, [7] = 1, [10] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3 },
    },
    ["FOB-Lagman"] = {
        [1] = { [3] = 3 },
        [2] = { [3] = 3 },
        [3] = { [1] = 3, [2] = 3 },
    },
    ["FOB-Shank"] = {
        [1] = { [2] = 3 },
        [2] = { [1] = 3, [3] = 3 },
        [3] = { [2] = 3 },
    },
    ["Farah"] = {
        [1] = { [2] = 3, [6] = 3, [7] = 3, [9] = 1, [12] = 3 },
        [2] = { [1] = 3, [3] = 1, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 1, [11] = 3, [12] = 1 },
        [3] = { [2] = 1, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 1 },
        [4] = { [2] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 3 },
        [5] = { [2] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 1, [10] = 1 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 1, [9] = 3, [11] = 3, [12] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [8] = { [2] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 1, [9] = 1, [12] = 1 },
        [9] = { [1] = 1, [2] = 1, [6] = 3, [8] = 1, [10] = 1, [11] = 1 },
        [10] = { [3] = 1, [4] = 3, [5] = 1, [7] = 1, [9] = 1, [11] = 1 },
        [11] = { [2] = 3, [6] = 3, [7] = 3, [9] = 1, [10] = 1, [12] = 3 },
        [12] = { [1] = 3, [2] = 1, [6] = 3, [7] = 3, [8] = 1, [11] = 3 },
    },
    ["Gardez"] = {
        [1] = { [3] = 3, [4] = 3, [6] = 1, [7] = 3, [8] = 1, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [2] = { [4] = 3, [5] = 1, [6] = 1, [8] = 1, [10] = 3, [11] = 3 },
        [3] = { [1] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 1 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [12] = 3 },
        [5] = { [2] = 1, [4] = 1, [7] = 1, [10] = 1 },
        [6] = { [1] = 1, [2] = 1, [3] = 3, [4] = 3, [8] = 1, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [7] = { [1] = 3, [3] = 3, [4] = 3, [5] = 1, [8] = 3, [9] = 3, [10] = 3, [12] = 3 },
        [8] = { [1] = 1, [2] = 1, [3] = 3, [4] = 1, [6] = 1, [7] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [9] = { [1] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [12] = 3 },
        [12] = { [1] = 3, [3] = 1, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3 },
    },
    ["Ghazni Heliport"] = {
        [1] = { [2] = 3, [3] = 3, [5] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 1, [12] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 1, [8] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3 },
        [4] = { [2] = 3, [3] = 3, [5] = 1, [8] = 1, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [5] = { [1] = 1, [2] = 3, [3] = 3, [4] = 1, [6] = 1, [8] = 1, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [6] = { [3] = 3, [5] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 3, [11] = 1, [12] = 3 },
        [7] = { [2] = 1, [3] = 3, [6] = 1, [8] = 1, [9] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [5] = 1, [6] = 1, [7] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [9] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 1, [7] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [10] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3 },
        [11] = { [1] = 1, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 1, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [12] = 3 },
        [12] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3 },
    },
    ["Herat"] = {
        [1] = { [2] = 3, [3] = 3, [5] = 1, [8] = 3, [11] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 1, [8] = 3, [10] = 3, [11] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [4] = { [2] = 3, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [10] = 1, [11] = 3 },
        [5] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [6] = 1, [7] = 1, [9] = 1 },
        [6] = { [3] = 3, [4] = 3, [5] = 1, [8] = 3, [10] = 1, [11] = 3 },
        [7] = { [3] = 3, [4] = 3, [5] = 1, [8] = 3, [10] = 1, [11] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [9] = 3, [11] = 3 },
        [9] = { [3] = 3, [5] = 1, [8] = 3, [10] = 1, [11] = 3 },
        [10] = { [2] = 3, [3] = 3, [4] = 1, [6] = 1, [7] = 1, [9] = 1 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3 },
    },
    ["Insurgent Base Alpha"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 1, [6] = 1, [7] = 1, [8] = 3 },
        [2] = { [1] = 3, [5] = 3 },
        [3] = { [1] = 3, [4] = 1, [5] = 3, [6] = 1 },
        [4] = { [1] = 1, [3] = 1 },
        [5] = { [2] = 3, [3] = 3, [7] = 1, [8] = 3 },
        [6] = { [1] = 1, [3] = 1 },
        [7] = { [1] = 1, [5] = 1 },
        [8] = { [1] = 3, [5] = 3 },
    },
    ["Insurgent Base Asadabad"] = {
        [1] = { [2] = 1, [3] = 1, [5] = 3, [6] = 1 },
        [2] = { [1] = 1, [5] = 1, [7] = 3 },
        [3] = { [1] = 1, [4] = 3, [7] = 3 },
        [4] = { [3] = 3, [5] = 1, [6] = 1 },
        [5] = { [1] = 3, [2] = 1, [4] = 1, [7] = 3, [9] = 1 },
        [6] = { [1] = 1, [4] = 1, [7] = 3 },
        [7] = { [2] = 3, [3] = 3, [5] = 3, [6] = 3 },
        [9] = { [5] = 1 },
    },
    ["Insurgent Base Chimozay"] = {
        [1] = { [3] = 3, [4] = 3, [6] = 1, [10] = 1 },
        [2] = { [4] = 3, [5] = 3, [7] = 1, [8] = 1, [9] = 1, [10] = 1 },
        [3] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 3, [10] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 1, [9] = 1, [10] = 3 },
        [5] = { [2] = 3, [3] = 3, [4] = 1, [6] = 3, [7] = 3, [10] = 3 },
        [6] = { [1] = 1, [3] = 3, [4] = 3, [5] = 3, [7] = 1, [8] = 1, [9] = 1, [10] = 3 },
        [7] = { [2] = 1, [3] = 1, [4] = 3, [5] = 3, [6] = 1 },
        [8] = { [2] = 1, [3] = 3, [4] = 1, [6] = 1, [10] = 1 },
        [9] = { [2] = 1, [3] = 3, [4] = 1, [6] = 1, [10] = 1 },
        [10] = { [1] = 1, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 1, [9] = 1 },
    },
    ["Insurgent Base Delaram"] = {
        [1] = { [2] = 1, [3] = 3, [4] = 1, [5] = 3, [6] = 3, [10] = 1, [11] = 1, [12] = 3 },
        [2] = { [1] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [10] = 1, [11] = 1, [12] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [4] = { [1] = 1, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [8] = 1, [10] = 1, [11] = 1, [12] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [7] = { [8] = 1, [9] = 1 },
        [8] = { [4] = 1, [7] = 1 },
        [10] = { [1] = 1, [2] = 1, [3] = 3, [4] = 1, [5] = 3, [6] = 3, [12] = 3 },
        [11] = { [1] = 1, [2] = 1, [3] = 3, [4] = 1, [5] = 3, [6] = 3, [12] = 3 },
        [12] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [10] = 3, [11] = 3 },
    },
    ["Insurgent Base Kunar"] = {
        [2] = { [5] = 3, [9] = 3 },
        [3] = { [5] = 3 },
        [5] = { [2] = 3, [3] = 3, [8] = 3 },
        [8] = { [5] = 3, [9] = 3 },
        [9] = { [2] = 3, [8] = 3 },
    },
    ["Insurgent Base Mountain"] = {
        [1] = { [2] = 3, [4] = 3, [5] = 3, [6] = 3, [10] = 3 },
        [2] = { [1] = 3, [3] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [3] = { [2] = 3, [4] = 3, [6] = 3 },
        [4] = { [1] = 3, [3] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [5] = { [1] = 3, [2] = 3, [4] = 3, [6] = 3, [7] = 3 },
        [6] = { [1] = 3, [3] = 3, [5] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [7] = { [2] = 3, [4] = 3, [5] = 3, [9] = 3, [10] = 3 },
        [8] = { [2] = 3, [4] = 3, [6] = 3, [10] = 3 },
        [9] = { [2] = 3, [4] = 3, [6] = 3, [7] = 3 },
        [10] = { [1] = 3, [2] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3 },
    },
    ["Insurgent Base Nili"] = {
        [1] = { [2] = 1, [4] = 3, [5] = 3, [6] = 1, [7] = 3, [8] = 3, [10] = 1 },
        [2] = { [1] = 1, [3] = 1, [4] = 3, [5] = 1, [6] = 1, [7] = 1, [8] = 1, [10] = 1, [11] = 1 },
        [3] = { [2] = 1, [4] = 3, [5] = 3, [6] = 1, [7] = 3, [8] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [6] = 1 },
        [5] = { [1] = 3, [2] = 1, [3] = 3 },
        [6] = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [12] = 1 },
        [7] = { [1] = 3, [2] = 1, [3] = 3 },
        [8] = { [1] = 3, [2] = 1, [3] = 3, [6] = 1 },
        [10] = { [1] = 1, [2] = 1 },
        [11] = { [2] = 1 },
        [12] = { [6] = 1 },
    },
    ["Insurgent Base Qalat"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 1, [6] = 3, [7] = 1 },
        [2] = { [1] = 1, [5] = 1, [6] = 1 },
        [3] = { [1] = 1, [5] = 3, [6] = 1, [7] = 1 },
        [4] = { [1] = 1, [5] = 1, [7] = 1 },
        [5] = { [2] = 1, [3] = 3, [4] = 1, [6] = 3, [7] = 1 },
        [6] = { [1] = 3, [2] = 1, [3] = 1, [5] = 3 },
        [7] = { [1] = 1, [3] = 1, [4] = 1, [5] = 1 },
    },
    ["Insurgent Base Sarobi"] = {
        [1] = { [2] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 3 },
        [2] = { [1] = 3, [3] = 3 },
        [3] = { [2] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3 },
        [5] = { [1] = 3, [3] = 3, [10] = 3 },
        [6] = { [1] = 3, [3] = 3 },
        [7] = { [1] = 1 },
        [8] = { [1] = 3, [3] = 3, [10] = 3 },
        [9] = { [1] = 3, [3] = 3, [10] = 3 },
        [10] = { [5] = 3, [8] = 3, [9] = 3 },
    },
    ["Insurgent Qarabagh"] = {
        [1] = { [2] = 1, [4] = 1, [7] = 1, [9] = 1 },
        [2] = { [1] = 1, [4] = 1, [5] = 1, [10] = 1 },
        [3] = { [4] = 1, [8] = 1, [9] = 1 },
        [4] = { [1] = 1, [2] = 1, [3] = 1, [6] = 1, [7] = 1, [8] = 1, [9] = 1 },
        [5] = { [2] = 1, [6] = 1, [7] = 1, [9] = 1, [10] = 3 },
        [6] = { [4] = 1, [5] = 1, [8] = 1, [9] = 1 },
        [7] = { [1] = 1, [4] = 1, [5] = 1, [8] = 1 },
        [8] = { [3] = 1, [4] = 1, [6] = 1, [7] = 1, [10] = 1 },
        [9] = { [1] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 1 },
        [10] = { [2] = 1, [5] = 3, [8] = 1 },
    },
    ["Jalalabad"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [2] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [12] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [11] = 3, [12] = 3 },
        [5] = { [2] = 3, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [12] = 3 },
        [6] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [12] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [8] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 1 },
        [9] = { [1] = 3, [2] = 3, [5] = 3, [7] = 3, [8] = 3, [11] = 1, [12] = 1 },
        [10] = { [1] = 3, [2] = 3, [3] = 1, [7] = 3, [8] = 3, [12] = 3 },
        [11] = { [1] = 3, [2] = 3, [4] = 3, [7] = 3, [8] = 3, [9] = 3, [12] = 3 },
        [12] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 1, [9] = 1, [10] = 3, [11] = 3 },
    },
    ["Jamsheed SAM Site"] = false,
    ["Kabul"] = {
        [1] = { [3] = 3, [4] = 3, [6] = 1, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [2] = { [3] = 3, [4] = 3, [5] = 1, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 1, [10] = 1, [11] = 3, [12] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [7] = 3, [8] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [5] = { [2] = 1, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [6] = { [5] = 3, [9] = 1 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [11] = 1, [12] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 1, [5] = 3, [9] = 1, [11] = 1, [12] = 3 },
        [9] = { [5] = 3, [6] = 1, [8] = 1, [12] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 1, [4] = 3, [5] = 3, [11] = 1, [12] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 1, [8] = 1, [10] = 1, [12] = 3 },
        [12] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
    },
    ["Kandahar"] = {
        [1] = { [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3 },
        [2] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3 },
        [3] = { [1] = 3, [4] = 3, [5] = 3, [6] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3 },
        [7] = { [5] = 3, [6] = 3 },
    },
    ["Khost"] = {
        [1] = { [3] = 3, [4] = 3, [5] = 3, [7] = 3 },
        [2] = { [3] = 3, [4] = 3, [5] = 3, [6] = 1, [7] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [7] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [6] = 3, [7] = 3 },
        [6] = { [2] = 1, [3] = 3, [4] = 3, [5] = 3, [7] = 1 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 1 },
    },
    ["Maymana Zahiraddin Faryabi"] = {
        [1] = { [4] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [2] = { [4] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [3] = { [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [5] = { [2] = 1, [3] = 3, [4] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [6] = { [4] = 3, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [12] = 3 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [12] = 3 },
        [12] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
    },
    ["Nimroz"] = {
        [1] = { [2] = 1, [3] = 1, [4] = 1, [5] = 3, [6] = 3, [8] = 1, [9] = 3, [10] = 3, [12] = 1 },
        [2] = { [3] = 1, [5] = 1, [6] = 1, [9] = 3, [10] = 3 },
        [3] = { [1] = 1, [2] = 1, [4] = 3, [5] = 3, [6] = 1, [8] = 3, [9] = 3, [10] = 3, [12] = 3 },
        [4] = { [3] = 3, [5] = 1, [6] = 3, [9] = 3, [10] = 3 },
        [5] = { [1] = 3, [2] = 1, [3] = 3, [4] = 1, [6] = 1, [8] = 3, [9] = 3, [10] = 3, [12] = 1 },
        [6] = { [1] = 3, [2] = 1, [3] = 1, [4] = 3, [5] = 1, [8] = 3, [9] = 3, [10] = 3, [12] = 1 },
        [7] = { [9] = 1 },
        [8] = { [1] = 1, [2] = 1, [3] = 3, [5] = 3, [6] = 3, [7] = 1, [10] = 3, [11] = 1, [12] = 1 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 1, [10] = 1, [11] = 3, [12] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 1, [8] = 3, [9] = 1, [11] = 1, [12] = 3 },
        [11] = { [9] = 3, [10] = 1 },
        [12] = { [1] = 1, [2] = 1, [3] = 3, [4] = 1, [5] = 1, [6] = 1, [8] = 1, [9] = 3, [10] = 3, [11] = 1 },
    },
    ["Qala i Naw"] = {
        [1] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [12] = 3, [13] = 3 },
        [2] = { [3] = 3, [4] = 1, [5] = 1, [6] = 3, [7] = 3, [12] = 1, [13] = 3 },
        [3] = { [1] = 3, [2] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 1, [12] = 3, [13] = 3 },
        [4] = { [1] = 3, [2] = 1, [6] = 3, [7] = 3, [8] = 3, [10] = 1, [12] = 3, [13] = 3 },
        [5] = { [1] = 3, [2] = 1, [3] = 3, [6] = 3, [7] = 3, [8] = 3, [10] = 3, [12] = 1, [13] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [8] = 1, [10] = 3, [13] = 1 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [8] = 1, [10] = 1, [12] = 1 },
        [8] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 1, [7] = 1, [9] = 3, [10] = 3, [11] = 3, [13] = 3 },
        [9] = { [8] = 3, [10] = 1, [11] = 1, [12] = 3 },
        [10] = { [3] = 1, [4] = 1, [5] = 3, [6] = 3, [8] = 3, [9] = 1, [11] = 3, [12] = 3, [13] = 3 },
        [11] = { [8] = 3, [9] = 1, [10] = 3, [12] = 3 },
        [12] = { [1] = 3, [2] = 1, [3] = 3, [4] = 3, [5] = 1, [7] = 1, [9] = 3, [10] = 3, [11] = 3 },
        [13] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 1, [8] = 3, [10] = 3 },
    },
    ["SAM Site Alpha"] = {
        [1] = { [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [2] = { [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [6] = 3 },
        [4] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 3, [8] = 1 },
        [5] = { [1] = 3, [4] = 3, [6] = 3, [7] = 1, [8] = 1 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 3 },
        [7] = { [1] = 3, [2] = 3, [5] = 1, [6] = 3 },
        [8] = { [1] = 3, [2] = 3, [4] = 1, [5] = 1, [6] = 3 },
    },
    ["SAM Site Bravo"] = {
        [1] = { [3] = 1, [4] = 1, [5] = 1, [6] = 1, [7] = 1 },
        [2] = { [3] = 1, [4] = 1, [5] = 1, [7] = 1 },
        [3] = { [2] = 1, [6] = 1 },
        [4] = { [2] = 1, [6] = 1 },
        [5] = { [1] = 1, [2] = 1, [6] = 1 },
        [6] = { [1] = 1, [3] = 1, [4] = 1, [5] = 1, [7] = 1 },
        [7] = { [1] = 1, [2] = 1, [6] = 1 },
    },
    ["SAM Site Charlie"] = {
        [6] = { [4] = 1 },
    },
    ["Sharana"] = {
        [1] = { [5] = 3, [7] = 3, [8] = 3, [9] = 1, [11] = 3, [12] = 3 },
        [2] = { [4] = 3, [5] = 3, [7] = 3, [11] = 3, [12] = 3 },
        [3] = { [4] = 3, [5] = 3, [7] = 3, [11] = 3, [12] = 3 },
        [4] = { [2] = 3, [3] = 3, [5] = 3, [8] = 3, [9] = 3, [10] = 1, [11] = 3, [12] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [6] = { [5] = 3, [7] = 3, [11] = 3, [12] = 3 },
        [7] = { [1] = 3, [2] = 3, [3] = 3, [5] = 3, [6] = 1, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [8] = { [1] = 3, [4] = 3, [5] = 3, [7] = 3, [9] = 3, [10] = 3, [11] = 3 },
        [9] = { [1] = 1, [4] = 3, [5] = 3, [7] = 3, [8] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [10] = { [4] = 1, [5] = 3, [7] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3 },
        [12] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 3, [7] = 3, [9] = 3, [10] = 3 },
    },
    ["Shindand"] = {
        [1] = { [2] = 1, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [2] = { [1] = 1, [3] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [3] = { [1] = 3, [2] = 3, [4] = 3, [5] = 3, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [4] = { [1] = 3, [3] = 3, [5] = 1, [6] = 3, [8] = 3, [9] = 3, [10] = 1, [11] = 3, [12] = 3 },
        [5] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [6] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [8] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [7] = { [1] = 3, [3] = 3, [10] = 1 },
        [8] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [6] = 1, [9] = 1, [10] = 3, [11] = 3, [12] = 3 },
        [9] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [8] = 1, [10] = 3, [12] = 3 },
        [10] = { [1] = 3, [2] = 3, [3] = 3, [4] = 1, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [11] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [10] = 3, [12] = 3 },
        [12] = { [1] = 3, [2] = 3, [3] = 3, [4] = 3, [5] = 3, [6] = 3, [8] = 3, [9] = 3, [10] = 3, [11] = 3 },
    },
    ["Tarinkot"] = {
        [1] = { [3] = 3, [4] = 3, [6] = 3, [7] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [2] = { [3] = 1 },
        [3] = { [1] = 3, [2] = 1, [5] = 3, [6] = 3, [8] = 1, [9] = 3, [10] = 3, [12] = 3 },
        [4] = { [1] = 3, [6] = 3, [10] = 3 },
        [5] = { [3] = 3, [6] = 3, [7] = 3, [9] = 1, [10] = 3, [11] = 3, [12] = 1 },
        [6] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [7] = { [1] = 3, [5] = 3, [6] = 3, [9] = 3, [10] = 3, [12] = 3 },
        [8] = { [3] = 1, [12] = 1 },
        [9] = { [3] = 3, [5] = 1, [6] = 3, [7] = 3, [10] = 3, [11] = 3, [12] = 3 },
        [10] = { [1] = 3, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [9] = 3, [11] = 3, [12] = 3 },
        [11] = { [1] = 3, [5] = 3, [6] = 3, [9] = 3, [10] = 3, [12] = 3 },
        [12] = { [1] = 3, [3] = 3, [5] = 1, [6] = 3, [7] = 3, [8] = 1, [9] = 3, [10] = 3, [11] = 3 },
    },
    ["Urgoon Heliport"] = {
        [1] = { [3] = 3, [6] = 1, [9] = 1 },
        [2] = { [3] = 1, [4] = 1, [7] = 3, [8] = 3, [9] = 3 },
        [3] = { [1] = 3, [2] = 1, [5] = 1, [6] = 3, [9] = 1 },
        [4] = { [2] = 1, [6] = 3, [7] = 3, [8] = 3, [9] = 3, [10] = 1 },
        [5] = { [3] = 1, [6] = 3, [9] = 1 },
        [6] = { [1] = 1, [2] = 1, [3] = 3, [4] = 3, [5] = 3, [7] = 3, [8] = 1, [10] = 3 },
        [7] = { [2] = 3, [4] = 3, [6] = 3, [8] = 3, [9] = 3 },
        [8] = { [2] = 3, [4] = 3, [6] = 1, [7] = 3, [9] = 3 },
        [9] = { [1] = 1, [2] = 3, [3] = 1, [4] = 3, [5] = 1, [7] = 3, [8] = 3 },
        [10] = { [4] = 1, [6] = 3 },
    },
}
bc.zoneHasRoad = {
    ["Bagram"] = true,
    ["Bamyan"] = true,
    ["Bost"] = true,
    ["Camp Bastion"] = true,
    ["Chaghcharan"] = true,
    ["Checkpoint Alpha"] = true,
    ["Checkpoint Bravo"] = true,
    ["Checkpoint Charlie"] = true,
    ["Checkpoint Delta"] = true,
    ["Checkpoint Kabul E"] = true,
    ["Checkpoint Kabul S"] = true,
    ["Checkpoint Kabul W"] = true,
    ["Dwyer"] = true,
    ["FOB Kunar"] = true,
    ["FOB-Ahmad Shah Massoud"] = true,
    ["FOB-Bostick"] = false,
    ["FOB-Delaram"] = true,
    ["FOB-Farid Basharat"] = false,
    ["FOB-Fenty"] = true,
    ["FOB-Hamid Karzai"] = true,
    ["FOB-Ismail Khan"] = false,
    ["FOB-Jamsheed"] = false,
    ["FOB-Javid Basharat"] = true,
    ["FOB-Lagman"] = true,
    ["FOB-Shank"] = true,
    ["Farah"] = true,
    ["Gardez"] = true,
    ["Ghazni Heliport"] = true,
    ["Herat"] = true,
    ["Insurgent Base Alpha"] = true,
    ["Insurgent Base Asadabad"] = true,
    ["Insurgent Base Chimozay"] = true,
    ["Insurgent Base Delaram"] = true,
    ["Insurgent Base Kunar"] = true,
    ["Insurgent Base Mountain"] = true,
    ["Insurgent Base Nili"] = true,
    ["Insurgent Base Qalat"] = true,
    ["Insurgent Base Sarobi"] = true,
    ["Insurgent Qarabagh"] = true,
    ["Jalalabad"] = true,
    ["Jamsheed SAM Site"] = true,
    ["Kabul"] = true,
    ["Kandahar"] = true,
    ["Khost"] = true,
    ["Maymana Zahiraddin Faryabi"] = true,
    ["Nimroz"] = true,
    ["Qala i Naw"] = true,
    ["SAM Site Alpha"] = true,
    ["SAM Site Bravo"] = false,
    ["SAM Site Charlie"] = false,
    ["Sharana"] = true,
    ["Shindand"] = true,
    ["Tarinkot"] = true,
    ["Urgoon Heliport"] = true,
}
bc.subZoneRoadPoints = {
    ["Dwyer-12"] = { x = -320736.41543360997, z = -198929.51065032001, distance = 141.85470696367145 },
    ["Insurgent Base Delaram-10"] = { x = -203427.50197516999, z = -256480.98177719, distance = 1536.8649099256734 },
    ["Insurgent Base Delaram-11"] = { x = -203237.46807136, z = -256897.86460731999, distance = 1347.7658805389362 },
    ["Nimroz-1"] = { x = -332964.84219179, z = -390659.73047026998, distance = 1219.9423686410485 },
    ["Nimroz-11"] = { x = -332627.40517178999, z = -392816.30007246003, distance = 1532.4307104594714 },
    ["Nimroz-12"] = { x = -334288.94323724002, z = -389415.98373649002, distance = 1025.8589158519751 },
    ["Nimroz-2"] = { x = -334600.28629073, z = -390411.91975566, distance = 1615.0911089918582 },
    ["Nimroz-4"] = { x = -334288.94323724002, z = -389415.98373649002, distance = 1524.8812407182895 },
    ["Nimroz-8"] = { x = -332735.10010037001, z = -390726.76030167, distance = 1435.9676622480795 },
}
-- END MEASURED SUBZONE ROADS
if RankingSystem then
bc.rankFile = (lfs and (lfs.writedir()..'Missions/Saves/Foothold_Ranks.lua')) or 'Foothold_Ranks.lua'
env.info('Foothold - Rank file path: '..bc.rankFile)
end
Hunt = true
-----------------------------begin zone definitions(this is where a side is chosen and what flavor and upgrades each zone will have etc etc)-------------------------
zones = {
    kandahar            = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Kandahar',                    side=StartNormal and 2 or 1, size='big', level=25, upgrades=upgrades.airfieldStart,    	crates={},flavorText=flavor.kandahar,income = 0.75, redIncomeOnly=true}),
    alpha               = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Checkpoint Alpha',            side=StartNormal and 2 or 1, size='small', level=25, upgrades=upgrades.farp,             	crates={},flavorText=flavor.alpha}),
    bost                = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Bost',                        side=1, size='mediumbig', level=25, upgrades=upgrades.airfield2,          crates={},flavorText=flavor.bost}),
    campbastion         = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Camp Bastion',                side=1, size='big', level=25, upgrades=upgrades.airfield,        	crates={},flavorText=flavor.campbastion,income = 0.75, redIncomeOnly=true}),
    dwyer               = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Dwyer',                       side=1, size='big', level=25, upgrades=upgrades.airfield3,        	crates={},flavorText=flavor.dwyer}),
    bravo               = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Checkpoint Bravo',            side=1, size='small', level=25, upgrades=upgrades.farp,            	crates={},flavorText=flavor.bravo}),
    tarinkot            = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Tarinkot',                    side=1, size='big', level=25, upgrades=upgrades.airfield3,        	crates={},flavorText=flavor.tarinkot,income = 0.2}),
    insurgentqalat      = ZoneCommander:new({facility='none', zone='Insurgent Base Qalat',        side=1, size='insurgent', level=25, upgrades=upgrades.checkpoints6, 	    crates={},flavorText=flavor.insurgentqalat}),
    insurgentdelaram    = ZoneCommander:new({facility='none', zone='Insurgent Base Delaram',      side=1, size='insurgent', level=25, upgrades=upgrades.checkpoints1,     	crates={},flavorText=flavor.insurgentdelaram}),
    farah               = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Farah',                       side=1, size='mediumbig', level=25, upgrades=upgrades.airfield2,        	crates={},flavorText=flavor.farah}),
    insurgentchimozay   = ZoneCommander:new({facility='none', zone='Insurgent Base Chimozay',     side=1, size='insurgent', level=25, upgrades=upgrades.checkpoints5,     	crates={},flavorText=flavor.insurgentchimozay}),
    insurgentnili       = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Insurgent Base Nili',         side=1, size='insurgent', level=25, upgrades=upgrades.checkpoints2,     	crates={},flavorText=flavor.insurgentnili}),
    insurgentalpha      = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Insurgent Base Alpha',        side=1, size='insurgent', level=25, upgrades=upgrades.farp,            	crates={},flavorText=flavor.insurgentalpha}),
    jamsheed            = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='FOB-Jamsheed',                side=0, size='bignosam', level=25, upgrades=upgrades.farp2,            	crates={},flavorText=flavor.jamsheed,NeutralAtStart=true}),
    faridbasharat       = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='FOB-Farid Basharat',          side=0, size='small', level=25, upgrades=upgrades.farp,            	crates={},flavorText=flavor.faridbasharat,NeutralAtStart=true}),
    ahmadshahmassoud    = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='FOB-Ahmad Shah Massoud',      side=0, size='bignosam', level=25, upgrades=upgrades.farp2,            	crates={},flavorText=flavor.ahmadshahmassoud,NeutralAtStart=true}),
    ismailkhan          = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='FOB-Ismail Khan',             side=0, size='bignosam', level=25, upgrades=upgrades.farp3,            	crates={},flavorText=flavor.ismailkhan,NeutralAtStart=true}),
    hamidkarzai         = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='FOB-Hamid Karzai',            side=0, size='bignosam', level=25, upgrades=upgrades.farp2,            	crates={},flavorText=flavor.hamidkarzai,NeutralAtStart=true}),
    javidbasharat       = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='FOB-Javid Basharat',          side=0, size='bignosam', level=25, upgrades=upgrades.farp3,             crates={},flavorText=flavor.javidbasharat,NeutralAtStart=true}),
    shank               = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='FOB-Shank',                   side=0, size='small', level=25, upgrades=upgrades.farp,            	crates={},flavorText=flavor.shank,NeutralAtStart=true}),
    lagman              = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='FOB-Lagman',                  side=0, size='small', level=25, upgrades=upgrades.farp,            	crates={},flavorText=flavor.lagman,NeutralAtStart=true}),
    bostick             = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='FOB-Bostick',                 side=0, size='bignosam', level=25, upgrades=upgrades.farp2,            	crates={},flavorText=flavor.bostick,NeutralAtStart=true}),
    delaram             = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='FOB-Delaram',                 side=0, size='bignosam', level=25, upgrades=upgrades.farp3,            	crates={},flavorText=flavor.delaram,NeutralAtStart=true}),
    fenty               = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='FOB-Fenty',                   side=0, size='bignosam', level=25, upgrades=upgrades.farp2,            	crates={},flavorText=flavor.fenty,NeutralAtStart=true}),
	khost               = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Khost',                       side=0, size='small', level=25, upgrades=upgrades.farp,            	crates={},flavorText=flavor.khost,NeutralAtStart=true, income = 0.2}),
	urgoon              = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Urgoon Heliport',             side=0, size='small', level=25, upgrades=upgrades.farp,            	crates={},flavorText=flavor.urgoon,NeutralAtStart=true}),
    charlie             = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Checkpoint Charlie',          side=1, size='bignosam', level=25, upgrades=upgrades.farp2,            	crates={},flavorText=flavor.charlie}),
    insurgentqarabagh   = ZoneCommander:new({facility='none', zone='Insurgent Qarabagh',          side=1, size='insurgent', level=25, upgrades=upgrades.checkpoints2,     	crates={},flavorText=flavor.insurgentqarabagh}),
    ghazniheliport      = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Ghazni Heliport',             side=1, size='big', level=25, upgrades=upgrades.airfield,          crates={},flavorText=flavor.ghazniheliport}),
    sharana             = ZoneCommander:new({facility='airbase', isHeloSpawn=true, zone='Sharana',                     side=1, size='big', level=25, upgrades=upgrades.airfield,        	crates={},flavorText=flavor.sharana}),
    gardez              = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Gardez',                      side=1, size='mediumbig', level=25, upgrades=upgrades.airfield2,        	crates={},flavorText=flavor.gardez}),
    delta               = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Checkpoint Delta',            side=1, size='small', level=25, upgrades=upgrades.checkpoints4,      crates={},flavorText=flavor.delta}),
    kabulsouth          = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Checkpoint Kabul S',          side=1, size='small', level=25, upgrades=upgrades.checkpoints3,      crates={},flavorText=flavor.kabulsouth}),
    insurgentasadabad   = ZoneCommander:new({facility='none', zone='Insurgent Base Asadabad',     side=1, size='insurgent', level=25, upgrades=upgrades.checkpoints5,      crates={},flavorText=flavor.insurgentasadabad}),
    insurgentkunar      = ZoneCommander:new({facility='none', zone='Insurgent Base Kunar',        side=1, size='insurgent', level=25, upgrades=upgrades.farp,        		crates={},flavorText=flavor.insurgentkunar}),
    fobkunar            = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='FOB Kunar',                   side=1, size='bignosam', level=25, upgrades=upgrades.farp2,        		crates={},flavorText=flavor.fobkunar}),
    jalalabad           = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Jalalabad',                   side=1, size='big', level=25, upgrades=upgrades.airfield3,        	crates={},flavorText=flavor.jalalabad, income = 0.75, redIncomeOnly=true}),
    insurgentsarobi     = ZoneCommander:new({facility='none', zone='Insurgent Base Sarobi',       side=1, size='insurgent', level=25, upgrades=upgrades.checkpoints6,     	crates={},flavorText=flavor.insurgentsarobi}),
    insurgentmountain   = ZoneCommander:new({facility='none', zone='Insurgent Base Mountain',     side=1, size='insurgent', level=25, upgrades=upgrades.checkpoints2,      crates={},flavorText=flavor.insurgentmountain}),
    checkpointkabule    = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Checkpoint Kabul E',          side=1, size='small', level=25, upgrades=upgrades.checkpoints2,      crates={},flavorText=flavor.checkpointkabule}),
    kabul               = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Kabul',                       side=1, size='big', level=25, upgrades=upgrades.airfield3,        	crates={},flavorText=flavor.kabul}),
    checkpointkabulw    = ZoneCommander:new({facility='farp', isHeloSpawn=true, zone='Checkpoint Kabul W',          side=1, size='small', level=25, upgrades=upgrades.checkpoints1,      crates={},flavorText=flavor.checkpointkabulw}),
	nimroz              = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Nimroz',                      side=1, size='mediumbig', level=25, upgrades=upgrades.airfield2,         crates={},flavorText=flavor.nimroz}),
    shindand            = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Shindand',                    side=1, size='big', level=25, upgrades=upgrades.airfield,        	crates={},flavorText=flavor.shindand}),
    herat               = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Herat',                       side=1, size='mediumbig', level=25, upgrades=upgrades.airfield2,        	crates={},flavorText=flavor.herat}),
    bamyan              = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Bamyan',                      side=1, size='big', level=25, upgrades=upgrades.airfield,        	crates={},flavorText=flavor.bamyan}),
    chaghcharan         = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Chaghcharan',                 side=1, size='big', level=25, upgrades=upgrades.airfield3,        	crates={},flavorText=flavor.chaghcharan}),
    qalainaw            = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Qala i Naw',                  side=1, size='mediumbig', level=25, upgrades=upgrades.airfield,        	crates={},flavorText=flavor.qalainaw}),
    maymanazahiraddin   = ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Maymana Zahiraddin Faryabi',  side=1, size='mediumbig', level=25, upgrades=upgrades.airfield2,        	crates={},flavorText=flavor.maymanazahiraddin}),
	bagram				= ZoneCommander:new({facility='airbase', isPlaneSpawn=true, isHeloSpawn=true, zone='Bagram',  					 side=StartNormal and 1 or 2, size='mediumbig', level=25, upgrades=upgrades.airfield,        	crates={},flavorText=flavor.bagram}),
	hidden1				= ZoneCommander:new({facility='none', zone='Hidden',        			     side=1, level=25, upgrades=upgrades.HiddenSam1,        crates={},flavorText=flavor.hidden}),
	hidden2				= ZoneCommander:new({facility='none', zone='Hidden2',        			 side=1, level=25, upgrades=upgrades.HiddenSam2,        crates={},flavorText=flavor.hidden}),
	hidden3				= ZoneCommander:new({facility='none', zone='Hidden3',        			 side=1, level=25, upgrades=upgrades.HiddenSam3,        crates={},flavorText=flavor.hidden}),
	hidden4				= ZoneCommander:new({facility='none', zone='Hidden4',        			 side=1, level=25, upgrades=upgrades.HiddenSam4,        crates={},flavorText=flavor.hidden}),
	hiddenewr			= ZoneCommander:new({facility='none', zone='HiddenEWR',        			 side=1, level=25, upgrades=upgrades.EWRMantisNet,      crates={},flavorText=flavor.hidden}),
	samalpha			= ZoneCommander:new({facility='none', zone='SAM Site Alpha',        		 side=1, size='sam2', level=25, upgrades=upgrades.samfixedalpha,     crates={},flavorText=flavor.samalpha}),
	sambravo			= ZoneCommander:new({facility='none', zone='SAM Site Bravo',        		 side=1, size='sam2', level=25, upgrades=upgrades.samfixedbravo,     crates={},flavorText=flavor.sambravo}),
	samcharlie			= ZoneCommander:new({facility='none', zone='SAM Site Charlie',        	 side=1, size='sam2', level=25, upgrades=upgrades.samfixedcharlie,   crates={},flavorText=flavor.samcharlie}),
	--samdelta			= ZoneCommander:new({zone='SAM Site Delta',        		 side=1, level=25, upgrades=upgrades.samfixeddelta,     crates={},flavorText=flavor.samdelta}),
	samjamsheed			= ZoneCommander:new({facility='none', zone='Jamsheed SAM Site',        	 side=1, size='samspecial', level=25, upgrades=upgrades.samjamsheed,     	crates={},flavorText=flavor.samjamsheed}),
	hiddenground1 		= ZoneCommander:new({zone='HiddenGround1', side=0, facility='none', level=25, upgrades=upgrades.hidden2Group, crates={}, flavorText=flavor.hiddenground1, NeutralAtStart=true}),
	hiddenground2		= ZoneCommander:new({zone='HiddenGround2', side=0, facility='none', level=25, upgrades=upgrades.hidden3Group, crates={}, flavorText=flavor.hiddenground2, NeutralAtStart=true}),
	hiddenground3 		= ZoneCommander:new({zone='HiddenGround3', side=0, facility='none', level=25, upgrades=upgrades.hidden4Group, crates={}, flavorText=flavor.hiddenground3, NeutralAtStart=true}),

}

-- Guaranteed SAMs apply only to these starting Blue zones.
if zones.alpha.side == 2 then
	zones.alpha._legacyAuthoredBlueUpgrades = UTILS.DeepCopy(zones.alpha.upgrades.blue)
	table.insert(zones.alpha.upgrades.blue, { n = ColdWarTechEra and 'Blue SAM HAWK' or 'Blue SAM NASAMS', p = true })
end
if zones.bagram.side == 2 then
	if ColdWarTechEra then
		zones.bagram.upgrades.blue[3] = { n = zones.bagram.upgrades.blue[3], p = true }
	else
		zones.bagram._legacyAuthoredBlueUpgrades = UTILS.DeepCopy(zones.bagram.upgrades.blue)
		table.insert(zones.bagram.upgrades.blue, { n = 'Blue SAM NASAMS', p = true })
	end
end
----------------------end zone definitions-----------------------------
---------------------------------begin template definitions (this defines templates for coldwar and modern)-----------------------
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

--------------------------end template swaps---------------------------
--------------------begin altitude definitions (math to define altitudes for various calls)---------------------
function CasAltitude() return math.random(15,25)*1000 end
function CapAltitude() return math.random(22,32)*1000 end
function SeadAltitude() return math.random(25,33)*1000 end
function RunwayStrikeAltitude() return math.random(23,28)*1000 end
-------------------------end altitude definitions----------------------
---------------Zones + GroupCommander routes --------------------

zones.insurgentkunar:addGroups({
    DirectorCapability:new({name='insurgentkunar-attack-FOBKunar', mission='attack', template='InsurgentConvoy', targetzone='FOB Kunar',type='surface'}),
})

zones.insurgentchimozay:addGroups({
    DirectorCapability:new({name='insurgentchimozay-attack-Farah', mission='attack', template='InsurgentConvoy', targetzone='Farah',type='surface'}),
})

-- Insurgent Base Nili (insurgent) -> connects to: Tarinkot
zones.insurgentnili:addGroups({
    DirectorCapability:new({name='insurgentnili-attack-Tarinkot', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Tarinkot'}),
})

-- Insurgent Base Alpha (insurgent) -> connects to: Tarinkot
zones.insurgentalpha:addGroups({
    DirectorCapability:new({name='insurgentalpha-attack-Tarinkot', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Tarinkot'}),
})

-- FOB Kunar (FOB) -> connects to: Jalalabad
zones.fobkunar:addGroups({
    DirectorCapability:new({name='fobkunar-attack-Jalalabad', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Jalalabad'}),
    DirectorCapability:new({name='fobkunar-supply-Jalalabad-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Jalalabad'}),
})

-- Checkpoint Kabul E (Checkpoint) -> connects to: Kabul, Checkpoint Kabul S
zones.checkpointkabule:addGroups({
    DirectorCapability:new({name='checkpointkabule-attack-Kabul-Cas', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Kabul'}),
    DirectorCapability:new({name='checkpointkabule-supply-CheckpointKabulSouth-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Kabul S'}),

    -- Surface attack routes
    GroupCommander:new({name='CheckpointKabulE-attack-Kabul', mission='attack', targetzone='Kabul', type='surface', FixedArty = true, SetActiveMission = true}),
})

-- Checkpoint Kabul W (Checkpoint) -> connects to: Kabul, Checkpoint Delta
zones.checkpointkabulw:addGroups({
    DirectorCapability:new({name='checkpointkabulw-attack-CheckpointDelta', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Checkpoint Delta'}),
    DirectorCapability:new({name='checkpointkabulw-supply-Kabul-helo',      mission='supply', template='HeloSupplyTemplate', targetzone='Kabul'}),
    DirectorCapability:new({name='checkpointkabulw-supply-CheckpointDelta-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Delta'}),

    -- Surface attack routes
    DirectorCapability:new({name='CheckpointKabulW-attack-Kabul', mission='attack',template='AttackConvoy', targetzone='Kabul', type='surface'}),
})

-- Checkpoint Kabul S (Checkpoint) -> connects to: Kabul, Checkpoint Kabul E, Checkpoint Delta
zones.kabulsouth:addGroups({
    DirectorCapability:new({name='kabulsouth-attack-Kabul',            mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Kabul'}),
    DirectorCapability:new({name='kabulsouth-attack-CheckpointKabulE', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Checkpoint Kabul E'}),
    DirectorCapability:new({name='kabulsouth-attack-CheckpointDelta',  mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Checkpoint Delta'}),

    DirectorCapability:new({name='kabulsouth-supply-Kabul-helo',            mission='supply', template='HeloSupplyTemplate', targetzone='Kabul'}),
    DirectorCapability:new({name='kabulsouth-supply-CheckpointKabulE-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Kabul E'}),
    DirectorCapability:new({name='kabulsouth-supply-CheckpointDelta-helo',  mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Delta'}),

    -- Surface attack routes
    DirectorCapability:new({name='CheckpointKabulS-attack-Kabul',  mission='attack',template='AttackConvoy', targetzone='Kabul',  type='surface'}),
})

-- Checkpoint Delta (Checkpoint) -> connects to: Ghazni Heliport, Checkpoint Kabul S, Checkpoint Kabul W, Kabul
zones.delta:addGroups({
    DirectorCapability:new({name='delta-attack-Ghazni Heliport',       mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Ghazni Heliport'}),
    DirectorCapability:new({name='delta-attack-CheckpointKabulSouth',  mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Checkpoint Kabul S'}),
    DirectorCapability:new({name='delta-attack-CheckpointKabulW',      mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Checkpoint Kabul W'}),
    DirectorCapability:new({name='delta-attack-Kabul',                 mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Kabul'}),

    DirectorCapability:new({name='delta-supply-GhazniHeliport-helo',         mission='supply', template='HeloSupplyTemplate', targetzone='Ghazni Heliport'}),
    DirectorCapability:new({name='delta-supply-CheckpointKabulSouth-helo',   mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Kabul S'}),
    DirectorCapability:new({name='delta-supply-CheckpointKabulW-helo',       mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Kabul W'}),
    DirectorCapability:new({name='delta-supply-Kabul-helo',                  mission='supply', template='HeloSupplyTemplate', targetzone='Kabul'}),

    -- Surface attack routes
    GroupCommander:new({name='CheckpointDelta-attack-GhazniHeliport', mission='attack', targetzone='Ghazni Heliport', type='surface', FixedArty = true, SetActiveMission = true}),
})

-- Checkpoint Charlie (Checkpoint) -> connects to: Tarinkot, Checkpoint Bravo, Sharana, Ghazni Heliport
zones.charlie:addGroups({

    DirectorCapability:new({name='charlie-supply-Tarinkot-helo',        mission='supply', template='HeloSupplyTemplate', targetzone='Tarinkot'}),
    DirectorCapability:new({name='charlie-supply-CheckpointBravo-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Bravo'}),
    DirectorCapability:new({name='charlie-supply-Sharana-helo',         mission='supply', template='HeloSupplyTemplate', targetzone='Sharana'}),
    DirectorCapability:new({name='charlie-supply-GhazniHeliport-helo',  mission='supply', template='HeloSupplyTemplate', targetzone='Ghazni Heliport'}),

    -- Surface attack routes
    GroupCommander:new({name='CheckpointCharlie-attack-FOB-Bostick', mission='attack', targetzone='FOB-Bostick', type='surface', FixedArty = true, SetActiveMission = true}),
})

-- Checkpoint Bravo (Checkpoint) -> connects to: Tarinkot, Kandahar, Checkpoint Charlie, Insurgent Base Qalat
zones.bravo:addGroups({
    DirectorCapability:new({name='bravo-attack-Tarinkot',           mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Tarinkot'}),
    DirectorCapability:new({name='bravo-attack-Kandahar',           mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Kandahar'}),
    DirectorCapability:new({name='bravo-attack-CheckpointCharlie',  mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Checkpoint Charlie'}),
    DirectorCapability:new({name='bravo-attack-InsurgentBaseQalat', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Insurgent Base Qalat'}),

    DirectorCapability:new({name='bravo-supply-Tarinkot-helo',          mission='supply', template='HeloSupplyTemplate', targetzone='Tarinkot'}),
    DirectorCapability:new({name='bravo-supply-Kandahar-helo',          mission='supply', template='HeloSupplyTemplate', targetzone='Kandahar'}),
    DirectorCapability:new({name='bravo-supply-CheckpointCharlie-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Charlie'}),
    DirectorCapability:new({name='bravo-supply-InsurgentBaseQalat-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Insurgent Base Qalat'}),

    -- Surface attack routes
    GroupCommander:new({name='CheckpointBravo-attack-Tarinkot', mission='attack', targetzone='Tarinkot', type='surface', FixedArty = true, SetActiveMission = true}),
})

-- Checkpoint Alpha (Checkpoint) -> connects to: Camp Bastion, Bost, Tarinkot, Kandahar
zones.alpha:addGroups({
    DirectorCapability:new({name='alpha-attack-CampBastion', mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Camp Bastion'}),
    DirectorCapability:new({name='alpha-attack-Bost',        mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Bost'}),
    DirectorCapability:new({name='alpha-attack-Tarinkot',    mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Tarinkot'}),
    DirectorCapability:new({name='alpha-attack-Kandahar',    mission='attack', template='CasHeloTemplate', MissionType='CAS', targetzone='Kandahar'}),

    DirectorCapability:new({name='alpha-supply-CampBastion-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Camp Bastion'}),
    DirectorCapability:new({name='alpha-supply-Bost-helo',        mission='supply', template='HeloSupplyTemplate', targetzone='Bost'}),
    DirectorCapability:new({name='alpha-supply-Tarinkot-helo',    mission='supply', template='HeloSupplyTemplate', targetzone='Tarinkot'}),
    DirectorCapability:new({name='alpha-supply-Kandahar-helo',    mission='supply', template='HeloSupplyTemplate', targetzone='Kandahar'}),
})

-- JALALABAD (airport) -> connects to: Checkpoint Kabul E, FOB Kunar, Gardez
zones.jalalabad:addGroups({
    DirectorCapability:new({name='jalalabad-supply-CheckpointKabulE-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Kabul E'}),
    DirectorCapability:new({name='jalalabad-supply-FOBKunar-helo',         mission='supply', template='HeloSupplyTemplate', targetzone='FOB Kunar'}),
    DirectorCapability:new({name='jalalabad-supply-Gardez-helo',           mission='supply', template='HeloSupplyTemplate', targetzone='Gardez'}),

    DirectorCapability:new({name='jalalabad-supply-Bagram-plane', mission='supply', template='PlaneSupplyTemplate', targetzone='Bagram'}),
    DirectorCapability:new({name='jalalabad-supply-Kabul-plane',mission='supply', template='PlaneSupplyTemplate', targetzone='Kabul'}),
    DirectorCapability:new({name='jalalabad-supply-Tarinkot-plane', mission='supply', template='PlaneSupplyTemplate', targetzone='Tarinkot'}),
    DirectorCapability:new({name='jalalabad-supply-Maymana Zahiraddin Faryabi-plane', mission='supply', template='PlaneSupplyTemplate', targetzone='Maymana Zahiraddin Faryabi'}),

    DirectorCapability:new({name='jalalabad-attack-CheckpointKabulE-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Kabul E', Altitude = CapAltitude()}),
    DirectorCapability:new({name='jalalabad-attack-CheckpointKabulE-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Checkpoint Kabul E', Altitude = CasAltitude()}),
    DirectorCapability:new({name='jalalabad-patrol-CheckpointKabulE-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Kabul E', Altitude = CapAltitude()}),

    DirectorCapability:new({name='jalalabad-attack-FOBKunar-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='FOB Kunar', Altitude = CapAltitude()}),
    DirectorCapability:new({name='jalalabad-attack-FOBKunar-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='FOB Kunar', Altitude = CasAltitude()}),
    DirectorCapability:new({name='jalalabad-patrol-FOBKunar-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='FOB Kunar', Altitude = CapAltitude()}),

    DirectorCapability:new({name='jalalabad-attack-Gardez-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Gardez', Altitude = CapAltitude()}),
    DirectorCapability:new({name='jalalabad-attack-Gardez-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Gardez', Altitude = CasAltitude()}),
    DirectorCapability:new({name='jalalabad-patrol-Gardez-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Gardez', Altitude = CapAltitude()}),
})

-- KABUL (airport) -> connects to: Checkpoint Kabul E, Checkpoint Kabul S, Checkpoint Kabul W, Checkpoint Delta, Bamyan, Bagram
zones.kabul:addGroups({
    DirectorCapability:new({name='kabul-supply-CheckpointKabulE-helo',     mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Kabul E'}),
    DirectorCapability:new({name='kabul-supply-CheckpointKabulSouth-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Kabul S'}),
    DirectorCapability:new({name='kabul-supply-CheckpointKabulW-helo',     mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Kabul W'}),
    DirectorCapability:new({name='kabul-supply-CheckpointDelta-helo',      mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Delta'}),

    DirectorCapability:new({name='kabul-supply-Jalalabad-plane',                mission='supply', template='PlaneSupplyTemplate', targetzone='Jalalabad'}),
    DirectorCapability:new({name='kabul-supply-Bamyan-plane',                   mission='supply', template='PlaneSupplyTemplate', targetzone='Bamyan'}),
    DirectorCapability:new({name='kabul-supply-Bamyan',                   mission='supply', template='HeloSupplyTemplate', targetzone='Bamyan'}),
    DirectorCapability:new({name='kabul-supply-Gardez-plane',                   mission='supply', template='PlaneSupplyTemplate', targetzone='Gardez'}),
    DirectorCapability:new({name='kabul-supply-Dwyer-plane',                    mission='supply', template='PlaneSupplyTemplate', targetzone='Dwyer'}),

    DirectorCapability:new({name='kabul-attack-CheckpointKabulE-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Kabul E', Altitude = CapAltitude()}),
    DirectorCapability:new({name='kabul-attack-CheckpointKabulE-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Checkpoint Kabul E', Altitude = CasAltitude()}),
    DirectorCapability:new({name='kabul-patrol-CheckpointKabulE-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Kabul E', Altitude = CapAltitude()}),

    DirectorCapability:new({name='kabul-attack-CheckpointKabulSouth-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Kabul S', Altitude = CapAltitude()}),
    DirectorCapability:new({name='kabul-attack-CheckpointKabulSouth-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Checkpoint Kabul S', Altitude = CasAltitude()}),
    DirectorCapability:new({name='kabul-patrol-CheckpointKabulSouth-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Kabul S', Altitude = CapAltitude()}),

    DirectorCapability:new({name='kabul-attack-CheckpointKabulW-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Kabul W', Altitude = CapAltitude()}),
    DirectorCapability:new({name='kabul-attack-CheckpointKabulW-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Checkpoint Kabul W', Altitude = CasAltitude()}),
    DirectorCapability:new({name='kabul-patrol-CheckpointKabulW-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Kabul W', Altitude = CapAltitude()}),

    DirectorCapability:new({name='kabul-attack-CheckpointDelta-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Delta', Altitude = CapAltitude()}),
    DirectorCapability:new({name='kabul-attack-CheckpointDelta-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Checkpoint Delta', Altitude = CasAltitude()}),
    DirectorCapability:new({name='kabul-patrol-CheckpointDelta-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Delta', Altitude = CapAltitude()}),

    DirectorCapability:new({name='kabul-attack-Bamyan-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Bamyan', Altitude = CapAltitude()}),
    DirectorCapability:new({name='kabul-attack-Bamyan-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Bamyan', Altitude = CasAltitude()}),
    DirectorCapability:new({name='kabul-patrol-Bamyan-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Bamyan', Altitude = CapAltitude()}),

    DirectorCapability:new({name='kabul-attack-Bagram-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Bagram', Altitude = CapAltitude()}),
    DirectorCapability:new({name='kabul-attack-Bagram-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Bagram', Altitude = CasAltitude()}),
    DirectorCapability:new({name='kabul-patrol-Bagram-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Bagram', Altitude = CapAltitude()}),

    -- Surface attack routes
    DirectorCapability:new({name='Kabul-attack-CheckpointKabulW', mission='attack',template='AttackConvoy', targetzone='Checkpoint Kabul W', type='surface'}),
    DirectorCapability:new({name='Kabul-attack-CheckpointKabulS', mission='attack',template='AttackConvoy', targetzone='Checkpoint Kabul S', type='surface'}),
    DirectorCapability:new({name='Kabul-attack-CheckpointKabulE', mission='attack',template='AttackConvoy', targetzone='Checkpoint Kabul E', type='surface'}),
})

-- GARDEZ (airport) -> connects to: Jalalabad, Checkpoint Kabul S, Sharana, Ghazni Heliport
zones.gardez:addGroups({
    DirectorCapability:new({name='gardez-supply-CheckpointKabulSouth-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Kabul S'}),

   -- Surface attack routes
    GroupCommander:new({name='Gardez-Trapsetup-CheckPointDelta', mission='attack', targetzone='Checkpoint Delta', type='surface'}),
})

-- GHAZNI HELIPORT (airport) -> connects to: Checkpoint Charlie, Gardez, Checkpoint Delta, Sharana
zones.ghazniheliport:addGroups({
    DirectorCapability:new({name='ghazniheliport-supply-CheckpointCharlie-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Charlie'}),
    DirectorCapability:new({name='ghazniheliport-supply-Gardez-helo',            mission='supply', template='HeloSupplyTemplate', targetzone='Gardez'}),
    DirectorCapability:new({name='ghazniheliport-supply-CheckpointDelta-helo',   mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Delta'}),
    DirectorCapability:new({name='ghazniheliport-supply-Sharana-helo',           mission='supply', template='HeloSupplyTemplate', targetzone='Sharana'}),

    -- GroupCommander:new({name='ghazniheliport-attack-CheckpointCharlie-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Charlie', Altitude = CapAltitude()}),
    -- GroupCommander:new({name='ghazniheliport-attack-CheckpointCharlie-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Checkpoint Charlie', Altitude = CasAltitude()}),
    -- GroupCommander:new({name='ghazniheliport-attack-CheckpointCharlie-sead', mission='attack', template='SeadPlaneTemplate', MissionType='SEAD', targetzone='Checkpoint Charlie', Altitude = SeadAltitude()}),
    -- GroupCommander:new({name='ghazniheliport-patrol-CheckpointCharlie-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Charlie', Altitude = CapAltitude()}),

    -- GroupCommander:new({name='ghazniheliport-attack-Gardez-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Gardez', Altitude = CapAltitude()}),
    -- GroupCommander:new({name='ghazniheliport-attack-Gardez-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Gardez', Altitude = CasAltitude()}),
    -- GroupCommander:new({name='ghazniheliport-attack-Gardez-sead', mission='attack', template='SeadPlaneTemplate', MissionType='SEAD', targetzone='Gardez', Altitude = SeadAltitude()}),
    -- GroupCommander:new({name='ghazniheliport-patrol-Gardez-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Gardez', Altitude = CapAltitude()}),

    -- GroupCommander:new({name='ghazniheliport-attack-CheckpointDelta-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Delta', Altitude = CapAltitude()}),
    -- GroupCommander:new({name='ghazniheliport-attack-CheckpointDelta-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Checkpoint Delta', Altitude = CasAltitude()}),
    -- GroupCommander:new({name='ghazniheliport-attack-CheckpointDelta-sead', mission='attack', template='SeadPlaneTemplate', MissionType='SEAD', targetzone='Checkpoint Delta', Altitude = SeadAltitude()}),
    -- GroupCommander:new({name='ghazniheliport-patrol-CheckpointDelta-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Delta', Altitude = CapAltitude()}),

    -- Surface attack routes
    GroupCommander:new({name='GhazniHeliport-attack-CheckpointDelta', mission='attack', targetzone='Checkpoint Delta', type='surface'}),
})

-- SHARANA (airport) -> connects to: Ghazni Heliport, Gardez, Checkpoint Charlie
zones.sharana:addGroups({
    DirectorCapability:new({name='sharana-supply-GhazniHeliport-helo',    mission='supply', template='HeloSupplyTemplate', targetzone='Ghazni Heliport'}),
    DirectorCapability:new({name='sharana-supply-Gardez-helo',            mission='supply', template='HeloSupplyTemplate', targetzone='Gardez'}),
    DirectorCapability:new({name='sharana-supply-CheckpointCharlie-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Charlie'}),
--[[ 
    DirectorCapability:new({name='sharana-attack-GhazniHeliport-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Ghazni Heliport', Altitude = CapAltitude()}),
    DirectorCapability:new({name='sharana-attack-GhazniHeliport-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Ghazni Heliport', Altitude = CasAltitude()}),
    DirectorCapability:new({name='sharana-patrol-GhazniHeliport-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Ghazni Heliport', Altitude = CapAltitude()}),

    DirectorCapability:new({name='sharana-attack-Gardez-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Gardez', Altitude = CapAltitude()}),
    DirectorCapability:new({name='sharana-attack-Gardez-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Gardez', Altitude = CasAltitude()}),
    DirectorCapability:new({name='sharana-patrol-Gardez-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Gardez', Altitude = CapAltitude()}),

    DirectorCapability:new({name='sharana-attack-CheckpointCharlie-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Charlie', Altitude = CapAltitude()}),
    DirectorCapability:new({name='sharana-attack-CheckpointCharlie-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Checkpoint Charlie', Altitude = CasAltitude()}),
    DirectorCapability:new({name='sharana-patrol-CheckpointCharlie-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Charlie', Altitude = CapAltitude()}),
 ]]
    -- Surface attack routes
    GroupCommander:new({name='Sharana-attack-FOB-Bostick',     mission='attack', targetzone='FOB-Bostick',     type='surface'}),
    DirectorCapability:new({name='Sharana-attack-Ghazni Heliport', mission='attack',template='AttackConvoy', targetzone='Ghazni Heliport', type='surface'}),
})

-- TARINKOT (airport) -> connects to: Checkpoint Charlie, Checkpoint Bravo, Kandahar, Checkpoint Alpha
zones.tarinkot:addGroups({
    DirectorCapability:new({name='tarinkot-supply-CheckpointCharlie-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Charlie'}),
    DirectorCapability:new({name='tarinkot-supply-CheckpointBravo-helo',   mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Bravo'}),
    DirectorCapability:new({name='tarinkot-supply-CheckpointAlpha-helo',   mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Alpha'}),

    -- Plane supply routes (allowed plane-source)
    DirectorCapability:new({name='tarinkot-supply-Kandahar-plane', mission='supply', template='PlaneSupplyTemplate', targetzone='Kandahar'}),
    DirectorCapability:new({name='tarinkot-supply-Camp Bastion-plane', mission='supply', template='PlaneSupplyTemplate', targetzone='Camp Bastion'}),

    DirectorCapability:new({name='tarinkot-attack-CheckpointCharlie-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Charlie', Altitude = CapAltitude()}),
    DirectorCapability:new({name='tarinkot-attack-CheckpointCharlie-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Checkpoint Charlie', Altitude = CasAltitude()}),
    DirectorCapability:new({name='tarinkot-patrol-CheckpointCharlie-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Charlie', Altitude = CapAltitude()}),

    DirectorCapability:new({name='tarinkot-attack-CheckpointBravo-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Bravo', Altitude = CapAltitude()}),
    DirectorCapability:new({name='tarinkot-attack-CheckpointBravo-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Checkpoint Bravo', Altitude = CasAltitude()}),
    DirectorCapability:new({name='tarinkot-patrol-CheckpointBravo-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Bravo', Altitude = CapAltitude()}),

    DirectorCapability:new({name='tarinkot-attack-Kandahar-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Kandahar', Altitude = CapAltitude()}),
    DirectorCapability:new({name='tarinkot-attack-Kandahar-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Kandahar', Altitude = CasAltitude()}),
    DirectorCapability:new({name='tarinkot-patrol-Kandahar-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Kandahar', Altitude = CapAltitude()}),

    DirectorCapability:new({name='tarinkot-attack-CheckpointAlpha-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Alpha', Altitude = CapAltitude()}),
    DirectorCapability:new({name='tarinkot-attack-CheckpointAlpha-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Checkpoint Alpha', Altitude = CasAltitude()}),
})

-- BOST (airport) -> connects to: Dwyer, Camp Bastion, Checkpoint Alpha
zones.bost:addGroups({
    DirectorCapability:new({name='bost-supply-Dwyer-helo',           mission='supply', template='HeloSupplyTemplate', targetzone='Dwyer'}),
    DirectorCapability:new({name='bost-supply-Camp Bastion-helo',    mission='supply', template='HeloSupplyTemplate', targetzone='Camp Bastion'}),
    DirectorCapability:new({name='bost-supply-CheckpointAlpha-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Alpha'}),

    DirectorCapability:new({name='bost-attack-Dwyer-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Dwyer', Altitude = CapAltitude()}),
    DirectorCapability:new({name='bost-attack-Dwyer-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Dwyer', Altitude = CasAltitude()}),
    DirectorCapability:new({name='bost-patrol-Dwyer-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Dwyer', Altitude = CapAltitude()}),

    DirectorCapability:new({name='bost-attack-CampBastion-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Camp Bastion', Altitude = CapAltitude()}),
    DirectorCapability:new({name='bost-attack-CampBastion-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Camp Bastion', Altitude = CasAltitude()}),
    DirectorCapability:new({name='bost-patrol-CampBastion-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Camp Bastion', Altitude = CapAltitude()}),

    DirectorCapability:new({name='bost-attack-CheckpointAlpha-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Alpha', Altitude = CapAltitude()}),
    DirectorCapability:new({name='bost-attack-CheckpointAlpha-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Checkpoint Alpha', Altitude = CasAltitude()}),
    DirectorCapability:new({name='bost-patrol-CheckpointAlpha-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Alpha', Altitude = CapAltitude()}),

    -- Surface attack routes
    DirectorCapability:new({name='Bost-attack-CampBastion',     mission='attack',template='AttackConvoy', targetzone='Camp Bastion', type='surface'}),
    DirectorCapability:new({name='Bost-attack-CheckpointAlpha', mission='attack', targetzone='Checkpoint Alpha',template='AttackConvoy', type='surface'}),
    DirectorCapability:new({name='Bost-attack-Dwyer',           mission='attack',template='AttackConvoy', targetzone='Dwyer', type='surface'}),
})

-- CAMP BASTION (airport) -> connects to: Checkpoint Alpha, Bost, Nimroz, Dwyer
zones.campbastion:addGroups({
    DirectorCapability:new({name='campbastion-supply-Checkpoint Alpha-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Alpha'}),
    DirectorCapability:new({name='campbastion-supply-Bost-helo',             mission='supply', template='HeloSupplyTemplate', targetzone='Bost'}),

    -- Plane supply routes (allowed plane-source)
    DirectorCapability:new({name='campbastion-supply-Dwyer-plane', mission='supply', template='PlaneSupplyTemplate', targetzone='Dwyer'}),

    DirectorCapability:new({name='campbastion-attack-CheckpointAlpha-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Alpha', Altitude = CapAltitude()}),
    DirectorCapability:new({name='campbastion-attack-CheckpointAlpha-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Checkpoint Alpha', Altitude = CasAltitude()}),
    DirectorCapability:new({name='campbastion-patrol-CheckpointAlpha-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Alpha', Altitude = CapAltitude()}),

    DirectorCapability:new({name='campbastion-attack-Bost-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Bost', Altitude = CapAltitude()}),
    DirectorCapability:new({name='campbastion-attack-Bost-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Bost', Altitude = CasAltitude()}),
    DirectorCapability:new({name='campbastion-patrol-Bost-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Bost', Altitude = CapAltitude()}),

    DirectorCapability:new({name='campbastion-attack-Nimroz-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Nimroz', Altitude = CapAltitude()}),
    DirectorCapability:new({name='campbastion-attack-Nimroz-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Nimroz', Altitude = CasAltitude()}),
    DirectorCapability:new({name='campbastion-patrol-Nimroz-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Nimroz', Altitude = CapAltitude()}),

    DirectorCapability:new({name='campbastion-attack-Dwyer-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Dwyer', Altitude = CapAltitude()}),
    DirectorCapability:new({name='campbastion-attack-Dwyer-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Dwyer', Altitude = CasAltitude()}),
    DirectorCapability:new({name='campbastion-patrol-Dwyer-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Dwyer', Altitude = CapAltitude()}),

    -- Surface attack routes
    DirectorCapability:new({name='CampBastion-attack-Bost',  mission='attack',template='AttackConvoy', targetzone='Bost', type='surface'}),
})

-- DWYER (airport) -> connects to: Bost, Camp Bastion, Nimroz
zones.dwyer:addGroups({
    DirectorCapability:new({name='dwyer-supply-Bost-helo',         mission='supply', template='HeloSupplyTemplate', targetzone='Bost'}),

    DirectorCapability:new({name='dwyer-supply-Nimroz-helo',      mission='supply', template='HeloSupplyTemplate', targetzone='Nimroz'}),

    DirectorCapability:new({name='dwyer-attack-Bost-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Bost', Altitude = CapAltitude()}),
    DirectorCapability:new({name='dwyer-attack-Bost-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Bost', Altitude = CasAltitude()}),
    DirectorCapability:new({name='dwyer-patrol-Bost-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Bost', Altitude = CapAltitude()}),

    DirectorCapability:new({name='dwyer-attack-CampBastion-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Camp Bastion', Altitude = CapAltitude()}),
    DirectorCapability:new({name='dwyer-attack-CampBastion-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Camp Bastion', Altitude = CasAltitude()}),
    DirectorCapability:new({name='dwyer-patrol-CampBastion-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Camp Bastion', Altitude = CapAltitude()}),

    DirectorCapability:new({name='dwyer-attack-Nimroz-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Nimroz', Altitude = CapAltitude()}),
    DirectorCapability:new({name='dwyer-attack-Nimroz-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Nimroz', Altitude = CasAltitude()}),
    DirectorCapability:new({name='dwyer-patrol-Nimroz-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Nimroz', Altitude = CapAltitude()}),
})

-- NIMROZ (airport) -> connects to: Dwyer, Farah, Camp Bastion
zones.nimroz:addGroups({
    DirectorCapability:new({name='nimroz-supply-Farah-helo',        mission='supply', template='HeloSupplyTemplate', targetzone='Farah'}),

    DirectorCapability:new({name='nimroz-attack-Dwyer-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Dwyer', Altitude = CapAltitude()}),
    DirectorCapability:new({name='nimroz-attack-Dwyer-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Dwyer', Altitude = CasAltitude()}),
    DirectorCapability:new({name='nimroz-patrol-Dwyer-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Dwyer', Altitude = CapAltitude()}),

    DirectorCapability:new({name='nimroz-attack-Farah-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Farah', Altitude = CapAltitude()}),
    DirectorCapability:new({name='nimroz-attack-Farah-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Farah', Altitude = CasAltitude()}),
    DirectorCapability:new({name='nimroz-patrol-Farah-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Farah', Altitude = CapAltitude()}),

    DirectorCapability:new({name='nimroz-attack-CampBastion-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Camp Bastion', Altitude = CapAltitude()}),
    DirectorCapability:new({name='nimroz-attack-CampBastion-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Camp Bastion', Altitude = CasAltitude()}),
    DirectorCapability:new({name='nimroz-patrol-CampBastion-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Camp Bastion', Altitude = CapAltitude()}),

    -- Surface attack routes
})

-- FARAH (airport) -> connects to: Nimroz, Shindand
zones.farah:addGroups({
    DirectorCapability:new({name='farah-supply-Nimroz-helo',   mission='supply', template='HeloSupplyTemplate', targetzone='Nimroz'}),
    DirectorCapability:new({name='farah-supply-Shindand-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Shindand', NotCargo=true}),

    DirectorCapability:new({name='farah-attack-Nimroz-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Nimroz', Altitude = CapAltitude()}),
    DirectorCapability:new({name='farah-attack-Nimroz-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Nimroz', Altitude = CasAltitude()}),
    DirectorCapability:new({name='farah-patrol-Nimroz-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Nimroz', Altitude = CapAltitude()}),

    DirectorCapability:new({name='farah-attack-Shindand-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Shindand', Altitude = CapAltitude()}),
    DirectorCapability:new({name='farah-attack-Shindand-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Shindand', Altitude = CasAltitude()}),
    DirectorCapability:new({name='farah-patrol-Shindand-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Shindand', Altitude = CapAltitude()}),

    -- Surface attack routes
})

-- SHINDAND (airport) -> connects to: Farah, Herat
local shindandAttackFOBAhmadShahMassoudArty = Era == 'Vietnam' and 'Shindand-attack-FOB-AhmadShahMassoud VT' or 'Shindand-attack-FOB-AhmadShahMassoud'
zones.shindand:addGroups({
    DirectorCapability:new({name='shindand-supply-Farah-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Farah'}),
    DirectorCapability:new({name='shindand-supply-Herat-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Herat'}),

    DirectorCapability:new({name='shindand-attack-Farah-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Farah', Altitude = CapAltitude()}),
    DirectorCapability:new({name='shindand-attack-Farah-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Farah', Altitude = CasAltitude()}),
    DirectorCapability:new({name='shindand-patrol-Farah-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Farah', Altitude = CapAltitude()}),

    DirectorCapability:new({name='shindand-attack-Herat-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Herat', Altitude = CapAltitude()}),
    DirectorCapability:new({name='shindand-attack-Herat-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Herat', Altitude = CasAltitude()}),
    DirectorCapability:new({name='shindand-patrol-Herat-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Herat', Altitude = CapAltitude()}),

    -- Surface attack routes
    GroupCommander:new({name='Shindand-attack-Herat', mission='attack', targetzone='Herat', type='surface', FixedArty = true, SetActiveMission = true}),
    GroupCommander:new({name=shindandAttackFOBAhmadShahMassoudArty, mission='attack', targetzone='FOB-Ahmad Shah Massoud', type='surface', FixedArty = true, SetActiveMission = true}),
})

-- HERAT (airport) -> connects to: Shindand, Qala i Naw
zones.herat:addGroups({
    DirectorCapability:new({name='herat-supply-QalaiNaw-helo',  mission='supply', template='HeloSupplyTemplate', targetzone='Qala i Naw'}),

    DirectorCapability:new({name='herat-attack-Shindand-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Shindand', Altitude = CapAltitude()}),
    DirectorCapability:new({name='herat-attack-Shindand-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Shindand', Altitude = CasAltitude()}),
    DirectorCapability:new({name='herat-patrol-Shindand-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Shindand', Altitude = CapAltitude()}),

    DirectorCapability:new({name='herat-attack-QalaiNaw-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Qala i Naw', Altitude = CapAltitude()}),
    DirectorCapability:new({name='herat-attack-QalaiNaw-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Qala i Naw', Altitude = CasAltitude()}),
    DirectorCapability:new({name='herat-patrol-QalaiNaw-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Qala i Naw', Altitude = CapAltitude()}),

    -- Surface attack routes
    GroupCommander:new({name='Herat-attack-Shindand', mission='attack', targetzone='Shindand', type='surface', FixedArty = true, SetActiveMission = true}),
})

-- QALA I NAW (airport) -> connects to: Herat, Maymana Zahiraddin Faryabi
zones.qalainaw:addGroups({
    DirectorCapability:new({name='qalainaw-supply-Herat-helo',   mission='supply', template='HeloSupplyTemplate', targetzone='Herat',ForceFromGround = true}),
    DirectorCapability:new({name='qalainaw-supply-Maymana-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Maymana Zahiraddin Faryabi',ForceFromGround = true}),

    DirectorCapability:new({name='qalainaw-attack-Herat-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Herat', Altitude = CapAltitude()}),
    DirectorCapability:new({name='qalainaw-attack-Herat-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Herat', Altitude = CasAltitude()}),
    DirectorCapability:new({name='qalainaw-patrol-Herat-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Herat', Altitude = CapAltitude()}),

    DirectorCapability:new({name='qalainaw-attack-Maymana-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Maymana Zahiraddin Faryabi', Altitude = CapAltitude()}),
    DirectorCapability:new({name='qalainaw-attack-Maymana-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Maymana Zahiraddin Faryabi', Altitude = CasAltitude()}),
    DirectorCapability:new({name='qalainaw-patrol-Maymana-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Maymana Zahiraddin Faryabi', Altitude = CapAltitude()}),
})

-- MAYMANA ZAHIRADDIN FARYABI (airport) -> connects to: QalaiNaw, Chaghcharan
zones.maymanazahiraddin:addGroups({
    DirectorCapability:new({name='maymana-supply-QalaiNaw-helo',    mission='supply', template='HeloSupplyTemplate', targetzone='Qala i Naw'}),
    DirectorCapability:new({name='maymana-supply-Chaghcharan-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Chaghcharan'}),


    DirectorCapability:new({name='maymana-attack-QalaINaw-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Qala i Naw', Altitude = CapAltitude()}),
    DirectorCapability:new({name='maymana-attack-QalaINaw-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Qala i Naw', Altitude = CasAltitude()}),
    DirectorCapability:new({name='maymana-patrol-QalaINaw-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Qala i Naw', Altitude = CapAltitude()}),

    DirectorCapability:new({name='maymana-attack-Chaghcharan-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Chaghcharan', Altitude = CapAltitude()}),
    DirectorCapability:new({name='maymana-attack-Chaghcharan-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Chaghcharan', Altitude = CasAltitude()}),
    DirectorCapability:new({name='maymana-patrol-Chaghcharan-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Chaghcharan', Altitude = CapAltitude()}),

    -- Surface attack routes
    GroupCommander:new({name='Maymana-attack-FOBHamidKarzai', mission='attack', targetzone='FOB-Hamid Karzai', type='surface', FixedArty = true, SetActiveMission = true}),
	DirectorCapability:new({name='Maymana-attack-FOB-Delaram-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='FOB-Delaram', type='surface',artilleryRangeNm= 7,SetActiveMission = true}),

})
zones.hamidkarzai:addGroups({
	DirectorCapability:new({name='FOBHamidKarzai-supply-Maymana', mission='supply', template='HeloSupplyTemplate', targetzone='Maymana Zahiraddin Faryabi', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
	DirectorCapability:new({name='FOBHamidKarzai-supply-QalaiNaw', mission='supply', template='HeloSupplyTemplate', targetzone='Qala i Naw', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
})

zones.delaram:addGroups({
	DirectorCapability:new({name='delaram-supply-Maymana', mission='supply', template='HeloSupplyTemplate', targetzone='Maymana Zahiraddin Faryabi', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
	DirectorCapability:new({name='delaram-supply-chaghcharan', mission='supply', template='HeloSupplyTemplate', targetzone='Chaghcharan', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
})

zones.javidbasharat:addGroups({
	DirectorCapability:new({name='javidbasharat-supply-chaghcharan', mission='supply', template='HeloSupplyTemplate', targetzone='Chaghcharan', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
	DirectorCapability:new({name='javidbasharat-supply-bamyan', mission='supply', template='HeloSupplyTemplate', targetzone='Bamyan', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
})

zones.bostick:addGroups({
	DirectorCapability:new({name='bostick-supply-Sharana', mission='supply', template='HeloSupplyTemplate', targetzone='Sharana', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
	DirectorCapability:new({name='bostick-supply-charlie', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Charlie', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
})

zones.faridbasharat:addGroups({
	DirectorCapability:new({name='faridbasharat-supply-Jalalabad', mission='supply', template='HeloSupplyTemplate', targetzone='Jalalabad', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
	DirectorCapability:new({name='faridbasharat-supply-Gardez', mission='supply', template='HeloSupplyTemplate', targetzone='Gardez', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
})

zones.shank:addGroups({
	DirectorCapability:new({name='Shank-supply-Bravo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Bravo', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
	DirectorCapability:new({name='Shank-supply-Charlie', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Charlie', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
})

zones.fenty:addGroups({
	DirectorCapability:new({name='Fenty-supply-Bravo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Bravo', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
	DirectorCapability:new({name='Fenty-supply-Tarinkot', mission='supply', template='HeloSupplyTemplate', targetzone='Tarinkot', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
	DirectorCapability:new({name='Fenty-supply-Kandahar', mission='supply', template='HeloSupplyTemplate', targetzone='Kandahar', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
})

zones.jamsheed:addGroups({
	DirectorCapability:new({name='Jamsheed-supply-Farah', mission='supply', template='HeloSupplyTemplate', targetzone='Farah', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
	DirectorCapability:new({name='Jamsheed-supply-Nimroz', mission='supply', template='HeloSupplyTemplate', targetzone='Nimroz', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
	DirectorCapability:new({name='Jamsheed-supply-Dwyer', mission='supply', template='HeloSupplyTemplate', targetzone='Dwyer', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
	DirectorCapability:new({name='Jamsheed-supply-Camp Bastion', mission='supply', template='HeloSupplyTemplate', targetzone='Camp Bastion', Bluecondition = function(self) return self.side == 2 end, ShopLaunchOnly=true }),
})

-- CHAGHCHARAN (airport) -> connects to: Maymana Zahiraddin Faryabi, Bamyan
local chaghcharanAttackFOBDelaramArty = Era == 'Vietnam' and 'Chaghcharan-attack-FOBDelaram VT' or 'Chaghcharan-attack-FOBDelaram'
zones.chaghcharan:addGroups({
    DirectorCapability:new({name='chaghcharan-supply-Maymana-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Maymana Zahiraddin Faryabi'}),
    DirectorCapability:new({name='chaghcharan-supply-Bamyan-helo',  mission='supply', template='HeloSupplyTemplate', targetzone='Bamyan'}),

    DirectorCapability:new({name='chaghcharan-attack-Maymana-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Maymana Zahiraddin Faryabi', Altitude = CapAltitude()}),
    DirectorCapability:new({name='chaghcharan-attack-Maymana-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Maymana Zahiraddin Faryabi', Altitude = CasAltitude()}),
    DirectorCapability:new({name='chaghcharan-patrol-Maymana-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Maymana Zahiraddin Faryabi', Altitude = CapAltitude()}),

    DirectorCapability:new({name='chaghcharan-attack-Bamyan-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Bamyan', Altitude = CapAltitude()}),
    DirectorCapability:new({name='chaghcharan-attack-Bamyan-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Bamyan', Altitude = CasAltitude()}),
    DirectorCapability:new({name='chaghcharan-patrol-Bamyan-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Bamyan', Altitude = CapAltitude()}),

    -- Surface attack routes
    GroupCommander:new({name=chaghcharanAttackFOBDelaramArty,  mission='attack', targetzone='FOB-Delaram', type='surface', FixedArty = true, SetActiveMission = true}),
	DirectorCapability:new({name='Chaghcharan-attack-FOB-Javid-Arty', mission='attack',template='ArtilleryConvoyLong',MissionType='ARTY',Reward=250, targetzone='FOB-Javid Basharat', type='surface',artilleryRangeNm= 7,SetActiveMission = true}),

})

-- BAMYAN (airport) -> connects to: Chaghcharan, Kabul, Bagram
zones.bamyan:addGroups({
    DirectorCapability:new({name='bamyan-supply-Kabul-helo',mission='supply', template='HeloSupplyTemplate', targetzone='Kabul'}),

    DirectorCapability:new({name='bamyan-supply-Bagram', mission='supply', template='HeloSupplyTemplate', targetzone='Bagram'}),

    DirectorCapability:new({name='bamyan-attack-Chaghcharan-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Chaghcharan', Altitude = CapAltitude()}),
    DirectorCapability:new({name='bamyan-attack-Chaghcharan-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Chaghcharan', Altitude = CasAltitude()}),
    DirectorCapability:new({name='bamyan-patrol-Chaghcharan-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Chaghcharan', Altitude = CapAltitude()}),

    DirectorCapability:new({name='bamyan-attack-Kabul-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Kabul', Altitude = CapAltitude()}),
    DirectorCapability:new({name='bamyan-attack-Kabul-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Kabul', Altitude = CasAltitude()}),
    DirectorCapability:new({name='bamyan-patrol-Kabul-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Kabul', Altitude = CapAltitude()}),

    DirectorCapability:new({name='bamyan-attack-Bagram-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Bagram', Altitude = CapAltitude()}),
    DirectorCapability:new({name='bamyan-attack-Bagram-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Bagram', Altitude = CasAltitude()}),
    DirectorCapability:new({name='bamyan-patrol-Bagram-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Bagram', Altitude = CapAltitude()}),

    -- Surface attack routes
    GroupCommander:new({name='Bamyan-attack-FOB-JavidBasharat',  mission='attack', targetzone='FOB-Javid Basharat',  type='surface', FixedArty = true, SetActiveMission = true}),
})

-- BAGRAM (airport) -> connects to: Kabul, Bamyan, Kandahar
zones.bagram:addGroups({
    DirectorCapability:new({name='bagram-supply-Kabul-plane',      mission='supply', template='SupplyConvoy', targetzone='Kabul',type='surface'}),
    DirectorCapability:new({name='bagram-supply-Jalalabad-plane',  mission='supply', template='PlaneSupplyTemplate', targetzone='Jalalabad'}),
    DirectorCapability:new({name='bagram-supply-Bamyan-plane',     mission='supply', template='PlaneSupplyTemplate', targetzone='Bamyan'}),

    DirectorCapability:new({name='bagram-attack-Kabul-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Kabul', Altitude = CapAltitude()}),
    DirectorCapability:new({name='bagram-attack-Kabul-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Kabul', Altitude = CasAltitude()}),
    DirectorCapability:new({name='bagram-patrol-Kabul-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Kabul', Altitude = CapAltitude()}),

    DirectorCapability:new({name='bagram-attack-Bamyan-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Bamyan', Altitude = CapAltitude()}),
    DirectorCapability:new({name='bagram-attack-Bamyan-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Bamyan', Altitude = CasAltitude()}),
    DirectorCapability:new({name='bagram-patrol-Bamyan-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Bamyan', Altitude = CapAltitude()}),

    DirectorCapability:new({name='bagram-attack-Kandahar-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Kandahar', Altitude = CapAltitude()}),
    DirectorCapability:new({name='bagram-attack-Kandahar-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Kandahar', Altitude = CasAltitude()}),
    DirectorCapability:new({name='bagram-patrol-Kandahar-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Kandahar', Altitude = CapAltitude()}),

    -- Surface attack routes
    GroupCommander:new({name='Bagram-attack-Kabul',  mission='attack', targetzone='Kabul',  type='surface', FixedArty = true, SetActiveMission = true}),
})

-- KANDAHAR (airport) -> connects to: Tarinkot, Checkpoint Bravo, Checkpoint Alpha
zones.kandahar:addGroups({
    DirectorCapability:new({name='kandahar-supply-CheckpointBravo-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Bravo'}),
    DirectorCapability:new({name='kandahar-supply-CheckpointAlpha-helo', mission='supply', template='HeloSupplyTemplate', targetzone='Checkpoint Alpha'}),

    DirectorCapability:new({name='kandahar-supply-Tarinkot-plane',   mission='supply', template='PlaneSupplyTemplate', targetzone='Tarinkot'}),
    DirectorCapability:new({name='kandahar-supply-Dwyer-plane',      mission='supply', template='PlaneSupplyTemplate', targetzone='Dwyer'}),
    DirectorCapability:new({name='kandahar-supply-Shindand-plane',   mission='supply', template='PlaneSupplyTemplate', targetzone='Shindand'}),
    DirectorCapability:new({name='kandahar-supply-Kabul-plane',      mission='supply', template='PlaneSupplyTemplate', targetzone='Kabul'}),

    DirectorCapability:new({name='kandahar-attack-Tarinkot-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Tarinkot', Altitude = CapAltitude()}),
    DirectorCapability:new({name='kandahar-attack-Tarinkot-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Tarinkot', Altitude = CasAltitude()}),
    DirectorCapability:new({name='kandahar-patrol-Tarinkot-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Tarinkot', Altitude = CapAltitude()}),

    DirectorCapability:new({name='kandahar-attack-CheckpointBravo-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Bravo', Altitude = CapAltitude()}),
    DirectorCapability:new({name='kandahar-attack-CheckpointBravo-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Checkpoint Bravo', Altitude = CasAltitude()}),
    DirectorCapability:new({name='kandahar-patrol-CheckpointBravo-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Bravo', Altitude = CapAltitude()}),

    DirectorCapability:new({name='kandahar-attack-CheckpointAlpha-cap',  mission='attack', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Alpha', Altitude = CapAltitude()}),
    DirectorCapability:new({name='kandahar-attack-CheckpointAlpha-cas',  mission='attack', template='CasPlaneTemplate',  MissionType='CAS',  targetzone='Checkpoint Alpha', Altitude = CasAltitude()}),
    DirectorCapability:new({name='kandahar-patrol-CheckpointAlpha-cap',  mission='patrol', template='CapPlaneTemplate',  MissionType='CAP',  targetzone='Checkpoint Alpha', Altitude = CapAltitude()}),
})

function SpawnFriendlyAssets(changedZone)

	if zones.hiddenground1.side == 1 and zones.hiddenground1.active then
		if zones.kandahar.side == 2 and zones.dwyer.side == 2 
		and zones.checkpointkabulw.side == 2 and zones.gardez.side == 2 then
			zones.hiddenground1:DestroyHiddenZone()
		end
	elseif zones.hiddenground1.side == 0 and (
	(zones.kandahar.side == 2 and zones.kabul.side ~= 2 and zones.dwyer.side ~= 2) or
	(zones.kandahar.side ~= 2 and zones.kabul.side == 2) or
	(zones.kandahar.side ~= 2 and zones.dwyer.side == 2) ) then
		zones.hiddenground1:MakeZoneRedAndUpgrade()
	end
	if zones.hiddenground2.side == 1 and zones.hiddenground2.active then
		if zones.bagram.side == 2 and not zones.insurgentasadabad.active
		and zones.jalalabad.side == 2 and zones.kabulsouth.side == 2 then
			zones.hiddenground2:DestroyHiddenZone()
		end
	elseif zones.hiddenground2.side == 0 and (
	(zones.bagram.side == 2 and zones.jalalabad.side ~= 2 and zones.insurgentasadabad.active) or
	(zones.bagram.side ~= 2 and zones.kabulsouth.side == 2) or
	(zones.bagram.side ~= 2 and zones.checkpointkabulw.side == 2) ) then
		zones.hiddenground2:MakeZoneRedAndUpgrade()
	end

	if zones.hiddenground3.side == 1 and zones.hiddenground3.active then
		if not zones.insurgentdelaram.active and zones.maymanazahiraddin.side == 2
		and zones.shindand.side == 2 then
			zones.hiddenground3:DestroyHiddenZone()
		end
	elseif zones.hiddenground3.side == 0 and (
	(not zones.insurgentdelaram.active and zones.maymanazahiraddin.side ~= 2 and zones.shindand.side ~= 2) or
	(zones.insurgentdelaram.active and zones.maymanazahiraddin.side == 2) ) then
		zones.hiddenground3:MakeZoneRedAndUpgrade()
	end

end
-------------------------------end of GroupCommander Routes-------------------------------

---------------Start of airbase definitions(this is what allows you to spawn at the airbase and allows helos------------------------

zones.kandahar.airbaseName = 'Kandahar'
zones.kandahar.c130DeliveryOrigin = "dynamic"
zones.kandahar.LogisticCenter = true

zones.fobkunar.airbaseName = 'FOB Kunar'

zones.jalalabad.airbaseName = 'Jalalabad'

zones.checkpointkabule.airbaseName = 'Checkpoint Kabul E'

zones.kabul.airbaseName = 'Kabul'
zones.kabul.c130DeliveryOrigin = "dynamic"

zones.checkpointkabulw.airbaseName = 'Checkpoint Kabul W'

zones.kabulsouth.airbaseName = 'Checkpoint Kabul S'

zones.delta.airbaseName = 'Checkpoint Delta'

zones.gardez.airbaseName = 'Gardez'
zones.gardez.c130DeliveryOrigin = "fixed"

zones.ghazniheliport.airbaseName = 'Ghazni Heliport'

zones.sharana.airbaseName = 'Sharana'

zones.charlie.airbaseName = 'Checkpoint Charlie'

zones.tarinkot.airbaseName = 'Tarinkot'
zones.tarinkot.c130DeliveryOrigin = "dynamic"

zones.alpha.airbaseName = 'Checkpoint Alpha'
zones.alpha.LogisticCenter = true

zones.bost.airbaseName = 'Bost'

zones.campbastion.airbaseName = 'Camp Bastion'
zones.campbastion.c130DeliveryOrigin = "dynamic"

zones.dwyer.airbaseName = 'Dwyer'
zones.dwyer.c130DeliveryOrigin = "dynamic"

zones.nimroz.airbaseName = 'Nimroz'
zones.nimroz.c130DeliveryOrigin = "fixed"

zones.farah.airbaseName = 'Farah'
zones.farah.c130DeliveryOrigin = "fixed"

zones.shindand.airbaseName = 'Shindand'

zones.herat.airbaseName = 'Herat'
zones.herat.c130DeliveryOrigin = "fixed"

zones.bamyan.airbaseName = 'Bamyan'

zones.chaghcharan.airbaseName = 'Chaghcharan'
zones.chaghcharan.c130DeliveryOrigin = "fixed"

zones.qalainaw.airbaseName = 'Qala i Naw'
zones.qalainaw.c130DeliveryOrigin = "fixed"

zones.maymanazahiraddin.airbaseName = 'Maymana Zahiraddin Faryabi'

zones.bravo.airbaseName = 'Checkpoint Bravo'

zones.bagram.airbaseName = 'Bagram'
zones.bagram.c130DeliveryOrigin = "dynamic"

zones.jamsheed.airbaseName = 'FOB-Jamsheed'

zones.bostick.airbaseName = 'FOB-Bostick'

zones.lagman.airbaseName = 'FOB-Lagman'

zones.shank.airbaseName = 'FOB-Shank'

zones.javidbasharat.airbaseName = 'FOB-Javid Basharat'

zones.hamidkarzai.airbaseName = 'FOB-Hamid Karzai'

zones.ismailkhan.airbaseName = 'FOB-Ismail Khan'

zones.ahmadshahmassoud.airbaseName = 'FOB-Ahmad Shah Massoud'

zones.faridbasharat.airbaseName = 'FOB-Farid Basharat'

zones.delaram.airbaseName = 'FOB-Delaram'

zones.fenty.airbaseName = 'FOB-Fenty'

zones.khost.airbaseName = 'Khost'

zones.urgoon.airbaseName = 'Urgoon Heliport'


--
--------------------------------------------end Airbase definitions------------------------
for i,v in pairs(zones) do
	bc:addZone(v)
end

---------------------------Begin connections (this is what draws lines between each point--------------------------
bc:addConnection("Kandahar","Checkpoint Alpha",true)

bc:addConnection("Checkpoint Alpha","Bost",true)

bc:addConnection("Checkpoint Alpha","Camp Bastion",true)

bc:addConnection("Checkpoint Alpha","Tarinkot",true)

bc:addConnection("Camp Bastion","Nimroz",true)

bc:addConnection("Camp Bastion","Dwyer",true)

bc:addConnection("Bost","Dwyer",true)

bc:addConnection("Bost","Camp Bastion",true)

bc:addConnection("Kandahar","Checkpoint Bravo",true)

bc:addConnection("Kandahar","Tarinkot",true)

bc:addConnection("Checkpoint Bravo","Tarinkot",true)

bc:addConnection("Checkpoint Bravo","Checkpoint Charlie",true)

bc:addConnection("Tarinkot","Checkpoint Charlie",true)

bc:addConnection("Checkpoint Charlie","Sharana",true)

bc:addConnection("Checkpoint Charlie","Ghazni Heliport",true)

bc:addConnection("Sharana","Ghazni Heliport",true)

bc:addConnection("Sharana","Gardez",true)

bc:addConnection("Ghazni Heliport","Gardez",true)

bc:addConnection("Ghazni Heliport","Checkpoint Delta",true)

bc:addConnection("Checkpoint Delta","Checkpoint Kabul S",true)

bc:addConnection("Checkpoint Delta","Checkpoint Kabul W",true)

bc:addConnection("Checkpoint Delta","Kabul",true)

bc:addConnection("Checkpoint Delta","Bamyan",true)

bc:addConnection("Farah","Shindand",true)

bc:addConnection("Shindand","Herat",true)

bc:addConnection("Herat","Chaghcharan",true)

bc:addConnection("Herat","Qala i Naw",true)

bc:addConnection("Qala i Naw","Maymana Zahiraddin Faryabi",true)

bc:addConnection("Qala i Naw","Chaghcharan",true)

bc:addConnection("Chaghcharan","Maymana Zahiraddin Faryabi",true)

bc:addConnection("Chaghcharan","Bamyan",true)

bc:addConnection("Bamyan","Kabul",true)

bc:addConnection("Bamyan","Bagram",true)

bc:addConnection("Kabul","Bagram",true)

bc:addConnection("Kabul","Checkpoint Kabul E",true)

bc:addConnection("Bagram","Checkpoint Kabul E",true)

bc:addConnection("Checkpoint Kabul E","Jalalabad",true)

bc:addConnection("Kabul","Checkpoint Kabul W",true)

bc:addConnection("Bagram","Checkpoint Kabul W",true)

bc:addConnection("Kabul","Checkpoint Kabul S",true)

bc:addConnection("Checkpoint Kabul S","Checkpoint Kabul E",true)

bc:addConnection("Dwyer","Nimroz",true)

bc:addConnection("Nimroz","Farah",true)

bc:addConnection("Gardez","Jalalabad",true)

bc:addConnection("Gardez","Checkpoint Kabul S",true)

bc:addConnection("Jalalabad","FOB Kunar",true)

bc:addConnection("Camp Bastion","Insurgent Base Delaram")
bc:addConnection("Farah","Insurgent Base Chimozay")
bc:addConnection("Checkpoint Bravo","Insurgent Base Qalat")
bc:addConnection("Tarinkot","Insurgent Base Nili")
bc:addConnection("Tarinkot","Insurgent Base Alpha")
bc:addConnection("Checkpoint Charlie","Insurgent Qarabagh")
bc:addConnection("Checkpoint Kabul E","Insurgent Base Mountain")
bc:addConnection("Checkpoint Kabul E","Insurgent Base Sarobi")
bc:addConnection("FOB Kunar","Insurgent Base Asadabad")
bc:addConnection("FOB Kunar","Insurgent Base Kunar")


----------------------------end connections --------------------------------

TheaterInfrastructure = {}
TheaterRegions = {
	{
		id = "helmand_air_network",
		kind = "air_network",
		name = "Helmand Air Network",
		zones = {
			{ name = "Bost", role = "foothold" },
			{ name = "Camp Bastion", role = "core" },
			{ name = "Dwyer", role = "member" },
		},
		infrastructure = {
			{
				flag = "Red EWR Camp Bastion Fixed",
				effect = "early_warning",
				side = coalition.side.RED,
				sourceZone = "Camp Bastion",
				affects = { "Bost", "Camp Bastion", "Dwyer" },
			},
		},
	},
	{
		id = "nimroz_corridor",
		kind = "strategic_corridor",
		name = "Nimroz Corridor",
		zones = {
			{ name = "Nimroz", role = "core" },
		},
		infrastructure = {
			{
				flag = "Red EWR Nimroz Fixed",
				effect = "early_warning",
				side = coalition.side.RED,
				sourceZone = "Nimroz",
				affects = { "Nimroz" },
			},
		},
	},
	{
		id = "farah_air_defence",
		kind = "air_defence",
		name = "Farah Air Defence",
		zones = {
			{ name = "Farah", role = "core" },
			{ name = "SAM Site Alpha", role = "defence" },
			{ name = "Insurgent Base Chimozay", role = "member" },
		},
	},
	{
		id = "herat_air_network",
		kind = "air_network",
		name = "Herat Air Network",
		zones = {
			{ name = "Shindand", role = "foothold" },
			{ name = "Herat", role = "core" },
		},
		infrastructure = {
			{
				flag = "Red EWR Herat Fixed",
				effect = "early_warning",
				side = coalition.side.RED,
				sourceZone = "Herat",
				affects = { "Shindand", "Herat" },
			},
		},
	},
	{
		id = "faryab_air_defence",
		kind = "air_defence",
		name = "Faryab Air Defence",
		zones = {
			{ name = "Qala i Naw", role = "core" },
			{ name = "Maymana Zahiraddin Faryabi", role = "member" },
			{ name = "SAM Site Charlie", role = "defence" },
		},
	},
	{
		id = "ghor_jamsheed",
		kind = "mountain_stronghold",
		name = "Ghor and Jamsheed",
		zones = {
			{ name = "Chaghcharan", role = "core" },
			{ name = "Jamsheed SAM Site", role = "defence" },
		},
		infrastructure = {
			{
				flag = "Red EWR Chaghcharan Fixed",
				effect = "early_warning",
				side = coalition.side.RED,
				sourceZone = "Chaghcharan",
				affects = { "Chaghcharan" },
			},
			{
				flag = "Red EWR Jamsheed Fixed",
				effect = "early_warning",
				side = coalition.side.RED,
				sourceZone = "Jamsheed SAM Site",
				affects = { "Jamsheed SAM Site" },
			},
		},
	},
	{
		id = "paktika_air_defence",
		kind = "air_defence",
		name = "Paktika Air Defence",
		zones = {
			{ name = "Checkpoint Charlie", role = "foothold" },
			{ name = "Ghazni Heliport", role = "member" },
			{ name = "Sharana", role = "core" },
			{ name = "SAM Site Bravo", role = "defence" },
			{ name = "Insurgent Qarabagh", role = "member" },
		},
		infrastructure = {
			{
				flag = "Red EWR Sharana Fixed",
				effect = "early_warning",
				side = coalition.side.RED,
				sourceZone = "Sharana",
				affects = { "Ghazni Heliport", "Sharana", "SAM Site Bravo" },
			},
		},
	},
	{
		id = "kabul_air_network",
		kind = "air_network",
		name = "Kabul Air Network",
		zones = {
			{ name = "Checkpoint Delta", role = "foothold" },
			{ name = "Checkpoint Kabul W", role = "member" },
			{ name = "Checkpoint Kabul S", role = "member" },
			{ name = "Checkpoint Kabul E", role = "member" },
			{ name = "Kabul", role = "core" },
			{ name = "Bagram", role = "member" },
			{ name = "Insurgent Base Mountain", role = "member" },
			{ name = "Insurgent Base Sarobi", role = "member" },
		},
		infrastructure = {
			{
				flag = "Red EWR Bagram Fixed",
				effect = "early_warning",
				side = coalition.side.RED,
				sourceZone = "Bagram",
				affects = { "Kabul", "Bagram" },
			},
		},
	},
	{
		id = "kunar_valley",
		kind = "mountain_corridor",
		name = "Kunar Valley",
		zones = {
			{ name = "Jalalabad", role = "core" },
			{ name = "FOB Kunar", role = "member" },
			{ name = "Insurgent Base Asadabad", role = "member" },
			{ name = "Insurgent Base Kunar", role = "member" },
		},
	},
}

TheaterAreas = {
	{
		id = "kandahar_helmand",
		kind = "air_network",
		name = "Kandahar and Helmand",
		regions = { "helmand_air_network" },
		zones = {
			{ name = "Kandahar", role = "hub" },
			{ name = "Checkpoint Alpha", role = "gateway" },
			{ name = "Checkpoint Bravo", role = "gateway" },
			{ name = "Tarinkot", role = "hub" },
			{ name = "Insurgent Base Delaram", role = "support" },
			{ name = "Insurgent Base Qalat", role = "support" },
			{ name = "Insurgent Base Alpha", role = "support" },
			{ name = "Insurgent Base Nili", role = "support" },
		},
	},
	{
		id = "western_corridor",
		kind = "strategic_corridor",
		name = "Western Corridor",
		regions = {
			"nimroz_corridor",
			"farah_air_defence",
			"herat_air_network",
		},
	},
	{
		id = "central_highlands",
		kind = "mountain_corridor",
		name = "Central Highlands",
		regions = {
			"faryab_air_defence",
			"ghor_jamsheed",
		},
		zones = {
			{ name = "Bamyan", role = "hub" },
		},
	},
	{
		id = "southeastern_corridor",
		kind = "mountain_corridor",
		name = "Southeastern Corridor",
		regions = { "paktika_air_defence" },
		zones = {
			{ name = "Gardez", role = "gateway" },
		},
	},
	{
		id = "kabul_basin",
		kind = "air_network",
		name = "Kabul Basin",
		regions = { "kabul_air_network" },
	},
	{
		id = "eastern_corridor",
		kind = "mountain_corridor",
		name = "Eastern Corridor",
		regions = { "kunar_valley" },
	},
}

missions = {
}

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
        "Red Armor Group",
        "Red Armour Group",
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
		"Red SAM SHORAD",
}
    if GlobalSettings.pvpEnabled == true then
    	roamPrefixes[#roamPrefixes + 1] = "^Blue Armor Modern #"
    	roamPrefixes[#roamPrefixes + 1] = "^Blue Armor Coldwar #"
    	roamPrefixes[#roamPrefixes + 1] = "^Blue Armor Vietnam #"
    	roamPrefixes[#roamPrefixes + 1] = "^Blue SAM AAA Gepard #"
    	roamPrefixes[#roamPrefixes + 1] = "^Blue SAM AAA Vulcan #"
    	roamPrefixes[#roamPrefixes + 1] = "^Blue SAM SHORAD Avenger #"
    end
    if not DisableZonePatrol then bc:roamGroupsToLocalSubZone(roamPrefixes, 50, nil, { groupMin = 30, groupMax = 90, zoneMin = 120, zoneMax = 360, cycleMin = 420, cycleMax = 720 }) end
end,{},5,0)

-- SHOP --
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
			'Kandahar',
			'Jalalabad',
			'Kabul',
			'Gardez',
			'Sharana',
			'Tarinkot',
			'Bost',
			'Camp Bastion',
			'Dwyer',
			'Farah',
			'Herat',
			'Bamyan',
			'Chaghcharan',
			'Qala i Naw',
			'Maymana Zahiraddin Faryabi',
			'Bagram',
			'Khost',
		},
		recoveryMinRunwayLengthMeters = 2000,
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
bc.shopItems['dynamicbomb'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['dynamicbomb'].groupZoneSelector.refreshTags = { 'enemy_targets' }
bc.shopItems['groundattack'].groupZoneSelector.candidateBucket = 'enemy_unsuspended'
bc.shopItems['groundattack'].groupZoneSelector.refreshTags = { 'enemy_targets' }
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
bc:addShopItem(2, 'cruisemsl', 12, 7, ShopRankRequirements.cruisemsl, ShopCats.AIAttack) -- Cruise missiles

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


-----------------------------------------------


supplyZones = {
    'Kandahar',
    'Kabul',
    'Jalalabad',
    'Tarinkot',
    'Herat',
    'Shindand',
    'Farah',
    'Camp Bastion',
    'Bost',
    'Dwyer',
    'Nimroz',
    'Gardez',
    'Sharana',
    'Ghazni Heliport',
    'Bamyan',
    'Bagram',
    'Chaghcharan',
    'QalaiNaw',
    'Maymana Zahiraddin Faryabi',
    'FOB Kunar',
    'Checkpoint Alpha',
    'Checkpoint Bravo',
    'Checkpoint Charlie',
    'Checkpoint Delta',
    'Checkpoint Kabul E',
    'Checkpoint Kabul S',
    'Checkpoint Kabul W',
    'FOB-Jamsheed',
    'FOB-Bostick',
    'FOB-Lagman',
    'FOB-Shank',
    'FOB-Javid Basharat',
    'FOB-Hamid Karzai',
    'FOB-Ismail Khan',
    'FOB-Ahmad Shah Massoud',
    'FOB-Farid Basharat',
    'FOB-Delaram',
    'FOB-Fenty',
}

zones.insurgentqalat:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("AF_SETUP_ENEMIES_DEFEATED_500", "Insurgent Qalat"),20)
end, 'disablesinsurgentqalat', nil, {disablesZone = true})


zones.insurgentdelaram:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("AF_SETUP_ENEMIES_DEFEATED_500", "Insurgent Delaram"),20)
end, 'disablesinsurgentdelaram', nil, {disablesZone = true})


zones.insurgentchimozay:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("AF_SETUP_ENEMIES_DEFEATED_500", "Insurgent Chimozay"),20)
end, 'disableinsurgentchimozay', nil, {disablesZone = true})


zones.insurgentnili:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("AF_SETUP_ENEMIES_DEFEATED_500", "Insurgent Nili"),20)
end, 'disableinsurgentnili', nil, {disablesZone = true})


zones.insurgentalpha:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("AF_SETUP_ENEMIES_DEFEATED_500", "Insurgent Alpha"),20)
end, 'disableinsurgentalpha', nil, {disablesZone = true})


zones.insurgentqarabagh:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("AF_SETUP_ENEMIES_DEFEATED_500", "Insurgent Qarabagh"),20)
end, 'disableinsurgentqarabagh', nil, {disablesZone = true})


zones.insurgentasadabad:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("AF_SETUP_ENEMIES_DEFEATED_500", "Insurgent Asadabad"),20)
end, 'disableinsurgentasadabad', nil, {disablesZone = true})


zones.insurgentkunar:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("AF_SETUP_ENEMIES_DEFEATED_500", "Insurgent Kunar"),20)
end, 'disableinsurgentkunar', nil, {disablesZone = true})


zones.insurgentsarobi:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("AF_SETUP_ENEMIES_DEFEATED_500", "Insurgent Sarobi"),20)
end, 'disableinsurgentsarobi', nil, {disablesZone = true})


zones.insurgentmountain:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("AF_SETUP_ENEMIES_DEFEATED_500", "Insurgent Mountain"),20)
end, 'disableinsurgentmountain', nil, {disablesZone = true})
zones.samalpha:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("AF_SETUP_ENEMIES_DEFEATED_500", "SAM Alpha"),20)
end, 'disablesamalpha', nil, {disablesZone = true})
zones.sambravo:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("AF_SETUP_ENEMIES_DEFEATED_500", "SAM Bravo"),20)
end, 'disablesambravo', nil, {disablesZone = true})
zones.samcharlie:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("AF_SETUP_ENEMIES_DEFEATED_500", "SAM Charlie Mountain"),20)
end, 'disablesamcharlie', nil, {disablesZone = true})
zones.samjamsheed:registerTrigger('lost', function(event, sender)
	sender:disableZone()
	bc:addFunds(2,500)
	trigger.action.outTextForCoalition(2,L10N:Format("AF_SETUP_ENEMIES_DEFEATED_500", "SAM Jamsheed"),20)
end, 'disablesamjamsheed', nil, {disablesZone = true})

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

TerritoryOverlayOuterDrawPushMeters = 500000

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

if zonePersistance and zonePersistance.zones and next(zonePersistance.zones) == nil then
    bc.saveLoaded = false
end

if bc.saveLoaded and CustomFlags['StartNormalFalse'] ~= nil then
    StartNormal = not CustomFlags['StartNormalFalse']
else
    CustomFlags['StartNormalFalse'] = not StartNormal
    StartNormal = not CustomFlags['StartNormalFalse']
end

local disableBlueCarrierAfterInit = not StartNormal

if not bc.saveLoaded then
    applyRandomRedUpgrades()
    applyRandomBlueUpgrades()

    if not StartNormal then
		zones.bagram.LogisticCenter = true
		DestroyOnce=true
    else
	zones.kandahar.LogisticCenter = true
	zones.alpha.LogisticCenter = true
    end
else
    applyRandomUpgradesForNewZonesOnly()
end

bc:init()

if DestroyOnce then
	destroyGroupIfActive('Red EWR Bagram Fixed')
	CustomFlags["Red EWR Bagram Fixed"] = true
end
RewardContribution = RewardContribution or {infantry = 10, ground = 10, sam = 30, airplane = 50, ship = 200, helicopter=50, crate=100, rescue = 300, enemyPilotCapture = 200, ['Zone upgrade'] = 100, ['Zone capture'] = 200, ['Warehouse delivery'] = 150, structure = 100}
RewardContribution.ctldGround = RewardContribution.ctldGround or 10
RewardContribution.ctldAir = RewardContribution.ctldAir or 20
RewardContribution.enemyPilotCapture = RewardContribution.enemyPilotCapture or 200
bc:startRewardPlayerContribution(15,RewardContribution)
HercCargoDropSupply.init(bc)
bc:buildZoneDistanceCache()
buildTemplateCache()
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
local HuntNumber = SplashDamage and math.random(15,22) or math.random(10,20)
local AirHuntNumber = math.random(4,8)
bc:initHunter(HuntNumber, AirHuntNumber)
SCHEDULER:New(nil, function() bc:_buildHunterBaseList() end, {}, 1)

SCHEDULER:New(nil, function() spawnAwacs(1,nil,10) end, {}, 3)
SCHEDULER:New(nil, function() spawnAwacs(2,nil,10) end, {}, 4)

AWACS_CFG = {
    [1] = { alt=30000, speed=350, hdg=270, leg=15, sep=150 }, -- red
    [2] = { alt=30000, speed=350, hdg=270, leg=15, sep=70 }   -- blue
}

GlobalSettings.autoSuspendNmBlue = 80   		-- suspend blue zones deeper than this nm
GlobalSettings.autoSuspendNmRed = 100   		-- suspend red zones deeper than this nm

evc = EventCommander:new({ decissionFrequency=10*60, decissionVariance=10*60, skipChance = 10, strikeFrequency=5*60})
evc:init()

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
	minPlaneAttackNm = 25,
	minHeloAttackNm = 15,
	minSeadAttackNm = 40,
	minLongRangeSeadAttackNm = 60,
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


-------------------------------- Destroy artillery --------------------------------

mc:trackMission({
    title = LTGet("MISSION_ARTY_TITLE"),
    description = LTFormat("MISSION_ARTY_DESCRIPTION", "south of FOB-Delaram", "FOB-Delaram"),
    messageStart = LTFormat("MISSION_ARTY_START", "FOB-Delaram"),
    messageEnd = LTGet("MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget(chaghcharanAttackFOBDelaramArty,250,L10N:Get("MISSION_ARTY_TITLE"),chaghcharanAttackFOBDelaramArty)
    end,
    endAction = function()
		bc:cancelGroupTargetMission(chaghcharanAttackFOBDelaramArty, 2)
    end,
    isActive = function()
        if not ActiveMission[chaghcharanAttackFOBDelaramArty] then return false end
        if Group.getByName(chaghcharanAttackFOBDelaramArty) then return true end
        ActiveMission[chaghcharanAttackFOBDelaramArty] = nil
        return false
    end
})

mc:trackMission({
    title = LTGet("MISSION_ARTY_TITLE"),
    description = LTFormat("MISSION_ARTY_DESCRIPTION", "Maymana", "FOB-Hamid Karzai"),
    messageStart = LTFormat("MISSION_ARTY_START", "FOB-Hamid Karzai"),
    messageEnd = LTGet("MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('Maymana-attack-FOBHamidKarzai',250,L10N:Get("MISSION_ARTY_TITLE"),'Maymana-attack-FOBHamidKarzai')
    end,
    endAction = function()
		bc:cancelGroupTargetMission('Maymana-attack-FOBHamidKarzai', 2)
    end,
    isActive = function()
        if not ActiveMission['Maymana-attack-FOBHamidKarzai'] then return false end
        if Group.getByName('Maymana-attack-FOBHamidKarzai') then return true end
        ActiveMission['Maymana-attack-FOBHamidKarzai'] = nil
        return false
    end
})

mc:trackMission({
    title = LTGet("MISSION_ARTY_TITLE"),
    description = LTFormat("MISSION_ARTY_DESCRIPTION", "Shindand", "Herat"),
    messageStart = LTFormat("MISSION_ARTY_START", "Herat"),
    messageEnd = LTGet("MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('Shindand-attack-Herat',250,L10N:Get("MISSION_ARTY_TITLE"),'Shindand-attack-Herat')
    end,
    endAction = function()
		bc:cancelGroupTargetMission('Shindand-attack-Herat', 2)
    end,
    isActive = function()
        if not ActiveMission['Shindand-attack-Herat'] then return false end
        if Group.getByName('Shindand-attack-Herat') then return true end
        ActiveMission['Shindand-attack-Herat'] = nil
        return false
    end
})

mc:trackMission({
    title = LTGet("MISSION_ARTY_TITLE"),
    description = LTFormat("MISSION_ARTY_DESCRIPTION", "Herat", "Shindand"),
    messageStart = LTFormat("MISSION_ARTY_START", "Shindand"),
    messageEnd = LTGet("MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('Herat-attack-Shindand',250,L10N:Get("MISSION_ARTY_TITLE"),'Herat-attack-Shindand')
    end,
    endAction = function()
		bc:cancelGroupTargetMission('Herat-attack-Shindand', 2)
    end,
    isActive = function()
        if not ActiveMission['Herat-attack-Shindand'] then return false end
        if Group.getByName('Herat-attack-Shindand') then return true end
        ActiveMission['Herat-attack-Shindand'] = nil
        return false
    end
})

mc:trackMission({
    title = LTGet("MISSION_ARTY_TITLE"),
    description = LTFormat("MISSION_ARTY_DESCRIPTION", "Shindand", "FOB-Ahmad Shah Massoud"),
    messageStart = LTFormat("MISSION_ARTY_START", "FOB-Ahmad Shah Massoud"),
    messageEnd = LTGet("MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget(shindandAttackFOBAhmadShahMassoudArty,100,L10N:Get("MISSION_ARTY_TITLE"),shindandAttackFOBAhmadShahMassoudArty)
    end,
    endAction = function()
		bc:cancelGroupTargetMission(shindandAttackFOBAhmadShahMassoudArty, 2)
    end,
    isActive = function()
        if not ActiveMission[shindandAttackFOBAhmadShahMassoudArty] then return false end
        if Group.getByName(shindandAttackFOBAhmadShahMassoudArty) then return true end
        ActiveMission[shindandAttackFOBAhmadShahMassoudArty] = nil
        return false
    end
})

mc:trackMission({
    title = LTGet("MISSION_ARTY_TITLE"),
    description = LTFormat("MISSION_ARTY_DESCRIPTION", "Shindand", "FOB-Javid"),
    messageStart = LTFormat("MISSION_ARTY_START", "FOB-Javid"),
    messageEnd = LTGet("MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('Bamyan-attack-FOB-JavidBasharat',100,L10N:Get("MISSION_ARTY_TITLE"),'Bamyan-attack-FOB-JavidBasharat')
    end,
    endAction = function()
		bc:cancelGroupTargetMission('Bamyan-attack-FOB-JavidBasharat', 2)
    end,
    isActive = function()
        if not ActiveMission['Bamyan-attack-FOB-JavidBasharat'] then return false end
        if Group.getByName('Bamyan-attack-FOB-JavidBasharat') then return true end
        ActiveMission['Bamyan-attack-FOB-JavidBasharat'] = nil
        return false
    end
})

mc:trackMission({
    title = LTGet("MISSION_ARTY_TITLE"),
    description = LTFormat("MISSION_ARTY_DESCRIPTION", "Bagram", "Kabul"),
    messageStart = LTFormat("MISSION_ARTY_START", "Kabul"),
    messageEnd = LTGet("MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('Bagram-attack-Kabul',250,L10N:Get("MISSION_ARTY_TITLE"),'Bagram-attack-Kabul')
    end,
    endAction = function()
		bc:cancelGroupTargetMission('Bagram-attack-Kabul', 2)
    end,
    isActive = function()
        if not ActiveMission['Bagram-attack-Kabul'] then return false end
        if Group.getByName('Bagram-attack-Kabul') then return true end
        ActiveMission['Bagram-attack-Kabul'] = nil
        return false
    end
})

mc:trackMission({
    title = LTGet("MISSION_ARTY_TITLE"),
    description = LTFormat("MISSION_ARTY_DESCRIPTION", "Checkpoint Delta", "Ghazni Heliport"),
    messageStart = LTFormat("MISSION_ARTY_START", "Ghazni Heliport"),
    messageEnd = LTGet("MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('CheckpointDelta-attack-GhazniHeliport',250,L10N:Get("MISSION_ARTY_TITLE"),'CheckpointDelta-attack-GhazniHeliport')
    end,
    endAction = function()
		bc:cancelGroupTargetMission('CheckpointDelta-attack-GhazniHeliport', 2)
    end,
    isActive = function()
        if not ActiveMission['CheckpointDelta-attack-GhazniHeliport'] then return false end
        if Group.getByName('CheckpointDelta-attack-GhazniHeliport') then return true end
        ActiveMission['CheckpointDelta-attack-GhazniHeliport'] = nil
        return false
    end
})

mc:trackMission({
    title = LTGet("MISSION_ARTY_TITLE"),
    description = LTFormat("MISSION_ARTY_DESCRIPTION", "Checkpoint Charlie", "FOB-Bostick"),
    messageStart = LTFormat("MISSION_ARTY_START", "FOB-Bostick"),
    messageEnd = LTGet("MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('CheckpointCharlie-attack-FOB-Bostick',250,L10N:Get("MISSION_ARTY_TITLE"),'CheckpointCharlie-attack-FOB-Bostick')
    end,
    endAction = function()
		bc:cancelGroupTargetMission('CheckpointCharlie-attack-FOB-Bostick', 2)
    end,
    isActive = function()
        if not ActiveMission['CheckpointCharlie-attack-FOB-Bostick'] then return false end
        if Group.getByName('CheckpointCharlie-attack-FOB-Bostick') then return true end
        ActiveMission['CheckpointCharlie-attack-FOB-Bostick'] = nil
        return false
    end
})

mc:trackMission({
    title = LTGet("MISSION_ARTY_TITLE"),
    description = LTFormat("MISSION_ARTY_DESCRIPTION", "Checkpoint Bravo", "Tarinkot"),
    messageStart = LTFormat("MISSION_ARTY_START", "Tarinkot"),
    messageEnd = LTGet("MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('CheckpointBravo-attack-Tarinkot',250,L10N:Get("MISSION_ARTY_TITLE"),'CheckpointBravo-attack-Tarinkot')
    end,
    endAction = function()
		bc:cancelGroupTargetMission('CheckpointBravo-attack-Tarinkot', 2)
    end,
    isActive = function()
        if not ActiveMission['CheckpointBravo-attack-Tarinkot'] then return false end
        if Group.getByName('CheckpointBravo-attack-Tarinkot') then return true end
        ActiveMission['CheckpointBravo-attack-Tarinkot'] = nil
        return false
    end
})

mc:trackMission({
    title = LTGet("MISSION_ARTY_TITLE"),
    description = LTFormat("MISSION_ARTY_DESCRIPTION", "Checkpoint Kabul East", "Kabul"),
    messageStart = LTFormat("MISSION_ARTY_START", "Kabul"),
    messageEnd = LTGet("MISSION_ARTY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
		RegisterGroupTarget('CheckpointKabulE-attack-Kabul',250,L10N:Get("MISSION_ARTY_TITLE"),'CheckpointKabulE-attack-Kabul')
    end,
    endAction = function()
		bc:cancelGroupTargetMission('CheckpointKabulE-attack-Kabul', 2)
    end,
    isActive = function()
        if not ActiveMission['CheckpointKabulE-attack-Kabul'] then return false end
        if Group.getByName('CheckpointKabulE-attack-Kabul') then return true end
        ActiveMission['CheckpointKabulE-attack-Kabul'] = nil
        return false
    end
})

--CheckpointKabulE-attack-Kabul
---------------------------------------- Scenery Check ---------------------------------------

local sceneryList = {
    ["BostBuilding"] = {SCENERY:FindByZoneName("BostBuilding")},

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

----------------------------------------------- BostBuilding-----------------------------------------------
evc:addEvent({
	id = 'BostBuilding',
	StrikeMission = true,
    action = function()
		local tgt = sceneryList['BostBuilding'][1] or SCENERY:FindByZoneName('BostBuilding')
		if not tgt then
			trigger.action.outText(L10N:Format("SYRIA_SETUP_OBJECT_MISSING", "BostBuilding"),30)
			return
		end
        RegisterScoreTarget('BostBuilding',tgt,500,L10N:Get("AF_MISSION_STRIKE_BIN_LADEN_LOCATION_TARGET"),true)
		local p = tgt:GetDCSObject() and tgt:GetDCSObject():getPoint()
		if p then
			missionMarkId = missionMarkId + 1
			trigger.action.markToCoalition(missionMarkId,L10N:Get("AF_MISSION_STRIKE_BIN_LADEN_LOCATION_TARGET"),p,2,false,false)
			MissionMarks['BostBuilding'] = missionMarkId
		end
	end,
	canExecute = function()
    if CustomFlags["BostBuilding"] then return false end
    if ActiveMission['BostBuilding'] then return false end
	--if bc:getZoneByName('Bost').side == 2 then return false end
	return true
	end,
})

mc:trackMission({
	title = LTGet("AF_MISSION_STRIKE_BIN_LADEN_LOCATION_TITLE"),
	description = LTGet("AF_MISSION_STRIKE_BIN_LADEN_LOCATION_DESC"),
	messageStart = LTGet("AF_MISSION_STRIKE_BIN_LADEN_LOCATION_START"),
	messageEnd = LTGet("AF_MISSION_STRIKE_BIN_LADEN_LOCATION_END"),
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
	if CustomFlags["BostBuilding"] then return false end
	if ActiveMission['BostBuilding'] then return true end
	return false
	end
})

--------------------------------------------- End of BostBuilding ---------------------------------------------



---------------------------------------------- Capture Khost------------------------------------------------------
mc:trackMission({
	title = LTGet("AF_MISSION_CAPTURE_KHOST_TITLE"),
	description = LTGet("AF_MISSION_CAPTURE_KHOST_DESC"),
	messageStart = LTGet("AF_MISSION_CAPTURE_KHOST_START"),
	messageEnd = LTGet("AF_MISSION_CAPTURE_KHOST_END"),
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
    if bc:getZoneByName('Urgoon Heliport').side == 0 then return false end
    if bc:getZoneByName('Gardez').side == 2 and bc:getZoneByName('Khost').side == 0 then return true end
	return false
	end
})

---------------------------------------------- End of Capture Khost ------------------------------------------------------
---------------------------------------------- Capture Urgoon Heliport------------------------------------------------------
mc:trackMission({
	title = LTGet("AF_MISSION_CAPTURE_URGOON_HELIPORT_TITLE"),
	description = LTGet("AF_MISSION_CAPTURE_URGOON_HELIPORT_DESC"),
	messageStart = LTGet("AF_MISSION_CAPTURE_URGOON_HELIPORT_START"),
	messageEnd = LTGet("AF_MISSION_CAPTURE_URGOON_HELIPORT_END"),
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
    if bc:getZoneByName('Sharana').side == 2 and bc:getZoneByName('Urgoon Heliport').side == 0 then return true end
	return false
	end
})

---------------------------------------------- End of Capture Urgoon ------------------------------------------------------
----------------------------------------------- Associates -----------------------------------------------------------
Group.getByName('Associates'):destroy()
Group.getByName('AssociatesConvoy'):destroy()
evc:addEvent({
	id='Associates',
	StrikeMission = true,
	action = function()
	RespawnGroup('Associates')
    RegisterGroupTarget('Associates',500,L10N:Get("AF_MISSION_ASSOCIATES_TARGET"),'Associates',true)
	end,
	canExecute = function()
		--if math.random(1,100) < 70 then return false end
        if CustomFlags["Associates"] then return false end
        if ActiveMission['Associates'] then return false end
        if Group.getByName('Associates') then return false end
		local Shindand =  bc:getZoneByName('Shindand')
		if Shindand.side ~= 2 then return false end
	return true
end
})
mc:trackMission({
	title = LTGet("AF_MISSION_ASSOCIATES_TITLE"),
	description = LTGet("AF_MISSION_ASSOCIATES_DESC"),
	messageStart = LTGet("AF_MISSION_ASSOCIATES_START"),
	messageEnd = LTGet("AF_MISSION_ASSOCIATES_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
        bc:cancelGroupTargetMission('Associates')
        RespawnGroup('AssociatesConvoy')
		RegisterGroupTarget('AssociatesConvoy',500,L10N:Get("AF_MISSION_ASSOCIATES_CONVOY_TARGET"),'AssociatesConvoy',true)
        trigger.action.outTextForCoalition(2,L10N:Get("AF_MISSION_ASSOCIATE_FLEEING"),30)
	end,
	isActive = function()
    if CustomFlags["Associates"] then return false end
    if not ActiveMission['Associates'] then return false end
    if Group.getByName('Associates') then return true end
    ActiveMission['Associates'] = nil
    return false
	end,
})



evc:addEvent({
	id='AssociatesConvoy',
	StrikeMission = true,
	action = function()
	end,
	canExecute = function()
		--if math.random(1,100) < 70 then return false end
        if CustomFlags["AssociatesConvoy"] then return false end
        if ActiveMission['AssociatesConvoy'] then return false end
        if not CustomFlags["Associates"] then return false end
        if Group.getByName('AssociatesConvoy') then return false end
	return true
end
})
mc:trackMission({
	title = LTGet("AF_MISSION_ASSOCIATES_CONVOY_TITLE"),
	description = LTGet("AF_MISSION_ASSOCIATES_CONVOY_DESC"),
	messageStart = LTGet("AF_MISSION_ASSOCIATES_CONVOY_START"),
	messageEnd = LTGet("AF_MISSION_ASSOCIATES_CONVOY_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
        bc:cancelGroupTargetMission('AssociatesConvoy')
	end,
	isActive = function()
    if CustomFlags["AssociatesConvoy"] then return false end
    if not ActiveMission['AssociatesConvoy'] then return false end
    if Group.getByName('AssociatesConvoy') then return true end
    ActiveMission['AssociatesConvoy'] = nil
    return false
	end,
})
--------------------------------end of associates---------------------------------
----------------------------------------------- Bodyguards -----------------------------------------------------------
Group.getByName('Bodyguards'):destroy()
Group.getByName('BinLadenEscape'):destroy()
evc:addEvent({
	id='Bodyguards',
	StrikeMission = true,
	action = function()
	RespawnGroup('Bodyguards')
    RegisterGroupTarget('Bodyguards',500,L10N:Get("AF_MISSION_BODYGUARDS_TARGET"),'Bodyguards',true)
	end,
	canExecute = function()
		--if math.random(1,100) < 70 then return false end
        if CustomFlags["Bodyguards"] then return false end
        if ActiveMission['Bodyguards'] then return false end
        if Group.getByName('Bodyguards') then return false end
		local Kabul =  bc:getZoneByName('Kabul')
		if Kabul.side ~= 2 then return false end
	return true
end
})
mc:trackMission({
	title = LTGet("AF_MISSION_BODYGUARDS_TITLE"),
	description = LTGet("AF_MISSION_BODYGUARDS_DESC"),
	messageStart = LTGet("AF_MISSION_BODYGUARDS_START"),
	messageEnd = LTGet("AF_MISSION_BODYGUARDS_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
        bc:cancelGroupTargetMission('Bodyguards')
        RespawnGroup('BinLadenEscape')
		RegisterGroupTarget('BinLadenEscape',500,L10N:Get("AF_MISSION_BIN_LADEN_ESCAPE_TARGET"),'BinLadenEscape',true)
        trigger.action.outTextForCoalition(2,L10N:Get("AF_MISSION_BIN_LADEN_FLEEING"),30)
	end,
	isActive = function()
	if CustomFlags["Bodyguards"] then return false end
    if not ActiveMission['Bodyguards'] then return false end
    if Group.getByName('Bodyguards') then return true end
    ActiveMission['Bodyguards'] = nil
    return false
	end,
})



evc:addEvent({
	id='BinLadenEscape',
	StrikeMission = true,
	action = function()
	end,
	canExecute = function()
		--if math.random(1,100) < 70 then return false end
        if CustomFlags["BinLadenEscape"] then return false end
        if ActiveMission['BinLadenEscape'] then return false end
        if not CustomFlags["Bodyguards"] then return false end
        if Group.getByName('BinLadenEscape') then return false end
	return true
end
})
mc:trackMission({
	title = LTGet("AF_MISSION_BIN_LADEN_ESCAPE_TITLE"),
	description = LTGet("AF_MISSION_BIN_LADEN_ESCAPE_DESC"),
	messageStart = LTGet("AF_MISSION_BIN_LADEN_ESCAPE_START"),
	messageEnd = LTGet("AF_MISSION_BIN_LADEN_ESCAPE_END"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
        bc:cancelGroupTargetMission('BinLadenEscape')
	end,
	isActive = function()
    if CustomFlags["BinLadenEscape"] then return false end
    if not ActiveMission['BinLadenEscape'] then return false end
    if Group.getByName('BinLadenEscape') then return true end
    ActiveMission['BinLadenEscape'] = nil
    return false
	end,
})
-------------------------end Bodyguards-------------------------------
----------------------------------------------- EWRS - Camp Bastion -----------------------------------------------------------
evc:addEvent({
	id='Red EWR Camp Bastion Fixed',
	StrikeMission = true,
	action = function()
    RegisterGroupTarget('Red EWR Camp Bastion Fixed',300,L10N:Format("AF_MISSION_EWR_TITLE", "Camp Bastion"),'Red EWR Camp Bastion Fixed',true)
	end,
	canExecute = function()
        if CustomFlags["Red EWR Camp Bastion Fixed"] then return false end
		if ActiveMission['Red EWR Camp Bastion Fixed'] then return false end
		if not Group.getByName('Red EWR Camp Bastion Fixed') then return false end
		if bc:getZoneByName('Bost').side ~= 2 then return false end
	return true
end
})
mc:trackMission({
	title = LTFormat("AF_MISSION_EWR_TITLE", "Camp Bastion"),
	description = mc:getFixedEwrDescription('Red EWR Camp Bastion Fixed', "AF_MISSION_EWR_DESC", "Camp Bastion"),
	messageStart = LTFormat("AF_MISSION_EWR_START", "Camp Bastion"),
	messageEnd = LTFormat("AF_MISSION_EWR_END", "Camp Bastion"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
	if CustomFlags["Red EWR Camp Bastion Fixed"] then return false end
    if ActiveMission['Red EWR Camp Bastion Fixed'] then return true end
	return false
	end,
})

-----------------------------------------------END EWRS - Camp Bastion -----------------------------------------------------------
----------------------------------------------- EWRS - Nimroz -----------------------------------------------------------
evc:addEvent({
	id='Red EWR Nimroz Fixed',
	StrikeMission = true,
	action = function()
    RegisterGroupTarget('Red EWR Nimroz Fixed',300,L10N:Format("AF_MISSION_EWR_TITLE", "Nimroz"),'Red EWR Nimroz Fixed',true)
	end,
	canExecute = function()
        if CustomFlags["Red EWR Nimroz Fixed"] then return false end
        if ActiveMission['Red EWR Nimroz Fixed'] then return false end
		if not Group.getByName('Red EWR Nimroz Fixed') then return false end
		if bc:getZoneByName('Dwyer').side ~= 2 then return false end
	return true
end
})
mc:trackMission({
	title = LTFormat("AF_MISSION_EWR_TITLE", "Nimroz"),
	description = mc:getFixedEwrDescription('Red EWR Nimroz Fixed', "AF_MISSION_EWR_DESC", "Nimroz"),
	messageStart = LTFormat("AF_MISSION_EWR_START", "Nimroz"),
	messageEnd = LTFormat("AF_MISSION_EWR_END", "Nimroz"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
    end,
    isActive = function()
    if CustomFlags["Red EWR Nimroz Fixed"] then return false end
    if ActiveMission['Red EWR Nimroz Fixed'] then return true end
    return false
	end,
	
})

-----------------------------------------------END EWRS - Nimroz -----------------------------------------------------------
----------------------------------------------- EWRS - Herat -----------------------------------------------------------
evc:addEvent({
	id='Red EWR Herat Fixed',
	StrikeMission = true,
	action = function()
    RegisterGroupTarget('Red EWR Herat Fixed',300,L10N:Format("AF_MISSION_EWR_TITLE", "Herat"),'Red EWR Herat Fixed',true)
	end,
	canExecute = function()
        if CustomFlags["Red EWR Herat Fixed"] then return false end
        if ActiveMission['Red EWR Herat Fixed'] then return false end
		--if math.random(1,100) < 70 then return false end
		if not Group.getByName('Red EWR Herat Fixed') then return false end
		 if bc:getZoneByName('Shindand').side ~= 2 then return false end
	return true
end
})
mc:trackMission({
	title = LTFormat("AF_MISSION_EWR_TITLE", "Herat"),
	description = mc:getFixedEwrDescription('Red EWR Herat Fixed', "AF_MISSION_EWR_DESC", "Herat"),
	messageStart = LTFormat("AF_MISSION_EWR_START", "Herat"),
	messageEnd = LTFormat("AF_MISSION_EWR_END", "Herat"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
	if CustomFlags["Red EWR Herat Fixed"] then return false end
	if ActiveMission['Red EWR Herat Fixed'] then return true end
	return false
	end,
})

-----------------------------------------------END EWRS - Herat -----------------------------------------------------------
----------------------------------------------- EWRS - Chaghcharan -----------------------------------------------------------
evc:addEvent({
	id='Red EWR Chaghcharan Fixed',
	StrikeMission = true,
	action = function()
    RegisterGroupTarget('Red EWR Chaghcharan Fixed',300,L10N:Format("AF_MISSION_EWR_TITLE", "Chaghcharan"),'Red EWR Chaghcharan Fixed',true)
	end,
	canExecute = function()
        if CustomFlags["Red EWR Chaghcharan Fixed"] then return false end
		if ActiveMission['Red EWR Chaghcharan Fixed'] then return false end
		if not Group.getByName('Red EWR Chaghcharan Fixed') then return false end
		if bc:getZoneByName('Maymana Zahiraddin Faryabi').side ~= 2 then return false end
	return true
end
})
mc:trackMission({
	title = LTFormat("AF_MISSION_EWR_TITLE", "Chaghcharan"),
	description = mc:getFixedEwrDescription('Red EWR Chaghcharan Fixed', "AF_MISSION_EWR_DESC", "Chaghcharan"),
	messageStart = LTFormat("AF_MISSION_EWR_START", "Chaghcharan"),
	messageEnd = LTFormat("AF_MISSION_EWR_END", "Chaghcharan"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
	if CustomFlags["Red EWR Chaghcharan Fixed"] then return false end
    if ActiveMission['Red EWR Chaghcharan Fixed'] then return true end
	return false
	end,
})

-----------------------------------------------END EWRS - Chaghcharan -----------------------------------------------------------
----------------------------------------------- EWRS - Jamsheed -----------------------------------------------------------
evc:addEvent({
	id='Red EWR Jamsheed Fixed',
	StrikeMission = true,
	action = function()
    RegisterGroupTarget('Red EWR Jamsheed Fixed',300,L10N:Format("AF_MISSION_EWR_TITLE", "Jamsheed SAM site"),'Red EWR Jamsheed Fixed',true)
	end,                                                                          
	canExecute = function()
        if CustomFlags["Red EWR Jamsheed Fixed"] then return false end
        if ActiveMission['Red EWR Jamsheed Fixed'] then return false end
		if not Group.getByName('Red EWR Jamsheed Fixed') then return false end
		if bc:getZoneByName('Chaghcharan').side ~= 2 then return false end
	return true
end
})
mc:trackMission({
	title = LTFormat("AF_MISSION_EWR_TITLE", "SAM Jamsheed"),
	description = mc:getFixedEwrDescription('Red EWR Jamsheed Fixed', "AF_MISSION_EWR_DESC", "Jamsheed SAM Site"),
	messageStart = LTFormat("AF_MISSION_EWR_START", "Jamsheed SAM site"),
	messageEnd = LTFormat("AF_MISSION_EWR_END", "Jamsheed SAM site"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
	if CustomFlags["Red EWR Jamsheed Fixed"] then return false end
    if ActiveMission['Red EWR Jamsheed Fixed'] then return true end
	return false
	end,
})

-----------------------------------------------END EWRS - SAM Jamsheed -----------------------------------------------------------
----------------------------------------------- EWRS - Bagram -----------------------------------------------------------
evc:addEvent({
	id='Red EWR Bagram Fixed',
	StrikeMission = true,
	action = function()
    RegisterGroupTarget('Red EWR Bagram Fixed',300,L10N:Format("AF_MISSION_EWR_TITLE", "Bagram"),'Red EWR Bagram Fixed',true)
	end,
	canExecute = function()
        if CustomFlags["Red EWR Bagram Fixed"] then return false end
        if ActiveMission['Red EWR Bagram Fixed'] then return false end
		if not Group.getByName('Red EWR Bagram Fixed') then return false end
		if bc:getZoneByName('Bamyan').side ~= 2 then return false end
	return true
end
})
mc:trackMission({
	title = LTFormat("AF_MISSION_EWR_TITLE", "Bagram"),
	description = mc:getFixedEwrDescription('Red EWR Bagram Fixed', "AF_MISSION_EWR_DESC", "Bagram"),
	messageStart = LTFormat("AF_MISSION_EWR_START", "Bagram"),
	messageEnd = LTFormat("AF_MISSION_EWR_END", "Bagram"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
	if CustomFlags["Red EWR Bagram Fixed"] then return false end
    if ActiveMission['Red EWR Bagram Fixed'] then return true end
	return false
	end,
})

-----------------------------------------------END EWRS - Bagram-----------------------------------------------------------
----------------------------------------------- EWRS - Sharana -----------------------------------------------------------
evc:addEvent({
	id='Red EWR Sharana Fixed',
	StrikeMission = true,
	action = function()
    RegisterGroupTarget('Red EWR Sharana Fixed',300,L10N:Format("AF_MISSION_EWR_TITLE", "Sharana"),'Red EWR Sharana Fixed',true)
	end,
	canExecute = function()
        if CustomFlags["Red EWR Sharana Fixed"] then return false end
        if ActiveMission['Red EWR Sharana Fixed'] then return false end
        if not Group.getByName('Red EWR Sharana Fixed') then return false end
		if bc:getZoneByName('Ghazni Heliport').side ~= 2 then return false end
	return true
end
})
mc:trackMission({
	title = LTFormat("AF_MISSION_EWR_TITLE", "Sharana"),
	description = mc:getFixedEwrDescription('Red EWR Sharana Fixed', "AF_MISSION_EWR_DESC", "Sharana"),
	messageStart = LTFormat("AF_MISSION_EWR_START", "Sharana"),
	messageEnd = LTFormat("AF_MISSION_EWR_END", "Sharana"),
    startAction = function()
         if not missionCompleted and trigger.misc.getUserFlag(180) == 0 then
            trigger.action.outSoundForCoalition(2, "ding.ogg")
        end
    end,
    endAction = function()
	end,
	isActive = function()
	if CustomFlags["Red EWR Sharana Fixed"] then return false end
    if ActiveMission['Red EWR Sharana Fixed'] then return true end
	return false
	end,
})

-----------------------------------------------END EWRS - Sharana-----------------------------------------------------------
---------------------------------------------------- general missions -------------------------------------------------------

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

-------------------------------------------- CAS 1 --------------------------------------------
local airstrike_COOLDOWN = 1800
local enemyStrikeGroups = BuildEnabledTemplateList(
	ColdWarTechEra and {'evt-attackcw'} or {'evt-attack', 'evt-attackcw', 'evt-attack-option 2'},
	RedEnemyStrikePlaneEnabled
)
local modernStrikeGroups = #enemyStrikeGroups > 1 and RedEnemyStrikePlaneEnabled['evt-attackcw'] == true
	and BuildEnabledTemplateList({'evt-attack', 'evt-attack-option 2'}, RedEnemyStrikePlaneEnabled)
local casGrp = enemyStrikeGroups[1] or 'evt-attack'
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
	currentGroupName = function() return casGrp end,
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
		casGrp = groups[math.random(1, #groups)]
		local spawned = Respawn.SpawnAtPoint(casGrp, spawnPoint, heading, 5, airstrikeAltitudeFt, nil, true)
		return spawned, casGrp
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
		if Group.getByName(casGrp)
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
		if Group.getByName(casGrp)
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
		local gr = Group.getByName(casGrp)
		if gr then return true end
		ActiveMission['cas'] = nil
		return false
	end
})
-------------------------------------------- End of CAS 2 -----------------------------------------

-------------------------------------------- CAS 2 --------------------------------------------
--[[ local airstrike2_COOLDOWN = 1800
local lastairstrike2_COOLDOWN  = -airstrike2_COOLDOWN
local casGrp = Era=='Coldwar' and 'evt-CAScw2' or 'evt-CAS2'
Group.getByName('evt-CAS2'):destroy()
Group.getByName('evt-CAScw2'):destroy()
evc:addEvent({
	id='cas2',
	action=function()
		RespawnGroup(casGrp)
		RegisterGroupTarget(casGrp,500,L10N:Get("SYRIA_MISSION_INTERCEPT_AIRSTRIKE_TITLE"))
		timer.scheduleFunction(function()
			local tgts = {'Paphos','Ercan','Gecitkale','Pinarbashi','Larnaca','Incirlik'}
			local valid={}
			for _,v in ipairs(tgts) do
				if bc:getZoneByName(v).side==2 and not bc:getZoneByName(v).suspended then valid[#valid+1]=v end
			end
			if #valid~=0 then
				local choice=valid[math.random(1,#valid)]
				if Group.getByName(casGrp) then bc:engageZone(choice,casGrp) end
			end
		end,{},timer.getTime()+3)
	end,
	canExecute=function()
		if timer.getTime()-lastairstrike2_COOLDOWN<airstrike2_COOLDOWN then return false end
		if Group.getByName(casGrp) then return false end
		local triggers={'Paphos','Incirlik'}
		if math.random(1,100)<70 then return false end
		for _,v in ipairs(triggers) do
			if bc:getZoneByName(v).side==2 and not bc:getZoneByName(v).suspended then return true end
		end
		return false
	end
})
mc:trackMission({
	title = LTGet("SYRIA_MISSION_INTERCEPT_AIRSTRIKE_TITLE"),
	description = LTGet("SYRIA_MISSION_INTERCEPT_AIRSTRIKE_DESC_NS"),
	messageStart = LTGet("SYRIA_MISSION_INTERCEPT_AIRSTRIKE_START"),
	messageEnd =function(T) lastairstrike_COOLDOWN=timer.getTime() return LT(T):Get("SYRIA_MISSION_INTERCEPT_AIRSTRIKE_END") end,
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
		local g1 = Group.getByName('evt-CAS2')
		local g2 = Group.getByName('evt-CAScw2')
		if g1 or g2 then
			return true
		else
			return false
		end
	end
})  ]]
-------------------------------------------- End of CAS 2 -----------------------------------------

----------------------------------------------- End of Associates -----------------------------------------------------------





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


-------------------------- WelcomeMessage statics ---------------------------------

airbaseStatics = {
["Checkpoint Alpha"] = {"Checkpoint Alphaammo", "Checkpoint Alphafuel", "Checkpoint Alphatent1", "Checkpoint Alphatent2", "Checkpoint Alphatent3", "Checkpoint Alphatent4", "Checkpoint Alphacommand", "Checkpoint Alphawind"},
["Checkpoint Bravo"] = {"Checkpoint Bravoammo", "Checkpoint Bravofuel", "Checkpoint Bravotent1", "Checkpoint Bravotent2", "Checkpoint Bravotent3", "Checkpoint Bravotent4", "Checkpoint Bravocommand", "Checkpoint Bravowind"},
["Checkpoint Charlie"] = {"Checkpoint Charlieammo", "Checkpoint Charliefuel", "Checkpoint Charlietent1", "Checkpoint Charlietent2", "Checkpoint Charlietent3", "Checkpoint Charlietent4", "Checkpoint Charliecommand", "Checkpoint Charliewind"},
["Checkpoint Delta"] = {"Checkpoint Deltaammo", "Checkpoint Deltafuel", "Checkpoint Deltatent1", "Checkpoint Deltatent2", "Checkpoint Deltatent3", "Checkpoint Deltatent4", "Checkpoint Deltacommand", "Checkpoint Deltawind"},
["Checkpoint Kabul W"] = {"Checkpoint Kabul Wammo", "Checkpoint Kabul Wfuel", "Checkpoint Kabul Wtent1", "Checkpoint Kabul Wtent2", "Checkpoint Kabul Wtent3", "Checkpoint Kabul Wtent4", "Checkpoint Kabul Wcommand", "Checkpoint Kabul Wwind"},
["Checkpoint Kabul S"] = {"Checkpoint Kabul Sammo", "Checkpoint Kabul Sfuel", "Checkpoint Kabul Stent1", "Checkpoint Kabul Stent2", "Checkpoint Kabul Stent3", "Checkpoint Kabul Stent4", "Checkpoint Kabul Scommand", "Checkpoint Kabul Swind"},
["Checkpoint Kabul E"] = {"Checkpoint Kabul Eammo", "Checkpoint Kabul Efuel", "Checkpoint Kabul Etent1", "Checkpoint Kabul Etent2", "Checkpoint Kabul Etent3", "Checkpoint Kabul Etent4", "Checkpoint Kabul Ecommand", "Checkpoint Kabul Ewind"},
["FOB Kunar"] = {"FOB Kunarammo", "FOB Kunarfuel", "FOB Kunartent1", "FOB Kunartent2", "FOB Kunartent3", "FOB Kunartent4", "FOB Kunarcommand", "FOB Kunarwind"},
["FOB-Jamsheed"] = {"FOB-Jamsheedammo", "FOB-Jamsheedfuel", "FOB-Jamsheedtent1", "FOB-Jamsheedtent2", "FOB-Jamsheedtent3", "FOB-Jamsheedtent4", "FOB-Jamsheedcommand", "FOB-Jamsheedwind"},
["FOB-Bostick"] = {"FOB-Bostickammo", "FOB-Bostickfuel", "FOB-Bosticktent1", "FOB-Bosticktent2", "FOB-Bosticktent3", "FOB-Bosticktent4", "FOB-Bostickcommand", "FOB-Bostickwind"},
["FOB-Lagman"] = {"FOB-Lagmanammo", "FOB-Lagmanfuel", "FOB-Lagmantent1", "FOB-Lagmantent2", "FOB-Lagmantent3", "FOB-Lagmantent4", "FOB-Lagmancommand", "FOB-Lagmanwind"},
["FOB-Shank"] = {"FOB-Shankammo", "FOB-Shankfuel", "FOB-Shanktent1", "FOB-Shanktent2", "FOB-Shanktent3", "FOB-Shanktent4", "FOB-Shankcommand", "FOB-Shankwind"},
["FOB-Javid Basharat"] = {"FOB-Javid Basharatammo", "FOB-Javid Basharatfuel", "FOB-Javid Basharattent1", "FOB-Javid Basharattent2", "FOB-Javid Basharattent3", "FOB-Javid Basharattent4", "FOB-Javid Basharatcommand", "FOB-Javid Basharatwind"},
["FOB-Hamid Karzai"] = {"FOB-Hamid Karzaiammo", "FOB-Hamid Karzaifuel", "FOB-Hamid Karzaitent1", "FOB-Hamid Karzaitent2", "FOB-Hamid Karzaitent3", "FOB-Hamid Karzaitent4", "FOB-Hamid Karzaicommand", "FOB-Hamid Karzaiwind"},
["FOB-Ismail Khan"] = {"FOB-Ismail Khanammo", "FOB-Ismail Khanfuel", "FOB-Ismail Khantent1", "FOB-Ismail Khantent2", "FOB-Ismail Khantent3", "FOB-Ismail Khantent4", "FOB-Ismail Khancommand", "FOB-Ismail Khanwind"},
["FOB-Ahmad Shah Massoud"] = {"FOB-Ahmad Shah Massoudammo", "FOB-Ahmad Shah Massoudfuel", "FOB-Ahmad Shah Massoudtent1", "FOB-Ahmad Shah Massoudtent2", "FOB-Ahmad Shah Massoudtent3", "FOB-Ahmad Shah Massoudtent4", "FOB-Ahmad Shah Massoudcommand", "FOB-Ahmad Shah Massoudwind"},
["FOB-Farid Basharat"] = {"FOB-Farid Basharatammo", "FOB-Farid Basharatfuel", "FOB-Farid Basharattent1", "FOB-Farid Basharattent2", "FOB-Farid Basharattent3", "FOB-Farid Basharattent4", "FOB-Farid Basharatcommand", "FOB-Farid Basharatwind"},
["FOB-Delaram"] = {"FOB-Delaramammo", "FOB-Delaramfuel", "FOB-Delaramtent1", "FOB-Delaramtent2", "FOB-Delaramtent3", "FOB-Delaramtent4", "FOB-Delaramcommand", "FOB-Delaramwind"},
["FOB-Fenty"] = {"FOB-Fentyammo", "FOB-Fentyfuel", "FOB-Fentytent1", "FOB-Fentytent2", "FOB-Fentytent3", "FOB-Fentytent4", "FOB-Fentycommand", "FOB-Fentywind"},
}


env.info("Mission Setup : is completed!")


