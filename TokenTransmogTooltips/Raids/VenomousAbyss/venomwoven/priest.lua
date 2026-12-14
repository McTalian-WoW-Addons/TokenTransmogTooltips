local addonName, ns = ...

local mergeTable = ns.mergeTable

---@class VenomousAbyssPriest
---@field RAID_FINDER table<string, table>
---@field NORMAL table<string, table>
---@field HEROIC table<string, table>
---@field MYTHIC table<string, table>

ns._Gear.VenomousAbyss.PRIEST = {
	["RAID_FINDER"] = {
		["HELM"] = { [129547] = { 307477 } },
		["SHOULDERS"] = { [129548] = { 307461 } },
		["CHEST"] = { [129549] = { 307501 } },
		["GAUNTLETS"] = { [129554] = { 307485 } },
		["LEGGINGS"] = { [129551] = { 307469 } },
	},
	["NORMAL"] = {
		["HELM"] = { [129499] = { 307476 } },
		["SHOULDERS"] = { [129500] = { 307460 } },
		["CHEST"] = { [129501] = { 307500 } },
		["GAUNTLETS"] = { [129506] = { 307484 } },
		["LEGGINGS"] = { [129503] = { 307468 } },
	},
	["HEROIC"] = {
		["HELM"] = { [129559] = { 307478 } },
		["SHOULDERS"] = { [129560] = { 307462 } },
		["CHEST"] = { [129561] = { 307502 } },
		["GAUNTLETS"] = { [129566] = { 307486 } },
		["LEGGINGS"] = { [129563] = { 307470 } },
	},
	["MYTHIC"] = {
		["HELM"] = { [129521] = { 307479 } },
		["SHOULDERS"] = { [129522] = { 307463 } },
		["CHEST"] = { [129513] = { 307503 } },
		["GAUNTLETS"] = { [129518] = { 307487 } },
		["LEGGINGS"] = { [129515] = { 307471 } },
	},
}

local PRIEST_RAID_FINDER_ALL_GEAR = {}
mergeTable(PRIEST_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["RAID_FINDER"]["HELM"])
mergeTable(PRIEST_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["RAID_FINDER"]["SHOULDERS"])
mergeTable(PRIEST_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["RAID_FINDER"]["CHEST"])
mergeTable(PRIEST_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["RAID_FINDER"]["GAUNTLETS"])
mergeTable(PRIEST_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["RAID_FINDER"]["LEGGINGS"])
ns._Gear.VenomousAbyss.PRIEST["RAID_FINDER"]["ALL"] = PRIEST_RAID_FINDER_ALL_GEAR

local PRIEST_NORMAL_ALL_GEAR = {}
mergeTable(PRIEST_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["NORMAL"]["HELM"])
mergeTable(PRIEST_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["NORMAL"]["SHOULDERS"])
mergeTable(PRIEST_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["NORMAL"]["CHEST"])
mergeTable(PRIEST_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["NORMAL"]["GAUNTLETS"])
mergeTable(PRIEST_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["NORMAL"]["LEGGINGS"])
ns._Gear.VenomousAbyss.PRIEST["NORMAL"]["ALL"] = PRIEST_NORMAL_ALL_GEAR

local PRIEST_HEROIC_ALL_GEAR = {}
mergeTable(PRIEST_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["HEROIC"]["HELM"])
mergeTable(PRIEST_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["HEROIC"]["SHOULDERS"])
mergeTable(PRIEST_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["HEROIC"]["CHEST"])
mergeTable(PRIEST_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["HEROIC"]["GAUNTLETS"])
mergeTable(PRIEST_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["HEROIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.PRIEST["HEROIC"]["ALL"] = PRIEST_HEROIC_ALL_GEAR

local PRIEST_MYTHIC_ALL_GEAR = {}
mergeTable(PRIEST_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["MYTHIC"]["HELM"])
mergeTable(PRIEST_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["MYTHIC"]["SHOULDERS"])
mergeTable(PRIEST_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["MYTHIC"]["CHEST"])
mergeTable(PRIEST_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["MYTHIC"]["GAUNTLETS"])
mergeTable(PRIEST_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.PRIEST["MYTHIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.PRIEST["MYTHIC"]["ALL"] = PRIEST_MYTHIC_ALL_GEAR
