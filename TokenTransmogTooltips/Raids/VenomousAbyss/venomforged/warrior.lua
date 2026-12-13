local addonName, ns = ...

local mergeTable = ns.mergeTable

---@class VenomousAbyssWarrior
---@field RAID_FINDER table<string, table>
---@field NORMAL table<string, table>
---@field HEROIC table<string, table>
---@field MYTHIC table<string, table>

ns._Gear.VenomousAbyss.WARRIOR = {
	["RAID_FINDER"] = {
		["HELM"] = { [127988] = { 306685 } },
		["SHOULDERS"] = { [127989] = { 306669 } },
		["CHEST"] = { [127990] = { 306709 } },
		["GAUNTLETS"] = { [127994] = { 306693 } },
		["LEGGINGS"] = { [127991] = { 306677 } },
	},
	["NORMAL"] = {
		["HELM"] = { [127961] = { 306684 } },
		["SHOULDERS"] = { [127962] = { 306668 } },
		["CHEST"] = { [127963] = { 306708 } },
		["GAUNTLETS"] = { [127967] = { 306692 } },
		["LEGGINGS"] = { [127964] = { 306676 } },
	},
	["HEROIC"] = {
		["HELM"] = { [127979] = { 306686 } },
		["SHOULDERS"] = { [127980] = { 306670 } },
		["CHEST"] = { [127981] = { 306710 } },
		["GAUNTLETS"] = { [127985] = { 306694 } },
		["LEGGINGS"] = { [127982] = { 306678 } },
	},
	["MYTHIC"] = {
		["HELM"] = { [127999] = { 306687 } },
		["SHOULDERS"] = { [128000] = { 306671 } },
		["CHEST"] = { [127954] = { 306711 } },
		["GAUNTLETS"] = { [127958] = { 306695 } },
		["LEGGINGS"] = { [127955] = { 306679 } },
	},
}

local WARRIOR_RAID_FINDER_ALL_GEAR = {}
mergeTable(WARRIOR_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["RAID_FINDER"]["HELM"])
mergeTable(WARRIOR_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["RAID_FINDER"]["SHOULDERS"])
mergeTable(WARRIOR_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["RAID_FINDER"]["CHEST"])
mergeTable(WARRIOR_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["RAID_FINDER"]["GAUNTLETS"])
mergeTable(WARRIOR_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["RAID_FINDER"]["LEGGINGS"])
ns._Gear.VenomousAbyss.WARRIOR["RAID_FINDER"]["ALL"] = WARRIOR_RAID_FINDER_ALL_GEAR

local WARRIOR_NORMAL_ALL_GEAR = {}
mergeTable(WARRIOR_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["NORMAL"]["HELM"])
mergeTable(WARRIOR_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["NORMAL"]["SHOULDERS"])
mergeTable(WARRIOR_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["NORMAL"]["CHEST"])
mergeTable(WARRIOR_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["NORMAL"]["GAUNTLETS"])
mergeTable(WARRIOR_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["NORMAL"]["LEGGINGS"])
ns._Gear.VenomousAbyss.WARRIOR["NORMAL"]["ALL"] = WARRIOR_NORMAL_ALL_GEAR

local WARRIOR_HEROIC_ALL_GEAR = {}
mergeTable(WARRIOR_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["HEROIC"]["HELM"])
mergeTable(WARRIOR_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["HEROIC"]["SHOULDERS"])
mergeTable(WARRIOR_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["HEROIC"]["CHEST"])
mergeTable(WARRIOR_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["HEROIC"]["GAUNTLETS"])
mergeTable(WARRIOR_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["HEROIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.WARRIOR["HEROIC"]["ALL"] = WARRIOR_HEROIC_ALL_GEAR

local WARRIOR_MYTHIC_ALL_GEAR = {}
mergeTable(WARRIOR_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["MYTHIC"]["HELM"])
mergeTable(WARRIOR_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["MYTHIC"]["SHOULDERS"])
mergeTable(WARRIOR_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["MYTHIC"]["CHEST"])
mergeTable(WARRIOR_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["MYTHIC"]["GAUNTLETS"])
mergeTable(WARRIOR_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARRIOR["MYTHIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.WARRIOR["MYTHIC"]["ALL"] = WARRIOR_MYTHIC_ALL_GEAR
