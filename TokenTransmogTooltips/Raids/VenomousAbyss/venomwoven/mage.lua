local addonName, ns = ...

local mergeTable = ns.mergeTable

---@class VenomousAbyssMage
---@field RAID_FINDER table<string, table>
---@field NORMAL table<string, table>
---@field HEROIC table<string, table>
---@field MYTHIC table<string, table>

ns._Gear.VenomousAbyss.MAGE = {
	["RAID_FINDER"] = {
		["HELM"] = { [133567] = { 307549 } },
		["SHOULDERS"] = { [133568] = { 307533 } },
		["CHEST"] = { [133575] = { 307573 } },
		["GAUNTLETS"] = { [133572] = { 307557 } },
		["LEGGINGS"] = { [133569] = { 307541 } },
	},
	["NORMAL"] = {
		["HELM"] = { [133549] = { 307548 } },
		["SHOULDERS"] = { [133550] = { 307532 } },
		["CHEST"] = { [133557] = { 307572 } },
		["GAUNTLETS"] = { [133554] = { 307556 } },
		["LEGGINGS"] = { [133551] = { 307540 } },
	},
	["HEROIC"] = {
		["HELM"] = { [133594] = { 307550 } },
		["SHOULDERS"] = { [133595] = { 307534 } },
		["CHEST"] = { [133602] = { 307574 } },
		["GAUNTLETS"] = { [133599] = { 307558 } },
		["LEGGINGS"] = { [133596] = { 307542 } },
	},
	["MYTHIC"] = {
		["HELM"] = { [133611] = { 307551 } },
		["SHOULDERS"] = { [133612] = { 307535 } },
		["CHEST"] = { [133593] = { 307575 } },
		["GAUNTLETS"] = { [133590] = { 307559 } },
		["LEGGINGS"] = { [133587] = { 307543 } },
	},
}

local MAGE_RAID_FINDER_ALL_GEAR = {}
mergeTable(MAGE_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["RAID_FINDER"]["HELM"])
mergeTable(MAGE_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["RAID_FINDER"]["SHOULDERS"])
mergeTable(MAGE_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["RAID_FINDER"]["CHEST"])
mergeTable(MAGE_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["RAID_FINDER"]["GAUNTLETS"])
mergeTable(MAGE_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["RAID_FINDER"]["LEGGINGS"])
ns._Gear.VenomousAbyss.MAGE["RAID_FINDER"]["ALL"] = MAGE_RAID_FINDER_ALL_GEAR

local MAGE_NORMAL_ALL_GEAR = {}
mergeTable(MAGE_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["NORMAL"]["HELM"])
mergeTable(MAGE_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["NORMAL"]["SHOULDERS"])
mergeTable(MAGE_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["NORMAL"]["CHEST"])
mergeTable(MAGE_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["NORMAL"]["GAUNTLETS"])
mergeTable(MAGE_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["NORMAL"]["LEGGINGS"])
ns._Gear.VenomousAbyss.MAGE["NORMAL"]["ALL"] = MAGE_NORMAL_ALL_GEAR

local MAGE_HEROIC_ALL_GEAR = {}
mergeTable(MAGE_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["HEROIC"]["HELM"])
mergeTable(MAGE_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["HEROIC"]["SHOULDERS"])
mergeTable(MAGE_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["HEROIC"]["CHEST"])
mergeTable(MAGE_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["HEROIC"]["GAUNTLETS"])
mergeTable(MAGE_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["HEROIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.MAGE["HEROIC"]["ALL"] = MAGE_HEROIC_ALL_GEAR

local MAGE_MYTHIC_ALL_GEAR = {}
mergeTable(MAGE_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["MYTHIC"]["HELM"])
mergeTable(MAGE_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["MYTHIC"]["SHOULDERS"])
mergeTable(MAGE_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["MYTHIC"]["CHEST"])
mergeTable(MAGE_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["MYTHIC"]["GAUNTLETS"])
mergeTable(MAGE_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.MAGE["MYTHIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.MAGE["MYTHIC"]["ALL"] = MAGE_MYTHIC_ALL_GEAR
