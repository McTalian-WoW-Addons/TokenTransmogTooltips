local addonName, ns = ...

local mergeTable = ns.mergeTable

---@class VenomousAbyssEvoker
---@field RAID_FINDER table<string, table>
---@field NORMAL table<string, table>
---@field HEROIC table<string, table>
---@field MYTHIC table<string, table>

ns._Gear.VenomousAbyss.EVOKER = {
	["RAID_FINDER"] = {
		["HELM"] = { [131729] = { 307045 } },
		["SHOULDERS"] = { [131730] = { 307029 } },
		["CHEST"] = { [131731] = { 307069 } },
		["GAUNTLETS"] = { [131735] = { 307053 } },
		["LEGGINGS"] = { [131732] = { 307037 } },
	},
	["NORMAL"] = {
		["HELM"] = { [131702] = { 307044 } },
		["SHOULDERS"] = { [131703] = { 307028 } },
		["CHEST"] = { [131704] = { 307068 } },
		["GAUNTLETS"] = { [131708] = { 307052 } },
		["LEGGINGS"] = { [131705] = { 307036 } },
	},
	["HEROIC"] = {
		["HELM"] = { [131720] = { 307046 } },
		["SHOULDERS"] = { [131721] = { 307030 } },
		["CHEST"] = { [131722] = { 307070 } },
		["GAUNTLETS"] = { [131726] = { 307054 } },
		["LEGGINGS"] = { [131723] = { 307038 } },
	},
	["MYTHIC"] = {
		["HELM"] = { [131762] = { 307047 } },
		["SHOULDERS"] = { [131763] = { 307031 } },
		["CHEST"] = { [131764] = { 307071 } },
		["GAUNTLETS"] = { [131744] = { 307055 } },
		["LEGGINGS"] = { [131741] = { 307039 } },
	},
}

local EVOKER_RAID_FINDER_ALL_GEAR = {}
mergeTable(EVOKER_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["RAID_FINDER"]["HELM"])
mergeTable(EVOKER_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["RAID_FINDER"]["SHOULDERS"])
mergeTable(EVOKER_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["RAID_FINDER"]["CHEST"])
mergeTable(EVOKER_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["RAID_FINDER"]["GAUNTLETS"])
mergeTable(EVOKER_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["RAID_FINDER"]["LEGGINGS"])
ns._Gear.VenomousAbyss.EVOKER["RAID_FINDER"]["ALL"] = EVOKER_RAID_FINDER_ALL_GEAR

local EVOKER_NORMAL_ALL_GEAR = {}
mergeTable(EVOKER_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["NORMAL"]["HELM"])
mergeTable(EVOKER_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["NORMAL"]["SHOULDERS"])
mergeTable(EVOKER_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["NORMAL"]["CHEST"])
mergeTable(EVOKER_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["NORMAL"]["GAUNTLETS"])
mergeTable(EVOKER_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["NORMAL"]["LEGGINGS"])
ns._Gear.VenomousAbyss.EVOKER["NORMAL"]["ALL"] = EVOKER_NORMAL_ALL_GEAR

local EVOKER_HEROIC_ALL_GEAR = {}
mergeTable(EVOKER_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["HEROIC"]["HELM"])
mergeTable(EVOKER_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["HEROIC"]["SHOULDERS"])
mergeTable(EVOKER_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["HEROIC"]["CHEST"])
mergeTable(EVOKER_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["HEROIC"]["GAUNTLETS"])
mergeTable(EVOKER_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["HEROIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.EVOKER["HEROIC"]["ALL"] = EVOKER_HEROIC_ALL_GEAR

local EVOKER_MYTHIC_ALL_GEAR = {}
mergeTable(EVOKER_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["MYTHIC"]["HELM"])
mergeTable(EVOKER_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["MYTHIC"]["SHOULDERS"])
mergeTable(EVOKER_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["MYTHIC"]["CHEST"])
mergeTable(EVOKER_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["MYTHIC"]["GAUNTLETS"])
mergeTable(EVOKER_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.EVOKER["MYTHIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.EVOKER["MYTHIC"]["ALL"] = EVOKER_MYTHIC_ALL_GEAR
