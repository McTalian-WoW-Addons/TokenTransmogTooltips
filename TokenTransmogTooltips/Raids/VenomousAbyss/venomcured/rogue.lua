local addonName, ns = ...

local mergeTable = ns.mergeTable

---@class VenomousAbyssRogue
---@field RAID_FINDER table<string, table>
---@field NORMAL table<string, table>
---@field HEROIC table<string, table>
---@field MYTHIC table<string, table>

ns._Gear.VenomousAbyss.ROGUE = {
	["RAID_FINDER"] = {
		["HELM"] = { [129792] = { 307117 } },
		["SHOULDERS"] = { [129784] = { 307101 } },
		["CHEST"] = { [129785] = { 307141 } },
		["GAUNTLETS"] = { [129789] = { 307125 } },
		["LEGGINGS"] = { [129786] = { 307109 } },
	},
	["NORMAL"] = {
		["HELM"] = { [129810] = { 307116 } },
		["SHOULDERS"] = { [129802] = { 307100 } },
		["CHEST"] = { [129803] = { 307140 } },
		["GAUNTLETS"] = { [129807] = { 307124 } },
		["LEGGINGS"] = { [129804] = { 307108 } },
	},
	["HEROIC"] = {
		["HELM"] = { [129837] = { 307118 } },
		["SHOULDERS"] = { [129829] = { 307102 } },
		["CHEST"] = { [129830] = { 307142 } },
		["GAUNTLETS"] = { [129834] = { 307126 } },
		["LEGGINGS"] = { [129831] = { 307110 } },
	},
	["MYTHIC"] = {
		["HELM"] = { [129842] = { 307119 } },
		["SHOULDERS"] = { [129843] = { 307103 } },
		["CHEST"] = { [129794] = { 307143 } },
		["GAUNTLETS"] = { [129845] = { 307127 } },
		["LEGGINGS"] = { [129795] = { 307111 } },
	},
}

local ROGUE_RAID_FINDER_ALL_GEAR = {}
mergeTable(ROGUE_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["RAID_FINDER"]["HELM"])
mergeTable(ROGUE_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["RAID_FINDER"]["SHOULDERS"])
mergeTable(ROGUE_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["RAID_FINDER"]["CHEST"])
mergeTable(ROGUE_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["RAID_FINDER"]["GAUNTLETS"])
mergeTable(ROGUE_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["RAID_FINDER"]["LEGGINGS"])
ns._Gear.VenomousAbyss.ROGUE["RAID_FINDER"]["ALL"] = ROGUE_RAID_FINDER_ALL_GEAR

local ROGUE_NORMAL_ALL_GEAR = {}
mergeTable(ROGUE_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["NORMAL"]["HELM"])
mergeTable(ROGUE_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["NORMAL"]["SHOULDERS"])
mergeTable(ROGUE_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["NORMAL"]["CHEST"])
mergeTable(ROGUE_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["NORMAL"]["GAUNTLETS"])
mergeTable(ROGUE_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["NORMAL"]["LEGGINGS"])
ns._Gear.VenomousAbyss.ROGUE["NORMAL"]["ALL"] = ROGUE_NORMAL_ALL_GEAR

local ROGUE_HEROIC_ALL_GEAR = {}
mergeTable(ROGUE_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["HEROIC"]["HELM"])
mergeTable(ROGUE_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["HEROIC"]["SHOULDERS"])
mergeTable(ROGUE_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["HEROIC"]["CHEST"])
mergeTable(ROGUE_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["HEROIC"]["GAUNTLETS"])
mergeTable(ROGUE_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["HEROIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.ROGUE["HEROIC"]["ALL"] = ROGUE_HEROIC_ALL_GEAR

local ROGUE_MYTHIC_ALL_GEAR = {}
mergeTable(ROGUE_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["MYTHIC"]["HELM"])
mergeTable(ROGUE_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["MYTHIC"]["SHOULDERS"])
mergeTable(ROGUE_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["MYTHIC"]["CHEST"])
mergeTable(ROGUE_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["MYTHIC"]["GAUNTLETS"])
mergeTable(ROGUE_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.ROGUE["MYTHIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.ROGUE["MYTHIC"]["ALL"] = ROGUE_MYTHIC_ALL_GEAR
