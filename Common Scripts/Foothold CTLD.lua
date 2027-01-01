---------------------------------------------------------------------------
---------------------------------------------------------------------------
-- ## CTLD ## --

---------------------------------------------------------------------------
-- CTLD: Core Setup & Options
---------------------------------------------------------------------------

BASE:I("CTLD : is loading.")

local function getFootholdLocalization()
    local localization = FH_L10N or FootholdLocalization
    if not localization then
        error("Foothold_Localization.lua must be loaded before using localized CTLD text.", 2)
    end
    return localization
end

local L10N = {
    Get = function(_, ...) return getFootholdLocalization():Get(...) end,
    Format = function(_, ...) return getFootholdLocalization():Format(...) end,
    ForLocale = function(_, ...) return getFootholdLocalization():ForLocale(...) end,
    ForMooseGroup = function(_, ...) return getFootholdLocalization():ForMooseGroup(...) end,
}

local function getCtldGroupTranslator(group)
    return L10N:ForMooseGroup(group)
end

local function formatCtldForGroup(group, key, ...)
    return getCtldGroupTranslator(group):Format(key, ...)
end

local function messageCtldToGroup(group, key, duration, ...)
    MESSAGE:New(formatCtldForGroup(group, key, ...), duration or 15):ToGroup(group)
end

local function sendCtldToGroupOrCoalition(group, key, duration, ...)
    if group and group.IsAlive and group:IsAlive() then
        messageCtldToGroup(group, key, duration, ...)
    else
        trigger.action.outTextForCoalition(2, L10N:Format(key, ...), duration or 15)
    end
end

local function sendCtldToDeployer(deployer, key, duration, ...)
    Foothold_ctld:_SendMessage(formatCtldForGroup(deployer, key, ...), duration or 15, false, deployer)
end

local CTLD_MENU_LABEL_KEYS = {
    ["Zone supplies"] = "CTLD_MENU_ZONE_SUPPLIES",
    ["Airbase Activation Kit"] = "CTLD_MENU_AIRBASE_SPAWN_KIT",
    ["Warehouse"] = "CTLD_MENU_WAREHOUSE",
    ["Supplies"] = "CTLD_MENU_SUPPLIES",
    ["Ammo Truck"] = "CTLD_MENU_AMMO_TRUCK",
    ["Squad 8"] = "CTLD_MENU_SQUAD_8",
    ["Platoon 16"] = "CTLD_MENU_PLATOON_16",
    ["Platoon 32"] = "CTLD_MENU_PLATOON_32",
    ["Anti-Air Soldiers"] = "CTLD_MENU_ANTI_AIR_SOLDIERS",
    ["Mortar Squad"] = "CTLD_MENU_MORTAR_SQUAD",
    ["Engineer soldier"] = "CTLD_MENU_ENGINEER_SOLDIER",
    ["ANTI TANK"] = "CTLD_MENU_ANTI_TANK",
    ["Support"] = "CTLD_MENU_SUPPORT",
    ["SAM/AAA"] = "CTLD_MENU_SAM_AAA",
    ["SAM Addon"] = "CTLD_MENU_SAM_ADDON",
    ["FARP"] = "CTLD_MENU_FARP",
    ["Humvee scout"] = "CTLD_MENU_HUMVEE_SCOUT",
    ["15 of everything"] = "CTLD_MENU_15_EVERYTHING",
    ["25 of everything"] = "CTLD_MENU_25_EVERYTHING",
    ["50 of everything"] = "CTLD_MENU_50_EVERYTHING",
    ["15 A/A Missiles"] = "CTLD_MENU_15_AA_MISSILES",
    ["25 A/A Missiles"] = "CTLD_MENU_25_AA_MISSILES",
    ["50 A/A Missiles"] = "CTLD_MENU_50_AA_MISSILES",
    ["15 A/G Missiles"] = "CTLD_MENU_15_AG_MISSILES",
    ["25 A/G Missiles"] = "CTLD_MENU_25_AG_MISSILES",
    ["50 A/G Missiles"] = "CTLD_MENU_50_AG_MISSILES",
    ["15 A/G Rockets"] = "CTLD_MENU_15_AG_ROCKETS",
    ["25 A/G Rockets"] = "CTLD_MENU_25_AG_ROCKETS",
    ["50 A/G Rockets"] = "CTLD_MENU_50_AG_ROCKETS",
    ["15 A/G Bombs"] = "CTLD_MENU_15_AG_BOMBS",
    ["25 A/G Bombs"] = "CTLD_MENU_25_AG_BOMBS",
    ["50 A/G Bombs"] = "CTLD_MENU_50_AG_BOMBS",
    ["15 (Plane fuel tanks) and pylons"] = "CTLD_MENU_15_FUEL_TANKS_PYLONS",
    ["25 Plane fuel-tanks and pylons"] = "CTLD_MENU_25_FUEL_TANKS_PYLONS",
    ["50 Plane fuel-tanks and pylons"] = "CTLD_MENU_50_FUEL_TANKS_PYLONS",
    ["15 Modded weapons"] = "CTLD_MENU_15_MODDED_WEAPONS",
    ["25 Modded weapons"] = "CTLD_MENU_25_MODDED_WEAPONS",
    ["50 Modded weapons"] = "CTLD_MENU_50_MODDED_WEAPONS",
    ["15 Mods"] = "CTLD_MENU_15_MODDED_WEAPONS",
    ["25 Mods"] = "CTLD_MENU_25_MODDED_WEAPONS",
    ["50 Mods"] = "CTLD_MENU_50_MODDED_WEAPONS",
}

local function ctldLocalizedCargoLabel(T, label)
    local key = CTLD_MENU_LABEL_KEYS[tostring(label)]
    if key then
        return T:Get(key)
    end
    return tostring(label)
end

CTLD_Logging = false
CTLD_Logging_DEEP = false

Foothold_ctld = CTLD:New(coalition.side.BLUE,{"CH.47","Ka.50.III","SA342L", "UH.1H", "Hercules", "Mi.8MT","Ми.8МТВ2","Ми.24П", "Bronco.OV", "UH.60L", "Mi.24P", "OH.58D", "KA.50", "AH.64D", "UH.60.DAP","C.130J.30","C.17A","MH.60R","MV.22B","OSPREY"},"Lufttransportbrigade I")
if GlobalSettings.pvpEnabled == true then
    local injectTroops = Foothold_ctld.InjectTroops
    function Foothold_ctld:InjectTroops(Zone, Cargo, ...)
        local cargoName = Cargo:GetName()
        if cargoName == "Zone Spy" or cargoName == "Demolition Team" then return end
        return injectTroops(self, Zone, Cargo, ...)
    end
    local injectVehicles = Foothold_ctld.InjectVehicles
    function Foothold_ctld:InjectVehicles(Zone, Cargo, ...)
        if Cargo.Name == "Pantsir S1" then
            local templates = Cargo.Templates
            if type(templates) == "table" and #templates == 1 and templates[1] == "Blue SAM Pantsir" then
                templates[1] = "Blue SAM SHORAD Pantsir"
            end
        end
        return injectVehicles(self, Zone, Cargo, ...)
    end
    local injectStatics = Foothold_ctld.InjectStatics
    function Foothold_ctld:InjectStatics(Zone, Cargo, ...)
        if Cargo.Name == "Pantsir S1" then
            local templates = Cargo.Templates
            if type(templates) == "table" and #templates == 1 and templates[1] == "Blue SAM Pantsir" then
                templates[1] = "Blue SAM SHORAD Pantsir"
            end
        end
        return injectStatics(self, Zone, Cargo, ...)
    end
end
Foothold_ctld:SetGroupLocaleResolver(function(_, Group)
    return getFootholdLocalization():GetMooseGroupLocale(Group)
end)
function Foothold_ctld:GetFootholdLocalizedCargoLabel(translator, label)
    if type(translator) == "string" then
        translator = L10N:ForLocale(translator)
    end
    return ctldLocalizedCargoLabel(translator or L10N, label)
end
Foothold_ctld.cratecountry = country.id.CJTF_BLUE
Foothold_ctld.dropcratesanywhere = true
Foothold_ctld.forcehoverload = false
Foothold_ctld.CrateDistance = 65
Foothold_ctld.PackDistance = 120
Foothold_ctld.maximumHoverHeight = 20
Foothold_ctld.minimumHoverHeight = 3
Foothold_ctld.smokedistance = 8000
Foothold_ctld.enableFixedWing = true
Foothold_ctld:AddAllowedFixedWingType("C-17A_GM")
Foothold_ctld.C130JTypes = { ["C-130J-30"] = true, ["C-17A_GM"] = true }
Foothold_ctld.FixedMinAngels = 100 -- for troop/cargo drop via chute in meters, ca 470 ft
Foothold_ctld.FixedMaxSpeed = 200 -- 77mps or 270kph or 150kn
Foothold_ctld.dropAsCargoCrate = true
Foothold_ctld.nobuildinloadzones = GlobalSettings.pvpEnabled ~= true
Foothold_ctld.movecratesbeforebuild = false
Foothold_ctld.hoverautoloading = false
Foothold_ctld.enableslingload = true
Foothold_ctld.usesubcats = true
Foothold_ctld.pilotmustopendoors = true
Foothold_ctld.buildtime = 30
Foothold_ctld.TroopUnloadDistGroundHook = 35
Foothold_ctld.droppedbeacontimeout = 7200
Foothold_ctld.movetroopsdistance = MaxTroopsRunDistanceTowardZone or 5000
Foothold_ctld.onestepmenu = true
Foothold_ctld.basetype = "uh1h_cargo"
Foothold_ctld.RadioSoundFC3 = "beaconsilent.ogg"
Foothold_ctld.VehicleMoveFormation= {AI.Task.VehicleFormation.VEE, AI.Task.VehicleFormation.ECHELON_LEFT, AI.Task.VehicleFormation.ECHELON_RIGHT, AI.Task.VehicleFormation.RANK, AI.Task.VehicleFormation.CONE}

if UseC130LoadAndUnload then
Foothold_ctld.UseC130LoadAndUnload = true
end
Foothold_ctld.returntroopstobase = false

-- Optional server integration. Only a named-group drop can replace CTLD's ground spawn.
do
    local para = ParaSimNative
    if type(para) == "table" and para.EVENT_GROUP_LANDED and type(para.dropGroup) == "function"
        and type(para.ready) == "function" and para.ready() then
        function Foothold_ctld:OnBeforeTroopsSpawned(Group, Unit, unitName, cargo, name, templates)
            local aircraft = Unit:GetTypeName()
            if aircraft ~= "C-130J-30" and aircraft ~= "Hercules" then return false end
            -- One CTLD order must be accepted in full or use the existing path.
            if #templates ~= 1 then return false end
            local catalog = self:_FindTroopsCargoObject(name)
            if not catalog then return false end
            local template = templates[1]
            local source = _DATABASE:GetGroupTemplate(template)
            local slot = self.TroopCounter + 1
            local alias = string.format("%s-%d#%03d", template, math.random(1, 100000), slot)
            local units = {}
            for i, member in ipairs(source.units) do
                units[i] = { name = string.format("%s-%02d", alias, i), type = member.type, skill = member.skill }
            end

            local pickup = cargo._footholdPickupZone or false
            local player = Unit:GetPlayerName()
            local ownerGroup = Group:GetName()
            local function landed(result)
                catalog._airborneTroops = catalog._airborneTroops - 1
                if not result.group or not result.group:isExist() then return end
                local troops = GROUP:FindByName(result.groupName)
                troops.spawntime = timer.getTime()
                troops._footholdPickupZone = pickup
                self.DroppedTroops[slot] = troops
                if catalog.CargoType == CTLD_CARGO.Enum.ENGINEERS then
                    self.Engineers = self.Engineers + 1
                    self.EngineersInField[self.Engineers] = CTLD_ENGINEERING:New(name, result.groupName)
                end
                if self.OnAfterTroopsDeployed then
                    troops._footholdAirdrop = { cargo = catalog, player = player, aircraft = aircraft, groupName = ownerGroup }
                end
                local samePilot = Unit:IsAlive() and Unit:GetPlayerName() == player
                self:__TroopsDeployed(1, samePilot and Group or nil, samePilot and Unit or nil, troops, catalog.CargoType)
            end

            local drop = para.dropGroup(unitName, { name = alias, units = units }, { onGroupLanded = landed })
            if not drop then return false end
            self.TroopCounter = slot
            catalog._airborneTroops = (catalog._airborneTroops or 0) + 1
            return true
        end
    end
end

-- Config flag (default in Foothold Config.lua): false = engineers cannot capture/upgrade zones.
CaptureZoneWithEngineer = CaptureZoneWithEngineer or false

Foothold_ctld:__Start(1)

---------------------------------------------------------------------------
-- CTLD: Pricing
---------------------------------------------------------------------------

local CTLDPriceAliases = {
    ["FARP Huey"] = "FARP",
    ["15 of everything MV-22B"] = "15 of everything CH-47",
}

function Foothold_ctld:_readCargoPolicy(name)
    local alias = CTLDPriceAliases[name]
    local v = CTLDPrices and (CTLDPrices[name] or (alias and CTLDPrices[alias]))
    if type(v) == "table" then
        return v.available ~= false, v.price or v.cost or CTLD_DEFAULT_PRICE or 0, v.reqRank or 0
    end
    return true, v or CTLD_DEFAULT_PRICE or 0, 0
end

function priceOf(name)
    local _, price = Foothold_ctld:_readCargoPolicy(name)
    return price
end

function reqRankOf(name)
    local _, _, reqRank = Foothold_ctld:_readCargoPolicy(name)
    return reqRank
end


local CTLDPriceDefaults = {
  ["Engineer soldier"]       = { price = 50, reqRank = 1 },
  ["Squad 8"]                = { price = 50, reqRank = 1 },
  ["Platoon 16"]             = { price = 100, reqRank = 1 },
  ["Platoon 32"]             = { price = 200, reqRank = 1 },
  ["Anti-Air Soldiers"]      = { price = 100, reqRank = 1 },
  ["Mortar Squad"]           = { price = 100, reqRank = 1 },
  ["Zone Spy"]               = { price = 100, reqRank = 2 },
  ["Demolition Team"]        = { price = 100, reqRank = 2 },
  ["Mephisto"]               = { price = 250, reqRank = 2 },
  ["Humvee"]                 = { price = 250, reqRank = 1 },
  ["Bradly"]                 = { price = 250, reqRank = 1 },
  ["L118"]                   = { price = 150, reqRank = 1 },
  ["Ammo Truck"]             = { price = 100, reqRank = 1 },
  ["Humvee scout"]           = { price = 100, reqRank = 1 },
  ["Linebacker"]             = { price = 300, reqRank = 2 },
  ["Vulcan"]                 = { price = 300, reqRank = 2 },
  ["HAWK System"]            = { price = 750, reqRank = 3 },
  ["Hawk TR Add-on"]         = { price = 250, reqRank = 3 },
  ["Hawk SR Add-on"]         = { price = 250, reqRank = 3 },
  ["Hawk LN Add-on"]         = { price = 250, reqRank = 3 },
  ["NASAMS System"]          = { price = 750, reqRank = 3 },
  ["NASAMS C2 Add-on"]       = { price = 250, reqRank = 3 },
  ["NASAMS SR Add-on"]       = { price = 250, reqRank = 3 },
  ["NASAMS LN Add-on"]       = { price = 250, reqRank = 3 },
  ["FARP"]                   = { price = 500, reqRank = 1 },
  ["Airbase capture"]        = { price = 2000, reqRank = 4 },
  ["FARP with ZELL"]         = { price = 750, reqRank = 1 },
  ["IRIS T STR Add-on"]      = { price = 750, reqRank = 3 },
  ["IRIS T LN Add-on"]       = { price = 500, reqRank = 3 },
  ["IRIS T C2 Add-on"]       = { price = 500, reqRank = 3 },
  ["IRIS T System"]          = { price = 1800, reqRank = 3 },
  ["C-RAM"]                  = { price = 500, reqRank = 2 },
  ["HIMARS GMLRRS HE GUIDED"]= { price = 1000, reqRank = 3 },
  ["FV-107 Scimitar"]        = { price = 250, reqRank = 2 },
  ["FV-101 Scorpion"]        = { price = 250, reqRank = 2 },
  ["Avenger"]                = { price = 250, reqRank = 2 },
}

local function mergeCtldPriceDefaults(defaults, overrides)
  local out = {}
  for k, v in pairs(defaults) do out[k] = v end
  for k, v in pairs(overrides or {}) do out[k] = v end
  return out
end

if GlobalSettings.pvpEnabled == true then
  CTLDPriceDefaults["Pantsir S1"] = { price = 500, reqRank = 2 }
end

CTLDPrices = mergeCtldPriceDefaults(CTLDPriceDefaults, CTLDPrices)

CTLD_DEFAULT_PRICE = 0

---------------------------------------------------------------------------
-- CTLD: Cargo Definitions
---------------------------------------------------------------------------

-- troops
Foothold_ctld:AddTroopsCargo("Squad 8",{"CTLD_TROOPS_ATS"},CTLD_CARGO.Enum.TROOPS,8,80,10)
Foothold_ctld:AddTroopsCargo("Platoon 16",{"CTLD_TROOPS_Platon16"},CTLD_CARGO.Enum.TROOPS,16,80,10)
Foothold_ctld:AddTroopsCargo("Platoon 32",{"CTLD_TROOPS_Platon1"},CTLD_CARGO.Enum.TROOPS,32,80,10)
Foothold_ctld:AddTroopsCargo("Mortar Squad",{"CTLD_TROOPS_MRS"},CTLD_CARGO.Enum.TROOPS,6,80,10,nil,true)
Foothold_ctld:AddTroopsCargo("Engineer soldier",{"CTLD_TROOPS_Engineers"},CTLD_CARGO.Enum.ENGINEERS,1,80,10)
if GlobalSettings.pvpEnabled ~= true then
Foothold_ctld:AddTroopsCargo("Zone Spy",{"CTLD_TROOPS_SPY"},CTLD_CARGO.Enum.TROOPS,1,80,10,nil,true)
if UseStatics then
Foothold_ctld:AddTroopsCargo("Demolition Team",{"CTLD_TROOPS_DEMO"},CTLD_CARGO.Enum.TROOPS,2,80,10,nil,true)
end
end
if Era ~= "Vietnam" then
Foothold_ctld:AddTroopsCargo("Anti-Air Soldiers",{"CTLD_TROOPS_AA"},CTLD_CARGO.Enum.TROOPS,5,80,10,nil,true)
end
-- vehicles and fobs
if Era ~= "Vietnam" then
Foothold_ctld:AddCratesCargo("Mephisto",{"CTLD_CARGO_Mephisto"}, CTLD_CARGO.Enum.VEHICLE, 2, 1500,10, "ANTI TANK")
Foothold_ctld:AddCratesCargo("Humvee",{"CTLD_CARGO_HMMWV"},CTLD_CARGO.Enum.VEHICLE,2,1000,10, "ANTI TANK")
Foothold_ctld:AddCratesCargo("Bradly",{"CTLD_CARGO_Bradly"},CTLD_CARGO.Enum.VEHICLE,2,1500,10, "ANTI TANK")
end
Foothold_ctld:AddCratesCargoNoMove("L118",{"CTLD_CARGO_L118"},CTLD_CARGO.Enum.VEHICLE,1,700,12, "Support",nil,nil,nil,"Cargos",nil,nil, "iso_container_small")
Foothold_ctld:AddCratesCargoNoMove("Ammo Truck",{"CTLD_CARGO_AmmoTruck"},CTLD_CARGO.Enum.VEHICLE,2,800,10, "Support")
Foothold_ctld:AddCratesCargo("Humvee scout",{"CTLD_CARGO_Scout"},CTLD_CARGO.Enum.VEHICLE,2,1000,10, "Support")
Foothold_ctld:AddCratesCargoNoMove("HAWK System",{"CTLD_CARGO_HAWKSite"},CTLD_CARGO.Enum.FOB,4,1900,10, "SAM/AAA",nil,nil,nil,"Cargos",nil,nil, "iso_container_small")

Foothold_ctld:AddCratesCargoNoMove("Hawk TR Add-on", {"CTLD_CARGO_HAWKSite_TR"},CTLD_CARGO.Enum.FOB, 1, 1500, 10, "SAM Addon",nil,nil,nil,"Cargos","cds_crate",nil, "iso_container_small")
Foothold_ctld:AddCratesCargoNoMove("Hawk SR Add-on", {"CTLD_CARGO_HAWKSite_SR"},CTLD_CARGO.Enum.FOB, 1, 1500, 15, "SAM Addon",nil,nil,nil,"Cargos","cds_crate",nil, "iso_container_small")
Foothold_ctld:AddCratesCargoNoMove("Hawk LN Add-on", {"CTLD_CARGO_HAWKSite_LN"},CTLD_CARGO.Enum.FOB, 1, 1500, 10, "SAM Addon",nil,nil,nil,"Cargos","cds_crate",nil, "iso_container_small")

if Era=='Modern' then
Foothold_ctld:AddCratesCargoNoMove("NASAMS System",{"CTLD_CARGO_NasamsSite"},CTLD_CARGO.Enum.FOB,4,1900,10, "SAM/AAA",nil,nil,nil,"Cargos",nil,nil, "iso_container_small")

Foothold_ctld:AddCratesCargoNoMove("NASAMS C2 Add-on",{"CTLD_CARGO_NasamsSite_C2"},CTLD_CARGO.Enum.FOB, 1, 1500, 10, "SAM Addon",nil,nil,nil,"Cargos","cds_crate",nil, "iso_container_small")
Foothold_ctld:AddCratesCargoNoMove("NASAMS SR Add-on",{"CTLD_CARGO_NasamsSite_SR"},CTLD_CARGO.Enum.FOB, 1, 1500, 15, "SAM Addon",nil,nil,nil,"Cargos","cds_crate",nil, "iso_container_small")
Foothold_ctld:AddCratesCargoNoMove("NASAMS LN Add-on",{"CTLD_CARGO_NasamsSite_LN"},CTLD_CARGO.Enum.FOB, 1, 1500, 10, "SAM Addon",nil,nil,nil,"Cargos","cds_crate",nil, "iso_container_small")


Foothold_ctld:AddCratesCargoNoMove("IRIS T STR Add-on", {"CTLD_CARGO_IRISTSLM_STR"},CTLD_CARGO.Enum.FOB, 1, 2500, 10, "SAM Addon",nil,nil,nil,"Cargos","cds_crate",nil, "iso_container_small")
Foothold_ctld:AddCratesCargoNoMove("IRIS T LN Add-on", {"CTLD_CARGO_IRISTSLM-LN"},CTLD_CARGO.Enum.FOB, 1, 3500, 15, "SAM Addon",nil,nil,nil,"Cargos","cds_crate",nil, "iso_container_small")
Foothold_ctld:AddCratesCargoNoMove("IRIS T C2 Add-on", {"CTLD_CARGO_IRISTSLM_C2"},CTLD_CARGO.Enum.FOB, 1, 1900, 10, "SAM Addon",nil,nil,nil,"Cargos","cds_crate",nil, "iso_container_small")
Foothold_ctld:AddCratesCargoNoMove("IRIS T System", {"CTLD_CARGO_IRISTSLM_System"}, CTLD_CARGO.Enum.FOB, 3, 2800, 10, "SAM/AAA", nil,nil,nil,"Cargos","cds_crate",nil, "iso_container_small")
if GlobalSettings.pvpEnabled == true and hasGroupTemplate("Blue SAM SHORAD Pantsir") then
Foothold_ctld:AddCratesCargoNoMove("Pantsir S1", {"Blue SAM SHORAD Pantsir"}, CTLD_CARGO.Enum.FOB, 2, 3000, 10, "SAM/AAA",nil,nil,nil,nil,nil,nil,"iso_container")
end
Foothold_ctld:AddCratesCargoNoMove("C-RAM", {"CTLD_CARGO_CRAM"}, CTLD_CARGO.Enum.FOB, 2, 1000, 10, "SAM/AAA")
Foothold_ctld:AddCratesCargoNoMove("HIMARS GMLRRS HE GUIDED",{"CTLD_CARGO_GMLRS_HE"},CTLD_CARGO.Enum.VEHICLE,2,3500,12, "Support", nil,nil,nil,"Cargos",nil,nil, "iso_container_small")
end
if Era ~= "Vietnam" then
Foothold_ctld:AddCratesCargo("Linebacker",{"CTLD_CARGO_Linebacker"},CTLD_CARGO.Enum.VEHICLE,2,1500,10, "SAM/AAA")
Foothold_ctld:AddCratesCargo("Vulcan",{"CTLD_CARGO_Vulcan"}, CTLD_CARGO.Enum.VEHICLE, 2, 1500,10, "SAM/AAA")
end
Foothold_ctld:AddUnits("Humvee",{"CTLD_CARGO_HMMWV"},CTLD_CARGO.Enum.VEHICLE,10, "ANTI TANK")
Foothold_ctld:AddUnits("Humvee scout",{"CTLD_CARGO_Scout"}, CTLD_CARGO.Enum.VEHICLE, 10, "Support")
if Era ~= "Vietnam" then
Foothold_ctld:AddUnits("Mephisto",{"CTLD_CARGO_Mephisto"},CTLD_CARGO.Enum.VEHICLE,10, "ANTI TANK")
Foothold_ctld:AddUnits("Vulcan",{"CTLD_CARGO_Vulcan"}, CTLD_CARGO.Enum.VEHICLE, 10, "SAM/AAA")
Foothold_ctld:AddUnits("Avenger",{"CTLD_CARGO_Avenger"}, CTLD_CARGO.Enum.VEHICLE, 10, "SAM/AAA")
Foothold_ctld:AddUnits("FV-107 Scimitar",{"CTLD_CARGO_Scimitar"}, CTLD_CARGO.Enum.VEHICLE, 10, "Support")
Foothold_ctld:AddUnits("FV-101 Scorpion",{"CTLD_CARGO_Scorpion"}, CTLD_CARGO.Enum.VEHICLE, 10, "Support")
end
Foothold_ctld:AddCratesCargo("FARP Huey",{"CTLD_TROOP_FOB"},CTLD_CARGO.Enum.FOB,3,700,10, "FARP",nil,nil,"UH-1H","Cargos","ammo_cargo",nil, "cds_crate")
Foothold_ctld:AddCratesCargo("FARP",{"CTLD_TROOP_FOB"},CTLD_CARGO.Enum.FOB,3,1200,10, "FARP",nil,nil,nil,"Cargos","ammo_cargo",nil, "cds_crate")
if _DATABASE.Templates.Groups["CTLD_TROOP_FOB_ZELL"] then
Foothold_ctld:AddCratesCargo("FARP with ZELL",{"CTLD_TROOP_FOB_ZELL"},CTLD_CARGO.Enum.FOB,3,750,10, "FARP",nil,nil,nil,"Cargos","ammo_cargo",nil, "cds_crate")
end

function Foothold_ctld.RegisterAirbaseCaptureCargo(ctld)
  if not Foothold_ctld:_readCargoPolicy("Airbase capture") then return end
  ctld.skipSavedCrates = ctld.skipSavedCrates or {}
  ctld.skipSavedCrates["Airbase capture"] = true
  if env.mission.theatre == "Caucasus" then return end
  if ctld:_FindCratesCargoObject("Airbase capture") then return end
  ctld:AddCratesCargo("Airbase capture", {}, CTLD_CARGO.Enum.STATIC, 4, 3000, nil,
    "Airbase capture", false, nil, { "C-130J-30" }, "Cargos", "iso_container_small")
  ctld:AddCratesCargo("Airbase capture", {}, CTLD_CARGO.Enum.STATIC, 5, 2000, nil,
    "Airbase capture", false, nil, { "CH-47Fbl1", "MV-22B" }, "Cargos", "cds_crate")

  Foothold_ctld.InstallAirbaseKitMenu(ctld)
end

function Foothold_ctld.InstallAirbaseKitMenu(ctld)
  if ctld._airbaseKitMenuInstalled then return end
  ctld._airbaseKitMenuInstalled = true
  -- Refresh looks up by name. Keep the aircraft-specific kit chosen when this menu was built.
  local addQuantities = ctld._AddCrateQuantityMenus
  function ctld:_AddCrateQuantityMenus(group, unit, menu, cargo, stock, capacity)
    if cargo.Name == "Airbase capture" or cargo.Name == "Airbase Activation Kit" then
      menu.airbaseKitCargo = menu.airbaseKitCargo or cargo
      cargo = menu.airbaseKitCargo
      if not self:IsC130J(unit) then
        -- Request one complete kit on the ground. Each lift still uses the aircraft's own limits.
        MENU_GROUP_COMMAND:New(group, "1", menu, self._GetCrateQuantity, self, group, unit, cargo, 1)
        return self
      end
    end
    return addQuantities(self, group, unit, menu, cargo, stock, capacity)
  end
end

Foothold_ctld.RegisterAirbaseCaptureCargo(Foothold_ctld)

function Foothold_ctld.RegisterActivationCargo(ctld)
  if not AirbaseActivation.enabled() or not ctld:_readCargoPolicy("Airbase Activation Kit") then return end
  local name = "Airbase Activation Kit"
  ctld.skipSavedCrates = ctld.skipSavedCrates or {}
  ctld.skipSavedCrates[name] = true
  ctld.airbaseKitByType = {}
  local function add(count, mass, shape, types)
    ctld:AddCratesCargo(name, {}, CTLD_CARGO.Enum.STATIC, count, mass, nil,
      name, true, nil, types, "Cargos", shape)
    local kit = ctld.Cargo_Crates[#ctld.Cargo_Crates]
    for _, unitType in ipairs(types) do
      ctld.airbaseKitByType[unitType] = kit
    end
  end
  add(1, 4000, "iso_container_small", {"C-130J-30"})
  add(2, 2300, "ammo_cargo", {"Mi-8MT"})
  add(1, 500, "ammo_cargo", {"Mi-24P", "UH-1H"})
  add(2, 3500, "cds_crate", {"CH-47Fbl1"})
  add(1, 2000, "cds_crate", {"MV-22B"})
  add(1, 2000, "ammo_cargo", {"UH-60L_DAP", "UH-60L"})
  add(1, 350, "ammo_cargo", {"SA342L"})

  -- CTLD replaces its quantity menu index on rebuild. Keep the C-130 capacity buttons current.
  local refresh = ctld._RefreshLoadCratesMenu
  function ctld:_RefreshLoadCratesMenu(group, unit)
    local logistics = group.CTLDTopmenu and group.CTLDTopmenu.ParentMenu
    if logistics and logistics.airbaseKitMenu and group.CTLD_CrateMenus then
      group.CTLD_CrateMenus[name] = logistics.airbaseKitMenu
    end
    return refresh(self, group, unit)
  end
  Foothold_ctld.InstallAirbaseKitMenu(ctld)
end

Foothold_ctld.RegisterActivationCargo(Foothold_ctld)

local function addStaticFromType(name, typeName, mass, subCategory, unitTypes, displayName) return Foothold_ctld:AddStaticsCargoFromType(name, typeName, mass, nil, subCategory, true, nil, unitTypes, nil, nil, nil, displayName) end

addStaticFromType("Zone supplies C-130J", "iso_container_small", 4000, "Zone supplies", {"C-130J-30","C-17A_GM"}, "Zone supplies")
addStaticFromType("Zone supplies CH-47", "cds_crate", 3500, "Zone supplies", {"CH-47Fbl1"}, "Zone supplies")
addStaticFromType("Zone supplies MV-22B", "cds_crate", 2000, "Zone supplies", {"MV-22B"}, "Zone supplies")
addStaticFromType("Zone supplies UH-1H", "ammo_cargo", 500, "Zone supplies", {"UH-1H"}, "Zone supplies")
addStaticFromType("Zone supplies SA342L", "ammo_cargo", 350, "Zone supplies", {"SA342L"}, "Zone supplies")
addStaticFromType("Zone supplies MI-8", "ammo_cargo", 2300, "Zone supplies", {"Mi-8MT"}, "Zone supplies")
addStaticFromType("Zone supplies Blackhawk", "ammo_cargo", 2000, "Zone supplies", {"UH-60L_DAP","UH-60L"}, "Zone supplies")
addStaticFromType("Zone supplies Mi-24P", "ammo_cargo", 500, "Zone supplies", {"Mi-24P"}, "Zone supplies")

addStaticFromType("15 of everything CH-47", "cds_crate", 3500, "Warehouse", {"CH-47Fbl1"}, "15 of everything")
addStaticFromType("15 of everything MV-22B", "cds_crate", 2500, "Warehouse", {"MV-22B"}, "15 of everything")
addStaticFromType("15 of everything MI-8", "cds_crate", 3500, "Warehouse", {"Mi-8MT"}, "15 of everything")
addStaticFromType("15 of everything Blackhawk", "ammo_cargo", 2000, "Warehouse", {"UH-60L_DAP","UH-60L"}, "15 of everything")

addStaticFromType("15 A/A Missiles", "ammo_cargo", 1000, "Warehouse", {"CH-47Fbl1","UH-1H","Mi-8MT","Mi-24P","UH-60L_DAP","UH-60L"}, "15 A/A Missiles")
addStaticFromType("15 A/G Missiles", "ammo_cargo", 1000, "Warehouse", {"CH-47Fbl1","UH-1H","Mi-8MT","Mi-24P","UH-60L_DAP","UH-60L"}, "15 A/G Missiles")
addStaticFromType("15 A/G Rockets", "ammo_cargo", 500, "Warehouse", {"CH-47Fbl1","UH-1H","Mi-8MT","Mi-24P","UH-60L_DAP","UH-60L"}, "15 A/G Rockets")
addStaticFromType("15 A/G Bombs", "ammo_cargo", 1000, "Warehouse", {"CH-47Fbl1","UH-1H","Mi-8MT","Mi-24P","UH-60L_DAP","UH-60L"}, "15 A/G Bombs")
addStaticFromType("15 (Plane fuel tanks) and pylons", "ammo_cargo", 500, "Warehouse", {"CH-47Fbl1","UH-1H","Mi-8MT","Mi-24P","UH-60L_DAP","UH-60L"}, "15 (Plane fuel tanks) and pylons")

addStaticFromType("50 of everything", "iso_container", 8000, "Warehouse", {"C-130J-30","C-17A_GM"}, "50 of everything")
addStaticFromType("50 A/A Missiles", "iso_container_small", 2000, "Warehouse", {"C-130J-30","C-17A_GM"}, "50 A/A Missiles")
addStaticFromType("50 A/G Missiles", "iso_container_small", 2000, "Warehouse", {"C-130J-30","C-17A_GM"}, "50 A/G Missiles")
addStaticFromType("50 A/G Rockets", "iso_container_small", 2000, "Warehouse", {"C-130J-30","C-17A_GM"}, "50 A/G Rockets")
addStaticFromType("50 A/G Bombs", "iso_container_small", 2000, "Warehouse", {"C-130J-30","C-17A_GM"}, "50 A/G Bombs")
addStaticFromType("50 Plane fuel-tanks and pylons", "iso_container_small", 2000, "Warehouse", {"C-130J-30","C-17A_GM"}, "50 Plane fuel-tanks and pylons")
addStaticFromType("25 of everything", "iso_container_small", 4000, "Warehouse", {"C-130J-30","C-17A_GM"}, "25 of everything")
addStaticFromType("25 A/A Missiles", "cds_crate", 1000, "Warehouse", {"C-130J-30","MV-22B","C-17A_GM"}, "25 A/A Missiles")
addStaticFromType("25 A/G Missiles", "cds_crate", 1000, "Warehouse", {"C-130J-30","MV-22B","C-17A_GM"}, "25 A/G Missiles")
addStaticFromType("25 A/G Rockets", "cds_crate", 1000, "Warehouse", {"C-130J-30","MV-22B","C-17A_GM"}, "25 A/G Rockets")
addStaticFromType("25 A/G Bombs", "cds_crate", 1000, "Warehouse", {"C-130J-30","MV-22B","C-17A_GM"}, "25 A/G Bombs")
addStaticFromType("25 Plane fuel-tanks and pylons", "cds_crate", 1000, "Warehouse", {"C-130J-30","MV-22B","C-17A_GM"}, "25 Plane fuel-tanks and pylons")

if AllowMods and Era == "Modern" then
addStaticFromType("25 Modded weapons", "cds_crate", 1000, "Warehouse", {"C-130J-30","MV-22B","C-17A_GM"}, "25 Modded weapons")
addStaticFromType("50 Modded weapons", "iso_container_small", 2000, "Warehouse", {"C-130J-30","C-17A_GM"}, "50 Modded weapons")
addStaticFromType("15 Modded weapons", "ammo_cargo", 500, "Warehouse", {"CH-47Fbl1","UH-1H","Mi-8MT","Mi-24P","UH-60L_DAP","UH-60L"}, "15 Modded weapons")
end
---------------------------------------------------------------------------
-- Zone Supply: Cargo Types
---------------------------------------------------------------------------


do
    for _, catalog in ipairs({Foothold_ctld.Cargo_Troops, Foothold_ctld.Cargo_Crates, Foothold_ctld.Cargo_Statics}) do
        for _, cargo in ipairs(catalog) do
            local available = Foothold_ctld:_readCargoPolicy(cargo.Name)
            cargo.DontShowInMenu = cargo.DontShowInMenu or not available
        end
    end
    local unavailableUnitTypes
    for _, entry in ipairs(Foothold_ctld.C130GetUnits or {}) do
        local available = Foothold_ctld:_readCargoPolicy(entry.Name)
        if not available then
            unavailableUnitTypes = unavailableUnitTypes or {}
            entry.UnitTypes = unavailableUnitTypes
        end
    end
end

local ZONE_SUPPLY_TYPES = {
  ["Zone supplies C-130J"] = true,
  ["Zone supplies UH-1H"] = true,
  ["Zone supplies MI-8"] = true,
  ["Zone supplies Mi-24P"] = true,
  ["Zone supplies CH-47"] = true,
  ["Zone supplies MV-22B"] = true,
  ["Zone supplies Blackhawk"] = true,
  ["Zone supplies SA342L"] = true,
}

---------------------------------------------------------------------------
-- CTLD Persistence: Limits
---------------------------------------------------------------------------


-- How many of the units loaded from the save file should be spawned next time?
-- Oldest will be deleted first.

MAX_AT_SPAWN = MAX_AT_SPAWN or {
    ["Engineer soldier"]        = 0,
    ["Mephisto"]                = 2,
    ["Humvee"]                  = 2,
    ["Bradly"]                  = 2,
    ["L118"]                    = 3,
    ["Ammo Truck"]              = 3,
    ["Humvee scout"]            = 1,
    ["Squad 8"]                 = 0,
    ["Platoon 16"]              = 0,
    ["Platoon 32"]              = 0,
    ["Anti-Air Soldiers"]       = 2,
    ["Mortar Squad"]            = 2,
    ["Zone Spy"]                = 0,
    ["Demolition Team"]         = 0,
    ["Linebacker"]              = 2,
    ["Vulcan"]                  = 2,
    ["HAWK System"]             = 3,
    ["Hawk TR Add-on"]          = 3,
    ["Hawk SR Add-on"]          = 3,
    ["Hawk LN Add-on"]          = 8,
    ["NASAMS System"]           = 3,
    ["NASAMS C2 Add-on"]        = 3,
    ["NASAMS SR Add-on"]        = 3,
    ["NASAMS LN Add-on"]        = 8,
    ["Tank Abrahams"]           = 0,
    ["FARP"]                    = 3,
    ["IRIS T STR Add-on"]       = 3,
    ["IRIS T LN Add-on"]        = 8,
    ["IRIS T C2 Add-on"]        = 3,
    ["IRIS T System"]           = 2,
    ["C-RAM"]                   = 4,
    ["HIMARS GMLRRS HE GUIDED"] = 4,
    ["FV-107 Scimitar"]         = 2,
    ["FV-101 Scorpion"]         = 2,
    ["Avenger"]                 = 2,
}
if GlobalSettings.pvpEnabled == true and MAX_AT_SPAWN["Pantsir S1"] == nil then
  MAX_AT_SPAWN["Pantsir S1"] = 4
end
-- How many farps do you want to load? 
-- Oldest will not be spawned if the number is exceded.
MAX_SAVED_FARPS      = MAX_SAVED_FARPS or 3


CTLDUnitCapabilities = CTLDUnitCapabilities or {
    ["SA342Mistral"] = { false, true, 0, 2, 10, 400 },
    ["SA342L"] = { false, true, 1, 2, 10, 400 },
    ["SA342M"] = { false, true, 0, 2, 10, 400 },
    ["SA342Minigun"] = { false, true, 0, 2, 10, 400 },
    ["UH-1H"] = { true, true, 1, 8, 15, 800 },
    ["Mi-8MT"] = { true, true, 3, 16, 15, 6000 },
    ["Mi-8MTV2"] = { true, true, 3, 18, 15, 6000 },
    ["Ka-50"] = { false, false, 0, 0, 15, 400 },
    ["Ka-50_3"] = { false, false, 0, 0, 15, 400 },
    ["Mi-24P"] = { true, true, 2, 8, 15, 1000 },
    ["Mi-24V"] = { true, true, 2, 8, 15, 1000 },
    ["Hercules"] = { true, true, 8, 20, 25, 20000 },
    ["C-130J-30"] = { true, true, 7, 64, 35, 21500 },
    ["UH-60L"] = { true, true, 2, 20, 16, 3500 },
    ["UH-60L_DAP"] = { true, true, 2, 20, 16, 3500 },
    ["AH-64D_BLK_II"] = { false, false, 0, 0, 15, 400 },
    ["CH-47Fbl1"] = { true, true, 5, 32, 20, 10800 },
    ["OH58D"] = { false, false, 0, 0, 14, 400 },
}

CTLDUnitCapabilities["MV-22B"] = CTLDUnitCapabilities["MV-22B"] or { true, true, 4, 24, 20, 9000 }
CTLDUnitCapabilities["C-17A_GM"] = CTLDUnitCapabilities["C-17A_GM"] or { true, true, 18, 102, 53, 77500 }
for unitType, v in pairs(CTLDUnitCapabilities) do
    local slots = v[3]
    if unitType == "SA342L" and AirbaseActivation.enabled() and slots == 0 then slots = 1 end
    Foothold_ctld:SetUnitCapabilities(unitType, v[1], v[2], slots, v[4], v[5], v[6])
end

---------------------------------------------------------------------------
-- CTLD: Zones
---------------------------------------------------------------------------

-- ZONES
if Era ~= "Vietnam" then
Foothold_ctld:AddCTLDZone("Tarawa",CTLD.CargoZoneType.SHIP,SMOKECOLOR.Blue,true,false,250,25)
Foothold_ctld:AddCTLDZone("Khasab Tarawa",CTLD.CargoZoneType.SHIP,SMOKECOLOR.Blue,true,false,250,25)
Foothold_ctld:AddCTLDZone("HMS Invincible",CTLD.CargoZoneType.SHIP,SMOKECOLOR.Blue,true,false,210,24)
Foothold_ctld:AddCTLDZone("CVN-72",CTLD.CargoZoneType.SHIP,SMOKECOLOR.Blue,true,false,330,35)
Foothold_ctld:AddCTLDZone("CVN-73",CTLD.CargoZoneType.SHIP,SMOKECOLOR.Blue,true,false,330,35)
Foothold_ctld:AddCTLDZone("CVN-74",CTLD.CargoZoneType.SHIP,SMOKECOLOR.Blue,true,false,330,35)
Foothold_ctld:AddCTLDZone("CVN-59",CTLD.CargoZoneType.SHIP,SMOKECOLOR.Blue,true,false,325,35)
Foothold_ctld:AddCTLDZone("FOB ALPHA",CTLD.CargoZoneType.SHIP,SMOKECOLOR.Blue,true,false,250,25)
end
for _, zoneObj in ipairs(bc:getZones()) do
    local zoneName = zoneObj.zone
    if not zoneName:lower():find("hidden") and not zoneName:lower():find("carrier") and not zoneName:lower():find("fob alpha") then
        Foothold_ctld:AddCTLDZone(zoneName, CTLD.CargoZoneType.LOAD, SMOKECOLOR.Green, false, false)
        Foothold_ctld:AddCTLDZone(zoneName, CTLD.CargoZoneType.MOVE, SMOKECOLOR.Green, true, false)
    end
end

function addCTLDZonesForBlueControlled(zoneName, knownZone)
    if zoneName then
        local zoneObj = (GlobalSettings.pvpEnabled == true and knownZone) or bc:getZoneByName(zoneName)
        if knownZone and knownZone.side ~= 0 and knownZone.transferReservations then
            local transfers = Foothold_ctld.upgradeTransfers
            for _, order in pairs(knownZone.transferReservations) do
                local run = transfers.active[order]
                if run then transfers.returnCapturedTransfer(run) end
            end
        end
        if zoneObj and not zoneName:lower():find("hidden") and not zoneName:lower():find("dropzone") and not 
            zoneName:lower():find("carrier") and not zoneName:lower():find("fob alpha") then
            if not zoneObj.active then
                Foothold_ctld:DeactivateZone(zoneName, CTLD.CargoZoneType.LOAD)
                Foothold_ctld:DeactivateZone(zoneName, CTLD.CargoZoneType.MOVE)
            elseif zoneObj.side == 2 then
                --env.info("Activating LOAD for zone: " .. tostring(zoneName))
                Foothold_ctld:ActivateZone(zoneName, CTLD.CargoZoneType.LOAD)
                Foothold_ctld:DeactivateZone(zoneName, CTLD.CargoZoneType.MOVE)
            else
                --env.info("Activating MOVE for zone: " .. tostring(zoneName))
                Foothold_ctld:DeactivateZone(zoneName, CTLD.CargoZoneType.LOAD)
                Foothold_ctld:ActivateZone(zoneName, CTLD.CargoZoneType.MOVE)
            end
        end
    else
        for _, zoneObj in ipairs(bc:getZones()) do
            local zName = zoneObj.zone
            if not zName:lower():find("hidden") and not zName:lower():find("carrier") and not zName:lower():find("fob alpha") then
                if not zoneObj.active then
                    Foothold_ctld:DeactivateZone(zName, CTLD.CargoZoneType.LOAD)
                    Foothold_ctld:DeactivateZone(zName, CTLD.CargoZoneType.MOVE)
                elseif zoneObj.side == 2 then
                    --BASE:I("Activating LOAD for zone: " .. tostring(zName))
                    Foothold_ctld:ActivateZone(zName, CTLD.CargoZoneType.LOAD)
                    Foothold_ctld:DeactivateZone(zName, CTLD.CargoZoneType.MOVE)
                else
                    --BASE:I("Activating MOVE for zone: " .. tostring(zName))
                    Foothold_ctld:DeactivateZone(zName, CTLD.CargoZoneType.LOAD)
                    Foothold_ctld:ActivateZone(zName, CTLD.CargoZoneType.MOVE)
                end
            end
        end
    end
    local delivery = Foothold_ctld.specialDelivery
    if delivery and zoneName then delivery.zoneChanged(zoneName) end
end

local scheduler = SCHEDULER:New(nil, function()
    addCTLDZonesForBlueControlled()
end, {}, 5)

---------------------------------------------------------------------------
-- Warehouse + Zone Supply System
---------------------------------------------------------------------------

local TroopUnits = {}
local GroundUnits = {}
deployedTroopsSet = SET_GROUP:New()
zoneCaptureInfo = {}
deployedTroops = {}
local zoneSupplyCrates = {}
Foothold_ctld.ZoneSupplyOnboardByGroup = Foothold_ctld.ZoneSupplyOnboardByGroup or {}

local IRIS_SYSTEM_CARGO_NAME = "IRIS T SLM System"
local IRIS_SYSTEM_TEMPLATE = "CTLD_CARGO_IRISTSLM_System"
local IRIS_ROLE_BY_CARGO_NAME = {
  ["IRIS T SLM LN"] = "LN",
  ["IRIS T SLM STR"] = "STR",
  ["IRIS T SLM C2"] = "C2",
  ["IRIS T LN Add-on"] = "LN",
  ["IRIS T STR Add-on"] = "STR",
  ["IRIS T C2 Add-on"] = "C2",
}
local IRIS_ROLE_BY_TEMPLATE_ID = {
  ["CTLD_CARGO_IRISTSLM-LN"] = "LN",
  ["CTLD_CARGO_IRISTSLM_STR"] = "STR",
  ["CTLD_CARGO_IRISTSLM_C2"] = "C2",
}
local IRIS_ROLE_TO_UNITTYPE = {
  LN = "CHAP_IRISTSLM_LN",
  STR = "CHAP_IRISTSLM_STR",
  C2 = "CHAP_IRISTSLM_CP",
}
local IRIS_BASELINE_COUNTS = { LN = 1, STR = 1, C2 = 1 }
local IRIS_MERGE_DISTANCE = 400
local IRIS_MERGE_SLOT_COUNT = 6
local IRIS_MERGE_BASE_RADIUS = 120
local IRIS_MERGE_RING_STEP = 35
IRIS_RESTORE_UNIT_HEALTH_ON_MERGE = IRIS_RESTORE_UNIT_HEALTH_ON_MERGE or false

local LoadIRISAugments = function() return {} end
local ApplyIRISAugments = function() return false end
local RunIrisOnePassStandaloneMerge = function() return false end

local function getIrisSlotPosition(ax, ay, slotIndex)
  local index = slotIndex or 1
  local ring = math.floor((index - 1) / IRIS_MERGE_SLOT_COUNT)
  local spoke = (index - 1) % IRIS_MERGE_SLOT_COUNT
  local angle = math.rad(spoke * (360 / IRIS_MERGE_SLOT_COUNT))
  local radius = IRIS_MERGE_BASE_RADIUS + (ring * IRIS_MERGE_RING_STEP)
  return ax + math.cos(angle) * radius, ay + math.sin(angle) * radius
end

local function samMergeSpreadLnHeadings(profile, units, baseHeading)
  if not profile or type(units) ~= "table" then return end
  local lnType = profile.role_to_unittype and profile.role_to_unittype.LN or nil
  if not lnType then return end

  local lnUnits = {}
  for _, unit in ipairs(units) do
    if unit and unit.type == lnType then
      lnUnits[#lnUnits + 1] = unit
    end
  end

  local count = #lnUnits
  if count == 0 then return end
  local step = (2 * math.pi) / count
  local base = tonumber(baseHeading) or 0
  for idx, unit in ipairs(lnUnits) do
    local heading = math.fmod(base + ((idx - 1) * step), 2 * math.pi)
    unit.heading = heading
    unit.psi = heading
  end
end

local function samMergeRemoveJunkAtCoordinate(coord, radius, maxGroundDistance, slingCarrier)
  if not coord or not coord.GetVec3 then return end
  local vec3 = coord:GetVec3()
  if not vec3 then return end
  local ground = land.getHeight({ x = vec3.x, y = vec3.z })
  if maxGroundDistance and math.abs(vec3.y - ground) > maxGroundDistance then
    -- DCS can report a slung crate far below terrain just before it breaks.
    if not slingCarrier or not slingCarrier:isExist() then return end
    vec3 = slingCarrier:getPoint()
    ground = land.getHeight({ x = vec3.x, y = vec3.z })
    if math.abs(vec3.y - ground) > maxGroundDistance then return end
  end
  vec3.y = ground
  world.removeJunk({
    id = world.VolumeType.SPHERE,
    params = {
      point = vec3,
      radius = radius or IRIS_MERGE_DISTANCE,
    }
  })
end

local function reflowIrisTemplateLayout(profile, systemTemplate, anchorUnit)
  if not systemTemplate or type(systemTemplate.units) ~= "table" or #systemTemplate.units == 0 then
    return false
  end

  local units = systemTemplate.units
  local anchor = anchorUnit or units[1]
  local ax = (anchor and anchor.x) or systemTemplate.x or 0
  local ay = (anchor and anchor.y) or systemTemplate.y or 0
  local ah = (anchor and (anchor.heading or anchor.psi)) or 0

  if units[1] then
    units[1].x = ax
    units[1].y = ay
    units[1].heading = units[1].heading or ah
    units[1].psi = units[1].psi or units[1].heading or ah
    units[1].unitId = nil
    units[1].groupId = nil
  end

  for i = 2, #units do
    local unit = units[i]
    if unit then
      local px, py = getIrisSlotPosition(ax, ay, i - 1)
      unit.x = px
      unit.y = py
      unit.heading = unit.heading or ah
      unit.psi = unit.psi or unit.heading or ah
      unit.unitId = nil
      unit.groupId = nil
    end
  end

  samMergeSpreadLnHeadings(profile, units, ah)

  return true
end

local function removeGroundUnitEntryByName(groupName)
  if not groupName then return end
  for i = #GroundUnits, 1, -1 do
    local entry = GroundUnits[i]
    if entry and entry.groupName == groupName then
      table.remove(GroundUnits, i)
    end
  end
end

local function findCrateCargoNameByTemplate(self, templateId, fallbackName)
  if not self or type(self.Cargo_Crates) ~= "table" then
    return fallbackName
  end

  for _, cargoData in pairs(self.Cargo_Crates) do
    local templates = cargoData and cargoData.Templates or nil
    if type(templates) == "string" then
      templates = { templates }
    end
    if type(templates) == "table" then
      for _, tplName in pairs(templates) do
        if tplName == templateId then
          if cargoData.GetName then
            return cargoData:GetName()
          end
          return cargoData.Name or fallbackName
        end
      end
    end
  end

  return fallbackName
end

local function samMergeResolveRefundCargo(self, profile, role)
  if not self or not profile or not role then
    return nil, nil, nil
  end

  local templateIds = {}
  for templateId, mappedRole in pairs(profile.role_by_template_id or {}) do
    if mappedRole == role then
      templateIds[#templateIds + 1] = templateId
    end
  end

  table.sort(templateIds)

  for _, templateId in ipairs(templateIds) do
    local cargoName = findCrateCargoNameByTemplate(self, templateId, nil)
    if cargoName then
      local cargoObj = self:_FindCratesCargoObject(cargoName)
      if cargoObj then
        return cargoObj, cargoName, templateId
      end
    end
  end

  return nil, nil, templateIds[1]
end

local function removeDroppedTroopGroupByName(self, groupName)
  if not self or not groupName or type(self.DroppedTroops) ~= "table" then return end
  for idx, grp in pairs(self.DroppedTroops) do
    if grp and grp.GetName and grp:GetName() == groupName then
      self.DroppedTroops[idx] = nil
    end
  end
end

local function trackDroppedTroopGroup(self, grp)
  if not self or not grp then return end
  self.DroppedTroops = self.DroppedTroops or {}
  self.TroopCounter = (self.TroopCounter or 0) + 1
  self.DroppedTroops[self.TroopCounter] = grp
end

local SAM_MERGE_PROFILE_ORDER = { "IRIS", "HAWK", "NASAMS" }
local SAM_MERGE_PROFILES = {
  IRIS = {
    key = "IRIS",
    display_name = "IRIS",
    log_prefix = "[IRIS-MERGE]",
    system_template = IRIS_SYSTEM_TEMPLATE,
    system_cargo_names = { "IRIS T System", IRIS_SYSTEM_CARGO_NAME },
    role_order = { "STR", "LN", "C2" },
    role_by_cargo_name = IRIS_ROLE_BY_CARGO_NAME,
    role_by_template_id = IRIS_ROLE_BY_TEMPLATE_ID,
    role_to_unittype = IRIS_ROLE_TO_UNITTYPE,
    baseline_counts = IRIS_BASELINE_COUNTS,
  },
  HAWK = {
    key = "HAWK",
    display_name = "HAWK",
    log_prefix = "[HAWK-MERGE]",
    system_template = "CTLD_CARGO_HAWKSite",
    system_cargo_names = { "HAWK System", "HAWK Site" },
    role_order = { "TR", "SR", "LN", "PCP", "CWAR" },
    role_by_cargo_name = {
      ["Hawk TR Add-on"] = "TR",
      ["Hawk SR Add-on"] = "SR",
      ["Hawk LN Add-on"] = "LN",
    },
    role_by_template_id = {
      ["CTLD_CARGO_HAWKSite_TR"] = "TR",
      ["CTLD_CARGO_HAWKSite_SR"] = "SR",
      ["CTLD_CARGO_HAWKSite_LN"] = "LN",
    },
    role_to_unittype = {
      TR = "Hawk tr",
      SR = "Hawk sr",
      LN = "Hawk ln",
      PCP = "Hawk pcp",
      CWAR = "Hawk cwar",
    },
    baseline_counts = { TR = 1, SR = 1, LN = 2, PCP = 1, CWAR = 1 },
  },
  NASAMS = {
    key = "NASAMS",
    display_name = "NASAMS",
    log_prefix = "[NASAMS-MERGE]",
    system_template = "CTLD_CARGO_NasamsSite",
    system_cargo_names = { "NASAMS System", "Nasam Site" },
    role_order = { "SR", "C2", "LN" },
    role_by_cargo_name = {
      ["NASAMS C2 Add-on"] = "C2",
      ["NASAMS SR Add-on"] = "SR",
      ["NASAMS LN Add-on"] = "LN",
    },
    role_by_template_id = {
      ["CTLD_CARGO_NasamsSite_C2"] = "C2",
      ["CTLD_CARGO_NasamsSite_SR"] = "SR",
      ["CTLD_CARGO_NasamsSite_LN"] = "LN",
    },
    role_to_unittype = {
      C2 = "NASAMS_Command_Post",
      SR = "NASAMS_Radar_MPQ64F1",
      LN = "NASAMS_LN_C",
    },
    baseline_counts = { C2 = 1, SR = 1, LN = 2 },
  },
}

local function samMergeRoleCountTable(profile)
  local counts = {}
  for _, role in ipairs(profile.role_order or {}) do
    counts[role] = 0
  end
  return counts
end

local function samMergeSystemCargoMatches(profile, cargoName)
  local name = tostring(cargoName or "")
  for _, candidate in ipairs(profile.system_cargo_names or {}) do
    if name == tostring(candidate or "") then
      return true
    end
  end
  return false
end

local function samMergeRoleFromTemplateId(profile, text)
  local haystack = tostring(text or "")
  for templateId, role in pairs(profile.role_by_template_id or {}) do
    if string.find(haystack, templateId, 1, true) then
      return role
    end
  end
  return nil
end

local function samMergeRoleFromUnitType(profile, typeName)
  for role, unitType in pairs(profile.role_to_unittype or {}) do
    if typeName == unitType then
      return role
    end
  end
  return nil
end

local function samMergeReorderUnitsByRole(profile, systemTemplate)
  if not profile or not systemTemplate or type(systemTemplate.units) ~= "table" then return false end
  local roleRank = {}
  for index, role in ipairs(profile.role_order or {}) do
    roleRank[role] = index
  end
  if not next(roleRank) then return false end

  local units = {}
  for index, unit in ipairs(systemTemplate.units) do
    local role = samMergeRoleFromUnitType(profile, unit and unit.type or nil)
    units[#units + 1] = {
      unit = unit,
      roleRank = roleRank[role] or 100000,
      originalIndex = index,
    }
  end

  table.sort(units, function(a, b)
    if a.roleRank == b.roleRank then return a.originalIndex < b.originalIndex end
    return a.roleRank < b.roleRank
  end)

  for index, entry in ipairs(units) do
    systemTemplate.units[index] = entry.unit
  end
  return true
end

local function samMergeIsSystemTemplateText(profile, text)
  local value = tostring(text or "")
  local base = tostring(profile.system_template or "")
  if base == "" then return false end
  if value == base then return true end
  if string.sub(value, 1, #base) ~= base then return false end
  local suffix = string.sub(value, #base + 1, #base + 1)
  return suffix == "-" or suffix == "#" or suffix == ""
end

local function samMergeProfileByKey(profileKey)
  if type(profileKey) ~= "string" then return nil end
  return SAM_MERGE_PROFILES[profileKey]
end

local function samMergeLog(self, profile, message)
  local prefix = (profile and profile.log_prefix) or "[SAM-MERGE]"
  local text = string.format("%s %s", prefix, tostring(message))
  if self and self.I then
    self:I(text)
  else
    env.info(text)
  end
end

local function samMergeIsSystemGroupName(profile, groupName)
  if type(groupName) ~= "string" then return false end
  return samMergeIsSystemTemplateText(profile, groupName)
end

do
  if GlobalSettings.pvpEnabled ~= true then
    Foothold_ctld.directorRadarTemplates = {}
    for _, profile in pairs(SAM_MERGE_PROFILES) do
      Foothold_ctld.directorRadarTemplates[profile.system_template] = true
    end
  end

  local function liveSystemRadar(native, profile, checkLife)
    if not native then return end

    local roles = profile.role_to_unittype
    local radarType = roles.TR or roles.STR or roles.SR
    for _, unit in ipairs(native:getUnits()) do
      if unit:isExist() and unit:getTypeName() == radarType and (not checkLife or unit:getLife() > 0) then
        return unit
      end
    end
  end

  local function systemProfile(name)
    for _, key in ipairs(SAM_MERGE_PROFILE_ORDER) do
      local profile = SAM_MERGE_PROFILES[key]
      if samMergeIsSystemGroupName(profile, name) then return profile end
    end
  end

  function Foothold_ctld:CountSystemsWithRadar()
    local counts = { HAWK = 0, NASAMS = 0, IRIS = 0 }
    for _, group in pairs(self.DroppedTroops) do
      local profile = systemProfile(group:GetName())
      local native = profile and group:GetDCSObject()
      if native and native:isExist() and liveSystemRadar(native, profile, true) then
        counts[profile.key] = counts[profile.key] + 1
      end
    end
    return counts
  end

  local function knownRadarGroup(group)
    local id = group._directorRadarKnownId
    if id then
      local native = group:GetDCSObject()
      if native and native:isExist() and native:getID() == id then return native end
    end
  end

  function Foothold_ctld:RegisterDirectorRadarDeployment(group, known)
    local id = group:GetID()
    group._directorRadarDeploymentId = id
    group._directorRadarKnownId = known and id or nil
    group._directorRadarLineage = nil
  end

  function Foothold_ctld:_inheritDirectorRadarDiscovery(previous, replacement)
    self:RegisterDirectorRadarDeployment(replacement, knownRadarGroup(previous))
    replacement._directorRadarLineage = previous._directorRadarLineage
  end

  local function indexRadarGroup(cache, slot, group, name, profile, native)
    name = name or group:GetName()
    profile = profile or systemProfile(name)
    if not profile then return end
    group._directorRadarSlot = slot
    local id = group._directorRadarKnownId
    if not id then return end
    local entry = cache.groups[name]
    if entry and entry.slot == slot and entry.nativeId == id then return end
    local radar = liveSystemRadar(native or knownRadarGroup(group), profile, true)
    if not radar then return end
    local key = profile.key
    local rangeNm = key == "IRIS" and UTILS.KiloMetersToNM(MANTIS.SamData["IRIS-T SLM"].Range)
      or bc.SAM_THREAT_RANGE_NM[key]
    if not entry then
      entry = { name = name }
      cache.systems[#cache.systems + 1] = entry
      cache.groups[name] = entry
    end
    group._directorRadarLineage = group._directorRadarLineage or {}
    entry.lineage = group._directorRadarLineage
    entry.slot, entry.group, entry.nativeId = slot, group, id
    entry.profile, entry.radar = profile, radar
    entry.row = { point = radar:getPoint(), rangeNm = rangeNm, families = { [key] = rangeNm },
      family = key, name = name, radar = radar, entry = entry }
    cache.rows = nil
  end

  local function indexNewSlots(self, cache)
    for slot = cache.lastSlot + 1, self.TroopCounter do
      local group = self.DroppedTroops[slot]
      if group then indexRadarGroup(cache, slot, group) end
    end
    cache.lastSlot = self.TroopCounter
  end

  -- Publish a new list only when membership or the selected sensor changed.
  -- Existing assignments can compare the list by identity, including on a merge.
  local function publishRadarRows(cache)
    if cache and cache.rows then return cache.rows end
    local rows = {}
    if cache then
      for i, entry in ipairs(cache.systems) do rows[i] = entry.row end
      cache.rows = rows
    end
    if bc._directorCtldRows or #rows > 0 then
      bc._directorCtldRows = #rows > 0 and rows or nil
      bc._capSamThreatViews[1] = nil
    end
    return rows
  end

  function Foothold_ctld:RecordDirectorRadarKill(name, killerGroup, victim)
    local profile = systemProfile(name)
    if not profile or victim:getPlayerName() then return end
    local director = Director:getForSide(coalition.side.RED)
    if not director or not director.config.enabled then return end
    local group = GROUP:FindByName(name)
    if not group then return end
    local id = killerGroup:getID()
    if group._directorRadarDeploymentId ~= id or group._directorRadarKnownId == id then return end
    local native = group:GetDCSObject()
    if not native or not native:isExist() or native:getID() ~= id then return end
    group._directorRadarKnownId = id
    local cache = self._directorRadarCoverage
    if cache then
      local slot = group._directorRadarSlot
      if slot and self.DroppedTroops[slot] == group then
        indexRadarGroup(cache, slot, group, name, profile, native)
      elseif cache.lastSlot < self.TroopCounter then
        indexNewSlots(self, cache)
      end
      publishRadarRows(cache)
    elseif cache == nil then
      self:GetDirectorRadarCoverage()
    end
  end

  local function removeRadarGroup(cache, index)
    local entry = table.remove(cache.systems, index)
    entry.row = nil
    if cache.groups[entry.name] == entry then cache.groups[entry.name] = nil end
    cache.rows = nil
  end

  function Foothold_ctld:OnAfterStatus()
    local cache = self._directorRadarCoverage
    if cache == false or (not cache and GlobalSettings.pvpEnabled == true) then return end
    if GlobalSettings.pvpEnabled == true or GlobalSettings.directorBattlefieldIntelligenceEnabled == false
      or bc._persistenceResetPending then
      if cache then
        self._directorRadarCoverage = nil
        publishRadarRows(nil)
      end
      return
    end
    local director = Director:getForSide(coalition.side.RED)
    if not director or not director.config.enabled then
      if cache then
        self._directorRadarCoverage = nil
        publishRadarRows(nil)
      end
      return
    end
    if not cache then
      self:GetDirectorRadarCoverage()
    else
      local systems = cache.systems
      for i = #systems, 1, -1 do
        local entry = systems[i]
        local stillTracked = self.DroppedTroops[entry.slot] == entry.group
        if not stillTracked or not entry.radar:isExist() or entry.radar:getLife() <= 0 then
          local radar
          if stillTracked and entry.group._directorRadarKnownId == entry.nativeId then
            radar = liveSystemRadar(knownRadarGroup(entry.group), entry.profile, true)
          end
          if radar then
            local row = entry.row
            entry.radar = radar
            entry.row = { point = radar:getPoint(), rangeNm = row.rangeNm, families = row.families,
              family = row.family, name = entry.name, radar = radar, entry = entry }
            cache.rows = nil
          else
            removeRadarGroup(cache, i)
          end
        end
      end
      indexNewSlots(self, cache)
      publishRadarRows(cache)
    end
  end

  function Foothold_ctld:GetDirectorRadarCoverage(now)
    local cache = self._directorRadarCoverage
    if cache == false then return nil end -- CTLD is restoring its saved groups.
    if not cache then
      cache = { systems = {}, groups = {}, lastSlot = self.TroopCounter }
      self._directorRadarCoverage = cache
      for slot, group in pairs(self.DroppedTroops) do indexRadarGroup(cache, slot, group) end
    end
    return cache.rows or publishRadarRows(cache)
  end
end

local function samMergeResolveComponentProfileRole(vehicleGroup, cargoName)
  local role = nil

  if vehicleGroup and vehicleGroup.GetName then
    local groupName = vehicleGroup:GetName()
    for _, profileKey in ipairs(SAM_MERGE_PROFILE_ORDER) do
      local profile = SAM_MERGE_PROFILES[profileKey]
      if samMergeIsSystemGroupName(profile, groupName) then
        return nil, nil
      end
    end
    for _, profileKey in ipairs(SAM_MERGE_PROFILE_ORDER) do
      local profile = SAM_MERGE_PROFILES[profileKey]
      role = samMergeRoleFromTemplateId(profile, groupName)
      if role then
        return profile, role
      end
    end
  end

  if vehicleGroup and vehicleGroup.GetTemplate then
    local template = vehicleGroup:GetTemplate()
    if template then
      for _, profileKey in ipairs(SAM_MERGE_PROFILE_ORDER) do
        local profile = SAM_MERGE_PROFILES[profileKey]
        role = samMergeRoleFromTemplateId(profile, template.name)
        if role then
          return profile, role
        end
      end

      if type(template.units) == "table" then
        for _, unit in ipairs(template.units) do
          local unitType = unit and unit.type or nil
          for _, profileKey in ipairs(SAM_MERGE_PROFILE_ORDER) do
            local profile = SAM_MERGE_PROFILES[profileKey]
            role = samMergeRoleFromUnitType(profile, unitType)
            if role then
              return profile, role
            end
          end
        end
      end
    end
  end

  for _, profileKey in ipairs(SAM_MERGE_PROFILE_ORDER) do
    local profile = SAM_MERGE_PROFILES[profileKey]
    if samMergeSystemCargoMatches(profile, cargoName) then
      return nil, nil
    end
  end

  for _, profileKey in ipairs(SAM_MERGE_PROFILE_ORDER) do
    local profile = SAM_MERGE_PROFILES[profileKey]
    role = profile.role_by_cargo_name and profile.role_by_cargo_name[tostring(cargoName or "")] or nil
    if role then
      return profile, role
    end
  end

  return nil, nil
end

local function samMergeCountRolesInTemplate(profile, template)
  local counts = samMergeRoleCountTable(profile)
  if not template or type(template.units) ~= "table" then return counts end
  for _, unit in ipairs(template.units) do
    local role = samMergeRoleFromUnitType(profile, unit and unit.type or nil)
    if role then
      counts[role] = (counts[role] or 0) + 1
    end
  end
  return counts
end

local function samMergeCountRolesInGroup(profile, group)
  local counts = samMergeRoleCountTable(profile)
  if not group or not group.IsAlive or not group:IsAlive() then return counts end
  local units = group:GetUnits() or {}
  for _, unit in ipairs(units) do
    local role = samMergeRoleFromUnitType(profile, unit and unit.GetTypeName and unit:GetTypeName() or nil)
    if role then
      counts[role] = (counts[role] or 0) + 1
    end
  end
  return counts
end

local function samMergeGetBaseTemplate(profile, systemGroup, restoreHealth)
  if not systemGroup then
    return nil, nil, "system group missing"
  end

  local template = systemGroup:GetTemplate()
  if not template or type(template.units) ~= "table" then
    return nil, nil, "system template missing units"
  end

  if restoreHealth then
    return template, "restore-health", nil
  end

  local aliveCounts = samMergeCountRolesInGroup(profile, systemGroup)
  local aliveTotal = 0
  for _, role in ipairs(profile.role_order or {}) do
    aliveTotal = aliveTotal + (aliveCounts[role] or 0)
  end
  if aliveTotal <= 0 then
    return nil, "preserve-alive-composition", "no alive units in system to merge onto"
  end

  local keptCounts = samMergeRoleCountTable(profile)
  local trimmedUnits = {}

  for _, unit in ipairs(template.units) do
    local role = samMergeRoleFromUnitType(profile, unit and unit.type or nil)
    if not role then
      trimmedUnits[#trimmedUnits + 1] = unit
    else
      local keepMax = aliveCounts[role] or 0
      if (keptCounts[role] or 0) < keepMax then
        keptCounts[role] = (keptCounts[role] or 0) + 1
        trimmedUnits[#trimmedUnits + 1] = unit
      end
    end
  end

  if #trimmedUnits == 0 then
    return nil, "preserve-alive-composition", "no alive units in system to merge onto"
  end

  template.units = trimmedUnits
  return template, "preserve-alive-composition", nil
end

local function samMergeExtractUnitTemplateForRole(profile, groupTemplate, role)
  if not groupTemplate or type(groupTemplate.units) ~= "table" then return nil end
  local wantedType = profile.role_to_unittype and profile.role_to_unittype[role] or nil
  local fallback = nil
  for _, unit in ipairs(groupTemplate.units) do
    if not fallback and unit then
      fallback = unit
    end
    if wantedType and unit and unit.type == wantedType then
      return unit
    end
  end
  return fallback
end

local function samMergeAppendUnitTemplateWithOffset(profile, systemTemplate, unitTemplate, anchorUnit, idx)
  if not systemTemplate or not unitTemplate then return nil end
  systemTemplate.units = systemTemplate.units or {}
  if type(systemTemplate.units) ~= "table" then return nil end

  local clone = UTILS.DeepCopy(unitTemplate)
  local index = idx or 1
  local ax = (anchorUnit and anchorUnit.x) or systemTemplate.x or 0
  local ay = (anchorUnit and anchorUnit.y) or systemTemplate.y or 0

  clone.x, clone.y = getIrisSlotPosition(ax, ay, index)
  clone.heading = (anchorUnit and anchorUnit.heading) or clone.heading or 0
  clone.psi = (anchorUnit and anchorUnit.psi) or clone.psi
  clone.name = string.format("%s-%d", tostring(profile.system_template or "CTLD_CARGO_SAM"), math.random(100000, 999999))
  clone.unitId = nil
  clone.groupId = nil

  table.insert(systemTemplate.units, clone)
  return clone
end

local function samMergeSpawnMergedSystemTemplate(profile, template, preferredName)
  if not template or type(template) ~= "table" then
    return nil, "template missing"
  end
  if type(template.units) ~= "table" or #template.units == 0 then
    return nil, "template has no units"
  end

  local spawnName = preferredName or string.format("%s-%d", tostring(profile.system_template or "CTLD_CARGO_SAM"), math.random(100000, 999999))
  local tpl = UTILS.DeepCopy(template)
  tpl.name = spawnName
  tpl.groupId = nil

  local spawner = SPAWN:NewFromTemplate(tpl, spawnName, nil, true)
  if not spawner then
    return nil, "SPAWN:NewFromTemplate failed"
  end
  local grp = spawner:Spawn()
  if not grp then
    return nil, "spawn returned nil"
  end
  return grp
end

local function samMergeSyncGroundUnits(self, profile, oldSystemName, oldComponentName, newSystemName, playerName)
  if type(newSystemName) ~= "string" or newSystemName == "" then return end

  removeGroundUnitEntryByName(oldSystemName)
  removeGroundUnitEntryByName(oldComponentName)
  removeGroundUnitEntryByName(newSystemName)

  local fallbackCargoName = profile.system_cargo_names and profile.system_cargo_names[1] or nil
  local systemCargoName = findCrateCargoNameByTemplate(self, profile.system_template, fallbackCargoName)
  local cargoObject = self and self._FindCratesCargoObject and self:_FindCratesCargoObject(systemCargoName) or nil
  local currentStock = cargoObject and cargoObject:GetStock() or 0
  table.insert(GroundUnits, {
    groupName = newSystemName,
    Timestamp = timer.getTime(),
    CargoName = systemCargoName,
    Stock = currentStock,
    PlayerName = playerName,
  })
  return systemCargoName
end

local function samMergeFindNearestSystemGroup(profile, coord, maxDist)
  if not coord then return nil, nil end
  local searchRadius = maxDist or IRIS_MERGE_DISTANCE
  if searchRadius <= 0 then searchRadius = IRIS_MERGE_DISTANCE end

  local nearestGroup = nil
  local nearestDist = nil
  local seen = {}

  for _, entry in ipairs(GroundUnits) do
    local gname = entry and entry.groupName or nil
    if gname and not seen[gname] and (samMergeSystemCargoMatches(profile, entry and entry.CargoName or nil) or samMergeIsSystemGroupName(profile, gname)) then
      seen[gname] = true
      local grp = GROUP:FindByName(gname)
      if grp and grp:IsAlive() then
        local gCoord = grp:GetCoordinate()
        if gCoord then
          local dist = coord:Get2DDistance(gCoord)
          if dist <= searchRadius and (not nearestDist or dist < nearestDist) then
            nearestGroup = grp
            nearestDist = dist
          end
        end
      end
    end
  end

  if nearestGroup then
    return nearestGroup, nearestDist
  end

  local tmpZoneName = string.format("%s_MERGE_SCAN_%d", tostring(profile.key or "SAM"), math.random(1, 1000000))
  local nearby = SET_GROUP:New()
    :FilterCoalitions("blue")
    :FilterZones({ ZONE_RADIUS:New(tmpZoneName, coord:GetVec2(), searchRadius, false) })
    :FilterOnce()
  for _, grp in pairs(nearby.Set or {}) do
    if grp and grp:IsAlive() and samMergeIsSystemGroupName(profile, grp:GetName()) then
      local gCoord = grp:GetCoordinate()
      if gCoord then
        local dist = coord:Get2DDistance(gCoord)
        if dist <= searchRadius and (not nearestDist or dist < nearestDist) then
          nearestGroup = grp
          nearestDist = dist
        end
      end
    end
  end

  return nearestGroup, nearestDist
end

local function samMergeTryMergeComponentIntoNearbySystem(self, Group, Vehicle, cargoName, roleHint, profileHint, mergeDistanceOverride)
  local profile = profileHint
  local role = roleHint
  if not profile or not role then
    local resolvedProfile, resolvedRole = samMergeResolveComponentProfileRole(Vehicle, cargoName)
    profile = profile or resolvedProfile
    role = role or resolvedRole
  end
  if not profile or not role then
    return false
  end

  if not Vehicle or not Vehicle.IsAlive or not Vehicle:IsAlive() then
    samMergeLog(self, profile, "Build vehicle is not alive, merge skipped.")
    return false
  end

  local buildCoord = Vehicle:GetCoordinate()
  if not buildCoord then
    samMergeLog(self, profile, "Build vehicle has no coordinate, merge skipped.")
    return false
  end

  local mergeDist = mergeDistanceOverride or IRIS_MERGE_DISTANCE
  if mergeDist <= 0 then mergeDist = IRIS_MERGE_DISTANCE end
  local systemGroup, systemDist = samMergeFindNearestSystemGroup(profile, buildCoord, mergeDist)
  if not systemGroup then
    samMergeLog(self, profile, string.format("No nearby system anchor for %s (role=%s).", tostring(cargoName), tostring(role)))
    return false
  end

  local systemName = systemGroup:GetName()
  local playerRewardEntry = self.PlayerCtldRewards.groupsByName[systemName]
  local componentName = Vehicle:GetName() or "unknown"
  if componentName == systemName then
    samMergeLog(self, profile, "Component group equals system group name, merge skipped.")
    return false
  end

  local systemTemplate, mergeMode, baseErr = samMergeGetBaseTemplate(profile, systemGroup, IRIS_RESTORE_UNIT_HEALTH_ON_MERGE)
  local componentTemplate = Vehicle:GetTemplate()
  if not systemTemplate or not componentTemplate then
    samMergeLog(self, profile, string.format("Missing template for system/component, merge skipped. mode=%s err=%s", tostring(mergeMode), tostring(baseErr)))
    if Group then messageCtldToGroup(Group, "CTLD_SAM_MERGE_FAILED_MISSING_TEMPLATE", 10, tostring(profile.display_name or "SAM")) end
    return false
  end

  local sourceUnit = samMergeExtractUnitTemplateForRole(profile, componentTemplate, role)
  if not sourceUnit then
    samMergeLog(self, profile, "No component unit template found for role " .. tostring(role))
    if Group then messageCtldToGroup(Group, "CTLD_SAM_MERGE_FAILED_NO_COMPONENT", 10, tostring(profile.display_name or "SAM")) end
    return false
  end

  local nextIndex = (systemTemplate.units and #systemTemplate.units or 0) + 1
  local anchorUnit = systemTemplate.units and systemTemplate.units[1] or nil
  if not samMergeAppendUnitTemplateWithOffset(profile, systemTemplate, sourceUnit, anchorUnit, nextIndex) then
    samMergeLog(self, profile, "Failed to append merged unit template.")
    if Group then messageCtldToGroup(Group, "CTLD_SAM_MERGE_FAILED_APPEND", 10, tostring(profile.display_name or "SAM")) end
    return false
  end
  samMergeReorderUnitsByRole(profile, systemTemplate)
  reflowIrisTemplateLayout(profile, systemTemplate, anchorUnit)
  samMergeRemoveJunkAtCoordinate(systemGroup:GetCoordinate(), mergeDist)

  local newSystemName = string.format("%s-%d", tostring(profile.system_template or "CTLD_CARGO_SAM"), math.random(100000, 999999))
  local mergedGroup, err = samMergeSpawnMergedSystemTemplate(profile, systemTemplate, newSystemName)
  if not mergedGroup then
    samMergeLog(self, profile, string.format("Spawn merged system failed: %s", tostring(err)))
    if Group then messageCtldToGroup(Group, "CTLD_SAM_MERGE_FAILED_SPAWN", 10, tostring(profile.display_name or "SAM")) end
    return false
  end

  if self.directorRadarTemplates then self:_inheritDirectorRadarDiscovery(systemGroup, mergedGroup) end
  -- A delayed build callback can still hold the old system wrapper.
  systemGroup._samMergeReplacement = mergedGroup
  if systemGroup and systemGroup:IsAlive() then systemGroup:Destroy() end
  if Vehicle and Vehicle:IsAlive() then Vehicle:Destroy() end

  removeDroppedTroopGroupByName(self, systemName)
  removeDroppedTroopGroupByName(self, componentName)
  trackDroppedTroopGroup(self, mergedGroup)

  local mergedName = mergedGroup:GetName() or newSystemName
  self:RemovePlayerCtldRewardGroup(systemName)
  self:RemovePlayerCtldRewardGroup(componentName)
  local mergedCargoName = samMergeSyncGroundUnits(
    self,
    profile,
    systemName,
    componentName,
    mergedName,
    playerRewardEntry and playerRewardEntry.playerName
  )
  if playerRewardEntry then
    self:RegisterPlayerCtldRewardGroup(mergedGroup, mergedCargoName, playerRewardEntry.playerName)
  end

  samMergeLog(self, profile, string.format("Merged role=%s from %s into %s (dist=%.1f). New group=%s mode=%s",
    tostring(role), tostring(componentName), tostring(systemName), systemDist or -1, tostring(mergedName), tostring(mergeMode)))
  if Group then
    messageCtldToGroup(Group, "CTLD_SAM_MERGE_COMPLETE", 10, tostring(profile.display_name or "SAM"), tostring(role))
  end
  return true
end

local function cargoTypeCanCaptureZone(cargoType)
    if cargoType == CTLD_CARGO.Enum.TROOPS then return true end
    if CaptureZoneWithEngineer and cargoType == CTLD_CARGO.Enum.ENGINEERS then return true end
    return false
end

local function getCargoTypeByName(cargoName, knownOwnerSide)
    if type(cargoName) ~= "string" then return nil end
    local cargoSource = Foothold_ctld
    if GlobalSettings.pvpEnabled == true and knownOwnerSide ~= nil then
        cargoSource = knownOwnerSide == 1 and Foothold_redCtld or Foothold_ctld
    end
    for _, cargoData in pairs(cargoSource.Cargo_Troops or {}) do
        if cargoData and cargoData.GetName and cargoData:GetName() == cargoName then
            return cargoData.CargoType
        end
    end
    return nil
end


---------------------------------------------------------------------------
-- Warehouse: Supply Bundles
---------------------------------------------------------------------------


local WAREHOUSE_SUPPLY_TYPES = {
  ["15 of everything CH-47"]              = { categories = { "AG_MISSILES","AG_ROCKETS","AG_BOMBS","AG_GUIDED_BOMBS","AA_MISSILES","MISC","FUEL_TANKS"}, amount = 15, reward = 150, label = "15 of everything" },
  ["15 of everything MI-8"]               = { categories = { "AG_MISSILES","AG_ROCKETS","AG_BOMBS","AG_GUIDED_BOMBS","AA_MISSILES","MISC","FUEL_TANKS"}, amount = 15, reward = 150, label = "15 of everything" },
  ["15 of everything Blackhawk"]          = { categories = { "AG_MISSILES","AG_ROCKETS","AG_BOMBS","AG_GUIDED_BOMBS","AA_MISSILES","MISC","FUEL_TANKS"}, amount = 15, reward = 150, label = "15 of everything" },
  ["15 A/A Missiles"]                     = { categories = { "AA_MISSILES" },                 amount = 15, reward = 30, label = "15 A/A Missiles" },
  ["15 A/G Missiles"]                     = { categories = { "AG_MISSILES" },                 amount = 15, reward = 30, label = "15 A/G Missiles" },
  ["15 A/G Rockets"]                      = { categories = { "AG_ROCKETS" },                  amount = 15, reward = 30, label = "15 A/G Rockets" },
  ["15 A/G Bombs"]                        = { categories = { "AG_GUIDED_BOMBS" ,"AG_BOMBS"},  amount = 15, reward = 30, label = "15 A/G Bombs" },
  ["15 (Plane fuel tanks) and pylons"]    = { categories = { "FUEL_TANKS","MISC"},            amount = 15, reward = 30, label = "15 (Plane fuel tanks) and pylons" },
  
  ["50 of everything"]                    = { categories = { "AG_MISSILES","AG_ROCKETS","AG_BOMBS","AG_GUIDED_BOMBS","AA_MISSILES","MISC","FUEL_TANKS" }, amount = 50, reward = 150, label = "50 of everything" },
  ["50 A/A Missiles"]                     = { categories = { "AA_MISSILES" },        amount = 50, reward = 50, label = "50 A/A Missiles" },
  ["50 A/G Missiles"]                     = { categories = { "AG_MISSILES" },        amount = 50, reward = 30, label = "50 A/G Missiles" },
  ["50 A/G Rockets"]                      = { categories = { "AG_ROCKETS" },         amount = 50, reward = 30, label = "50 A/G Rockets" },
  ["50 A/G Bombs"]                        = { categories = { "AG_GUIDED_BOMBS", "AG_BOMBS" },    amount = 50, reward = 30, label = "50 A/G Bombs" },
  ["50 Plane fuel-tanks and pylons"]      = { categories = {"FUEL_TANKS", "MISC" },  amount = 50, reward = 30, label = "50 Plane fuel-tanks and pylons" },

  ["25 of everything"]                    = { categories = { "AG_MISSILES","AG_ROCKETS","AG_BOMBS","AG_GUIDED_BOMBS","AA_MISSILES","MISC","FUEL_TANKS" }, amount = 25, reward = 75, label = "25 of everything" },
  ["25 A/A Missiles"]                     = { categories = { "AA_MISSILES" },        amount = 25, reward = 25, label = "25 A/A Missiles" },
  ["25 A/G Missiles"]                     = { categories = { "AG_MISSILES" },        amount = 25, reward = 15, label = "25 A/G Missiles" },
  ["25 A/G Rockets"]                      = { categories = { "AG_ROCKETS" },         amount = 25, reward = 15, label = "25 A/G Rockets" },
  ["25 A/G Bombs"]                        = { categories = { "AG_GUIDED_BOMBS", "AG_BOMBS" },    amount = 25, reward = 15, label = "25 A/G Bombs" },
  ["25 Plane fuel-tanks and pylons"]      = { categories = {"FUEL_TANKS", "MISC" },  amount = 25, reward = 15, label = "25 Plane fuel-tanks and pylons" },
  ["15 Modded weapons"]                   = { categories = { "MODS" }, amount = 15, reward = 30, label = "15 Modded weapons" },
  ["25 Modded weapons"]                   = { categories = { "MODS" }, amount = 25, reward = 15, label = "25 Modded weapons" },
  ["50 Modded weapons"]                   = { categories = { "MODS" }, amount = 50, reward = 30, label = "50 Modded weapons" },
}
WAREHOUSE_SUPPLY_TYPES["15 of everything MV-22B"] = WAREHOUSE_SUPPLY_TYPES["15 of everything CH-47"]

if AllowMods and Era == "Modern" then
  WAREHOUSE_SUPPLY_TYPES["15 Mods"] = { categories = { "MODS" }, amount = 15, reward = 30, label = "15 Mods" }
  WAREHOUSE_SUPPLY_TYPES["25 Mods"] = { categories = { "MODS" }, amount = 25, reward = 15, label = "25 Mods" }
  WAREHOUSE_SUPPLY_TYPES["50 Mods"] = { categories = { "MODS" }, amount = 50, reward = 30, label = "50 Mods" }

  table.insert(WAREHOUSE_SUPPLY_TYPES["15 of everything CH-47"].categories, "MODS")
  table.insert(WAREHOUSE_SUPPLY_TYPES["15 of everything MI-8"].categories, "MODS")
  table.insert(WAREHOUSE_SUPPLY_TYPES["15 of everything Blackhawk"].categories, "MODS")
  table.insert(WAREHOUSE_SUPPLY_TYPES["25 of everything"].categories, "MODS")
  table.insert(WAREHOUSE_SUPPLY_TYPES["50 of everything"].categories, "MODS")
end




if GlobalSettings.pvpEnabled == true then
  Foothold_ctld.WarehouseSupplyTypes = WAREHOUSE_SUPPLY_TYPES
end

---------------------------------------------------------------------------
-- Zone Supply: Settings
---------------------------------------------------------------------------


local ZONE_SUPPLY_AGL_THRESHOLD = 0.5
local ZONE_SUPPLY_CAPTURE_REWARD  = bc.rewards['Zone capture'] or 200
local ZONE_SUPPLY_UPGRADE_REWARD = bc.rewards['Zone upgrade'] or 100
local ZONE_SUPPLY_NOZONE_TTL = 600
local ZONE_SUPPLY_NOZONE_RECHECK = 60
local ZONE_SUPPLY_INACTIVE_TTL = 600
local ZONE_SUPPLY_DESTROY_DELAY = 60
local ZONE_SUPPLY_C130_LANDED_AGL = 10
local ZONE_SUPPLY_C130_ONESHOT_DELAY = 1
local ZONE_SUPPLY_C130_ONESHOT_MOVE_EPS2 = 0.25

local ZONE_SUPPLY_AIRCRAFT_DIMENSIONS = {
  ["CH-47Fbl1"] = { width = 4, height = 6, length = 11, ropelength = 30 },
  ["MV-22B"] = DYNAMICCARGO.AircraftDimensions["MV-22B"],
  ["C-17A_GM"] = DYNAMICCARGO.AircraftDimensions["C-17A_GM"],
  ["Mi-8MTV2"] = { width = 6, height = 6, length = 15, ropelength = 30 },
  ["Mi-8MT"] = { width = 6, height = 6, length = 15, ropelength = 30 },
  ["UH-1H"] = { width = 4, height = 4, length = 9, ropelength = 25 },
  ["SA342L"] = { width = 4, height = 4, length = 12, ropelength = 25 },
  ["Mi-24P"] = { width = 4, height = 5, length = 11, ropelength = 25 },
  ["UH-60L"] = { width = 4, height = 5, length = 10, ropelength = 25 },
  ["UH-60L_DAP"] = { width = 4, height = 5, length = 10, ropelength = 25 },
  ["C-130J-30"] = { width = 4, height = 12, length = 35, ropelength = 0, detach = 14, attach = 10 },
}

---------------------------------------------------------------------------
-- Zone Supply: Runtime State + Helpers
---------------------------------------------------------------------------

local zoneSupplyPendingRemoval = {}
local zoneSupplyCleanupScheduled = false
local warehouseSupplyItemCache = {}
local zoneStorageHandleCache = {}
local supplyZoneWrapperCache = {}
local BuiltFARPCoordinates = {}
local builtFarpSupplyRecordsByName = {}
local externalFarpSupplyRecordsByName = {} -- Runtime-only FarpHere/escort FARPs; never written by SaveFARPS.
supplyZonesSet = supplyZonesSet or {}

local WAREHOUSE_CATEGORY_MULTIPLIER = {
  ["AG_ROCKETS"] = 3,
}

local adjustWarehouseStockAtZone
local zoneSupplyDebug
local c130SupplyLogOnce
local getZoneSupplyStaticKey

function Foothold_ctld.GetFarpCargoRecord(zoneName)
  local farps = bc.dynamicFarpsByName
  if not farps or not zoneName then return nil end
  local record = farps[zoneName]
  if record then return record end
  if zoneName:sub(1, 5) == "CTLD " then
    record = farps[zoneName:sub(6)]
    if record and record.capturedAirbase and record.zone == zoneName then return record end
  end
end

function Foothold_ctld.GetFarpCargoStorage(record, native)
  local storage = record.capturedAirbase and record.storage or STORAGE:FindByName(record.name)
  if storage and storage.airbase == native and storage.warehouse then return storage end
end

local function getBuiltFarpSupplyRecord(zoneName, knownOwnerSide, knownRecord, knownNative)
  if not zoneName then return nil end
  if GlobalSettings.pvpEnabled == true then
    local farp = knownRecord
    if farp == nil then farp = Foothold_ctld.GetFarpCargoRecord(zoneName) end
    if not farp or (farp.name ~= zoneName and (not farp.capturedAirbase or farp.zone ~= zoneName))
      or (knownOwnerSide ~= nil and farp.side ~= knownOwnerSide) then return nil end
    local native = bc:getDynamicFarpAirbase(farp, knownNative)
    if not native then return nil end
    return farp, native
  end
  local capture = Foothold_ctld.GetCapturedAirbase(zoneName, knownOwnerSide)
  if capture then return capture, capture.airport.native end
  local externalFarp = externalFarpSupplyRecordsByName[zoneName]
  if externalFarp then return externalFarp end
  return builtFarpSupplyRecordsByName[zoneName]
end

local function registerFarpSupplyRecord(farp)
  externalFarpSupplyRecordsByName[farp.name] = farp
  return farp
end

local function builtFarpSupplyLabel(farp)
  local stock = math.max(0, math.floor(tonumber(farp.supplyStock) or 0))
  return string.format("%s [SUP] %d", tostring(farp.zone or farp.name), stock)
end

function Foothold_ctld:RegisterFarpSupplyStorage(farpName, supplyTextId, initialStock, knownOwnerSide, knownRecord, knownNative)
  local farp
  if GlobalSettings.pvpEnabled == true then
    farp = getBuiltFarpSupplyRecord(farpName, knownOwnerSide, knownRecord, knownNative)
    if not farp then return nil end
  else
    farp = getBuiltFarpSupplyRecord(farpName)
  end
  if not farp then
    farp = registerFarpSupplyRecord({
      name = farpName,
      supplyStock = math.max(0, math.floor(tonumber(initialStock) or CTLDSupplyCapacity)),
    })
  end
  farp.supplyTextId = supplyTextId
  return builtFarpSupplyLabel(farp)
end

local function updateBuiltFarpSupplyLabel(farp)
  if farp.supplyTextId then
    trigger.action.setMarkupText(farp.supplyTextId, builtFarpSupplyLabel(farp))
  end
end

local function addBuiltFarpSupplyStock(farp, amount)
  local current = math.max(0, math.floor(tonumber(farp.supplyStock) or 0))
  local added = math.max(0, math.floor(tonumber(amount) or 0))
  farp.supplyStock = current + added
  updateBuiltFarpSupplyLabel(farp)
  return farp.supplyStock
end

local function consumeBuiltFarpSupplyStock(farp, amount)
  local current = math.max(0, math.floor(tonumber(farp.supplyStock) or 0))
  local requested = math.max(0, math.floor(tonumber(amount) or 0))
  if requested < 1 or current < requested then
    return false, current
  end
  farp.supplyStock = current - requested
  updateBuiltFarpSupplyLabel(farp)
  return true, farp.supplyStock
end

function Foothold_ctld:GetFarpSupplyStock(farpName, knownOwnerSide)
  if GlobalSettings.pvpEnabled == true then
    local farp, native = getBuiltFarpSupplyRecord(farpName, knownOwnerSide)
    if not farp then return nil end
    return math.max(0, math.floor(tonumber(farp.supplyStock) or 0)), farp, native
  end
  local farp = getBuiltFarpSupplyRecord(farpName)
  if not farp then return nil end
  return math.max(0, math.floor(tonumber(farp.supplyStock) or 0))
end

function Foothold_ctld:AddFarpSupplyStock(farpName, amount, knownOwnerSide, knownRecord, knownNative)
  if GlobalSettings.pvpEnabled == true then
    local farp = getBuiltFarpSupplyRecord(farpName, knownOwnerSide, knownRecord, knownNative)
    if not farp then return nil end
    return addBuiltFarpSupplyStock(farp, amount)
  end
  local farp = getBuiltFarpSupplyRecord(farpName)
  if not farp then return nil end
  return addBuiltFarpSupplyStock(farp, amount)
end

function Foothold_ctld:ConsumeFarpSupplyStock(farpName, amount, knownOwnerSide, knownRecord, knownNative)
  if GlobalSettings.pvpEnabled == true then
    local farp = getBuiltFarpSupplyRecord(farpName, knownOwnerSide, knownRecord, knownNative)
    if not farp then return false, 0 end
    local consumed, available = consumeBuiltFarpSupplyStock(farp, amount)
    return consumed, available, farp
  end
  local farp = getBuiltFarpSupplyRecord(farpName)
  if not farp then return false, 0 end
  return consumeBuiltFarpSupplyStock(farp, amount)
end

local function isCtldSupplyZoneName(zoneName)
  if not zoneName then return false end
  if supplyZonesSet[zoneName] == true then return true end
  if supplyZones then
    for i = 1, #supplyZones do
      local n = supplyZones[i]
      supplyZonesSet[n] = true
    end
  end
  return supplyZonesSet[zoneName] == true
end

local function getSupplyZoneWrapper(name)
  local z = supplyZoneWrapperCache[name]
  if z == false then return nil end
  if z ~= nil then return z end
  z = ZONE:FindByName(name)
  supplyZoneWrapperCache[name] = z or false
  return z
end

-- SPY_TEAM_PURE_BEGIN
Foothold_ctld.SpyTeam = {
  CARGO_NAME = "Zone Spy",
  ROUTE_SPEED_KMH = 36,
  CONTROLLER_SPEED_MPS = 10,
  INTEL_SECONDS = 60 * 60,
}

function Foothold_ctld.SpyTeam.SelectNearestEnemyZone(candidates, maxRange, redSide)
  local best = nil
  for _, candidate in ipairs(candidates or {}) do
    if candidate.side == redSide and candidate.distance <= maxRange then
      local candidateName = candidate.zoneObject.zone
      local bestName = best and best.zoneObject.zone or nil
      if not best
        or candidate.distance < best.distance
        or (candidate.distance == best.distance and candidateName < bestName)
      then
        best = candidate
      end
    end
  end
  return best
end
-- SPY_TEAM_PURE_END

-- DEMOLITION_TEAM_PURE_BEGIN
local Demolition = {
  CARGO_NAME = "Demolition Team",
  ROUTE_SPEED_KMH = 36,
  CONTROLLER_SPEED_MPS = 10,
  WAYPOINT_STANDOFF_M = 35,
  PLANT_REACH_M = 150,
  FUSE_SECONDS = 120,
  PLANNING_SPEED_MPS = 3.5,
  ESCAPE_BOUNDARY_MARGIN_M = 25,
  ESCAPE_CONFIRM_EXTRA_M = 200,
  ESCAPE_TASK_EARLY_M = 160,
  ESCAPE_RAY_COUNT = 16,
  REWARD = 50,
}

function Demolition.ExplosionPower(currentLife)
  local life = math.max(0, tonumber(currentLife) or 0)
  return math.max(100, math.ceil(((life * 0.45) / 50)) * 50)
end

function Demolition.DistanceSquared(a, b)
  local dx = (a.x or 0) - (b.x or 0)
  local dz = (a.z or a.y or 0) - (b.z or b.y or 0)
  return dx * dx + dz * dz
end

function Demolition.SafetyRadius(power)
  local value = math.max(0, tonumber(power) or 0)
  local anchors = {
    { power = 100, radius = 200 },
    { power = 450, radius = 300 },
    { power = 750, radius = 350 },
    { power = 1800, radius = 450 },
  }
  if value <= anchors[1].power then return anchors[1].radius end
  for index = 2, #anchors do
    local upper = anchors[index]
    if value <= upper.power then
      local lower = anchors[index - 1]
      local fraction = (value - lower.power) / (upper.power - lower.power)
      return lower.radius + (upper.radius - lower.radius) * fraction
    end
  end
  return 450 + 50 * math.sqrt((value - 1800) / 1800)
end

function Demolition.BuildHazards(charges)
  local hazards, totalPower = {}, 0
  local weightedX, weightedY, weightedZ = 0, 0, 0
  for _, charge in ipairs(charges or {}) do
    local power = math.max(0, tonumber(charge.power) or 0)
    local point = charge.point
    hazards[#hazards + 1] = {
      point = point,
      power = power,
      radius = Demolition.SafetyRadius(power),
    }
    totalPower = totalPower + power
    weightedX = weightedX + (point.x or 0) * power
    weightedY = weightedY + (point.y or 0) * power
    weightedZ = weightedZ + (point.z or point.y or 0) * power
  end
  if totalPower <= 0 then return hazards, nil, 0 end
  local centroid = {
    x = weightedX / totalPower,
    y = weightedY / totalPower,
    z = weightedZ / totalPower,
  }
  hazards[#hazards + 1] = {
    point = centroid,
    power = totalPower,
    radius = Demolition.SafetyRadius(totalPower),
    aggregate = true,
  }
  return hazards, centroid, totalPower
end

function Demolition.Direction(fromPoint, toPoint)
  local dx = (toPoint.x or 0) - (fromPoint.x or 0)
  local dz = (toPoint.z or toPoint.y or 0) - (fromPoint.z or fromPoint.y or 0)
  local distance = math.sqrt(dx * dx + dz * dz)
  if distance <= 0 then return nil, 0 end
  return { x = dx / distance, y = 0, z = dz / distance }, distance
end

function Demolition.EscapeCandidate(origin, direction, hazards, nextPoint, tag)
  local farthestExit = 0
  for _, hazard in ipairs(hazards) do
    local ox = (origin.x or 0) - (hazard.point.x or 0)
    local oz = (origin.z or origin.y or 0) - (hazard.point.z or hazard.point.y or 0)
    local projection = ox * direction.x + oz * direction.z
    local c = ox * ox + oz * oz - hazard.radius * hazard.radius
    local discriminant = projection * projection - c
    if discriminant >= 0 then
      local root = math.sqrt(discriminant)
      local entryDistance = -projection - root
      local exitDistance = -projection + root
      if c >= -0.001 and exitDistance > 0.001 and (entryDistance > 0.001 or projection < 0) then
        return nil
      end
      if c < 0 and exitDistance > farthestExit then
        farthestExit = exitDistance
      end
    end
  end

  local boundaryDistance = farthestExit + Demolition.ESCAPE_BOUNDARY_MARGIN_M
  local confirmationDistance = boundaryDistance + Demolition.ESCAPE_CONFIRM_EXTRA_M
  local boundaryPoint = {
    x = origin.x + direction.x * boundaryDistance,
    y = origin.y or 0,
    z = (origin.z or origin.y or 0) + direction.z * boundaryDistance,
  }
  local confirmationPoint = {
    x = origin.x + direction.x * confirmationDistance,
    y = origin.y or 0,
    z = (origin.z or origin.y or 0) + direction.z * confirmationDistance,
  }
  local expectedTravel = math.max(0, confirmationDistance - Demolition.ESCAPE_TASK_EARLY_M)
  local feasible = expectedTravel / Demolition.PLANNING_SPEED_MPS <= Demolition.FUSE_SECONDS
  local score = confirmationDistance
  if nextPoint then
    score = score + 0.35 * math.sqrt(Demolition.DistanceSquared(confirmationPoint, nextPoint))
  end
  if not feasible then score = score + 1000000 end
  return {
    tag = tag,
    direction = direction,
    boundaryPoint = boundaryPoint,
    confirmationPoint = confirmationPoint,
    confirmationDistance = confirmationDistance,
    feasible = feasible,
    score = score,
  }
end

function Demolition.PlanEscape(origin, charges, nextPoint)
  local hazards, centroid = Demolition.BuildHazards(charges)
  local nextDirection, nextDistance = nil, 0
  if nextPoint then nextDirection, nextDistance = Demolition.Direction(origin, nextPoint) end
  if nextDirection then
    local exact = Demolition.EscapeCandidate(origin, nextDirection, hazards, nextPoint, "next")
    if exact and exact.feasible and nextDistance >= exact.confirmationDistance then
      exact.direct = true
      exact.hazards = hazards
      return exact
    end
  end

  local candidates = {}
  local awayDirection = centroid and Demolition.Direction(centroid, origin) or nil
  if not awayDirection then awayDirection = { x = 1, y = 0, z = 0 } end
  candidates[#candidates + 1] = { direction = awayDirection, tag = "away" }
  for index = 0, Demolition.ESCAPE_RAY_COUNT - 1 do
    local angle = (2 * math.pi * index) / Demolition.ESCAPE_RAY_COUNT
    candidates[#candidates + 1] = {
      direction = { x = math.cos(angle), y = 0, z = math.sin(angle) },
      tag = "ray-" .. tostring(index),
    }
  end

  local best = nil
  for _, row in ipairs(candidates) do
    local candidate = Demolition.EscapeCandidate(origin, row.direction, hazards, nextPoint, row.tag)
    if candidate and (not best or candidate.score < best.score) then best = candidate end
  end
  if not best then
    best = Demolition.EscapeCandidate(origin, awayDirection, {}, nextPoint, "away")
  end
  best.direct = false
  best.hazards = hazards
  return best
end

function Demolition.PlantPoint(fromPoint, targetPoint)
  local dx = (targetPoint.x or 0) - (fromPoint.x or 0)
  local dz = (targetPoint.z or targetPoint.y or 0) - (fromPoint.z or fromPoint.y or 0)
  local distance = math.sqrt(dx * dx + dz * dz)
  if distance <= 0 then
    return { x = targetPoint.x, y = targetPoint.y or 0, z = targetPoint.z or targetPoint.y or 0 }
  end
  local standoff = math.min(Demolition.WAYPOINT_STANDOFF_M, distance)
  return {
    x = targetPoint.x - (dx / distance) * standoff,
    y = targetPoint.y or 0,
    z = (targetPoint.z or targetPoint.y or 0) - (dz / distance) * standoff,
  }
end

function Demolition.OrderNearest(originPoint, targetRows, limit)
  if limit == 0 then return {} end
  local remaining, ordered = {}, {}
  for _, row in ipairs(targetRows or {}) do
    remaining[#remaining + 1] = row
  end
  local cursor = originPoint
  while #remaining > 0 and (not limit or #ordered < limit) do
    local bestIndex, bestDistance = 1, math.huge
    for index, row in ipairs(remaining) do
      local distance = Demolition.DistanceSquared(cursor, row.point)
      if distance < bestDistance or (distance == bestDistance and row.name < remaining[bestIndex].name) then
        bestIndex, bestDistance = index, distance
      end
    end
    local row = table.remove(remaining, bestIndex)
    ordered[#ordered + 1] = row
    cursor = row.point
  end
  return ordered
end

function Demolition.BalancedQuotas(targetCount, teamCount)
  local quotas = {}
  if teamCount <= 0 then return quotas end
  local base = math.floor(targetCount / teamCount)
  local extra = targetCount % teamCount
  for index = 1, teamCount do
    quotas[index] = base + (index <= extra and 1 or 0)
  end
  return quotas
end

function Demolition.CanCapture(cargoName, defaultCanCapture)
  if cargoName == Demolition.CARGO_NAME or cargoName == Foothold_ctld.SpyTeam.CARGO_NAME then return false end
  return defaultCanCapture == true
end
-- DEMOLITION_TEAM_PURE_END

-- DEMOLITION_TEAM_RUNTIME_BEGIN
Demolition.Charges = Demolition.Charges or {}

function Demolition.FindEntry(groupName)
  for _, entry in ipairs(TroopUnits) do
    if entry.groupName == groupName then return entry end
  end
  return nil
end

-- SPECIAL_TEAM_EXTRACTION_BEGIN
Foothold_ctld.SpecialTeams = Foothold_ctld.SpecialTeams or {}

function Foothold_ctld.SpecialTeams.NearestZoneName(coordinate)
  local bestName, bestDistance = nil, math.huge
  for _, zoneObject in ipairs(bc:getZones()) do
    local wrapper = getSupplyZoneWrapper(zoneObject.zone)
    if wrapper then
      local distance = coordinate:Get2DDistance(wrapper:GetCoordinate())
      if distance < bestDistance or (distance == bestDistance and zoneObject.zone < bestName) then
        bestName = zoneObject.zone
        bestDistance = distance
      end
    end
  end
  return bestName or L10N:Get("COMMON_UNKNOWN")
end

function Foothold_ctld.SpecialTeams.RouteToExtraction(entry, state, teamKind, speed)
  state.extractionAnnounced = false
  local route = {
    entry.Group:GetCoordinate():WaypointGround(speed, "Diamond"),
    COORDINATE:NewFromVec3(state.dropPoint):WaypointGround(
      speed,
      "Diamond",
      {
        entry.Group:TaskFunction(
          "Foothold_ctld.SpecialTeamExtractionWaypoint",
          entry.groupName,
          teamKind,
          state.routeGeneration
        )
      }
    ),
  }
  entry.Group:RouteResume()
  entry.Group:Route(route, 1)
  return true
end

function Foothold_ctld.SpecialTeamExtractionWaypoint(missionGroup, teamGroupName, teamKind, generation)
  local entry = Demolition.FindEntry(teamGroupName)
  if not entry or not missionGroup:IsAlive() then return end
  local state = teamKind == "spy" and entry.Spy or teamKind == "demo" and entry.Demo or nil
  if not state
    or state.routeGeneration ~= generation
    or state.status ~= "returning"
    or state.extractionAnnounced
  then
    return
  end

  state.extractionAnnounced = true
  state.status = "ready-extraction"
  missionGroup:RouteStop()

  local coordinate = missionGroup:GetCoordinate()
  local point = coordinate:GetVec3()
  local zoneName = Foothold_ctld.SpecialTeams.NearestZoneName(coordinate)
  local mgrs = coordinate:ToStringMGRS():gsub("^MGRS%s*", "")
  local messageKey = teamKind == "spy" and "CTLD_SPY_READY_EXTRACTION" or "CTLD_DEMO_READY_EXTRACTION"
  trigger.action.outTextForCoalition(
    coalition.side.BLUE,
    L10N:Format(messageKey, zoneName, mgrs),
    15
  )

  local smokePoint = {
    x = point.x + 30.48,
    y = land.getHeight({ x = point.x + 30.48, y = point.z }),
    z = point.z,
  }
  trigger.action.smoke(smokePoint, trigger.smokeColor.Blue)
end
-- SPECIAL_TEAM_EXTRACTION_END

-- SPY_TEAM_RUNTIME_BEGIN
function Foothold_ctld.SpyTeam.Initialize(entry, deployer, ownerPlayerName, ownerGroupName, dropPoint)
  entry.Spy = {
    deployer = deployer,
    ownerPlayerName = ownerPlayerName,
    ownerGroupName = ownerGroupName,
    dropPoint = dropPoint,
    targetZoneName = nil,
    status = "new",
    routeGeneration = 0,
    activated = false,
    extractionAnnounced = false,
  }
  return entry.Spy
end

function Foothold_ctld.SpyTeam.SelectZone(groupCoordinate)
  local range = Foothold_ctld.movetroopsdistance or 5000
  local candidates = {}
  for _, zoneObject in ipairs(bc:getZones()) do
    local wrapper = getSupplyZoneWrapper(zoneObject.zone)
    if wrapper then
      local insideZone = wrapper:IsCoordinateInZone(groupCoordinate)
      candidates[#candidates + 1] = {
        zoneObject = zoneObject,
        wrapper = wrapper,
        side = zoneObject.side,
        distance = insideZone and 0 or groupCoordinate:Get2DDistance(wrapper:GetCoordinate()),
      }
    end
  end
  return Foothold_ctld.SpyTeam.SelectNearestEnemyZone(candidates, range, coalition.side.RED), range
end

function Foothold_ctld.SpyTeam.SetSpeed(entry)
  entry.Group:GetDCSObject():getController():setSpeed(Foothold_ctld.SpyTeam.CONTROLLER_SPEED_MPS, false)
end

function Foothold_ctld.SpyTeam.RouteHome(entry)
  entry.Spy.routeGeneration = entry.Spy.routeGeneration + 1
  entry.Spy.status = "returning"
  Foothold_ctld.SpecialTeams.RouteToExtraction(
    entry,
    entry.Spy,
    "spy",
    Foothold_ctld.SpyTeam.ROUTE_SPEED_KMH
  )
  Foothold_ctld.SpyTeam.SetSpeed(entry)
  return true
end

function Foothold_ctld.SpyTeam.Start(entry)
  local candidate, range = Foothold_ctld.SpyTeam.SelectZone(entry.Group:GetCoordinate())
  if not candidate then
    entry.Spy.status = "ready-extraction"
    messageCtldToGroup(
      entry.Spy.deployer,
      "CTLD_DEMO_NO_ENEMY_ZONE",
      15,
      math.floor(range + 0.5)
    )
    return false
  end

  entry.Spy.targetZoneName = candidate.zoneObject.zone
  entry.Spy.status = "ingress"
  entry.Group:RouteGroundTo(
    candidate.wrapper:GetCoordinate(),
    Foothold_ctld.SpyTeam.ROUTE_SPEED_KMH,
    "Diamond",
    1
  )
  Foothold_ctld.SpyTeam.SetSpeed(entry)
  return true
end

function Foothold_ctld.SpyTeam.HandleEnteredZone(entry, zoneObject)
  if entry.Spy.activated or entry.Spy.targetZoneName ~= zoneObject.zone then return false end
  if zoneObject.side ~= coalition.side.RED then
    Foothold_ctld.SpyTeam.RouteHome(entry)
    return false
  end

  entry.Group:RouteStop()
  entry.Spy.activated = true
  startZoneIntel(zoneObject.zone, Foothold_ctld.SpyTeam.INTEL_SECONDS, coalition.side.BLUE)
  trigger.action.outTextForCoalition(
    coalition.side.BLUE,
    L10N:Format("CTLD_SPY_INTEL_ACTIVE", zoneObject.zone),
    15
  )
  Foothold_ctld.SpyTeam.RouteHome(entry)
  return true
end
-- SPY_TEAM_RUNTIME_END

function Demolition.StaticIsAlive(targetName)
  local target = StaticObject.getByName(targetName)
  return target and target:isExist() and target:getLife() > 0 and target or nil
end

function Demolition.LivingTargets(zoneObject)
  local targets = {}
  for _, builtName in pairs(zoneObject.built or {}) do
    local target = Demolition.StaticIsAlive(builtName)
    if target then
      targets[#targets + 1] = { name = builtName, point = target:getPoint() }
    end
  end
  table.sort(targets, function(a, b) return a.name < b.name end)
  return targets
end

function Demolition.SelectZone(groupCoordinate)
  local range = Foothold_ctld.movetroopsdistance or 5000
  local hadEnemyZone = false
  local candidates = {}
  for _, zoneObject in ipairs(bc:getZones()) do
    if zoneObject.side == coalition.side.RED then
      local wrapper = getSupplyZoneWrapper(zoneObject.zone)
      if wrapper then
        local distance = groupCoordinate:Get2DDistance(wrapper:GetCoordinate())
        if distance <= range then
          hadEnemyZone = true
          local targets = Demolition.LivingTargets(zoneObject)
          if #targets > 0 then
            candidates[#candidates + 1] = {
              zone = zoneObject,
              distance = distance,
              targets = targets,
            }
          end
        end
      end
    end
  end
  table.sort(candidates, function(a, b)
    if a.distance == b.distance then return a.zone.zone < b.zone.zone end
    return a.distance < b.distance
  end)
  return candidates[1], hadEnemyZone, range
end

function Demolition.SetSpeed(entry)
  local dcsGroup = entry.Group:GetDCSObject()
  dcsGroup:getController():setSpeed(Demolition.CONTROLLER_SPEED_MPS, false)
end

function Demolition.LivingUnitPoints(entry)
  local points = {}
  for _, unit in ipairs(entry.Group:GetDCSObject():getUnits()) do
    if unit:isExist() and unit:getLife() > 0 then
      points[#points + 1] = unit:getPoint()
    end
  end
  return points
end

function Demolition.TargetWithinPlantReach(unitPoints, targetPoint)
  local reachSquared = Demolition.PLANT_REACH_M * Demolition.PLANT_REACH_M
  for _, point in ipairs(unitPoints) do
    if Demolition.DistanceSquared(point, targetPoint) <= reachSquared then return true end
  end
  return false
end

function Demolition.AssignmentContains(entry, targetName)
  for _, target in ipairs(entry.Demo.assignedTargets or {}) do
    if target.name == targetName then return true end
  end
  return false
end

function Demolition.RemoveAssignment(entry, targetName)
  for index = #(entry.Demo.assignedTargets or {}), 1, -1 do
    if entry.Demo.assignedTargets[index].name == targetName then
      table.remove(entry.Demo.assignedTargets, index)
    end
  end
  entry.Demo.currentTarget = entry.Demo.assignedTargets[1] and entry.Demo.assignedTargets[1].name or nil
end

function Demolition.TargetHasLiveCharge(targetName)
  local charge = Demolition.Charges[targetName]
  return charge and not charge.cancelled and not charge.resolved or false
end

function Demolition.AssignEscapeRoute(entry, batch, nextTarget)
  local plan = batch.escapePlan
  entry.Demo.routeGeneration = entry.Demo.routeGeneration + 1
  entry.Demo.currentTarget = nextTarget and nextTarget.name or nil
  entry.Demo.status = "active"
  batch.routeGeneration = entry.Demo.routeGeneration

  local route = {
    entry.Group:GetCoordinate():WaypointGround(Demolition.ROUTE_SPEED_KMH, "Diamond"),
    COORDINATE:NewFromVec3(plan.confirmationPoint):WaypointGround(
      Demolition.ROUTE_SPEED_KMH,
      "Diamond",
      {
        entry.Group:TaskFunction(
          "Foothold_ctld.DemolitionEscapeWaypoint",
          entry.groupName,
          batch.id,
          batch.routeGeneration
        )
      }
    ),
  }
  entry.Group:Route(route, 1)
  Demolition.SetSpeed(entry)
  return true
end

function Demolition.AssignRoute(entry, targetRows)
  local origin = entry.Group:GetCoordinate():GetVec3()
  local ordered = {}
  for _, target in ipairs(targetRows or {}) do
    ordered[#ordered + 1] = target
  end
  if #ordered == 0 then return Demolition.RouteHome(entry) end

  entry.Demo.routeGeneration = entry.Demo.routeGeneration + 1
  entry.Demo.assignedTargets = ordered
  entry.Demo.currentTarget = ordered[1].name
  entry.Demo.status = "active"
  local generation = entry.Demo.routeGeneration
  local route = { entry.Group:GetCoordinate():WaypointGround(Demolition.ROUTE_SPEED_KMH, "Diamond") }
  local target = ordered[1]
  local plantPoint = Demolition.PlantPoint(origin, target.point)
  route[#route + 1] = COORDINATE:NewFromVec3(plantPoint):WaypointGround(
    Demolition.ROUTE_SPEED_KMH,
    "Diamond",
    {
      entry.Group:TaskFunction(
        "Foothold_ctld.DemolitionPlantWaypoint",
        entry.groupName,
        entry.Demo.targetZoneName,
        target.name,
        generation
      )
    }
  )

  entry.Group:Route(route, 1)
  Demolition.SetSpeed(entry)
  return true
end

function Demolition.RouteReserve(entry, targetRow)
  entry.Demo.routeGeneration = entry.Demo.routeGeneration + 1
  entry.Demo.assignedTargets = {}
  entry.Demo.currentTarget = nil
  entry.Demo.status = "reserve"
  entry.Group:RouteGroundTo(
    COORDINATE:NewFromVec3(targetRow.point),
    Demolition.ROUTE_SPEED_KMH,
    "Diamond",
    1
  )
  Demolition.SetSpeed(entry)
  return true
end

function Demolition.RouteHome(entry)
  entry.Demo.routeGeneration = entry.Demo.routeGeneration + 1
  entry.Demo.assignedTargets = {}
  entry.Demo.currentTarget = nil
  entry.Demo.status = "returning"
  Foothold_ctld.SpecialTeams.RouteToExtraction(
    entry,
    entry.Demo,
    "demo",
    Demolition.ROUTE_SPEED_KMH
  )
  Demolition.SetSpeed(entry)
  return true
end

function Demolition.CancelCharges(entry)
  if entry.Demo.activeBatch and not entry.Demo.activeBatch.resolved then
    entry.Demo.activeBatch.cancelled = true
  end
  for _, charge in pairs(entry.Demo.planted or {}) do
    if not charge.resolved then charge.cancelled = true end
  end
end

function Demolition.OwnerIsEligible(charge)
  if not charge.ownerPlayerName or not charge.ownerGroupName then return false end
  local ownerGroup = Group.getByName(charge.ownerGroupName)
  if not ownerGroup then return false end
  for _, unit in ipairs(ownerGroup:getUnits()) do
    if unit:isExist()
      and unit:getLife() > 0
      and unit:getPlayerName() == charge.ownerPlayerName
    then
      return true
    end
  end
  return false
end

function Demolition.BatchClearance(entry, batch)
  local unitPoints = Demolition.LivingUnitPoints(entry)
  if #unitPoints == 0 then return 0, math.huge end
  local minimumMargin = math.huge
  for _, unitPoint in ipairs(unitPoints) do
    for _, hazard in ipairs(batch.hazards or {}) do
      local margin = math.sqrt(Demolition.DistanceSquared(unitPoint, hazard.point)) - hazard.radius
      if margin < minimumMargin then minimumMargin = margin end
    end
  end
  return #unitPoints, minimumMargin
end

function Demolition.ResolveBatchIfComplete(batch)
  if batch.resolved then return true end
  for _, charge in ipairs(batch.charges or {}) do
    if not charge.resolved then return false end
  end
  batch.resolved = true

  local entry = Demolition.FindEntry(batch.teamGroupName)
  if not entry or not entry.Demo or entry.Demo.activeBatch ~= batch then return true end
  entry.Demo.activeBatch = nil
  if not entry.Group:IsAlive()
    or entry.Demo.status ~= "active"
    or bc:getZoneByName(batch.zoneName).side ~= coalition.side.RED
  then
    return true
  end

  local remaining = {}
  for _, row in ipairs(entry.Demo.assignedTargets or {}) do
    local target = Demolition.StaticIsAlive(row.name)
    if target and not Demolition.TargetHasLiveCharge(row.name) then
      remaining[#remaining + 1] = { name = row.name, point = target:getPoint() }
    end
  end
  local ordered = Demolition.OrderNearest(entry.Group:GetCoordinate():GetVec3(), remaining)
  if #ordered > 0 then
    Demolition.AssignRoute(entry, ordered)
  else
    Demolition.RouteHome(entry)
  end
  return true
end

function Demolition.ConfirmCharge(charge)
  if charge.resolved then return nil end
  charge.resolved = true
  if not charge.cancelled and charge.detonated then
    local target = StaticObject.getByName(charge.targetName)
    local destroyed = not target or not target:isExist() or target:getLife() <= 0
    if destroyed and Demolition.OwnerIsEligible(charge) then
      bc:addContribution(charge.ownerPlayerName, coalition.side.BLUE, Demolition.REWARD)
      bc:addTempStat(charge.ownerPlayerName, "Demolition kill", 1)
      bc:recordCareerStat(charge.ownerPlayerName, bc.CAREER_STAT.DemolitionKills, 1)
    end
  end
  Demolition.ResolveBatchIfComplete(charge.batch)
  return nil
end

function Demolition.TryDetonateBatch(batch)
  if batch.resolved or batch.detonated or not batch.fuseElapsed then return nil end
  local zoneObject = bc:getZoneByName(batch.zoneName)
  if batch.cancelled or zoneObject.side ~= coalition.side.RED then
    batch.cancelled = true
    for _, charge in ipairs(batch.charges or {}) do
      charge.cancelled = true
      charge.resolved = true
    end
    Demolition.ResolveBatchIfComplete(batch)
    return nil
  end

  local entry = Demolition.FindEntry(batch.teamGroupName)
  if entry and entry.Group and entry.Group:IsAlive() then
    local livingCount, minimumMargin = Demolition.BatchClearance(entry, batch)
    if livingCount > 0 and minimumMargin < 0 then return nil end
  end

  local armed = {}
  for _, charge in ipairs(batch.charges or {}) do
    if charge.cancelled then
      charge.resolved = true
    elseif Demolition.StaticIsAlive(charge.targetName) then
      armed[#armed + 1] = charge
    else
      charge.resolved = true
    end
  end
  batch.detonated = true
  for _, charge in ipairs(armed) do
    charge.detonated = true
    trigger.action.explosion(charge.point, charge.power)
    timer.scheduleFunction(Demolition.ConfirmCharge, charge, timer.getTime() + 1)
  end
  Demolition.ResolveBatchIfComplete(batch)
  return nil
end

function Demolition.FuseBatch(batch)
  if batch.resolved then return nil end
  batch.fuseElapsed = true
  return Demolition.TryDetonateBatch(batch)
end

function Demolition.RefreshPendingBatch(entry)
  local batch = entry.Demo and entry.Demo.activeBatch or nil
  if batch and batch.fuseElapsed and not batch.resolved then
    Demolition.TryDetonateBatch(batch)
  end
end

function Foothold_ctld.DemolitionEscapeWaypoint(missionGroup, teamGroupName, batchId, generation)
  local entry = Demolition.FindEntry(teamGroupName)
  if not entry or not entry.Demo or not missionGroup:IsAlive() then return end
  local batch = entry.Demo.activeBatch
  if not batch or batch.id ~= batchId or batch.resolved then return end
  if entry.Demo.status ~= "active" or entry.Demo.routeGeneration ~= generation then return end
  local livingCount, minimumMargin = Demolition.BatchClearance(entry, batch)
  if livingCount > 0 and minimumMargin >= 0 then
    batch.escapeConfirmed = true
    if batch.fuseElapsed then Demolition.TryDetonateBatch(batch) end
  end
end

function Demolition.ReservePlantingBatch(entry, zoneName, primaryTargetName, generation)
  local unitPoints = Demolition.LivingUnitPoints(entry)
  if #unitPoints == 0 then return nil end

  local ordered = {}
  for _, row in ipairs(entry.Demo.assignedTargets or {}) do
    if row.name == primaryTargetName then ordered[#ordered + 1] = row end
  end
  for _, row in ipairs(entry.Demo.assignedTargets or {}) do
    if row.name ~= primaryTargetName then ordered[#ordered + 1] = row end
  end

  local candidates = {}
  for _, row in ipairs(ordered) do
    local target = Demolition.StaticIsAlive(row.name)
    if target and not Demolition.TargetHasLiveCharge(row.name) then
      local point = target:getPoint()
      if row.name == primaryTargetName or Demolition.TargetWithinPlantReach(unitPoints, point) then
        candidates[#candidates + 1] = {
          name = row.name,
          target = target,
          point = point,
          power = Demolition.ExplosionPower(target:getLife()),
        }
      end
    end
  end
  if not candidates[1] or candidates[1].name ~= primaryTargetName then return nil end

  local batch = {
    id = string.format("%s:%s:%d:%.3f", entry.groupName, primaryTargetName, generation, timer.getTime()),
    teamGroupName = entry.groupName,
    zoneName = zoneName,
    plantedAt = timer.getTime(),
    charges = {},
    cancelled = false,
    detonated = false,
    resolved = false,
  }
  for _, row in ipairs(candidates) do
    local charge = {
      id = batch.id .. ":" .. row.name,
      targetName = row.name,
      zoneName = zoneName,
      teamGroupName = entry.groupName,
      ownerPlayerName = entry.Demo.ownerPlayerName,
      ownerGroupName = entry.Demo.ownerGroupName,
      point = row.point,
      power = row.power,
      batch = batch,
      cancelled = false,
      detonated = false,
      resolved = false,
    }
    batch.charges[#batch.charges + 1] = charge
  end

  for _, charge in ipairs(batch.charges) do
    entry.Demo.planted[charge.targetName] = charge
    Demolition.Charges[charge.targetName] = charge
  end
  for _, charge in ipairs(batch.charges) do
    Demolition.RemoveAssignment(entry, charge.targetName)
  end
  return batch
end

function Foothold_ctld.DemolitionPlantWaypoint(missionGroup, teamGroupName, zoneName, targetName, generation)
  local entry = Demolition.FindEntry(teamGroupName)
  if not entry or not entry.Demo then return end
  if not missionGroup:IsAlive() then return end
  if entry.Demo.status ~= "active" then return end
  if entry.Demo.routeGeneration ~= generation then return end
  if bc:getZoneByName(zoneName).side ~= coalition.side.RED then return end
  if not Demolition.AssignmentContains(entry, targetName) then return end

  if Demolition.TargetHasLiveCharge(targetName) then
    Demolition.RemoveAssignment(entry, targetName)
    if #entry.Demo.assignedTargets == 0 then Demolition.RouteHome(entry) end
    return
  end

  if not Demolition.StaticIsAlive(targetName) then
    Demolition.RemoveAssignment(entry, targetName)
    if #entry.Demo.assignedTargets == 0 then Demolition.RouteHome(entry) end
    return
  end

  local batch = Demolition.ReservePlantingBatch(entry, zoneName, targetName, generation)
  if not batch then return end
  local nextTarget = entry.Demo.assignedTargets[1]
  batch.escapePlan = Demolition.PlanEscape(
    entry.Group:GetCoordinate():GetVec3(),
    batch.charges,
    nextTarget and nextTarget.point or nil
  )
  batch.hazards = batch.escapePlan.hazards
  entry.Demo.activeBatch = batch
  trigger.action.outTextForCoalition(
    coalition.side.BLUE,
    L10N:Format("CTLD_DEMO_PLANTING", zoneName),
    15
  )
  timer.scheduleFunction(Demolition.FuseBatch, batch, batch.plantedAt + Demolition.FUSE_SECONDS)
  Demolition.AssignEscapeRoute(entry, batch, nextTarget)
end

function Demolition.AssignmentsEqual(left, right)
  if #(left or {}) ~= #(right or {}) then return false end
  for index, target in ipairs(left or {}) do
    if not right[index] or right[index].name ~= target.name then return false end
  end
  return true
end

function Demolition.IsWorkStatus(status)
  return status == "ingress" or status == "reserve" or status == "active"
end

function Demolition.Start(entry)
  local candidate, hadEnemyZone, range = Demolition.SelectZone(entry.Group:GetCoordinate())
  if not candidate then
    entry.Demo.status = "ready-extraction"
    if hadEnemyZone then
      messageCtldToGroup(entry.Demo.deployer, "CTLD_DEMO_NO_STRUCTURE_TARGETS", 15)
    else
      messageCtldToGroup(entry.Demo.deployer, "CTLD_DEMO_NO_ENEMY_ZONE", 15, math.floor(range + 0.5))
    end
    return false
  end

  entry.Demo.targetZoneName = candidate.zone.zone
  local hasOtherTeam = false
  for _, other in ipairs(TroopUnits) do
    if other ~= entry
      and other.Demo
      and other.Demo.targetZoneName == entry.Demo.targetZoneName
      and other.Group
      and other.Group:IsAlive()
      and Demolition.IsWorkStatus(other.Demo.status)
    then
      hasOtherTeam = true
      break
    end
  end

  if not hasOtherTeam then
    local ordered = Demolition.OrderNearest(entry.Group:GetCoordinate():GetVec3(), candidate.targets)
    return Demolition.AssignRoute(entry, ordered)
  end

  entry.Demo.status = "reserve"
  local targetZone = getSupplyZoneWrapper(entry.Demo.targetZoneName)
  if entry.Group:IsPartlyOrCompletelyInZone(targetZone) then
    Demolition.RebalanceZone(entry.Demo.targetZoneName)
    return true
  end

  local provisional = Demolition.OrderNearest(entry.Group:GetCoordinate():GetVec3(), candidate.targets, 1)[1]
  return Demolition.RouteReserve(entry, provisional)
end

function Demolition.RebalanceZone(zoneName)
  local zoneObject = bc:getZoneByName(zoneName)
  if zoneObject.side ~= coalition.side.RED then return false end
  local targetZone = getSupplyZoneWrapper(zoneName)

  local teams = {}
  for _, entry in ipairs(TroopUnits) do
    if entry.Demo
      and entry.Demo.targetZoneName == zoneName
      and entry.Group
      and entry.Group:IsAlive()
      and Demolition.IsWorkStatus(entry.Demo.status)
      and (entry.Demo.status ~= "reserve" or entry.Group:IsPartlyOrCompletelyInZone(targetZone))
    then
      teams[#teams + 1] = entry
    end
  end
  table.sort(teams, function(a, b)
    if a.Timestamp == b.Timestamp then return a.groupName < b.groupName end
    return a.Timestamp < b.Timestamp
  end)
  if #teams == 0 then return false end

  local targets = Demolition.LivingTargets(zoneObject)
  local targetByName = {}
  for _, target in ipairs(targets) do targetByName[target.name] = target end

  local retained = {}
  local retainedNames = {}
  local retainedCount = 0
  for index, entry in ipairs(teams) do
    local targetName = entry.Demo.currentTarget
    if targetName
      and targetByName[targetName]
      and not retainedNames[targetName]
      and not Demolition.TargetHasLiveCharge(targetName)
    then
      retained[index] = targetByName[targetName]
      retainedNames[targetName] = true
      retainedCount = retainedCount + 1
    end
  end

  local remaining = {}
  for _, target in ipairs(targets) do
    if not retainedNames[target.name] and not Demolition.TargetHasLiveCharge(target.name) then
      remaining[#remaining + 1] = target
    end
  end

  local quotas = Demolition.BalancedQuotas(retainedCount + #remaining, #teams)
  for index, entry in ipairs(teams) do
    local wasReserve = entry.Demo.status == "reserve"
    local oldAssignments = entry.Demo.assignedTargets or {}
    local assignments = {}
    local origin = entry.Group:GetCoordinate():GetVec3()
    if retained[index] then
      assignments[#assignments + 1] = retained[index]
      origin = retained[index].point
    end

    local needed = math.max(0, quotas[index] - #assignments)
    local nearest = Demolition.OrderNearest(origin, remaining, needed)
    for nearestIndex = 1, math.min(needed, #nearest) do
      local chosen = nearest[nearestIndex]
      assignments[#assignments + 1] = chosen
      for remainingIndex = #remaining, 1, -1 do
        if remaining[remainingIndex].name == chosen.name then
          table.remove(remaining, remainingIndex)
          break
        end
      end
    end

    local hasActiveBatch = entry.Demo.activeBatch and not entry.Demo.activeBatch.resolved
    if hasActiveBatch then
      entry.Demo.status = "active"
      entry.Demo.assignedTargets = assignments
      entry.Demo.currentTarget = assignments[1] and assignments[1].name or nil
    elseif #assignments == 0 then
      if wasReserve then
        sendCtldToGroupOrCoalition(entry.Demo.deployer, "CTLD_DEMO_NO_STRUCTURE_TARGETS", 15)
      end
      Demolition.RouteHome(entry)
    elseif wasReserve or not Demolition.AssignmentsEqual(oldAssignments, assignments) then
      Demolition.AssignRoute(entry, assignments)
    else
      entry.Demo.status = "active"
      entry.Demo.assignedTargets = assignments
      entry.Demo.currentTarget = assignments[1].name
    end
  end
  return true
end

function Demolition.HandleZoneState(entry, zoneObject)
  if zoneObject.side == coalition.side.NEUTRAL then
    entry.Group:RouteStop()
    entry.Demo.routeGeneration = entry.Demo.routeGeneration + 1
    Demolition.CancelCharges(entry)
    entry.Demo.assignedTargets = {}
    entry.Demo.currentTarget = nil
    entry.Demo.status = "neutral-hold"
    return "held"
  end

  if zoneObject.side == coalition.side.BLUE then
    if entry.Demo.refunded then return "refunded" end
    entry.Demo.routeGeneration = entry.Demo.routeGeneration + 1
    Demolition.CancelCharges(entry)
    entry.Demo.assignedTargets = {}
    entry.Demo.currentTarget = nil
    entry.Demo.refunded = true
    entry.Demo.status = "refunded"
    Foothold_ctld:AddStockTroops(entry.CargoName, 1)
    sendCtldToGroupOrCoalition(entry.Demo.deployer, "CTLD_TROOPS_RETURNED_TO_BASE", 10)
    entry.Group:Destroy()
    return "refunded"
  end

  if zoneObject.side == coalition.side.RED and entry.Demo.status == "neutral-hold" then
    Demolition.RouteHome(entry)
    return "returning"
  end
  return entry.Demo.status
end
-- DEMOLITION_TEAM_RUNTIME_END

---------------------------------------------------------------------------
-- C-130 Auto Build (Load/Unload)
---------------------------------------------------------------------------

local c130AutoBuildSets = {}
local c130AutoBuildCrates = {}
local ctldBuildRewardHelperOwners = {}
local C130_AUTO_AIRBORNE_AGL = 8
local C130_OWNER_RESOLVE_MAX3D = 250
local C130_OWNER_RESOLVE_MOVE2D = 10
local C130_OWNER_RESOLVE_NEAR2D = 4

local function c130AutoBuildCarrierBlocksBuild(set)
  local dcsGroup = set.groupName and Group.getByName(set.groupName) or nil
  if not dcsGroup then return false end
  if GlobalSettings.pvpEnabled == true and dcsGroup:getCoalition() ~= set.ctld.coalition then return false end

  local hasPlayer = false
  for i, v in pairs(dcsGroup:getUnits()) do
    if v:getPlayerName() then
      hasPlayer = true
      if Utils.isInAir(v) then
        return false
      end
    end
  end

  return hasPlayer
end

local function c130AutoBuildNotifyGroup(set)
  local dcsGroup = set.groupName and Group.getByName(set.groupName) or nil
  if not dcsGroup then return nil end
  if GlobalSettings.pvpEnabled == true and dcsGroup:getCoalition() ~= set.ctld.coalition then return nil end

  for i, v in pairs(dcsGroup:getUnits()) do
    if v:getPlayerName() then
      local mooseGroup = GROUP:FindByName(set.groupName)
      if mooseGroup then
        return mooseGroup
      end
      return nil
    end
  end

  return nil
end

local c130AutoBuildClientSet = SET_CLIENT:New():FilterAlive():FilterFunction(function(client)
  local t = client:GetTypeName()
  return t == "C-130J-30" or (t == "C-17A_GM" and client:GetCoalition() == coalition.side.BLUE)
end):FilterStart()

local function resolveC130AutoBuildOwner(setId, vec3)
  local set = c130AutoBuildSets[setId]
  if not set then return end

  local pos = COORDINATE:NewFromVec3(vec3)
  local bestNearClient = nil
  local bestNear2D = math.huge
  local bestClient = nil
  local bestD = math.huge
  for _, cl in pairs(c130AutoBuildClientSet:GetAliveSet() or {}) do
    if GlobalSettings.pvpEnabled ~= true or cl:GetCoalition() == set.ctld.coalition then
    local clCoord = cl:GetCoordinate()
    local d2 = clCoord:Get2DDistance(pos)
    if d2 <= C130_OWNER_RESOLVE_NEAR2D and d2 < bestNear2D then
      bestNear2D = d2
      bestNearClient = cl
    end
    local d = clCoord:Get3DDistance(pos)
    if d < bestD then
      bestD = d
      bestClient = cl
    end
    end
  end

  if bestNearClient then
    bestClient = bestNearClient
  else
    if not bestClient or bestD > C130_OWNER_RESOLVE_MAX3D then return end
  end

  local playerName = bestClient:GetPlayerName() or _DATABASE:_FindPlayerNameByUnitName(bestClient:GetName()) or "None"
  local groupName = bestClient:GetGroup():GetName()
  local unitName = bestClient:GetName()

  local carrierUnit
  if GlobalSettings.pvpEnabled == true then
    carrierUnit = bestClient:GetDCSObject()
    if not carrierUnit or carrierUnit:getCoalition() ~= set.ctld.coalition then return end
    set.countryId = carrierUnit:getCountry()
  end
  set.playerName = playerName
  set.groupName = groupName
  set.unitName = unitName
  set.aircraftId = bc:getCareerAircraftId(bestClient:GetTypeName())
  for _, key in ipairs(set.crates) do
    local entry = c130AutoBuildCrates[key]
    if entry and (GlobalSettings.pvpEnabled ~= true or not entry.onboard) then
      entry.playerName = playerName
      entry.groupName = groupName
      entry.unitName = unitName
      entry._unitObj = carrierUnit
      entry._unitDim = nil
    end
  end
end



local function notifyC130Auto(set, key, ...)
  if set.groupName then
    local grp = GROUP:FindByName(set.groupName)
    if grp and (GlobalSettings.pvpEnabled ~= true or grp:GetCoalition() == set.ctld.coalition) then
      local text = formatCtldForGroup(grp, key, ...)
      MESSAGE:New(text, 12):ToGroup(grp)
      return
    end
  end
  local text = L10N:Format(key, ...)
  if GlobalSettings.pvpEnabled == true then
    MESSAGE:New(text, 12):ToCoalition(set.ctld.coalition)
  else
  MESSAGE:New(text, 12):ToBlue()
  end
end

local function registerC130AutoBuildSet(groupName, playerName, unitName, pickupZone, cargoItems, ownerCtld, knownCarrierUnit)
  local pvpEnabled = GlobalSettings.pvpEnabled == true
  local carrierUnit
  if pvpEnabled then
    if bc._persistenceResetPending then return end
    carrierUnit = knownCarrierUnit
    if carrierUnit == nil then carrierUnit = unitName and Unit.getByName(unitName) or nil end
    if not carrierUnit or carrierUnit:getCoalition() ~= ownerCtld.coalition then return end
  end
  local setId = string.format("C130AUTO-%s-%d", groupName or "GROUP", math.random(1, 1e9))
  if not pvpEnabled then carrierUnit = unitName and Unit.getByName(unitName) or nil end
  local setData = {
    id = setId,
    ctld = pvpEnabled and ownerCtld or nil,
    countryId = pvpEnabled and carrierUnit:getCountry() or nil,
    groupName = groupName,
    playerName = playerName,
    unitName = unitName,
    aircraftId = carrierUnit and bc:getCareerAircraftId(carrierUnit:getTypeName()) or nil,
    pickupZone = pickupZone,
    crates = {},
    required = 0,
    completed = false,
  }

  for _, cargoItem in ipairs(cargoItems) do
    local cargoId = pvpEnabled and cargoItem or ((cargoItem.GetID and cargoItem:GetID()) or cargoItem.ID)
    local staticObj = (cargoItem.GetPositionable and cargoItem:GetPositionable()) or nil
    if cargoId and staticObj and (not pvpEnabled or not c130AutoBuildCrates[cargoId]) then
      c130AutoBuildCrates[cargoId] = {
        cargo = cargoItem,
        static = staticObj,
        pickupZone = pickupZone,
        setId = setId,
        setIndex = pvpEnabled and (setData.required + 1) or nil,
        cargoName = cargoItem.GetName and cargoItem:GetName() or "cargo",
        groupName = groupName,
        playerName = playerName,
        unitName = unitName,
        _unitObj = pvpEnabled and carrierUnit or nil,
        _unitDim = nil,
        warnedPickup = false,
        wasAirborne = false,
        landed = false,
        detached = false,
        attached = false,
      }
      setData.required = setData.required + 1
      setData.crates[#setData.crates + 1] = cargoId
    end
  end

  if setData.required > 0 then
    c130AutoBuildSets[setId] = setData
  end
end


if GlobalSettings.pvpEnabled == true then
  -- Same-type CTLD SAM builds need 8 NM separation; singleton cargo templates only.
  local pvpProtectedSamCargoNames = {
    ["Pantsir S1"] = true,
    ["Tor M2"] = true,
    ["SA-8"] = true,
  }
  Foothold_ctld._pvpProtectedBuilds = {}

  function Foothold_ctld:CanBuildCrates(Group, Unit, crates, number, Engineering, MultiDrop)
    local choices = {}
    local unitCoord, unitType, isC130, isHook
    local blockedName, notifySet
    local baseDist = self.CrateDistance or 35
    for index, cargo in pairs(crates) do
      local name = cargo:GetName()
      if pvpProtectedSamCargoNames[name] then
        local entry = Foothold_ctld.C130AutoBuildCrates[cargo]
        if entry and entry.cargo == cargo then
          entry.pvpBuildBlocked = true
          if not notifySet then notifySet = Foothold_ctld.C130AutoBuildSets[entry.setId] end
        end
        local eligible = (cargo:WasDropped() or not self.movecratesbeforebuild)
          and not cargo:IsRepair() and not cargo:IsStatic()
        if eligible then
          if not unitCoord then
            unitCoord = Unit:GetCoord()
            unitType = Unit:GetTypeName()
            isC130 = self:IsC130J(Unit)
            isHook = unitType and string.find(unitType, "CH.47") ~= nil
          end
          local coord = cargo:GetPositionable():GetCoord()
          local distance = coord:Get2DDistance(unitCoord)
          eligible = not ((not cargo:WasDropped(true) and distance > baseDist)
            or (isC130 and distance < 15) or (isHook and distance < 5)
            or ((unitType == "Mi-8MTV2" or unitType == "Mi-8MT") and distance < 8))
          if eligible and choices[name] == nil then
            local blocked = false
            local templates = cargo:GetTemplates()
            local template = type(templates) == "table" and templates[1] or templates
            for _, group in pairs(self.DroppedTroops) do
              local groupName = group:GetName()
              if string.find(groupName, template, 1, true) == 1
                and group:IsAlive() and group:GetCoalition() == self.coalition then
                local generic = self:GetGenericCargoObjectFromGroupName(groupName)
                if generic and generic:GetName() == name then
                  local currentCoord = group:GetCoord()
                  if currentCoord and currentCoord:Get2DDistance(coord) <= 8 * 1852 then
                    blocked = true
                    break
                  end
                end
              end
            end
            if not blocked then
              for _, pending in pairs(self._pvpProtectedBuilds) do
                if pending.name == name then
                  local dx, dy = coord.x - pending.coord.x, coord.z - pending.coord.y
                  if dx * dx + dy * dy <= (8 * 1852) ^ 2 then blocked = true; break end
                end
              end
            end
            if blocked then
              choices[name] = false
            else
              choices[name] = { remaining = cargo:GetCratesNeeded() }
            end
          end
        end
        local choice = choices[name]
        if not eligible then
          crates[index] = nil
        elseif choice == false or choice.remaining <= 0 then
          crates[index] = nil
          if not blockedName then blockedName = name end
        else
          choice.remaining = choice.remaining - 1
        end
      end
    end
    if blockedName then
      local recipient = Group
      if string.find(Group:GetName(), "^CTLD_C130_HELPER_") then
        recipient = notifySet and c130AutoBuildNotifyGroup(notifySet) or nil
      end
      if recipient then messageCtldToGroup(recipient, "CTLD_SAM_BUILD_SPACING", 12, blockedName) end
    end
    return true
  end

  function Foothold_ctld:_CleanUpCrates(Crates, Build, Number, TraceCtx)
    local protected = pvpProtectedSamCargoNames[Build.Name]
      and Build.Type ~= CTLD_CARGO.Enum.REPAIR
    if not protected then return CTLD._CleanUpCrates(self, Crates, Build, Number, TraceCtx) end
    local template = Build.Template
    if type(template) == "table" then template = template[1] end
    Build.Template = { template }
    self._pvpProtectedBuilds[Build.Template] = { name = Build.Name, coord = Build.Coord }
    local result = CTLD._CleanUpCrates(self, Crates, Build, Number, TraceCtx)
    for _, cargo in pairs(Crates) do
      if cargo:GetName() == Build.Name then
        local entry = Foothold_ctld.C130AutoBuildCrates[cargo]
        if entry and entry.cargo == cargo then entry.pvpBuildBlocked = cargo.Positionable ~= nil end
      end
    end
    return result
  end

  function Foothold_ctld:_BuildObjectFromCrates(Group, Unit, Build, Repair, RepairLocation, MultiDrop)
    local pending = self._pvpProtectedBuilds[Build.Template]
    if bc._persistenceResetPending then
      if pending then self._pvpProtectedBuilds[Build.Template] = nil end
      return self
    end
    if pending then Build.Coord = pending.coord end
    local result = CTLD._BuildObjectFromCrates(self, Group, Unit, Build, Repair, RepairLocation, MultiDrop)
    if pending then self._pvpProtectedBuilds[Build.Template] = nil end
    return result
  end
  Foothold_ctld._registerC130AutoBuildSet = registerC130AutoBuildSet
  Foothold_ctld.C130AutoBuildCrates = c130AutoBuildCrates
  Foothold_ctld.C130AutoBuildSets = c130AutoBuildSets
else
  function Foothold_ctld:CanBuildCrates(Group, Unit, crates, number, Engineering, MultiDrop)
    if Engineering or number < 3 then return true end

    -- MOOSE uses the first eligible crate of each recipe for a single build.
    local farps, unitCoord, minDist, blockedZone
    for _, cargo in pairs(crates) do
      local name = cargo:GetName()
      if name == "FARP" or name == "FARP Huey" or name == "FARP with ZELL" then
        if not unitCoord then
          unitCoord = Unit:GetCoord()
          local unitType = Unit:GetTypeName()
          minDist = self:IsC130J(Unit) and 15 or self:IsHook(Unit) and 5
            or (unitType == "Mi-8MTV2" or unitType == "Mi-8MT") and 8 or 0
          farps = {}
        end
        local coord = cargo:GetPositionable():GetCoord()
        local dist = coord:Get2DDistance(unitCoord)
        if dist >= minDist and (dist <= self.CrateDistance or cargo:WasDropped(true))
          and (not self.movecratesbeforebuild or cargo:WasDropped()) then
          local build = farps[name]
          if not build then
            build = { coord = coord, count = 0 }
            farps[name] = build
          end
          build.count = build.count + 1
          if build.count == cargo:GetCratesNeeded() then
            local zone = bc:getZoneOfPoint(build.coord)
            if zone and zone.active then
              build.zone = zone
              blockedZone = blockedZone or zone
            end
          end
        end
      end
    end
    if not blockedZone then return true end

    -- Filter only this request. Leave the actual crates available for pickup.
    for index, cargo in pairs(crates) do
      local build = farps[cargo:GetName()]
      if build and build.zone then crates[index] = nil end
    end
    self:_SendMessage("Cannot build a FARP inside " .. blockedZone.zone .. ". Move the crates outside the zone.", 12, false, Group, true)
    return next(crates) ~= nil
  end
end
local function destroyC130AutoBuildCrate(entry, key, setId)
  if not entry then return false end
  local primary = (entry.cargo and entry.cargo.GetPositionable and entry.cargo:GetPositionable()) or entry.static
  local secondary = entry.static
  local destroyCallIssued = false
  local staticName = nil
  local function nameOf(obj)
    if not obj then return nil end
    if obj.GetName then return obj:GetName() end
    if obj.getName then return obj:getName() end
    return nil
  end
  local function tryDestroy(obj)
    if not obj then return false end
    if not staticName then staticName = nameOf(obj) end
    if obj.IsAlive and obj:IsAlive() then
      obj:Destroy(false)
      return true
    end
    return false
  end

  if tryDestroy(primary) then
    destroyCallIssued = true
  elseif tryDestroy(secondary) then
    destroyCallIssued = true
  else
    if not staticName then staticName = nameOf(primary) or nameOf(secondary) end
    if staticName and StaticObject and StaticObject.getByName then
      local dcsStatic = StaticObject.getByName(staticName)
      if dcsStatic and dcsStatic.destroy then
        dcsStatic:destroy()
        destroyCallIssued = true
      end
    end
  end

  local liveObj = (entry.cargo and entry.cargo.GetPositionable and entry.cargo:GetPositionable()) or entry.static
  local cargoIsAlive = liveObj and liveObj.IsAlive and liveObj:IsAlive() or false
  if (not cargoIsAlive) and staticName and StaticObject and StaticObject.getByName then
    local dcsStatic = StaticObject.getByName(staticName)
    if dcsStatic and dcsStatic.isExist and dcsStatic:isExist() then
      cargoIsAlive = true
    end
  end

  local outcome = "destroyed-now"
  if destroyCallIssued and cargoIsAlive then
    outcome = "destroy-requested-still-alive"
  elseif (not destroyCallIssued) and (not cargoIsAlive) then
    outcome = "already-removed"
  elseif (not destroyCallIssued) and cargoIsAlive then
    outcome = "still-alive"
  end

  env.info(string.format(
    "[FH-AUTOBUILD] cleanup set=%s key=%s outcome=%s destroyCallIssued=%s finalCargoAlive=%s name=%s",
    tostring(setId),
    tostring(key),
    tostring(outcome),
    tostring(destroyCallIssued),
    tostring(cargoIsAlive),
    tostring(staticName)
  ))
  return outcome
end

local function UpdateTrackedEntryMovement(Entry, CoordinatesVec3)
  local Moved = false
  if Entry._lastVec3 then
    local DeltaX = CoordinatesVec3.x - Entry._lastVec3.x
    local DeltaY = CoordinatesVec3.y - Entry._lastVec3.y
    local DeltaZ = CoordinatesVec3.z - Entry._lastVec3.z
    Moved = (DeltaX * DeltaX + DeltaY * DeltaY + DeltaZ * DeltaZ) > 0.25
    Entry._lastVec3.x = CoordinatesVec3.x
    Entry._lastVec3.y = CoordinatesVec3.y
    Entry._lastVec3.z = CoordinatesVec3.z
  else
    Entry._lastVec3 = { x = CoordinatesVec3.x, y = CoordinatesVec3.y, z = CoordinatesVec3.z }
  end
  return Moved
end

local function ResolveTrackedCarrierUnit(Entry, UseGroupFallback)
  local UnitObject = Entry._unitObj
  if (not UnitObject) and Entry.unitName then
    UnitObject = Unit.getByName(Entry.unitName)
    Entry._unitObj = UnitObject
    Entry._unitDim = nil
  elseif UnitObject and Entry.unitName and (UnitObject.isExist and not UnitObject:isExist()) then
    UnitObject = Unit.getByName(Entry.unitName)
    Entry._unitObj = UnitObject
    Entry._unitDim = nil
  end

  if UseGroupFallback and (not UnitObject) and Entry.groupName then
    local DcsGroup = Group.getByName(Entry.groupName)
    UnitObject = DcsGroup and DcsGroup:getUnit(1) or nil
    Entry._unitObj = UnitObject
    Entry._unitDim = nil
  end

  return UnitObject
end

local function ResolveTrackedCarrierDimensions(Entry, UnitObject)
  local UnitDimensions = Entry._unitDim
  if not UnitDimensions and UnitObject and UnitObject.isExist and UnitObject:isExist() then
    UnitDimensions = ZONE_SUPPLY_AIRCRAFT_DIMENSIONS[UnitObject:getTypeName()]
    Entry._unitDim = UnitDimensions
  end
  return UnitDimensions
end

local function UpdateC130AttachDetachState(Entry, Key, CoordinatesVec3, UnitObject, UnitDimensions, CarrierSample)
  if not CarrierSample and not (UnitObject and UnitObject.isExist and UnitObject:isExist()) then return end
  if not UnitDimensions then return end

  local UnitPoint
  if CarrierSample then UnitPoint = CarrierSample.point else UnitPoint = UnitObject:getPoint() end
  if not (UnitPoint and UnitPoint.x and UnitPoint.y and UnitPoint.z) then return end

  local DeltaX = UnitPoint.x - CoordinatesVec3.x
  local DeltaY = UnitPoint.y - CoordinatesVec3.y
  local DeltaZ = UnitPoint.z - CoordinatesVec3.z
  local Delta2D = DeltaX * DeltaX + DeltaZ * DeltaZ
  local Delta3D = math.sqrt(Delta2D + DeltaY * DeltaY)
  local InAir
  if CarrierSample then InAir = CarrierSample.inAir else InAir = UnitObject:inAir() end
  local AttachDistance = UnitDimensions.attach or 8

  if Entry.detached and (not InAir) and Delta3D <= AttachDistance then
    Entry.detached = false
    Entry._careerAirdropped = nil
    Entry._loggedC130Detached = false
    Entry._loggedC130Unloaded = false
    Entry._c130Stable = 0
    Entry._c130OneShotScheduled = false
  elseif (not Entry.detached) and Delta3D > (UnitDimensions.detach or UnitDimensions.width) then
    Entry.detached = true
  end

  if Entry.detached and (InAir or CTLD_Logging) then
    c130SupplyLogOnce(Entry, Key, "_fhLogDetach", "DETACHED")
  end
  return InAir
end

local function ClearZoneSupplyLandingState(Entry, StaticObject)
  local RemovalKey = Entry._noZoneRemovalScheduled or getZoneSupplyStaticKey(StaticObject)
  if RemovalKey then
    local removal = zoneSupplyPendingRemoval[RemovalKey]
    if removal and (not removal.entry or removal.entry == Entry) then
      zoneSupplyPendingRemoval[RemovalKey] = nil
    end
  end
  Entry.landedAt = nil
  Entry._noZoneRemovalScheduled = nil
  Entry._inactiveRemovalScheduled = nil
  Entry._noZoneNextCheckAt = nil
  Entry._lastNoZoneLog = nil
  Entry._lastInactiveLog = nil
end

function Foothold_ctld:ClearNoZoneSupplyThrottle()
  for _, Entry in pairs(zoneSupplyCrates) do
    if Entry then
      Entry._noZoneNextCheckAt = nil
    end
  end
end

local function resolveTrackedZoneSupplyGroupId(Entry)
  if not Entry then return nil end
  if Entry.groupId then return Entry.groupId end

  local GroupName = nil
  local CargoItem = Entry.cargo
  if CargoItem and CargoItem.GetCarrierGroupName then
    GroupName = CargoItem:GetCarrierGroupName()
  end
  if not (GroupName and GroupName ~= "" and GroupName ~= "None") then
    GroupName = Entry.groupName
  end
  if not (GroupName and GroupName ~= "" and GroupName ~= "nil") then return nil end

  local DcsGroup = Group.getByName(GroupName)
  if not DcsGroup then return nil end

  Entry.groupName = GroupName
  Entry.groupId = DcsGroup:getID()
  return Entry.groupId
end

local function isTrackedZoneSupplyOnboard(Entry)
  if not Entry or (Entry.deliveryType ~= "zone" and Entry.deliveryType ~= "warehouse") then return false end
  if Entry._wasUnloaded or Entry.detached then return false end
  if Entry._zoneSupplyCarrierWatch and Entry._zoneSupplyCarrierWatch.missingAt then return false end

  local CargoItem = Entry.cargo
  if CargoItem then
    if CargoItem.IsLoaded and CargoItem:IsLoaded() then return true end
    if CargoItem.IsAttached and CargoItem:IsAttached() then return true end
    if CargoItem.HasMoved and CargoItem:HasMoved()
      and CargoItem.WasDropped and not CargoItem:WasDropped()
    then
      return true
    end
  end

  return Entry.attached == true or Entry.wasAirborne == true
end

function Foothold_ctld:RefreshZoneSupplyOnboardForGroup(groupId)
  if not groupId then return false end
  self.ZoneSupplyOnboardByGroup = self.ZoneSupplyOnboardByGroup or {}

  local HasOnboard = false
  for _, Entry in pairs(zoneSupplyCrates) do
    if resolveTrackedZoneSupplyGroupId(Entry) == groupId and isTrackedZoneSupplyOnboard(Entry) then
      HasOnboard = true
      break
    end
  end

  if HasOnboard then
    self.ZoneSupplyOnboardByGroup[groupId] = true
  else
    self.ZoneSupplyOnboardByGroup[groupId] = nil
  end

  return HasOnboard
end

local function rebuildZoneSupplyOnboardCache()
  local OnboardByGroup = {}
  for _, Entry in pairs(zoneSupplyCrates) do
    local GroupId = resolveTrackedZoneSupplyGroupId(Entry)
    if GroupId and isTrackedZoneSupplyOnboard(Entry) then
      OnboardByGroup[GroupId] = true
    end
  end
  Foothold_ctld.ZoneSupplyOnboardByGroup = OnboardByGroup
end

function Foothold_ctld:ClearZoneSupplyOnboardForGroup(groupId)
  self.ZoneSupplyOnboardByGroup = self.ZoneSupplyOnboardByGroup or {}
  if groupId then
    self.ZoneSupplyOnboardByGroup[groupId] = nil
  end
end

local function refreshZoneSupplyOnboardForEntry(Entry)
  local GroupId = resolveTrackedZoneSupplyGroupId(Entry)
  if GroupId then
    Foothold_ctld:RefreshZoneSupplyOnboardForGroup(GroupId)
  end
end

local function removeTrackedZoneSupply(Key, ConsumeKit, lostCarrierId)
  local Entry = zoneSupplyCrates[Key]
  if Entry and Entry.specialDeliveryRun then
    zoneSupplyCrates[Key] = nil
    Foothold_ctld.specialDelivery.recover(Entry)
    return
  end
  if Entry and Entry.transferRun then
    local run, i = Entry.transferRun, Entry.transferIndex
    if lostCarrierId and run.order.pieces[i].aboard then
      local losses = run.lostWithCarrier or {}
      run.lostWithCarrier = losses
      losses[i] = lostCarrierId
      local allLost = true
      for index = 1, #run.order.pieces do
        if losses[index] ~= lostCarrierId then allLost = false; break end
      end
      if allLost then run.order.returnToOrigin = true end
    end
    zoneSupplyCrates[Key]=nil
    Foothold_ctld.upgradeTransfers.recover(run,i)
    return
  end
  if Entry and Entry.airbaseKit then
    local kit = Entry.airbaseKit
    kit.invalid = true
    if kit.cancelCapture then kit.cancelCapture() end
    for _, crate in ipairs(kit.crates) do
      zoneSupplyCrates[crate.cargo] = nil
      crate.cargo._airbaseCaptureEntry = nil
      if ConsumeKit then crate.static:Destroy(false) end
    end
    return
  end
  local GroupId = resolveTrackedZoneSupplyGroupId(Entry)
  zoneSupplyCrates[Key] = nil
  if Entry and Entry.cargo and Entry.cargo._warehouseManaged then
    Foothold_ctld:_forgetManagedWarehouseCargo(Entry.cargo)
  end
  if GroupId then
    Foothold_ctld:RefreshZoneSupplyOnboardForGroup(GroupId)
  end
end

Foothold_ctld.ZoneSupplyPickupDebits = Foothold_ctld.ZoneSupplyPickupDebits or {}

local function zoneSupplyPickupDebitKey(Group, Unit)
  if Unit and Unit.GetName then return Unit:GetName() end
  if Group and Group.GetName then return Group:GetName() end
  return nil
end

local function queueZoneSupplyPickupDebit(Group, Unit, cargoName, sourceZoneName, quantity, expeditedQuantity, kind, sourceSide, items, knownRequest, sourceNativeId)
  local key = zoneSupplyPickupDebitKey(Group, Unit)
  if not key then return end
  local queue = Foothold_ctld.ZoneSupplyPickupDebits[key]
  if not queue then
    queue = {}
    Foothold_ctld.ZoneSupplyPickupDebits[key] = queue
  end
  local debit = knownRequest or {
    cargoName = cargoName,
    sourceZone = sourceZoneName,
    remaining = quantity,
    expeditedRemaining = math.max(0, math.min(quantity, expeditedQuantity or 0)),
  }
  if kind == "warehouse" then
    debit.cargoName = cargoName
    debit.sourceZone = sourceZoneName
    debit.remaining = quantity
    debit.kind = kind
    debit.sourceSide = sourceSide
    debit.items = items
    debit.sourceNativeId = sourceNativeId
    debit._warehousePickupKey = key
  end
  if GlobalSettings.pvpEnabled == true then
    debit._pickupUnit, debit._pickupRecord, debit._pickupNative = nil, nil, nil
    debit._pickupZone, debit._pickupRequestNumber = nil, nil
    if kind == "farp" then
      debit.kind, debit.sourceSide, debit.sourceNativeId = kind, sourceSide, sourceNativeId
    end
  end
  queue[#queue + 1] = debit
end

local function claimZoneSupplyPickupDebit(unitName, groupName, cargoName, knownRequest)
  local key = unitName or groupName
  local queue = key and Foothold_ctld.ZoneSupplyPickupDebits[key] or nil
  if not queue then return nil end

  for index, debit in ipairs(queue) do
    if debit.cargoName == cargoName and (debit.remaining or 0) > 0 and (knownRequest == nil or debit == knownRequest) then
      local expeditedRemaining, expedited
      if debit.kind ~= "warehouse" then
        expeditedRemaining = math.max(0, debit.expeditedRemaining or 0)
        local ordinaryRemaining = math.max(0, debit.remaining - expeditedRemaining)
        expedited = ordinaryRemaining < 1 and expeditedRemaining > 0
      end
      debit.remaining = debit.remaining - 1
      if expedited then debit.expeditedRemaining = expeditedRemaining - 1 end
      local sourceZone = debit.sourceZone
      if debit.remaining <= 0 then table.remove(queue, index) end
      if #queue == 0 then Foothold_ctld.ZoneSupplyPickupDebits[key] = nil end
      if debit.kind == "warehouse" then return sourceZone, debit end
      if GlobalSettings.pvpEnabled == true then return sourceZone, expedited, debit end
      return sourceZone, expedited
    end
  end
  return nil
end

local function refundPlayerZoneSupplyStock(EntryOrCargo)
  if not EntryOrCargo or EntryOrCargo._zoneSupplySourceConsumed ~= true then return false end
  local sourceZoneName = EntryOrCargo._zoneSupplySourceZone
  local sourceFarp
  if GlobalSettings.pvpEnabled == true then
    sourceFarp = getBuiltFarpSupplyRecord(sourceZoneName, coalition.side.BLUE)
    if sourceFarp then
      if EntryOrCargo._zoneSupplySourceSide ~= sourceFarp.side
        or EntryOrCargo._zoneSupplySourceNativeId ~= sourceFarp.nativeId then return false end
    elseif EntryOrCargo._zoneSupplySourceNativeId ~= nil
      or Foothold_ctld.GetFarpCargoRecord(sourceZoneName) then return false end
  else
    sourceFarp = getBuiltFarpSupplyRecord(sourceZoneName)
  end
  if sourceFarp then
    addBuiltFarpSupplyStock(sourceFarp, 1)
  else
    local sourceZone = sourceZoneName and bc:getZoneByName(sourceZoneName) or nil
    if not sourceZone or not sourceZone.active or sourceZone.side ~= coalition.side.BLUE
      or sourceZone._regularSupplyStockSide ~= coalition.side.BLUE
    then
      return false
    end

    if not sourceZone:_restorePlayerRegularSupplyStock(
      1, coalition.side.BLUE, timer.getAbsTime(), EntryOrCargo._zoneSupplySourceExpedited == true and 1 or 0)
    then
      return false
    end
  end
  EntryOrCargo._zoneSupplySourceConsumed = false
  EntryOrCargo._zoneSupplySourceRefunded = true
  if EntryOrCargo.cargo then
    EntryOrCargo.cargo._zoneSupplySourceConsumed = false
    EntryOrCargo.cargo._zoneSupplySourceRefunded = true
  end
  for _, trackedEntry in pairs(zoneSupplyCrates) do
    if trackedEntry == EntryOrCargo or trackedEntry.cargo == EntryOrCargo then
      trackedEntry._zoneSupplySourceConsumed = false
      trackedEntry._zoneSupplySourceRefunded = true
    end
  end
  return true
end

local function BuildTrackedZoneSupplyEntry(CargoItem, StaticObject, PickupZoneName, GroupName, GroupId, PlayerName, UnitName, CargoName, DeliveryType, WarehouseMeta, CarrierUnitObject)
  local InitialVec3 = nil
  if StaticObject then
    local InitialCoordinate = StaticObject:GetCoordinate()
    InitialVec3 = InitialCoordinate and InitialCoordinate:GetVec3() or nil
  end

  local CarrierExists = CarrierUnitObject and CarrierUnitObject.isExist and CarrierUnitObject:isExist()
  local CarrierType = CarrierExists and CarrierUnitObject:getTypeName()
  local UnitDimensions = CarrierType and ZONE_SUPPLY_AIRCRAFT_DIMENSIONS[CarrierType] or nil
  local IsC130 = CarrierExists and Foothold_ctld.C130JTypes[CarrierType] == true

  local EntryData = {
    cargo = CargoItem,
    static = StaticObject,
    pickupZone = PickupZoneName,
    groupName = GroupName,
    groupId = GroupId,
    playerName = PlayerName,
    unitName = UnitName,
    aircraftId = CarrierType and bc:getCareerAircraftId(CarrierType) or nil,
    _unitObj = CarrierUnitObject,
    _unitDim = UnitDimensions,
    _isC130 = IsC130,
    attached = false,
    detached = false,
    _c130Stable = 0,
    _loggedC130Attached = false,
    _loggedC130Detached = false,
    _loggedC130Unloaded = false,
    warnedSameZone = false,
    warnedNoNeed = false,
    deliveryType = DeliveryType,
    warehouseMeta = WarehouseMeta,
    cargoName = CargoName,
    _zoneSupplySourceConsumed = CargoItem._zoneSupplySourceConsumed == true,
    _zoneSupplySourceZone = CargoItem._zoneSupplySourceZone,
    _zoneSupplySourceExpedited = CargoItem._zoneSupplySourceExpedited == true,
    _initialCrateLife = StaticObject and StaticObject.Life0,
    createdAt = timer.getTime(),
    wasAirborne = false,
    _wasUnloaded = false,
    _lastVec3 = InitialVec3 and { x = InitialVec3.x, y = InitialVec3.y, z = InitialVec3.z } or nil,
  }

  if GlobalSettings.pvpEnabled == true then
    EntryData._zoneSupplySourceSide, EntryData._zoneSupplySourceNativeId = CargoItem._zoneSupplySourceSide, CargoItem._zoneSupplySourceNativeId
  end

  if DeliveryType == "warehouse" then
    EntryData.warnedWarehouseSide = false
  end

  return EntryData
end

-- A false argument means the caller already checked that field.
local function getZoneSupplyCargoTrackingKey(CargoItem, CargoIdentifier, StaticObject)
  if CargoItem._paidTransferPiece or CargoItem._specialDeliveryPiece then return CargoItem end
  if CargoIdentifier == nil then
    CargoIdentifier = (CargoItem.GetID and CargoItem:GetID()) or CargoItem.ID
  end
  if CargoIdentifier then return CargoIdentifier end
  if StaticObject == nil then
    StaticObject = (CargoItem.GetPositionable and CargoItem:GetPositionable()) or nil
  end
  return StaticObject and getZoneSupplyStaticKey(StaticObject) or nil
end

local function RegisterTrackedSupplyCargo(CargoItem, PickupZoneName, GroupName, GroupId, PlayerName, UnitName, CargoName, DeliveryType, WarehouseMeta, CarrierUnitObject)
  if DeliveryType == "warehouse" then
    if not CargoItem._warehouseDebitItems or CargoItem._warehouseSettlementStatus
      or CargoItem._warehouseSourceSide ~= Foothold_ctld.coalition then return end
    PickupZoneName = CargoItem._warehouseSourceZone
  end
  CargoItem._zoneSupplyPickupZone = PickupZoneName
  CargoItem._zoneSupplyGroupName = GroupName
  CargoItem._zoneSupplyPlayer = PlayerName

  if DeliveryType == "zone" and CargoItem._zoneSupplySourceConsumed ~= true then
    local sourceZoneName, sourceExpedited, debit
    if GlobalSettings.pvpEnabled == true then
      sourceZoneName, sourceExpedited, debit = claimZoneSupplyPickupDebit(UnitName, GroupName, CargoName)
    else
    sourceZoneName, sourceExpedited = claimZoneSupplyPickupDebit(UnitName, GroupName, CargoName)
    end
    if sourceZoneName then
      CargoItem._zoneSupplySourceConsumed = true
      CargoItem._zoneSupplySourceZone = sourceZoneName
      CargoItem._zoneSupplySourceExpedited = sourceExpedited == true
      if GlobalSettings.pvpEnabled == true and debit and debit.kind == "farp" then
        CargoItem._zoneSupplySourceSide, CargoItem._zoneSupplySourceNativeId = debit.sourceSide, debit.sourceNativeId
        PickupZoneName, CargoItem._zoneSupplyPickupZone = sourceZoneName, sourceZoneName
      end
    end
  end

  local CargoIdentifier = (CargoItem.GetID and CargoItem:GetID()) or CargoItem.ID
  local StaticObject = (CargoItem.GetPositionable and CargoItem:GetPositionable()) or nil
  local TrackingKey = getZoneSupplyCargoTrackingKey(CargoItem, CargoIdentifier or false, StaticObject or false)

  if TrackingKey then
    if not zoneSupplyCrates[TrackingKey] then
      zoneSupplyCrates[TrackingKey] = BuildTrackedZoneSupplyEntry(
        CargoItem,
        StaticObject,
        PickupZoneName,
        GroupName,
        GroupId,
        PlayerName,
        UnitName,
        CargoName,
        DeliveryType,
        WarehouseMeta,
        CarrierUnitObject
      )

      if CTLD_Logging_DEEP then
        local StaticName = StaticObject and StaticObject.GetName and StaticObject:GetName() or "nil"
        if DeliveryType == "warehouse" then
          zoneSupplyDebug(string.format(
            "Tracking warehouse cargo key=%s cargoId=%s static=%s pickup=%s group=%s player=%s type=%s",
            tostring(TrackingKey), tostring(CargoIdentifier), tostring(StaticName), tostring(PickupZoneName), tostring(GroupName), tostring(PlayerName), tostring(CargoName)))
        else
          zoneSupplyDebug(string.format(
            "Tracking zone-supply key=%s cargoId=%s static=%s pickup=%s group=%s player=%s",
            tostring(TrackingKey), tostring(CargoIdentifier), tostring(StaticName), tostring(PickupZoneName), tostring(GroupName), tostring(PlayerName)))
        end
      end
    elseif GroupId and not zoneSupplyCrates[TrackingKey].groupId then
      zoneSupplyCrates[TrackingKey].groupId = GroupId
    end
    refreshZoneSupplyOnboardForEntry(zoneSupplyCrates[TrackingKey])
    if DeliveryType == "warehouse" then return zoneSupplyCrates[TrackingKey] end
  else
    if DeliveryType == "warehouse" then
      zoneSupplyDebug("OnAfterGetCrates: warehouse cargo without cargoId/static key")
    else
      zoneSupplyDebug("OnAfterGetCrates: zone supply without cargoId/static key")
    end
  end
end

local function EnforceMaxAtSpawnForTrackedUnits(TrackedUnits, MaxAtSpawnMap, RestockCallback, knownOwnerSide)
  local UnitsByName = {}
  for _, TrackedEntry in ipairs(TrackedUnits) do
    if knownOwnerSide == nil or (TrackedEntry.ownerSide or 2) == knownOwnerSide then
    local CargoName = TrackedEntry.CargoName
    if CargoName == "FARP with ZELL" then
      CargoName = "FARP"
    end
    UnitsByName[CargoName] = UnitsByName[CargoName] or {}
    table.insert(UnitsByName[CargoName], TrackedEntry)
    end
  end

  for NormalizedName, GroupedEntries in pairs(UnitsByName) do
    table.sort(GroupedEntries, function(EntryA, EntryB) return EntryA.Timestamp > EntryB.Timestamp end)
    local MaxAllowed = MaxAtSpawnMap[NormalizedName] or MAX_AT_SPAWN[NormalizedName] or 0
    local TotalEntries = #GroupedEntries
    for ListIndex = TotalEntries, MaxAllowed + 1, -1 do
      local OldEntry = GroupedEntries[ListIndex]
      local ExistingGroup = GROUP:FindByName(OldEntry.groupName)
      if ExistingGroup and ExistingGroup:IsAlive() then ExistingGroup:Destroy() end
      RestockCallback(OldEntry.CargoName)
      for TrackedIndex, TrackedData in ipairs(TrackedUnits) do
        if TrackedData.groupName == OldEntry.groupName then
          table.remove(TrackedUnits, TrackedIndex)
          break
        end
      end
    end
  end
end

local function confirmC130CargoOnGround(entry, agl, maxAgl)
  if not (agl and agl <= (maxAgl or ZONE_SUPPLY_AGL_THRESHOLD)) then
    entry._landAglConfirm = nil
    return false
  end
  if entry._landAglConfirm and math.abs(agl - entry._landAglConfirm) <= 0.05 then
    entry._landAglConfirm = nil
    return true
  end
  entry._landAglConfirm = agl
  return false
end

local function processC130AutoBuild()
  if not next(c130AutoBuildSets) then return end

for key, entry in pairs(c130AutoBuildCrates) do
  local set = c130AutoBuildSets[entry.setId]
  local onboard = false
  if GlobalSettings.pvpEnabled == true and entry.onboard then
    local carrierUnit = ResolveTrackedCarrierUnit(entry, true)
    if set and set.ctld.Loaded_Cargo[entry.unitName] == entry.onboard
      and carrierUnit and carrierUnit:isExist() and carrierUnit:getCoalition() == set.ctld.coalition then
      onboard = true
      entry._missingCount = nil
      if carrierUnit:inAir() then entry.wasAirborne = true end
    end
  end
  if not onboard then
    -- A pickup may keep the ground static wrapper after its DCS object is gone.
    local staticObj = (entry.cargo and entry.cargo.GetPositionable and entry.cargo:GetPositionable()) or entry.static
    if staticObj then
      entry.static = staticObj
      entry._missingCount = 0
    end
    if not staticObj or not staticObj:IsAlive() then
      entry._missingCount = (entry._missingCount or 0) + 1
      if entry._missingCount >= 2 then
        c130AutoBuildCrates[key] = nil
        if set and not set.completed and not set.handoffStarted then
          set.failed = true
        end
      end
    else
      local vec3 = staticObj:GetVec3()
      if vec3 then
        if set and not set.ownerResolved then
          if not entry.spawnVec3 then
            entry.spawnVec3 = vec3
          else
            local dx = vec3.x - entry.spawnVec3.x
            local dz = vec3.z - entry.spawnVec3.z
            if (dx * dx + dz * dz) >= (C130_OWNER_RESOLVE_MOVE2D * C130_OWNER_RESOLVE_MOVE2D) then
              set.ownerResolved = true
              resolveC130AutoBuildOwner(entry.setId, vec3)
            end
          end
        end
        local moved = UpdateTrackedEntryMovement(entry, vec3)
        local agl = vec3.y - land.getHeight({ x = vec3.x, y = vec3.z })

        if (entry.unitName or entry.groupName) and (not entry.detached or not entry.attached) then
          local unitObj = ResolveTrackedCarrierUnit(entry, true)
          local dim = ResolveTrackedCarrierDimensions(entry, unitObj)
          if unitObj and unitObj.isExist and unitObj:isExist() then
            local up = unitObj:getPoint()
            if dim and up and up.x and up.y and up.z then
              local dx = up.x - vec3.x
              local dy = up.y - vec3.y
              local dz = up.z - vec3.z
              local d2 = dx * dx + dz * dz
              local delta3D = math.sqrt(d2 + dy * dy)

              if not entry.attached and not unitObj:inAir() then
                local attach = dim.attach or 8
                if delta3D <= attach then
                  entry.attached = true
                  if CTLD_Logging then
                    trigger.action.outText(string.format("[C130AutoBuild] Attached crate %s d3=%.2f attach=%.2f unit=%s", tostring(key), delta3D, attach, tostring(entry.unitName or entry.groupName)), 30)
                    env.info(string.format("[C130AutoBuild] Attached crate %s d3=%.2f attach=%.2f unit=%s", tostring(key), delta3D, attach, tostring(entry.unitName or entry.groupName)))
                  end
                end
              end

              if entry.attached and not entry.detached and unitObj:inAir() and (entry.wasAirborne or agl >= C130_AUTO_AIRBORNE_AGL) then
                local detach = dim.detach or 14
                if delta3D > detach then
                  entry.detached = true
                  if CTLD_Logging then
                    trigger.action.outText(string.format("[C130AutoBuild] Detached crate %s d3=%.2f detach=%.2f unit=%s", tostring(key), delta3D, detach, tostring(entry.unitName or entry.groupName)), 30)
                    env.info(string.format("[C130AutoBuild] Detached crate %s d3=%.2f detach=%.2f unit=%s", tostring(key), delta3D, detach, tostring(entry.unitName or entry.groupName)))
                  end
                end
              end
            end
          end
        end

        if entry.attached and agl >= C130_AUTO_AIRBORNE_AGL then
          entry.wasAirborne = true
        end
        if entry.attached and entry.wasAirborne and not moved then
          if confirmC130CargoOnGround(entry, agl) then
            local zoneContainer = bc and bc:getZoneOfPoint(vec3) or nil
            local zoneName = zoneContainer and zoneContainer.zone or nil
            if entry.pickupZone and zoneName == entry.pickupZone then
              if not entry.warnedPickup and entry.playerName then
                entry.warnedPickup = true
                if set then
                  notifyC130Auto(set, "CTLD_MOVE_CARGO_BEFORE_HERCULES_AUTOBUILD", entry.cargoName or "cargo", entry.pickupZone)
                elseif GlobalSettings.pvpEnabled ~= true then
                  MESSAGE:New(L10N:Format("CTLD_MOVE_CARGO_BEFORE_HERCULES_AUTOBUILD", entry.cargoName or "cargo", entry.pickupZone), 10):ToBlue()
                end
              end
            else
              entry.landed = true
              entry.vec3 = vec3
            end
          end
        else
          entry._landAglConfirm = nil
        end
      end
    end
  end

  end

  for setId, set in pairs(c130AutoBuildSets) do
  if set.failed then
    if set.handoffStarted then
      env.info(string.format("[FH-AUTOBUILD] set retired after handoff set=%s required=%s", tostring(setId), tostring(set.required)))
    else
      if not set.failedNotified then
        set.failedNotified = true
        notifyC130Auto(set, "CTLD_AUTO_BUILD_FAILED_DESTROYED")
      end
      env.info(string.format("[FH-AUTOBUILD] set failed set=%s required=%s", tostring(setId), tostring(set.required)))
    end
    for _, key in ipairs(set.crates) do
      c130AutoBuildCrates[key] = nil
    end
    c130AutoBuildSets[setId] = nil
    elseif not set.completed and (GlobalSettings.pvpEnabled ~= true or not bc._persistenceResetPending) then
      local landedCount, sumX, sumZ = 0, 0, 0
      for _, key in ipairs(set.crates) do
        local entry = c130AutoBuildCrates[key]
        if entry and entry.landed and entry.vec3 then
          landedCount = landedCount + 1
          sumX = sumX + entry.vec3.x
          sumZ = sumZ + entry.vec3.z
        end
      end
      if landedCount == set.required and landedCount > 0 then
        if c130AutoBuildCarrierBlocksBuild(set) then
          notifyC130Auto(set, "CTLD_AUTO_BUILD_SKIPPED_AIRBORNE")
          set.completed = true
          for _, key in ipairs(set.crates) do
            c130AutoBuildCrates[key] = nil
          end
          c130AutoBuildSets[setId] = nil
        else
          local avg = { x = sumX / landedCount, z = sumZ / landedCount }

          local buildCtld = GlobalSettings.pvpEnabled == true and set.ctld or nil
          local helperName
          if GlobalSettings.pvpEnabled == true then
            helperName = string.format("CTLD_C130_HELPER_%d_%d", buildCtld.coalition, math.random(1, 1e6))
          else
          helperName = string.format("CTLD_C130_HELPER_%d", math.random(1, 1e6))
          end
          local helperData = {
            visible = false,
            lateActivation = false,
            tasks = {},
            x = avg.x,
            y = avg.z,
            name = helperName,
            task = "Ground Nothing",
            route = { points = { { x = avg.x, y = avg.z, speed = 0, task = { id = "ComboTask", params = { tasks = {} } } } } },
            units = {
              [1] = {
                type = "Soldier M4",
                name = helperName .. "_1",
                x = avg.x,
                y = avg.z,
                heading = 0,
                skill = "Excellent",
              }
            }
          }

          local countryId
          if GlobalSettings.pvpEnabled == true then
            countryId = set.countryId
          else
          countryId = (Foothold_ctld.coalition == coalition.side.BLUE) and country.id.USA or country.id.RUSSIA
          end
          local helperNative = coalition.addGroup(countryId, Group.Category.GROUND, helperData)
          if GlobalSettings.pvpEnabled == true and not helperNative then
            set.failed = true
          else
          ctldBuildRewardHelperOwners[helperName] = {
            playerName = set.playerName,
            groupName = set.groupName,
            unitName = set.unitName,
            aircraftId = set.aircraftId,
          }
          local helperOwner
          if GlobalSettings.pvpEnabled == true then helperOwner = ctldBuildRewardHelperOwners[helperName] end

          timer.scheduleFunction(function()
            local helperGroup = GROUP:FindByName(helperName)
            local currentNative, helperAlive
            if GlobalSettings.pvpEnabled == true then
              currentNative = Group.getByName(helperName)
              helperAlive = currentNative == helperNative and helperGroup and helperGroup:IsAlive(currentNative)
            else
              helperAlive = helperGroup and helperGroup:IsAlive()
            end
            if helperAlive then
              local helperUnit
              if GlobalSettings.pvpEnabled == true then
                if not bc._persistenceResetPending and c130AutoBuildSets[setId] == set
                  and ctldBuildRewardHelperOwners[helperName] == helperOwner then
                  helperUnit = helperGroup:GetUnits(currentNative)[1]
                end
              else
                helperUnit = helperGroup:GetUnits()[1]
              end
              if helperUnit then
                if GlobalSettings.pvpEnabled == true then
                  buildCtld:_BuildCrates(helperGroup, helperUnit, true, true, c130AutoBuildNotifyGroup(set))
                else
                Foothold_ctld:_BuildCrates(helperGroup, helperUnit, true, true, c130AutoBuildNotifyGroup(set))
                end
              end
              timer.scheduleFunction(function()
                if GlobalSettings.pvpEnabled == true then
                  local current = Group.getByName(helperName)
                  if current == helperNative and helperGroup:IsAlive(current) then helperGroup:Destroy() end
                else
                if helperGroup and helperGroup:IsAlive() then helperGroup:Destroy() end
                end
              end, {}, timer.getTime() + (GlobalSettings.pvpEnabled == true and buildCtld.buildtime or Foothold_ctld.buildtime) +5)
            end
          end, {}, timer.getTime() + 2)

          set.handoffStarted = true
          set.completed = true
          env.info(string.format("[FH-AUTOBUILD] set handoff set=%s required=%s", tostring(setId), tostring(set.required)))
          timer.scheduleFunction(function()
            local total = 0
            local destroyedNow = 0
            local alreadyRemoved = 0
            local destroyRequestedStillAlive = 0
            local stillAlive = 0
            if GlobalSettings.pvpEnabled ~= true or c130AutoBuildSets[setId] == set then
            for _, key in ipairs(set.crates) do
              local entry = c130AutoBuildCrates[key]
              total = total + 1
              if entry then
                local outcome = (GlobalSettings.pvpEnabled == true and entry.pvpBuildBlocked == true)
                  and "retained-protected" or destroyC130AutoBuildCrate(entry, key, setId)
                if outcome == "destroyed-now" then
                  destroyedNow = destroyedNow + 1
                elseif outcome == "already-removed" then
                  alreadyRemoved = alreadyRemoved + 1
                elseif outcome == "destroy-requested-still-alive" then
                  destroyRequestedStillAlive = destroyRequestedStillAlive + 1
                elseif outcome == "still-alive" then
                  stillAlive = stillAlive + 1
                end
              else
                alreadyRemoved = alreadyRemoved + 1
              end
              c130AutoBuildCrates[key] = nil
            end
            end
            local status = ((destroyRequestedStillAlive + stillAlive) == 0) and "OK" or "CHECK"
            env.info(string.format(
              "[FH-AUTOBUILD] cleanup-summary set=%s total=%d destroyedNow=%d alreadyRemoved=%d destroyRequestedStillAlive=%d stillAlive=%d status=%s",
              tostring(setId),
              total,
              destroyedNow,
              alreadyRemoved,
              destroyRequestedStillAlive,
              stillAlive,
              status
            ))
            if GlobalSettings.pvpEnabled ~= true or ctldBuildRewardHelperOwners[helperName] == helperOwner then
              ctldBuildRewardHelperOwners[helperName] = nil
            end
            if GlobalSettings.pvpEnabled ~= true or c130AutoBuildSets[setId] == set then
              c130AutoBuildSets[setId] = nil
            end
          end, {}, timer.getTime() + (GlobalSettings.pvpEnabled == true and buildCtld.buildtime or Foothold_ctld.buildtime) + 5)
          end
        end
      end
    end
  end
end

function Foothold_ctld.FindSupplyZoneOrFarp(point)
  local zone = bc:getZoneOfPoint(point)
  -- A disabled zone still covers the point, but a built FARP can accept supplies there.
  if zone and not zone.active and GlobalSettings.pvpEnabled ~= true then
    for i = 1, #BuiltFARPCoordinates do
      local name = BuiltFARPCoordinates[i].name
      local wrapper = getSupplyZoneWrapper(name)
      if wrapper and wrapper:IsVec3InZone(point) then return { zone = name } end
    end
  end
  return zone
end

local function updateLastPickupZone(Group, ReferenceUnit)
  if not Group or not Group:IsAlive() then return nil end

    local function safeCoordinate(source)
        if not source or not source.GetCoordinate then return nil end
        local ok, coord = pcall(function() return source:GetCoordinate() end)
        if ok then return coord end
        return nil
    end

    local coord = safeCoordinate(ReferenceUnit)
    if not coord then
        coord = safeCoordinate(Group)
    end
    if not coord then
        local units = Group.GetUnits and Group:GetUnits() or nil
        if units and units[1] then
            coord = safeCoordinate(units[1])
        end
    end

    local pickupZone = nil
    local pickupZoneObject
    if coord and coord.GetVec3 then
        local vec = coord:GetVec3()
        if vec then
            local zoneContainer = Foothold_ctld.FindSupplyZoneOrFarp(vec)
            pickupZoneObject = zoneContainer
            pickupZone = zoneContainer and zoneContainer.zone or nil
            if not pickupZone and supplyZones and ZONE and COORDINATE then
                local coordObj = COORDINATE:NewFromVec3(vec)
                for i = 1, #supplyZones do
                    local zoneName = supplyZones[i]
                    local mooseZone = getSupplyZoneWrapper(zoneName)
                    if mooseZone and mooseZone:IsCoordinateInZone(coordObj) then
                        pickupZone = zoneName
                        break
                    end
                end
            end
        end
    end

    Group._lastPickupZone = pickupZone
    if GlobalSettings.pvpEnabled == true then return pickupZone, pickupZoneObject end
    return pickupZone
end

local function resolveZoneSupplyUnit(entry)
  if entry and entry.unitName and Unit and Unit.getByName then
    local u = entry._unitObj
    if (not u) or (u and u.isExist and not u:isExist()) then
      u = Unit.getByName(entry.unitName)
      entry._unitObj = u
      entry._unitDim = nil
    end
    if u and u.isExist and u:isExist() then
      local pn = (u.getPlayerName and u:getPlayerName()) or nil
      if not entry.playerName or entry.playerName == "nil" or pn == entry.playerName then
        return u
      end
    end
  end

  if entry and entry.playerName and entry.playerName ~= "nil" then
    local players = coalition.getPlayers(2) or {}
    for _, u in ipairs(players) do
      if u and u.getPlayerName and u:getPlayerName() == entry.playerName then
        return u
      end
    end
  end

  return nil
end


zoneSupplyLandingOnce = zoneSupplyLandingOnce or { pending = nil, scheduled = false, delay = 5 }

function Foothold_ctld.QueueZoneSupplyLanding(state, unit, playerName, zoneName, deliveryZone)
  if not unit or not unit:isExist() or Utils.isInAir(unit) then return end
  local pilot = unit:getPlayerName()
  if not pilot or (playerName and playerName ~= pilot) then return end
  if deliveryZone then
    if not deliveryZone:IsVec3InZone(unit:getPoint()) then return end
  elseif not Utils.isInZone(unit, zoneName) then
    return
  end

  state.byPlayer = state.byPlayer or {}
  local pending = state.byPlayer[pilot]
  if pending and pending.unit.id_ == unit.id_ and pending.zoneName == zoneName then return end

  local claim = { unit = unit, zoneName = zoneName, deliveryZone = deliveryZone }
  state.batch = state.batch or {}
  state.batch[pilot] = claim
  state.byPlayer[pilot] = claim
  -- Older Zone Commander capture handlers read the first pending aircraft.
  if not state.pending or state.pending == pending then state.pending = claim end
end

local function simulateLandingForEntryIfOnGround(entry, zoneName, deliveryZone)
  Foothold_ctld.QueueZoneSupplyLanding(zoneSupplyLandingOnce, resolveZoneSupplyUnit(entry), entry.playerName, zoneName, deliveryZone)
end

local function getZoneStorageHandle(zoneName, fresh, knownZone)
  if not WarehouseLogistics then return nil, nil end
  if not zoneName then return nil, nil end
  if zoneName:sub(1, 5) == "CTLD " then
    local captured = Foothold_ctld.GetCapturedAirbase(zoneName)
    if captured then return captured.storage, captured.airbaseName end
  end
  local cached = not fresh and zoneStorageHandleCache[zoneName]
  if cached and cached.storage then
    return cached.storage, cached.abName
  end
  local zoneObj = knownZone
  if zoneObj == nil then zoneObj = bc:getZoneByName(zoneName) end
  local abName = zoneObj and (zoneObj.airbaseName or zoneObj.baseName) or zoneName
  local storage = STORAGE:FindByName(abName)
  if not storage then
    if abName ~= zoneName then
      local storage2 = STORAGE:FindByName(zoneName)
      if storage2 then
        zoneStorageHandleCache[zoneName] = { storage = storage2, abName = zoneName }
        return storage2, zoneName
      end
    end
    return nil, nil
  end
  zoneStorageHandleCache[zoneName] = { storage = storage, abName = abName }
  return storage, abName
end


local function getWarehouseItemsForCategory(categoryKey, pickup)
  local list = warehouseSupplyItemCache[categoryKey]
  if not list then
    list = {}
    if WEAPONSLIST and WEAPONSLIST.GetItems then
      local items = WEAPONSLIST.GetItems(categoryKey) or {}
      for i = 1, #items do
        local itemName = items[i]
        if itemName then
          list[#list + 1] = itemName
        end
      end
    end
    warehouseSupplyItemCache[categoryKey] = list
  end
  if not pickup then return list end
  if list.pickup then return list.pickup end

  -- A named weapon and its numeric type can refer to the same warehouse stock.
  local resourceMap = WarehousePersistence.BuildHealthCatalog().resourceMap
  local seen, unique = {}, {}
  for _, item in ipairs(ForbiddWeaponsInAllEra or {}) do
    seen[bc:_blueAiWarehouseKeyId(WarehouseWeaponLocationPolicy.ResourceKey(item, resourceMap))] = true
  end
  for _, item in ipairs(list) do
    local id = bc:_blueAiWarehouseKeyId(WarehouseWeaponLocationPolicy.ResourceKey(item, resourceMap))
    if not seen[id] then
      seen[id] = true
      unique[#unique + 1] = item
    end
  end
  list.pickup = unique
  return unique
end

local function isStrictSmartWarehouseWeapon(itemName)
  if type(itemName) ~= "string" or type(WarehouseWeaponCaps) ~= "table" then
    return false
  end
  for i = 1, #WarehouseWeaponCaps do
    if WarehouseWeaponCaps[i] == itemName then
      return true
    end
  end
  return false
end

local function getStrictSmartWarehouseDelta(itemName, baseDelta)
  local delta = math.max(0, math.floor(tonumber(baseDelta) or 0))
  if delta <= 0 then return 0 end
  if StrictSmartWeaponsInventory == true and isStrictSmartWarehouseWeapon(itemName) then
    delta = math.floor(delta / 2)
  end
  return delta
end

local function grantZoneBundle(zoneName)
  local bundle = WAREHOUSE_SUPPLY_TYPES["15 of everything CH-47"] or WAREHOUSE_SUPPLY_TYPES["15 of everything MI-8"] or WAREHOUSE_SUPPLY_TYPES["15 of everything Blackhawk"]
  if not bundle then return end
  adjustWarehouseStockAtZone(zoneName, 10, bundle.categories, nil, nil, nil, true)
end


zoneSupplyDebug = function(msg)
  if not CTLD_Logging_DEEP then return end
  env.info("[ZoneSupply] " .. tostring(msg))
  trigger.action.outTextForCoalition(2, "[ZoneSupply] " .. tostring(msg), 10)
end

-- Always-on minimal C-130 logging for zone/warehouse supplies (independent of CTLD_Logging flags).
local function c130SupplyLog(entry, key, event, extra)
  if not entry or not entry._isC130 then return end
  local dtype = entry.deliveryType
  if dtype ~= "zone" and dtype ~= "warehouse" then return end
  local msg = string.format(
    "[ZoneSupply][C130][%s] key=%s type=%s group=%s unit=%s player=%s%s",
    tostring(event),
    tostring(key),
    tostring(dtype),
    tostring(entry.groupName or "nil"),
    tostring(entry.unitName or "nil"),
    tostring(entry.playerName or "nil"),
    extra and (" "..extra) or ""
  )
  env.info(msg)
end

c130SupplyLogOnce = function(entry, key, flagField, event, extra)
  if not entry or not entry._isC130 then return end
  if entry[flagField] then return end
  entry[flagField] = true
  c130SupplyLog(entry, key, event, extra)
end

local function isZoneSupplyCargoName(cargoName)
  if type(cargoName) ~= "string" then return false end
  if cargoName == "Zone supplies" then return true end
  if ZONE_SUPPLY_TYPES[cargoName] == true then return true end
  if not cargoName:find("-", 1, true) then return false end

  for zoneSupplyName, _ in pairs(ZONE_SUPPLY_TYPES) do
    if cargoName:sub(1, #zoneSupplyName + 1) == zoneSupplyName .. "-" then
      return true
    end
  end

  return false
end

local function isZoneSupplyCargoItem(cargoItem, cargoName)
  if not cargoItem then return false end
  if cargoName == nil and cargoItem.GetName then cargoName = cargoItem:GetName() end
  if isZoneSupplyCargoName(cargoName) or isZoneSupplyCargoName(cargoItem.StaticName) then return true end
  if cargoItem.GetCargoDisplayName and isZoneSupplyCargoName(cargoItem:GetCargoDisplayName()) then return true end
  if isZoneSupplyCargoName(cargoItem.Name) then return true end
  if cargoItem.GetDisplayName and isZoneSupplyCargoName(cargoItem:GetDisplayName()) then return true end
  return isZoneSupplyCargoName(cargoItem.DisplayName)
end

local function isLoadedZoneActionCargo(cargoItem)
  local cargoType = cargoItem and cargoItem.GetType and cargoItem:GetType() or nil
  if cargoType == CTLD_CARGO.Enum.TROOPS then return true end
  if CaptureZoneWithEngineer and cargoType == CTLD_CARGO.Enum.ENGINEERS then return true end
  return isZoneSupplyCargoItem(cargoItem)
end

function Foothold_ctld:BuildZoneSupplyCarrierTypeCache()
  self.ZoneSupplyCarrierTypes = {}
  self.ZoneSupplyCarrierTypesAll = false

  for _, cargoObj in pairs(self.Cargo_Statics or {}) do
    local cargoName = cargoObj and cargoObj.GetName and cargoObj:GetName() or nil
    if cargoObj and cargoObj.Subcategory == "Zone supplies" and isZoneSupplyCargoName(cargoName) then
      if cargoObj.TypeNames then
        for unitType, _ in pairs(cargoObj.TypeNames) do
          self.ZoneSupplyCarrierTypes[unitType] = true
        end
      else
        self.ZoneSupplyCarrierTypesAll = true
      end
    end
  end

  self.ZoneSupplyCarrierTypesReady = true
  return self.ZoneSupplyCarrierTypes
end

function Foothold_ctld:CanUnitTypeCarryZoneSupplies(unitType)
  if type(unitType) ~= "string" then return false end
  if not self.ZoneSupplyCarrierTypesReady then
    self:BuildZoneSupplyCarrierTypeCache()
  end

  return self.ZoneSupplyCarrierTypesAll == true
      or (self.ZoneSupplyCarrierTypes and self.ZoneSupplyCarrierTypes[unitType] == true)
end

function Foothold_ctld:CanUnitTypeCarryZoneActionCargo(unitType)
  if self:CanUnitTypeCarryZoneSupplies(unitType) then return true end

  local caps = type(unitType) == "string" and self.UnitTypeCapabilities and self.UnitTypeCapabilities[unitType] or nil
  if not (caps and caps.troops == true) then return false end

  local troopLimit = tonumber(caps.trooplimit or 0) or 0
  if troopLimit <= 0 then return false end

  for _, cargoData in pairs(self.Cargo_Troops or {}) do
    local cargoType = cargoData and cargoData.GetType and cargoData:GetType() or cargoData and cargoData.CargoType or nil
    local required = cargoData and cargoData.GetCratesNeeded and cargoData:GetCratesNeeded() or cargoData and cargoData.CratesNeeded or 0
    if cargoTypeCanCaptureZone(cargoType) and (tonumber(required or 0) or 0) <= troopLimit then
      return true
    end
  end

  return false
end

function Foothold_ctld:HasLoadedZoneActionCargo(unitName)
  if type(unitName) ~= "string" then return false end

  local loaded = self.Loaded_Cargo and self.Loaded_Cargo[unitName] or nil
  if not (loaded and loaded.Cargo) then return false end

  for _, cargoItem in ipairs(loaded.Cargo) do
    if isLoadedZoneActionCargo(cargoItem) then
      return true
    end
  end

  return false
end

function Foothold_ctld:HasZoneActionCargoOnboard(groupId, unitName)
  if groupId then
    self.ZoneSupplyOnboardByGroup = self.ZoneSupplyOnboardByGroup or {}
    if self.ZoneSupplyOnboardByGroup[groupId] then return true end
    if self:RefreshZoneSupplyOnboardForGroup(groupId) then return true end
  end

  return self:HasLoadedZoneActionCargo(unitName)
end

getZoneSupplyStaticKey = function(staticObj)
  if not staticObj then return nil end
  local key = nil
  if staticObj.GetID then
    key = staticObj:GetID()
  elseif staticObj.getID then
    key = staticObj:getID()
  end
  if not key then
    if staticObj.GetName then
      key = staticObj:GetName()
    elseif staticObj.getName then
      key = staticObj:getName()
    end
  end
  return key
end

local function getZoneSupplyStaticName(staticObj)
  if not staticObj then return nil end
  if staticObj.GetName then
    return staticObj:GetName()
  end
  if staticObj.getName then
    return staticObj:getName()
  end
  return nil
end

local function zoneSupplyDestroyStaticByName(staticName)
  if not staticName or not StaticObject or not StaticObject.getByName then
    return false
  end
  local dcsStatic = StaticObject.getByName(staticName)
  if dcsStatic and dcsStatic.destroy then
    dcsStatic:destroy()
    return true
  end
  return false
end
Foothold_ctld.SupplyCargo = {}

Foothold_ctld.SupplyCargo.DestroyStaticByName = zoneSupplyDestroyStaticByName

function Foothold_ctld.SupplyCargo.FindSupplyZone(point)
  local zone = Foothold_ctld.FindSupplyZoneOrFarp(point)
  if zone and zone.zone then return zone end
  if supplyZones then
    for _, name in ipairs(supplyZones) do
      local wrapper = getSupplyZoneWrapper(name)
      if wrapper and wrapper:IsVec3InZone(point) then return { zone = name } end
    end
  end
end

function Foothold_ctld.SupplyCargo.RecheckAirbaseCrates(airport, crates, nextCheckKey)
  local center, radiusSquared = airport.center, airport.radiusSquared
  for _, entry in pairs(crates) do
    local point = entry[nextCheckKey] and entry._lastVec3
    if point then
      local dx, dz = point.x - center.x, point.z - center.z
      if dx * dx + dz * dz <= radiusSquared then
        entry[nextCheckKey] = nil
      end
    end
  end
end

function Foothold_ctld:RecheckAirbaseCrates(airport)
  Foothold_ctld.SupplyCargo.RecheckAirbaseCrates(airport, zoneSupplyCrates, "_noZoneNextCheckAt")
end

function Foothold_ctld.SupplyCargo.MovedSince(anchor, point)
  local dx, dy, dz = point.x - anchor.x, point.y - anchor.y, point.z - anchor.z
  return dx * dx + dy * dy + dz * dz > 0.25
end

function Foothold_ctld.SupplyCargo.DestroyMissingStatic(static)
  local native = static and static.GetDCSObject and static:GetDCSObject()
  if native and not native:isExist() then
    native:destroy()
    return true
  end
end

function Foothold_ctld.SupplyCargo.ParkRecoveredCrate(entry)
  -- Keep the last pilot for a later FARP delivery, but allow a new aircraft to pick up the crate.
  entry.groupId, entry.groupName, entry.unitName = nil, nil, nil
  entry._unitObj, entry._unitDim, entry._zoneSupplyCarrierId, entry._zoneSupplyCarrierWatch = nil, nil, nil, nil
  entry._isC130, entry.attached, entry.detached = false, false, true
  entry.wasLoaded = nil
  entry.cargo._zoneSupplyGroupName = nil
end

function Foothold_ctld.SupplyCargo.WatchCarrier(entry, static, carrier)
  local native = carrier and static and static:GetDCSObject()
  entry._zoneSupplyCarrierWatch = native and native.id_ and native:isExist() and {
    carrier = carrier, static = static, staticId = native.id_,
    life0 = static.GetLife0 and static:GetLife0() or static.Life0 or entry._initialCrateLife or native:getLife(),
  } or nil
end

function Foothold_ctld.SupplyCargo.LostCarrier(entry)
  local watch = entry._zoneSupplyCarrierWatch
  if not watch then return end
  if entry.detached or entry._wasUnloaded then
    entry._zoneSupplyCarrierWatch = nil
    return
  end
  if not entry.attached or watch.carrier:isExist() then
    watch.missingAt = nil
    return
  end
  local native = watch.static:GetDCSObject()
  return watch, native and native.id_ == watch.staticId and native or nil
end

function Foothold_ctld.SupplyCargo.ConfirmC130Descent(entry, lostCarrier, orphan)
  if lostCarrier.missingAt and not lostCarrier.dropHeight then return end
  -- A slot exit can precede the first separation sample. Require continued descent without the aircraft.
  local point = orphan:getPoint()
  if lostCarrier.dropHeight then
    if point and point.y < lostCarrier.dropHeight - 0.5 then
      entry.detached, entry._careerAirdropped = true, true
      entry._zoneSupplyCarrierWatch = nil
      return point
    else
      lostCarrier.dropHeight = nil
    end
  elseif point and point.y - land.getHeight({ x = point.x, y = point.z }) > ZONE_SUPPLY_C130_LANDED_AGL then
    lostCarrier.dropHeight = point.y
  end
end

function Foothold_ctld.SupplyCargo.LostCarrierAction(watch, native, nativeExists, now)
  if not watch.missingAt then
    -- Let the native unload or a new pickup reach the tracker before disposing of the crate.
    watch.missingAt = now
    return
  end
  if now <= watch.missingAt then return end
  if not native then return "forget" end
  if not nativeExists or now - watch.missingAt >= ZONE_SUPPLY_NOZONE_TTL then return "destroy" end
  local life = native:getLife()
  if type(life) == "number" and type(watch.life0) == "number" and watch.life0 > 0 and life < watch.life0 then
    return "destroy"
  end
end

local processZoneSupplyDeliveries
local zoneSupplyApplyOne
local zoneSupplyProcessReadyQueue
local zoneSupplyProcessRunning = false
local zoneSupplyProcessQueued = false
local zoneSupplyRetryScheduled = {} -- Keep distinct retry times when cargo scans run at different intervals.

local function zoneSupplyC130OneShotConfirm(arg, time)
  local key = arg and arg.key
  local entry = key and zoneSupplyCrates[key] or nil
  if not (entry and entry._isC130 and entry.detached) then return end
  entry._c130OneShotScheduled = false
  if entry._wasUnloaded then return end

  local cargo = entry.cargo
  local staticObj = (cargo and cargo.GetPositionable and cargo:GetPositionable()) or entry.static
  if not (staticObj and staticObj:IsAlive()) then
    Foothold_ctld.SupplyCargo.DestroyMissingStatic(staticObj)
    removeTrackedZoneSupply(key)
    return
  end

  local coord = staticObj:GetCoordinate()
  local vec3 = coord and coord:GetVec3() or nil
  if not vec3 then return end

  local ground = land.getHeight({ x = vec3.x, y = vec3.z })
  local agl = vec3.y - ground
  if agl > ZONE_SUPPLY_C130_LANDED_AGL then return end

  local prev = arg.prev
  if prev then
    local dx = vec3.x - prev.x
    local dy = vec3.y - prev.y
    local dz = vec3.z - prev.z
    if (dx * dx + dy * dy + dz * dz) > ZONE_SUPPLY_C130_ONESHOT_MOVE_EPS2 then
      return
    end
  end

  entry._wasUnloaded = true
  entry._careerAirdropped = true
  entry._c130AglConfirm = nil
  refreshZoneSupplyOnboardForEntry(entry)
  c130SupplyLogOnce(entry, key, "_fhLogUnloaded", "UNLOADED", string.format("agl=%.2f", agl))
  if not entry._loggedC130Unloaded then
    if CTLD_Logging then
      trigger.action.outText(string.format("[ZoneSupply][C130] Unloaded key=%s unit=%s", tostring(key), tostring(entry.unitName)), 10)
      env.info(string.format("[ZoneSupply][C130] Unloaded key=%s unit=%s", tostring(key), tostring(entry.unitName)))
    end
    entry._loggedC130Unloaded = true
  end

  -- Leave delivery to the shared ready queue so simultaneous drops are staggered.
end

local function scheduleZoneSupplyC130Settle(entry, key, point)
  entry._c130OneShotScheduled = true
  timer.scheduleFunction(zoneSupplyC130OneShotConfirm,
    { key = key, prev = { x = point.x, y = point.y, z = point.z } },
    timer.getTime() + ZONE_SUPPLY_C130_ONESHOT_DELAY)
end

local function tickZoneSupply(c130Only)
  if c130Only ~= false and next(c130AutoBuildSets) then
    processC130AutoBuild()
  end
  if not next(zoneSupplyCrates) then
    return
  end
  local ready = processZoneSupplyDeliveries(c130Only)
  if ready and ready > 0 then
    zoneSupplyProcessReadyQueue()
  end
end

local function resolveZoneSupplyGroup(groupName)
  if not groupName then return nil end
  local grp = GROUP:FindByName(groupName)
  if grp and grp:IsAlive() then
    return grp
  end
  return nil
end

local function resolveZoneSupplyPlayer(entry)
  if entry.playerName and entry.playerName ~= "" then
    return entry.playerName
  end
  local grp = resolveZoneSupplyGroup(entry.groupName)
  if not grp then return nil end
  local units = grp:GetUnits()
  if units and units[1] then
    local pname = units[1]:GetPlayerName()
    if pname and pname ~= "" then
      entry.playerName = pname
      return pname
    end
  end
  return nil
end

function Foothold_ctld:_resolveCareerAircraftId(unitObject)
  if not unitObject then return nil end
  local typeName = nil
  if unitObject.GetTypeName then
    typeName = unitObject:GetTypeName()
  elseif unitObject.getTypeName then
    typeName = unitObject:getTypeName()
  end
  return typeName and bc:getCareerAircraftId(typeName) or nil
end

function Foothold_ctld:_recordCareerAction(playerName, unitObject, statId, aircraftMetricId, amount, aircraftId)
  if not playerName or playerName == "" then return end
  bc:recordCareerStat(playerName, statId, amount)
  local resolvedAircraftId = aircraftId or self:_resolveCareerAircraftId(unitObject)
  if resolvedAircraftId and aircraftMetricId then
    bc:recordCareerAircraftStat(playerName, resolvedAircraftId, aircraftMetricId, amount)
  end
end

function Foothold_ctld:_recordCareerSupply(entry, destinationStatId, warehouse)
  local playerName = resolveZoneSupplyPlayer(entry)
  if not playerName then return end
  local unitObject = ResolveTrackedCarrierUnit(entry, false)
  if unitObject and not unitObject:isExist() then unitObject = nil end
  local aircraftId = entry.aircraftId or self:_resolveCareerAircraftId(unitObject)
  local airdropped = entry._careerAirdropped
  if airdropped == nil then
    airdropped = unitObject and Utils.isInAir(unitObject) or false
  end

  self:_recordCareerAction(playerName, unitObject, bc.CAREER_STAT.SupplyUnitsDelivered, bc.CAREER_AIRCRAFT_METRIC.SupplyUnitsDelivered, 1, aircraftId)
  if destinationStatId then
    bc:recordCareerStat(playerName, destinationStatId, 1)
  end
  if airdropped then
    self:_recordCareerAction(playerName, unitObject, bc.CAREER_STAT.AirdroppedSupplyUnits, bc.CAREER_AIRCRAFT_METRIC.AirdroppedSupplyUnits, 1, aircraftId)
  end
  if warehouse then
    self:_recordCareerAction(playerName, unitObject, bc.CAREER_STAT.WarehouseDeliveries, bc.CAREER_AIRCRAFT_METRIC.WarehouseDeliveries, 1, aircraftId)
  end
end

local CTLD_REASON_KEYS = {
  ["enemy zone"] = "CTLD_REASON_ENEMY_ZONE",
  ["neutral zone timeout"] = "CTLD_REASON_NEUTRAL_ZONE_TIMEOUT",
  ["warehouse logistics disabled"] = "CTLD_REASON_WAREHOUSE_LOGISTICS_DISABLED",
  ["no storage"] = "CTLD_REASON_NO_STORAGE",
  ["no applicable inventory"] = "CTLD_REASON_NO_APPLICABLE_INVENTORY",
  ["not available"] = "CTLD_REASON_NOT_AVAILABLE",
  ["debit failed"] = "CTLD_REASON_DEBIT_FAILED",
}

local CTLD_ZONE_SUPPLY_ACTION_KEYS = {
  captured = "CTLD_ZONE_SUPPLY_ACTION_CAPTURED",
  upgraded = "CTLD_ZONE_SUPPLY_ACTION_UPGRADED",
  stocked = "CTLD_ZONE_SUPPLY_ACTION_STOCKED",
}

local CTLD_TROOP_ZONE_ACTION_KEYS = {
  captured = "CTLD_TROOP_ZONE_CAPTURED",
  upgraded = "CTLD_TROOP_ZONE_UPGRADED",
  stocked = "CTLD_TROOP_ZONE_STOCKED",
  ["captured and upgraded"] = "CTLD_TROOP_ZONE_CAPTURED_AND_UPGRADED",
}

local function ctldReasonToken(key, ...)
  return { key = key, args = { ... } }
end

local function ctldReasonText(T, reason)
  if type(reason) == "table" and reason.key then
    return T:Format(reason.key, unpack(reason.args or {}))
  end
  local skippedLow, abName = tostring(reason):match("^no items adjusted %(skippedLow=(%d+)%) at (.+)$")
  if skippedLow then
    return T:Format("CTLD_ADJUST_NO_ITEMS", tonumber(skippedLow), abName)
  end
  local reasonKey = CTLD_REASON_KEYS[tostring(reason)]
  if reasonKey then
    return T:Get(reasonKey)
  end
  return tostring(reason)
end

local function ctldReasonListText(T, reasons)
  if type(reasons) ~= "table" or reasons.key then
    return ctldReasonText(T, reasons)
  end
  local parts = {}
  for i = 1, #reasons do
    parts[#parts + 1] = ctldReasonText(T, reasons[i])
  end
  return table.concat(parts, ", ")
end

local function ctldZoneSupplyActionText(T, action, actionArgs)
  local actionKey = CTLD_ZONE_SUPPLY_ACTION_KEYS[tostring(action)]
  if actionKey then
    if actionArgs then
      return T:Format(actionKey, unpack(actionArgs))
    end
    return T:Get(actionKey)
  end
  return tostring(action)
end

local function ctldTroopZoneActionText(T, action)
  local actionKey = CTLD_TROOP_ZONE_ACTION_KEYS[tostring(action)]
  if actionKey then
    return T:Get(actionKey)
  end
  return tostring(action)
end

local function sendZoneSupplyMessage(entry, text, duration)
  local grp = resolveZoneSupplyGroup(entry.groupName)
  if grp then
    MESSAGE:New(text, duration or 15):ToGroup(grp)
  else
    MESSAGE:New(text, duration or 15):ToBlue()
  end
end

local function sendZoneSupplyLocalizedMessage(entry, key, duration, ...)
  local grp = resolveZoneSupplyGroup(entry.groupName)
  if not grp and entry.cargo and entry.cargo.GetCarrierGroupName then
    local groupName = entry.cargo:GetCarrierGroupName()
    if groupName and groupName ~= "" and groupName ~= "None" and groupName ~= "nil" then
      entry.groupName = groupName
      entry.groupId = nil
      grp = resolveZoneSupplyGroup(entry.groupName)
    end
  end
  if grp then
    local text
    if entry.airbaseKit and entry.airbaseKit.activation
      and (key == "CTLD_CRATE_LOADED_GROUND_CREW" or key == "CTLD_CRATE_UNLOADED_GROUND_CREW") then
      local T = getCtldGroupTranslator(grp)
      local staticName = ...
      local serial = staticName:match("(%-%d+)$") or ""
      text = T:Format(key, ctldLocalizedCargoLabel(T, entry.cargoName) .. serial)
    else
      text = formatCtldForGroup(grp, key, ...)
    end
    MESSAGE:New(text, duration or 15):ToGroup(grp)
  end
end

-- Keep the physical handle separate from the current DCS lookup, which can disappear first.
function Foothold_ctld.SupplyCargo.MissingRecoveredCrate(entry, staticObj)
  local watch = entry._zoneSupplyCarrierWatch
  local sling = watch and watch.static == staticObj and watch.sling
  local recovered = sling or (not entry.unitName and entry._airdropNative)
  local native = recovered and staticObj and staticObj:GetDCSObject()
  local lostSling = sling and (native and native.id_ == watch.staticId or not native and not sling:isExist())
  return recovered, native, lostSling
end

function Foothold_ctld.SupplyCargo.ClearRecoveredCrate(entry, recovered, native, lostSling)
  if not lostSling and ((native and native.id_ ~= recovered.id_) or recovered:isExist()) then return false end
  if lostSling then sendZoneSupplyLocalizedMessage(entry, "CTLD_SLING_CARGO_DESTROYED", 10) end
  local cargo = entry.cargo
  if cargo then cargo._zoneSupplyGroupName, cargo._zoneSupplyPlayer = nil, nil end
  if entry._lastVec3 then
    samMergeRemoveJunkAtCoordinate(COORDINATE:NewFromVec3(entry._lastVec3), 100, 12, lostSling and entry._zoneSupplyCarrierWatch.carrier)
  end
  return true
end

local function zoneSupplyHasReadyCrates()
  for _, e in pairs(zoneSupplyCrates) do
    if e and e._ready then
      return true
    end
  end
  return false
end

local function zoneSupplyTryCleanup()
  zoneSupplyCleanupScheduled = false

  local now = timer.getTime()
  local nextDue, nativeCarriers, returnCarriersBySide, legacyBusy
  for rkey, r in pairs(zoneSupplyPendingRemoval) do
    if r and r.due and r.due <= now then
      if not r.entry and legacyBusy == nil then
        legacyBusy = zoneSupplyProcessRunning or zoneSupplyHasReadyCrates()
      end
      -- A parked crate waits for its own queued delivery. Other deliveries cannot block its expiry.
      local defer = r.entry and zoneSupplyCrates[r.trackingKey] == r.entry and r.entry._ready
      if defer or (not r.entry and legacyBusy) then
        nextDue = math.min(nextDue or now + 5, now + 5)
      elseif r.returnStock then
        zoneSupplyPendingRemoval[rkey] = nil
        returnCarriersBySide = returnCarriersBySide or {}
        returnCarriersBySide[r.returnSide] = r.returnStock(returnCarriersBySide[r.returnSide])
      elseif r.entry then
        if zoneSupplyCrates[r.trackingKey] ~= r.entry then
          zoneSupplyPendingRemoval[rkey] = nil
        else
          local native = r.static:GetDCSObject()
          local sameCrate = native and native.id_ == r.nativeId
          local point = sameCrate and native:isExist() and native:getPoint()
          if point then
            nativeCarriers = nativeCarriers or Foothold_ctld.SupplyCargo.GroundCrewCarriers(Foothold_ctld.coalition)
          end
          if point and (nativeCarriers[native:getID()] or Foothold_ctld.SupplyCargo.MovedSince(r.point, point)) then
            r.point, r.due, r.checkedNewZone = point, now + ZONE_SUPPLY_NOZONE_TTL, nil
            r.entry.landedAt = now
          elseif point and not r.checkedNewZone and Foothold_ctld.SupplyCargo.FindSupplyZone(point) then
            -- The normal delivery pass owns settlement when a FARP appears under a parked crate.
            r.checkedNewZone, r.due = true, now + 5
            r.entry._noZoneNextCheckAt = nil
          else
            if r.entry.deliveryType == "warehouse" then
              local cargo = r.entry.cargo
              cargo._warehouseSettlementStatus = cargo._warehouseSettlementStatus or "discarded"
            end
            if sameCrate then native:destroy() end
            zoneSupplyPendingRemoval[rkey] = nil
            if zoneSupplyCrates[r.trackingKey] == r.entry then removeTrackedZoneSupply(r.trackingKey) end
          end
        end
      else
        local staticObj = r.static
        if not (r.name and zoneSupplyDestroyStaticByName(r.name)) then
          if staticObj and staticObj.IsAlive and staticObj:IsAlive() then
            staticObj:Destroy(false)
          end
        end
        zoneSupplyPendingRemoval[rkey] = nil
      end
    end
    if r and r.due and r.due > now and zoneSupplyPendingRemoval[rkey] == r and (not nextDue or r.due < nextDue) then
      nextDue = r.due
    end
  end

  if nextDue then
    local delay = math.max(1, nextDue - now)
    timer.scheduleFunction(zoneSupplyTryCleanup, {}, now + delay)
    zoneSupplyCleanupScheduled = true
  end
end

local function zoneSupplyScheduleCleanup()
  if zoneSupplyCleanupScheduled then return end
  if not next(zoneSupplyPendingRemoval) then return end
  zoneSupplyCleanupScheduled = true
  timer.scheduleFunction(zoneSupplyTryCleanup, {}, timer.getTime() + 1)
end

local function zoneSupplyEnqueueRemoval(staticObj, delaySeconds, returnStock, entry, trackingKey, point, native)
  if not staticObj then return end

  local delay = tonumber(delaySeconds)
  local sname = getZoneSupplyStaticName(staticObj)

  if delay ~= nil and delay <= 0 then
    local rkey = getZoneSupplyStaticKey(staticObj)
    if rkey then
      zoneSupplyPendingRemoval[rkey] = nil
    end
    if not (sname and zoneSupplyDestroyStaticByName(sname)) then
      if staticObj.IsAlive and staticObj:IsAlive() then
        staticObj:Destroy(false)
      end
    end
    return
  end

  local rkey = getZoneSupplyStaticKey(staticObj)
  if not rkey then return end

  zoneSupplyPendingRemoval[rkey] = {
    static = staticObj,
    name = sname,
    due = timer.getTime() + (delay or ZONE_SUPPLY_DESTROY_DELAY),
    returnStock = returnStock,
    entry = entry,
    trackingKey = trackingKey,
    nativeId = native and native.id_,
    point = point,
  }
  zoneSupplyScheduleCleanup()
  return rkey
end



do
local function finishC130AirdropReplacement(state, now)
  local entry, cargo = state.entry, state.cargo
  if state.entries[state.key] ~= entry or entry.cargo ~= cargo then return end

  local replacement
  if not state.original:isExist() and not StaticObject.getByName(state.name) then
    replacement = state.spawner:SpawnFromCoordinate(state.coordinate, state.heading, state.name)
  end
  if not replacement or not replacement:IsAlive() then
    if now < state.retryUntil then return now + 0.2 end
    entry._airdropReplacementPending = nil
    if state.owner == Foothold_ctld and state.original:isExist() and cargo._warehouseManaged then
      Foothold_ctld:_indexManagedWarehouseCargo(cargo)
    end
    env.warning(string.format("[CTLD] Could not replace landed C-130 cargo %s", state.name))
    return
  end

  local previousGroup = entry.groupId
  cargo.Positionable, entry.static = replacement, replacement
  entry._lastVec3 = replacement:GetVec3()
  Foothold_ctld.SupplyCargo.ParkRecoveredCrate(entry)
  entry._deleteName, entry._deleteKey = nil, nil
  entry._airdropGroundPickup = true
  entry._airdropReplacementPending = nil

  if state.onReplaced then state.onReplaced(state.missionId, replacement) end
  if state.owner == Foothold_ctld and cargo._warehouseManaged then
    cargo._airdropRemovedDynamic, cargo._warehouseDynamic = cargo._warehouseDynamic, nil
    Foothold_ctld:_indexManagedWarehouseCargo(cargo)
  end
  if previousGroup then state.owner:RefreshZoneSupplyOnboardForGroup(previousGroup) end
end

local function updateBlueAirdropRemoval(missionId, replacement)
  local removal = zoneSupplyPendingRemoval[missionId]
  if removal then
    removal.static = replacement
    local replacementNative = replacement:GetDCSObject()
    -- DCS can drop the name lookup before a swinging crate is confirmed on the sling.
    if removal.entry then removal.entry._airdropNative = replacementNative end
    removal.nativeId = replacementNative.id_
    local replacementId = replacementNative:getID()
    if replacementId ~= missionId then
      zoneSupplyPendingRemoval[missionId] = nil
      zoneSupplyPendingRemoval[replacementId] = removal
      if removal.entry then removal.entry._noZoneRemovalScheduled = replacementId end
    end
  end
end

function Foothold_ctld.SupplyCargo.ReplaceAirdrop(owner, entries, key, entry, cargo, native, missionId, point, ground, now, onReplaced)
  local name = native:getName()
  local registered = _DATABASE.Templates.Statics[name]
  local template = registered and registered.UnitTemplate
  if not (template and template.type == native:getTypeName()) then return end

  local forward = native:getPosition().x
  local spawner = SPAWNSTATIC:NewFromStatic(name, native:getCountry())
  spawner.TemplateStaticUnit.unitId = missionId
  spawner:InitCargoMass(cargo:GetMass()):InitCargo(true)
  local state = {
    owner = owner, entries = entries, onReplaced = onReplaced,
    key = key, entry = entry, cargo = cargo, original = native, name = name, missionId = missionId,
    spawner = spawner, coordinate = COORDINATE:New(point.x, ground, point.z),
    heading = math.deg(math.atan2(forward.z, forward.x)), retryUntil = now + 1,
  }
  entry._airdropReplacementPending = true
  if owner == Foothold_ctld and cargo._warehouseManaged then Foothold_ctld:_forgetManagedWarehouseCargo(cargo) end
  native:destroy()
  timer.scheduleFunction(finishC130AirdropReplacement, state, now + 0.2)
  return true
end

function Foothold_ctld:_replaceSettledC130Airdrop(key, entry, cargo, native, missionId, point, ground, now)
  return Foothold_ctld.SupplyCargo.ReplaceAirdrop(self, zoneSupplyCrates, key, entry, cargo, native, missionId, point, ground, now, updateBlueAirdropRemoval)
end
end

local function zoneSupplyDestroyNow(key, entry, zoneName, reason, native)
  local current = entry or zoneSupplyCrates[key]
  if not current then return end
  c130SupplyLogOnce(current, key, "_fhLogDestroy", "DESTROY", string.format("zone=%s reason=%s", tostring(zoneName), tostring(reason)))

  local staticObj = (current.cargo and current.cargo.GetPositionable and current.cargo:GetPositionable()) or current.static
  local deleteName = current._deleteName
  if not deleteName and staticObj then
    deleteName = getZoneSupplyStaticName(staticObj)
    current._deleteName = deleteName
  end

  local destroyed = false
  if native then
    native:destroy()
    destroyed = true
  elseif deleteName and zoneSupplyDestroyStaticByName(deleteName) then
    destroyed = true
  elseif staticObj and staticObj.IsAlive and staticObj:IsAlive() then
    staticObj:Destroy(false)
    destroyed = true
  end

  if not destroyed and staticObj then
    zoneSupplyEnqueueRemoval(staticObj, 0)
  end

  removeTrackedZoneSupply(key)
  if staticObj then
    local rkey = getZoneSupplyStaticKey(staticObj)
    if rkey then
      zoneSupplyPendingRemoval[rkey] = nil
    end
  end
  if current._deleteKey then
    zoneSupplyPendingRemoval[current._deleteKey] = nil
  end
  if reason then
    local grp = resolveZoneSupplyGroup(current.groupName)
    local T = grp and getCtldGroupTranslator(grp) or getFootholdLocalization():ForLocale()
    local reasonText = ctldReasonText(T, reason)
    local text = T:Format("CTLD_ZONE_SUPPLIES_DESTROYED", tostring(zoneName), reasonText)
    sendZoneSupplyMessage(current, text)
  end
end



local function finalizeZoneSupplyDelivery(key, entry, zoneName, verb, statLabel, reward, actionArgs)
  c130SupplyLogOnce(entry, key, "_fhLogDeliver", "DELIVER", string.format("zone=%s verb=%s", tostring(zoneName), tostring(verb)))
  local grp = resolveZoneSupplyGroup(entry.groupName)
  local T = grp and getCtldGroupTranslator(grp) or getFootholdLocalization():ForLocale()
  local verbText = ctldZoneSupplyActionText(T, verb, actionArgs)
  local text = T:Format("CTLD_ZONE_SUPPLIES_DELIVERED", verbText, zoneName)
  sendZoneSupplyMessage(entry, text)
  local pname = resolveZoneSupplyPlayer(entry)
  Foothold_ctld:_recordCareerSupply(entry, bc.CAREER_STAT.ZoneSupplyUnits, false)
  if pname and bc.playerContributions[2][pname] ~= nil then
    bc:addContribution(pname, 2, reward)
    bc:addTempStat(pname, statLabel, 1)
  end
  simulateLandingForEntryIfOnGround(entry, zoneName)

  local staticObj = (entry.cargo and entry.cargo.GetPositionable and entry.cargo:GetPositionable()) or entry.static
  if entry and entry._deleteKey then
    zoneSupplyPendingRemoval[entry._deleteKey] = nil
  end
  local deleteName = entry and entry._deleteName
  if not (deleteName and zoneSupplyDestroyStaticByName(deleteName)) then
    zoneSupplyEnqueueRemoval(staticObj, 0)
  end
  removeTrackedZoneSupply(key)
end

function completePendingBlueCtldSupply(zoneObj, payload, succeeded)
  if not succeeded then return end
  grantZoneBundle(zoneObj.zone)
  local grp = resolveZoneSupplyGroup(payload.groupName)
  local T = grp and getCtldGroupTranslator(grp) or getFootholdLocalization():ForLocale()
  local joinedCapture = payload.joinedCapture == true
  local action = joinedCapture and "stocked" or "captured"
  local actionArgs = joinedCapture and {
    math.max(0, math.floor(tonumber(zoneObj._regularSupplyReady) or 0)),
    zoneObj:_regularSupplyMaxStock(),
  } or nil
  local text = T:Format("CTLD_ZONE_SUPPLIES_DELIVERED", ctldZoneSupplyActionText(T, action, actionArgs), zoneObj.zone)
  if grp then
    MESSAGE:New(text, 15):ToGroup(grp)
  else
    MESSAGE:New(text, 15):ToBlue()
  end
  local pname = payload.playerName
  if pname then
    Foothold_ctld:_recordCareerAction(pname, nil, bc.CAREER_STAT.SupplyUnitsDelivered,
      bc.CAREER_AIRCRAFT_METRIC.SupplyUnitsDelivered, 1, payload.careerAircraftId)
    bc:recordCareerStat(pname, bc.CAREER_STAT.ZoneSupplyUnits, 1)
    if payload.careerAirdropped == true then
      Foothold_ctld:_recordCareerAction(pname, nil, bc.CAREER_STAT.AirdroppedSupplyUnits,
        bc.CAREER_AIRCRAFT_METRIC.AirdroppedSupplyUnits, 1, payload.careerAircraftId)
    end
  end
  if pname and bc.playerContributions[coalition.side.BLUE][pname] ~= nil then
    bc:addContribution(pname, coalition.side.BLUE, joinedCapture and 150 or ZONE_SUPPLY_CAPTURE_REWARD)
    bc:addTempStat(pname, joinedCapture and "Zone supply delivery" or "Zone capture", 1)
  end
end

bc:registerPendingCaptureHandler("blue_ctld_capture_delivery", completePendingBlueCtldSupply)

do

local captureAirports
local capturedAirbases, captureSequence = {}, 0
local pendingSavedAirbases

local function getCaptureAirports()
  if captureAirports then return captureAirports end
  captureAirports = {}
  local authored = env.warehouses and env.warehouses.airports or {}
  for id, native in pairs(bc._nonFootholdAirbaseCache or {}) do
    local stock = authored[id]
    if not stock or not (stock.unlimitedAircrafts or stock.unlimitedMunitions) then
      local name = native:getName()
      local airbase = AIRBASE:FindByName(name)
      local circle = airbase and airbase:GetMinimumBoundingCircleFromParkingSpots()
      if circle then
        local center, point = circle:GetVec2(), native:getPoint()
        local function distanceSquared(x, z)
          local dx, dz = x - center.x, z - center.y
          return dx * dx + dz * dz
        end
        -- Keep the DCS 2 km airfield radius as a minimum, including at small heliports.
        local radiusSquared = math.max(2000^2, circle:GetRadius()^2, distanceSquared(point.x, point.z))
        for _, spot in ipairs(airbase.parking or {}) do
          if spot.TerminalType == AIRBASE.TerminalType.Runway then
            radiusSquared = math.max(radiusSquared, distanceSquared(spot.Vec3.x, spot.Vec3.z))
          end
        end
        for _, runway in ipairs(airbase:GetRunways()) do
          if runway.zone then
            for _, corner in ipairs(runway.zone:GetVerticiesVec2()) do
              radiusSquared = math.max(radiusSquared, distanceSquared(corner.x, corner.y))
            end
          end
        end
        captureAirports[name] = { name = name, native = native, authored = stock, point = point,
          center = { x = center.x, z = center.y }, radiusSquared = radiusSquared, radius = math.sqrt(radiusSquared) }
      end
    end
  end
  return captureAirports
end

local function validAirbaseOwner(side)
  return side == coalition.side.BLUE or (side == coalition.side.RED and GlobalSettings.pvpEnabled == true)
end

-- Measured on the SkladC model in the Bandar-e-Jask placement trial.
local depotRoadSetback, depotHalfWidth, depotHalfLength = 45.364729024548, 23, 38

local function getDepotLayout(airport)
  if airport.depotLayout then return airport.depotLayout end
  local layout = {runways = {}, parking = {}, seeds = {airport.point}}
  for _, runway in ipairs(airport.native:getRunways()) do
    local point, half = runway.position, runway.length / 2
    local dx, dz = math.cos(-runway.course) * half, math.sin(-runway.course) * half
    local a, b = {x = point.x - dx, z = point.z - dz}, {x = point.x + dx, z = point.z + dz}
    layout.runways[#layout.runways + 1] = {a = a, dx = 2 * dx, dz = 2 * dz,
      lengthSquared = 4 * half * half, clearanceSquared = (runway.width / 2 + 12)^2}
    layout.seeds[#layout.seeds + 1] = a
    layout.seeds[#layout.seeds + 1] = b
  end
  for _, spot in ipairs(airport.native:getParking(false)) do
    if spot.Term_Type ~= AIRBASE.TerminalType.Runway then
      local parking = layout.parking
      parking[#parking + 1] = spot.vTerminalPos
      if #parking <= 2 then layout.seeds[#layout.seeds + 1] = spot.vTerminalPos end
    end
  end
  airport.depotLayout = layout
  return layout
end

local function depotSiteIsClear(airport, placement, layout)
  local x, z, heading = placement.x, placement.z, placement.heading
  if (x - airport.center.x)^2 + (z - airport.center.z)^2 > airport.radiusSquared
    or bc:getZoneOfPoint(placement) then return false end
  local tx, tz = math.cos(heading), math.sin(heading)
  local low, high = math.huge, -math.huge
  for w = -2, 2 do
    for d = -2, 2 do
      local u, v = w * depotHalfWidth / 2, d * depotHalfLength / 2
      local sx, sz = x + tx * u - tz * v, z + tz * u + tx * v
      local point = {x = sx, y = sz}
      if land.getSurfaceType(point) ~= land.SurfaceType.LAND then return false end
      local rx, rz = land.getClosestPointOnRoads("roads", sx, sz)
      if not rx or (sx - rx)^2 + (sz - rz)^2 < 49 then return false end
      local height = land.getHeight(point)
      low, high = math.min(low, height), math.max(high, height)
      if high - low > 2 then return false end
      for _, runway in ipairs(layout.runways) do
        local dx, dz = sx - runway.a.x, sz - runway.a.z
        local t = math.max(0, math.min(1, (dx * runway.dx + dz * runway.dz) / runway.lengthSquared))
        if (dx - t * runway.dx)^2 + (dz - t * runway.dz)^2 < runway.clearanceSquared then return false end
      end
      for _, parking in ipairs(layout.parking) do
        if (sx - parking.x)^2 + (sz - parking.z)^2 < 729 then return false end
      end
    end
  end
  local clear = true
  local volume = {id = world.VolumeType.SPHERE, params = {radius = 58,
    point = {x = x, y = land.getHeight({x = x, y = z}), z = z}}}
  local function checkObject(object)
    local point = object:getPoint()
    if point then
      local dx, dz = point.x - x, point.z - z
      if math.abs(dx * tx + dz * tz) < depotHalfWidth + 6 and math.abs(-dx * tz + dz * tx) < depotHalfLength + 6 then
        clear = false
        return false
      end
    end
    return true
  end
  for _, category in ipairs({Object.Category.SCENERY, Object.Category.STATIC, Object.Category.UNIT}) do
    world.searchObjects(category, volume, checkObject)
    if not clear then return false end
  end
  return true
end

local function findDepotPlacement(airport)
  local layout, seen = getDepotLayout(airport), {}
  for _, seed in ipairs(layout.seeds) do
    for x = -180, 180, 60 do
      for z = -180, 180, 60 do
        local rx, rz = land.getClosestPointOnRoads("roads", seed.x + x, seed.z + z)
        if rx and land.getSurfaceType({x = rx, y = rz}) == land.SurfaceType.ROAD then
          local cell = math.floor(rx / 8) .. ":" .. math.floor(rz / 8)
          if not seen[cell] then
            seen[cell] = true
            local heading, lengthSquared = ZoneCommander._warehouseRoadHeading(rx, rz)
            if heading and lengthSquared > 64 then
              local tx, tz = math.cos(heading), math.sin(heading)
              local straight = true
              for direction = -1, 1, 2 do
                local sx, sz = rx + direction * tx * depotHalfWidth, rz + direction * tz * depotHalfWidth
                local px, pz = land.getClosestPointOnRoads("roads", sx, sz)
                if not px or (sx - px)^2 + (sz - pz)^2 > 9 then straight = false; break end
              end
              if straight then
                for direction = 0, 1 do
                  local angle = (heading + direction * math.pi) % (2 * math.pi)
                  local placement = {x = rx + math.sin(angle) * depotRoadSetback,
                    z = rz - math.cos(angle) * depotRoadSetback, heading = angle}
                  if depotSiteIsClear(airport, placement, layout) then return placement end
                end
              end
            end
          end
        end
      end
    end
  end
end

local function liveCapturedAirbase(record, side)
  return record and (not side or record.side == side) and not record.retiring
    and record.depot:isExist() and record.depot:getLife() > 0
    and record.airport.native:getCoalition() == record.side
end

function Foothold_ctld.GetCapturedAirbase(name, side)
  local record = capturedAirbases[name]
  if not record and name:sub(1, 5) == "CTLD " then
    record = capturedAirbases[name:sub(6)]
  end
  if liveCapturedAirbase(record, side) then return record end
end

function Foothold_ctld:CanBuildInLoadZone(zoneName)
  if AllowCTLDBuildInZone == true then
    local zone = bc:getZoneByName(zoneName)
    if zone then return zone.active and zone.side == self.coalition end
  end
  return Foothold_ctld.GetCapturedAirbase(zoneName, self.coalition) ~= nil
end

function Foothold_ctld.FindCapturedAirbaseAtPoint(point, side)
  local result, closest
  for _, record in pairs(capturedAirbases) do
    local airport = record.airport
    local dx, dz = point.x - airport.center.x, point.z - airport.center.z
    local distance = dx * dx + dz * dz
    if distance <= airport.radiusSquared and (not closest or distance < closest)
      and liveCapturedAirbase(record, side) then
      result, closest = record, distance
    end
  end
  return result
end

local function updateCapturedAirbases()
  if bc._persistenceResetPending then return end
  for name, record in pairs(capturedAirbases) do
    if not record.depot:isExist() or record.depot:getLife() <= 0 then
      local airport, native = record.airport, record.airport.native
      if not record.retiring then
        native:autoCapture(false)
        native:setCoalition(coalition.side.NEUTRAL)
        WarehousePersistence.ClearAirbaseStock(native, airport.authored, record.storage, true)
        bc:unregisterDynamicFarp(record)
        supplyZonesSet[record.zone] = nil
        for index, zoneName in ipairs(supplyZones) do
          if zoneName == record.zone then table.remove(supplyZones, index); break end
        end
        bc._shopSelectorBucketsDirty = true
        bc:requestShopSelectorRefreshForCoalition(record.side, {"warehouse_targets", "capture", "advancecapture", "supplies2"})
        trigger.action.removeMark(airport.captureCircle)
        airport.captureCircle, airport.captureLabel = nil, nil
        record.retiring = true
      end
      if native:getCoalition() == coalition.side.NEUTRAL then
        capturedAirbases[name] = nil
      else
        native:setCoalition(coalition.side.NEUTRAL)
      end
    end
  end
  if not next(capturedAirbases) then Foothold_ctld.UpdateCapturedAirbases = nil end
end

local function recordCapturedAirbase(airport, side, sequence, fromSave, placement, savedStock)
  local ownerCtld = Foothold_ctld
  if side == coalition.side.RED then ownerCtld = Foothold_redCtld end
  if not ownerCtld then return false end
  local storage = STORAGE:FindByName(airport.name)
  if not storage or not placement or not depotSiteIsClear(airport, placement, getDepotLayout(airport)) then return false end
  local depot = coalition.addStaticObject(side == coalition.side.RED and country.id.RUSSIA or country.id.USA, {
    category = "Warehouses", type = ".Ammunition depot", shape_name = "SkladC",
    name = "[CTLD AIRBASE] " .. airport.name .. " " .. sequence,
    x = placement.x, y = placement.z, heading = placement.heading, dead = false,
  })
  if not depot or not depot:isExist() then return false end
  if depot:getCoalition() ~= side then depot:destroy(); return false end
  airport.native:setCoalition(side)
  if airport.native:getCoalition() ~= side then depot:destroy(); return false end
  local label = "CTLD " .. airport.name

  local mooseZone = airport.captureZone
  if not mooseZone then
    mooseZone = ZONE_RADIUS:New(label, {x = airport.center.x, y = airport.center.z}, airport.radius)
    airport.captureZone = mooseZone
  end
  local record = {airport = airport, side = side, sequence = sequence, name = airport.name, zone = label,
    airbaseName = airport.name, baseName = airport.name, active = true,
    nativeId = airport.native:getID(), x = airport.point.x, z = airport.point.z,
    depot = depot, placement = placement, storage = storage, mooseZone = mooseZone,
    supplyStock = savedStock or 1, ctld = ownerCtld, capturedAirbase = true}
  capturedAirbases[airport.name] = record
  bc:registerDynamicFarp(airport.name, nil, side, record)
  WarehousePersistence.RegisterExtraAirbase(airport.name, record)
  bc:prepareFarpWeaponStock(storage, airport.name, fromSave, 50)
  bc:stockCapturedAirbaseAircraft(airport.name, side, storage)
  ownerCtld:AddCTLDZone(label, CTLD.CargoZoneType.LOAD, side == coalition.side.RED and SMOKECOLOR.Red or SMOKECOLOR.Blue, true, false)
  if not supplyZonesSet[label] then
    supplyZones[#supplyZones + 1] = label
    supplyZonesSet[label] = true
  end
  if not fromSave then ownerCtld:RecheckAirbaseCrates(airport) end
  captureSequence = math.max(captureSequence, sequence)
  airport.native:autoCapture(true)
  Foothold_ctld.UpdateCapturedAirbases = updateCapturedAirbases
  bc._shopSelectorBucketsDirty = true
  bc:requestShopSelectorRefreshForCoalition(side, {"warehouse_targets", "capture", "advancecapture", "supplies2"})
  return true
end

function Foothold_ctld.AppendSavedAirbaseRows(data)
  if bc._persistenceResetPending then return data end
  local rows = { data }
  local function append(name, side, sequence, placement, stock, weapons)
    if placement then
      rows[#rows + 1] = string.format("AIRBASE;%s;%d;%d;%.6f;%.6f;%.9f;%d;\n", name, side, sequence,
        placement.x, placement.z, placement.heading, stock or 1)
    else
      rows[#rows + 1] = string.format("AIRBASE;%s;%d;%d;\n", name, side, sequence)
    end
    for key, qty in pairs(weapons or {}) do
      if qty > 0 then rows[#rows + 1] = string.format("AIRBASE_WEAPON;%s;%s;%d;\n", name, key, qty) end
    end
  end
  for name, record in pairs(pendingSavedAirbases or {}) do
    if not capturedAirbases[name] then append(name, record.side, record.sequence, record.placement, record.supplyStock, record.items) end
  end
  for name, record in pairs(capturedAirbases) do
    if liveCapturedAirbase(record) then
      append(name, record.side, record.sequence, record.placement, record.supplyStock)
    end
  end
  return #rows == 1 and data or table.concat(rows)
end

function Foothold_ctld.ReadSavedAirbaseRow(rows, line)
  local name, side, sequence, depot = line:match("^AIRBASE;([^;]+);([12]);(%d+);(.*)$")
  if name then
    side, sequence = tonumber(side), tonumber(sequence)
    local placement, supplyStock
    if depot ~= "" then
      local x, z, heading, stock = depot:match("^([^;]+);([^;]+);([^;]+);(%d+);$")
      if not x then x, z, heading = depot:match("^([^;]+);([^;]+);([^;]+);$") end
      supplyStock = tonumber(stock)
      if supplyStock and supplyStock >= math.huge then return true end
      x, z, heading = tonumber(x), tonumber(z), tonumber(heading)
      if not (x and z and heading and math.abs(x) < math.huge and math.abs(z) < math.huge
        and heading >= 0 and heading < 2 * math.pi) then return true end
      placement = {x = x, z = z, heading = heading}
    end
    if validAirbaseOwner(side) and sequence >= 1 and sequence < math.huge then
      rows[name] = { side = side, sequence = sequence, placement = placement, supplyStock = supplyStock, items = {} }
    end
    return true
  end
  local item, qty
  name, item, qty = line:match("^AIRBASE_WEAPON;([^;]+);([^;]+);(%d+);$")
  if not name and line:sub(1, 13) == "AIRBASE_ITEM;" then
    name, item, qty = line:match("^AIRBASE_ITEM;([^;]+);([^;]+);(%d+);$")
    if not name then return true end
  end
  if name then
    local record = rows[name]
    qty = tonumber(qty)
    if record and qty > 0 and qty < math.huge
      and (item:find("weapons.", 1, true) == 1 or item:match("^%{%d+,%d+,%d+,%d+%}$")) then
      record.items[item] = qty
    end
    return true
  end
  return false
end

local function drawCapturedAirbase(record, existingCircle)
  local airport = record.airport
  local center = airport.center
  local red = record.side == coalition.side.RED
  local outline = {0, 1, 0, 1}
  local fill = red and {1, 0, 0, 0.25} or {0, 0, 1, 0.25}
  if existingCircle then
    trigger.action.setMarkupTypeLine(airport.captureCircle, 2)
    trigger.action.setMarkupColor(airport.captureCircle, outline)
    trigger.action.setMarkupColorFill(airport.captureCircle, fill)
  else
    trigger.action.circleToAll(-1, airport.captureCircle, {x = center.x, y = airport.point.y, z = center.z},
      airport.radius, outline, fill, 2, true)
  end

  local labelColor = red and {0.7, 0, 0, 0.8} or {0, 0, 0.7, 0.8}
  airport.captureLabel = UTILS.GetMarkID()
  record.supplyTextId = airport.captureLabel
  local labelPoint = {x = center.x, y = airport.point.y, z = center.z + airport.radius}
  trigger.action.textToAll(-1, airport.captureLabel, labelPoint, labelColor,
    {0.7, 0.7, 0.7, 0.8}, 18, true, builtFarpSupplyLabel(record))
end

function Foothold_ctld.RestoreStartupAirbases()
  local rows = pendingSavedAirbases
  if not rows then return end
  pendingSavedAirbases = nil
  if bc._persistenceResetPending then return end
  local airports, candidates, legacyWeapons = getCaptureAirports(), {}, {}
  for name, record in pairs(rows) do
    local airport = airports[name]
    if airport and airport.native:getCoalition() == coalition.side.NEUTRAL then
      candidates[#candidates + 1] = { airport = airport, record = record }
    end
  end
  table.sort(candidates, function(a, b)
    if a.record.sequence ~= b.record.sequence then return a.record.sequence > b.record.sequence end
    return a.airport.name < b.airport.name
  end)
  local limit = math.floor(tonumber(MAX_SAVED_AIRBASES) or 3)
  local counts = { [coalition.side.RED] = 0, [coalition.side.BLUE] = 0 }
  for _, entry in ipairs(candidates) do
    local airport, record = entry.airport, entry.record
    local side = record.side
    if (limit <= 0 or counts[side] < limit) and not bc:_restorePointTooFarFromEnemy(airport.point, 80, side)
      and recordCapturedAirbase(airport, side, record.sequence, true, record.placement or findDepotPlacement(airport), record.supplyStock) then
      counts[side] = counts[side] + 1
      legacyWeapons[airport.name] = record.items
      airport.captureCircle = UTILS.GetMarkID()
      drawCapturedAirbase(capturedAirbases[airport.name])
    end
  end
  return legacyWeapons
end

function Foothold_ctld.RestoreSavedAirbaseRows(rows)
  if next(rows) and not bc._persistenceResetPending then pendingSavedAirbases = rows end
end

local captureSeconds = 120

local function settledKitIsLive(kit, sampledCrate)
    if kit.invalid or kit.settledCount ~= #kit.crates then return false end
    for _, crate in ipairs(kit.crates) do
        local settled = crate.airbaseSettledPoint
        if not settled then return false end
        if crate ~= sampledCrate then
            local static = crate.static
            if not static:IsAlive() then return false end
            local point = static:GetVec3()
            if not point then return false end
            local dx, dy, dz = point.x - settled.x, point.y - settled.y, point.z - settled.z
            if dx * dx + dy * dy + dz * dz > 0.25 then return false end
        end
    end
    return true
end

local function renderCaptureProgress(pending, time)
    local percent = math.min(100, math.floor(100 * (time - pending.startedAt) / captureSeconds))
    if percent == pending.percent then return end
    pending.percent = percent
    local translation = FH_L10N or FootholdLocalization
    local label = pending.airport.name .. "\n " .. translation:Format("ZONE_CAPTURE_PROGRESS", percent)
    if percent == 0 then
        local center = pending.airport.center
        local point = { x = center.x, y = pending.airport.point.y, z = center.z + pending.airport.radius }
        trigger.action.textToAll(-1, pending.label, point, {0.15, 0.15, 0.15, 1}, {1, 1, 1, 0.7}, 17, true, label)
    else
        trigger.action.setMarkupText(pending.label, label)
    end
end

local function updateCaptureProgress(pending, time)
    if pending.airport.pendingCapture ~= pending then return end
    if bc._persistenceResetPending or pending.airport.native:getCoalition() ~= coalition.side.NEUTRAL
        or (time >= pending.endsAt and not settledKitIsLive(pending.kit)) then
        pending.kit.cancelCapture()
        return
    end
    if time < pending.endsAt then
        renderCaptureProgress(pending, time)
        return math.min(time + 1, pending.endsAt)
    end

    local airport = pending.airport
    if not recordCapturedAirbase(airport, pending.side, captureSequence + 1, false, pending.placement) then
        pending.kit.cancelCapture()
        env.info("[Airbase capture] Depot or ownership change rejected for " .. airport.name)
        return
    end

    airport.pendingCapture = nil
    pending.kit.cancelCapture = nil
    airport.captureCircle = pending.circle
    Foothold_ctld.ConsumeAirbaseCaptureKit(pending.kit)

    trigger.action.removeMark(pending.label)
    drawCapturedAirbase(capturedAirbases[airport.name], true)
    local sideName = L10N:Get(pending.side == coalition.side.BLUE and "ZONE_SIDE_BLUE" or "ZONE_SIDE_RED")
    trigger.action.outTextForCoalition(pending.side, L10N:Format("ZONE_CAPTURED_BY", airport.name, sideName), 20)
    Foothold_ctld._awardAirbaseCaptureKit(pending)
end

function Foothold_ctld.SettleActivationKit(kit, delivery, static)
  local zone = bc:getZoneOfPoint(delivery.airbaseSettledPoint)
  if bc._persistenceResetPending or not zone or not zone._activationStores or zone.side ~= kit.side
    or delivery.pickupZone == zone.zone or not AirbaseActivation.applies(zone) then
    if delivery.groupId then
      trigger.action.outTextForGroup(delivery.groupId, getFootholdLocalization():GetForGroup(delivery.groupId, "CTLD_SPAWN_KIT_WRONG_BASE"), 10)
    end
    return
  end
  -- A partial delivery belongs to this particular capture, even if the same side recaptures it later.
  delivery.activationStores = zone._activationStores
  local count = 0
  for _, piece in ipairs(kit.crates) do
    if piece.activationStores == zone._activationStores and piece.airbaseSettledPoint then count = count + 1 end
  end
  if count < #kit.crates then
    if delivery.groupId then
      trigger.action.outTextForGroup(delivery.groupId, getFootholdLocalization():FormatForGroup(delivery.groupId, "CTLD_SPAWN_KIT_PROGRESS", zone.zone, count, #kit.crates), 10)
    end
    return
  end
  if not settledKitIsLive(kit, delivery.static == static and delivery or nil) then return end
  Foothold_ctld.ConsumeAirbaseCaptureKit(kit)
  AirbaseActivation.activate(zone)
end

local function startAirbaseCaptureKit(kit, delivery, sampledStatic)
    -- The triggering crate was checked by the same synchronous settle callback.
    local sampledCrate = sampledStatic and delivery.static == sampledStatic and delivery or nil
    if bc._persistenceResetPending or kit.cancelCapture or not validAirbaseOwner(kit.side) or not settledKitIsLive(kit, sampledCrate) then return false end

    -- Rank overlapping airfields by the center of the whole kit, independent of crate order.
    local kitX, kitZ = 0, 0
    for _, crate in ipairs(kit.crates) do
        local point = crate.airbaseSettledPoint
        if bc:getZoneOfPoint(point) then return false end
        kitX, kitZ = kitX + point.x, kitZ + point.z
    end
    kitX, kitZ = kitX / #kit.crates, kitZ / #kit.crates

    local closest, bestDistance
    for _, airport in pairs(getCaptureAirports()) do
        if not airport.pendingCapture then
            local dx, dz = kitX - airport.center.x, kitZ - airport.center.z
            local distance = dx * dx + dz * dz
            if distance <= airport.radiusSquared
                and (not closest or distance < bestDistance or (distance == bestDistance and airport.name < closest.name)) then
                local inside = true
                for _, crate in ipairs(kit.crates) do
                    local point = crate.airbaseSettledPoint
                    local dx, dz = point.x - airport.center.x, point.z - airport.center.z
                    if dx * dx + dz * dz > airport.radiusSquared then
                        inside = false
                        break
                    end
                end
                if inside and airport.native:getCoalition() == coalition.side.NEUTRAL then
                    closest, bestDistance = airport, distance
                end
            end
        end
    end
    if not closest then return false end
    local placement = findDepotPlacement(closest)
    if not placement then
        env.info("[Airbase capture] No clear depot site at " .. closest.name)
        return false
    end

    local now = timer.getTime()
    local pending = {
        airport = closest, kit = kit, side = kit.side, placement = placement,
        playerName = delivery.playerName, groupId = delivery.groupId, unitName = delivery.unitName,
        startedAt = now, endsAt = now + captureSeconds,
        circle = UTILS.GetMarkID(), label = UTILS.GetMarkID(),
    }
    closest.pendingCapture = pending
    kit.cancelCapture = function()
        if closest.pendingCapture ~= pending then return end
        closest.pendingCapture = nil
        kit.cancelCapture = nil
        trigger.action.removeMark(pending.circle)
        trigger.action.removeMark(pending.label)
    end

    local center = { x = closest.center.x, y = closest.point.y, z = closest.center.z }
    trigger.action.circleToAll(-1, pending.circle, center, closest.radius, {0.6, 0.6, 0.6, 0.9}, {0.6, 0.6, 0.6, 0.2}, 1)
    renderCaptureProgress(pending, now)
    timer.scheduleFunction(updateCaptureProgress, pending, now + 1)
    trigger.action.outTextForCoalition(pending.side, L10N:Format("ZONE_CAPTURE_STARTED_FRIENDLY", closest.name), 15)
    return true
end

function Foothold_ctld.RegisterAirbaseCaptureKit(ctld, items)
  local name = items[1]:GetName()
  local activation = name == "Airbase Activation Kit"
  if activation and not AirbaseActivation.enabled() then return end
  if not activation and name ~= "Airbase capture" then return end

  local needed = items[1]:GetCratesNeeded()
  for offset = 1, #items - needed + 1, needed do
    local kit = { side = ctld.coalition, ctld = ctld, crates = {}, settledCount = 0, activation = activation }
    local seen = {}
    for index = offset, offset + needed - 1 do
      local cargo = items[index]
      local static = cargo:GetPositionable()
      if cargo:GetName() ~= name or seen[cargo] or cargo._airbaseCaptureEntry or not static or not static:IsAlive() then break end
      seen[cargo] = true
      local entry = BuildTrackedZoneSupplyEntry(cargo, static, nil, nil, nil, nil, nil, name, "airbase")
      if activation then
        local source = bc:getZoneOfPoint(entry._lastVec3)
        entry.pickupZone = source and source.zone
      end
      entry._isC130 = cargo.TypeNames["C-130J-30"] ~= nil
      entry.airbaseKit = kit
      kit.crates[#kit.crates + 1] = entry
    end
    if #kit.crates == needed then
      for _, entry in ipairs(kit.crates) do
        entry.cargo._airbaseCaptureEntry = entry
        zoneSupplyCrates[entry.cargo] = entry
      end
    end
  end
end

function Foothold_ctld.ClearAirbaseCaptureCrate(entry)
  if not entry.airbaseSettledPoint then return end
  entry.airbaseSettledPoint = nil
  entry.activationStores = nil
  local kit = entry.airbaseKit
  kit.settledCount = kit.settledCount - 1
  if kit.cancelCapture then kit.cancelCapture() end
end

function Foothold_ctld.AttachAirbaseCaptureCrate(entry, unit, unitId, playerName)
  if entry.attached and not entry.detached and entry.airbaseUnitId == unitId and entry.playerName == playerName then return end
  Foothold_ctld.ClearAirbaseCaptureCrate(entry)
  entry.airbaseOffsets = nil
  entry._unitObj = unit
  entry.airbaseUnitId = unitId
  entry._unitDim = ZONE_SUPPLY_AIRCRAFT_DIMENSIONS[unit:getTypeName()]
  local group = unit:getGroup()
  entry.groupName = group:getName()
  if not entry._isC130 then
    entry._zoneSupplyCarrierId = unitId
    entry.wasAirborne = true
    entry._airdropSlingProbe = nil
    Foothold_ctld.SupplyCargo.WatchCarrier(entry, entry.static, unit)
  elseif not entry.airbaseKit.activation then
    entry._careerAirdropped = nil
  end
  entry.unitName = unit:getName()
  entry.playerName = playerName
  entry.groupId = group:getID()
  entry.attached, entry.detached = true, false
  entry._wasUnloaded, entry._landAglConfirm = false, nil
end

local function sampleAirbaseCaptureCarrier(samples, unit, unitId, knownAlive)
  local sample = samples[unitId]
  if sample == nil then
    sample = (knownAlive or unit:isExist()) and { unit = unit, id = unitId, point = unit:getPoint() } or false
    samples[unitId] = sample
  end
  return sample
end

function Foothold_ctld.SettleAirbaseCaptureCrate(entry, static, point, agl)
  if entry.airbaseSettledPoint then return end
  local kit = entry.airbaseKit
  local maxAgl
  if entry._careerAirdropped == true and entry._isC130 and entry.detached and not kit.activation then
    -- A dropped container can rest above terrain. Keep both stable height checks.
    maxAgl = 3
  end
  if not confirmC130CargoOnGround(entry, agl, maxAgl) then return end
  entry._wasUnloaded = true
  entry.static = static
  entry.airbaseSettledPoint = point
  kit.settledCount = kit.settledCount + 1
  if kit.activation then
    Foothold_ctld.SettleActivationKit(kit, entry, static)
  elseif kit.settledCount == #kit.crates then
    startAirbaseCaptureKit(kit, entry, static)
  end
  if not entry._isC130 then
    entry.attached, entry.detached = false, true
    entry.unitName, entry._unitObj, entry._unitDim = nil, nil, nil
    entry._zoneSupplyCarrierWatch, entry._zoneSupplyCarrierId = nil, nil
  end
  return true
end

function Foothold_ctld.ObserveAirbaseCaptureCrate(entry, key, static, point, moved, carriers, samples)
  if moved then
    Foothold_ctld.ClearAirbaseCaptureCrate(entry)
    entry._wasUnloaded = false
  end
  if entry.attached and not entry.detached then
    local unit = entry._unitObj
    local sample = sampleAirbaseCaptureCarrier(samples, unit, entry.airbaseUnitId)
    if sample then
      if sample.inAir == nil then sample.inAir = unit:inAir() end
      UpdateC130AttachDetachState(entry, key, point, unit, entry._unitDim, sample)
      if entry.detached and not entry.airbaseKit.activation then entry._careerAirdropped = sample.inAir end
    else
      entry.detached = true
    end
  end

  if carriers then
    local prior = entry.airbaseOffsets
    local offsets, winner, ambiguous = {}, nil, false
    local dimension = ZONE_SUPPLY_AIRCRAFT_DIMENSIONS["C-130J-30"]
    local attachDistanceSquared = dimension.attach * dimension.attach
    for unitId, sample in pairs(carriers) do
      if sample.side == entry.airbaseKit.side then
        local dx, dy, dz = point.x - sample.point.x, point.y - sample.point.y, point.z - sample.point.z
        if dx * dx + dy * dy + dz * dz <= attachDistanceSquared then
          offsets[unitId] = { x = dx, y = dy, z = dz, playerName = sample.playerName }
          local earlier = prior and prior[unitId]
          if earlier and earlier.playerName == sample.playerName then
            local x, y, z = dx - earlier.x, dy - earlier.y, dz - earlier.z
            if x * x + y * y + z * z <= 1 then
              if winner then ambiguous = true else winner = sample end
            end
          end
        end
      end
    end
    entry.airbaseOffsets = next(offsets) and offsets or nil
    if winner and not ambiguous then
      Foothold_ctld.AttachAirbaseCaptureCrate(entry, winner.unit, winner.id, winner.playerName)
    end
  end

  if entry._wasUnloaded then return end
  if not entry.detached or moved then
    entry._landAglConfirm = nil
    return
  end
  local agl = point.y - land.getHeight({ x = point.x, y = point.z })
  return Foothold_ctld.SettleAirbaseCaptureCrate(entry, static, point, agl)
end

-- Count each delivery at its actual airfield after the whole tracker pass.
function Foothold_ctld.SendAirbaseCaptureReceipts(receipts)
  for kit, landed in pairs(receipts) do
    if not kit.invalid and not kit.activation then
      local fields = {}
      for _, crate in ipairs(kit.crates) do
        local point = crate.airbaseSettledPoint
        if point and not bc:getZoneOfPoint(point) then
          local closest, best
          for _, airport in pairs(getCaptureAirports()) do
            local dx, dz = point.x - airport.center.x, point.z - airport.center.z
            local distance = dx * dx + dz * dz
            if distance <= airport.radiusSquared and airport.native:getCoalition() == coalition.side.NEUTRAL then
              if airport.pendingCapture and airport.pendingCapture.kit == kit then
                closest = airport
                break
              end
              if not closest or distance < best or (distance == best and airport.name < closest.name) then
                closest, best = airport, distance
              end
            end
          end
          if closest then
            local receipt = fields[closest] or { count = 0, crews = {} }
            fields[closest] = receipt
            receipt.count = receipt.count + 1
            if landed[crate] then receipt.crews[crate.groupId] = crate end
          end
        end
      end
      for airport, receipt in pairs(fields) do
        for id, crate in pairs(receipt.crews) do
          local group = resolveZoneSupplyGroup(crate.groupName)
          if group and group:GetID() == id then
            messageCtldToGroup(group, "CTLD_AIRBASE_CAPTURE_PROGRESS", 10, airport.name, receipt.count, #kit.crates)
          end
        end
      end
    end
  end
end

function Foothold_ctld.ConsumeAirbaseCaptureKit(kit)
  removeTrackedZoneSupply(kit.crates[1].cargo, true)
end

function Foothold_ctld.PickUpAirbaseCaptureCrate(ctld, cargo, unit, entry, carrierUnit)
  entry = entry or cargo._airbaseCaptureEntry
  if not entry then return false end
  if entry.airbaseKit.side == ctld.coalition and cargo:UnitCanCarry(unit) then
    local native = carrierUnit
    if native == nil then native = unit:GetDCSObject() end
    if native and native:getCoalition() == ctld.coalition then
      local playerName = native:getPlayerName()
      if playerName then Foothold_ctld.AttachAirbaseCaptureCrate(entry, native, native:getID(), playerName) end
    end
  end
  return true
end

local function nextZoneSupplyEntryForCarrier(c130Only, previousKey)
  local key, entry = next(zoneSupplyCrates, previousKey)
  while entry and (entry._isC130 == true) ~= c130Only do
    key, entry = next(zoneSupplyCrates, key)
  end
  return key, entry
end

local function getGroundCrewSupplyCarriers(side, carriers)
  carriers = carriers or {}
  local players = coalition.getPlayers(side)
  for _, unit in ipairs(players) do
    local isHelo = unit:getCategoryEx() == Unit.Category.HELICOPTER
    local planeType = not isHelo and unit:getTypeName()
    if isHelo or planeType == "C-130J-30" or (side == coalition.side.BLUE and planeType == "C-17A_GM") then
      for _, object in ipairs(unit:getCargosOnBoard() or {}) do
        local id = StaticObject.getID(object)
        if id then carriers[id] = unit end
      end
    end
  end
  return carriers, players
end
Foothold_ctld.SupplyCargo.GroundCrewCarriers = getGroundCrewSupplyCarriers

do
local function findAirdropSlingCarrier(players, point, aircraftDimensions, allowSwing)
  local carrier, dimensions
  for _, unit in ipairs(players) do
    local dim = aircraftDimensions[unit:getTypeName()]
    if dim and dim.ropelength > 0 and unit:inAir() then
      local position = unit:getPoint()
      local dx, dy, dz = position.x - point.x, position.y - point.y, position.z - point.z
      local horizontal = dx * dx + dz * dz
      local lateralLimit = allowSwing and math.max(dy, dim.width) or dim.width
      if dy > 2 and horizontal <= lateralLimit * lateralLimit and horizontal + dy * dy <= dim.ropelength * dim.ropelength then
        if carrier then return end
        carrier, dimensions = unit, dim
      end
    end
  end
  return carrier, dimensions
end

local function checkAirdropSlingPickup(state, now)
  local entry, native, carrier = state.entry, state.native, state.carrier
  if state.entries[state.key] ~= entry or entry._airdropSlingProbe ~= state then return end
  if entry.unitName or not native:isExist() or not carrier:isExist() or not carrier:inAir() or now >= state.expires then
    entry._airdropSlingProbe = nil
    return
  end

  local point, helicopter = native:getPoint(), carrier:getPoint()
  local bounds = state.dimensions
  local dx, dy, dz = helicopter.x - point.x, helicopter.y - point.y, helicopter.z - point.z
  local horizontal = dx * dx + dz * dz
  local lateralLimit = math.max(dy, bounds.width)
  if point.y - state.groundY > ZONE_SUPPLY_AGL_THRESHOLD and dy > 2
    and horizontal <= lateralLimit * lateralLimit and horizontal + dy * dy <= bounds.ropelength * bounds.ropelength
  then
    state.matches = state.matches + 1
    if state.matches >= 2 then
      entry._airdropSlingProbe = nil
      local nativeCarriers, players = getGroundCrewSupplyCarriers(state.owner.coalition)
      if nativeCarriers[native:getID()] then return end
      local current = findAirdropSlingCarrier(players, point, state.aircraftDimensions, true)
      if current ~= carrier or carrier:getPlayerName() ~= state.player then return end
      local unit = UNIT:Find(carrier)
      state.owner:OnAfterCratesPickedUp(nil, nil, nil, unit:GetGroup(), unit, entry.cargo)
      entry._lastVec3 = point
      local watch = entry._zoneSupplyCarrierWatch
      if watch and watch.staticId == native.id_ then watch.sling = native end
      if state.onPickup then state.onPickup(entry, state.static, native) end
      return
    end
  else
    state.matches = 0
    local parkedX, parkedZ = helicopter.x - state.parkedX, helicopter.z - state.parkedZ
    if parkedX * parkedX + parkedZ * parkedZ > bounds.ropelength * bounds.ropelength then
      entry._airdropSlingProbe = nil
      return
    end
  end
  return now + 0.2
end

function Foothold_ctld.SupplyCargo.WatchSlingPickup(owner, entries, key, entry, static, point, ground, players, aircraftDimensions, now, onPickup)
  local carrier, dimensions = findAirdropSlingCarrier(players, point, aircraftDimensions, point.y - ground > ZONE_SUPPLY_AGL_THRESHOLD)
  if not carrier then return end
  local native = static:GetDCSObject()
  if not native or not native:isExist() then return end
  local state = {
    owner = owner, entries = entries, aircraftDimensions = aircraftDimensions, onPickup = onPickup,
    key = key, entry = entry, static = static, native = native, carrier = carrier, dimensions = dimensions,
    player = carrier:getPlayerName(), parkedX = point.x, parkedZ = point.z, groundY = ground,
    matches = 0, expires = now + 30,
  }
  entry._airdropSlingProbe = state
  timer.scheduleFunction(checkAirdropSlingPickup, state, now + 0.2)
end

local function clearBlueAirdropLandingState(entry, static, native)
  if entry.landedAt then ClearZoneSupplyLandingState(entry, static) end
end

function Foothold_ctld:_watchAirdropSlingPickup(key, entry, static, point, ground, players, now)
  Foothold_ctld.SupplyCargo.WatchSlingPickup(self, zoneSupplyCrates, key, entry, static, point, ground, players,
    ZONE_SUPPLY_AIRCRAFT_DIMENSIONS, now, clearBlueAirdropLandingState)
end
end

function Foothold_ctld.SupplyCargo.CanReturnUntouchedStock(entry, isOnboard)
  if not entry.pickupZone or entry.wasAirborne or entry._wasUnloaded or isOnboard(entry) then return false end
  if entry.deliveryType == "zone" then
    return entry._zoneSupplySourceConsumed and entry._zoneSupplySourceZone == entry.pickupZone
  end
  return entry.deliveryType == "warehouse" and WarehouseLogistics and entry.warehouseMeta and not entry.cargo._warehouseSettlementStatus
end

function Foothold_ctld.SupplyCargo.QueueOriginReturn(static, side, returnStock)
  local key = getZoneSupplyStaticKey(static)
  if not key or zoneSupplyPendingRemoval[key] then return end
  zoneSupplyEnqueueRemoval(static, ZONE_SUPPLY_NOZONE_TTL, returnStock)
  zoneSupplyPendingRemoval[key].returnSide = side
  return key
end

function Foothold_ctld.SupplyCargo.CancelOriginReturn(key)
  zoneSupplyPendingRemoval[key] = nil
end

function Foothold_ctld:QueueAbandonedOriginStock(groupId)
  for key, entry in pairs(zoneSupplyCrates) do
    if entry.groupId == groupId and not entry._uncollectedReturn and Foothold_ctld.SupplyCargo.CanReturnUntouchedStock(entry, isTrackedZoneSupplyOnboard) then
      local static = entry.static
      if static and static:IsAlive() then
        local staticId = static:GetID()
        local removalKey = getZoneSupplyStaticKey(static)
        if removalKey and not zoneSupplyPendingRemoval[removalKey] then
          entry._uncollectedReturn = true
          Foothold_ctld.SupplyCargo.QueueOriginReturn(static, self.coalition, function(carriers)
            entry._uncollectedReturn = nil
            if zoneSupplyCrates[key] ~= entry or not static:IsAlive() or not Foothold_ctld.SupplyCargo.CanReturnUntouchedStock(entry, isTrackedZoneSupplyOnboard) then return carriers end

            -- A native pickup can happen after the tracker last checked the crate.
            carriers = carriers or getGroundCrewSupplyCarriers(self.coalition)
            local carrier = carriers[staticId]
            if carrier then
              local unit = UNIT:Find(carrier)
              self:OnAfterCratesPickedUp(nil, nil, nil, unit:GetGroup(), unit, entry.cargo)
            else
              local point = static:GetVec3()
              local zone = point and Foothold_ctld.FindSupplyZoneOrFarp(point)
              if zone and zone.zone == entry.pickupZone
                and (not entry._lastVec3 or not Foothold_ctld.SupplyCargo.MovedSince(entry._lastVec3, point))
                and point.y - land.getHeight({x=point.x,y=point.z}) <= ZONE_SUPPLY_AGL_THRESHOLD then
                zoneSupplyApplyOne(key, true)
              end
            end
            return carriers
          end)
        end
      end
    end
  end
end

-- Ground Crew loads can be absent from CTLD's virtual manifest. Only the departing
-- aircraft's native inventory identifies which physical crates were still aboard.
do (function()
  if GlobalSettings.pvpEnabled == true then return end
  -- MOOSE's stock count also destroys incomplete sets. Keep recovering types
  -- out of that cleanup and reserve their stock until recovery or expiry.
  local settling = {}
  local recovering = setmetatable({}, { __mode = "k" })
  local countStock = Foothold_ctld._CountStockPlusInHeloPlusAliveGroups
  function Foothold_ctld:_CountStockPlusInHeloPlusAliveGroups(...)
    local settlingBatch = next(settling)
    if not next(recovering) and not settlingBatch then return countStock(self, ...) end
    local held = {}
    local crates = self.Spawned_Cargo
    for _, cargo in ipairs(crates) do
      local id = recovering[cargo]
      local static = (id or settlingBatch) and cargo:GetPositionable()
      if id then
        local native = static and static:GetDCSObject()
        if native and native.id_ == id and native:isExist() then
          held[cargo:GetName()] = 0
        else
          recovering[cargo] = nil
        end
      elseif static and cargo:GetType() ~= CTLD_CARGO.Enum.STATIC then
        for batch in pairs(settling) do
          if batch.ctld == self and batch.names[static.StaticName] then held[cargo:GetName()] = 0 end
        end
      end
    end
    if not next(held) then return countStock(self, ...) end

    local ordinary = {}
    for _, cargo in ipairs(crates) do
      local name = cargo:GetName()
      if held[name] then
        local static = cargo:GetPositionable()
        if static and static:IsAlive() then held[name] = held[name] + 1 end
      else
        ordinary[#ordinary + 1] = cargo
      end
    end
    local before = #ordinary
    local counts = countStock(setmetatable({ Spawned_Cargo = ordinary }, { __index = self }), ...)
    if #ordinary < before then
      -- Mirror only the removals MOOSE made to the other types, preserving order.
      local j = #ordinary
      for i = #crates, 1, -1 do
        if not held[crates[i]:GetName()] then
          if crates[i] == ordinary[j] then j = j - 1 else table.remove(crates, i) end
        end
      end
    end
    for name, amount in pairs(held) do
      local row = counts[name]
      if row then
        row.CratesInfield = amount / math.max(1, self:_FindCratesCargoObject(name):GetCratesNeeded())
        row.Sum = row.Stock + row.Infield + math.ceil(row.Inhelo + row.CratesInfield)
      end
    end
    return counts
  end

  local function queueLostBuildCrate(ctld, cargo, static, native)
    -- Recovered Ground Crew loads can still be invisible to the stock count.
    if cargo:GetCratesNeeded() > 1 then recovering[cargo] = native.id_ end
    local point = native:getPoint()
    if not point then return end
    local id, key = native.id_, native:getID()
    local pending = zoneSupplyPendingRemoval[key]
    if pending and pending.lostBuild == cargo and pending.nativeId == id then
      pending.point, pending.due = point, timer.getTime() + ZONE_SUPPLY_NOZONE_TTL
      return
    end

    local queued = Foothold_ctld.SupplyCargo.QueueOriginReturn(static, ctld.coalition, function(carriers)
      local current = static:GetDCSObject()
      if not current or current.id_ ~= id or cargo:GetPositionable() ~= static then return carriers end
      if current:isExist() then
        local pos = current:getPoint()
        if not pos or Foothold_ctld.SupplyCargo.MovedSince(pending.point, pos) then return carriers end
        carriers = carriers or getGroundCrewSupplyCarriers(ctld.coalition)
        if carriers[key] then return carriers end
      end
      for i = #ctld.Spawned_Cargo, 1, -1 do
        if ctld.Spawned_Cargo[i] == cargo then
          recovering[cargo] = nil
          current:destroy()
          table.remove(ctld.Spawned_Cargo, i)
          break
        end
      end
      return carriers
    end)
    if queued then
      pending = zoneSupplyPendingRemoval[queued]
      pending.lostBuild, pending.nativeId, pending.point = cargo, id, point
    end
  end

  local function failLostC130Build(cargo)
    -- Let the next auto-build pass retire the set and send its existing failure notice.
    local entry = c130AutoBuildCrates[cargo:GetID()]
    if not entry or entry.cargo ~= cargo then return end
    local set = c130AutoBuildSets[entry.setId]
    if set and not set.completed and not set.handoffStarted then set.failed = true end
  end

  local function checkLostCargo(batch)
    settling[batch] = nil
    local ctld, carrierGone = batch.ctld, batch.fromTakeoff or not batch.unit:isExist()
    local debrisPoint, carriers, farps
    local pieces = {}
    for i = #ctld.Spawned_Cargo, 1, -1 do
      local cargo = ctld.Spawned_Cargo[i]
      local static = cargo:GetPositionable()
      if static and (batch.unnamed or batch.names[static.StaticName]) then
        local native = static:GetDCSObject()
        local kind = cargo:GetType()
        local build = kind == CTLD_CARGO.Enum.FOB or kind == CTLD_CARGO.Enum.VEHICLE
          or kind == CTLD_CARGO.Enum.CRATE or kind == CTLD_CARGO.Enum.REPAIR
        local expected = batch.names[static.StaticName]
        local physicalBuild = build and not cargo._paidTransferPiece and not cargo._specialDeliveryPiece
        -- A takeoff snapshot only fills the gap for build crates. Supplies have their own tracker.
        if not batch.fromTakeoff or (physicalBuild and expected and not cargo._airbaseCaptureEntry) then
          local piece
          if not native and expected and carrierGone and kind ~= CTLD_CARGO.Enum.STATIC then
            -- DCS can remove a destroyed build crate before the delayed check.
            piece = { remove = true, build = physicalBuild }
            batch.ids[expected] = nil
          elseif native and batch.ids[native.id_] and (not expected or native.id_ == expected)
            and not cargo._paidTransferPiece and not cargo._specialDeliveryPiece then
            if build or WAREHOUSE_SUPPLY_TYPES[cargo:GetName()] or isZoneSupplyCargoItem(cargo) then
              batch.ids[native.id_] = nil
              local exists = native:isExist()
              local life = exists and native:getLife()
              local dead = not exists or (life and life <= 0)
              local transferred
              if not dead and build and carrierGone and batch.helicopter then
                carriers = carriers or getGroundCrewSupplyCarriers(ctld.coalition)
                transferred = carriers[native:getID()]
              end
              if not transferred then
                local damagedBuild = build and carrierGone and life and static.Life0 and life < static.Life0
                if dead or (build and carrierGone) then
                  piece = { native = native, static = static, build = build, remove = dead or damagedBuild }
                end
              end
            end
          end
          if piece then
            piece.index, piece.cargo = i, cargo
            pieces[#pieces + 1] = piece
            if carrierGone and batch.helicopter and piece.build and cargo.Subcategory == "FARP" then
              local recipe = cargo:GetName()
              farps = farps or {}
              local set = farps[recipe]
              if not set then
                set = { count = 0, required = cargo:GetCratesNeeded() }
                farps[recipe] = set
              end
              set.count = set.count + 1
              if piece.remove then set.broken = true end
              piece.farp = set
            end
          end
          if not next(batch.ids) then break end
        end
      end
    end

    -- Only a complete, matching set aboard this helicopter proves that a piece was lost.
    -- Apply the decisions in descending index order, without another stock scan.
    for _, piece in ipairs(pieces) do
      local set = piece.farp
      if piece.remove or (set and set.broken and set.count == set.required) then
        if piece.native then piece.native:destroy() end
        table.remove(ctld.Spawned_Cargo, piece.index)
        if piece.build then failLostC130Build(piece.cargo) end
        if piece.native or piece.build then debrisPoint = batch.groundPoint end
      else
        queueLostBuildCrate(ctld, piece.cargo, piece.static, piece.native)
      end
    end
    if debrisPoint and carrierGone then
      samMergeRemoveJunkAtCoordinate(COORDINATE:NewFromVec3(debrisPoint), 100, batch.fromTakeoff and 12 or nil)
    end
  end

  -- A crash can invalidate the aircraft before UnitLost. Retain the native identities
  -- for this flight only. A readable inventory at departure always supersedes them.
  local flights = {}
  local function onboardBatch(ctld, unit, helicopter)
    local aboard = unit:getCargosOnBoard()
    if not aboard or #aboard == 0 then return end
    local batch = { ctld = ctld, unit = unit, ids = {}, names = {}, helicopter = helicopter }
    for _, object in ipairs(aboard) do
      if object.id_ then
        local name = StaticObject.getName(object)
        if name then batch.names[name] = object.id_ else batch.unnamed = true end
        batch.ids[object.id_] = true
      end
    end
    if next(batch.ids) then return batch end
  end

  local handleEvent = Foothold_ctld._EventHandler
  function Foothold_ctld:_EventHandler(event)
    local id, name = event.id, event.IniUnitName
    if id == EVENTS.Land or id == EVENTS.PlayerEnterUnit or id == EVENTS.PlayerEnterAircraft then
      if name then flights[name] = nil end
    elseif id == EVENTS.Takeoff and self.CtldUnits[name] and event.IniCategory == Unit.Category.HELICOPTER then
      local caps, unit = self.UnitTypeCapabilities[event.IniTypeName], event.IniDCSUnit
      if caps and caps.crates and unit and unit:isExist() then
        flights[name] = onboardBatch(self, unit, true)
      end
    end
    if (id ~= EVENTS.PlayerLeaveUnit and id ~= EVENTS.UnitLost) or not self.CtldUnits[name] then
      return handleEvent(self, event)
    end
    -- CTLD consumes the slot registration here, so a second loss event cannot queue it again.
    local result = handleEvent(self, event)
    local unit, batch = event.IniDCSUnit, flights[name]
    flights[name] = nil
    if unit and unit:isExist() then
      local caps = self.UnitTypeCapabilities[event.IniTypeName]
      if not (caps and caps.crates) and not self:CanUnitTypeCarryZoneSupplies(event.IniTypeName) then return result end
      batch = onboardBatch(self, unit, event.IniCategory == Unit.Category.HELICOPTER)
      if not batch then return result end
      if not unit:inAir() then batch.groundPoint = unit:getPoint() end
    else
      if not batch or not unit or batch.unit.id_ ~= unit.id_ then return result end
      batch.fromTakeoff = true
      -- A crate can outlive the aircraft by a fraction of a second. Save its impact
      -- point now, never the takeoff position, before the delayed lookup goes stale.
      for staticName, cargoId in pairs(batch.names) do
        local object = StaticObject.getByName(staticName)
        if object and object.id_ == cargoId and object:isExist() then
          batch.groundPoint = object:getPoint()
          break
        end
      end
    end
    settling[batch] = true
    timer.scheduleFunction(checkLostCargo, batch, timer.getTime() + 1)
    return result
  end
end)() end

-- Transfer paid zone upgrades using the ordinary zone-supply cargo tracker.
do (function()
  local T = {active={}, kits={}}
  Foothold_ctld.upgradeTransfers = T
  Foothold_ctld.skipSavedCrates = Foothold_ctld.skipSavedCrates or {}
  local single = {count=1}
  local mediumSite = {count=4, heavy=true}
  local largeSite = {count=8, heavy=true}
  local armor = {count=4, armor=true}
  local artillery = {count=4}
  -- The shop ID stays the same when a map substitutes an era-specific group.
  local redPacking = {
    rzsa2=mediumSite, rzsa3=mediumSite, rzsa6=mediumSite, rzsa11=largeSite,
    rzsa10=largeSite, rzarm1=armor, rzarm2=armor, rzarm3=armor, rzarty=artillery,
  }
  local function addKit(template, label, packing, shopId)
    local name = (template == "Blue SAM PATRIOT" and "PATRIOT" or label) .. " upgrade transfer"
    T.kits[template] = {name=name, label=label, count=packing.count, heavy=packing.heavy, armor=packing.armor, shopId=shopId}
    Foothold_ctld.skipSavedCrates[name] = true
  end
  addKit("Blue SAM HAWK", "HAWK", mediumSite, "zhawk")
  addKit("Blue SAM PATRIOT", "Patriot", largeSite, "zpat")
  addKit("Blue SAM NASAMS", "NASAMS", mediumSite, "zsam")
  for id,item in pairs(bc.shopItems) do
    if item.upgradeTemplate and item.upgradeLabel and not T.kits[item.upgradeTemplate] then
      addKit(item.upgradeTemplate, item.upgradeLabel, redPacking[id] or single, id)
    end
  end
  for _,era in ipairs({"Modern", "Coldwar", "Vietnam"}) do
    addKit("Blue Armor " .. era, "Armor", armor, "zarm")
  end
  addKit("blueInfantry", "Infantry", single, "zinf")
  addKit("HiMars", "HIMARS", artillery, "zhimars")

  local function canCarry(kit, unitType, ctld)
    return unitType == "C-130J-30" or (kit.heavy and ctld == Foothold_ctld and ctld.C130JTypes[unitType]) or
      (not kit.heavy and ctld:CanUnitTypeCarryZoneSupplies(unitType))
  end

  function T.canCarryEntry(entry,unitType)
    local run=entry.transferRun
    return (GlobalSettings.pvpEnabled~=true or run.source.side==run.order.side or run.order.pieces[entry.transferIndex].zone~=run.source.zone)
      and canCarry(run.kit,unitType,run.ctld)
  end

  function T.register(run,i)
    local ref=run.objects[i]
    local entry=BuildTrackedZoneSupplyEntry(ref.cargo,ref.static,run.source.zone,nil,nil,nil,nil,
      ref.cargo:GetName(),run.specialDelivery and "specialDelivery" or "transfer")
    entry._isC130=run.order.carrierType==nil or Foothold_ctld.C130JTypes[run.order.carrierType]==true
    entry.transferIndex=i
    if run.specialDelivery then entry.specialDeliveryRun=run else entry.transferRun=run end
    ref.entry=entry
    zoneSupplyCrates[getZoneSupplyCargoTrackingKey(ref.cargo)]=entry
  end

  function T.bind(run, i, p)
    local ctld = run.ctld
    ctld.CargoCounter = ctld.CargoCounter + 1
    local kit=run.kit
    local crateType = run.order.crateType or "iso_container_small"
    local mass = run.order.crateMass or 3000
    local item = CTLD_CARGO:New(ctld.CargoCounter,kit.name,crateType,CTLD_CARGO.Enum.STATIC,
      false,false,#run.order.pieces,nil,false,mass,nil,nil,true)
    item:SetStaticTypeAndShape("Cargos",crateType)
    local coordinate = COORDINATE:New(p.x, land.getHeight({x=p.x,y=p.z}), p.z)
    if coordinate:GetSurfaceType() == land.SurfaceType.WATER then return false end
    ctld.CrateCounter = ctld.CrateCounter + 1
    local alias = string.format("%s-Container-%d-%d",kit.name,ctld.CrateCounter,ctld.CargoCounter)
    if run.order.side==1 then alias=alias.."-Red" end
    local obj = SPAWNSTATIC:NewFromType(crateType,"Cargos",ctld.cratecountry)
      :InitCargoMass(mass):InitCargo(ctld.enableslingload):InitCoordinate(coordinate)
      :Spawn(p.heading or 270,alias)
    if not obj or not obj:IsAlive() then return false end
    item.Positionable = obj
    ctld.Spawned_Crates[ctld.CrateCounter] = obj
    table.insert(ctld.Spawned_Cargo,item)
    if run.specialDelivery then item._specialDeliveryPiece = true else item._paidTransferPiece = true end
    run.objects[i] = {cargo=item, static=obj, crateIndex=ctld.CrateCounter, id=obj:GetID()}
    T.register(run,i)
    return true
  end

  function T.unbind(run, i, keepStatic)
    local ref = run.objects[i]
    if not ref then return end
    local ctld = run.ctld
    if ref.entry then
      local key=getZoneSupplyCargoTrackingKey(ref.cargo)
      if zoneSupplyCrates[key]==ref.entry then zoneSupplyCrates[key]=nil end
    end
    if run.specialDelivery and ref.entry and ref.entry.landedAt then
      ClearZoneSupplyLandingState(ref.entry, ref.static)
    end
    if not keepStatic and ref.static and ref.static:IsAlive() then ref.static:Destroy(false) end
    if ctld.Spawned_Crates[ref.crateIndex] == ref.static then ctld.Spawned_Crates[ref.crateIndex] = nil end
    for j=#ctld.Spawned_Cargo,1,-1 do
      if ctld.Spawned_Cargo[j] == ref.cargo then table.remove(ctld.Spawned_Cargo,j); break end
    end
    run.objects[i] = nil
  end

  local function close(run)
    for i=1,#run.order.pieces do T.unbind(run,i) end
    T.active[run.order] = nil
  end

  function T.returnCapturedTransfer(run)
    local source,order=run.source,run.order
    if GlobalSettings.pvpEnabled~=true or not source.active or source.side==0 or source.side==order.side then return false end
    for _,piece in ipairs(order.pieces) do
      if not piece.aboard and piece.zone==source.zone then
        order.returnToOrigin=true
        if source:cancelPaidGroupTransfer(order) then
          close(run)
        else
          T.recover(run,1)
        end
        return true
      end
    end
    return false
  end

  function T.restoreZone(source,ctld)
    ctld=ctld or Foothold_ctld
    for _,order in pairs(source.transferReservations) do
      if order.side==ctld.coalition then T.restore(source,order,ctld) end
    end
  end

  function T.restore(source,order,ctld)
    ctld=ctld or Foothold_ctld
    if not order.pieces or T.active[order] then return end
    local kit=order.cargoName and {name=order.cargoName,label=order.label,heavy=order.c130Only} or T.kits[order.name]
    if not kit then kit={name=order.name.." upgrade transfer",label=order.name,heavy=order.side==1} end
    ctld.skipSavedCrates[kit.name]=true
    local run={source=source,order=order,ctld=ctld,kit=kit,objects={},expires=timer.getTime()+180}
    T.active[run.order]=run
    if order.returnToOrigin then
      T.recover(run,1)
      return run
    end
    if T.returnCapturedTransfer(run) then return end
    for i,piece in ipairs(order.pieces) do
      if piece.aboard then
        piece.x,piece.z,piece.heading,piece.zone,piece.aboard=piece.homeX,piece.homeZ,piece.homeHeading,source.zone,nil
        piece.deliveredBy=nil
      end
      if (GlobalSettings.pvpEnabled==true and piece.zone==source.zone and (source.side~=order.side or not source.active)) or not T.bind(run,i,piece) then T.recover(run,i) end
    end
    T.arm(run)
    source:_requestSurrenderPersistenceRefresh()
    return run
  end

  function T.spawnTrackedCrates(run,group,unit,crateType,mass,crateCount)
    local source,ctld,kit=run.source,run.ctld,run.kit
    local item=CTLD_CARGO:New(ctld.CargoCounter+1,kit.name,crateType,CTLD_CARGO.Enum.STATIC,
      false,false,crateCount,nil,false,mass,nil,nil,true,ZONE:FindByName(source.zone))
    item:SetStaticTypeAndShape("Cargos",crateType)
    local before,first=#ctld.Spawned_Cargo,ctld.CrateCounter
    local issued=ctld:_GetCrates(group,unit,item,crateCount,false,false,true,true)
    local count=#ctld.Spawned_Cargo-before
    local pieces,seen={},{}
    local valid=issued==true and count==crateCount
    for i=1,count do
      local cargo=ctld.Spawned_Cargo[before+i]
      local static=cargo:GetPositionable()
      local ref={cargo=cargo,static=static,crateIndex=first+i}
      run.objects[i]=ref
      local v=static and static:IsAlive() and static:GetVec3()
      if cargo:GetName()~=kit.name or not v or bc:getZoneOfPoint(v)~=source
        or ctld.Spawned_Crates[first+i]~=static then
        valid=false
      else
        ref.id=static:GetID()
        if seen[ref.id] then valid=false end
        seen[ref.id]=true
        local heading=static:GetHeading()
        pieces[i]={homeX=v.x,homeZ=v.z,homeHeading=heading,x=v.x,z=v.z,heading=heading,zone=source.zone}
      end
    end
    if valid then return pieces end
    for i=1,count do T.unbind(run,i) end
  end

  function T.issue(source,slot,group,unit,ctld)
    ctld=ctld or Foothold_ctld
    local carrierType=unit:GetTypeName()
    local upgrades=source.side==1 and source.upgrades.red or source.upgrades.blue
    local template=getUpgradeEntryName(upgrades[slot])
    local kit=T.kits[template]
    if ctld.coalition~=source.side or unit:GetCoalition()~=source.side or not kit or not canCarry(kit,carrierType,ctld) or bc:getZoneOfPoint(unit:GetVec3())~=source or not source:getPaidGroupForTransfer(slot) then return false end
    local available,price=ctld:_readCargoPolicy(kit.name)
    if not available or (CTLDCost and price~=0) then return false end
    local crateType,mass="iso_container_small",3000
    local crateCount=kit.count
    if carrierType~="C-130J-30" and not kit.heavy then
      local supply
      for _,cargo in pairs(ctld.Cargo_Statics) do
        if cargo.Subcategory=="Zone supplies" and cargo:UnitCanCarry(unit) then supply=cargo; break end
      end
      if not supply then return false end
      local category
      category,crateType=supply:GetStaticTypeAndShape()
      mass=supply:GetMass()
      if kit.armor then
        if carrierType=="CH-47Fbl1" then mass=mass*2/crateCount end
      elseif source:_getUpgradeTemplateUnitCount(template)==2 then
        crateCount=2
      end
    end
    local run={source=source,ctld=ctld,kit=kit,objects={},expires=timer.getTime()+180}
    local pieces=T.spawnTrackedCrates(run,group,unit,crateType,mass,crateCount)
    if not pieces then return false end
    local order=source:reservePaidGroupForTransfer(slot)
    if not order then
      for i=1,#pieces do T.unbind(run,i) end
      return false
    end
    run.order=order
    order.cargoName,order.label,order.c130Only=kit.name,kit.label,kit.heavy==true
    ctld.skipSavedCrates[kit.name]=true
    order.carrierType,order.crateType,order.crateMass=carrierType,crateType,mass
    run.order.pieces=pieces
    T.active[run.order]=run
    for i,ref in ipairs(run.objects) do
      ref.cargo._paidTransferPiece=true
      T.register(run,i)
    end
    T.arm(run)
    source:_requestSurrenderPersistenceRefresh()
    return true,crateCount
  end

  function T.availableUpgrades(source,labelsOnly,menuSlots)
    if not source or not source.suspended or not source.active or source.isHidden
      or (source.side~=2 and (source.side~=1 or GlobalSettings.pvpEnabled~=true))
      or not source.extraUpgrade or not next(source.extraUpgrade) then return end
    local available,shown={},{}
    if labelsOnly then available.c130Only=true end
    local upgrades=source.side==1 and source.upgrades.red or source.upgrades.blue
    for slot,entry in ipairs(upgrades) do
      local name=getUpgradeEntryName(entry)
      local kit=T.kits[name]
      if kit and (labelsOnly or not shown[name]) and source:getPaidGroupForTransfer(slot) then
        if available.c130Only and not kit.heavy then available.c130Only=nil end
        if menuSlots and not shown[name] then menuSlots[#menuSlots+1]=slot end
        shown[name]=true
        available[#available+1]=labelsOnly and kit.label or slot
      end
    end
    if #available>0 then return available end
  end

  local function hideTransferMenu(view)
    if not view.menu then return end
    missionCommands.removeItemForGroup(view.id,view.menu)
    view.menu=nil
    view.options={}
  end

  local function updateTransferOptions(view,slots)
    local source=view.source
    if not (slots and slots[1]) or source.side~=view.ctld.coalition then
      hideTransferMenu(view)
      return
    end
    if not view.menu then
      if view.mooseParent then
        MENU_GROUP:New(view.group,view.ctld:_GetEntryForGroup("MENU_CTLD",view.group),view.mooseParent)
      end
      view.menu=missionCommands.addSubMenuForGroup(view.id,view.title,view.parent)
    end
    local visible={}
    for _,slot in ipairs(slots or {}) do
      local upgrades=source.side==1 and source.upgrades.red or source.upgrades.blue
      local template=getUpgradeEntryName(upgrades[slot])
      local kit=T.kits[template]
      local permitted=canCarry(kit,view.unitType,view.ctld)
      local label=permitted and kit.label or formatCtldForGroup(view.group,"CTLD_TRANSFER_C130_ONLY",kit.label)
      if not visible[label] then
        local row=view.options[label]
        if not row then
          row={}
          view.options[label]=row
          local function selectUpgrade()
            if view.source~=source or view.options[label]~=row then return end
            local current=GROUP:FindByName(view.groupName)
            local aircraft=current and current:GetID()==view.id and current:GetUnit(1)
            if not aircraft then return end
            view:setPoint(not aircraft:InAir() and aircraft:GetVec3())
            local selectedKit=T.kits[row.template]
            if view.source~=source or source.side~=view.ctld.coalition then
              trigger.action.outTextForGroup(view.id,formatCtldForGroup(current,"CTLD_TRANSFER_UNAVAILABLE"),8)
            elseif not row.permitted then
              trigger.action.outTextForGroup(view.id,label,8)
            else
              local currentUpgrades=source.side==1 and source.upgrades.red or source.upgrades.blue
              if getUpgradeEntryName(currentUpgrades[row.slot])==row.template and source.built[row.slot]==row.built then
                local issued,count=T.issue(source,row.slot,current,aircraft,view.ctld)
                if issued then
                  trigger.action.outTextForGroup(view.id,formatCtldForGroup(current,"CTLD_TRANSFER_READY",selectedKit.label,count),10)
                  return
                end
              end
              trigger.action.outTextForGroup(view.id,formatCtldForGroup(current,"CTLD_TRANSFER_UNAVAILABLE"),8)
              updateTransferOptions(view,T.availableUpgrades(source))
            end
          end
          row.handle=missionCommands.addCommandForGroup(view.id,label,view.menu,selectUpgrade)
        end
        row.slot,row.template,row.built,row.permitted=slot,template,source.built[slot],permitted
        visible[label]=true
      end
    end
    for label,row in pairs(view.options) do
      if not visible[label] then
        missionCommands.removeItemForGroup(view.id,row.handle)
        view.options[label]=nil
      end
    end
  end

  function T.refreshZoneMenus(source)
    local viewers=source._transferMenuGroups
    local slots=viewers and {}
    local labels=T.availableUpgrades(source,true,slots)
    if viewers then
      for _,view in pairs(viewers) do updateTransferOptions(view,slots) end
    end
    return labels
  end

  function T.addMenu(groupId,groupName,parent,title,unitType,ctld,mooseParent)
    ctld=ctld or Foothold_ctld
    local group=GROUP:FindByName(groupName)
    local view={id=groupId,groupName=groupName,group=group,ctld=ctld,unitType=unitType,options={},
      parent=parent,title=title,mooseParent=mooseParent}
    function view:moveToBottom()
      if not self.menu then return end
      hideTransferMenu(self)
      updateTransferOptions(self,T.availableUpgrades(self.source))
    end
    function view:detach()
      local source=self.source
      if source then
        source._transferMenuGroups[self.id]=nil
        if not next(source._transferMenuGroups) then source._transferMenuGroups=nil end
        self.source=nil
      end
    end
    function view:setPoint(point)
      local x,z=point and point.x or nil,point and point.z or nil
      if self.x==x and self.z==z then return end
      self.x,self.z=x,z
      local source=point and bc:getZoneOfPoint(point) or nil
      if source==self.source then return end
      self:detach()
      updateTransferOptions(self,nil)
      if source then
        self.source=source
        source._transferMenuGroups=source._transferMenuGroups or {}
        source._transferMenuGroups[self.id]=self
        if source.side==ctld.coalition then updateTransferOptions(self,T.availableUpgrades(source)) end
      end
    end
    local unit=group and group:GetID()==groupId and group:GetUnit(1)
    if unit then
      view.unitType=unitType or unit:GetTypeName()
      view:setPoint(not unit:InAir() and unit:GetVec3())
    end
    return view
  end

  local function deliveryPilots(pieces, objects)
    local counts,entries,pilots={},{},{}
    for index,piece in ipairs(pieces) do
      local pilot = piece.playerName
      if objects then pilot = piece.deliveredBy end
      if pilot then
        if not counts[pilot] then pilots[#pilots+1]=pilot end
        counts[pilot]=(counts[pilot] or 0)+1
        local entry = piece
        if objects then entry = objects[index].entry end
        if entry.playerName==pilot then entries[pilot]=entry end
      end
    end
    table.sort(pilots)
    return pilots,counts,entries
  end

  local function payDeliveryShares(order, total, pilots, counts, entries, reward, transferStat, shareJoint)
    local contributions=bc.playerContributions[order.side]
    local direct,shares,claims,alive,offline={},{},{},{},{}
    local crewsByName,playerList={},net.get_player_list() or {}
    local function getCrew(pilot)
      local crew=crewsByName[pilot]
      if not crew then crew,playerList=bc:getMulticrewPlayersNow(pilot,playerList,nil,crewsByName) end
      return crew
    end

    local counted,allocated=0,0
    for _,pilot in ipairs(pilots) do
      counted=counted+counts[pilot]
      local nextAllocation=math.floor(reward*counted/total+0.5)
      local share=nextAllocation-allocated
      allocated=nextAllocation
      local connected=share>0 and bc:_multicrewGetPidByName(pilot,playerList)
      local groupId=connected and bc.groupByPlayer and bc.groupByPlayer[pilot]
      if share>0 and not groupId then
        direct[pilot],offline[pilot]=share,true
      elseif groupId and bc.playerNames[groupId]==pilot and contributions[pilot]~=nil then
        local entry=entries[pilot]
        local unit=entry and entry.groupId==groupId and entry._unitObj
        if not unit or not unit:isExist() or unit:getID()~=entry._zoneSupplyCarrierId then
          local groupName=bc.groupNameByPlayer[pilot]
          local group=groupName and Group.getByName(groupName)
          unit=group and group:getUnit(1)
        end
        if unit and unit:isExist() and unit:getLife()>0 and unit:getCoalition()==order.side then
          shares[pilot],claims[pilot],alive[pilot]=share,unit,true
          for _,member in ipairs(getCrew(pilot)) do direct[member]=(direct[member] or 0)+share end
        end
      end
    end

    local credits={}
    for _,pilot in ipairs(pilots) do
      local share=shares[pilot]
      if shareJoint and share and bc.jointPartiesByPlayer and bc.jointPartiesByPlayer[pilot] then
        local seen={}
        for _,partner in ipairs(bc:_jointRewardMembers(pilot,order.side,nil,alive)) do
          local added=false
          for _,member in ipairs(getCrew(partner)) do
            if not direct[member] and not counts[member] and not seen[member] then
              seen[member],added=true,true
              credits[member]=(credits[member] or 0)+share
            end
          end
          if added then claims[partner]=true end
        end
      end
    end
    for pilot,amount in pairs(direct) do credits[pilot]=amount end

    local recipients={}
    for pilot in pairs(credits) do recipients[#recipients+1]=pilot end
    table.sort(recipients)
    local individual={}
    -- Apply each recipient's share once, including any multicrew credit.
    for _,pilot in ipairs(recipients) do
      local amount=credits[pilot]
      if offline[pilot] then
        bc:addFunds(order.side,amount)
        bc:addStat(pilot,"Points",amount)
        bc:addStat(pilot,transferStat,1)
        if RankingSystem==true then bc:addPlayerRankCredits(pilot,amount) end
      else
        bc:addContribution(pilot,order.side,amount,individual)
        bc:addTempStat(pilot,transferStat,1,individual)
      end
    end
    return recipients,credits,claims
  end

  function T.splitCaptureReward(kit, reward)
    local pilots, counts, entries = deliveryPilots(kit.crates)
    if #pilots < 2 then return end
    -- Share by delivered crates. Capture keeps its own landing and party rules.
    local _, _, claims = payDeliveryShares(kit, #kit.crates, pilots, counts, entries, reward.reward, reward.stat, false)
    return claims
  end

  local function transferDeliveryMessage(run, destination)
    local order=run.order
    local pilots,counts,entries=deliveryPilots(order.pieces,run.objects)
    local kit=run.kit.label
    local deliveredBy=#pilots>0 and table.concat(pilots,", ") or order.deliveredBy
    if not deliveredBy then return L10N:Format("CTLD_TRANSFER_RECEIVED",destination,kit) end
    local catalogKit=T.kits[order.name]
    local shopItem=catalogKit and bc.shops[order.side][catalogKit.shopId]
    if #pilots==0 or not shopItem or shopItem.cost<=0 then
      return L10N:Format("CTLD_TRANSFER_DELIVERED",destination,kit,deliveredBy)
    end
    local reward=math.floor(shopItem.cost*0.30+0.5)
    local recipients,credits,claims=payDeliveryShares(order,#order.pieces,pilots,counts,entries,reward,"Zone upgrade transfer",true)
    local lines={#recipients>0 and L10N:Format("CTLD_TRANSFER_RECEIVED",destination,kit)
      or L10N:Format("CTLD_TRANSFER_DELIVERED",destination,kit,deliveredBy)}
    for _,pilot in ipairs(recipients) do
      lines[#lines+1]=L10N:Format("MISSION_CAS_REWARD_LINE",pilot,credits[pilot])
    end
    for pilot,unit in pairs(claims) do
      bc:scheduleRewardClaimIfLanded(pilot,unit~=true and unit or nil)
    end
    return table.concat(lines,"\n")
  end

  local function finish(run, now)
    local source,order=run.source,run.order
    local name=order.pieces[1].zone
    if not name or name==source.zone or (source.side~=order.side and GlobalSettings.pvpEnabled~=true) or not source.active then return false end
    for i,p in ipairs(order.pieces) do
      if not p.picked or p.aboard or p.zone~=name or not run.objects[i] then return false end
    end
    local target=bc:getZoneByName(name)
    if not target or target.side~=order.side or not target.active or target.isHidden then return false end
    if target._resuming or target._idleRestorePending then
      return false,(target._idleWakeUntil or 0)>now and 0.5 or nil
    end
    if target.suspended and (not target._idleSuspended or not GlobalSettings.idleZoneSuspendEnabled
      or run.wakeRequested==target) then return false end
    if GlobalSettings.pvpEnabled==true then
      if not bc:isEligibleBlueZoneUpgradeTarget(target,order.side) then return false end
      if order.side==1 and not isRedTemplateEnabled(order.name) then return false end
    elseif target:getUpgradesUsed(order.side)>=bc:getExtraUpgradeLimit(order.side) then return false end
    if order.name=="Blue SAM PATRIOT" and target:_hasPatriotUpgrade() then return false end
    if run.retryZone==name and now<run.retryAt then return false end
    local carriers=getGroundCrewSupplyCarriers(order.side)
    if GlobalSettings.pvpEnabled==true then getGroundCrewSupplyCarriers(3-order.side,carriers) end
    local hasCargo=next(carriers)~=nil
    for i=1,#order.pieces do
      local ref=run.objects[i]
      if ref.entry.wasAirborne and not ref.entry._wasUnloaded then return false end
      local point=ref.static:IsAlive() and ref.static:GetVec3()
      if not point or bc:getZoneOfPoint(point)~=target then return false end
      if hasCargo and carriers[ref.static:GetID()] then return false end
    end
    if target._idleSuspended then
      run.wakeRequested=target
      target._idleWakeUntil=now+GlobalSettings.idleZoneWakeHoldSec
      target:resume()
      return false,0.5
    end
    if not target:addExtraSlot(order.name) then return false end
    local upgrades=order.side==1 and target.upgrades.red or target.upgrades.blue
    local slot=#upgrades
    local construction={action="upgrade",targetName=order.name,targetIndex=slot}
    if not bc:_startRegularSupplyLocalRecovery(target,timer.getAbsTime(),nil,construction,order.units) then
      table.remove(target.extraUpgrade)
      table.remove(upgrades)
      target.level=target.level-1
      target:_setUpgradesUsed(order.side,target:getUpgradesUsed(order.side)-1)
      target:_markRegularSupplyEfficiencyDirty(true)
      local changed,includeResupply=target:_refreshSupplyMenuCache()
      if changed then target.battleCommander:requestDelayedSupplyMenuRefresh(includeResupply) end
      run.retryZone,run.retryAt=name,now+60
      target:_requestSurrenderPersistenceRefresh()
      return false
    end
    target:_scheduleRegularSupplyLocalRecoveryLabel()
    target:updateLabel(order.side)
    source:_setUpgradesUsed(order.side,source:getUpgradesUsed(order.side)-1)
    source:releasePaidGroupTransfer(order)
    target:_requestSurrenderPersistenceRefresh()
    source:_requestSurrenderPersistenceRefresh()
    local message=transferDeliveryMessage(run,name)
    close(run)
    if source.side==order.side and source.suspended and source.extraUpgrade and next(source.extraUpgrade) then source:updateLabel(order.side) end
    trigger.action.outTextForCoalition(order.side,message,15)
    if not missionCompleted then trigger.action.outSoundForCoalition(order.side,"cancel.ogg") end
    return true
  end

  local function ownsOrder(run)
    local orders=run.source.transferReservations
    return orders and orders[run.order.id]==run.order
  end

  function T.requestCompletion(run, verifiedDestination)
    if run.completionPending or not ownsOrder(run) then return end
    local name=verifiedDestination or run.order.pieces[1].zone
    if not name or name==run.source.zone then return end
    if not verifiedDestination then
      for _,piece in ipairs(run.order.pieces) do
        if not piece.picked or piece.aboard or piece.zone~=name then return end
      end
    end
    run.completionPending=true
    timer.scheduleFunction(function(_,now)
      if not ownsOrder(run) then return end
      for _,piece in ipairs(run.order.pieces) do
        if piece.aboard or piece.zone~=name then
          run.completionPending=nil
          T.requestCompletion(run)
          return
        end
      end
      local complete,retry=finish(run,now)
      if not complete then return now+(retry or 60) end
    end,nil,timer.getTime()+0.1)
  end

  function T.recordPendingPickup(run)
    if run.source.side~=run.order.side or not next(run.objects) then return end
    local carriers=getGroundCrewSupplyCarriers(run.order.side)
    if not next(carriers) then return end
    for _,ref in pairs(run.objects) do
      local carrier=carriers[ref.id]
      if carrier then
        local unit=UNIT:Find(carrier)
        run.ctld:OnAfterCratesPickedUp(nil,nil,nil,unit:GetGroup(),unit,ref.cargo)
        if run.order.started then return end
      end
    end
  end

  function T.arm(run)
    if run.order.started then T.requestCompletion(run); return end
    timer.scheduleFunction(function(_,now)
      if not ownsOrder(run) or run.order.started then return end
      T.recordPendingPickup(run)
      if run.order.started then return end
      if not run.source:cancelPaidGroupTransfer(run.order) then return now+60 end
      close(run)
    end,nil,run.expires)
  end

  function T.pickedUp(entry)
    local run=entry.transferRun
    local p=run.order.pieces[entry.transferIndex]
    if p.aboard then return end
    run.order.deliveredBy=nil
    if run.lostWithCarrier then run.lostWithCarrier[entry.transferIndex]=nil end
    local firstPickup=not run.order.started
    run.wakeRequested=nil
    p.aboard,p.picked,p.zone,run.order.started=true,true,nil,true
    p.deliveredBy=nil
    run.source:_requestSurrenderPersistenceRefresh()
    if firstPickup and run.source._transferMenuGroups then T.refreshZoneMenus(run.source) end
    if firstPickup and entry.playerName then
      trigger.action.outTextForCoalition(run.order.side,L10N:Format("CTLD_TRANSFER_PICKUP",entry.playerName,run.kit.label,run.source.zone),15)
    end
  end

  function T.settled(entry,point,receipts)
    local run=entry.transferRun
    local p=run.order.pieces[entry.transferIndex]
    if not p.aboard then return receipts end
    local zone=bc:getZoneOfPoint(point)
    p.aboard,p.x,p.z,p.zone=nil,point.x,point.z,zone and zone.zone or nil
    p.heading=run.objects[entry.transferIndex].static:GetHeading()
    p.deliveredBy=zone and zone~=run.source and entry.playerName or nil
    local count,total=0,#run.order.pieces
    if zone then
      for _,piece in ipairs(run.order.pieces) do
        if piece.picked and not piece.aboard and piece.zone==p.zone then count=count+1 end
      end
    end
    run.source:_requestSurrenderPersistenceRefresh()
    if count==total then T.requestCompletion(run,p.zone) end
    if not entry.groupName then return receipts end
    receipts=receipts or {}
    local zones=receipts[run] or {}
    receipts[run]=zones
    local destination=p.zone or false
    local receipt=zones[destination] or {crews={}}
    zones[destination]=receipt
    receipt.crews[entry.groupName]=entry
    receipt.count=count
    return receipts
  end

  function T.sendLandingReceipts(receipts)
    for run,zones in pairs(receipts) do
      local kit=run.kit.label
      for zone,receipt in pairs(zones) do
        for _,entry in pairs(receipt.crews) do
          if zone then
            sendZoneSupplyLocalizedMessage(entry,"CTLD_TRANSFER_LANDED",10,kit,zone,receipt.count,#run.order.pieces)
          else
            sendZoneSupplyLocalizedMessage(entry,"CTLD_TRANSFER_OUTSIDE",10,kit)
          end
        end
      end
    end
  end

  function T.recover(run,i)
    run.recovering=run.recovering or {}
    if run.recovering[i] then return end
    run.recovering[i]=true
    local p=run.order.pieces[i]
    if run.order.started then
      p.aboard,p.x,p.z,p.heading,p.zone=nil,p.homeX,p.homeZ,p.homeHeading,run.source.zone
      p.deliveredBy=nil
      run.source:_requestSurrenderPersistenceRefresh()
    end
    timer.scheduleFunction(function(_,now)
      if not ownsOrder(run) then return end
      if not run.order.started then T.recordPendingPickup(run) end
      if not run.order.started or run.order.returnToOrigin then
        if not run.source:cancelPaidGroupTransfer(run.order) then return now+60 end
        close(run)
        return
      end
      if GlobalSettings.pvpEnabled==true and (run.source.side~=run.order.side or not run.source.active) then return now+60 end
      T.unbind(run,i)
      if not T.bind(run,i,p) then return now+60 end
      run.recovering[i]=nil
    end,nil,timer.getTime()+0.1)
  end
end)() end


-- Special Delivery routes use departure airbases marked by the mission setup.
do
  (function()
    local departureZones,destinationZones = {},{}
    for _,zone in ipairs(bc:getZones()) do
      if zone.airbaseName then
        if zone.c130DeliveryOrigin then departureZones[#departureZones+1] = zone end
        if zone.facility == "airbase" or zone.facility == "farp" then destinationZones[#destinationZones+1] = zone end
      end
    end
    if #departureZones == 0 then return end

    local T = Foothold_ctld.upgradeTransfers
    local S = {groups={}}
    local slots, offersByOrigin = {}, {}
    local maxOffers = 5
    Foothold_ctld.specialDelivery = S
    local side, typeName = coalition.side.BLUE, "C-130J-30"
    local stories = {
      {id="RUNWAY_LIGHTS", count=2, cargo="smallISO", completedFlag="C130_SPECIAL_DELIVERY_AL_KHATIM_LIGHTING"},
      {id="CLINIC_ANNEX", count=6, cargo="cds", completedFlag="C130_SPECIAL_DELIVERY_CLINIC_ANNEX"},
      {id="CLINIC_SHELVES", count=4, cargo="cds", completedFlag="C130_SPECIAL_DELIVERY_CLINIC_SHELVES"},
      {id="CLINIC_BEDS", count=2, cargo="smallISO", completedFlag="C130_SPECIAL_DELIVERY_CLINIC_BEDS"},
      {id="CLINIC_QUIET", count=3, cargo="cds", completedFlag="C130_SPECIAL_DELIVERY_CLINIC_QUIET"},
      {id="GENERATOR", count=1, cargo="largeISO", completedFlag="C130_SPECIAL_DELIVERY_GENERATOR"},
      {id="REPAIR_TOOLS", count=1, cargo="smallISO", completedFlag="C130_SPECIAL_DELIVERY_REPAIR_TOOLS"},
      {id="FLOODLIGHTS", count=2, cargo="smallISO", completedFlag="C130_SPECIAL_DELIVERY_FLOODLIGHTS"},
      {id="TOWER_RADIO", count=1, cargo="smallISO", completedFlag="C130_SPECIAL_DELIVERY_TOWER_RADIO"},
      {id="RELAY_BATTERIES", count=2, cargo="ammo", completedFlag="C130_SPECIAL_DELIVERY_RELAY_BATTERIES"},
      {id="DISPATCH_RADIO", count=2, cargo="cds", completedFlag="C130_SPECIAL_DELIVERY_DISPATCH_RADIO"},
      {id="RADIO_SHOP", count=2, cargo="ammo", completedFlag="C130_SPECIAL_DELIVERY_RADIO_SHOP"},
      {id="TRANSIT_SHELTER", count=4, cargo="cds", completedFlag="C130_SPECIAL_DELIVERY_TRANSIT_SHELTER"},
      {id="RESCUE_BATTERIES", count=4, cargo="cds", completedFlag="C130_SPECIAL_DELIVERY_RESCUE_BATTERIES"},
      {id="RESERVE_RATIONS", count=8, cargo="cds", completedFlag="C130_SPECIAL_DELIVERY_RESERVE_RATIONS"},
      {id="CREW_KETTLE", count=2, cargo="cds", completedFlag="C130_SPECIAL_DELIVERY_CREW_KETTLE"},
      {id="VEHICLE_PARTS", count=1, cargo="largeISO", completedFlag="C130_SPECIAL_DELIVERY_VEHICLE_PARTS"},
      {id="FUEL_FITTINGS", count=2, cargo="smallISO", completedFlag="C130_SPECIAL_DELIVERY_FUEL_FITTINGS"},
      {id="CARGO_ROLLERS", count=2, cargo="smallISO", completedFlag="C130_SPECIAL_DELIVERY_CARGO_ROLLERS"},
      {id="FORKLIFT", count=2, cargo="largeISO", completedFlag="C130_SPECIAL_DELIVERY_FORKLIFT"},
      {id="DISPATCH_CASE", count=1, cargo="cds", completedFlag="C130_SPECIAL_DELIVERY_DISPATCH_CASE"},
      {id="SURVEY_EQUIPMENT", count=2, cargo="cds", completedFlag="C130_SPECIAL_DELIVERY_SURVEY_EQUIPMENT"},
      {id="WEATHER_STATION", count=2, cargo="smallISO", completedFlag="C130_SPECIAL_DELIVERY_WEATHER_STATION"},
      {id="BRIEFING_BINDERS", count=1, cargo="smallISO", completedFlag="C130_SPECIAL_DELIVERY_BRIEFING_BINDERS"},
    }
    for i=#stories,1,-1 do
      local story = stories[i]
      if CustomFlags[story.completedFlag] then
        table.remove(stories,i)
      else
        story.titleKey = "SPECIAL_DELIVERY_TITLE_"..story.id
        story.briefKey = "SPECIAL_DELIVERY_STORY_"..story.id
      end
    end
    local kit = {name="Special Delivery Cargo"}
    local cargoTypes = {
      smallISO={shape="iso_container_small", mass=2000, label="SPECIAL_DELIVERY_CARGO_SMALL_ISO"},
      cds={shape="cds_crate", mass=1000, label="SPECIAL_DELIVERY_CARGO_CDS"},
      largeISO={shape="iso_container", mass=4000, label="SPECIAL_DELIVERY_CARGO_LARGE_ISO"},
      ammo={shape="ammo_cargo", mass=500, label="SPECIAL_DELIVERY_CARGO_AMMO"},
    }
    Foothold_ctld.skipSavedCrates[kit.name] = true

    local function friendly(zone)
      return zone and zone.active and not zone.isHidden and zone.side == side
    end

    local function destinationReady(zone)
      return friendly(zone) and (not zone.suspended or zone._idleSuspended)
    end

    local function inZone(zone, point)
      return (zone._cz or CustomZone:getByName(zone.zone)):isInside(point)
    end

    function S.canRequest(offer)
      return offer.active and not offer.run and friendly(offer.source) and destinationReady(offer.target)
    end

    function S.destinationForOrigin(zone)
      local offer = offersByOrigin[zone]
      return offer and S.canRequest(offer) and offer.target.zone or nil
    end

    local function close(run, aborted)
      run.offer.run = nil
      for i,piece in ipairs(run.order.pieces) do
        T.unbind(run,i,aborted and piece.aboard)
      end
      run.source:updateLabel(side)
    end

    local function clearUntouchedShipment(run)
      if run.offer.run ~= run or run.order.started then return end
      T.recordPendingPickup(run)
      if not run.order.started then close(run) end
    end

    local scheduleRemoveCratesNearby = Foothold_ctld.__RemoveCratesNearby
    function Foothold_ctld:__RemoveCratesNearby(delay, group, unit, crates)
      -- Cancel the shipment before the tracker can treat manual removal as cargo loss.
      local carriers
      for _, cargo in pairs(crates) do
        local entry = zoneSupplyCrates[cargo]
        local run = entry and entry.specialDeliveryRun
        if run and run.offer.run == run then
          if #run.order.pieces > 1 then
            -- A sibling crate may have been loaded or unloaded since the last tracking tick.
            carriers = carriers or getGroundCrewSupplyCarriers(side)
            for i,piece in ipairs(run.order.pieces) do
              local ref = run.objects[i]
              piece.aboard = ref and carriers[ref.id] ~= nil
            end
          end
          close(run, true)
        end
      end
      return scheduleRemoveCratesNearby(self, delay, group, unit, crates)
    end

    function S.issue(groupId, native, offer)
      local carrierType = native:getTypeName()
      if not S.canRequest(offer) or native:getCoalition() ~= side or not Foothold_ctld.C130JTypes[carrierType]
        or native:inAir() or not inZone(offer.source,native:getPoint()) then
        trigger.action.outTextForGroup(groupId,getFootholdLocalization():GetForGroup(groupId,"SPECIAL_DELIVERY_UNAVAILABLE"),10)
        return
      end
      local unit, story = UNIT:Find(native), offer.story
      local cargo = cargoTypes[story.cargo]
      local run = {source=offer.source, target=offer.target, story=story, offer=offer,
        ctld=Foothold_ctld, kit=kit, objects={},
        specialDelivery=true, order={side=side, carrierType=carrierType, crateType=cargo.shape, crateMass=cargo.mass}}
      local pieces = T.spawnTrackedCrates(run,unit:GetGroup(),unit,cargo.shape,cargo.mass,story.count)
      if not pieces then
        trigger.action.outTextForGroup(groupId,getFootholdLocalization():GetForGroup(groupId,"SPECIAL_DELIVERY_UNAVAILABLE"),10)
        return
      end
      run.order.pieces = pieces
      offer.run = run
      for i,ref in ipairs(run.objects) do
        ref.cargo._specialDeliveryPiece = true
        T.register(run,i)
      end
      run.source:updateLabel(side)
      trigger.action.outTextForGroup(groupId,getFootholdLocalization():GetForGroup(groupId,"SPECIAL_DELIVERY_CRATES_READY"),10)
      timer.scheduleFunction(clearUntouchedShipment,run,timer.getTime()+180)
    end

    function S.pickedUp(entry)
      local run = entry.specialDeliveryRun
      local piece = run.order.pieces[entry.transferIndex]
      piece.aboard, piece.picked, piece.delivered = true, true, nil
      run.order.started = true
    end

    function S.recover(entry)
      local run, i = entry.specialDeliveryRun, entry.transferIndex
      local piece = run.order.pieces[i]
      piece.aboard, piece.picked, piece.delivered = nil, nil, nil
      timer.scheduleFunction(function(_,now)
        if run.offer.run ~= run then return end
        T.unbind(run,i)
        if not friendly(run.source) then return now+120 end
        piece.x, piece.z, piece.heading = piece.homeX, piece.homeZ, piece.homeHeading
        if not T.bind(run,i,piece) then return now+60 end
      end,nil,timer.getTime()+0.1)
    end

    local retireOffer

    function S.settled(entry, point, moved)
      local run = entry.specialDeliveryRun
      local offer = run.offer
      local piece = run.order.pieces[entry.transferIndex]
      if offer.run ~= run or not piece.picked or (not piece.aboard and not moved) then return end
      piece.aboard = nil
      local wasDelivered = piece.delivered
      piece.delivered = inZone(run.target,point)
      if not piece.delivered or wasDelivered then return end
      local delivered = 0
      for _,other in ipairs(run.order.pieces) do
        if other.delivered then delivered = delivered+1 end
      end
      if delivered < run.story.count then
        sendZoneSupplyLocalizedMessage(entry,"SPECIAL_DELIVERY_PROGRESS",10,run.target.zone,delivered,run.story.count)
        return
      end
      if run.completionPending then return end
      run.completionPending = true
      timer.scheduleFunction(function()
        if offer.run ~= run then return end
        run.completionPending = nil
        if not destinationReady(run.target) or not friendly(run.source) then
          retireOffer(offer,nil,true)
          return
        end
        local carriers = getGroundCrewSupplyCarriers(side)
        for i,other in ipairs(run.order.pieces) do
          local ref = run.objects[i]
          if not other.delivered or other.aboard then return end
          if not ref or not ref.static:IsAlive() or carriers[ref.id] then return end
          if not inZone(run.target,ref.static:GetVec3()) then other.delivered = nil; return end
        end
        local player = entry.playerName
        local completion = {story=run.story, destination=run.target.zone}
        CustomFlags[run.story.completedFlag] = true
        CustomFlags[offer.routeFlag] = true
        for i,story in ipairs(stories) do
          if story == run.story then table.remove(stories,i); break end
        end
        retireOffer(offer,completion)
        if bc.playerRewardsOn and player and bc.playerContributions[side][player] ~= nil then
          completion.partners = bc:awardJointMissionReward(player,side,offer.reward,"Special delivery delivered",
            {jointStatKey="Special delivery delivered",uniqueRecipients=true})
          bc:scheduleRewardClaimIfLanded(player,entry._unitObj)
          completion.player, completion.reward = player, offer.reward
        end
      end,nil,timer.getTime()+0.1)
    end

    local function routeTitle(T,offer)
      return T:Format("SPECIAL_DELIVERY_ROUTE",offer.source.zone,offer.target.zone)
    end

    local function openingNotice(T,offer)
      return T:Format("SPECIAL_DELIVERY_START",T:Format(offer.story.titleKey,offer.target.zone),routeTitle(T,offer))
    end

    local function completionNotice(T,completed)
      if not completed then return end
      local message = T:Format("SPECIAL_DELIVERY_END",T:Format(completed.story.titleKey,completed.destination))
      if completed.partners then
        local names = completed.player..", "..completed.partners
        return message .. "\n" .. T:Format("SPECIAL_DELIVERY_CREDIT_JOINT",names,completed.reward)
      end
      if completed.player then
        return message .. "\n" .. T:Format("MISSION_CAS_REWARD_LINE",completed.player,completed.reward)
      end
      return message
    end

    local function addOfferMenu(groupId, menus, offer, translator)
      local row = menus.routes[offer] or {}
      local addBrief = menus.missions and not row.brief
      local addPickup = menus.logistics and not row.pickup
      if not addBrief and not addPickup then return end
      menus.routes[offer] = row
      translator = translator or getFootholdLocalization():ForGroup(groupId)
      local title = routeTitle(translator,offer)
      if addBrief then
        if not menus.brief then
          menus.brief = missionCommands.addSubMenuForGroup(groupId,translator:Get("SPECIAL_DELIVERY_MISSIONS"),menus.missions)
        end
        row.brief = missionCommands.addCommandForGroup(groupId,title,menus.brief,function()
          if S.groups[groupId] ~= menus or not offer.active then return end
          local locale = getFootholdLocalization():ForGroup(groupId)
          local story = offer.story
          local description = locale:Get(story.briefKey) .. "\n"
            .. locale:Format("SPECIAL_DELIVERY_MANIFEST",offer.source.zone,offer.target.zone,story.count,locale:Get(cargoTypes[story.cargo].label))
          if bc.playerRewardsOn then
            description = description .. "\n" .. locale:Format("SPECIAL_DELIVERY_REWARD",offer.reward)
          end
          trigger.action.outTextForGroup(groupId,description,30)
        end)
      end
      if addPickup then
        local newRoot = not menus.pickup
        if newRoot then
          menus.pickup = missionCommands.addSubMenuForGroup(groupId,translator:Get("SPECIAL_DELIVERY_LOGISTICS"),menus.logistics)
        end
        row.pickup = missionCommands.addSubMenuForGroup(groupId,title,menus.pickup)
        missionCommands.addCommandForGroup(groupId,translator:Get("SPECIAL_DELIVERY_SPAWN"),row.pickup,function()
          if S.groups[groupId] ~= menus or not offer.active then return end
          local group = Group.getByName(menus.groupName)
          if group and group:getID() == groupId then
            local unit = group:getUnit(1)
            if unit and unit:getPlayerName() then S.issue(groupId,unit,offer) end
          end
        end)
        if newRoot then
          local upgrades = bc.logisticCommander.upgradeTransferMenus[groupId]
          if upgrades then upgrades:moveToBottom() end
        end
      end
    end

    local function removeOfferMenus(offer)
      for groupId,menus in pairs(S.groups) do
        local row = menus.routes[offer]
        if row then
          menus.routes[offer] = nil
          if next(menus.routes) then
            if row.brief then missionCommands.removeItemForGroup(groupId,row.brief) end
            if row.pickup then missionCommands.removeItemForGroup(groupId,row.pickup) end
          else
            if menus.brief then missionCommands.removeItemForGroup(groupId,menus.brief); menus.brief=nil end
            if menus.pickup then missionCommands.removeItemForGroup(groupId,menus.pickup); menus.pickup=nil end
          end
        end
      end
    end

    function S.addMenu(groupId,groupName,missions,logistics)
      local menus = S.groups[groupId] or {groupName=groupName,routes={}}
      menus.missions, menus.logistics = missions or menus.missions, logistics or menus.logistics
      S.groups[groupId] = menus
      local translator
      for _,slot in ipairs(slots) do
        local offer = slot.offer
        if offer and offer.active then
          translator = translator or getFootholdLocalization():ForGroup(groupId)
          addOfferMenu(groupId,menus,offer,translator)
        end
      end
    end

    function S.notify(unit,delay)
      if not next(offersByOrigin) or unit:getCoalition() ~= side or not Foothold_ctld.C130JTypes[unit:getTypeName()] or unit:inAir() then return end
      local point = unit:getPoint()
      local selected
      for _,slot in ipairs(slots) do
        local offer = slot.offer
        if offer and S.canRequest(offer) and inZone(offer.source,point) then selected = offer; break end
      end
      if not selected then return end
      local player = unit:getPlayerName()
      if not player then return end
      local groupId = unit:getGroup():getID()
      local menus = S.groups[groupId]
      if not menus or menus.noticePending == selected then return end
      menus.noticePending = selected
      timer.scheduleFunction(function()
        if menus.noticePending ~= selected then return end
        menus.noticePending = nil
        if S.groups[groupId] ~= menus or not S.canRequest(selected)
          or not unit:isExist() or unit:getPlayerName() ~= player or unit:inAir()
          or not inZone(selected.source,unit:getPoint()) then return end
        local translator = getFootholdLocalization():ForGroup(groupId)
        local message = openingNotice(translator,selected)
        if bc.playerRewardsOn then
          message = message .. "\n" .. translator:Format("SPECIAL_DELIVERY_REWARD",selected.reward)
        end
        trigger.action.outTextForGroup(groupId,message,25)
        trigger.action.outSoundForGroup(groupId,"ding.ogg")
      end,nil,timer.getTime()+delay)
    end

    retireOffer = function(offer, completion, aborted)
      offer.active = false
      offer.completion = completion
      offersByOrigin[offer.source] = nil
      if offer.run then close(offer.run,aborted) else offer.source:updateLabel(side) end
      removeOfferMenus(offer)
      local slot = offer.slot
      if completion then
        -- A delivery can finish before the announcement tick. Queue its normal ending.
        slot.mission.isRunning = true
      elseif not slot.mission.isRunning then
        slot.offer = nil
      end
    end

    function S.zoneChanged(zoneName)
      for _,slot in ipairs(slots) do
        local offer = slot.offer
        if offer and offer.active
          and (not zoneName or zoneName == offer.source.zone or zoneName == offer.target.zone)
          and (not destinationReady(offer.target) or not friendly(offer.source)) then
          retireOffer(offer,nil,true)
        end
      end
    end

    local function frontDistance(zone)
      local info = Frontline.GetZoneInfo(zone.zone)
      if info and info.frontSeg then return math.abs(info.distToFrontNm) end
    end

    local function canDepart(zone)
      if bc:isRunwayPlaneSpawnBlocked(zone.zone) then return false end
      if zone.c130DeliveryOrigin == "fixed" then return true end

      local airbase = Airbase.getByName(zone.airbaseName)
      if not airbase or airbase:getCoalition() ~= side or airbase:getDesc().category ~= Airbase.Category.AIRDROME then return false end
      local authored = env.warehouses.airports[airbase:getID()]
      return authored and authored.dynamicSpawn and
        (authored.unlimitedAircrafts or airbase:getWarehouse():getItemCount(typeName) > 0)
    end

    local function selectTransportRoute(origins,targets)
      if #targets == 0 then return end
      table.sort(targets,function(a,b)
        if a.front ~= b.front then return a.front < b.front end
        return a.zone.zone < b.zone.zone
      end)

      local fallbackSource,fallbackTarget,fallbackDistance,fallbackFlag
      for _,origin in ipairs(origins) do
        local source = origin.zone
        if fallbackSource and not fallbackSource.suspended and source.suspended then break end
        local airbase = source.airbaseName
        local prefix = "C130_SPECIAL_DELIVERY_ROUTE_"..#airbase..":"..airbase
        local target,distance,routeFlag
        for _,candidate in ipairs(targets) do
          if candidate.front >= origin.front then break end
          local zone = candidate.zone
          local length = origin.distances[zone.zone]
          if length and length > 0 and airbase ~= zone.airbaseName then
            local flag = prefix..zone.airbaseName
            if not CustomFlags[flag] then
              if length >= 30*1852 then
                target,distance,routeFlag = zone,length,flag
                break
              end
              if not target then target,distance,routeFlag = zone,length,flag end
            end
          end
        end
        if target and origin.available == nil then origin.available = not not canDepart(source) end
        if target and origin.available then
          if distance >= 30*1852 then return source,target,distance,routeFlag end
          if not fallbackSource then
            fallbackSource,fallbackTarget,fallbackDistance,fallbackFlag = source,target,distance,routeFlag
          end
        end
      end
      return fallbackSource,fallbackTarget,fallbackDistance,fallbackFlag
    end

    local function findTransportRoute(occupiedOrigins,occupiedTargets)
      local awakeTargets,idleTargets = {},{}
      local nearestFront = math.huge
      for _,zone in ipairs(destinationZones) do
        if not occupiedTargets[zone.airbaseName] and destinationReady(zone) then
          local distance = frontDistance(zone)
          if distance then
            local targets = zone.suspended and idleTargets or awakeTargets
            targets[#targets+1] = {zone=zone, front=distance}
            nearestFront = math.min(nearestFront,distance)
          end
        end
      end
      if nearestFront == math.huge then return end

      local origins = {}
      for _,zone in ipairs(departureZones) do
        if not occupiedOrigins[zone.airbaseName] and friendly(zone) then
          local distance = frontDistance(zone)
          local row = ZONE_DISTANCES[zone.zone]
          if distance and distance > nearestFront and row then
            origins[#origins+1] = {zone=zone, front=distance, distances=row}
          end
        end
      end
      table.sort(origins,function(a,b)
        local aAwake,bAwake = not a.zone.suspended,not b.zone.suspended
        if aAwake ~= bAwake then return aAwake end
        if a.front ~= b.front then return a.front > b.front end
        return a.zone.zone < b.zone.zone
      end)

      local source,target,distance,routeFlag = selectTransportRoute(origins,awakeTargets)
      if source then return source,target,distance,routeFlag end
      return selectTransportRoute(origins,idleTargets)
    end

    local function createSlot()
      local slot = {}
      slot.mission = {side=side,missionType="TRANSPORT",
        isActive=function() return slot.offer ~= nil and slot.offer.active == true end,
        messageStart=function(T) return openingNotice(T or L10N,slot.offer) end,
        startAction=function()
          if not missionCompleted then trigger.action.outSoundForCoalition(side,"ding.ogg") end
        end,
        messageEnd=function(T) return completionNotice(T or L10N,slot.offer.completion) end,
        endAction=function()
          local offer = slot.offer
          slot.offer = nil
          if offer.completion and not missionCompleted then trigger.action.outSoundForCoalition(side,"cancel.ogg") end
        end}
      mc:trackMission(slot.mission)
      return slot
    end

    local function generateTransportMission()
      local index = 1
      while slots[index] and (slots[index].offer or slots[index].mission.isRunning) do index = index + 1 end
      if index > maxOffers then return false end

      local occupiedOrigins,occupiedTargets,occupiedStories = {},{},{}
      for _,offer in pairs(offersByOrigin) do
        occupiedOrigins[offer.source.airbaseName] = true
        occupiedTargets[offer.target.airbaseName] = true
        occupiedStories[offer.story] = true
      end
      local availableStories = {}
      for _,story in ipairs(stories) do
        if not occupiedStories[story] then availableStories[#availableStories+1] = story end
      end
      if #availableStories == 0 then return false end

      local source,target,distance,routeFlag = findTransportRoute(occupiedOrigins,occupiedTargets)
      if not source then return false end
      local slot = slots[index]
      if not slot then
        slot = createSlot()
        slots[index] = slot
      end
      local distanceNm = distance / 1852
      local payout = distanceNm <= 100 and distanceNm * 10 or 1000 + (distanceNm - 100) * 5
      local offer = {slot=slot,source=source,target=target,routeFlag=routeFlag,
        story=availableStories[math.random(#availableStories)],
        reward=math.max(300,math.floor(payout+0.5)),active=true}
      slot.offer = offer
      offersByOrigin[source] = offer
      source:updateLabel(side)
      for groupId,menus in pairs(S.groups) do addOfferMenu(groupId,menus,offer) end
      return true
    end

    timer.scheduleFunction(function(_,now)
      S.zoneChanged()
      if #stories == 0 then return end
      if generateTransportMission() then return now+60 end
      return now+120
    end,nil,timer.getTime()+90)
  end)()
end


processZoneSupplyDeliveries = function(c130Only)
  if not next(zoneSupplyCrates) then return 0 end
  local now = timer.getTime()
  local pvpEnabled = GlobalSettings.pvpEnabled == true
  local readyCount = 0
  local processed = false
  local captureCarriers, captureSamples
  local groundCrewCarriers, redGroundCrewCarriers, blueSupplyPlayers, redSupplyPlayers
  local transferReceipts, captureReceipts
  local nextEntry, entries = next, zoneSupplyCrates
  if c130Only ~= nil then
    nextEntry, entries = nextZoneSupplyEntryForCarrier, c130Only
  end
  for key, entry in nextEntry, entries do
    local specialRun = entry.specialDeliveryRun
    local liftKit = not entry._isC130 and entry.airbaseKit
    local managedShipment = entry.transferRun or specialRun or liftKit
    if not entry.airbaseKit and not managedShipment then processed = true end
    entry._ready = false
    local cargo = entry.cargo
    local staticObj = (cargo and cargo.GetPositionable and cargo:GetPositionable()) or entry.static
    local lostCarrier, orphan, orphanAlive, newCarrier, descendingPoint
    if not entry._airdropReplacementPending then
      lostCarrier, orphan = Foothold_ctld.SupplyCargo.LostCarrier(entry)
      orphanAlive = orphan and orphan:isExist()
      if orphanAlive then
        if liftKit and liftKit.side == coalition.side.RED then
          if not redGroundCrewCarriers then
            redGroundCrewCarriers, redSupplyPlayers = getGroundCrewSupplyCarriers(coalition.side.RED)
          end
          newCarrier = redGroundCrewCarriers[orphan:getID()]
        else
          if not groundCrewCarriers then
            groundCrewCarriers, blueSupplyPlayers = getGroundCrewSupplyCarriers(coalition.side.BLUE)
          end
          newCarrier = groundCrewCarriers[orphan:getID()]
        end
        if newCarrier then
          lostCarrier = nil
        elseif entry._isC130 then
          descendingPoint = Foothold_ctld.SupplyCargo.ConfirmC130Descent(entry, lostCarrier, orphan)
          if descendingPoint then lostCarrier = nil end
        end
      end
    end

    if entry._airdropReplacementPending then
      -- The replacement callback keeps this delivery record while DCS removes the old static.
    elseif lostCarrier then
      local action = Foothold_ctld.SupplyCargo.LostCarrierAction(lostCarrier, orphan, orphanAlive, now)
      if action then
        if entry.deliveryType == "warehouse" then
          cargo._warehouseSettlementStatus = cargo._warehouseSettlementStatus or "discarded"
        end
        if action == "destroy" then
          zoneSupplyDestroyNow(key, entry, nil, nil, orphan)
        else
          removeTrackedZoneSupply(key)
        end
      end
    elseif pvpEnabled and entry.deliveryType == "warehouse"
      and (not cargo or not cargo._warehouseDebitItems or cargo._warehouseSettlementStatus
        or cargo._warehouseSourceSide ~= Foothold_ctld.coalition)
    then
      if cargo then cargo._warehouseSettlementStatus = cargo._warehouseSettlementStatus or "discarded" end
      zoneSupplyDestroyNow(key, entry, entry._zoneName or entry.pickupZone, "not available")
    elseif not cargo and not staticObj then
      if CTLD_Logging_DEEP then
        zoneSupplyDebug(string.format("Drop tracking for %s cleared: no cargo ref", tostring(key)))
      end
      c130SupplyLogOnce(entry, key, "_fhLogClear", "CLEAR", "reason=no cargo ref")
      removeTrackedZoneSupply(key)
    elseif not staticObj or not staticObj:IsAlive() then
      local onboard = isTrackedZoneSupplyOnboard(entry) or (managedShipment and entry.attached and not entry.detached)
      -- A recovered external load can die while its helicopter is still flying.
      local recovered, native, lostSling = Foothold_ctld.SupplyCargo.MissingRecoveredCrate(entry, staticObj)
      local carrierUnit = not lostSling and onboard and ResolveTrackedCarrierUnit(entry, false) or nil
      if managedShipment and carrierUnit and entry._zoneSupplyCarrierId~=carrierUnit:getID() then carrierUnit=nil end
      if carrierUnit and carrierUnit.isExist and carrierUnit:isExist() then
        entry.attached = true
        entry.wasAirborne = true
        refreshZoneSupplyOnboardForEntry(entry)
      else
        if CTLD_Logging_DEEP then
          zoneSupplyDebug(string.format("Drop tracking for %s cleared: static dead/missing", tostring(key)))
        end
        c130SupplyLogOnce(entry, key, "_fhLogClear", "CLEAR", "reason=static dead/missing")
        local clearDebris
        if recovered then
          clearDebris = Foothold_ctld.SupplyCargo.ClearRecoveredCrate(entry, recovered, native, lostSling)
        else
          clearDebris = Foothold_ctld.SupplyCargo.DestroyMissingStatic(staticObj)
            and not managedShipment and not entry.airbaseKit
          if clearDebris and entry._lastVec3 then
            samMergeRemoveJunkAtCoordinate(COORDINATE:NewFromVec3(entry._lastVec3), 100, 12)
          end
        end
        local lostCarrierId = entry.transferRun and entry.attached and not entry.detached and not entry._wasUnloaded and entry._zoneSupplyCarrierId
        removeTrackedZoneSupply(key, nil, lostCarrierId)
        -- A saved handle can throw after DCS drops the name. Destroy only the matching lookup, even if isExist() is false.
        if recovered and clearDebris and native then native:destroy() end
      end
    else
      local vec3 = descendingPoint or staticObj:GetVec3()
      if vec3 then
          local moved = UpdateTrackedEntryMovement(entry, vec3)

          local captureLanded
          if entry.airbaseKit and entry._isC130 then
            if moved or (entry.attached and not entry.detached) then captureSamples = captureSamples or {} end
            local carriers
            if moved and (not entry.attached or entry.detached) then
              if not captureCarriers then
                captureCarriers = {}
                for _, client in pairs(c130AutoBuildClientSet:GetAliveSet()) do
                  local unit = client:GetTypeName() == "C-130J-30" and client:GetDCSObject()
                  if unit and unit:isExist() then
                    local playerName = unit:getPlayerName()
                    if playerName then
                      local unitId = unit:getID()
                      local sample = sampleAirbaseCaptureCarrier(captureSamples, unit, unitId, true)
                      if sample then
                        sample.side, sample.playerName = unit:getCoalition(), playerName
                        captureCarriers[unitId] = sample
                      end
                    end
                  end
                end
              end
              carriers = captureCarriers
            end
            captureLanded = Foothold_ctld.ObserveAirbaseCaptureCrate(entry, key, staticObj, vec3, moved, carriers, captureSamples)
          else
          local groundCrewCarrier, trackedC130
          if entry.deliveryType == "zone" or managedShipment or entry._uncollectedReturn or entry._airdropGroundPickup or newCarrier then
            -- The same physical crate can be loaded by another aircraft after a slot change.
            if (entry.transferRun and entry.transferRun.order.side==coalition.side.RED) or (liftKit and liftKit.side == coalition.side.RED) then
              if not redGroundCrewCarriers then
                redGroundCrewCarriers, redSupplyPlayers = getGroundCrewSupplyCarriers(coalition.side.RED)
              end
              groundCrewCarrier = redGroundCrewCarriers[staticObj:GetID()]
            else
              if not groundCrewCarriers then
                groundCrewCarriers, blueSupplyPlayers = getGroundCrewSupplyCarriers(coalition.side.BLUE)
              end
              groundCrewCarrier = newCarrier or groundCrewCarriers[staticObj:GetID()]
            end
            if entry.transferRun and groundCrewCarrier and (groundCrewCarrier:getCoalition()~=entry.transferRun.order.side
              or not Foothold_ctld.upgradeTransfers.canCarryEntry(entry,groundCrewCarrier:getTypeName())) then groundCrewCarrier=nil end
            if specialRun and groundCrewCarrier and not Foothold_ctld.C130JTypes[groundCrewCarrier:getTypeName()] then groundCrewCarrier=nil end
            if groundCrewCarrier then
              if entry._zoneSupplyCarrierId ~= groundCrewCarrier:getID() or entry.detached or entry._wasUnloaded
                or entry.playerName ~= groundCrewCarrier:getPlayerName()
                or (entry._zoneSupplyCarrierWatch and (entry._zoneSupplyCarrierWatch.sling
                  or entry._zoneSupplyCarrierWatch.carrier.id_ ~= groundCrewCarrier.id_)) then
                local unit = UNIT:Find(groundCrewCarrier)
                local ctld = liftKit and liftKit.ctld or entry.transferRun and entry.transferRun.ctld or Foothold_ctld
                ctld:OnAfterCratesPickedUp(nil, nil, nil, unit:GetGroup(), unit, cargo)
                entry._gcLoadedMsg, entry._gcUnloadedMsg = nil, nil
                entry._c130OneShotScheduled, entry._c130AglConfirm = nil, nil
              end
              if entry.landedAt then ClearZoneSupplyLandingState(entry, staticObj) end
            end
          end
          local ground = land.getHeight({ x = vec3.x, y = vec3.z })
          local agl = vec3.y - ground
          if liftKit then
            if moved or groundCrewCarrier then
              Foothold_ctld.ClearAirbaseCaptureCrate(entry)
              entry._landAglConfirm = nil
            end
            if moved and not groundCrewCarrier and not entry.attached and not entry._airdropSlingProbe
              and agl > ZONE_SUPPLY_AGL_THRESHOLD then
              local players = liftKit.side == coalition.side.RED and redSupplyPlayers or blueSupplyPlayers
              Foothold_ctld.SupplyCargo.WatchSlingPickup(liftKit.ctld, zoneSupplyCrates, key, entry, staticObj,
                vec3, ground, players, ZONE_SUPPLY_AIRCRAFT_DIMENSIONS, now)
            end
          elseif entry._airdropGroundPickup and not entry.unitName and not entry._airdropSlingProbe
            and (math.abs(agl) <= ZONE_SUPPLY_AGL_THRESHOLD
              or (moved and entry._wasUnloaded and agl > ZONE_SUPPLY_AGL_THRESHOLD))
          then
            Foothold_ctld:_watchAirdropSlingPickup(key, entry, staticObj, vec3, ground, blueSupplyPlayers, now)
          end
          if moved and (not liftKit or entry.attached)
            and ((entry.deliveryType ~= "zone" and not managedShipment) or not entry._isC130 or entry.wasAirborne) then
            if (not entry.wasAirborne or groundCrewCarrier) and not entry._gcLoadedMsg and not entry._isC130 then
              local staticName = staticObj and staticObj.GetName and staticObj:GetName() or (entry.cargoName or tostring(key))
              sendZoneSupplyLocalizedMessage(entry, "CTLD_CRATE_LOADED_GROUND_CREW", 10, tostring(staticName))
              entry._gcLoadedMsg = true
            end
            entry.wasAirborne = true
            entry._wasUnloaded = false
            entry._c130AglConfirm = nil
            if entry._isC130 then
              entry.attached = true
              c130SupplyLogOnce(entry, key, "_fhLogAttach", "ATTACHED", "pickup="..tostring(entry.pickupZone))
              if not entry._loggedC130Attached then
                if CTLD_Logging then
                  trigger.action.outText(string.format("[ZoneSupply][C130] Attached key=%s unit=%s", tostring(key), tostring(entry.unitName)), 10)
                  env.info(string.format("[ZoneSupply][C130] Attached key=%s unit=%s", tostring(key), tostring(entry.unitName)))
                end
                entry._loggedC130Attached = true
              end
              entry._c130Stable = 0
              if not groundCrewCarrier then
                local unitObj = ResolveTrackedCarrierUnit(entry, false)
                trackedC130 = unitObj
                local dim = ResolveTrackedCarrierDimensions(entry, unitObj)
                local inAir = UpdateC130AttachDetachState(entry, key, vec3, unitObj, dim)
                if inAir and entry.detached and not managedShipment then entry._careerAirdropped = true end
              end
              if entry.detached and not entry._loggedC130Detached then
                if CTLD_Logging then
                trigger.action.outText(string.format("[ZoneSupply][C130] Detached key=%s unit=%s", tostring(key), tostring(entry.unitName)), 10)
                end
                entry._loggedC130Detached = true
              end
            end

            if entry.landedAt then
              ClearZoneSupplyLandingState(entry, staticObj)
            end
          else
            if entry.wasAirborne and not entry._wasUnloaded and not groundCrewCarrier then
              local watch = entry._zoneSupplyCarrierWatch
              if entry._isC130 then
                entry.attached = true
                c130SupplyLogOnce(entry, key, "_fhLogAttach", "ATTACHED", "pickup="..tostring(entry.pickupZone))
                if not entry._loggedC130Attached then
                  if CTLD_Logging then
                    trigger.action.outText(string.format("[ZoneSupply][C130] Attached key=%s unit=%s", tostring(key), tostring(entry.unitName)), 10)
                    env.info(string.format("[ZoneSupply][C130] Attached key=%s unit=%s", tostring(key), tostring(entry.unitName)))
                  end
                  entry._loggedC130Attached = true
                end
                local unitObj = ResolveTrackedCarrierUnit(entry, false)
                trackedC130 = unitObj
                local dim = ResolveTrackedCarrierDimensions(entry, unitObj)
                local inAir = UpdateC130AttachDetachState(entry, key, vec3, unitObj, dim)
                if entry.detached then
                  if not entry._loggedC130Detached then
                    if CTLD_Logging then
                    trigger.action.outText(string.format("[ZoneSupply][C130] Detached key=%s unit=%s", tostring(key), tostring(entry.unitName)), 10)
                    env.info(string.format("[ZoneSupply][C130] Detached key=%s unit=%s", tostring(key), tostring(entry.unitName)))
                    end
                    entry._loggedC130Detached = true
                  end
                  if inAir == nil then
                    inAir = unitObj and unitObj.isExist and unitObj:isExist() and unitObj:inAir()
                  end
                  if inAir ~= nil and entry._careerAirdropped == nil then
                    entry._careerAirdropped = inAir == true
                  end

                  local releasedDrop = entry._careerAirdropped and not managedShipment
                  if not inAir and not releasedDrop then
                    if agl <= ZONE_SUPPLY_C130_LANDED_AGL then
                      entry._wasUnloaded = true
                      entry._c130AglConfirm = nil
                      c130SupplyLogOnce(entry, key, "_fhLogUnloaded", "UNLOADED", string.format("agl=%.2f", agl))
                      if not entry._loggedC130Unloaded then
                        if CTLD_Logging then
                          trigger.action.outText(string.format("[ZoneSupply][C130] Unloaded key=%s unit=%s", tostring(key), tostring(entry.unitName)), 10)
                          env.info(string.format("[ZoneSupply][C130] Unloaded key=%s unit=%s", tostring(key), tostring(entry.unitName)))
                        end
                        entry._loggedC130Unloaded = true
                      end
                    end
                  else
                    if agl <= ZONE_SUPPLY_C130_LANDED_AGL and not entry._c130OneShotScheduled
                      and (inAir or math.abs(agl) <= ZONE_SUPPLY_AGL_THRESHOLD) then
                      entry._careerAirdropped = true
                      scheduleZoneSupplyC130Settle(entry, key, vec3)
                    end
                  end
                end
              elseif not (watch and watch.sling and math.abs(agl) > ZONE_SUPPLY_AGL_THRESHOLD) then
                local ok = false
                local unitObj = ResolveTrackedCarrierUnit(entry, false)
                if (not unitObj) or (unitObj and unitObj.isExist and not unitObj:isExist()) then
                  if agl <= ZONE_SUPPLY_AGL_THRESHOLD then
                    entry._wasUnloaded = true
                    entry._c130AglConfirm = nil
                  end
                end
                local dim = ResolveTrackedCarrierDimensions(entry, unitObj)

                local inAir = nil
                local speed2 = nil
                if unitObj and unitObj.isExist and unitObj:isExist() then
                  if not dim then
                    dim = ZONE_SUPPLY_AIRCRAFT_DIMENSIONS[unitObj:getTypeName()]
                    entry._unitDim = dim
                  end
                  if dim then
                    local up = unitObj:getPoint()
                    if up and up.x and up.y and up.z then
                      local dx = up.x - vec3.x
                      local dy = up.y - vec3.y
                      local dz = up.z - vec3.z
                      local d2 = dx * dx + dz * dz
                      local delta2D = math.sqrt(d2)
                      local delta3D = math.sqrt(d2 + dy * dy)
                      inAir = unitObj:inAir()
                      ok = false
                      if not inAir then
                        if dim.ropelength == 0 then
                          if delta2D > (dim.detach or dim.width) then
                            ok = true
                          end
                        else
                          if delta2D > dim.width then ok = true end
                          if math.abs(dy) > dim.height then ok = true end
                        end
                      else
                        if dim.ropelength == 0 then
                          if delta3D > (dim.detach or dim.width) then ok = true end
                        end
                        if watch and watch.sling and dim.ropelength > 0 then
                          -- A grounded sling load can still be on the rope while the helicopter hovers.
                          ok = delta3D > dim.ropelength
                        elseif not ok and dim.ropelength and dim.ropelength > 0 then
                          if math.abs(dx) > dim.width then ok = true end
                          if math.abs(dy) > dim.ropelength then ok = true end
                          if math.abs(dz) > dim.width then ok = true end
                        end
                        if ok and dim.ropelength == 0 then
                          local v = unitObj:getVelocity()
                          if v then
                            local vx = v.x or 0
                            local vz = v.z or 0
                            speed2 = vx * vx + vz * vz
                          end
                        end
                      end
                    end
                  end
                end
                if ok then
                  if inAir ~= nil and entry._careerAirdropped == nil then
                    entry._careerAirdropped = inAir == true
                  end
                  local settleOk = true
                  if dim and dim.ropelength == 0 and inAir and speed2 and speed2 > 9 then
                    if not entry._c130AglConfirm then
                      entry._c130AglConfirm = agl
                      settleOk = false
                    else
                      settleOk = math.abs(agl - entry._c130AglConfirm) < 0.5
                      if settleOk then
                        entry._c130AglConfirm = nil
                      else
                        entry._c130AglConfirm = agl
                      end
                    end
                  end
                  if settleOk then
                    if not entry._gcUnloadedMsg and dim and dim.ropelength > 0 and not inAir then
                      local staticName = staticObj and staticObj.GetName and staticObj:GetName() or (entry.cargoName or tostring(key))
                      if staticName then
                        sendZoneSupplyLocalizedMessage(entry, "CTLD_CRATE_UNLOADED_GROUND_CREW", 10, tostring(staticName))
                      end
                      entry._gcUnloadedMsg = true
                    end
                    entry._wasUnloaded = true
                  end
                end
              end
            end
          end

          if CTLD_Logging_DEEP then
            zoneSupplyDebug(string.format("Check crate %s agl=%.2f pickup=%s", tostring(key), agl, tostring(entry.pickupZone)))
          end
          local landedWithoutCarrier = specialRun and entry._isC130 and entry.wasAirborne
            and not entry._wasUnloaded and not groundCrewCarrier and agl <= ZONE_SUPPLY_AGL_THRESHOLD
            and (not trackedC130 or trackedC130:getID() ~= entry._zoneSupplyCarrierId)
          if landedWithoutCarrier then
            entry.attached, entry.detached, entry._wasUnloaded = false, true, true
            entry._unitObj, entry._unitDim = nil, nil
          end
          local onGround = (agl <= ZONE_SUPPLY_AGL_THRESHOLD) or (entry._wasUnloaded and not moved)
          if entry._isC130 and not entry._wasUnloaded then onGround = false end
          if onGround then

            if liftKit then
              if entry.attached and entry._wasUnloaded and not moved and not groundCrewCarrier then
                captureLanded = Foothold_ctld.SettleAirbaseCaptureCrate(entry, staticObj, vec3, agl)
              end
            elseif not entry.wasAirborne then
              if not entry._loggedAwaitingAirborne then
                entry._loggedAwaitingAirborne = true
                if CTLD_Logging_DEEP then
                  zoneSupplyDebug(string.format("Crate %s on ground (awaiting pickup/airborne)", tostring(key)))
                end
              end
            else
              if entry._wasUnloaded and specialRun then
                Foothold_ctld.specialDelivery.settled(entry,vec3,moved)
                local piece = specialRun.order.pieces[entry.transferIndex]
                if piece.delivered and entry.landedAt then
                  ClearZoneSupplyLandingState(entry, staticObj)
                elseif landedWithoutCarrier and not piece.delivered and bc:getZoneOfPoint(vec3) ~= specialRun.source then
                  entry.landedAt = now
                  zoneSupplyEnqueueRemoval(staticObj, ZONE_SUPPLY_NOZONE_TTL)
                end
              elseif entry._wasUnloaded and entry.transferRun then
                transferReceipts=Foothold_ctld.upgradeTransfers.settled(entry,vec3,transferReceipts)
              elseif entry._wasUnloaded then

              local skipNoZoneLookup = entry._noZoneNextCheckAt and now < entry._noZoneNextCheckAt
              local zoneContainer = nil

              if not skipNoZoneLookup then
                zoneContainer = Foothold_ctld.SupplyCargo.FindSupplyZone(vec3)
              end

              local zoneName = zoneContainer and zoneContainer.zone or nil
              if entry._isC130 then
                c130SupplyLogOnce(entry, key, "_fhLogGround", "GROUND", string.format("agl=%.2f zone=%s", agl, tostring(zoneName or "NONE")))
              end
              if zoneName then
                local bcZone = bc:getZoneByName(zoneName)
                local zoneObj = bcZone or zoneContainer
                if CTLD_Logging_DEEP then
                  local zoneSide = zoneObj and zoneObj.side or "?"
                  local zoneActive = zoneObj and zoneObj.active or false
                  zoneSupplyDebug(string.format("Crate %s landed in %s side=%s active=%s", tostring(key), tostring(zoneName), tostring(zoneSide), tostring(zoneActive)))
                end
                if entry.pickupZone and zoneName == entry.pickupZone then
                  if entry.deliveryType == "zone" and entry._zoneSupplySourceConsumed == true
                    and entry._zoneSupplySourceZone == zoneName
                  then
                    ClearZoneSupplyLandingState(entry, staticObj)
                    entry._ready = true
                    entry._zoneName = zoneName
                    entry._deleteName = entry._deleteName or getZoneSupplyStaticName(staticObj)
                    entry._deleteKey = entry._deleteKey or getZoneSupplyStaticKey(staticObj) or entry._deleteName
                    readyCount = readyCount + 1
                  elseif entry.deliveryType == "warehouse" and entry.warehouseMeta and WarehouseLogistics == true then
                    ClearZoneSupplyLandingState(entry, staticObj)
                    entry._ready = true
                    entry._zoneName = zoneName
                    entry._deleteName = entry._deleteName or getZoneSupplyStaticName(staticObj)
                    entry._deleteKey = entry._deleteKey or getZoneSupplyStaticKey(staticObj) or entry._deleteName
                    if CTLD_Logging_DEEP then
                      zoneSupplyDebug(string.format("[ZoneSupply] Ready key=%s zone=%s type=%s pickup=%s", tostring(key), tostring(zoneName), tostring(entry.deliveryType), tostring(entry.pickupZone)))
                    end
                    readyCount = readyCount + 1
                  else
                    if not entry.warnedSameZone then
                      --sendZoneSupplyMessage(entry, string.format("[CTLD] Deliver zone supplies to a zone other than %s.", zoneName))
                      entry.warnedSameZone = true
                    end
                  end
                else
                  if bcZone and bcZone.active then
                    ClearZoneSupplyLandingState(entry, staticObj)
                    entry._ready = true
                    entry._zoneName = zoneName
                    entry._deleteName = entry._deleteName or getZoneSupplyStaticName(staticObj)
                    entry._deleteKey = entry._deleteKey or getZoneSupplyStaticKey(staticObj) or entry._deleteName
                    if CTLD_Logging_DEEP then
                      zoneSupplyDebug(string.format("[ZoneSupply] Ready key=%s zone=%s type=%s pickup=%s", tostring(key), tostring(zoneName), tostring(entry.deliveryType), tostring(entry.pickupZone))) -- custom
                    end
                    readyCount = readyCount + 1
                  else
                    if (not bcZone) and entry.deliveryType == "zone"
                      and (pvpEnabled and getBuiltFarpSupplyRecord(zoneName, coalition.side.BLUE)
                        or not pvpEnabled and getBuiltFarpSupplyRecord(zoneName)) then
                      ClearZoneSupplyLandingState(entry, staticObj)
                      entry._ready = true
                      entry._zoneName = zoneName
                      entry._deleteName = entry._deleteName or getZoneSupplyStaticName(staticObj)
                      entry._deleteKey = entry._deleteKey or getZoneSupplyStaticKey(staticObj) or entry._deleteName
                      if CTLD_Logging_DEEP then
                        zoneSupplyDebug(string.format("[ZoneSupply] Ready key=%s zone=%s type=%s pickup=%s", tostring(key), tostring(zoneName), tostring(entry.deliveryType), tostring(entry.pickupZone)))
                      end
                      readyCount = readyCount + 1
                    elseif (not bcZone) and entry.deliveryType == "warehouse" and entry.warehouseMeta and WarehouseLogistics == true and isCtldSupplyZoneName(zoneName) then
                      local storage
                      if pvpEnabled then
                        local farp, native = getBuiltFarpSupplyRecord(zoneName, Foothold_ctld.coalition)
                        if farp then
                          storage = Foothold_ctld.GetFarpCargoStorage(farp, native)
                        end
                      else
                        storage = getZoneStorageHandle(zoneName)
                      end
                      if storage then
                        ClearZoneSupplyLandingState(entry, staticObj)
                        entry._ready = true
                        entry._zoneName = zoneName
                        entry._deleteName = entry._deleteName or getZoneSupplyStaticName(staticObj)
                        entry._deleteKey = entry._deleteKey or getZoneSupplyStaticKey(staticObj) or entry._deleteName
                        if CTLD_Logging_DEEP then
                          zoneSupplyDebug(string.format("[ZoneSupply] Ready key=%s zone=%s type=%s pickup=%s", tostring(key), tostring(zoneName), tostring(entry.deliveryType), tostring(entry.pickupZone)))
                        end
                        readyCount = readyCount + 1
                      else
                        if CTLD_Logging_DEEP then
                          zoneSupplyDebug(string.format("Crate %s in zone %s but zone inactive; clearing", tostring(key), tostring(zoneName)))
                        end
                        entry.landedAt = entry.landedAt or now
                        if not entry._inactiveRemovalScheduled then
                          zoneSupplyEnqueueRemoval(staticObj, ZONE_SUPPLY_INACTIVE_TTL)
                          entry._inactiveRemovalScheduled = true
                        end
                        local age = now - entry.landedAt
                        if age <= ZONE_SUPPLY_INACTIVE_TTL then
                          local last = entry._lastInactiveLog or 0
                          if (now - last) >= 30 then
                            if CTLD_Logging_DEEP then
                              zoneSupplyDebug(string.format("Crate %s in zone %s but inactive; keep tracking (%.0fs left)", tostring(key), tostring(zoneName), ZONE_SUPPLY_INACTIVE_TTL - age))
                            end
                            entry._lastInactiveLog = now
                          end
                        else
                          if CTLD_Logging_DEEP then
                            zoneSupplyDebug(string.format("Crate %s in zone %s inactive for %.0fs; clearing", tostring(key), tostring(zoneName), age))
                          end
                          removeTrackedZoneSupply(key)
                        end
                      end
                    else
                      if CTLD_Logging_DEEP then
                        zoneSupplyDebug(string.format("Crate %s in zone %s but zone inactive; clearing", tostring(key), tostring(zoneName)))
                      end
                      entry.landedAt = entry.landedAt or now
                      if not entry._inactiveRemovalScheduled then
                        zoneSupplyEnqueueRemoval(staticObj, ZONE_SUPPLY_INACTIVE_TTL)
                        entry._inactiveRemovalScheduled = true
                      end
                      local age = now - entry.landedAt
                      if age <= ZONE_SUPPLY_INACTIVE_TTL then
                        local last = entry._lastInactiveLog or 0
                        if (now - last) >= 30 then
                          if CTLD_Logging_DEEP then
                            zoneSupplyDebug(string.format("Crate %s in zone %s but inactive; keep tracking (%.0fs left)", tostring(key), tostring(zoneName), ZONE_SUPPLY_INACTIVE_TTL - age))
                          end
                          entry._lastInactiveLog = now
                        end
                      else
                        if CTLD_Logging_DEEP then
                          zoneSupplyDebug(string.format("Crate %s in zone %s inactive for %.0fs; clearing", tostring(key), tostring(zoneName), age))
                        end
                        removeTrackedZoneSupply(key)
                      end
                    end
                  end
                end
              else
                entry.landedAt = entry.landedAt or now
                if not skipNoZoneLookup then
                  entry._noZoneNextCheckAt = now + ZONE_SUPPLY_NOZONE_RECHECK
                end
                if not entry._noZoneRemovalScheduled then
                  if entry._airdropGroundPickup and entry.unitName and not entry._isC130 then
                    Foothold_ctld.SupplyCargo.ParkRecoveredCrate(entry)
                  end
                  local native = staticObj:GetDCSObject()
                  entry._noZoneRemovalScheduled = zoneSupplyEnqueueRemoval(staticObj, ZONE_SUPPLY_NOZONE_TTL, nil, entry, key, vec3, native)
                  if not skipNoZoneLookup and entry._isC130 and entry.detached and entry._careerAirdropped
                    and (entry.deliveryType == "zone" or entry.deliveryType == "warehouse")
                    and math.abs(agl) <= ZONE_SUPPLY_AGL_THRESHOLD
                    and entry._initialCrateLife and entry._initialCrateLife > 0
                  then
                    if native and native:isExist() and native:getLife() == entry._initialCrateLife then
                      local missionId = native:getID()
                      if not groundCrewCarriers then
                        groundCrewCarriers, blueSupplyPlayers = getGroundCrewSupplyCarriers(coalition.side.BLUE)
                      end
                      if not groundCrewCarriers[missionId] then
                        Foothold_ctld:_replaceSettledC130Airdrop(key, entry, cargo, native, missionId, vec3, ground, now)
                      end
                    end
                  end
                end
                local age = now - entry.landedAt
                if age <= ZONE_SUPPLY_NOZONE_TTL then
                  local last = entry._lastNoZoneLog or 0
                  if (now - last) >= 30 then
                    if CTLD_Logging_DEEP then
                      zoneSupplyDebug(string.format("Crate %s landed but no zone found; keep tracking (%.0fs left)", tostring(key), ZONE_SUPPLY_NOZONE_TTL - age))
                    end
                    entry._lastNoZoneLog = now
                  end
                else
                  if CTLD_Logging_DEEP then
                    zoneSupplyDebug(string.format("Crate %s landed but no zone for %.0fs; awaiting removal", tostring(key), age))
                  end
                end
              end
            end
              end
          else
            if entry.wasAirborne and CTLD_Logging_DEEP then
              local dtype = entry.deliveryType or (entry.warehouseMeta and "warehouse") or "zone"
              zoneSupplyDebug(string.format("Crate %s still airborne agl=%.2f type=%s", tostring(key), agl, tostring(dtype)))
            end
          end
          end
          if captureLanded then
            captureReceipts = captureReceipts or {}
            local landed = captureReceipts[entry.airbaseKit] or {}
            captureReceipts[entry.airbaseKit] = landed
            landed[entry] = true
          end
        end
      end
    end
  if captureReceipts then Foothold_ctld.SendAirbaseCaptureReceipts(captureReceipts) end
  if transferReceipts then Foothold_ctld.upgradeTransfers.sendLandingReceipts(transferReceipts) end
  if processed then rebuildZoneSupplyOnboardCache() end
  return readyCount
end
end

function Foothold_ctld.SupplyCargo.DeliverBuiltFarpSupply(key, entry, staticObj, zoneName, farpSupplyRecord, deliveryZone)
  addBuiltFarpSupplyStock(farpSupplyRecord, 1)
  Foothold_ctld:_recordCareerSupply(entry, bc.CAREER_STAT.FarpSupplyUnits, false)
  zoneSupplyEnqueueRemoval(staticObj, 0)
  c130SupplyLogOnce(entry, key, "_fhLogDeliver", "DELIVER", string.format("zone=%s verb=stocked", tostring(zoneName)))
  local pname = resolveZoneSupplyPlayer(entry)
  if pname then
    trigger.action.outTextForCoalition(2, L10N:Format("CTLD_SUPPLIES_DELIVERED_BY", ctldLocalizedCargoLabel(L10N, entry.cargoName or "Zone supplies"), zoneName, tostring(pname)), 15)
    if bc.playerContributions[2][pname] ~= nil then
      bc:addContribution(pname, 2, 150)
      bc:addTempStat(pname, "Zone supply delivery", 1)
    end
  end
  simulateLandingForEntryIfOnGround(entry, zoneName, deliveryZone or farpSupplyRecord.mooseZone or getSupplyZoneWrapper(zoneName))
  removeTrackedZoneSupply(key)
end

zoneSupplyApplyOne = function(key, returnUntouched)
  local entry = zoneSupplyCrates[key]
  if not entry then return end

  local pvpWarehouse = GlobalSettings.pvpEnabled == true and entry.deliveryType == "warehouse"
  local cargo = entry.cargo
  local managedWarehouse = entry.deliveryType == "warehouse" and WarehouseWeaponLocationPolicy.active
  if entry.deliveryType == "warehouse" and (not cargo or not cargo._warehouseDebitItems or cargo._warehouseSettlementStatus
    or cargo._warehouseSourceSide ~= Foothold_ctld.coalition) then
    if cargo then cargo._warehouseSettlementStatus = cargo._warehouseSettlementStatus or "discarded" end
    zoneSupplyDestroyNow(key, entry, entry._zoneName or entry.pickupZone, "not available")
    return
  end
  local staticObj = (cargo and cargo.GetPositionable and cargo:GetPositionable()) or entry.static
  if not staticObj or not staticObj:IsAlive() then
    Foothold_ctld.SupplyCargo.DestroyMissingStatic(staticObj)
    removeTrackedZoneSupply(key)
    return
  end

  local coord = staticObj:GetCoordinate()
  if not coord then return end
  local vec3 = coord:GetVec3()
  if not vec3 then return end

  local ground = land.getHeight({ x = vec3.x, y = vec3.z })
  local agl = vec3.y - ground
  if not returnUntouched and entry._isC130 and (not entry.detached or not entry._wasUnloaded) then
    return
  end
  if agl > ZONE_SUPPLY_AGL_THRESHOLD and not entry._wasUnloaded then
    return
  end

  local zoneName = returnUntouched and entry.pickupZone or entry._zoneName
  local zoneContainer = nil
  local deliveryZone
  if not zoneName then
    zoneContainer = Foothold_ctld.FindSupplyZoneOrFarp(vec3)
    zoneName = zoneContainer and zoneContainer.zone or nil
  end
  if not zoneName and supplyZones and ZONE then
    for i = 1, #supplyZones do
      local zName = supplyZones[i]
      local mooseZone = getSupplyZoneWrapper(zName)
      if mooseZone and mooseZone:IsCoordinateInZone(coord) then
        zoneName = zName
        deliveryZone = mooseZone
        break
      end
    end
  end
  if not zoneName then
    return
  end
  if entry.pickupZone and zoneName == entry.pickupZone then
    if entry.deliveryType == "zone" and entry._zoneSupplySourceConsumed == true
      and entry._zoneSupplySourceZone == zoneName
    then
      if refundPlayerZoneSupplyStock(entry) then
        local sObj = (entry.cargo and entry.cargo.GetPositionable and entry.cargo:GetPositionable()) or entry.static
        zoneSupplyEnqueueRemoval(sObj, 0)
        local grp = resolveZoneSupplyGroup(entry.groupName)
        local T = grp and getCtldGroupTranslator(grp) or getFootholdLocalization():ForLocale()
        sendZoneSupplyMessage(entry, T:Format("CTLD_SUPPLIES_RETURNED_TO_ZONE", ctldLocalizedCargoLabel(T, entry.cargoName or "Zone supplies"), zoneName))
        removeTrackedZoneSupply(key)
      else
        local sourceZone = bc:getZoneByName(zoneName)
        local reason = sourceZone and sourceZone.side == 0 and "neutral zone timeout" or "enemy zone"
        zoneSupplyDestroyNow(key, entry, zoneName, reason)
      end
    elseif entry.deliveryType == "warehouse" and entry.warehouseMeta and WarehouseLogistics == true then
      local meta = entry.warehouseMeta
      if pvpWarehouse then
        local sourceFarp = Foothold_ctld.GetFarpCargoRecord(zoneName)
        local storage
        if sourceFarp then
          local farp, native
          if cargo._warehouseSourceNativeId ~= nil and cargo._warehouseSourceNativeId == sourceFarp.nativeId then
            farp, native = getBuiltFarpSupplyRecord(zoneName, cargo._warehouseSourceSide, sourceFarp)
          end
          if farp then
            local mooseZone = getSupplyZoneWrapper(zoneName)
            if mooseZone and mooseZone:IsCoordinateInZone(coord) then
              storage = Foothold_ctld.GetFarpCargoStorage(farp, native)
            end
          end
        else
        local sourceZone = bc:getZoneByName(zoneName)
        if cargo._warehouseSourceNativeId ~= nil or not sourceZone or not sourceZone.active or sourceZone.side ~= cargo._warehouseSourceSide then
          cargo._warehouseSettlementStatus = "discarded"
          zoneSupplyDestroyNow(key, entry, zoneName, "not available")
          return
        end
        local abName = sourceZone.airbaseName or sourceZone.baseName or zoneName
        storage = STORAGE:FindByName(abName)
        if not storage and abName ~= zoneName then storage = STORAGE:FindByName(zoneName) end
        end
        if not storage then
          cargo._warehouseSettlementStatus = "discarded"
          zoneSupplyDestroyNow(key, entry, zoneName, "no storage")
          return
        end
        if not Foothold_ctld.ApplyWarehouseDebitItems(storage, cargo, zoneName, "return") then
          cargo._warehouseSettlementStatus = cargo._warehouseSettlementStatus or "discarded"
          zoneSupplyDestroyNow(key, entry, zoneName, "no applicable inventory")
          return
        end
      else
        local storage, airbaseName = getZoneStorageHandle(zoneName, true, zoneContainer)
        if not storage or airbaseName ~= cargo._warehouseSourceAirbase or not storage.airbase:isExist()
          or storage.airbase:getID() ~= cargo._warehouseSourceNativeId
          or storage.airbase:getCoalition() ~= cargo._warehouseSourceSide
          or not Foothold_ctld.ApplyWarehouseDebitItems(storage, cargo, zoneName, "return") then
          zoneSupplyDestroyNow(key, entry, zoneName, "no applicable inventory")
          return
        end
      end
      local sObj = (entry.cargo and entry.cargo.GetPositionable and entry.cargo:GetPositionable()) or entry.static
      zoneSupplyEnqueueRemoval(sObj, 0)
      local grp = resolveZoneSupplyGroup(entry.groupName)
      local T = grp and getCtldGroupTranslator(grp) or getFootholdLocalization():ForLocale()
      sendZoneSupplyMessage(entry, T:Format("CTLD_SUPPLIES_RETURNED_TO_ZONE", ctldLocalizedCargoLabel(T, meta.label or "Supplies"), zoneName))
      removeTrackedZoneSupply(key)
    end
    return
  end

  local isCtldZone = false
  local zoneObj = bc and bc:getZoneByName(zoneName) or nil
  local farpSupplyRecord = nil
  local farpWarehouseStorage, managedDestination, managedDestinationName
  if zoneObj then
    if not zoneObj.active then
      return
    end
  else
    if pvpWarehouse then
      if WarehouseLogistics ~= true then return end
      local farp, native = getBuiltFarpSupplyRecord(zoneName, Foothold_ctld.coalition)
      if not farp then return end
      deliveryZone = deliveryZone or farp.mooseZone or getSupplyZoneWrapper(zoneName)
      if not deliveryZone or not deliveryZone:IsCoordinateInZone(coord) then return end
      farpWarehouseStorage = Foothold_ctld.GetFarpCargoStorage(farp, native)
      if not farpWarehouseStorage then return end
      isCtldZone = true
    elseif entry.deliveryType == "zone" then
      if GlobalSettings.pvpEnabled == true then
        farpSupplyRecord = getBuiltFarpSupplyRecord(zoneName, coalition.side.BLUE)
      else
      farpSupplyRecord = getBuiltFarpSupplyRecord(zoneName)
      end
      if not farpSupplyRecord then
        return
      end
    else
      if not (entry.deliveryType == "warehouse" and entry.warehouseMeta) then
        return
      end
      if not isCtldSupplyZoneName(zoneName) then
        return
      end
      if WarehouseLogistics ~= true then
        return
      end
      local storage, airbaseName = getZoneStorageHandle(zoneName, managedWarehouse, false)
      if not storage then
        return
      end
      if managedWarehouse then managedDestination, managedDestinationName = storage, airbaseName end
      isCtldZone = true
    end
  end

  if not isCtldZone and not farpSupplyRecord then
    if zoneObj.side == 1 then
      if pvpWarehouse then cargo._warehouseSettlementStatus = "discarded" end
      zoneSupplyDestroyNow(key, entry, zoneName, "enemy zone")
      return
    end
  end

  if farpSupplyRecord then
    Foothold_ctld.SupplyCargo.DeliverBuiltFarpSupply(key, entry, staticObj, zoneName, farpSupplyRecord, deliveryZone)
    return
  end

  if entry.deliveryType == "warehouse" and entry.warehouseMeta then
    if not isCtldZone then
      if zoneObj.side == 1 then
        zoneSupplyDestroyNow(key, entry, zoneName, "enemy zone")
        return
      end

      if zoneObj.side == 0 then
        if not entry.neutralTimeoutScheduled then
          entry.neutralTimeoutScheduled = true
          timer.scheduleFunction(function()
            if zoneSupplyCrates[key] then
              local z = bc and bc:getZoneByName(zoneName) or nil
              if z and z.side == 2 then
                return -- became friendly; let normal processing deliver
              end
              if pvpWarehouse then cargo._warehouseSettlementStatus = "discarded" end
              zoneSupplyDestroyNow(key, nil, zoneName, "neutral zone timeout")
            end
          end, {}, timer.getTime() + ZONE_SUPPLY_DESTROY_DELAY)
        end
        return
      end

      if zoneObj.side ~= 2 then
        return
      end
    end
    if WarehouseLogistics ~= true then
      if pvpWarehouse then cargo._warehouseSettlementStatus = "discarded" end
      zoneSupplyDestroyNow(key, entry, zoneName, "warehouse logistics disabled")
      return
    end
    local storage, abName
    if farpWarehouseStorage then
      storage, abName = farpWarehouseStorage, zoneName
    elseif pvpWarehouse then
      abName = zoneObj.airbaseName or zoneObj.baseName or zoneName
      storage = STORAGE:FindByName(abName)
      if not storage and abName ~= zoneName then storage = STORAGE:FindByName(zoneName) end
    elseif managedWarehouse then
      storage, abName = managedDestination, managedDestinationName
      if not storage then storage, abName = getZoneStorageHandle(zoneName, true, zoneObj) end
      if storage and (not storage.airbase:isExist() or storage.airbase:getCoalition() ~= cargo._warehouseSourceSide) then storage = nil end
    else
      storage, abName = getZoneStorageHandle(zoneName)
    end
    if not storage then
      if pvpWarehouse then cargo._warehouseSettlementStatus = "discarded" end
      zoneSupplyDestroyNow(key, entry, zoneName, "no storage")
      return
    end
    local meta = entry.warehouseMeta
    if not Foothold_ctld.ApplyWarehouseDebitItems(storage, cargo, zoneName, "delivery") then
      if pvpWarehouse then cargo._warehouseSettlementStatus = cargo._warehouseSettlementStatus or "discarded" end
      zoneSupplyDestroyNow(key, entry, zoneName, "no applicable inventory")
      return
    end
    local staticObj = (entry.cargo and entry.cargo.GetPositionable and entry.cargo:GetPositionable()) or entry.static
    zoneSupplyEnqueueRemoval(staticObj, 0)
    c130SupplyLogOnce(entry, key, "_fhLogDeliver", "DELIVER", string.format("zone=%s verb=warehouse", tostring(zoneName)))
    if not (entry.pickupZone and zoneName == entry.pickupZone) then
      Foothold_ctld:_recordCareerSupply(entry, nil, true)
      local pname = resolveZoneSupplyPlayer(entry)
      local reward = meta.reward or ((meta.categories and #meta.categories > 1) and 100 or 50)
      if pname then
        trigger.action.outTextForCoalition(2, L10N:Format("CTLD_SUPPLIES_DELIVERED_BY", ctldLocalizedCargoLabel(L10N, meta.label or "Supplies"), zoneName, tostring(pname)), 15)
        if warehouseSupplyMissionTargetZone == zoneName and not warehouseSupplyMissionWinner then
          warehouseSupplyMissionWinner = pname
        end
        if bc.playerContributions[2][pname] ~= nil then
          bc:addContribution(pname, 2, reward)
          bc:addTempStat(pname, "Warehouse delivery", 1)
        end
      end
    end
    simulateLandingForEntryIfOnGround(entry, zoneName, isCtldZone and (deliveryZone or getSupplyZoneWrapper(zoneName)))
    removeTrackedZoneSupply(key)
    return
  end

  -- IMPORTANT: re-evaluate side NOW (may have changed after a previous crate captured).
  if zoneObj._pendingCaptureRestore then return end
  if zoneObj.side == 0 then
    local staticName = getZoneSupplyStaticName(staticObj)
    local dcsStatic = staticName and StaticObject.getByName(staticName) or nil
    if not dcsStatic or not dcsStatic:isExist() then
      zoneSupplyDestroyNow(key, entry, zoneName, "not available")
      return
    end
    local joinedCapture = zoneObj.pendingCapture ~= nil
    local pname = resolveZoneSupplyPlayer(entry)
    local carrierUnit = ResolveTrackedCarrierUnit(entry, false)
    local careerAircraftId = entry.aircraftId or Foothold_ctld:_resolveCareerAircraftId(carrierUnit)
    local careerAirdropped = entry._careerAirdropped
    if careerAirdropped == nil then
      careerAirdropped = carrierUnit and carrierUnit:isExist() and Utils.isInAir(carrierUnit) or false
    end
    local accepted, captureStatus = zoneObj:startPendingCapture(coalition.side.BLUE, {
      kind = "static",
      name = staticName,
      position = dcsStatic:getPoint(),
      staticType = dcsStatic:getTypeName(),
      country = dcsStatic:getCountry(),
      destroyOnFinish = true,
      tombstone = true,
      delivery = {
        handler = "blue_ctld_capture_delivery",
        payload = {
          groupName = entry.groupName,
          playerName = pname,
          joinedCapture = joinedCapture,
          careerAircraftId = careerAircraftId,
          careerAirdropped = careerAirdropped == true,
        },
      },
    })
    if accepted then
      c130SupplyLogOnce(entry, key, "_fhLogDeliver", "DELIVER", string.format("zone=%s verb=capturing", tostring(zoneName)))
      simulateLandingForEntryIfOnGround(entry, zoneName)
      if captureStatus ~= "completed" then
        local grp = resolveZoneSupplyGroup(entry.groupName)
        local T = grp and getCtldGroupTranslator(grp) or getFootholdLocalization():ForLocale()
        local actionKey = captureStatus == "started" and "CTLD_ZONE_SUPPLY_ACTION_CAPTURING" or "CTLD_ZONE_SUPPLY_ACTION_QUEUED"
        sendZoneSupplyMessage(entry, T:Format("CTLD_ZONE_SUPPLIES_DELIVERED", T:Get(actionKey), zoneName))
      end
      removeTrackedZoneSupply(key)
    else
      zoneSupplyDestroyNow(key, entry, zoneName, "not available")
    end
    return
  end

  local now = timer.getAbsTime()
  zoneObj:_addExpeditedRegularSupplyStock(1, now)
  local maximum = zoneObj:_regularSupplyMaxStock()
  local ready = math.max(0, math.floor(tonumber(zoneObj._regularSupplyReady) or 0))
  grantZoneBundle(zoneName)
  finalizeZoneSupplyDelivery(key, entry, zoneName, "stocked", "Zone supply delivery", 150, { ready, maximum })
end


function Foothold_ctld.FirePendingZoneSupplyLandings(state, side)
  local batch = state.batch
  if not batch or state.scheduled then return end
  -- Blue closes its batch when the crate queue drains. Red collects through its existing delay.
  if side == coalition.side.BLUE then
    state.batch = nil
  else
    state.scheduled = true
  end
  SCHEDULER:New(nil, function()
    if state.batch == batch then
      state.batch = nil
      state.scheduled = false
    end
    local pilots = state.byPlayer
    for pilot, pending in pairs(batch) do
      if pilots[pilot] == pending then
        pilots[pilot] = nil
        local unit = pending.unit
        if unit:isExist() and unit:getPlayerName() == pilot and not Utils.isInAir(unit)
          and (not pending.deliveryZone or pending.deliveryZone:IsVec3InZone(unit:getPoint())) then
          world.onEvent({
            id = world.event.S_EVENT_LAND,
            time = timer.getAbsTime(),
            initiator = unit,
            initiatorPilotName = pilot,
            initiator_unit_type = unit:getTypeName(),
            initiator_coalition = side,
            skipRewardMsg = true,
          })
        end
      end
    end
    local _, remaining = next(pilots)
    state.pending = remaining
    if not remaining then state.byPlayer = nil end
  end, {}, state.delay, 0)
end

zoneSupplyProcessReadyQueue = function()
  if zoneSupplyProcessRunning then
    zoneSupplyProcessQueued = true
    return
  end

  zoneSupplyProcessRunning = true
  zoneSupplyProcessQueued = false

  local function isNeutralZoneForWarehouse(entry)
    if not entry or entry.deliveryType ~= "warehouse" then return false end
    local zn = entry._zoneName
    if not (zn and bc and bc.getZoneByName) then return false end
    local z = bc:getZoneByName(zn)
    return z and z.side == 0
  end

  local function pickNextKey()
    local bestKey, bestPrio = nil, nil
    local hadAnyReady = false

    for key, entry in pairs(zoneSupplyCrates) do
      if entry and entry._ready then
        hadAnyReady = true

        local isWh = (entry.deliveryType == "warehouse")
        if not isWh then
          local prio = 1
          if (not bestPrio) or prio < bestPrio or (prio == bestPrio and tostring(key) < tostring(bestKey)) then
            bestKey, bestPrio = key, prio
          end
        else
          if bestPrio ~= 1 and not isNeutralZoneForWarehouse(entry) then
            local prio = 2
            if (not bestPrio) or prio < bestPrio or (prio == bestPrio and tostring(key) < tostring(bestKey)) then
              bestKey, bestPrio = key, prio
            end
          end
        end
      end
    end

    return bestKey, hadAnyReady
  end

  local function step()
    local key, hadAnyReady = pickNextKey()

    if not key then
      zoneSupplyProcessRunning = false

      if zoneSupplyProcessQueued then
        zoneSupplyProcessQueued = false
        zoneSupplyProcessReadyQueue()
        return
      end

      Foothold_ctld.FirePendingZoneSupplyLandings(zoneSupplyLandingOnce, coalition.side.BLUE)
      if hadAnyReady then
        local due = timer.getTime() + 3
        if not zoneSupplyRetryScheduled[due] then
          zoneSupplyRetryScheduled[due] = true
          timer.scheduleFunction(function(when)
            zoneSupplyRetryScheduled[when] = nil
            zoneSupplyProcessReadyQueue()
          end, due, due)
        end
        return
      end

      zoneSupplyScheduleCleanup()
      return
    end

    zoneSupplyApplyOne(key)
    timer.scheduleFunction(function() step() end, {}, timer.getTime() + 3)
  end

  step()
end

local function selectOldestUnit(unitTable, cargoName, predicate)
    local oldestIdx, oldestEntry, oldestTimestamp = nil, nil, math.huge
    for idx, entry in ipairs(unitTable) do
        if entry.CargoName == cargoName then
            if (not predicate or predicate(entry)) and entry.Timestamp < oldestTimestamp then
                oldestIdx = idx
                oldestEntry = entry
                oldestTimestamp = entry.Timestamp
            end
        end
    end
    return oldestIdx, oldestEntry, oldestTimestamp
end

local function destroyTrackedGroup(entry)
  if not entry or not entry.groupName then return end
  local dcsGroup = GROUP:FindByName(entry.groupName)
  if dcsGroup and dcsGroup:IsAlive() then
    dcsGroup:Destroy()
  end
end

local function extractCargoItems(Cargo)
  local items = {}
    local function push(item)
        if item and item.GetName then
            items[#items + 1] = item
        end
    end
    if type(Cargo) ~= "table" then
        return items
    end
    if Cargo.GetName then
        push(Cargo)
        return items
    end
    for _, value in ipairs(Cargo) do
        push(value)
    end
    if #items == 0 then
        for _, value in pairs(Cargo) do
            push(value)
        end
    end
    return items
end

  ---------------------------------------------------------------------------
  -- FARPs: Build + Tracking
  ---------------------------------------------------------------------------

     local FARPFreq = 129
     local FARPName = 1

     local FARPClearnames = {
       [1]="London",
       [2]="Dallas",
       [3]="Paris",
       [4]="Moscow",
       [5]="Berlin",
       [6]="Rome",
       [7]="Madrid",
       [8]="Warsaw",
       [9]="Dublin",
       [10]="Perth",
       [11]="Stockholm",
       }
if GlobalSettings.pvpEnabled == true then
  FARPClearnames.red = { "Minsk", "Kazan", "Kursk", "Tula", "Omsk", "Tomsk", "Perm", "Orel", "Smolensk", "Pskov", "Ryazan" }
else
  FARPClearnames[12] = "Oslo"
end
local SpawnedFARPsFromSave = 0
local NextFarpSaveSeq = 0
local FARP_ZELL_AIRCRAFT = "F-100D"
local FARP_ZELL_AIRCRAFT_AMOUNT = 1073741823
local FARP_ZELL_LIQUID_AMOUNT = 10000000

local function getFarpZellName(farpName)
  local name = tostring(farpName)
  local suffix = name:match("^CTLD FARP (.+)$")
  if suffix then
    return "CTLD FARP ZELL " .. suffix
  end
  return "CTLD FARP ZELL " .. name
end

local function fillFarpZellWarehouse(zellName, isFromSave, expectedRecord, knownStore)
  if (GlobalSettings.pvpEnabled ~= true or expectedRecord == nil) and WarehouseLogistics == true and WarehousePersistence and WarehousePersistence.RegisterExtraAirbase then
    WarehousePersistence.RegisterExtraAirbase(zellName)
  end

  local storage
  if GlobalSettings.pvpEnabled == true and expectedRecord ~= nil then
    if not expectedRecord or expectedRecord.zellName ~= zellName then return end
    if knownStore ~= nil then
      if knownStore == false then return end
      storage = knownStore
    else
      local native = Airbase.getByName(zellName)
      bc:CopyWarehouse(zellName, isFromSave, expectedRecord, native or false, fillFarpZellWarehouse)
      return
    end
  else
    if knownStore ~= nil then
      storage = knownStore
    else
      bc:CopyWarehouse(zellName, isFromSave, nil, nil, fillFarpZellWarehouse)
      return
    end
  end
  if not storage or not storage.warehouse then
    BASE:E("[FARP ZELL] storage not available for " .. tostring(zellName))
    return
  end

  if GlobalSettings.pvpEnabled ~= true or PvPSeparateAircraftLists ~= true then
    storage:SetItem(FARP_ZELL_AIRCRAFT, FARP_ZELL_AIRCRAFT_AMOUNT)
    storage:SetItem("F-104G", FARP_ZELL_AIRCRAFT_AMOUNT)
  end
  storage:SetLiquid(STORAGE.Liquid.JETFUEL, FARP_ZELL_LIQUID_AMOUNT)
  storage:SetLiquid(STORAGE.Liquid.GASOLINE, FARP_ZELL_LIQUID_AMOUNT)
  storage:SetLiquid(STORAGE.Liquid.DIESEL, FARP_ZELL_LIQUID_AMOUNT)
  storage:SetLiquid(STORAGE.Liquid.MW50, FARP_ZELL_LIQUID_AMOUNT)
end

local function spawnFarpZell(FName, coord, isFromSave, expectedRecord, knownNative)
  local zellName = getFarpZellName(FName)
  local pvpOwned = GlobalSettings.pvpEnabled == true and expectedRecord ~= nil
  if pvpOwned and not bc:getDynamicFarpAirbase(expectedRecord, knownNative) then return nil end
  local existingZell
  if pvpOwned then existingZell = Airbase.getByName(zellName) else existingZell = AIRBASE:FindByName(zellName) end
  if existingZell then
    if pvpOwned then
      if expectedRecord.zellName ~= zellName or expectedRecord.zellNativeId == nil or existingZell:getID() ~= expectedRecord.zellNativeId or existingZell:getCoalition() ~= expectedRecord.side then return nil end
      existingZell:autoCapture(true)
      SCHEDULER:New(nil, function() fillFarpZellWarehouse(zellName, isFromSave, expectedRecord) end, {}, 1)
    else
      SCHEDULER:New(nil, function() fillFarpZellWarehouse(zellName, isFromSave) end, {}, 1)
    end
    if isFromSave then WarehousePersistence.RegisterExtraAirbase(zellName) end
    return zellName
  end

  local ammoCoord = STATIC:FindByName("AMMO - " .. FName):GetCoordinate()
  local windCoord = STATIC:FindByName("WINDSOCK - " .. FName):GetCoordinate()
  local ammoBearing = coord:HeadingTo(ammoCoord)
  local windBearing = coord:HeadingTo(windCoord)
  local step = (windBearing - ammoBearing + 360) % 360
  if step > 180 then step = step - 360 end
  local zellBearing = (windBearing + step + 360) % 360
  local windPoint = windCoord:GetVec3()
  local farpPoint = coord:GetVec3()
  local dx = windPoint.x - farpPoint.x
  local dz = windPoint.z - farpPoint.z
  local zellDistance = math.sqrt(dx * dx + dz * dz)
  local zellCoord = coord:Translate(zellDistance, zellBearing)
  local zellPoint = zellCoord:GetVec3()
  local x = zellPoint.x
  local z = zellPoint.z
  local y = land.getHeight({ x = x, y = z })


  local groupData = {
    visible = true,
    hidden = false,
    x = x,
    y = z,
    name = zellName,
    units = {
      [1] = {
        tasks = {},
        category = "Heliports",
        type = "Zell",
        shape_name = "ZELL",
        rate = 50,
        x = x,
        y = z,
        alt = y,
        name = zellName,
        heading = math.rad(zellBearing),
        dead = false,
        dynamicSpawn = true,
        allowHotStart = true,
      },
    },
  }

  local zellZone
  if pvpOwned then
    zellZone = ZONE:FindByName(zellName)
    if zellZone then zellZone:UpdateFromVec2({ x = x, y = z }, 150) else zellZone = ZONE_RADIUS:New(zellName, { x = x, y = z }, 150, false) end
  end

  local spawned = coalition.addGroup(pvpOwned and expectedRecord.country or country.id.USA, -1, groupData)
  if not spawned then
    BASE:E("[FARP ZELL] failed to spawn " .. tostring(zellName))
    return nil
  end
  world.onEvent({ id = EVENTS.Birth, time = timer.getTime(), initiator = spawned })
  if pvpOwned then
    local native = Airbase.getByName(zellName)
    local nativeId = native and native:getID()
    if not native or nativeId == nil or native:getCoalition() ~= expectedRecord.side then return nil end
    native:autoCapture(true)
    local zellAirbase = AIRBASE:FindByName(zellName)
    local numericNativeId = tonumber(nativeId)
    zellAirbase.AirbaseID = zellAirbase.AirbaseID < 0 and -numericNativeId or numericNativeId
    local airbaseZone = zellAirbase:GetZone() or zellZone
    zellAirbase.AirbaseZone = airbaseZone
    airbaseZone:UpdateFromVec3(native:getPoint())
    expectedRecord.zellName, expectedRecord.zellNativeId = zellName, nativeId
    SCHEDULER:New(nil, function() fillFarpZellWarehouse(zellName, isFromSave, expectedRecord) end, {}, 1)
  else
    SCHEDULER:New(nil, function() fillFarpZellWarehouse(zellName, isFromSave) end, {}, 1)
  end
  if isFromSave then WarehousePersistence.RegisterExtraAirbase(zellName) end
  return zellName
end


function BuildAFARP(Coordinate, stamp)
  local pvpEnabled = GlobalSettings.pvpEnabled == true
  if pvpEnabled and bc._persistenceResetPending then return false end
  local farpPoint = Coordinate:GetVec3()
  local zone = bc:getZoneOfPoint(farpPoint)
  if zone and (pvpEnabled or zone.active) then
    if pvpEnabled then return false end
    return
  end
  local ownerSide, ownerCountry, ownerCtld
  if pvpEnabled then
    if type(stamp) ~= "table" or (stamp.ownerSide ~= 1 and stamp.ownerSide ~= 2) or stamp.country == nil then return false end
    ownerSide, ownerCountry = stamp.ownerSide, stamp.country
    ownerCtld = ownerSide == 1 and Foothold_redCtld or Foothold_ctld
    local activeCount = 0
    for i = 1, #BuiltFARPCoordinates do
      local record = BuiltFARPCoordinates[i]
      if record.side == ownerSide and bc:getDynamicFarpAirbase(record) then activeCount = activeCount + 1 end
    end
    if activeCount >= 3 then return false end
  end
  local saveName = nil
  local saveSeq = nil
  local withZell = false
  local supplyStock = math.max(0, math.floor(tonumber(CTLDSupplyCapacity) or 1))
  if type(stamp) == "table" then
    saveName = stamp.name
    saveSeq = stamp.seq or stamp.timestamp
    withZell = stamp.zell == true
    if stamp.supplyStock ~= nil then
      supplyStock = math.max(0, math.floor(tonumber(stamp.supplyStock) or 0))
    end
  else
    saveSeq = stamp
  end
  if not pvpEnabled and saveName then
    saveName = tostring(saveName)
    if not saveName:find("^CTLD FARP ") then saveName = "CTLD FARP " .. saveName end
    if builtFarpSupplyRecordsByName[saveName] then return end
  end
  local isFromSave = (saveSeq ~= nil)
  if isFromSave then
    local skipRestore, nearestEnemyName, nearestEnemyNm
    if pvpEnabled then
      skipRestore, nearestEnemyName, nearestEnemyNm = bc:_restorePointTooFarFromEnemy(farpPoint, 60, ownerSide)
    else
      skipRestore, nearestEnemyName, nearestEnemyNm = bc:_restorePointTooFarFromEnemy(farpPoint, 60)
    end
    if skipRestore then
      BASE:I(string.format("[FARP RESTORE] skip saved FARP=%s nearestEnemy=%s dist=%.1fNm limit=60.0Nm", tostring(saveName), tostring(nearestEnemyName), nearestEnemyNm or -1))
      return
    end

    if not pvpEnabled then
      if SpawnedFARPsFromSave >= MAX_SAVED_FARPS then
        return
      else
        SpawnedFARPsFromSave = SpawnedFARPsFromSave + 1
      end
    end
  end

  if not pvpEnabled then
  if isFromSave then
    saveSeq = tonumber(saveSeq) or 0
    if saveSeq > NextFarpSaveSeq then
      NextFarpSaveSeq = saveSeq
    end
  else
    NextFarpSaveSeq = (NextFarpSaveSeq or 0) + 1
    saveSeq = NextFarpSaveSeq
  end
  end

  local coord          = Coordinate
  local farpNames = pvpEnabled and ownerSide == 1 and FARPClearnames.red or FARPClearnames
  local totalNames = #farpNames
  local FarpNameNumber = ((FARPName - 1) % totalNames) + 1
  local FName          = saveName or farpNames[FarpNameNumber]
  local foundName = false
  if not isFromSave and not saveName then
    local tryIndex = FarpNameNumber
    for i = 1, totalNames do
      local tryName = farpNames[tryIndex]
      if type(tryName) ~= "string" then
        tryName = tostring(tryName)
      end
      if not tryName:find("^CTLD FARP ") then
        tryName = "CTLD FARP " .. tryName
      end
      local nameInUse
      if pvpEnabled then
        nameInUse = Airbase.getByName(tryName)
      else
        nameInUse = builtFarpSupplyRecordsByName[tryName] or AIRBASE:FindByName(tryName)
      end
      if not nameInUse then
        FarpNameNumber = tryIndex
        FName = farpNames[tryIndex]
        foundName = true
        break
      end
      tryIndex = tryIndex + 1
      if tryIndex > totalNames then
        tryIndex = 1
      end
    end
    if not pvpEnabled and not foundName then
      -- Editor and restored FARPs can occupy any names. Start each numbered set at London.
      local index = 0
      repeat
        FarpNameNumber = (index % totalNames) + 1
        FName = "CTLD FARP " .. farpNames[FarpNameNumber] .. " " .. (2 + math.floor(index / totalNames))
        index = index + 1
      until not builtFarpSupplyRecordsByName[FName] and not AIRBASE:FindByName(FName)
    end
  end

  if not pvpEnabled then
    -- Extra map names reuse the original radio callsign IDs.
    FarpNameNumber = ((FarpNameNumber - 1) % 11) + 1
    FARPFreq = FARPFreq + 1
    FARPName = FARPName + 1
  end
  if type(FName) ~= "string" then
    FName = tostring(FName)
  end
  if not FName:find("^CTLD FARP ") then
    FName = "CTLD FARP " .. FName
  end

  local farpVec2, buildZone
  if pvpEnabled then
    if (not saveName and not isFromSave and not foundName) or ((saveName or isFromSave) and Airbase.getByName(FName)) then return false end
    if isFromSave then
      saveSeq = tonumber(saveSeq) or 0
      if saveSeq > NextFarpSaveSeq then NextFarpSaveSeq = saveSeq end
    else
      NextFarpSaveSeq = (NextFarpSaveSeq or 0) + 1
      saveSeq = NextFarpSaveSeq
    end
    FARPFreq = FARPFreq + 1
    FARPName = FARPName + 1
    farpVec2 = coord:GetVec2()
    local farpZone = ZONE:FindByName(FName)
    if farpZone then farpZone:UpdateFromVec2(farpVec2, 150) else ZONE_RADIUS:New(FName, farpVec2, 150, false) end
  else
    buildZone = ZONE_RADIUS:New(FName, coord:GetVec2(), 150, false)
  end


  if Era == "Coldwar" or Era == "Vietnam" then
      UTILS.SpawnFARPAndFunctionalStatics(FName, coord, ENUMS.FARPType.INVISIBLE, pvpEnabled and ownerSide or Foothold_ctld.coalition, pvpEnabled and ownerCountry or country.id.USA, FarpNameNumber, FARPFreq, radio.modulation.AM, nil, nil, nil, 10000, 0,0,nil, true, true, 3, 80, 80)
  else
      UTILS.SpawnFARPAndFunctionalStatics(FName, coord, ENUMS.FARPType.INVISIBLE, pvpEnabled and ownerSide or Foothold_ctld.coalition, pvpEnabled and ownerCountry or country.id.USA, FarpNameNumber, FARPFreq, radio.modulation.AM, nil, nil, nil, 10000, 0,1073741823,nil, true, true, 3, 80, 80)
  end
  local nativeAirbase, nativeId
  if pvpEnabled then
    nativeAirbase = Airbase.getByName(FName)
    nativeId = nativeAirbase and nativeAirbase:getID()
    if not nativeAirbase or nativeId == nil or nativeAirbase:getCoalition() ~= ownerSide then return false end
    nativeAirbase:autoCapture(true)
    local farpAirbase = AIRBASE:FindByName(FName)
    local numericNativeId = tonumber(nativeId)
    farpAirbase.AirbaseID = farpAirbase.AirbaseID < 0 and -numericNativeId or numericNativeId
    farpAirbase:GetZone():UpdateFromVec3(nativeAirbase:getPoint())
  end
  if withZell and not pvpEnabled then
    spawnFarpZell(FName, coord, isFromSave)
  end
  if pvpEnabled then
    ownerCtld:AddCTLDZone(FName, CTLD.CargoZoneType.LOAD, ownerSide == 1 and SMOKECOLOR.Red or SMOKECOLOR.Blue, true, false)
    MESSAGE:New(L10N:Format("DYNAMIC_FARP_IN_OPERATION", FName), 15):ToCoalition(ownerSide)
  else
    Foothold_ctld:AddCTLDZone(FName, CTLD.CargoZoneType.LOAD, SMOKECOLOR.Blue, true, false)
    MESSAGE:New(L10N:Format("DYNAMIC_FARP_IN_OPERATION", FName), 15):ToBlue()
  end
  Foothold_ctld:RemoveStockCrates("CTLD_TROOP_FOB", 1)

  local farpRecord = {
    name = FName,
    coord = Coordinate,
    seq = saveSeq,
    timestamp = saveSeq, -- kept for backward compatibility with older code
    zell = withZell,
    supplyStock = supplyStock,
  }
  if pvpEnabled then
    farpRecord.side, farpRecord.country = ownerSide, ownerCountry
    farpRecord.nativeId = nativeId
    farpRecord.x, farpRecord.z = farpVec2.x, farpVec2.y
  end
  table.insert(BuiltFARPCoordinates, farpRecord)
  builtFarpSupplyRecordsByName[FName] = farpRecord

  if pvpEnabled then
    bc:registerDynamicFarp(FName, coord, ownerSide, farpRecord)
  else
    bc:registerDynamicFarp(FName, coord, Foothold_ctld.coalition)
  end
  if pvpEnabled and withZell then
    farpRecord.zell = spawnFarpZell(FName, coord, isFromSave, farpRecord, nativeAirbase) ~= nil
  end

if WarehouseLogistics == true and WarehousePersistence and WarehousePersistence.RegisterExtraAirbase then
  WarehousePersistence.RegisterExtraAirbase(FName)
end

  SCHEDULER:New(nil, function()
    if pvpEnabled then
      local currentNative = bc:getDynamicFarpAirbase(farpRecord)
      if not currentNative then
        local startup = WarehousePersistence._startupFarpRestore
        if isFromSave and startup then WarehousePersistence.CompleteFarpStartupRestore(startup, FName, false) end
        return
      end
      bc:CopyWarehouse(FName, isFromSave, farpRecord, currentNative)
    else
      bc:CopyWarehouse(FName, isFromSave)
    end
    if not isFromSave and type(stamp) == "table" and stamp.landingUnit and bc.playerRewardsOn then
      local builderUnit = stamp.landingUnit
      if builderUnit:isExist() and not Utils.isInAir(builderUnit) then
        bc:_handleRewardPlayerLanding(builderUnit, stamp.landingPlayerName, pvpEnabled and ownerSide or 2, stamp.landingGroupId, stamp.landingGroupName, nil, true)
      end
    end
  end, {}, 1)

  if not NextMarkupId then NextMarkupId = 120000 end
  local markId = NextMarkupId; NextMarkupId = NextMarkupId + 1
  if pvpEnabled then farpRecord.supplyCircleId = markId end
  trigger.action.circleToAll(pvpEnabled and ownerSide or coalition.side.BLUE, markId, coord:GetVec3(), 150,{0,0,1,1},{0,0,1,0.25},1)
  trigger.action.setMarkupTypeLine(markId, 2)
  trigger.action.setMarkupColor(markId, {0,1,0,1})

  local textId = NextMarkupId; NextMarkupId = NextMarkupId + 1
  local textPoint = {x = coord.x, y = coord.y, z = coord.z + 150}
  local farpLabel
  if pvpEnabled then
    farpLabel = Foothold_ctld:RegisterFarpSupplyStorage(FName, textId, supplyStock, ownerSide, farpRecord, nativeAirbase)
  else
    farpLabel = Foothold_ctld:RegisterFarpSupplyStorage(FName, textId, supplyStock)
  end
  trigger.action.textToAll(pvpEnabled and ownerSide or coalition.side.BLUE, textId, textPoint,pvpEnabled and ownerSide == coalition.side.RED and {0.7,0,0,0.8} or {0,0,0.7,0.8},{0.7,0.7,0.7,0.8},18,true,farpLabel)
  trigger.action.setMarkupText(textId, farpLabel)
  if pvpEnabled then return farpRecord end

  -- Once at construction, accept the closest parked Zone Supplies just outside the circle.
  if not isFromSave and next(zoneSupplyPendingRemoval) then
    local radius, now = buildZone:GetRadius(), timer.getTime()
    local closest, carriers
    local limit = radius + 200
    local best = limit * limit
    for id, removal in pairs(zoneSupplyPendingRemoval) do
      local entry = removal.entry
      if entry and entry.deliveryType == "zone" and entry._wasUnloaded and entry.landedAt
        and entry._noZoneRemovalScheduled == id and zoneSupplyCrates[removal.trackingKey] == entry
        and not entry._ready and not entry._airdropReplacementPending and not entry._airdropSlingProbe
        and entry.pickupZone ~= FName and removal.due > now
        and math.abs(removal.point.x - farpPoint.x) <= limit + 0.5
        and math.abs(removal.point.z - farpPoint.z) <= limit + 0.5 then
        local native = removal.static:GetDCSObject()
        local point = native and native.id_ == removal.nativeId and native:isExist() and native:getPoint()
        if point then
          local dx, dz = point.x - farpPoint.x, point.z - farpPoint.z
          local distance = dx * dx + dz * dz
          if distance > radius * radius and distance <= best
            and not Foothold_ctld.SupplyCargo.MovedSince(removal.point, point)
            and math.abs(point.y - land.getHeight({ x = point.x, y = point.z })) <= ZONE_SUPPLY_AGL_THRESHOLD
            and not Foothold_ctld.SupplyCargo.FindSupplyZone(point) then
            carriers = carriers or Foothold_ctld.SupplyCargo.GroundCrewCarriers(Foothold_ctld.coalition)
            if not carriers[id] then closest, best = removal, distance end
          end
        end
      end
    end
    if closest then
      ClearZoneSupplyLandingState(closest.entry, closest.static)
      Foothold_ctld.SupplyCargo.DeliverBuiltFarpSupply(closest.trackingKey, closest.entry, closest.static, FName, farpRecord, buildZone)
      if not zoneSupplyProcessRunning then
        Foothold_ctld.FirePendingZoneSupplyLandings(zoneSupplyLandingOnce, coalition.side.BLUE)
      end
    end
  end

end



Foothold_ctld.buildRunning = 0

local CTLD_BUILD_REWARD_BY_CARGO = {
  ["FARP"] = { reward = 100, stat = "Built FARP" },
  ["HAWK System"] = { reward = 150, stat = "Built HAWK" },
  ["NASAMS System"] = { reward = 150, stat = "Built NASAMS" },
  ["IRIS T System"] = { reward = 200, stat = "Built IRIS-T" },
}

if GlobalSettings.pvpEnabled == true then
  local standardSamReward = CTLD_BUILD_REWARD_BY_CARGO["HAWK System"].reward
  CTLD_BUILD_REWARD_BY_CARGO["Pantsir S1"] = { reward = standardSamReward, stat = "Built Pantsir S1" }
  CTLD_BUILD_REWARD_BY_CARGO["SA-3 SAM system"] = { reward = standardSamReward, stat = "Built SA-3" }
  CTLD_BUILD_REWARD_BY_CARGO["SA-8"] = { reward = standardSamReward, stat = "Built SA-8" }
  CTLD_BUILD_REWARD_BY_CARGO["Tor M2"] = { reward = standardSamReward, stat = "Built Tor M2" }
end

local CTLD_MERGE_REWARD_BY_PROFILE = {
  HAWK = { reward = 150, stat = "Upgraded HAWK" },
  NASAMS = { reward = 150, stat = "Upgraded NASAMS" },
  IRIS = { reward = 200, stat = "Upgraded IRIS-T" },
}

local function isCtldBuildRewardPlayer(playerName)
  return playerName and playerName ~= "" and playerName ~= "nil" and playerName ~= "None"
end

Foothold_ctld.PlayerCtldStatOverrides = {
  ["HAWK System"] = "CTLD HAWK kill",
  ["NASAMS System"] = "CTLD NASAMS kill",
  ["IRIS T System"] = "CTLD IRIS-T kill",
  ["HIMARS GMLRRS HE GUIDED"] = "CTLD HIMARS kill",
}

Foothold_ctld.PlayerCtldRewards = {
  groupsByName = {},
  unitsById = {},
}

function Foothold_ctld:RemovePlayerCtldRewardGroup(groupName)
  local coverage = self._directorRadarCoverage
  if coverage and coverage.groups[groupName] then self:OnAfterStatus() end
  local registry = self.PlayerCtldRewards
  local entry = registry.groupsByName[groupName]
  if not entry then return false end

  for unitId in pairs(entry.unitIds) do
    registry.unitsById[unitId] = nil
  end
  registry.groupsByName[groupName] = nil
  return true
end

function Foothold_ctld:RemovePlayerCtldRewardUnit(unitId)
  local registry = self.PlayerCtldRewards
  local entry = registry.unitsById[unitId]
  if not entry then return false end

  registry.unitsById[unitId] = nil
  entry.unitIds[unitId] = nil
  if next(entry.unitIds) == nil then
    self:RemovePlayerCtldRewardGroup(entry.groupName)
  end
  return true
end

function Foothold_ctld:RegisterPlayerCtldRewardGroup(Vehicle, cargoName, playerName, knownNativeGroup)
  if not cargoName or not isCtldBuildRewardPlayer(playerName) then return false end

  local groupName = Vehicle:GetName()
  local units
  if GlobalSettings.pvpEnabled == true and knownNativeGroup ~= nil then
    if knownNativeGroup == false then return false end
    units = Vehicle:GetUnits(knownNativeGroup)
  else
    units = Vehicle:GetUnits()
  end
  local statOverride = self.PlayerCtldStatOverrides[cargoName]
  local entry = {
    groupName = groupName,
    playerName = playerName,
    stat = statOverride or ("CTLD " .. cargoName .. " kill"),
    unitIds = {},
  }

  if GlobalSettings.pvpEnabled == true then entry.ownerSide = self.coalition end

  self:RemovePlayerCtldRewardGroup(groupName)
  if units == nil then return false end
  for _, unit in ipairs(units) do
    local unitId = unit:GetID()
    if unitId then
      self:RemovePlayerCtldRewardUnit(unitId)
      entry.unitIds[unitId] = true
      self.PlayerCtldRewards.unitsById[unitId] = entry
    end
  end
  if next(entry.unitIds) == nil then return false end

  self.PlayerCtldRewards.groupsByName[groupName] = entry
  return true
end

local function resolveCtldBuildRewardPlayer(Group, Unit)
  local playerName = Unit and Unit.GetPlayerName and Unit:GetPlayerName() or nil
  if isCtldBuildRewardPlayer(playerName) then return playerName end

  local groupName = Group and Group.GetName and Group:GetName() or nil
  local owner = groupName and ctldBuildRewardHelperOwners[groupName] or nil
  if owner and isCtldBuildRewardPlayer(owner.playerName) then
    return owner.playerName
  end

  return nil
end

function Foothold_ctld:_recordBuildCareer(Group, Unit, statId, aircraftMetricId, buildOwner)
  local playerName = buildOwner and buildOwner.playerName
  if playerName == nil then playerName = resolveCtldBuildRewardPlayer(Group, Unit) end
  if not playerName then return end
  local aircraftId
  if buildOwner and buildOwner.playerName then
    aircraftId = buildOwner.aircraftId
    Unit = nil
  else
    aircraftId = self:_resolveCareerAircraftId(Unit)
    local groupName = Group and Group.GetName and Group:GetName() or nil
    local owner = groupName and ctldBuildRewardHelperOwners[groupName] or nil
    if owner and owner.aircraftId then
      aircraftId = owner.aircraftId
    end
  end
  self:_recordCareerAction(playerName, Unit, statId, aircraftMetricId, 1, aircraftId)
  return playerName
end

function Foothold_ctld:_recordAirdroppedBuildCareer(Group, Unit, airDefense)
  local groupName = Group and Group.GetName and Group:GetName() or nil
  local owner = groupName and ctldBuildRewardHelperOwners[groupName] or nil
  if not owner then return end
  self:_recordCareerAction(owner.playerName, Unit, bc.CAREER_STAT.AirdroppedBuilds, bc.CAREER_AIRCRAFT_METRIC.AirdroppedBuilds, 1, owner.aircraftId)
  if airDefense then
    self:_recordCareerAction(owner.playerName, Unit, bc.CAREER_STAT.AirdroppedAirDefenseBuilds, bc.CAREER_AIRCRAFT_METRIC.AirdroppedAirDefenseBuilds, 1, owner.aircraftId)
  end
end

local function awardCtldBuildReward(Group, Unit, rewardDef, knownOwnerSide, knownPlayerName)
  if not rewardDef then return end
  local playerName
  if knownPlayerName ~= nil then
    playerName = knownPlayerName
  else
    playerName = resolveCtldBuildRewardPlayer(Group, Unit)
  end
  local ownerSide = 2
  if GlobalSettings.pvpEnabled == true and knownOwnerSide ~= nil then ownerSide = knownOwnerSide end
  if playerName and bc.playerContributions[ownerSide][playerName] ~= nil then
    bc:addContribution(playerName, ownerSide, rewardDef.reward)
    bc:addTempStat(playerName, rewardDef.stat, 1)
  end
end

do
  local reward = {reward = 300, stat = "Zone capture"}

  local function claimCaptureIfLanded(playerName, side, unit, groupId)
    if unit and unit:isExist() and unit:getPlayerName() == playerName
      and unit:getCoalition() == side and not Utils.isInAir(unit) then
      local group = unit:getGroup()
      bc:_handleRewardPlayerLanding(unit, playerName, side, groupId or group:getID(), group:getName(), nil, true)
    end
  end

  function Foothold_ctld._awardAirbaseCaptureKit(pending)
    local claims = Foothold_ctld.upgradeTransfers.splitCaptureReward(pending.kit, reward)
    if not claims then
      Foothold_ctld.AwardAirbaseCapture(pending.playerName, pending.side, pending.unitName, pending.groupId)
    elseif bc.playerRewardsOn then
      for pilot, unit in pairs(claims) do
        claimCaptureIfLanded(pilot, pending.side, unit)
      end
    end
  end

  function Foothold_ctld.AwardAirbaseCapture(playerName, side, unitName, groupId)
    if not playerName or bc.playerContributions[side][playerName] == nil then return end
    awardCtldBuildReward(nil, nil, reward, side, playerName)
    if bc.playerRewardsOn and unitName then
      claimCaptureIfLanded(playerName, side, Unit.getByName(unitName), groupId)
    end
  end
end

if GlobalSettings.pvpEnabled == true then
  Foothold_ctld._buildRewardByCargo = CTLD_BUILD_REWARD_BY_CARGO
  Foothold_ctld._awardCtldBuildReward = awardCtldBuildReward
end

do
  local buildOwnersByTemplate = setmetatable({}, { __mode = "k" })
  local acceptedBuildOwner
  local spawningBuildOwner
  local cleanUpCrates = Foothold_ctld._CleanUpCrates
  local scheduleBuildStarted = Foothold_ctld.__CratesBuildStarted
  local buildObjectFromCrates = Foothold_ctld._BuildObjectFromCrates
  local scheduleBuildFinished = Foothold_ctld.__CratesBuild

  function Foothold_ctld:_CleanUpCrates(Crates, Build, Number, TraceCtx)
    local result = cleanUpCrates(self, Crates, Build, Number, TraceCtx)
    acceptedBuildOwner = nil
    if not self.buildtime or self.buildtime <= 0 or Build.Type == CTLD_CARGO.Enum.REPAIR then return result end

    local templates = Build.Template
    local primaryTemplate = type(templates) == "table" and templates[1] or templates
    if primaryTemplate == "CTLD_TROOP_FOB" or primaryTemplate == "CTLD_TROOP_FOB_ZELL" then return result end

    -- The multi-build timer copies the build fields but keeps the template list.
    -- Give each accepted job its own list, reusing the private PvP list when available.
    if not (self._pvpProtectedBuilds and self._pvpProtectedBuilds[templates]) then
      local buildTemplates = {}
      if type(templates) == "table" then
        for key, name in pairs(templates) do buildTemplates[key] = name end
      else
        buildTemplates[1] = templates
      end
      Build.Template = buildTemplates
    end
    acceptedBuildOwner = {}
    buildOwnersByTemplate[Build.Template] = acceptedBuildOwner
    return result
  end

  function Foothold_ctld:__CratesBuildStarted(Delay, Group, Unit, CargoName)
    local buildOwner = acceptedBuildOwner
    acceptedBuildOwner = nil
    if buildOwner then
      return scheduleBuildStarted(self, Delay, Group, Unit, CargoName, buildOwner)
    end
    return scheduleBuildStarted(self, Delay, Group, Unit, CargoName)
  end

  function Foothold_ctld:_BuildObjectFromCrates(Group, Unit, Build, Repair, RepairLocation, MultiDrop)
    local templates = Build.Template
    spawningBuildOwner = not Repair and buildOwnersByTemplate[templates] or nil
    if spawningBuildOwner then buildOwnersByTemplate[templates] = nil end
    local result = buildObjectFromCrates(self, Group, Unit, Build, Repair, RepairLocation, MultiDrop)
    spawningBuildOwner = nil
    return result
  end

  function Foothold_ctld:__CratesBuild(Delay, Group, Unit, Vehicle)
    if Group and spawningBuildOwner then
      return scheduleBuildFinished(self, Delay, Group, Unit, Vehicle, spawningBuildOwner)
    end
    return scheduleBuildFinished(self, Delay, Group, Unit, Vehicle)
  end
end

function Foothold_ctld:OnAfterCratesBuildStarted(From, Event, To, Group, Unit, CargoName, buildOwner)

    local groupName = Group and Group:GetName()
    if buildOwner and groupName and not groupName:find("^CTLD_C130_HELPER_") then
        local playerName = resolveCtldBuildRewardPlayer(Group, Unit)
        buildOwner.playerName = playerName or false
        if playerName then buildOwner.aircraftId = self:_resolveCareerAircraftId(Unit) end
    end

    self.buildRunning = self.buildRunning + 1
    self:I(string.format(
        "[BUILD] start running=%d  group=%s  unit=%s  cargo=%s",
        self.buildRunning,
        groupName or "nil",
        Unit  and Unit:GetName()  or "nil",
        CargoName or "nil"))

    if not CargoName then return end

    local obj          = self:_FindCratesCargoObject(CargoName)
    if not obj then return end

    if obj:GetStock() >= 5 then
        self:I(string.format("[RESERVE] stock already >=5 for %s (no action)", CargoName))
        return
    end
    local oldestIdx, victim, oldestTs = selectOldestUnit(GroundUnits, CargoName)
    if oldestIdx and victim then
        self:I(string.format("[RESERVE] DELETE oldest %s ts=%f (group=%s)", CargoName, oldestTs, victim.groupName))
        destroyTrackedGroup(victim)
        if Group then messageCtldToGroup(Group, "CTLD_LIMIT_REACHED_REMOVED_OLDEST", 12, CargoName, CargoName, victim.groupName) end
        table.remove(GroundUnits, oldestIdx)
        self:AddStockCrates(CargoName, 1)
        self:I(string.format("[RESERVE] stock was 0 → +1 refunded for %s", CargoName))
    else
        self:I(string.format("[RESERVE] no existing %s groups to delete", CargoName))
    end
end

function Foothold_ctld:OnAfterCratesBuild(From, Event, To, Group, Unit, Vehicle, buildOwner)
    local pvpEnabled = GlobalSettings.pvpEnabled == true

    if self.buildRunning > 0 then
    self.buildRunning = self.buildRunning - 1
  end
    local currentTime = timer.getTime()
    local replacement = Vehicle._samMergeReplacement
    while replacement do
      Vehicle = replacement
      replacement = Vehicle._samMergeReplacement
    end
    local groupName   = Vehicle:GetName() or "unknown"

    if string.find(groupName,"CTLD_TROOP_FOB_ZELL",1,true) then
        local Coord = Vehicle:GetCoordinate()
        local builderUnit, ownerCountry
        if pvpEnabled then
          builderUnit = Unit and Unit:GetDCSObject()
          if builderUnit then ownerCountry = builderUnit:getCountry() else ownerCountry = Vehicle:GetCountry() end
        end
        Vehicle:Destroy(false)
        local farpBuild = { zell = true }
        if pvpEnabled then farpBuild.ownerSide, farpBuild.country = self.coalition, ownerCountry end
        local builtFarp = BuildAFARP(Coord, farpBuild)
        if pvpEnabled and not builtFarp then return end
        if Group then
          local careerCtld = pvpEnabled and Foothold_ctld or self
          local playerName = careerCtld:_recordBuildCareer(Group, Unit, bc.CAREER_STAT.CtldBuilds, bc.CAREER_AIRCRAFT_METRIC.CtldBuilds)
          if playerName then bc:recordCareerStat(playerName, bc.CAREER_STAT.FarpsBuilt, 1) end
          careerCtld:_recordAirdroppedBuildCareer(Group, Unit, false)
          if pvpEnabled then
            awardCtldBuildReward(Group, Unit, CTLD_BUILD_REWARD_BY_CARGO["FARP"], self.coalition, playerName or false)
          else
            awardCtldBuildReward(Group, Unit, CTLD_BUILD_REWARD_BY_CARGO["FARP"])
          end
          if playerName and bc.playerRewardsOn then
            if not pvpEnabled then builderUnit = Unit and Unit:GetDCSObject() end
            if builderUnit and (Foothold_ctld.C130JTypes[builderUnit:getTypeName()] or builderUnit:getCategoryEx() == _G.Unit.Category.HELICOPTER) and not Utils.isInAir(builderUnit) then
              farpBuild.landingUnit = builderUnit
              farpBuild.landingPlayerName = playerName
              farpBuild.landingGroupId = Group:GetID()
              farpBuild.landingGroupName = Group:GetName()
            end
          end
        end
        return
    end

    if string.find(groupName,"CTLD_TROOP_FOB",1,true) then
        local Coord = Vehicle:GetCoordinate()
        local builderUnit, ownerCountry
        if pvpEnabled then
          builderUnit = Unit and Unit:GetDCSObject()
          if builderUnit then ownerCountry = builderUnit:getCountry() else ownerCountry = Vehicle:GetCountry() end
        end
        Vehicle:Destroy(false)
        local farpBuild = {}
        if pvpEnabled then farpBuild.ownerSide, farpBuild.country = self.coalition, ownerCountry end
        local builtFarp = BuildAFARP(Coord, farpBuild)
        if pvpEnabled and not builtFarp then return end
        if Group then
          local careerCtld = pvpEnabled and Foothold_ctld or self
          local playerName = careerCtld:_recordBuildCareer(Group, Unit, bc.CAREER_STAT.CtldBuilds, bc.CAREER_AIRCRAFT_METRIC.CtldBuilds)
          if playerName then bc:recordCareerStat(playerName, bc.CAREER_STAT.FarpsBuilt, 1) end
          careerCtld:_recordAirdroppedBuildCareer(Group, Unit, false)
          if pvpEnabled then
            awardCtldBuildReward(Group, Unit, CTLD_BUILD_REWARD_BY_CARGO["FARP"], self.coalition, playerName or false)
          else
            awardCtldBuildReward(Group, Unit, CTLD_BUILD_REWARD_BY_CARGO["FARP"])
          end
          if playerName and bc.playerRewardsOn then
            if not pvpEnabled then builderUnit = Unit and Unit:GetDCSObject() end
            if builderUnit and (Foothold_ctld.C130JTypes[builderUnit:getTypeName()] or builderUnit:getCategoryEx() == _G.Unit.Category.HELICOPTER) and not Utils.isInAir(builderUnit) then
              farpBuild.landingUnit = builderUnit
              farpBuild.landingPlayerName = playerName
              farpBuild.landingGroupId = Group:GetID()
              farpBuild.landingGroupName = Group:GetName()
            end
          end
        end
        return
    end

    if not Group then return end

    local cargoName = "unknown"

    local bestCargoData = nil
    local bestTemplateLen = -1
    for _, cargoData in pairs(self.Cargo_Crates) do
      local templates = cargoData and cargoData.Templates or nil
      if type(templates) == "string" then
        templates = { templates }
      end
      if type(templates) == "table" then
        for _, templateName in pairs(templates) do
          local templateText = tostring(templateName or "")
          if templateText ~= "" and string.find(groupName, templateText, 1, true) then
            local tLen = #templateText
            if tLen > bestTemplateLen then
              bestTemplateLen = tLen
              bestCargoData = cargoData
            end
          end
        end
      end
    end
    if bestCargoData then
      cargoName = bestCargoData:GetName()
    end

    local mergeProfile, mergeRole = samMergeResolveComponentProfileRole(Vehicle, cargoName)
    if mergeProfile and mergeRole then
      local mergeDistanceOverride = nil
      if Group and Group.GetName then
        local helperName = Group:GetName() or ""
        if string.find(helperName, "^CTLD_C130_HELPER_") then
          local engineerRange = tonumber(self.EngineerSearch)
          if engineerRange and engineerRange > 0 then
            mergeDistanceOverride = engineerRange
          end
        end
      end
      local merged = samMergeTryMergeComponentIntoNearbySystem(self, Group, Vehicle, cargoName, mergeRole, mergeProfile, mergeDistanceOverride)
      if merged then
        self:_recordBuildCareer(Group, Unit, bc.CAREER_STAT.CtldUpgrades, nil, buildOwner)
        self:_recordAirdroppedBuildCareer(Group, Unit, true)
        awardCtldBuildReward(Group, Unit, CTLD_MERGE_REWARD_BY_PROFILE[mergeProfile.key], nil, buildOwner and buildOwner.playerName)
        return
      end
    end

    local buildPlayerName = self:_recordBuildCareer(Group, Unit, bc.CAREER_STAT.CtldBuilds, bc.CAREER_AIRCRAFT_METRIC.CtldBuilds, buildOwner)
    self:_recordAirdroppedBuildCareer(Group, Unit, CTLD_BUILD_REWARD_BY_CARGO[cargoName] ~= nil)
    if CTLD_BUILD_REWARD_BY_CARGO[cargoName] then
      if buildPlayerName then bc:recordCareerStat(buildPlayerName, bc.CAREER_STAT.AirDefenseBuilt, 1) end
    end
    if GlobalSettings.pvpEnabled == true then
      awardCtldBuildReward(Group, Unit, CTLD_BUILD_REWARD_BY_CARGO[cargoName], self.coalition, buildPlayerName or false)
    else
    awardCtldBuildReward(Group, Unit, CTLD_BUILD_REWARD_BY_CARGO[cargoName], nil, buildOwner and buildOwner.playerName)
    end

    local cargoObject      = self:_FindCratesCargoObject(cargoName)
    local currentStock     = cargoObject and cargoObject:GetStock() or 0
    local configuredMax    = cargoObject and cargoObject:GetStock0() or 999
    self:I(string.format("OnAfterCratesBuild: cargoName=%s, stock0=%d, currentStock=%d", cargoName, configuredMax, currentStock))

    local maxTimestamp = 0
    local builtEntry
    for _, group in ipairs(GroundUnits) do
        if group.CargoName == cargoName then
            if group.Timestamp > maxTimestamp then
                maxTimestamp = group.Timestamp
            end
            group.Stock = currentStock
        end
        if not builtEntry and group.groupName == groupName then
            builtEntry = group
        end
    end

    local newTimestamp = (maxTimestamp > 0) and (maxTimestamp + 1) or currentTime
    if builtEntry then
        builtEntry.Timestamp = newTimestamp
        builtEntry.Stock = currentStock
    else
        table.insert(GroundUnits, {
            groupName  = groupName,
            Timestamp  = newTimestamp,
            CargoName  = cargoName,
            Stock      = currentStock
        })
    end

    self:RegisterPlayerCtldRewardGroup(Vehicle, cargoName, buildPlayerName)
end

adjustWarehouseStockAtZone = function(zoneName, deltaPerItem, categories, knownStorage, knownAirbaseName, capturePhysicalCount, generated)
  if WarehouseLogistics ~= true then return false, "WarehouseLogistics disabled" end
  if not zoneName then return false, "zoneName nil" end
  if type(deltaPerItem) ~= "number" or deltaPerItem == 0 then return false, "invalid deltaPerItem" end
  if not (STORAGE and STORAGE.FindByName) then return false, "STORAGE missing" end
  if not (WEAPONSLIST and WEAPONSLIST.GetItems) then return false, "WEAPONSLIST missing" end

  local storage, abName = knownStorage, knownAirbaseName
  if storage == nil then storage, abName = getZoneStorageHandle(zoneName) end
  if not storage then return false, "storage not found for " .. tostring(zoneName) end

  local cats = categories
  if type(cats) ~= "table" or #cats == 0 then
    cats = WEAPONSLIST.CategoryOrder or {}
  end

  local policy = WarehouseWeaponLocationPolicy.active
  if policy and not abName then abName = storage.airbase:getName() end
  local grant = generated and policy and WarehouseWeaponLocationPolicy.OpenGrant(policy, abName, storage)
  local adjusted = 0
  local skippedLow = 0
  local captureDebit = capturePhysicalCount and GlobalSettings.pvpEnabled == true
  local partialPickup = capturePhysicalCount and not captureDebit
  local debitItems, unlimited
  local forbiddenWeaponsInAllEraSet = {}
  for _, forbiddenWeapon in ipairs(ForbiddWeaponsInAllEra or {}) do
    forbiddenWeaponsInAllEraSet[forbiddenWeapon] = true
  end

  for i = 1, #cats do
    local catKey = cats[i]
    local delta = deltaPerItem * (WAREHOUSE_CATEGORY_MULTIPLIER[catKey] or 1)
    local need = -delta
    local items = getWarehouseItemsForCategory(catKey, partialPickup) or {}


    for j = 1, #items do
      local itemName = items[j]
      if itemName then
        if not forbiddenWeaponsInAllEraSet[itemName]
          and (not policy or not WarehouseWeaponLocationPolicy.IsDenied(policy, abName, itemName)) then
          local current = storage:GetItemAmount(itemName) or 0

          if delta < 0 then
            if partialPickup and current > 0 then
              local take = math.min(current, need)
              if current == 1073741823 then
                unlimited = unlimited or {}
                unlimited[itemName] = true
              else
                storage:SetItem(itemName, current - take)
              end
              debitItems = debitItems or {}
              debitItems[itemName] = take
              adjusted = adjusted + 1
            elseif current >= need then
              storage:SetItem(itemName, current + delta)
              if captureDebit then
                debitItems = debitItems or {}
                debitItems[itemName] = (debitItems[itemName] or 0) + need / capturePhysicalCount
              end
              adjusted = adjusted + 1
            else
              skippedLow = skippedLow + 1
            end
          else
            if not (Era == "Coldwar" and WEAPONSLIST.IsRestricted(itemName)) then
              local addDelta = getStrictSmartWarehouseDelta(itemName, delta)
              if addDelta > 0 and (not grant or WarehouseWeaponLocationPolicy.ForGrant(grant, itemName, addDelta)) then
                storage:SetItem(itemName, current + addDelta)
                adjusted = adjusted + 1
              end
            end
          end
        end
      end
    end
  end

  for _, forbiddenWeapon in ipairs(ForbiddWeaponsInAllEra or {}) do
    storage:SetItem(forbiddenWeapon, 0)
  end

  if CTLD_Logging then
    trigger.action.outText(string.format(
      "[WarehouseAdjust] zone=%s ab=%s delta=%+d adjusted=%d skippedLow=%d",
      tostring(zoneName), tostring(abName), deltaPerItem, adjusted, skippedLow
    ), 15)
    env.info(string.format(
      "[WarehouseAdjust] zone=%s ab=%s delta=%+d adjusted=%d skippedLow=%d",
      tostring(zoneName), tostring(abName), deltaPerItem, adjusted, skippedLow
    ))
  end

  if adjusted == 0 then
    return false, string.format("no items adjusted (skippedLow=%d) at %s", skippedLow, tostring(abName))
  end

  local message = string.format("adjusted=%d skippedLow=%d at %s", adjusted, skippedLow, tostring(abName))
  if unlimited then return true, message, debitItems, unlimited end
  if debitItems then return true, message, debitItems end
  return true, message
end


if GlobalSettings.pvpEnabled == true then
  Foothold_ctld.AdjustWarehouseStockAtZone = adjustWarehouseStockAtZone
end

  function Foothold_ctld.ApplyWarehouseDebitItems(knownStorage, cargo, knownZoneName, kind)
    if cargo._warehouseSettlementStatus or not cargo._warehouseDebitItems then return false end
    if cargo._warehouseSettlementZone and (cargo._warehouseSettlementZone ~= knownZoneName
      or cargo._warehouseSettlementKind ~= kind) then return false end

    local forbidden = {}
    for _, itemName in ipairs(ForbiddWeaponsInAllEra or {}) do forbidden[itemName] = true end
    local items = cargo._warehouseDebitItems
    local itemName, amount = next(items, cargo._warehouseSettlementKey)
    while itemName do
      cargo._warehouseSettlementZone = knownZoneName
      cargo._warehouseSettlementKind = kind
      local name = cargo._warehouseManaged and amount.item or itemName
      if not forbidden[name]
        and not (kind == "delivery" and Era == "Coldwar" and WEAPONSLIST.IsRestricted(name))
      then
        local delta = cargo._warehouseManaged and amount.amount or (kind == "delivery" and getStrictSmartWarehouseDelta(itemName, amount) or amount)
        if delta > 0 then
          local undebited = kind == "return" and cargo._warehouseUnlimited and cargo._warehouseUnlimited[itemName]
          if not undebited and (not cargo._warehouseManaged or knownStorage:GetItemAmount(itemName) ~= 1073741823) then
            knownStorage:AddItem(itemName, delta)
          end
          cargo._warehouseSettlementWritten = true
        end
      end
      cargo._warehouseSettlementKey = itemName
      itemName, amount = next(items, itemName)
    end
    cargo._warehouseSettlementStatus = cargo._warehouseSettlementWritten and "applied" or "discarded"
    return cargo._warehouseSettlementWritten == true
  end


function Foothold_ctld:_prepareManagedWarehousePickup(request, Group, Unit, Cargo, loadZone, ship, count, sets, perSet)
  local origin = ship or loadZone
  local knownZone
  if ship then knownZone = false end
  local side = Group:GetCoalition()
  local meta = request._warehouseMeta
  local required = meta.amount * sets
  local policy = WarehouseWeaponLocationPolicy.active
  local storage, airbaseName, missing, seen, rows
  if policy then
    storage, airbaseName = getZoneStorageHandle(origin, true, knownZone)
    missing, seen, rows = {}, {}, {}
  end
  if not policy then
    local admitted
    admitted, origin, storage, airbaseName = self:CanGetCrates(Group, Unit, Cargo, count, false, false,
      false, false, request.cargoName, meta)
    if not admitted then return false end
  elseif not storage or not storage.airbase:isExist() or storage.airbase:getCoalition() ~= side then
    missing[1] = ctldReasonToken("CTLD_REASON_NO_ITEMS", origin or "warehouse")
  else
    for categoryIndex, category in ipairs(meta.categories) do
      local items = getWarehouseItemsForCategory(category)
      local expected, available = false, 0
      local limit = required * (WAREHOUSE_CATEGORY_MULTIPLIER[category] or 1)
      for _, item in ipairs(items) do
        local identity = WarehouseWeaponLocationPolicy.GetItemIdentity(policy, item)
        local row = seen[identity.id]
        if not row then
          local rule = identity.rule
          local optional = rule and not rule.allowed[airbaseName]
          local eligible = not policy.forbidden[identity.id] and not (Era == "Coldwar" and WEAPONSLIST.IsRestricted(item))
          local stock = eligible and (storage:GetItemAmount(identity.key) or 0) or 0
          row = {key = identity.key, item = item, stock = stock, optional = optional, take = 0}
          seen[identity.id] = row
        end
        if row.category ~= categoryIndex then
          row.category = categoryIndex
          if not row.optional then
            expected = true
            available = available + math.max(0, row.stock)
          end
          local take = row.optional and math.min(limit, math.max(0, row.stock))
            or (row.stock >= limit and limit or 0)
          if take > row.take then
            if row.take == 0 then rows[#rows + 1] = row end
            row.take = take
          end
        end
      end
      if #items == 0 then
        missing[#missing + 1] = ctldReasonToken("CTLD_REASON_NO_ITEMS", category)
      elseif expected and available < required then
        missing[#missing + 1] = ctldReasonToken("CTLD_REASON_INSUFFICIENT_STOCK", category)
      end
    end
  end

  if policy and (#missing > 0 or #rows == 0) then
    local T = getCtldGroupTranslator(Group)
    local label = ctldLocalizedCargoLabel(T, meta.label or request.cargoName)
    local reason = ctldReasonListText(T, #missing > 0 and missing or "not available")
    sendCtldToGroupOrCoalition(Group, "CTLD_WAREHOUSE_NOT_AVAILABLE", 12, label, airbaseName or origin or "warehouse", reason)
    return false
  end

  request.storage, request.origin, request.airbaseName = storage, origin, airbaseName
  request.rows, request.count, request.sets, request.perSet = rows, count, sets, perSet
  request.side, request.paid = side, 0
  request.nativeId = storage.airbase:getID()
  if CTLDCost == true then
    local price = self.GetCargoPrice and self:GetCargoPrice(request.cargoName, Cargo)
    if type(price) ~= "number" then price = priceOf(request.cargoName) or CTLD_DEFAULT_PRICE or 0 end
    if price > 0 then
      local rank = self.GetCargoReqRank and self:GetCargoReqRank(request.cargoName, Cargo)
      if type(rank) ~= "number" then rank = reqRankOf(request.cargoName) or 0 end
      local dcs = Group:GetDCSObject()
      local gid = dcs:getID()
      local charge = price * sets
      if not bc:debit(request.side, charge, gid, dcs, string.format("%dx %s", sets, request.cargoName), rank) then return false end
      request.group, request.groupId = dcs, gid
      request.buyerName = (bc.playerNames and bc.playerNames[gid]) or dcs:getName()
      request.paid = charge
    end
  end
  return true
end

function Foothold_ctld:_indexManagedWarehouseCargo(cargo)
  local name = cargo:GetPositionable():GetName()
  local indexed = self._managedWarehouseCargoByStatic
  if not indexed then
    indexed = {}
    self._managedWarehouseCargoByStatic = indexed
  end
  cargo._warehousePhysicalName = name
  indexed[name] = cargo
end

function Foothold_ctld:_completeManagedWarehousePickup(request, crates)
  local spawned = #crates
  local sets = math.ceil(spawned / request.perSet)
  local refund = request.paid - (request.paid / request.sets) * sets
  if refund > 0 then
    bc:credit(request.side, refund, request.groupId, request.group, "warehouse crate spawn", request.buyerName)
  end
  if spawned == 0 then return 0 end

  local paid = request.paid - refund
  local items, unlimited
  if not request.rows then
    local meta = request._warehouseMeta
    local ok, reason
    ok, reason, items, unlimited = adjustWarehouseStockAtZone(request.origin, -meta.amount * sets, meta.categories,
      request.storage, request.airbaseName, spawned)
    if not ok then
      if paid > 0 then bc:credit(request.side, paid, request.groupId, request.group, "warehouse crate spawn", request.buyerName) end
      for _, cargo in ipairs(crates) do
        cargo._warehouseSettlementStatus = "discarded"
        cargo:GetPositionable():Destroy(false)
      end
      env.info("[Warehouse] Pickup cancelled: " .. reason)
      return 0
    end
  end
  for index, cargo in ipairs(crates) do
    cargo._warehouseManaged = request.rows ~= nil
    cargo._warehouseSourceZone = request.origin
    cargo._warehouseSourceAirbase = request.airbaseName
    cargo._warehouseSourceNativeId = request.nativeId
    cargo._warehouseSourceSide = request.side
    cargo._warehouseDebitItems = spawned == 1 and items or {}
    cargo._warehouseUnlimited = unlimited
    cargo._warehousePaidAmount = math.floor(paid / spawned) + (index <= paid % spawned and 1 or 0)
    cargo._warehousePaidSide = request.side
    cargo._warehousePaidBuyerName = request.buyerName
    if request.rows then self:_indexManagedWarehouseCargo(cargo) end
  end

  if items then
    if spawned > 1 then
      -- Rotate remainders so small quantities do not all go to the first crate.
      local offset = 0
      for item, total in pairs(items) do
        local perCrate, extra = math.floor(total / spawned), total % spawned
        for index, cargo in ipairs(crates) do
          local amount = perCrate + ((index - 1 - offset) % spawned < extra and 1 or 0)
          if amount > 0 then cargo._warehouseDebitItems[item] = amount end
        end
        offset = (offset + extra) % spawned
      end
    end
    return sets
  end

  for _, row in ipairs(request.rows) do
    local perCrate = math.floor(row.take / request.count)
    local extra = row.take % request.count
    local take = perCrate * spawned + math.min(spawned, extra)
    if take > 0 then
      if row.stock ~= 1073741823 then request.storage:SetItem(row.key, row.stock - take) end
      for index, cargo in ipairs(crates) do
        local amount = perCrate + (index <= extra and 1 or 0)
        if amount > 0 then cargo._warehouseDebitItems[row.key] = {item = row.item, amount = amount} end
      end
    end
  end
  return sets
end

function Foothold_ctld:_bindManagedWarehouseDrop(original, replacement, Group, Unit)
  replacement._warehouseManaged = original._warehouseManaged
  replacement._warehouseDebitItems = original._warehouseDebitItems
  replacement._warehouseUnlimited, original._warehouseUnlimited = original._warehouseUnlimited, nil
  replacement._warehouseSourceZone = original._warehouseSourceZone
  replacement._warehouseSourceAirbase = original._warehouseSourceAirbase
  replacement._warehouseSourceNativeId = original._warehouseSourceNativeId
  replacement._warehouseSourceSide = original._warehouseSourceSide
  replacement._warehousePaidAmount = original._warehousePaidAmount
  replacement._warehousePaidSide = original._warehousePaidSide
  replacement._warehousePaidBuyerName = original._warehousePaidBuyerName
  replacement._warehouseSettlementZone = original._warehouseSettlementZone
  replacement._warehouseSettlementKind = original._warehouseSettlementKind
  replacement._warehouseSettlementKey = original._warehouseSettlementKey
  replacement._warehouseSettlementWritten = original._warehouseSettlementWritten
  replacement._warehouseSettlementStatus = original._warehouseSettlementStatus
  original._warehouseDebitItems = nil
  original._warehouseSettlementStatus = "discarded"

  local oldKey = getZoneSupplyCargoTrackingKey(original)
  local entry = zoneSupplyCrates[oldKey]
  if original._warehouseManaged then self:_forgetManagedWarehouseCargo(original) end
  if not replacement._warehouseDebitItems or replacement._warehouseSettlementStatus then return end
  if replacement._warehouseManaged then self:_indexManagedWarehouseCargo(replacement) end
  if entry then
    zoneSupplyCrates[oldKey] = nil
    entry.cargo, entry.static = replacement, replacement:GetPositionable()
    zoneSupplyCrates[getZoneSupplyCargoTrackingKey(replacement)] = entry
  else
    local name = replacement:GetName()
    entry = RegisterTrackedSupplyCargo(replacement, replacement._warehouseSourceZone,
      Group:GetName(), Group:GetID(), Unit:GetPlayerName(), Unit:GetName(), name,
      "warehouse", WAREHOUSE_SUPPLY_TYPES[name], Unit:GetDCSObject())
  end
  if entry then
    entry.wasAirborne, entry._wasUnloaded, entry.detached, entry.attached = true, true, true, false
    entry._lastVec3, entry._ready, entry._zoneName = nil, nil, nil
    entry._deleteName, entry._deleteKey = nil, nil
    refreshZoneSupplyOnboardForEntry(entry)
  end
end

function Foothold_ctld:_forgetManagedWarehouseCargo(cargo)
  local index = self._managedWarehouseCargoByStatic
  local name = cargo._warehousePhysicalName
  if index and name and index[name] == cargo then index[name] = nil end
end

function Foothold_ctld:_updateManagedWarehouseDynamicCargo(event, action)
  local index = self._managedWarehouseCargoByStatic
  local cargo = index and index[event.IniDynamicCargoName]
  if not cargo or not cargo._warehouseDebitItems or cargo._warehouseSettlementStatus then return end
  local dynamic = event.IniDynamicCargo
  if not dynamic or dynamic == cargo._airdropRemovedDynamic
    or (cargo._warehouseDynamic and cargo._warehouseDynamic ~= dynamic) then return end
  local key = getZoneSupplyCargoTrackingKey(cargo)
  local entry = zoneSupplyCrates[key]
  if action == "removed" then
    self:_forgetManagedWarehouseCargo(cargo)
    cargo._warehouseSettlementStatus = "discarded"
    if entry then removeTrackedZoneSupply(key) end
    return
  end
  if action == "loaded" then cargo._warehouseDynamic = dynamic end
  if cargo._warehouseDynamic ~= dynamic then return end
  if not entry then
    local unit = CLIENT:FindByPlayerName(dynamic.Owner)
    if not unit or not unit:IsAlive() then return end
    local group = unit:GetGroup()
    local name = cargo:GetName()
    entry = RegisterTrackedSupplyCargo(cargo, cargo._warehouseSourceZone, group:GetName(), group:GetID(),
      unit:GetPlayerName(), unit:GetName(), name, "warehouse", WAREHOUSE_SUPPLY_TYPES[name], unit:GetDCSObject())
    if not entry then return end
  end
  local unloaded = action == "unloaded"
  if not unloaded and (entry._uncollectedReturn or entry.landedAt) then
    ClearZoneSupplyLandingState(entry, entry.static)
    entry._uncollectedReturn = nil
  end
  cargo.Positionable, entry.static = dynamic, dynamic
  entry.wasAirborne, entry._wasUnloaded, entry.detached, entry.attached = true, unloaded, unloaded, not unloaded
  entry._ready, entry._zoneName, entry._lastVec3 = nil, nil, nil
  entry._deleteName, entry._deleteKey = nil, nil
  if unloaded then
    entry._zoneSupplyCarrierWatch = nil
  else
    local unit = CLIENT:FindByPlayerName(dynamic.Owner)
    Foothold_ctld.SupplyCargo.WatchCarrier(entry, dynamic, unit and unit:GetDCSObject())
  end
  refreshZoneSupplyOnboardForEntry(entry)
end

function Foothold_ctld:CanGetUnits(Group, Unit, Config, quantity, quiet)
  local uname = Config and Config.Name or "none"
  local available, price, reqRank = self:_readCargoPolicy(uname)
  if not available then return false end
  if CTLDCost ~= true then return true end
  local charge = price * (quantity or 1)
  if charge <= 0 or not bc then return true end
  local coal = Group:GetCoalition()
  local dcs = Group:GetDCSObject()
  local gid = dcs:getID()
  if type(bc.debit) == "function" then
    return bc:debit(coal, charge, gid, dcs, uname,reqRank) == true
  end
  bc.accounts[coal] = (bc.accounts[coal] or 0) - charge
  return true
end


function Foothold_ctld:CanGetTroops(Group, Unit, Cargo, quantity, Inject)
    if Inject then return true end
    local name=Cargo and Cargo.GetName and Cargo:GetName() or nil
    if type(name)~="string" then return true end
    local available, price, reqRank = self:_readCargoPolicy(name)
    if not available then return false end
    if self.suppressmessages and tonumber(quantity)==1 then return true end
    if CTLDCost~=true then return true end
    local n=math.max(1,tonumber(quantity)or 1)
    local charge=price*n
    if charge<=0 or not bc then return true end
    local coal=Group:GetCoalition()
    local dcs=Group:GetDCSObject()
    local gid=dcs:getID()
    local reason=(n>1) and string.format("%dx %s",n,name) or name
    if type(bc.debit)=="function" then
    return bc:debit(coal,charge,gid,dcs,reason,reqRank)==true
    end
    bc.accounts[coal]=(bc.accounts[coal] or 0)-charge
  return true
end


do
local sendWarehouseMessage
if GlobalSettings.pvpEnabled == true then
  sendWarehouseMessage = function(group, knownAlive, T, side, key, duration, ...)
    local text = (knownAlive and T or L10N):Format(key, ...)
    if knownAlive then
      MESSAGE:New(text, duration or 15):ToGroup(group)
    else
      trigger.action.outTextForCoalition(side, text, duration or 15)
    end
  end
end

function Foothold_ctld:CanGetCrates(Group, Unit, Cargo, number, drop, pack, quiet, suppressGetEvent, knownCargoName, knownWarehouseMeta, knownPickupZone, knownPickupRecord)
  if drop or pack then return true end
  if not (Cargo and Cargo.GetName) then return true end

  local pvpEnabled = GlobalSettings.pvpEnabled == true
  local request
  local pickupZoneKnown, pickupFarpKnown, pickupNativeKnown
  if pvpEnabled then
    request = Foothold_ctld._warehousePickupRequest
    if request and (request._warehouseOwner ~= self or request._warehouseOriginalCargo ~= Cargo
      or request._pickupUnit ~= Unit or request._pickupRequestNumber ~= number) then request = nil end
    if knownPickupZone ~= nil then
      pickupZoneKnown = knownPickupZone
      if knownPickupRecord == false then return false end
      if knownPickupRecord then
        if knownPickupRecord.side ~= self.coalition or knownPickupRecord.side ~= Unit:GetCoalition() then return false end
        pickupFarpKnown, pickupNativeKnown = getBuiltFarpSupplyRecord(knownPickupZone, self.coalition, knownPickupRecord)
        if not pickupFarpKnown then return false end
      end
    elseif request then
      pickupZoneKnown, pickupFarpKnown, pickupNativeKnown = request._pickupZone, request._pickupRecord, request._pickupNative
      if pickupFarpKnown and not request._pickupNative then return false end
    else
      local inLoad, pickupZone = self:IsUnitInZone(Unit, CTLD.CargoZoneType.LOAD)
      pickupZoneKnown = inLoad and pickupZone or false
      local record = inLoad and Foothold_ctld.GetFarpCargoRecord(pickupZone) or nil
      if record then
        if record.side ~= self.coalition or record.side ~= Unit:GetCoalition() then return false end
        pickupFarpKnown, pickupNativeKnown = getBuiltFarpSupplyRecord(pickupZone, self.coalition, record)
        if not pickupFarpKnown then return false end
      end
    end
  end
  if Cargo.Subcategory == "Warehouse" then
    if pvpEnabled then
      if request then
        if knownCargoName == nil then knownCargoName = request.cargoName end
        if knownWarehouseMeta == nil then knownWarehouseMeta = request._warehouseMeta end
      end
    end
  end
  local cname = knownCargoName
  if cname == nil then cname = Cargo:GetName() end
  if isZoneSupplyCargoName(cname) or (pvpEnabled and Cargo.Subcategory == "Zone supplies") then
    local perSet = Cargo:GetCratesNeeded() or 1
    if perSet < 1 then perSet = 1 end
    local requestNumber = math.floor(tonumber(number) or perSet)
    if requestNumber < 1 then requestNumber = perSet end
    local requestedSets = math.max(1, math.floor((requestNumber + perSet - 1) / perSet))
    local pickupZone
    if pvpEnabled then pickupZone = pickupZoneKnown or nil
    else pickupZone = updateLastPickupZone(Group, Unit) end
    local sourceZone = pickupZone and bc:getZoneByName(pickupZone) or nil
    local sourceFarp
    if pvpEnabled then sourceFarp = pickupFarpKnown or nil
    else sourceFarp = (not sourceZone) and getBuiltFarpSupplyRecord(pickupZone) or nil end

    if sourceFarp then
      local consumed = consumeBuiltFarpSupplyStock(sourceFarp, requestedSets)
      if not consumed then
        local T = (Group and Group.IsAlive and Group:IsAlive()) and getCtldGroupTranslator(Group) or getFootholdLocalization():ForLocale()
        local label = ctldLocalizedCargoLabel(T, "Zone supplies")
        local reasonText = ctldReasonText(T, ctldReasonToken("CTLD_REASON_INSUFFICIENT_STOCK", label))
        sendCtldToGroupOrCoalition(Group, "CTLD_WAREHOUSE_NOT_AVAILABLE", 12, label, tostring(pickupZone), reasonText)
        return false
      end

      if not pvpEnabled or self == Foothold_ctld then
        if pvpEnabled then
          queueZoneSupplyPickupDebit(Group, Unit, cname, pickupZone, requestedSets, 0, "farp", sourceFarp.side, nil, nil, sourceFarp.nativeId)
        else
        queueZoneSupplyPickupDebit(Group, Unit, cname, pickupZone, requestedSets, 0)
        end
      end
      if pvpEnabled then return true, pickupZone, requestedSets, sourceFarp.side, sourceFarp.nativeId end
      return true
    end

    if PlayerZoneSuppliesConsumeStock ~= true then return true end
    if not sourceZone then return true end

    local consumed, available, expeditedConsumed = sourceZone:_consumePlayerRegularSupplyStock(
      requestedSets, coalition.side.BLUE, timer.getAbsTime())
    if not consumed then
      local T = (Group and Group.IsAlive and Group:IsAlive()) and getCtldGroupTranslator(Group) or getFootholdLocalization():ForLocale()
      local label = ctldLocalizedCargoLabel(T, "Zone supplies")
      local reasonText = ctldReasonText(T, ctldReasonToken("CTLD_REASON_INSUFFICIENT_STOCK", label))
      sendCtldToGroupOrCoalition(Group, "CTLD_WAREHOUSE_NOT_AVAILABLE", 12, label, tostring(pickupZone), reasonText)
      return false
    end

    queueZoneSupplyPickupDebit(Group, Unit, cname, pickupZone, requestedSets, expeditedConsumed)
    return true
  end

  if WarehouseLogistics ~= true then return true end
  local meta = knownWarehouseMeta
  if meta == nil then meta = WAREHOUSE_SUPPLY_TYPES[cname] end
  if not meta then return true end
  if pvpEnabled == nil then pvpEnabled = GlobalSettings.pvpEnabled == true end

  local baseAmount = meta.amount
  if type(baseAmount) ~= "number" or baseAmount <= 0 then
    local groupAlive = Group and Group.IsAlive and Group:IsAlive()
    local T = groupAlive and getCtldGroupTranslator(Group) or getFootholdLocalization():ForLocale()
    local label = ctldLocalizedCargoLabel(T, meta.label or cname or "cargo")
    if pvpEnabled then
      sendWarehouseMessage(Group, groupAlive, T, self.coalition, "CTLD_WAREHOUSE_MISCONFIGURED_INVALID_AMOUNT", 12, label)
    else
      sendCtldToGroupOrCoalition(Group, "CTLD_WAREHOUSE_MISCONFIGURED_INVALID_AMOUNT", 12, label)
    end
    return false
end
  
  local perSet = Cargo:GetCratesNeeded() or 1
  if perSet < 1 then perSet = 1 end
  local requestNumber = tonumber(number) or perSet
  requestNumber = math.floor(requestNumber)
  if requestNumber < 1 then requestNumber = perSet end
  local requestedSets = math.floor((requestNumber + perSet - 1) / perSet)
  if requestedSets < 1 then requestedSets = 1 end
  local requiredAmount = baseAmount * requestedSets
  local pickupZone, pickupZoneObject
  if pvpEnabled then
    pickupZone = pickupZoneKnown or nil
    pickupZoneObject = not pickupFarpKnown and pickupZone and bc:getZoneByName(pickupZone) or nil
  else
    pickupZone, pickupZoneObject = updateLastPickupZone(Group, Unit)
  end
  if not pickupZone then return false end
  if pvpEnabled and not pickupFarpKnown and (not pickupZoneObject or not pickupZoneObject.active or pickupZoneObject.side ~= self.coalition) then return false end

  local storage, abName
  if pvpEnabled and pickupFarpKnown then
    abName = pickupFarpKnown.name
    storage = Foothold_ctld.GetFarpCargoStorage(pickupFarpKnown, pickupNativeKnown)
    if not storage then return false end
  elseif pvpEnabled then
    abName = pickupZoneObject.airbaseName or pickupZoneObject.baseName or pickupZone
    storage = STORAGE:FindByName(abName)
    if not storage and abName ~= pickupZone then
      storage = STORAGE:FindByName(pickupZone)
      if storage then abName = pickupZone end
    end
  else
    storage, abName = getZoneStorageHandle(pickupZone)
  end
  local okStock = true
  local failReason = nil

  if not storage then
    okStock = false
    failReason = "no storage"
  else
    local categories = meta.categories or {}
    local partialPickup = not pvpEnabled and knownWarehouseMeta ~= nil
    local missing = {}
    for i = 1, #categories do
      local cat = categories[i]
      local items = getWarehouseItemsForCategory(cat, partialPickup) or {}
      if #items == 0 then
        missing[#missing + 1] = ctldReasonToken("CTLD_REASON_NO_ITEMS", cat)
      else
        local sum = 0
        for j = 1, #items do
          local itemName = items[j]
          local amt = storage:GetItemAmount(itemName) or 0
          if amt > 0 then
            sum = sum + amt
            if partialPickup and sum >= requiredAmount then break end
          end
        end
        if sum < requiredAmount then
          missing[#missing + 1] = ctldReasonToken("CTLD_REASON_INSUFFICIENT_STOCK", cat)
        end
      end
    end
    if #missing > 0 then
      okStock = false
      failReason = missing
    end
  end

  if not okStock then
    local where = tostring(abName or pickupZone or "warehouse")
    local groupAlive = Group and Group.IsAlive and Group:IsAlive()
    local T = groupAlive and getCtldGroupTranslator(Group) or getFootholdLocalization():ForLocale()
    local label = ctldLocalizedCargoLabel(T, meta.label or cname or "cargo")
    local reasonText = ctldReasonListText(T, failReason or "not available")
    if pvpEnabled then
      sendWarehouseMessage(Group, groupAlive, T, self.coalition, "CTLD_WAREHOUSE_NOT_AVAILABLE", 12, label, where, reasonText)
    else
      sendCtldToGroupOrCoalition(Group, "CTLD_WAREHOUSE_NOT_AVAILABLE", 12, label, where, reasonText)
    end
    return false
  end

  -- The physical pickup hook charges once and debits only crates that actually spawn.
  if not pvpEnabled and knownWarehouseMeta then return true, pickupZone, storage, abName end

  if CTLDCost and not pvpEnabled then
    local price = (priceOf and priceOf(cname)) or CTLD_DEFAULT_PRICE or 0
    local reqRank=(reqRankOf and reqRankOf(cname)) or 0
    local charge = price * requestedSets
    if charge > 0 and bc then
      local coal = Group:GetCoalition()
      local dcs = Group:GetDCSObject()
      local gid = dcs:getID()
      local reason = string.format("%dx %s", requestedSets, cname)
      if type(bc.debit) == "function" then
        local ok = bc:debit(coal, charge, gid, dcs, reason, reqRank)
        if not ok then return false end
      else
        bc.accounts[coal] = (bc.accounts[coal] or 0) - charge
      end
    end
  end

  local okAdj, adjMsg, debitItems
  if pvpEnabled then
    okAdj, adjMsg, debitItems = adjustWarehouseStockAtZone(pickupZone, -requiredAmount, meta.categories, storage, abName, requestNumber)
  else
    okAdj, adjMsg = adjustWarehouseStockAtZone(pickupZone, -requiredAmount, meta.categories)
  end
  if CTLD_Logging then
    trigger.action.outText(string.format("[ZoneSupply][Debit][CTLD] %s %s", tostring(okAdj), tostring(adjMsg)), 15)
    env.info("[ZoneSupply][Debit][CTLD] " .. tostring(okAdj) .. " " .. tostring(adjMsg))
  end

  if not okAdj then
    local where = tostring(abName or pickupZone or "warehouse")
    local groupAlive = Group and Group.IsAlive and Group:IsAlive()
    local T = groupAlive and getCtldGroupTranslator(Group) or getFootholdLocalization():ForLocale()
    local label = ctldLocalizedCargoLabel(T, meta.label or cname or "cargo")
    local reasonText = ctldReasonText(T, adjMsg or "debit failed")
    if pvpEnabled then
      sendWarehouseMessage(Group, groupAlive, T, self.coalition, "CTLD_WAREHOUSE_REMOVE_FAILED", 12, label, where, reasonText)
    else
      sendCtldToGroupOrCoalition(Group, "CTLD_WAREHOUSE_REMOVE_FAILED", 12, label, where, reasonText)
    end
    return false
  end

  if pvpEnabled then
    if request then
      request._warehouseStockAdmitted = true
      if request._warehouseQuotePhase == "quoted" then
        request._warehouseQuotedPrice = request._warehouseQuotedPrice + 0
        if request._warehouseQuotedPrice > 0 then
          request._warehousePaidSide = Group:GetCoalition()
          local dcs = Group:GetDCSObject()
          local gid = dcs:getID()
          local buyerName = "Unknown"
          if gid and bc.playerNames and bc.playerNames[gid] then
            buyerName = bc.playerNames[gid]
          elseif dcs and dcs.isExist and dcs:isExist() and dcs.getName then
            buyerName = dcs:getName()
          elseif gid then
            buyerName = "Group " .. tostring(gid)
          end
          request._warehousePaidBuyerName = buyerName
        end
      end
    end
    if self == Foothold_ctld then
      if pickupFarpKnown then
      queueZoneSupplyPickupDebit(Group, Unit, cname, pickupZone, requestNumber, 0, "warehouse", self.coalition, debitItems, request, pickupFarpKnown.nativeId)
      else
      queueZoneSupplyPickupDebit(Group, Unit, cname, pickupZone, requestNumber, 0, "warehouse", self.coalition, debitItems, request)
      end
    end
    if pickupFarpKnown then return true, pickupZone, requestNumber, debitItems, pickupFarpKnown.nativeId end
    return true, pickupZone, requestNumber, debitItems
  end
  return true
end

end

function Foothold_ctld:OnAfterRemoveCratesNearby(From, Event, To, Group, Unit, Cargotable)
  local managed = WarehouseWeaponLocationPolicy.active
  local inzone, loadZone = self:IsUnitInZone(Unit,CTLD.CargoZoneType.LOAD)
  if not inzone and managed then inzone, loadZone = self:IsUnitInZone(Unit,CTLD.CargoZoneType.SHIP) end
  if not inzone then return end

  local zoneName = managed and loadZone or updateLastPickupZone(Group, Unit)

  local byName = {}
  local pvpEnabled = GlobalSettings.pvpEnabled == true
  local warehouseChecked, warehouseStorage, warehouseFarp, warehouseNativeId
  local warehouseGroupId, warehouseGroupObject
  local managedAirbaseName
  for _,_cargo in pairs(Cargotable or {}) do
    local cargo = _cargo
    local warehouse = pvpEnabled and cargo.Subcategory == "Warehouse"
    local name = cargo.GetName and cargo:GetName() or cargo.name or "none"
    local managedWarehouse = managed and (cargo.Subcategory == "Warehouse" or WAREHOUSE_SUPPLY_TYPES[name])
    local ordinaryWarehouse = not managed and not pvpEnabled and WarehouseLogistics == true and WAREHOUSE_SUPPLY_TYPES[name]
    if not warehouse and not managedWarehouse and not ordinaryWarehouse then refundPlayerZoneSupplyStock(cargo) end
    warehouse = warehouse or (pvpEnabled and WAREHOUSE_SUPPLY_TYPES[name] ~= nil)
    if managedWarehouse or ordinaryWarehouse then
      if cargo._warehouseDebitItems and not cargo._warehouseSettlementStatus
        and (managedWarehouse or cargo._warehouseSourceZone == zoneName) then
        if not warehouseChecked then
          warehouseChecked = true
          warehouseStorage, managedAirbaseName = getZoneStorageHandle(zoneName, true)
        end
        if warehouseStorage and managedAirbaseName == cargo._warehouseSourceAirbase and warehouseStorage.airbase:isExist()
          and warehouseStorage.airbase:getID() == cargo._warehouseSourceNativeId
          and warehouseStorage.airbase:getCoalition() == cargo._warehouseSourceSide
          and Foothold_ctld.ApplyWarehouseDebitItems(warehouseStorage, cargo, zoneName, "return") then
          if (cargo._warehousePaidAmount or 0) > 0 then
            if not warehouseGroupObject then
              warehouseGroupObject = Group:GetDCSObject()
              warehouseGroupId = warehouseGroupObject:getID()
            end
            bc:credit(cargo._warehousePaidSide, cargo._warehousePaidAmount, warehouseGroupId,
              warehouseGroupObject, "remove: 1x " .. name, cargo._warehousePaidBuyerName)
            cargo._warehousePaidAmount = 0
          end
        end
      end
      cargo._warehouseSettlementStatus = cargo._warehouseSettlementStatus or "discarded"
      if managedWarehouse then self:_forgetManagedWarehouseCargo(cargo) end
    elseif warehouse then
      if cargo._warehouseDebitItems and not cargo._warehouseSettlementStatus
        and cargo._warehouseSourceZone == zoneName and cargo._warehouseSourceSide == self.coalition
        and WarehouseLogistics == true
      then
        if not warehouseChecked then
          warehouseChecked = true
          warehouseFarp = Foothold_ctld.GetFarpCargoRecord(zoneName)
          if warehouseFarp then
            if warehouseFarp.side == self.coalition then
              local native = bc:getDynamicFarpAirbase(warehouseFarp)
              if native then
                warehouseNativeId = warehouseFarp.nativeId
                warehouseStorage = Foothold_ctld.GetFarpCargoStorage(warehouseFarp, native)
              end
            end
          else
          local sourceZone = bc:getZoneByName(zoneName)
          if sourceZone and sourceZone.active and sourceZone.side == cargo._warehouseSourceSide then
            local abName = sourceZone.airbaseName or sourceZone.baseName or zoneName
            warehouseStorage = STORAGE:FindByName(abName)
            if not warehouseStorage and abName ~= zoneName then warehouseStorage = STORAGE:FindByName(zoneName) end
          end
          end
        end
        if warehouseStorage and (warehouseFarp and cargo._warehouseSourceNativeId ~= nil
            and cargo._warehouseSourceNativeId == warehouseNativeId
            or not warehouseFarp and cargo._warehouseSourceNativeId == nil)
          and Foothold_ctld.ApplyWarehouseDebitItems(warehouseStorage, cargo, zoneName, "return") then
          if cargo._warehousePaidAmount and cargo._warehousePaidAmount > 0 then
            if not warehouseGroupObject then
              warehouseGroupObject = Group:GetDCSObject()
              warehouseGroupId = warehouseGroupObject:getID()
            end
            if bc:credit(cargo._warehousePaidSide, cargo._warehousePaidAmount, warehouseGroupId, warehouseGroupObject,
              "remove: 1x " .. name, cargo._warehousePaidBuyerName) == true then
              cargo._warehousePaidAmount = 0
            end
          end
        end
      end
      cargo._warehouseSettlementStatus = cargo._warehouseSettlementStatus or "discarded"
    else
      byName[name] = (byName[name] or 0) + 1
    end
  end
  if next(byName) == nil then return end -- Warehouse payment is bound separately.

  local coal = Group:GetCoalition()
  local dcs = Group:GetDCSObject()
  local gid = dcs:getID()

  for name,count in pairs(byName) do
    local object = self:_FindCratesCargoObject(name)
    local perSet = (object and object:GetCratesNeeded()) or 1
    if perSet < 1 then perSet = 1 end
    local removedSets = math.floor((count + perSet - 1) / perSet)
    if removedSets < 1 then removedSets = 1 end

    if CTLDCost and bc and priceOf then
      local price = priceOf(name) or 0
      local refund = price * removedSets
      if refund > 0 then
        if bc.credit then
          bc:credit(coal, refund, gid, dcs, "remove: "..tostring(removedSets).."x "..name)
        else
          bc.accounts[coal] = (bc.accounts[coal] or 0) + refund
        end
      end
    end
  end
end

function Foothold_ctld:OnAfterGetCrates(From, Event, To, Group, Unit, Cargo)
  if CTLD_Logging then
    env.info("OnAfterGetCrates Event fired")
  end

  local unitName = nil
  if Unit and Unit.GetName then
    unitName = Unit:GetName()
  end

  local cargoItems = extractCargoItems(Cargo)
  if #cargoItems == 0 then
    if CTLD_Logging then
      trigger.action.outText("[ZoneSupply][Debug] OnAfterGetCrates: no cargo items", 15)
      env.info("OnAfterGetCrates: no cargo items")
    end
    return
  end

  local firstCargo = cargoItems[1]
  local firstName = firstCargo:GetName()
  if firstName == "Airbase capture" or firstName == "Airbase Activation Kit" then
    Foothold_ctld.RegisterAirbaseCaptureKit(self, cargoItems)
    return
  end
  local managed = firstCargo._warehouseManaged or (GlobalSettings.pvpEnabled ~= true and firstCargo._warehouseDebitItems)
  local pickupZone
  if managed then
    pickupZone = firstCargo._warehouseSourceZone
    for index = 2, #cargoItems do
      if not cargoItems[index]._warehouseDebitItems then
        managed = false
        break
      end
    end
  end
  if not managed then pickupZone = updateLastPickupZone(Group, Unit) end
  if not pickupZone and supplyZones and ZONE and COORDINATE then
    local coordSource = nil
    if Unit and Unit.GetCoordinate then
      coordSource = Unit:GetCoordinate()
    elseif Group and Group.GetCoordinate then
      coordSource = Group:GetCoordinate()
    end
    if coordSource and coordSource.GetVec3 then
      local vec = coordSource:GetVec3()
      if vec then
        local coordObj = COORDINATE:NewFromVec3(vec)
        for i = 1, #supplyZones do
          local zoneName = supplyZones[i]
          local mooseZone = getSupplyZoneWrapper(zoneName)
          if mooseZone and mooseZone:IsCoordinateInZone(coordObj) then
            pickupZone = zoneName
            break
          end
        end
      end
    end
  end

  local groupName = Group and Group:GetName() or "nil"
  local groupId = nil
  if Group and Group.GetID then
    groupId = Group:GetID()
  elseif Group and Group.GetDCSObject then
    local dcsGroup = Group:GetDCSObject()
    groupId = dcsGroup and dcsGroup:getID() or nil
  end
  local playerName = Unit and Unit.GetPlayerName and Unit:GetPlayerName() or "nil"
  local names = CTLD_Logging and {}
  local sawZoneSupplies, sawWarehouse = false, false
  local carrierUnitObject, carrierResolved
  local c130Items = self.UseC130LoadAndUnload and Unit and self:IsC130J(Unit) and {} or nil

  for index, cargoItem in ipairs(cargoItems) do
    local rawName = firstName
    if index ~= 1 then rawName = cargoItem.GetName and cargoItem:GetName() or nil end
    local cname = rawName or "unknown"
    if names then names[#names + 1] = cname end

    local isZone = isZoneSupplyCargoItem(cargoItem, rawName)
    local meta = WAREHOUSE_SUPPLY_TYPES[cname]
    if isZone or meta then
      if not carrierResolved then
        carrierUnitObject = Unit and Unit:GetDCSObject() or nil
        carrierResolved = true
      end
      if isZone then
        sawZoneSupplies = true
        RegisterTrackedSupplyCargo(cargoItem, pickupZone, groupName, groupId, playerName, unitName, cname, "zone", nil, carrierUnitObject)
      else
        sawWarehouse = true
        RegisterTrackedSupplyCargo(cargoItem, pickupZone, groupName, groupId, playerName, unitName, cname, "warehouse", meta, carrierUnitObject)
      end
    elseif c130Items and rawName then
      local crateObj = self:_FindCratesCargoObject(rawName)
      if crateObj and (GlobalSettings.pvpEnabled ~= true or not c130AutoBuildCrates[cargoItem]) then
        c130Items[#c130Items + 1] = cargoItem
      end
    end
  end

  if names then
    local kind = (sawZoneSupplies and sawWarehouse) and "mixed" or (sawWarehouse and "warehouse") or (sawZoneSupplies and "zone-supply") or "other"
    local msg = string.format(
      "[CTLD] GetCrates by %s (player=%s) pickupZone=%s kind=%s cargo=%s",
      groupName,
      playerName,
      tostring(pickupZone),
      tostring(kind),
      table.concat(names, ", ")
    )
    env.info(msg)
    trigger.action.outText(msg, 10)
  end

  if c130Items and #c130Items > 0 then
    if GlobalSettings.pvpEnabled == true then
      if not carrierResolved then carrierUnitObject = Unit:GetDCSObject() end
      registerC130AutoBuildSet(groupName, playerName, unitName, pickupZone, c130Items, self, carrierUnitObject or false)
    else
      registerC130AutoBuildSet(groupName, playerName, unitName, pickupZone, c130Items)
    end
  end
end

function Foothold_ctld:OnAfterCratesPickedUp(From, Event, To, Group, Unit, Cargo)
  local cargoItems = extractCargoItems(Cargo)
  if #cargoItems == 0 then return end
  local loaded, unitName, carrierUnit, countryId, groupName, playerName, aircraftId
  local groupId, carrierType, carrierDimensions, carrierResolved
  if GlobalSettings.pvpEnabled == true then
    unitName = Unit and Unit:GetName() or nil
    loaded = unitName and self.Loaded_Cargo[unitName] or nil
    if loaded and loaded.Cargo ~= Cargo then loaded = nil end
  end

  local untracked = {}
  for _, cargoItem in ipairs(cargoItems) do
    local captureEntry = cargoItem._airbaseCaptureEntry
    if captureEntry then
      Foothold_ctld.PickUpAirbaseCaptureCrate(self, cargoItem, Unit, captureEntry, carrierUnit)
    else
    if GlobalSettings.pvpEnabled == true and loaded then
      local entry = c130AutoBuildCrates[cargoItem]
      local set = entry and c130AutoBuildSets[entry.setId] or nil
      if set and set.ctld == self then
        if countryId == nil then
          countryId = false
          if Group and self.UseC130LoadAndUnload and self.C130JUnits[unitName] == true then
            carrierUnit = Unit:GetDCSObject()
            if carrierUnit and carrierUnit:getCoalition() == self.coalition then
              carrierType = carrierUnit:getTypeName()
              if carrierType == "C-130J-30" or (self.C130JTypes and self.C130JTypes[carrierType]) then
                countryId = carrierUnit:getCountry()
                groupName, playerName = Group:GetName(), Unit:GetPlayerName()
                aircraftId = bc:getCareerAircraftId(carrierType)
              end
            end
          end
        end
        if countryId ~= false then
          entry.onboard = loaded
          entry.static = nil
          entry._missingCount = nil
          entry.groupName, entry.playerName, entry.unitName = groupName, playerName, unitName
          entry._unitObj, entry._unitDim = carrierUnit, nil
          set.groupName, set.playerName, set.unitName = groupName, playerName, unitName
          set.aircraftId, set.countryId = aircraftId, countryId
        end
      end
    end
    local cargoName = cargoItem.GetName and cargoItem:GetName() or nil
    if isZoneSupplyCargoItem(cargoItem, cargoName) or (cargoName and WAREHOUSE_SUPPLY_TYPES[cargoName]) then
      local trackingKey = getZoneSupplyCargoTrackingKey(cargoItem)
      if trackingKey and not zoneSupplyCrates[trackingKey] then
        untracked[#untracked + 1] = cargoItem
      end
    end
    end
  end

  if #untracked > 0 then
    self:OnAfterGetCrates(From, Event, To, Group, Unit, untracked)
  end

  for _, cargoItem in ipairs(cargoItems) do
    local trackingKey = not cargoItem._airbaseCaptureEntry and getZoneSupplyCargoTrackingKey(cargoItem)
    local entry = trackingKey and zoneSupplyCrates[trackingKey] or nil
    if entry and (not entry.specialDeliveryRun or (Unit:GetCoalition()==coalition.side.BLUE and Foothold_ctld.C130JTypes[Unit:GetTypeName()]))
      and (not entry.transferRun or (Unit:GetCoalition()==entry.transferRun.order.side and Foothold_ctld.upgradeTransfers.canCarryEntry(entry,Unit:GetTypeName()))) then
      if not carrierResolved then
        carrierResolved = true
        groupId = Group:GetID()
        groupName = groupName or Group:GetName()
        unitName = unitName or Unit:GetName()
        playerName = playerName or Unit:GetPlayerName()
        carrierUnit = carrierUnit or Unit:GetDCSObject()
        carrierType = carrierType or Unit:GetTypeName()
        carrierDimensions = ZONE_SUPPLY_AIRCRAFT_DIMENSIONS[carrierType]
        aircraftId = aircraftId or (carrierType and bc:getCareerAircraftId(carrierType))
      end
      local previousGroupId = entry.groupId
      if previousGroupId and previousGroupId ~= groupId and not entry.transferRun and not entry.specialDeliveryRun then
        self.ZoneSupplyOnboardByGroup[previousGroupId] = nil
      end
      entry.groupId, entry.groupName, entry.unitName = groupId, groupName, unitName
      entry.playerName, entry.aircraftId = playerName, aircraftId
      entry._airdropSlingProbe = nil
      entry._unitObj, entry._unitDim = carrierUnit, carrierDimensions
      if entry._uncollectedReturn or entry.landedAt then
        ClearZoneSupplyLandingState(entry, entry.static)
        entry._uncollectedReturn = nil
      end
      entry._ready, entry._zoneName = nil, nil
      entry._isC130 = carrierType == "C-130J-30" or (self == Foothold_ctld and carrierType == "C-17A_GM")
      if entry.deliveryType == "zone" or entry.transferRun or entry.specialDeliveryRun or entry._airdropGroundPickup then
        entry._zoneSupplyCarrierId = carrierUnit and carrierUnit:getID()
      end
      if (entry.deliveryType == "zone" or entry.deliveryType == "warehouse") and not entry.transferRun and not entry.specialDeliveryRun then
        local staticObj = (cargoItem.GetPositionable and cargoItem:GetPositionable()) or entry.static
        Foothold_ctld.SupplyCargo.WatchCarrier(entry, staticObj, carrierUnit)
      end
      cargoItem._zoneSupplyGroupName, cargoItem._zoneSupplyPlayer = groupName, playerName
      entry.attached = true
      entry.detached = false
      entry.wasAirborne = true
      entry._wasUnloaded = false
      entry._careerAirdropped = nil
      if entry.transferRun then
        Foothold_ctld.upgradeTransfers.pickedUp(entry)
      elseif entry.specialDeliveryRun then
        Foothold_ctld.specialDelivery.pickedUp(entry)
      elseif groupId then
        self.ZoneSupplyOnboardByGroup[groupId] = true
      end
    end
  end
end

local FootholdOriginalGetCrates = Foothold_ctld._GetCrates
if GlobalSettings.pvpEnabled == true then
  function Foothold_ctld._observeWarehousePrice(request, source, ...)
    local quoted = (...)
    if source == "method" then
      Foothold_ctld._warehousePickupRequest = request
      if type(quoted) == "number" then
        request._warehouseQuotedPrice = quoted
        request._warehouseQuotePhase = "quoted"
      else
        request._warehouseQuotePhase = "fallback"
      end
    else
      request._warehouseQuotedPrice = quoted or CTLD_DEFAULT_PRICE or 0
      request._warehouseQuotePhase = "quoted"
    end
    return ...
  end
  local originalPriceOf = priceOf
  priceOf = function(...)
    local request = Foothold_ctld._warehousePickupRequest
    if request and (request._warehouseQuotePhase == "awaiting" or request._warehouseQuotePhase == "fallback")
      and (...) == request.cargoName then
      return Foothold_ctld._observeWarehousePrice(request, "fallback", originalPriceOf(...))
    end
    return originalPriceOf(...)
  end
  local originalCargoPrice = Foothold_ctld.GetCargoPrice
  if originalCargoPrice then
    Foothold_ctld.GetCargoPrice = function(self, ...)
      local request = Foothold_ctld._warehousePickupRequest
      if request and request._warehouseQuotePhase == "awaiting" and request._warehouseOwner == self
        and select(2, ...) == request._warehouseOriginalCargo then
        request._warehouseQuotePhase = "method"
        return Foothold_ctld._observeWarehousePrice(request, "method", originalCargoPrice(self, ...))
      end
      return originalCargoPrice(self, ...)
    end
  end
end
function Foothold_ctld:_GetCrates(Group, Unit, Cargo, number, drop, pack, quiet, suppressGetEvent, warehouseDropList)
  if not drop and not pack then
    if (Cargo.Name == "Airbase capture" or Cargo.Name == "Airbase Activation Kit") and not Cargo:UnitCanCarry(Unit) then return false end
    if Cargo.Name == "Tor M2" or (Cargo.Name == "Pantsir S1"
      and (GlobalSettings.pvpEnabled ~= true or Era ~= "Modern")) then
      return false
    end
    local available = self:_readCargoPolicy(Cargo.Name)
    if not available then return false end
  end
  local warehouseRequest
  if WarehouseLogistics == true and not drop and not pack and Cargo.Subcategory == "Warehouse"
    and (WarehouseWeaponLocationPolicy.active or GlobalSettings.pvpEnabled ~= true) then
    local meta = WAREHOUSE_SUPPLY_TYPES[Cargo.Name]
    if meta then warehouseRequest = {cargoName = Cargo.Name, _warehouseMeta = meta} end
  elseif drop and Cargo._warehouseDebitItems and not Cargo._warehouseManaged and GlobalSettings.pvpEnabled ~= true then
    -- Ordinary warehouse statics are dropped one per set. Transfer the receipt to the replacement.
    warehouseDropList = {Cargo}
  end
  local beforeCount = #(self.Spawned_Cargo or {})
  local c130Entry = GlobalSettings.pvpEnabled == true and drop and c130AutoBuildCrates[Cargo] or nil
  local c130Set = c130Entry and c130AutoBuildSets[c130Entry.setId] or nil
  if c130Set and (c130Set.ctld ~= self or not c130Entry.onboard
    or c130Entry.unitName ~= Unit:GetName()
    or self.Loaded_Cargo[c130Entry.unitName] ~= c130Entry.onboard) then
    c130Entry, c130Set = nil, nil
  end
  local request, previousRequest
  if GlobalSettings.pvpEnabled == true and not drop and not pack then
    local inLoad, pickupZone = self:IsUnitInZone(Unit, CTLD.CargoZoneType.LOAD)
    local record = inLoad and Foothold_ctld.GetFarpCargoRecord(pickupZone) or nil
    local native
    if record then
      if record.side ~= self.coalition or record.side ~= Unit:GetCoalition() then return false end
      native = bc:getDynamicFarpAirbase(record)
      if not native then return false end
    end
    local perSet = Cargo:GetCratesNeeded() or 1
    if perSet < 1 then perSet = 1 end
    local requestNumber = tonumber(number)
    if requestNumber then requestNumber = math.floor(requestNumber); if requestNumber < 1 then requestNumber = perSet end
    else requestNumber = perSet end
    request = { _warehouseOwner = self, _warehouseOriginalCargo = Cargo,
      _pickupUnit = Unit, _pickupRequestNumber = requestNumber, _pickupZone = inLoad and pickupZone or false,
      _pickupRecord = record or false, _pickupNative = native or false }
    previousRequest = Foothold_ctld._warehousePickupRequest
    Foothold_ctld._warehousePickupRequest = request
  end
  if GlobalSettings.pvpEnabled == true and not drop and not pack and WarehouseLogistics == true
    and Cargo and Cargo.Subcategory == "Warehouse"
  then
    local cargoName = Cargo:GetName()
    local meta = WAREHOUSE_SUPPLY_TYPES[cargoName]
    if meta then
      request.cargoName = cargoName
      request._warehouseMeta = meta
      request._warehouseQuotePhase = CTLDCost == true and "awaiting" or "free"
    end
  end
  local result, droppedCount = FootholdOriginalGetCrates(self, Group, Unit, Cargo, number, drop, pack, quiet,
    suppressGetEvent, warehouseRequest, warehouseDropList)
  if request then
    request._pickupUnit, request._pickupRecord, request._pickupNative = nil, nil, nil
    request._pickupZone, request._pickupRequestNumber = nil, nil
    Foothold_ctld._warehousePickupRequest = previousRequest
  end
  if GlobalSettings.pvpEnabled == true and drop and result == true and (Cargo._warehouseDebitItems or Cargo._zoneSupplySourceConsumed == true)
    and #self.Spawned_Cargo == beforeCount + 1 then
    local replacement = self.Spawned_Cargo[beforeCount + 1]
    if Cargo._warehouseDebitItems then
    replacement._warehouseSourceZone = Cargo._warehouseSourceZone
    replacement._warehouseSourceSide = Cargo._warehouseSourceSide
    replacement._warehouseSourceNativeId = Cargo._warehouseSourceNativeId
    replacement._warehouseDebitItems = Cargo._warehouseDebitItems
    replacement._warehouseSettlementZone = Cargo._warehouseSettlementZone
    replacement._warehouseSettlementKind = Cargo._warehouseSettlementKind
    replacement._warehouseSettlementKey = Cargo._warehouseSettlementKey
    replacement._warehouseSettlementWritten = Cargo._warehouseSettlementWritten
    replacement._warehouseSettlementStatus = Cargo._warehouseSettlementStatus
    replacement._warehousePaidAmount = Cargo._warehousePaidAmount
    replacement._warehousePaidSide = Cargo._warehousePaidSide
    replacement._warehousePaidBuyerName = Cargo._warehousePaidBuyerName
    Cargo._warehouseSourceZone = nil
    Cargo._warehouseSourceSide = nil
    Cargo._warehouseSourceNativeId = nil
    Cargo._warehouseDebitItems = nil
    Cargo._warehouseSettlementZone = nil
    Cargo._warehouseSettlementKind = nil
    Cargo._warehouseSettlementKey = nil
    Cargo._warehouseSettlementWritten = nil
    Cargo._warehouseSettlementStatus = nil
    Cargo._warehousePaidAmount = nil
    Cargo._warehousePaidSide = nil
    Cargo._warehousePaidBuyerName = nil
    else
      replacement._zoneSupplyPickupZone = Cargo._zoneSupplyPickupZone
      replacement._zoneSupplySourceConsumed, replacement._zoneSupplySourceZone = true, Cargo._zoneSupplySourceZone
      replacement._zoneSupplySourceExpedited = Cargo._zoneSupplySourceExpedited
      replacement._zoneSupplySourceSide, replacement._zoneSupplySourceNativeId = Cargo._zoneSupplySourceSide, Cargo._zoneSupplySourceNativeId
      Cargo._zoneSupplySourceConsumed, Cargo._zoneSupplySourceZone = nil, nil
      Cargo._zoneSupplySourceExpedited, Cargo._zoneSupplySourceSide, Cargo._zoneSupplySourceNativeId = nil, nil, nil
    end
    local oldKey = getZoneSupplyCargoTrackingKey(Cargo)
    local entry = zoneSupplyCrates[oldKey]
    local needsRegistration = entry == nil
    if needsRegistration then
      local cargoName = replacement:GetName()
      if replacement._warehouseDebitItems then
      entry = RegisterTrackedSupplyCargo(replacement, replacement._warehouseSourceZone,
        Group:GetName(), Group:GetID(), Unit:GetPlayerName(), Unit:GetName(), cargoName,
        "warehouse", WAREHOUSE_SUPPLY_TYPES[cargoName], Unit:GetDCSObject())
      else
        RegisterTrackedSupplyCargo(replacement, replacement._zoneSupplyPickupZone,
          Group:GetName(), Group:GetID(), Unit:GetPlayerName(), Unit:GetName(), cargoName,
          "zone", nil, Unit:GetDCSObject())
        entry = zoneSupplyCrates[getZoneSupplyCargoTrackingKey(replacement)]
      end
    end
    if entry then
      if not needsRegistration then zoneSupplyCrates[oldKey] = nil end
      entry.cargo = replacement
      entry.static = replacement:GetPositionable()
      entry.wasAirborne = true
      entry._wasUnloaded = true
      entry.attached = false
      entry.detached = true
      entry._lastVec3 = nil
      entry._ready = nil
      entry._zoneName = nil
      entry._deleteName = nil
      entry._deleteKey = nil
      if not needsRegistration then zoneSupplyCrates[getZoneSupplyCargoTrackingKey(replacement)] = entry end
      refreshZoneSupplyOnboardForEntry(entry)
    end
  end
  if c130Entry and result == true and c130AutoBuildCrates[Cargo] == c130Entry
    and c130AutoBuildSets[c130Entry.setId] == c130Set and not c130Set.completed
    and c130Set.crates[c130Entry.setIndex] == Cargo
    and #self.Spawned_Cargo == beforeCount + 1 then
    local replacement = self.Spawned_Cargo[beforeCount + 1]
    c130AutoBuildCrates[Cargo] = nil
    c130Entry.cargo = replacement
    c130Entry.static = replacement:GetPositionable()
    c130Entry.onboard = nil
    c130Entry.attached = true
    c130Entry.detached = true
    c130Entry.landed = false
    c130Entry._missingCount = nil
    c130Entry._lastVec3 = nil
    c130Entry._landAglConfirm = nil
    c130Set.crates[c130Entry.setIndex] = replacement
    c130AutoBuildCrates[replacement] = c130Entry
  end
  local bindRequest = request and result == true and request._warehouseStockAdmitted
  if (suppressGetEvent == true or bindRequest) and #(self.Spawned_Cargo or {}) > beforeCount then
    local obtainedCargo = suppressGetEvent == true and {} or nil
    for index = beforeCount + 1, #self.Spawned_Cargo do
      local cargoItem = self.Spawned_Cargo[index]
      if bindRequest and cargoItem._warehouseSourceZone == nil then
        local sourceZoneName, debit = claimZoneSupplyPickupDebit(request._warehousePickupKey, nil, request.cargoName, request)
        if sourceZoneName then
          cargoItem._warehouseSourceZone = sourceZoneName
          cargoItem._warehouseSourceSide = debit.sourceSide
          cargoItem._warehouseSourceNativeId = debit.sourceNativeId
          cargoItem._warehouseDebitItems = debit.items
          cargoItem._warehousePaidAmount = debit._warehouseQuotePhase == "quoted" and debit._warehouseQuotedPrice or 0
          cargoItem._warehousePaidSide = debit._warehousePaidSide
          cargoItem._warehousePaidBuyerName = debit._warehousePaidBuyerName
        end
      end
      if obtainedCargo then obtainedCargo[#obtainedCargo + 1] = cargoItem end
    end
    if obtainedCargo then self:OnAfterGetCrates(nil, nil, nil, Group, Unit, obtainedCargo) end
  end
  if droppedCount ~= nil then return result, droppedCount end
  return result
end

function Foothold_ctld:OnBeforeCratesPacked(From, Event, To, Group, Unit, Cargo, PackedGroup)
  if not (PackedGroup and PackedGroup.IsAlive and PackedGroup:IsAlive()) then
    return
  end

  local cargoName = Cargo and Cargo.GetName and Cargo:GetName() or nil
  local packedGroupName = PackedGroup.GetName and PackedGroup:GetName() or nil
  local profile = nil

  for _, candidate in pairs(SAM_MERGE_PROFILES) do
    if samMergeSystemCargoMatches(candidate, cargoName) or samMergeIsSystemGroupName(candidate, packedGroupName) then
      profile = candidate
      break
    end
  end

  if not profile then
    return
  end

  local counts = samMergeCountRolesInGroup(profile, PackedGroup)
  local spawnedBefore = #(self.Spawned_Cargo or {})
  local refunded = {}
  local refundedMessages = {}

  for _, role in ipairs(profile.role_order or {}) do
    local baseline = tonumber(profile.baseline_counts and profile.baseline_counts[role]) or 0
    local current = tonumber(counts[role]) or 0
    local extra = current - baseline

    if extra > 0 then
      local addonCargo, addonCargoName, addonTemplateId = samMergeResolveRefundCargo(self, profile, role)
      if addonCargo then
        local perSet = addonCargo:GetCratesNeeded() or 1
        local requestNumber = extra * perSet
        self:_GetCrates(Group, Unit, addonCargo, requestNumber, false, true, true, true)
        refunded[#refunded + 1] = string.format("%s x%d", addonCargoName, extra)
        local T = getCtldGroupTranslator(Group)
        refundedMessages[#refundedMessages + 1] = T:Format("CTLD_CRATES_POSITIONED", requestNumber, ctldLocalizedCargoLabel(T, addonCargoName))
      else
        samMergeLog(self, profile, string.format(
          "Pack refund skipped: no CTLD cargo mapping for role=%s template=%s.",
          tostring(role),
          tostring(addonTemplateId)
        ))
      end
    end
  end

  if #refunded <= 0 then
    return
  end

  local spawnedAddonCargo = {}
  for idx = spawnedBefore + 1, #(self.Spawned_Cargo or {}) do
    local cargoItem = self.Spawned_Cargo[idx]
    if cargoItem then
      spawnedAddonCargo[#spawnedAddonCargo + 1] = cargoItem
    end
  end

  if #spawnedAddonCargo > 0 and self.UseC130LoadAndUnload and Unit and self:IsC130J(Unit) then
    self:OnAfterGetCrates(From, Event, To, Group, Unit, spawnedAddonCargo)
  end

  for _, refundedMessage in ipairs(refundedMessages) do
    self:_SendMessage(refundedMessage, 10, false, Group)
  end

  samMergeLog(self, profile, string.format(
    "Pack refund prepared for %s: %s.",
    tostring(packedGroupName or cargoName or "unknown"),
    table.concat(refunded, ", ")
  ))
end

function Foothold_ctld:OnAfterCratesPacked(From, Event, To, Group, Unit, Cargo)
  if not (self.UseC130LoadAndUnload and Unit and self:IsC130J(Unit)) then
    return
  end

  self:OnAfterGetCrates(From, Event, To, Group, Unit, Cargo)
end

if lfs then
  ---------------------------------------------------------------------------
  -- FARPs: Persistence (File I/O)
  ---------------------------------------------------------------------------

	local _ctldBaseName = (FootholdSaveBaseName and tostring(FootholdSaveBaseName) ~= "") and tostring(FootholdSaveBaseName) or nil
	-- FootholdSaveBaseName is a mission invariant (set in the setup file).
	FarpFileName = _ctldBaseName .. "_CTLD_FARPS.csv"

function SaveFARPS()
  local pvpEnabled = GlobalSettings.pvpEnabled == true
  if pvpEnabled and bc._persistenceResetPending then return end
  local path = Foothold_ctld.filepath
  local filename = FarpFileName
  local data = "FARP COORDINATES\n"

  -- 1) Filter to FARPs that still exist as airbases.
  local candidates = {}
  for i = 1, #BuiltFARPCoordinates do
    local e = BuiltFARPCoordinates[i]
    local name = e and e.name
    if pvpEnabled then
      if bc:getDynamicFarpAirbase(e) then candidates[#candidates + 1] = e
      else bc:unregisterDynamicFarp(e) end
    elseif name and AIRBASE and AIRBASE.FindByName then
      local AFB = AIRBASE:FindByName(name)
      if AFB then
        candidates[#candidates + 1] = e
      end
    end
  end

  -- 2) Sort newest-first by existing sequence.
  table.sort(candidates, function(a, b)
    local sa = tonumber(a and (a.seq or a.timestamp)) or 0
    local sb = tonumber(b and (b.seq or b.timestamp)) or 0
    return sa > sb
  end)

  -- 3) Keep only up to FARPStock (or all if not set).
  local keepMax = pvpEnabled and #candidates or (tonumber(FARPStock) or #candidates)
  if keepMax < 0 then keepMax = 0 end
  local kept = {}
  local keptBySide = pvpEnabled and { [1] = 0, [2] = 0 } or nil
  local keptNames = { [1] = {}, [2] = {} }
  for i = 1, #candidates do
    if #kept >= keepMax then break end
    local record = candidates[i]
    local sideNames = keptNames[pvpEnabled and record.side or coalition.side.BLUE]
    if not sideNames[record.name] and (not pvpEnabled or keptBySide[record.side] < 3) then
      sideNames[record.name] = true
      kept[#kept + 1] = record
      if pvpEnabled then keptBySide[record.side] = keptBySide[record.side] + 1 end
    end
  end

  -- 4) Rebase sequence numbers to 1..N (oldest->newest) to avoid unbounded growth.
  local rebased = {}
  for i = 1, #kept do rebased[i] = kept[i] end
  table.sort(rebased, function(a, b)
    local sa = tonumber(a and (a.seq or a.timestamp)) or 0
    local sb = tonumber(b and (b.seq or b.timestamp)) or 0
    return sa < sb
  end)

  for i = 1, #rebased do
    local e = rebased[i]
    e.seq = i
    e.timestamp = i
  end
  NextFarpSaveSeq = #rebased

  -- 5) Write file newest-first (highest seq first).
  table.sort(rebased, function(a, b)
    return (tonumber(a and a.seq) or 0) > (tonumber(b and b.seq) or 0)
  end)

  for _, e in ipairs(rebased) do
    local FName = e.name
    local coord = e.coord
    if FName and coord and coord.GetVec2 then
      local vec2 = coord:GetVec2()
      local lat, lon = coord:GetLLDDM()
      local supplyStock = math.max(0, math.floor(tonumber(e.supplyStock) or 0))
      if pvpEnabled then
        data = data .. string.format("%d;%s;%f;%f;%s;%f;%f;%d;%d;%d;\n", tonumber(e.seq) or 0, tostring(FName), vec2.x, vec2.y, e.zell == true and "zell" or "", lat, lon, supplyStock, e.side, e.country)
      else
      data = data .. string.format("%d;%s;%f;%f;%s;%f;%f;%d;\n", tonumber(e.seq) or 0, tostring(FName), vec2.x, vec2.y, e.zell == true and "zell" or "", lat, lon, supplyStock)
      end
    end
  end

  -- Keep the in-memory list aligned with what we persist.
  BuiltFARPCoordinates = rebased
  builtFarpSupplyRecordsByName = {}
  for i = 1, #BuiltFARPCoordinates do
    local farp = BuiltFARPCoordinates[i]
    builtFarpSupplyRecordsByName[farp.name] = farp
  end
  
  if UTILS.SaveToFile(path,filename,Foothold_ctld.AppendSavedAirbaseRows(data)) then
    --BASE:I("***** FARP Positions saved successfully!")
  else
    BASE:E("***** ERROR Saving FARP Positions!")
  end
end

 
function LoadFARPS()
  local pvpEnabled = GlobalSettings.pvpEnabled == true
  if pvpEnabled and bc._persistenceResetPending then return end
  local startup = WarehousePersistence._startupFarpRestore
  if startup then startup.collecting = true end
  local path = Foothold_ctld.filepath
  local filename = FarpFileName
  local okay,data = UTILS.LoadFromFile(path,filename)
  local savedAirbases = {}
  if okay then
    BASE:I("***** FARP Positions loaded successfully!")
    -- remove header
    table.remove(data, 1)

    local entries = {}
    for _, _entry in ipairs(data) do
      if _entry and tostring(_entry):gsub("%s+", "") ~= ""
        and not Foothold_ctld.ReadSavedAirbaseRow(savedAirbases, _entry) then
        local dataset
        if pvpEnabled then
          dataset = {}
          local row = tostring(_entry)
          if row:sub(-1) ~= ";" then row = row .. ";" end
          for field in row:gmatch("(.-);") do dataset[#dataset + 1] = field end
        else
          dataset = UTILS.Split(_entry, ";")
        end
        local ownerSide, ownerCountry, validOwner = nil, nil, true
        if pvpEnabled then
          if dataset[9] == nil and dataset[10] == nil then
            ownerSide, ownerCountry = 2, country.id.USA
          else
            ownerSide, ownerCountry = tonumber(dataset[9]), tonumber(dataset[10])
            validOwner = (ownerSide == 1 or ownerSide == 2) and ownerCountry ~= nil
          end
        end
        local a = tonumber(dataset[1])
        local b = dataset[2]
        local c = dataset[3]
        local d = dataset[4]
        local e = dataset[5]
        local hasZell = tostring(e or ""):lower() == "zell" or tostring(e or ""):lower() == "true" or tostring(e or "") == "1"
        local supplyField = nil
        if pvpEnabled or hasZell then
          supplyField = dataset[8]
        else
          supplyField = dataset[7]
        end
        local supplyStock = tonumber(supplyField)
        if supplyStock == nil then
          supplyStock = math.max(0, math.floor(tonumber(CTLDSupplyCapacity) or 1))
        else
          supplyStock = math.max(0, math.floor(supplyStock))
        end

        local bx = tonumber(b)
        local cy = tonumber(c)
        local cx = tonumber(c)
        local dy = tonumber(d)
        if validOwner and a and b and cx and dy then
          -- Current format: seq;name;x;y;zell;lat;lon;supplyStock;
          -- Rows saved before supplyStock was added use the configured CTLD starting supply amount.
          entries[#entries + 1] = { seq = a, name = tostring(b), x = cx, y = dy, zell = hasZell, supplyStock = supplyStock, ownerSide = ownerSide, country = ownerCountry }
        elseif validOwner and a and bx and cy then
          -- Previous format: seq;x;y;
          entries[#entries + 1] = { seq = a, name = nil, x = bx, y = cy, supplyStock = supplyStock, ownerSide = ownerSide, country = ownerCountry }
        else
          local x = tonumber(dataset[1])
          local y = tonumber(dataset[2])
          if validOwner and x and y then
            -- Old format: x;y;
            entries[#entries + 1] = { seq = nil, name = nil, x = x, y = y, supplyStock = supplyStock, ownerSide = ownerSide, country = ownerCountry }
          end
        end
      end
    end

    local hasSeq = false
    for i = 1, #entries do
      if tonumber(entries[i].seq) then
        hasSeq = true
        break
      end
    end

    if hasSeq then
      table.sort(entries, function(e1, e2)
        return (tonumber(e1.seq) or 0) > (tonumber(e2.seq) or 0)
      end)
    else
      -- Backward compatibility: older files were written oldest->newest;
      -- make a deterministic sequence so newest entries win.
      for i = 1, #entries do
        entries[i].seq = i
      end
      table.sort(entries, function(e1, e2)
        return (tonumber(e1.seq) or 0) > (tonumber(e2.seq) or 0)
      end)
    end

    local maxToSpawn = pvpEnabled and #entries or (MAX_SAVED_FARPS or 0)
    if type(maxToSpawn) ~= "number" or maxToSpawn <= 0 then
      maxToSpawn = #entries
    end

    local restoredBySide = pvpEnabled and { [1] = 0, [2] = 0 } or nil
    local restoredNames = { [1] = {}, [2] = {} }
    local uniqueCount = 0
    for i = 1, #entries do
      if uniqueCount >= maxToSpawn then break end
      local e = entries[i]
      if e.name and not e.name:find("^CTLD FARP ") then e.name = "CTLD FARP " .. e.name end
      local identity = e.name or (tostring(e.x) .. ";" .. tostring(e.y))
      local sideNames = restoredNames[pvpEnabled and e.ownerSide or coalition.side.BLUE]
      if not sideNames[identity] then
        sideNames[identity] = true
        uniqueCount = uniqueCount + 1
      if not pvpEnabled or restoredBySide[e.ownerSide] < 3 then
        local coord = COORDINATE:NewFromVec2({ x = e.x, y = e.y })
        if pvpEnabled then
          local record = BuildAFARP(coord, { seq = e.seq, name = e.name, zell = e.zell == true, supplyStock = e.supplyStock, ownerSide = e.ownerSide, country = e.country })
          if record then restoredBySide[e.ownerSide] = restoredBySide[e.ownerSide] + 1 end
        else
          BuildAFARP(coord, { seq = e.seq, name = e.name, zell = e.zell == true, supplyStock = e.supplyStock })
        end
      end
      end
    end
  else
    BASE:E("***** ERROR Loading FARP Positions!")
  end
  Foothold_ctld.RestoreSavedAirbaseRows(savedAirbases)
  if startup then
    startup.collecting, startup.finished = false, true
    WarehousePersistence.CompleteFarpStartupRestore(startup)
  end
end

LoadIRISAugments = function()
  local path = Foothold_ctld.filepath
  local filename = Foothold_ctld.filename
  local ok, lines = UTILS.LoadFromFile(path, filename)
  if not ok or type(lines) ~= "table" then
    samMergeLog(Foothold_ctld, nil, string.format("SAM restore skipped: failed reading %s.", tostring(filename)))
    return {}
  end

  local function isSystemSaveRow(profile, parts)
    local groupName = parts[1]
    local cargoName = parts[5]
    local cargoTemplates = parts[6]
    return samMergeIsSystemTemplateText(profile, cargoTemplates)
      or samMergeIsSystemTemplateText(profile, groupName)
      or samMergeSystemCargoMatches(profile, cargoName)
  end

  local function parseStructureCounts(profile, structureText)
    local counts = samMergeRoleCountTable(profile)
    for unitType, countText in string.gmatch(tostring(structureText or ""), "([^=;]+)==(%d+)") do
      local cleanUnitType = tostring(unitType or ""):gsub("^%s+", ""):gsub("%s+$", "")
      local role = samMergeRoleFromUnitType(profile, cleanUnitType)
      if role then
        counts[role] = tonumber(countText) or 0
      end
    end
    return counts
  end

  local rows = {}
  local profileCounts = {}
  for i = 2, #lines do
    local line = lines[i]
    if line and tostring(line):gsub("%s+", "") ~= "" then
      local parts = UTILS.Split(line, ",")
      for _, profileKey in ipairs(SAM_MERGE_PROFILE_ORDER) do
        local profile = SAM_MERGE_PROFILES[profileKey]
        if isSystemSaveRow(profile, parts) then
          local x = tonumber(parts[2])
          local y = tonumber(parts[4])
          local counts = parseStructureCounts(profile, parts[10])
          local hasExtra = false

          for _, role in ipairs(profile.role_order or {}) do
            local baseline = (profile.baseline_counts and profile.baseline_counts[role]) or 0
            if counts[role] > baseline then
              hasExtra = true
              break
            end
          end

          if x and y and hasExtra then
            rows[#rows + 1] = {
              profile_key = profileKey,
              x = x,
              y = y,
              counts = counts,
            }
            profileCounts[profileKey] = (profileCounts[profileKey] or 0) + 1
          end
          break
        end
      end
    end
  end

  for _, profileKey in ipairs(SAM_MERGE_PROFILE_ORDER) do
    local count = profileCounts[profileKey] or 0
    if count > 0 then
      samMergeLog(Foothold_ctld, SAM_MERGE_PROFILES[profileKey], string.format("Loaded %d augment rows from %s", count, tostring(filename)))
    end
  end
  samMergeLog(Foothold_ctld, nil, string.format("Loaded %d SAM augment rows from CTLD save %s", #rows, tostring(filename)))
  return rows
end

ApplyIRISAugments = function(rows)
  if type(rows) ~= "table" or #rows == 0 then
    return false
  end

  local candidatesByProfile = {}
  for _, profileKey in ipairs(SAM_MERGE_PROFILE_ORDER) do
    candidatesByProfile[profileKey] = {}
  end

  local seen = {}
  for _, entry in ipairs(GroundUnits) do
    local gName = entry and entry.groupName or nil
    if gName and not seen[gName] then
      seen[gName] = true
      local grp = GROUP:FindByName(gName)
      if grp and grp:IsAlive() then
        local coord = grp:GetCoordinate()
        if coord then
          for _, profileKey in ipairs(SAM_MERGE_PROFILE_ORDER) do
            local profile = SAM_MERGE_PROFILES[profileKey]
            if samMergeSystemCargoMatches(profile, entry and entry.CargoName or nil) or samMergeIsSystemGroupName(profile, gName) then
              candidatesByProfile[profileKey][#candidatesByProfile[profileKey] + 1] = {
                group = grp,
                groupName = gName,
                coord = coord,
                matched = false,
              }
              break
            end
          end
        end
      end
    end
  end

  local applied = 0
  local missingCandidatesLogged = {}

  for _, row in ipairs(rows) do
    local profile = samMergeProfileByKey(row.profile_key)
    if profile then
      local candidates = candidatesByProfile[row.profile_key] or {}
      if #candidates == 0 then
        if not missingCandidatesLogged[row.profile_key] then
          samMergeLog(Foothold_ctld, profile, "No system candidates available while applying augments.")
          missingCandidatesLogged[row.profile_key] = true
        end
      else
        local rowCoord = COORDINATE:NewFromVec2({ x = row.x, y = row.y })
        local best = nil
        local bestDist = nil

        for _, candidate in ipairs(candidates) do
          if not candidate.matched then
            local dist = rowCoord:Get2DDistance(candidate.coord)
            if dist <= IRIS_MERGE_DISTANCE and (not bestDist or dist < bestDist) then
              best = candidate
              bestDist = dist
            end
          end
        end

        if best then
          best.matched = true
          local oldGroup = best.group
          local oldGroupName = best.groupName
          local template, mergeMode, baseErr = samMergeGetBaseTemplate(profile, oldGroup, false)
          if template and type(template.units) == "table" and #template.units > 0 then
            local counts = samMergeCountRolesInTemplate(profile, template)
            local anchorUnit = template.units[1]
            local changed = false

            for _, role in ipairs(profile.role_order or {}) do
              local targetCount = row.counts[role]
              local currentCount = counts[role] or 0
              if targetCount > currentCount then
                local sourceTemplate = samMergeExtractUnitTemplateForRole(profile, template, role)
                if sourceTemplate and sourceTemplate.type == profile.role_to_unittype[role] then
                  for _ = 1, (targetCount - currentCount) do
                    local nextIndex = (template.units and #template.units or 0) + 1
                    if samMergeAppendUnitTemplateWithOffset(profile, template, sourceTemplate, anchorUnit, nextIndex) then
                      counts[role] = (counts[role] or 0) + 1
                      changed = true
                    end
                  end
                end
              end
            end

            if changed then
              samMergeReorderUnitsByRole(profile, template)
              reflowIrisTemplateLayout(profile, template, anchorUnit)
              local spawnName = string.format("%s-%d", tostring(profile.system_template or "CTLD_CARGO_SAM"), math.random(100000, 999999))
              local mergedGroup, err = samMergeSpawnMergedSystemTemplate(profile, template, spawnName)
              if mergedGroup then
                local playerRewardEntry = Foothold_ctld.PlayerCtldRewards.groupsByName[oldGroupName]
                if Foothold_ctld.directorRadarTemplates then Foothold_ctld:_inheritDirectorRadarDiscovery(oldGroup, mergedGroup) end
                if oldGroup and oldGroup:IsAlive() then oldGroup:Destroy() end
                removeDroppedTroopGroupByName(Foothold_ctld, oldGroupName)
                trackDroppedTroopGroup(Foothold_ctld, mergedGroup)
                Foothold_ctld:RemovePlayerCtldRewardGroup(oldGroupName)
                local mergedCargoName = samMergeSyncGroundUnits(
                  Foothold_ctld,
                  profile,
                  oldGroupName,
                  nil,
                  mergedGroup:GetName() or spawnName,
                  playerRewardEntry and playerRewardEntry.playerName
                )
                if playerRewardEntry then
                  Foothold_ctld:RegisterPlayerCtldRewardGroup(mergedGroup, mergedCargoName, playerRewardEntry.playerName)
                end
                applied = applied + 1
                best.group = mergedGroup
                best.groupName = mergedGroup:GetName() or spawnName
                best.coord = mergedGroup:GetCoordinate() or best.coord
                samMergeLog(Foothold_ctld, profile, string.format("Applied augments at %.0f/%.0f (dist=%.1f) mode=%s.", row.x, row.y, bestDist or -1, tostring(mergeMode)))
              else
                samMergeLog(Foothold_ctld, profile, string.format("Failed augment spawn for row %.0f/%.0f: %s", row.x, row.y, tostring(err)))
              end
            end
          else
            samMergeLog(Foothold_ctld, profile, string.format("Skipped augment row %.0f/%.0f: no merge base template (mode=%s err=%s).", row.x, row.y, tostring(mergeMode), tostring(baseErr)))
          end
        end
      end
    end
  end

  if applied > 0 then
    samMergeLog(Foothold_ctld, nil, string.format("Applied %d SAM augment rows.", applied))
  end
  return applied > 0
end

RunIrisOnePassStandaloneMerge = function(self)
  local context = self or Foothold_ctld
  local candidates = {}
  local seen = {}

  for _, entry in ipairs(GroundUnits) do
    local groupName = entry and entry.groupName or nil
    if groupName and not seen[groupName] then
      seen[groupName] = true
      local grp = GROUP:FindByName(groupName)
      if grp and grp:IsAlive() then
        local profile, role = samMergeResolveComponentProfileRole(grp, entry and entry.CargoName or nil)
        if profile and role then
          candidates[#candidates + 1] = {
            group = grp,
            cargoName = entry and entry.CargoName or nil,
            role = role,
            profile = profile,
          }
        end
      end
    end
  end

  local merged = 0
  for _, candidate in ipairs(candidates) do
    local didMerge = samMergeTryMergeComponentIntoNearbySystem(context, nil, candidate.group, candidate.cargoName, candidate.role, candidate.profile)
    if didMerge then
      merged = merged + 1
    end
  end

  samMergeLog(context, nil, string.format("One-pass SAM standalone merge checked=%d merged=%d.", #candidates, merged))
  return merged > 0
end

WarehousePersistence.BeginFarpStartupRestore()
local LoadFARPTimer = TIMER:New(LoadFARPS)
LoadFARPTimer:Start(1)

local SaveFARPTimer = TIMER:New(SaveFARPS)
SaveFARPTimer:Start(30,300)

Foothold_ctld.enableLoadSave = GlobalSettings.pvpEnabled ~= true or not bc._persistenceResetPending -- allow auto-saving and loading of files
Foothold_ctld.saveinterval = 300 -- save every 5 minutes
Foothold_ctld.filename = _ctldBaseName .. "_CTLD_Save.csv"
Foothold_ctld.filepath = FootholdSavePath or (lfs.writedir() .. "Missions\\Saves") -- example path
Foothold_ctld.eventoninject = true -- fire OnAfterCratesBuild and OnAfterTroopsDeployed events when loading (uses Inject functions)
Foothold_ctld.useprecisecoordloads = true -- Instead if slightly varyiing the group position, try to maintain it as is


function resetSaveFileAndFarp()
  WarehousePersistence.CancelFarpStartupRestore()
  if GlobalSettings.pvpEnabled == true then
    bc._persistenceResetPending = true
    Foothold_ctld.enableLoadSave = false
    if Foothold_redCtld then Foothold_redCtld.enableLoadSave = false end
    LoadFARPTimer:Stop()
    SaveFARPTimer:Stop()
    WarehousePersistence.ClearFile({path = FootholdSavePath})
  end
  local function clearSaveFileIfExists(path, fileName)
    if not fileName or fileName == "" then return end
    local fullName = fileName
    if lfs and path then
      fullName = path .. "\\" .. fileName
    end
    if not lfs.attributes(fullName) then return end
    local file = assert(io.open(fullName, "wb"))
    file:write("")
    file:close()
  end

  local path = Foothold_ctld.filepath

  -- 1) Overwrite the CTLD save file with empty data:
  clearSaveFileIfExists(path, Foothold_ctld.filename)

  -- 2) Overwrite the FARPs file with empty data too:
  clearSaveFileIfExists(path, FarpFileName)

  -- 3) Overwrite the red CTLD save file with empty data too:
  local redCtldPath = (Foothold_redCtld and Foothold_redCtld.filepath) or path
  local redCtldFile = (Foothold_redCtld and Foothold_redCtld.filename) or (_ctldBaseName .. "_CTLD_Red_Save.csv")
  clearSaveFileIfExists(redCtldPath, redCtldFile)

  BuiltFARPCoordinates = {}
  builtFarpSupplyRecordsByName = {}
  externalFarpSupplyRecordsByName = {}
end

else
    MESSAGE:New(L10N:Get("CTLD_SAVE_LOAD_DISABLED_DESANITIZE"), 300):ToAll()
end

---------------------------------------------------------------------------
-- CTLD: Persistence Load Hook
---------------------------------------------------------------------------

function Foothold_ctld:OnAfterLoad()
  if GlobalSettings.pvpEnabled ~= true and self.enableLoadSave and self.keeploadtable then
    self._directorRadarCoverage = false
  end
end

Foothold_ctld:__Load(1)

function Foothold_ctld:OnAfterLoaded(From, Event, To, LoadedGroups)
  self:I("***** Groups Loaded! *****")

  local pvpEnabled = GlobalSettings.pvpEnabled == true
  local acceptedTroopRows = pvpEnabled and {} or nil
  local MaxAtSpawn = {}
  for rawName, limit in pairs(MAX_AT_SPAWN) do
    local k=tostring(rawName)
    if k~="" then
      if MaxAtSpawn[k] then
        if limit>MaxAtSpawn[k] then
          MaxAtSpawn[k]=limit
        end
      else
        MaxAtSpawn[k]=limit
      end
    end
  end

for i,_t in ipairs(LoadedGroups) do
  local gName=_t.Group:GetName() or "unknown"
  local ts=_t.TimeStamp or timer.getTime()
  local cName=tostring(_t.CargoName)
  local groupCoord=_t.Group:GetCoordinate()
  local groupPoint=groupCoord and groupCoord:GetVec3() or nil
  local skipRestore, nearestEnemyName, nearestEnemyNm = bc:_restorePointTooFarFromEnemy(groupPoint, 80)
  local cr=self:_FindCratesCargoObject(cName)
  local tr=self:_FindTroopsCargoObject(cName)
  local captureObjectState = bc:isPendingCaptureObject(gName)
  if captureObjectState == "active" then
    self:I(string.format("[RESTORE] pending capture group retained=%s cargo=%s", gName, cName))
  elseif captureObjectState == "consumed" then
    self:I(string.format("[RESTORE] consumed capture group removed=%s cargo=%s", gName, cName))
    if _t.Group:IsAlive() then _t.Group:Destroy() end
  elseif pvpEnabled and deployedTroops[gName] == _t.Group then
    -- Already enrolled by this restore completion.
  elseif skipRestore then
    self:I(string.format("[RESTORE] skip loaded group=%s cargo=%s nearestEnemy=%s dist=%.1fNm limit=80.0Nm", gName, cName, tostring(nearestEnemyName), nearestEnemyNm or -1))
    if cr then
      self:AddStockCrates(cName, 1)
    end
    if tr then
      self:AddStockTroops(cName, 1)
    end
    if _t.Group:IsAlive() then
      _t.Group:Destroy()
    end
  else
    if cr then
      table.insert(GroundUnits,{groupName=gName,Timestamp=ts,Group=_t.Group,CargoName=cName,Stock=cr:GetStock() or 0,PlayerName=_t.PlayerName})
    end
    if tr then
      table.insert(TroopUnits,{groupName=gName,Timestamp=ts,Group=_t.Group,CargoName=cName,Stock=tr:GetStock() or 0,PlayerName=_t.PlayerName,ownerSide=pvpEnabled and self.coalition or nil})
      if pvpEnabled then acceptedTroopRows[gName] = _t end
    end
  end
end

  EnforceMaxAtSpawnForTrackedUnits(GroundUnits, MaxAtSpawn, function(CargoName)
    Foothold_ctld:AddStockCrates(CargoName, 1)
  end)

  for _, entry in ipairs(GroundUnits) do
    self:RegisterPlayerCtldRewardGroup(entry.Group, entry.CargoName, entry.PlayerName)
  end

  if pvpEnabled then
    EnforceMaxAtSpawnForTrackedUnits(TroopUnits, MaxAtSpawn, function(CargoName)
      Foothold_ctld:AddStockTroops(CargoName, 1)
    end, self.coalition)
  else
    EnforceMaxAtSpawnForTrackedUnits(TroopUnits, MaxAtSpawn, function(CargoName)
      Foothold_ctld:AddStockTroops(CargoName, 1)
    end)
  end

  for _, entry in ipairs(TroopUnits) do
    if pvpEnabled then
      local loadedRow = acceptedTroopRows[entry.groupName]
      if loadedRow then
        local cargo = self._troopsByName[entry.CargoName]
        self:OnAfterTroopsDeployed(From, Event, To, nil, nil, entry.Group, cargo.CargoType, loadedRow, cargo)
      end
    else
      self:RegisterPlayerCtldRewardGroup(entry.Group, entry.CargoName, entry.PlayerName)
    end
  end
-- below a code that deletes the cargo that is left on the ground from last session.
  if self.Spawned_Cargo then
    for i=#self.Spawned_Cargo,1,-1 do
      local c=self.Spawned_Cargo[i]
      local s=c:GetPositionable()
      if not c._paidTransferPiece then
        if s then zoneSupplyEnqueueRemoval(s, 0) end
        table.remove(self.Spawned_Cargo,i)
      end
    end
  end
-- end of that.
  for uName,ld in pairs(self.Loaded_Cargo) do
    if ld and ld.Cargo then
      local newC={}
      local cNum=0
      for _,cg in ipairs(ld.Cargo) do
        local tp=cg:GetType()
        if tp==CTLD_CARGO.Enum.TROOPS or tp==CTLD_CARGO.Enum.ENGINEERS then
          table.insert(newC,cg)
        end
      end
      ld.Cargo=newC
      ld.Cratesloaded=cNum
      self.Loaded_Cargo[uName]=ld
    end
  end

  timer.scheduleFunction(function()
    if GlobalSettings.pvpEnabled == true and bc._persistenceResetPending then return end
    local rows = LoadIRISAugments()
    if rows and #rows > 0 then
      ApplyIRISAugments(rows)
    end
    RunIrisOnePassStandaloneMerge(self)
    if self._directorRadarCoverage == false then
      self._directorRadarCoverage = nil
      self:OnAfterStatus()
    end
  end, {}, timer.getTime() + 5)
end

zoneSet = SET_ZONE:New()
for _, zoneObj in ipairs(bc:getZones()) do
  local mooseZone = ZONE:New(zoneObj.zone)
  zoneSet:AddZone(mooseZone)
  if zoneObj.transferReservations then
    Foothold_ctld.upgradeTransfers.restoreZone(zoneObj,Foothold_ctld)
  end
  if zoneObj.suspended and zoneObj.side==2 and zoneObj.extraUpgrade and next(zoneObj.extraUpgrade) then
    zoneObj:updateLabel()
  end
end

-- Position facts live only for this synchronous check of one deployed group.
function zoneSet:_TriggerCheck(fromstart, newGroup)
  if fromstart then
    -- Seeding a new drop must not swallow a crossing between two trigger checks.
    for _, _object in pairs(newGroup and {newGroup} or self.objectset) do
      local obj = _object
      if obj and not obj._footholdZoneEntryComplete and obj:IsAlive() then
        local positionRead, position, coordinate = false, nil, nil
        for _, _zone in pairs(self.Set) do
          if not obj.TriggerInZone then obj.TriggerInZone = {} end
          if not positionRead then
            position = obj:GetVec3()
            if not position then coordinate = obj:GetCoordinate() end
            positionRead = true
          end
          local inzone
          if position then inzone = _zone:IsVec3InZone(position)
          else inzone = _zone:IsCoordinateInZone(coordinate) end
          if inzone then
            obj.TriggerInZone[_zone.ZoneName] = true
          else
            obj.TriggerInZone[_zone.ZoneName] = false
          end
        end
      end
    end
  else
    for _, _object in pairs(self.objectset) do
      local obj = _object
      if obj and not obj._footholdZoneEntryComplete and obj:IsAlive() then
        local positionRead, position, coordinate = false, nil, nil
        for _, _zone in pairs(self.Set) do
          if not obj.TriggerInZone then obj.TriggerInZone = {} end
          if not obj.TriggerInZone[_zone.ZoneName] then
            obj.TriggerInZone[_zone.ZoneName] = false
          end
          local inzone
          if _zone.PartlyInside and obj.ClassName == "GROUP" then
            inzone = obj:IsAnyInZone(_zone)
          else
            if not positionRead then
              position = obj:GetVec3()
              if not position then coordinate = obj:GetCoordinate() end
              positionRead = true
            end
            if position then inzone = _zone:IsVec3InZone(position)
            else inzone = _zone:IsCoordinateInZone(coordinate) end
          end
          if inzone and not obj.TriggerInZone[_zone.ZoneName] then
            self:__EnteredZone(0.5, obj, _zone)
            obj.TriggerInZone[_zone.ZoneName] = true
          elseif not inzone and obj.TriggerInZone[_zone.ZoneName] then
            self:__LeftZone(0.5, obj, _zone)
            obj.TriggerInZone[_zone.ZoneName] = false
          end
        end
      end
    end
  end
  return self
end

zoneSet.deployedTroopTriggerInitialized = false

-- Each eight contributes once. Keep the original deployment size until CTLD retires the group.
function zoneSet:QueueTroopSurrender(zone, entry)
  local steps = entry.surrenderSteps
  if not steps or entry.surrenderState or zone.side ~= coalition.side.RED or not zone.active
      or zone.isHidden or zone.suspended or zone._idleRestorePending
      or not entry.pickupZoneName or entry.pickupZoneName == zone.zone then return end
  local state = zone._ctldSurrender
  if not state then
    state = {strength = 0, pending = 0, batch = 0}
    zone._ctldSurrender = state
  end
  state.strength = state.strength + steps
  state.pending = state.pending + steps
  entry.surrenderState = state
  entry.surrenderBatch = state.batch
end

function zoneSet:ReleaseTroopSurrender(entry)
  local state = entry and entry.surrenderState
  if not state then return end
  state.strength = state.strength - entry.surrenderSteps
  if state.batch == entry.surrenderBatch then
    state.pending = state.pending - entry.surrenderSteps
  end
  entry.surrenderState = nil
end

function zoneSet:PruneDeadDeployedTroops()
  local deadGroupNames = {}
  for groupName, troopGroup in pairs(deployedTroopsSet:GetSet()) do
    if not troopGroup or not troopGroup:IsAlive() then
      deadGroupNames[#deadGroupNames + 1] = groupName
    end
  end

  for _, groupName in ipairs(deadGroupNames) do
    self:ReleaseTroopSurrender(zoneCaptureInfo[groupName])
    deployedTroops[groupName] = nil
    deployedTroopsSet:RemoveGroupsByName(groupName)
    zoneCaptureInfo[groupName] = nil
  end

  return next(deployedTroopsSet:GetSet()) ~= nil
end

function zoneSet:StartDeployedTroopTrigger(newGroup)
  if not self.deployedTroopTriggerInitialized then
    self:Trigger(deployedTroopsSet)
    self.deployedTroopTriggerInitialized = true
  elseif self:GetState() == "TriggerStopped" then
    self:TriggerStart()
    self:_TriggerCheck(true)
    self:__TriggerRunCheck(self.Checktime)
  else
    self:_TriggerCheck(true, newGroup)
  end
end

function zoneSet:onafterTriggerRunCheck(From, Event, To)
  if self:GetState() == "TriggerStopped" then
    return self
  end

  if not self:PruneDeadDeployedTroops() then
    self:TriggerStop()
    return self
  end

  self:_TriggerCheck()
  self:__TriggerRunCheck(self.Checktime)
  return self
end

function playRandomSound(Group, soundCategory)
    local sounds = {
        unload = {
            "troops_unload_everybody_off.ogg",
            "troops_unload_get_off.ogg",
            "troops_unload_here_we_go.ogg",
            "troops_unload_moving_out.ogg",
            "troops_unload_thanks.ogg"
        },
        loading = {
            "troops_load_to_action.ogg",
            "troops_load_ready.ogg",
            "troops_load_ao.ogg",
        }
    }
    local selectedSounds = sounds[soundCategory]
    if selectedSounds then
        local randomIndex = math.random(1, #selectedSounds)
        local selectedSound = selectedSounds[randomIndex]
        local sound = USERSOUND:New(selectedSound)
        sound:ToGroup(Group)
    end
end



function Foothold_ctld:GetTroopPickupZone(Group, Unit)
    return updateLastPickupZone(Group, Unit) or false
end

function Foothold_ctld:OnAfterTroopsPickedUp(From, Event, To, Group, Unit, Cargo, LoadedCargo)
    local pvpEnabled = GlobalSettings.pvpEnabled == true
    if Group and Group:IsAlive() then
        if not LoadedCargo then updateLastPickupZone(Group, Unit) end
        if Cargo and Cargo.GetName then
            local cargoName = Cargo:GetName()
            local cargoObject = pvpEnabled and Cargo or self:_FindTroopsCargoObject(cargoName)
            if cargoObject and cargoObject:GetStock() < 5 then
                local predicate = function(entry)
                    return entry.Stock < 5 and (not pvpEnabled or (entry.ownerSide or 2) == self.coalition)
                end
                local oldestIdx, victim, oldestTs = selectOldestUnit(TroopUnits, cargoName, predicate)
                if oldestIdx and victim then
                    if victim.Demo then
                        victim.Demo.refunded = true
                        victim.Demo.status = "refunded"
                    end
                    if pvpEnabled then self:AddStockTroops(cargoName, 1)
                    else Foothold_ctld:AddStockTroops(cargoName, 1) end
                    self:I(string.format("[RESERVE] DELETE oldest troop %s ts=%f (group=%s) after load",
                        cargoName, oldestTs, victim.groupName))
                    destroyTrackedGroup(victim)
                    if Group then messageCtldToGroup(Group, "CTLD_TROOP_LIMIT_REACHED_REMOVED_OLDEST", 12, cargoName, cargoName, victim.groupName) end
                    table.remove(TroopUnits, oldestIdx)
                    local newStock = cargoObject:GetStock()
                    for _, entry in ipairs(TroopUnits) do
                        if entry.CargoName == cargoName and (not pvpEnabled or (entry.ownerSide or 2) == self.coalition) then
                            entry.Stock = newStock
                        end
                    end
                else
                    self:I(string.format("[RESERVE] no existing troop %s groups to delete on load", cargoName))
                end
            end
        end
        playRandomSound(Group, "loading")
    else
        return
    end
end


local refundPendingSumByKey = {}
local refundPendingGidByKey = {}
local refundPendingDcsByKey = {}
local refundFlushScheduled = false

local function scheduleRefundFlush()
    if refundFlushScheduled then return end
    refundFlushScheduled = true
    timer.scheduleFunction(function()
        refundFlushScheduled = false
        for key, amount in pairs(refundPendingSumByKey) do
            if type(amount) == "table" then
                if amount.amount > 0 then
                    bc:credit(amount.ownerSide, amount.amount, refundPendingGidByKey[key], refundPendingDcsByKey[key], "Troops returned")
                end
            elseif amount and amount > 0 then
                bc:credit(2, amount, refundPendingGidByKey[key], refundPendingDcsByKey[key], "Troops returned")
            end
            refundPendingSumByKey[key] = nil
            refundPendingGidByKey[key] = nil
            refundPendingDcsByKey[key] = nil
        end
    end, {}, timer.getTime() + 2)
end

local function refundOrReturnRejectedTroops(deployer, cargoName, canCaptureZone, knownOwnerSide)
    local cname = cargoName or "unknown"
    local pvpEnabled = GlobalSettings.pvpEnabled == true
    local ownerSide = pvpEnabled and knownOwnerSide or coalition.side.BLUE
    local ownerCtld = ownerSide == 1 and Foothold_redCtld or Foothold_ctld
    if CTLDCost and priceOf then
        local dcs = deployer and deployer.GetDCSObject and deployer:GetDCSObject() or nil
        local gid = dcs and dcs:getID() or nil
        local refund
        if pvpEnabled and ownerSide == coalition.side.RED then
            refund = ownerCtld:GetCargoPrice(cname)
        else
            refund = priceOf(cname) or 0
        end
        local key = deployer and deployer.GetName and deployer:GetName() or "unknown"
        if refund > 0 then
            if pvpEnabled then
                key = ownerSide .. ":" .. key
                local queued = refundPendingSumByKey[key]
                if not queued then queued = { amount = 0, ownerSide = ownerSide }; refundPendingSumByKey[key] = queued end
                queued.amount = queued.amount + refund
            else
                refundPendingSumByKey[key] = (refundPendingSumByKey[key] or 0) + refund
            end
            if gid and not refundPendingGidByKey[key] then refundPendingGidByKey[key] = gid end
            if dcs and not refundPendingDcsByKey[key] then refundPendingDcsByKey[key] = dcs end
            scheduleRefundFlush()
        end
    end
    if canCaptureZone ~= true and cargoName and cargoName ~= "unknown" then
        local cargoObj = ownerCtld:_FindTroopsCargoObject(cargoName)
        if cargoObj then
            ownerCtld:AddStockTroops(cargoName, 1)
            sendCtldToDeployer(deployer, "CTLD_ENGINEERS_RETURNED_TO_BASE", 10)
        end
    end
end

function Foothold_ctld:OnAfterTroopsDeployed(From, Event, To, Group, Unit, Troops, Type, knownLoadedGroup, knownCargo)
    local pvpEnabled = GlobalSettings.pvpEnabled == true
    local restored = pvpEnabled and knownLoadedGroup ~= nil
    local airdrop = Troops and Troops._footholdAirdrop
    if airdrop then
        Troops._footholdAirdrop = nil
        if Unit and Unit:GetPlayerName() ~= airdrop.player then Group, Unit = nil, nil end
    elseif not Group and not restored then
        return
    end
    if restored then assert(knownLoadedGroup.Group == Troops, "CTLD restored troop group mismatch") end
    local ownerSide = pvpEnabled and self.coalition or coalition.side.BLUE

    local troopGroup = Troops
    local nativeTroopGroup, troopAlive
    if troopGroup then
        if pvpEnabled then
            nativeTroopGroup = troopGroup:GetDCSObject()
            troopAlive = nativeTroopGroup and troopGroup:IsAlive(nativeTroopGroup)
        else
            troopAlive = troopGroup:IsAlive()
        end
    end
    if troopAlive then
        if pvpEnabled and nativeTroopGroup:getCoalition() ~= ownerSide then return end
        local troopGroupName = troopGroup:GetName()
        if restored and deployedTroops[troopGroupName] == troopGroup then return end
        local currentTime = restored and knownLoadedGroup.TimeStamp or timer.getTime()
        local careerPlayerName, careerAircraftId
        if airdrop then
            careerPlayerName = airdrop.player
            careerAircraftId = bc:getCareerAircraftId(airdrop.aircraft)
        else
            careerPlayerName = restored and knownLoadedGroup.PlayerName or (Unit and Unit.GetPlayerName and Unit:GetPlayerName() or nil)
            careerAircraftId = self:_resolveCareerAircraftId(Unit)
        end
        local currentZones
        local careerDropRecorded = false
        local function recordAcceptedCareerDrop()
            if restored or #currentZones > 0 or careerDropRecorded or not careerPlayerName then return end
            careerDropRecorded = true
            self:_recordCareerAction(careerPlayerName, Unit, bc.CAREER_STAT.TroopDrops, bc.CAREER_AIRCRAFT_METRIC.TroopDrops, 1, careerAircraftId)
        end
        
        troopGroup._footholdZoneEntryComplete = nil
        deployedTroops[troopGroupName] = troopGroup
        deployedTroopsSet:AddGroup(troopGroup)
        zoneSet:StartDeployedTroopTrigger(troopGroup)

        if not restored then
            if Group and Group:IsAlive() then
                playRandomSound(Group, "unload")
            elseif not airdrop then
                return
            end
        end

        local cargoName, stock = "unknown", 0
        local cargoType = nil
        local canCaptureZone = false
        local surrenderSteps

        if restored then
            cargoName = knownLoadedGroup.CargoName
            stock = knownCargo:GetStock()
            cargoType = knownCargo.CargoType
            canCaptureZone = Demolition.CanCapture(cargoName, cargoTypeCanCaptureZone(cargoType))
        else
            local cargoData = airdrop and airdrop.cargo
            if not cargoData then
                for _, candidate in pairs(self.Cargo_Troops) do
                    local templates = candidate.Templates
                    if templates then
                        local templateName = type(templates) == "table" and templates[1] or templates
                        if string.find(troopGroupName, templateName, 1, true) then
                            cargoData = candidate
                            break
                        end
                    end
                end
            end
            if cargoData then
                cargoName = cargoData:GetName()
                stock = cargoData:GetStock()
                cargoType = cargoData.CargoType
                canCaptureZone = Demolition.CanCapture(cargoName, cargoTypeCanCaptureZone(cargoType))
                if ownerSide == coalition.side.BLUE and canCaptureZone and isCtldBuildRewardPlayer(careerPlayerName)
                    and (cargoName == "Squad 8" or cargoName == "Platoon 16" or cargoName == "Platoon 32") then
                    surrenderSteps = cargoData:GetCratesNeeded() / 8
                end
            end
        end
        local maxTimestamp = 0
        local existing
        for _, group in ipairs(TroopUnits) do
            if group.CargoName == cargoName and (not pvpEnabled or (group.ownerSide or 2) == ownerSide) then
                if not restored and group.Timestamp > maxTimestamp then maxTimestamp = group.Timestamp end
                group.Stock = stock
            end
            if not existing and group.groupName == troopGroupName then existing = group end
        end
        local newTimestamp = restored and currentTime or (maxTimestamp > 0 and (maxTimestamp + 1) or currentTime)
        if existing then
            existing.Timestamp = newTimestamp
            existing.Stock = stock
            existing.Group = troopGroup
            existing.CargoName = cargoName
            existing.PlayerName = careerPlayerName
            if pvpEnabled then existing.ownerSide = ownerSide end
        else
            table.insert(TroopUnits, {
                groupName = troopGroupName,
                Timestamp = newTimestamp,
                Group = troopGroup,
                CargoName = cargoName,
                Stock = stock,
                PlayerName = careerPlayerName,
                ownerSide = pvpEnabled and ownerSide or nil
            })
        end
        if pvpEnabled then
            self:RegisterPlayerCtldRewardGroup(troopGroup, cargoName, careerPlayerName, nativeTroopGroup)
        else
            self:RegisterPlayerCtldRewardGroup(troopGroup, cargoName, careerPlayerName)
        end

        local trackedEntry
        if not restored and (cargoName == Demolition.CARGO_NAME or cargoName == Foothold_ctld.SpyTeam.CARGO_NAME) then trackedEntry = Demolition.FindEntry(troopGroupName) end
        if not restored and cargoName == Demolition.CARGO_NAME then
            trackedEntry.Demo = {
                deployer = Group,
                ownerPlayerName = careerPlayerName,
                ownerGroupName = airdrop and airdrop.groupName or Group:GetName(),
                dropPoint = troopGroup:GetCoordinate():GetVec3(),
                targetZoneName = nil,
                status = "ingress",
                routeGeneration = 0,
                assignedTargets = {},
                currentTarget = nil,
                planted = {},
                refunded = false,
                deathReported = false,
                extractionAnnounced = false,
            }
        elseif not restored and cargoName == Foothold_ctld.SpyTeam.CARGO_NAME then
            Foothold_ctld.SpyTeam.Initialize(
                trackedEntry,
                Group,
                careerPlayerName,
                airdrop and airdrop.groupName or Group:GetName(),
                troopGroup:GetCoordinate():GetVec3()
            )
        end

        local oldestUnit = nil
        local oldestTimestamp = math.huge
        if not restored then
        for _, group in ipairs(TroopUnits) do
            if group.CargoName == cargoName
               and (not pvpEnabled or (group.ownerSide or 2) == ownerSide)
               and group.Timestamp < newTimestamp
               and group.Stock < 5
            then
                if group.Timestamp < oldestTimestamp then
                    oldestTimestamp = group.Timestamp
                    oldestUnit = group
                end
            end
        end
        end
        if oldestUnit then
            if oldestUnit.Demo then
                oldestUnit.Demo.refunded = true
                oldestUnit.Demo.status = "refunded"
            end
            if pvpEnabled then self:AddStockTroops(oldestUnit.CargoName, 1)
            else Foothold_ctld:AddStockTroops(oldestUnit.CargoName, 1) end
            local dcsGroup = GROUP:FindByName(oldestUnit.groupName)
            if dcsGroup and dcsGroup:IsAlive() then
                dcsGroup:Destroy()
            end
            for i, group in ipairs(TroopUnits) do
                if group.groupName == oldestUnit.groupName then
                    table.remove(TroopUnits, i)
                    break
                end
            end
        end
        currentZones = {}
        for _, zC in ipairs(bc:getZones()) do
            local missionZoneName = zC.zone
            local zone = getSupplyZoneWrapper(missionZoneName)
            if zone and troopGroup:IsPartlyOrCompletelyInZone(zone) then
                local zoneName = zone:GetName()
                table.insert(currentZones, {zoneName = zoneName, zoneObject = zC, zoneWrapper = restored and zone or nil})
            end
        end

        if restored then
            zoneCaptureInfo[troopGroupName] = { troopGroup = troopGroup, zoneName = nil, cargoName = cargoName, cargoType = cargoType, ownerSide = ownerSide, canCaptureZone = canCaptureZone, careerPlayerName = careerPlayerName, careerAircraftId = careerAircraftId }
            if currentZones[1] then
                zoneSet:OnAfterEnteredZone(From, Event, To, troopGroup, currentZones[1].zoneWrapper)
            end
            return
        end

        if cargoName == Demolition.CARGO_NAME then
            zoneCaptureInfo[troopGroupName] = {
                troopGroup = troopGroup,
                zoneName = nil,
                deployer = Group,
                cargoName = cargoName,
                cargoType = cargoType,
                canCaptureZone = false,
                pickupZoneName = troopGroup._footholdPickupZone or false,
                careerPlayerName = careerPlayerName,
                careerAircraftId = careerAircraftId,
            }
            recordAcceptedCareerDrop()
            Demolition.Start(trackedEntry)
            for _, zoneData in ipairs(currentZones) do
                if trackedEntry.Demo.targetZoneName == zoneData.zoneName then
                    zoneCaptureInfo[troopGroupName].zoneName = zoneData.zoneName
                    break
                end
            end
            return
        end

        if cargoName == Foothold_ctld.SpyTeam.CARGO_NAME then
            zoneCaptureInfo[troopGroupName] = {
                troopGroup = troopGroup,
                zoneName = nil,
                deployer = Group,
                cargoName = cargoName,
                cargoType = cargoType,
                canCaptureZone = false,
                pickupZoneName = troopGroup._footholdPickupZone or false,
                careerPlayerName = careerPlayerName,
                careerAircraftId = careerAircraftId,
            }
            recordAcceptedCareerDrop()
            Foothold_ctld.SpyTeam.Start(trackedEntry)
            for _, zoneData in ipairs(currentZones) do
                if trackedEntry.Spy.targetZoneName == zoneData.zoneName then
                    zoneCaptureInfo[troopGroupName].zoneName = zoneData.zoneName
                    Foothold_ctld.SpyTeam.HandleEnteredZone(trackedEntry, zoneData.zoneObject)
                    break
                end
            end
            return
        end

        local pickupZoneName = troopGroup._footholdPickupZone or false

        if #currentZones > 0 then
            for _, zoneData in ipairs(currentZones) do
                local currentZone = zoneData.zoneObject
                local zoneName    = zoneData.zoneName

                if not currentZone then
                    zoneCaptureInfo[troopGroupName] = { troopGroup = troopGroup, zoneName = zoneName, deployer = Group, cargoName = cargoName, cargoType = cargoType, ownerSide = pvpEnabled and ownerSide or nil, canCaptureZone = canCaptureZone, pickupZoneName = pickupZoneName, careerPlayerName = careerPlayerName, careerAircraftId = careerAircraftId }
                    recordAcceptedCareerDrop()
                    return
                end
                if currentZone.side == ownerSide then
                    local sameZone = pickupZoneName and zoneName and pickupZoneName == zoneName
                    local need = currentZone:canRecieveSupply() or false
                    if not pickupZoneName or sameZone or (pickupZoneName and not need) then
                        if pvpEnabled then refundOrReturnRejectedTroops(Group, cargoName, canCaptureZone, ownerSide)
                        else refundOrReturnRejectedTroops(Group, cargoName, canCaptureZone) end
                        troopGroup:Destroy()
                        deployedTroops[troopGroupName] = nil
                        deployedTroopsSet:RemoveGroupsByName(troopGroupName)
                        zoneCaptureInfo[troopGroupName] = nil
                        return
                    end
                    zoneCaptureInfo[troopGroupName] = { troopGroup = troopGroup, zoneName = zoneName, deployer = Group, cargoName = cargoName, cargoType = cargoType, ownerSide = pvpEnabled and ownerSide or nil, canCaptureZone = canCaptureZone, pickupZoneName = pickupZoneName, careerPlayerName = careerPlayerName, careerAircraftId = careerAircraftId }
                    troopGroup._footholdZoneEntryComplete = canCaptureZone
                    if canCaptureZone then recordAcceptedCareerDrop() end
                    CaptureZoneIfNeutral()
                    return
                end
                if currentZone.side == 3 - ownerSide then
                    local entry = { troopGroup = troopGroup, zoneName = zoneName, deployer = Group, cargoName = cargoName, cargoType = cargoType, ownerSide = pvpEnabled and ownerSide or nil, canCaptureZone = canCaptureZone, pickupZoneName = pickupZoneName, careerPlayerName = careerPlayerName, careerAircraftId = careerAircraftId, surrenderSteps = surrenderSteps }
                    zoneCaptureInfo[troopGroupName] = entry
                    troopGroup._footholdZoneEntryComplete = canCaptureZone
                    if surrenderSteps then zoneSet:QueueTroopSurrender(currentZone, entry) end
                    recordAcceptedCareerDrop()
                    return
                end
                if currentZone.side == 0 then
                    zoneCaptureInfo[troopGroupName] = { troopGroup = troopGroup, zoneName = zoneName, deployer = Group, cargoName = cargoName, cargoType = cargoType, ownerSide = pvpEnabled and ownerSide or nil, canCaptureZone = canCaptureZone, pickupZoneName = pickupZoneName, careerPlayerName = careerPlayerName, careerAircraftId = careerAircraftId }
                    troopGroup._footholdZoneEntryComplete = canCaptureZone
                    recordAcceptedCareerDrop()
                    CaptureZoneIfNeutral()
                    if canCaptureZone then return end
                end
            end
        else
            zoneCaptureInfo[troopGroupName] = { troopGroup = troopGroup, zoneName = nil, deployer = Group, cargoName = cargoName, cargoType = cargoType, ownerSide = pvpEnabled and ownerSide or nil, canCaptureZone = canCaptureZone, pickupZoneName = pickupZoneName, careerPlayerName = careerPlayerName, careerAircraftId = careerAircraftId, surrenderSteps = surrenderSteps }
            recordAcceptedCareerDrop()
        end
    end
end
function zoneSet:OnAfterEnteredZone(From, Event, To, EnteredGroup, Zone)
    local troopGroup = EnteredGroup
    if troopGroup and not troopGroup._footholdZoneEntryComplete and troopGroup:IsAlive() then
        local troopGroupName = troopGroup:GetName()
        local zoneName       = Zone:GetName()
        local currentZone    = bc:getZoneByName(zoneName)

        if not zoneCaptureInfo[troopGroupName] then
            zoneCaptureInfo[troopGroupName] = { troopGroup = troopGroup, zoneName = zoneName, cargoType = nil, canCaptureZone = nil }
        else
            zoneCaptureInfo[troopGroupName].zoneName   = zoneName
            zoneCaptureInfo[troopGroupName].troopGroup = troopGroup
        end
        if not zoneCaptureInfo[troopGroupName].cargoName then
            local cname = "unknown"
            for _, g in ipairs(TroopUnits) do
                if g.groupName == troopGroupName then
                    cname = g.CargoName
                    if GlobalSettings.pvpEnabled == true then zoneCaptureInfo[troopGroupName].ownerSide = g.ownerSide end
                    break
                end
            end
            zoneCaptureInfo[troopGroupName].cargoName = cname
        end
        local pvpEnabled = GlobalSettings.pvpEnabled == true
        local ownerSide = pvpEnabled and zoneCaptureInfo[troopGroupName].ownerSide or coalition.side.BLUE
        if ownerSide == nil then ownerSide = coalition.side.BLUE end
        if zoneCaptureInfo[troopGroupName].cargoName == Demolition.CARGO_NAME then
            trigger.action.outText(L10N:Format("CTLD_DEMO_ENTERED_ZONE", zoneName), 10)
        elseif zoneCaptureInfo[troopGroupName].cargoName == Foothold_ctld.SpyTeam.CARGO_NAME then
            -- Spy entry messaging is emitted only when its selected Red zone activates Intel.
        else
            if pvpEnabled then
                trigger.action.outTextForCoalition(ownerSide, L10N:Format("CTLD_TROOP_GROUP_ENTERED_ZONE", zoneName), 10)
            else
                trigger.action.outText(L10N:Format("CTLD_TROOP_GROUP_ENTERED_ZONE", zoneName), 10)
            end
        end
        if zoneCaptureInfo[troopGroupName].cargoType == nil then
            if pvpEnabled then
                zoneCaptureInfo[troopGroupName].cargoType = getCargoTypeByName(zoneCaptureInfo[troopGroupName].cargoName, ownerSide)
            else
                zoneCaptureInfo[troopGroupName].cargoType = getCargoTypeByName(zoneCaptureInfo[troopGroupName].cargoName)
            end
        end
        if zoneCaptureInfo[troopGroupName].canCaptureZone == nil then
            zoneCaptureInfo[troopGroupName].canCaptureZone = Demolition.CanCapture(
                zoneCaptureInfo[troopGroupName].cargoName,
                cargoTypeCanCaptureZone(zoneCaptureInfo[troopGroupName].cargoType)
            )
        end
        if zoneCaptureInfo[troopGroupName].pickupZoneName == nil then
            zoneCaptureInfo[troopGroupName].pickupZoneName = troopGroup._footholdPickupZone or false
        end

        local trackedEntry
        if zoneCaptureInfo[troopGroupName].cargoName == Foothold_ctld.SpyTeam.CARGO_NAME or zoneCaptureInfo[troopGroupName].cargoName == Demolition.CARGO_NAME then
            trackedEntry = Demolition.FindEntry(troopGroupName)
        end
        if zoneCaptureInfo[troopGroupName].cargoName == Foothold_ctld.SpyTeam.CARGO_NAME then
            if trackedEntry and trackedEntry.Spy then
                zoneCaptureInfo[troopGroupName].zoneName = trackedEntry.Spy.targetZoneName
                if trackedEntry.Spy.targetZoneName == zoneName and currentZone then
                    Foothold_ctld.SpyTeam.HandleEnteredZone(trackedEntry, currentZone)
                end
            end
            return
        end
        if zoneCaptureInfo[troopGroupName].cargoName == Demolition.CARGO_NAME then
            if trackedEntry
              and trackedEntry.Demo
              and trackedEntry.Demo.targetZoneName == zoneName
              and currentZone
            then
                if currentZone.side == coalition.side.RED then
                    Demolition.RebalanceZone(zoneName)
                else
                    local result = Demolition.HandleZoneState(trackedEntry, currentZone)
                    if result == "refunded" then
                        deployedTroops[troopGroupName] = nil
                        deployedTroopsSet:RemoveGroupsByName(troopGroupName)
                        zoneCaptureInfo[troopGroupName] = nil
                    end
                end
            end
            return
        end

        if zoneCaptureInfo[troopGroupName].canCaptureZone and currentZone then
            troopGroup._footholdZoneEntryComplete = true
            if currentZone.side == ownerSide or currentZone.side == 0 then
                timer.scheduleFunction(function() CaptureZoneIfNeutral() end, {}, timer.getTime() + 10)
            else
                self:QueueTroopSurrender(currentZone, zoneCaptureInfo[troopGroupName])
            end
        end
    end
end

function completePendingBlueCtldTroop(zoneObj, payload, succeeded)
    local troopGroupName = payload.groupName
    local ownerSide, ownerCtld = coalition.side.BLUE, Foothold_ctld
    if GlobalSettings.pvpEnabled == true then
        ownerSide = payload.ownerSide
        if ownerSide == nil then ownerSide = coalition.side.BLUE end
        assert(ownerSide == 1 or ownerSide == 2, "invalid CTLD troop owner")
        ownerCtld = ownerSide == 1 and Foothold_redCtld or Foothold_ctld
    end
    if succeeded then
        local pname = payload.playerName
        local joinedCapture = payload.joinedCapture == true
        if joinedCapture then
            ownerCtld:_recordCareerAction(pname, nil, bc.CAREER_STAT.SupplyUnitsDelivered,
                bc.CAREER_AIRCRAFT_METRIC.SupplyUnitsDelivered, 1, payload.careerAircraftId)
            if pname then bc:recordCareerStat(pname, bc.CAREER_STAT.ZoneSupplyUnits, 1) end
        else
            ownerCtld:_recordCareerAction(pname, nil, bc.CAREER_STAT.TroopCaptures, nil, 1, payload.careerAircraftId)
        end
        if pname and bc.playerContributions[ownerSide][pname] ~= nil then
            local rewardKey = joinedCapture and "Zone supply delivery" or "Zone capture"
            local reward = (bc.rewards[rewardKey] or (joinedCapture and 150 or 200)) * 0.5
            bc:addContribution(pname, ownerSide, reward)
            bc:addTempStat(pname, joinedCapture and "Zone supply delivery (troops)" or "Zone capture (troops)", 1)
            local T = getFootholdLocalization():ForLocale()
            local action = joinedCapture and "stocked" or "captured"
            trigger.action.outTextForCoalition(ownerSide,
                T:Format("CTLD_TROOP_ZONE_EVENT_LINE", pname, ctldTroopZoneActionText(T, action), zoneObj.zone), 20)
        end
    end
    if troopGroupName then
        deployedTroops[troopGroupName] = nil
        deployedTroopsSet:RemoveGroupsByName(troopGroupName)
        zoneCaptureInfo[troopGroupName] = nil
    end
end

bc:registerPendingCaptureHandler("blue_ctld_troop_capture", completePendingBlueCtldTroop)


do
(function()
local captureRunning = false
local captureQueued

local function queueCaptureZones(zones)
    -- A full request covers every queued zone.
    if captureQueued == true then return end
    if zones == true or not captureQueued then
        captureQueued = zones
        return
    end
    for name, zone in pairs(zones) do
        captureQueued[name] = zone
    end
end

local function processQueuedCaptures()
    if captureRunning or not captureQueued then return end
    local requestedZones = captureQueued
    captureQueued = nil

    local troopGroupNames = {}
    for name, data in pairs(zoneCaptureInfo) do
        if requestedZones == true or requestedZones[data.zoneName] then
            troopGroupNames[#troopGroupNames + 1] = name
        end
    end
    if #troopGroupNames == 0 then return end
    captureRunning = true
    local pvpEnabled = GlobalSettings.pvpEnabled == true

    local zoneEvents   = {}
    local totalReward  = pvpEnabled and { [1] = 0, [2] = 0 } or 0
    local retrigger    = false
    local landedThisRun= {}

    local function cleanupDeployment(name)
        zoneSet:ReleaseTroopSurrender(zoneCaptureInfo[name])
        deployedTroops[name] = nil
        deployedTroopsSet:RemoveGroupsByName(name)
        zoneCaptureInfo[name] = nil
        retrigger = true
    end

    local function noteEvent(zoneName, pname, field, reward, ownerSide)
        if not zoneName or not pname then return end
        if pvpEnabled then
            local key = ownerSide .. ":" .. zoneName
            zoneEvents[key] = zoneEvents[key] or { player = pname, ownerSide = ownerSide, zoneName = zoneName }
            zoneEvents[key][field] = true
            totalReward[ownerSide] = totalReward[ownerSide] + reward
        else
            zoneEvents[zoneName] = zoneEvents[zoneName] or { player = pname }
            zoneEvents[zoneName][field] = true
            totalReward = totalReward + reward
        end
    end

    local function processNextGroup(index)
        local verb
         if index > #troopGroupNames then
            if next(zoneEvents) then
                local lines = {}
                local T = getFootholdLocalization():ForLocale()
                for z,ev in pairs(zoneEvents) do
                    
                    if ev.captured and ev.upgraded then
                        verb = 'captured and upgraded'
                    elseif ev.captured then
                        verb = 'captured'
                    elseif ev.stocked then
                        verb = 'stocked'
                    else
                        verb = 'upgraded'
                    end
                    if pvpEnabled then
                        local ownLines = lines[ev.ownerSide]
                        if not ownLines then ownLines = {}; lines[ev.ownerSide] = ownLines end
                        ownLines[#ownLines + 1] = T:Format("CTLD_TROOP_ZONE_EVENT_LINE", ev.player, ctldTroopZoneActionText(T, verb), ev.zoneName)
                    else
                        lines[#lines + 1] = T:Format("CTLD_TROOP_ZONE_EVENT_LINE", ev.player, ctldTroopZoneActionText(T, verb), z)
                    end
                end
                                
                local players
                if pvpEnabled then players = {} else players = coalition.getPlayers(2) end
                local zones = bc:getZones()
                local anyLanded = pvpEnabled and {} or false
                local playersToCheck = {}
                for _, ev in pairs(zoneEvents) do
                    local ownerSide = pvpEnabled and ev.ownerSide or coalition.side.BLUE
                    if ev.player and bc.playerContributions[ownerSide][ev.player] ~= nil then
                        playersToCheck[ev.player] = pvpEnabled and ownerSide or true
                    end
                end
                for pname, selectedSide in pairs(playersToCheck) do
                    local ownerSide = pvpEnabled and selectedSide or coalition.side.BLUE
                    local ownPlayers = players
                    if pvpEnabled then
                        ownPlayers = players[ownerSide]
                        if not ownPlayers then ownPlayers = coalition.getPlayers(ownerSide); players[ownerSide] = ownPlayers end
                    end
                    for _, playerUnit in ipairs(ownPlayers) do
                        if playerUnit:getPlayerName() == pname then
                            if not Utils.isInAir(playerUnit) then
                                for _, zoneData in ipairs(zones) do
                                    if zoneData.side == ownerSide and Utils.isInZone(playerUnit, zoneData.zone) then
                                        if not landedThisRun[pname] then
                                            local pnameCap = pname
                                            local unitCap = playerUnit
                                            SCHEDULER:New(nil,function()
                                                if not unitCap or not unitCap:isExist() then return end
                                                local landingEvent = {
                                                    id = world.event.S_EVENT_LAND,
                                                    time = timer.getAbsTime(),
                                                    initiator = unitCap,
                                                    initiatorPilotName = pnameCap,
                                                    initiator_unit_type = unitCap:getTypeName(),
                                                    initiator_coalition = ownerSide,
                                                    skipRewardMsg = true
                                                }
                                                world.onEvent(landingEvent)
                                            end,{},5,0)
                                            landedThisRun[pname] = true
                                        end
                                        if pvpEnabled then anyLanded[ownerSide] = true else anyLanded = true end
                                        break
                                    end
                                end
									 
                            end
                            break
                        end
                    end
                end
                if pvpEnabled then
                    if lines[1] and not anyLanded[1] then
                        trigger.action.outTextForCoalition(1, table.concat(lines[1], '\n')..'\n'..T:Format("CTLD_TROOP_ZONE_EVENT_TOTAL", totalReward[1]), 20)
                    end
                    if lines[2] and not anyLanded[2] then
                        trigger.action.outTextForCoalition(2, table.concat(lines[2], '\n')..'\n'..T:Format("CTLD_TROOP_ZONE_EVENT_TOTAL", totalReward[2]), 20)
                    end
                elseif not anyLanded then
                    trigger.action.outTextForCoalition(2, table.concat(lines, '\n')..'\n'..T:Format("CTLD_TROOP_ZONE_EVENT_TOTAL", totalReward), 20)
                end
            end

            captureRunning = false
            if retrigger and next(zoneCaptureInfo) then queueCaptureZones(requestedZones) end
            processQueuedCaptures()
            return
        end


        local troopGroupName = troopGroupNames[index]
        local data = zoneCaptureInfo[troopGroupName]

        local function scheduleNext(delay)
            local wait = delay
            if wait == nil then
                wait = 5
            elseif wait <= 0 then
                wait = 0.1
            end
            timer.scheduleFunction(function() processNextGroup(index + 1) end, {}, timer.getTime() + wait)
        end

        local scopedZone = data and requestedZones ~= true and requestedZones[data.zoneName]
        if not data or (requestedZones ~= true and not scopedZone) then
            scheduleNext(0)
            return
        end

        local ownerSide = pvpEnabled and data.ownerSide or coalition.side.BLUE
        if ownerSide == nil then ownerSide = coalition.side.BLUE end
        local ownerCtld = ownerSide == 1 and Foothold_redCtld or Foothold_ctld
        local troopGroup = data.troopGroup
        if not troopGroup or not troopGroup:IsAlive() then
            cleanupDeployment(troopGroupName)
            scheduleNext(5)
            return
        end

        local captureObjectState = bc:isPendingCaptureObject(troopGroupName)
        if captureObjectState == "active" then
            zoneCaptureInfo[troopGroupName] = nil
            scheduleNext(0)
            return
        elseif captureObjectState == "consumed" then
            troopGroup:Destroy()
            cleanupDeployment(troopGroupName)
            scheduleNext(0)
            return
        end

        local zoneName = data.zoneName
        if not zoneName then
            scheduleNext(5)
            return
        end

        local currentZone = scopedZone or bc:getZoneByName(zoneName)
        if not currentZone then
            scheduleNext(5)
            return
        end
        if data.canCaptureZone == nil then
            if pvpEnabled then
                if data.cargoType == nil then data.cargoType = getCargoTypeByName(data.cargoName, ownerSide) end
            else
                data.cargoType = data.cargoType or getCargoTypeByName(data.cargoName)
            end
            data.canCaptureZone = Demolition.CanCapture(data.cargoName, cargoTypeCanCaptureZone(data.cargoType))
        end
        if data.cargoName == Foothold_ctld.SpyTeam.CARGO_NAME then
            scheduleNext(5)
            return
        end
        if data.cargoName == Demolition.CARGO_NAME then
            local trackedEntry = Demolition.FindEntry(troopGroupName)
            if trackedEntry
              and trackedEntry.Demo
              and trackedEntry.Demo.targetZoneName == zoneName
              and troopGroup:IsPartlyOrCompletelyInZone(getSupplyZoneWrapper(zoneName))
            then
                local result = Demolition.HandleZoneState(trackedEntry, currentZone)
                if result == "refunded" then
                    cleanupDeployment(troopGroupName)
                    scheduleNext(1)
                    return
                end
            end
            scheduleNext(5)
            return
        end
        local sameZone = data.pickupZoneName and zoneName and data.pickupZoneName == zoneName
        if troopGroup._footholdZoneEntryComplete and (currentZone.side == ownerSide or sameZone or not currentZone.active) then
            local zone = getSupplyZoneWrapper(zoneName)
            if not zone or not troopGroup:IsPartlyOrCompletelyInZone(zone) then
                scheduleNext(0)
                return
            end
        end
        if not data.pickupZoneName and currentZone.side == ownerSide then
            if pvpEnabled then refundOrReturnRejectedTroops(data.deployer, data.cargoName, data.canCaptureZone, ownerSide)
            else refundOrReturnRejectedTroops(data.deployer, data.cargoName, data.canCaptureZone) end
            troopGroup:Destroy()
            cleanupDeployment(troopGroupName)
            scheduleNext(1)
            return
        end

        if data.canCaptureZone ~= true then
            if currentZone.side == ownerSide then
                local cargoName = data.cargoName
                if cargoName and cargoName ~= "unknown" then
                    local cargoObj = ownerCtld:_FindTroopsCargoObject(cargoName)
                    if cargoObj then
                        ownerCtld:AddStockTroops(cargoName, 1)
                        sendCtldToDeployer(data.deployer, "CTLD_TROOPS_RETURNED_TO_BASE", 10)
                    end
                end
                troopGroup:Destroy()
                cleanupDeployment(troopGroupName)
                scheduleNext(1)
                return
            end
            scheduleNext(5)
            return
        end

        if not data.pickupZoneName then
            scheduleNext(5)
            return
        end

        if sameZone then
            if pvpEnabled then refundOrReturnRejectedTroops(data.deployer, data.cargoName, data.canCaptureZone, ownerSide)
            else refundOrReturnRejectedTroops(data.deployer, data.cargoName, data.canCaptureZone) end
            troopGroup:Destroy()
            cleanupDeployment(troopGroupName)
            scheduleNext(1)
            return
        end

        local careerPname = data.careerPlayerName
        local pname = nil
        local pilot = nil
        if data.deployer and data.deployer:IsAlive() then
            pilot = data.deployer:GetUnits()[1]
            if pilot and pilot:GetPlayerName() then pname = pilot:GetPlayerName() end
        end
        local careerOwner = pname or careerPname
        local careerAircraftId = ownerCtld:_resolveCareerAircraftId(pilot) or data.careerAircraftId

        if currentZone.side == 0 and currentZone.active then
            local joinedCapture = currentZone.pendingCapture ~= nil
            local cargoObj = data.cargoName and ownerCtld:_FindTroopsCargoObject(data.cargoName) or nil
            local templates = cargoObj and cargoObj:GetTemplates() or nil
            local accepted = currentZone:startPendingCapture(ownerSide, {
                kind = "group",
                name = troopGroupName,
                template = templates and templates[1] or nil,
                position = troopGroup:GetCoordinate():GetVec3(),
                heading = troopGroup:GetHeading() or 0,
                destroyOnFinish = true,
                tombstone = true,
                stopGroup = true,
                delivery = {
                    handler = "blue_ctld_troop_capture",
                    payload = {
                        groupName = troopGroupName,
                        ownerSide = pvpEnabled and ownerSide or nil,
                        playerName = careerOwner,
                        careerAircraftId = careerAircraftId,
                        joinedCapture = joinedCapture,
                    },
                },
            })
            if accepted then
                zoneCaptureInfo[troopGroupName] = nil
                scheduleNext(0)
                return
            end
            scheduleNext(5)
            return
        elseif currentZone.side == ownerSide then
            bc:_applyRegularSupplyDelivery(currentZone, ownerSide, timer.getAbsTime(), true)
            ownerCtld:_recordCareerAction(careerOwner, pilot, bc.CAREER_STAT.SupplyUnitsDelivered,
                bc.CAREER_AIRCRAFT_METRIC.SupplyUnitsDelivered, 1, careerAircraftId)
            if careerOwner then bc:recordCareerStat(careerOwner, bc.CAREER_STAT.ZoneSupplyUnits, 1) end
            troopGroup:Destroy()
            if pname and bc.playerContributions[ownerSide][pname] ~= nil then
                local reward = (bc.rewards['Zone supply delivery'] or 150) * 0.5
                bc:addContribution(pname, ownerSide, reward)
                bc:addTempStat(pname, 'Zone supply delivery (troops)', 1)
                if pvpEnabled then noteEvent(zoneName, pname, 'stocked', reward, ownerSide)
                else noteEvent(zoneName, pname, 'stocked', reward) end
            end
            cleanupDeployment(troopGroupName)
            scheduleNext(5)
            return
        elseif not currentZone.active then
            troopGroup:Destroy()
            cleanupDeployment(troopGroupName)
            scheduleNext(5)
            return
        end

        scheduleNext(5)
    end

    processNextGroup(1)

end

function CaptureZoneIfNeutral(knownZone)
    queueCaptureZones(knownZone and { [knownZone.zone] = knownZone } or true)
    processQueuedCaptures()
end
end)()
end

local function RefillMissingWithCountTable()
    if Foothold_ctld.buildRunning > 0 then
        return
    end
  local countTable = Foothold_ctld:_CountStockPlusInHeloPlusAliveGroups()
  local unitsByName = {}
  for _, cfg in pairs(Foothold_ctld.C130GetUnits or {}) do
    if cfg and cfg.Name then
      unitsByName[cfg.Name] = true
    end
  end

  for cargoName, info in pairs(countTable) do
    local stock0 = info.Stock0 or 0
    local sum    = info.Sum or 0
    local needed = stock0 - sum
    local crateObj = nil

    if needed > 0 then
      local isTroop  = Foothold_ctld:_FindTroopsCargoObject(cargoName)  ~= nil
      crateObj = Foothold_ctld:_FindCratesCargoObject(cargoName)
      local isCrates = crateObj ~= nil
      local isUnits  = unitsByName[cargoName] == true

      if isTroop then
        Foothold_ctld:AddStockTroops(cargoName, needed)
        --env.info(string.format("[Refill] TROOPS '%s': sum=%d < stock0=%d => +%d stock added.",
          --cargoName, sum, stock0, needed))
      end
      if isCrates then
        Foothold_ctld:AddStockCrates(cargoName, needed)
        --env.info(string.format("[Refill] CRATES '%s': sum=%d < stock0=%d => +%d stock added.",
          --cargoName, sum, stock0, needed))
      end
      if isUnits then
        Foothold_ctld:AddStockUnits(cargoName, needed)
        --env.info(string.format("[Refill] UNITS '%s': sum=%d < stock0=%d => +%d stock added.",
          --cargoName, sum, stock0, needed))
      end
    end

    if sum > stock0 then
      local cargoObj = crateObj or Foothold_ctld:_FindCratesCargoObject(cargoName)
      if cargoObj then
        local oldStock = cargoObj.Stock or 0
        if oldStock > 0 then
          local difference = sum - stock0
          local newStock   = oldStock - difference
          if newStock < 5 then
            newStock = 5
          end
          cargoObj.Stock = newStock
        end
      end
    end
  end

  local touchedZones = {}
  for _, entry in ipairs(TroopUnits) do
    local demo = entry.Demo
    if demo and not demo.deathReported and demo.status ~= "refunded" then
      Demolition.RefreshPendingBatch(entry)
      local alive = entry.Group and entry.Group:IsAlive()
      if not alive then
        local extracted = entry.Group and (entry.Group.ExtractTime or 0) > 0
        demo.status = extracted and "extracted" or "killed"
        demo.deathReported = true
        if not extracted then
          local displayZone = demo.targetZoneName or L10N:Get("COMMON_UNKNOWN")
          trigger.action.outTextForCoalition(
            coalition.side.BLUE,
            L10N:Format("CTLD_DEMO_KILLED", displayZone),
            15
          )
        end
        if demo.targetZoneName then touchedZones[demo.targetZoneName] = true end
      end
    end
  end
  for zoneName in pairs(touchedZones) do
    Demolition.RebalanceZone(zoneName)
  end
end

TIMER:New(RefillMissingWithCountTable):Start(60, 60)


do
  (function(interval)
    if interval == 3 then
      TIMER:New(tickZoneSupply):Start(15, 3)
    else
      -- Run both schedules from one timer. A nil filter checks both cargo types.
      local firstCheck = timer.getTime() + 15
      timer.scheduleFunction(function(schedule, time)
        local ordinaryDue = time + 0.000001 >= schedule.ordinary
        local c130Due = time + 0.000001 >= schedule.c130
        if ordinaryDue then schedule.ordinary = time + interval end
        if c130Due then schedule.c130 = time + 3 end

        local c130Only
        if ordinaryDue ~= c130Due then c130Only = c130Due end
        tickZoneSupply(c130Only)
        return math.min(schedule.ordinary, schedule.c130)
      end, { ordinary = firstCheck, c130 = firstCheck }, firstCheck)
    end
  end)(math.max(3, math.min(6, math.floor(tonumber(CTLDCargoTrackingInterval) or 3))))
end


BASE:I("CTLD script initialized")
