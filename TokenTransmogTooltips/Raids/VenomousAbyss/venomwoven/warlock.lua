local addonName, ns = ...

local mergeTable = ns.mergeTable

---@class VenomousAbyssWarlock
---@field RAID_FINDER table<string, table>
---@field NORMAL table<string, table>
---@field HEROIC table<string, table>
---@field MYTHIC table<string, table>

ns._Gear.VenomousAbyss.WARLOCK = {
	["RAID_FINDER"] = {
		["HELM"] = { [128969] = { 307405 } },
		["SHOULDERS"] = { [128970] = { 307389 } },
		["CHEST"] = { [128977] = { 307429 } },
		["GAUNTLETS"] = { [128974] = { 307413 } },
		["LEGGINGS"] = { [128971] = { 307397 } },
	},
	["NORMAL"] = {
		["HELM"] = { [128978] = { 307404 } },
		["SHOULDERS"] = { [128979] = { 307388 } },
		["CHEST"] = { [128986] = { 307428 } },
		["GAUNTLETS"] = { [128983] = { 307412 } },
		["LEGGINGS"] = { [128980] = { 307396 } },
	},
	["HEROIC"] = {
		["HELM"] = { [128987] = { 307406 } },
		["SHOULDERS"] = { [128988] = { 307390 } },
		["CHEST"] = { [128995] = { 307430 } },
		["GAUNTLETS"] = { [128992] = { 307414 } },
		["LEGGINGS"] = { [128989] = { 307398 } },
	},
	["MYTHIC"] = {
		["HELM"] = { [129029] = { 307407 } },
		["SHOULDERS"] = { [129030] = { 307391 } },
		["CHEST"] = { [129004] = { 307431 } },
		["GAUNTLETS"] = { [129001] = { 307415 } },
		["LEGGINGS"] = { [128998] = { 307399 } },
	},
}

local WARLOCK_RAID_FINDER_ALL_GEAR = {}
mergeTable(WARLOCK_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["RAID_FINDER"]["HELM"])
mergeTable(WARLOCK_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["RAID_FINDER"]["SHOULDERS"])
mergeTable(WARLOCK_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["RAID_FINDER"]["CHEST"])
mergeTable(WARLOCK_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["RAID_FINDER"]["GAUNTLETS"])
mergeTable(WARLOCK_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["RAID_FINDER"]["LEGGINGS"])
ns._Gear.VenomousAbyss.WARLOCK["RAID_FINDER"]["ALL"] = WARLOCK_RAID_FINDER_ALL_GEAR

local WARLOCK_NORMAL_ALL_GEAR = {}
mergeTable(WARLOCK_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["NORMAL"]["HELM"])
mergeTable(WARLOCK_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["NORMAL"]["SHOULDERS"])
mergeTable(WARLOCK_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["NORMAL"]["CHEST"])
mergeTable(WARLOCK_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["NORMAL"]["GAUNTLETS"])
mergeTable(WARLOCK_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["NORMAL"]["LEGGINGS"])
ns._Gear.VenomousAbyss.WARLOCK["NORMAL"]["ALL"] = WARLOCK_NORMAL_ALL_GEAR

local WARLOCK_HEROIC_ALL_GEAR = {}
mergeTable(WARLOCK_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["HEROIC"]["HELM"])
mergeTable(WARLOCK_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["HEROIC"]["SHOULDERS"])
mergeTable(WARLOCK_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["HEROIC"]["CHEST"])
mergeTable(WARLOCK_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["HEROIC"]["GAUNTLETS"])
mergeTable(WARLOCK_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["HEROIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.WARLOCK["HEROIC"]["ALL"] = WARLOCK_HEROIC_ALL_GEAR

local WARLOCK_MYTHIC_ALL_GEAR = {}
mergeTable(WARLOCK_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["MYTHIC"]["HELM"])
mergeTable(WARLOCK_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["MYTHIC"]["SHOULDERS"])
mergeTable(WARLOCK_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["MYTHIC"]["CHEST"])
mergeTable(WARLOCK_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["MYTHIC"]["GAUNTLETS"])
mergeTable(WARLOCK_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.WARLOCK["MYTHIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.WARLOCK["MYTHIC"]["ALL"] = WARLOCK_MYTHIC_ALL_GEAR
