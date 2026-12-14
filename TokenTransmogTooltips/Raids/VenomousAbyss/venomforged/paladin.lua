local addonName, ns = ...

local mergeTable = ns.mergeTable

---@class VenomousAbyssPaladin
---@field RAID_FINDER table<string, table>
---@field NORMAL table<string, table>
---@field HEROIC table<string, table>
---@field MYTHIC table<string, table>

ns._Gear.VenomousAbyss.PALADIN = {
	["RAID_FINDER"] = {
		["HELM"] = { [133498] = { 306757 } },
		["SHOULDERS"] = { [133499] = { 306741 } },
		["CHEST"] = { [133500] = { 306781 } },
		["GAUNTLETS"] = { [133504] = { 306765 } },
		["LEGGINGS"] = { [133501] = { 306749 } },
	},
	["NORMAL"] = {
		["HELM"] = { [133471] = { 306756 } },
		["SHOULDERS"] = { [133472] = { 306740 } },
		["CHEST"] = { [133473] = { 306780 } },
		["GAUNTLETS"] = { [133477] = { 306764 } },
		["LEGGINGS"] = { [133474] = { 306748 } },
	},
	["HEROIC"] = {
		["HELM"] = { [133462] = { 306758 } },
		["SHOULDERS"] = { [133463] = { 306742 } },
		["CHEST"] = { [133464] = { 306782 } },
		["GAUNTLETS"] = { [133468] = { 306766 } },
		["LEGGINGS"] = { [133465] = { 306750 } },
	},
	["MYTHIC"] = {
		["HELM"] = { [133520] = { 306759 } },
		["SHOULDERS"] = { [133521] = { 306743 } },
		["CHEST"] = { [133482] = { 306783 } },
		["GAUNTLETS"] = { [133486] = { 306767 } },
		["LEGGINGS"] = { [133483] = { 306751 } },
	},
}

local PALADIN_RAID_FINDER_ALL_GEAR = {}
mergeTable(PALADIN_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["RAID_FINDER"]["HELM"])
mergeTable(PALADIN_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["RAID_FINDER"]["SHOULDERS"])
mergeTable(PALADIN_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["RAID_FINDER"]["CHEST"])
mergeTable(PALADIN_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["RAID_FINDER"]["GAUNTLETS"])
mergeTable(PALADIN_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["RAID_FINDER"]["LEGGINGS"])
ns._Gear.VenomousAbyss.PALADIN["RAID_FINDER"]["ALL"] = PALADIN_RAID_FINDER_ALL_GEAR

local PALADIN_NORMAL_ALL_GEAR = {}
mergeTable(PALADIN_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["NORMAL"]["HELM"])
mergeTable(PALADIN_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["NORMAL"]["SHOULDERS"])
mergeTable(PALADIN_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["NORMAL"]["CHEST"])
mergeTable(PALADIN_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["NORMAL"]["GAUNTLETS"])
mergeTable(PALADIN_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["NORMAL"]["LEGGINGS"])
ns._Gear.VenomousAbyss.PALADIN["NORMAL"]["ALL"] = PALADIN_NORMAL_ALL_GEAR

local PALADIN_HEROIC_ALL_GEAR = {}
mergeTable(PALADIN_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["HEROIC"]["HELM"])
mergeTable(PALADIN_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["HEROIC"]["SHOULDERS"])
mergeTable(PALADIN_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["HEROIC"]["CHEST"])
mergeTable(PALADIN_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["HEROIC"]["GAUNTLETS"])
mergeTable(PALADIN_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["HEROIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.PALADIN["HEROIC"]["ALL"] = PALADIN_HEROIC_ALL_GEAR

local PALADIN_MYTHIC_ALL_GEAR = {}
mergeTable(PALADIN_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["MYTHIC"]["HELM"])
mergeTable(PALADIN_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["MYTHIC"]["SHOULDERS"])
mergeTable(PALADIN_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["MYTHIC"]["CHEST"])
mergeTable(PALADIN_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["MYTHIC"]["GAUNTLETS"])
mergeTable(PALADIN_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.PALADIN["MYTHIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.PALADIN["MYTHIC"]["ALL"] = PALADIN_MYTHIC_ALL_GEAR
