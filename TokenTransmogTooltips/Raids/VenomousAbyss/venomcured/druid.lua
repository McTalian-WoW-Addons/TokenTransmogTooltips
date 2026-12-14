local addonName, ns = ...

local mergeTable = ns.mergeTable

---@class VenomousAbyssDruid
---@field RAID_FINDER table<string, table>
---@field NORMAL table<string, table>
---@field HEROIC table<string, table>
---@field MYTHIC table<string, table>

ns._Gear.VenomousAbyss.DRUID = {
	["RAID_FINDER"] = {
		["HELM"] = { [133881] = { 307261 } },
		["SHOULDERS"] = { [133882] = { 307245 } },
		["CHEST"] = { [133889] = { 307285 } },
		["GAUNTLETS"] = { [133886] = { 307269 } },
		["LEGGINGS"] = { [133883] = { 307253 } },
	},
	["NORMAL"] = {
		["HELM"] = { [133845] = { 307260 } },
		["SHOULDERS"] = { [133846] = { 307244 } },
		["CHEST"] = { [133853] = { 307284 } },
		["GAUNTLETS"] = { [133850] = { 307268 } },
		["LEGGINGS"] = { [133847] = { 307252 } },
	},
	["HEROIC"] = {
		["HELM"] = { [133836] = { 307262 } },
		["SHOULDERS"] = { [133837] = { 307246 } },
		["CHEST"] = { [133844] = { 307286 } },
		["GAUNTLETS"] = { [133841] = { 307270 } },
		["LEGGINGS"] = { [133838] = { 307254 } },
	},
	["MYTHIC"] = {
		["HELM"] = { [133896] = { 307263 } },
		["SHOULDERS"] = { [133897] = { 307247 } },
		["CHEST"] = { [133871] = { 307287 } },
		["GAUNTLETS"] = { [133868] = { 307271 } },
		["LEGGINGS"] = { [133865] = { 307255 } },
	},
}

local DRUID_RAID_FINDER_ALL_GEAR = {}
mergeTable(DRUID_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["RAID_FINDER"]["HELM"])
mergeTable(DRUID_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["RAID_FINDER"]["SHOULDERS"])
mergeTable(DRUID_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["RAID_FINDER"]["CHEST"])
mergeTable(DRUID_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["RAID_FINDER"]["GAUNTLETS"])
mergeTable(DRUID_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["RAID_FINDER"]["LEGGINGS"])
ns._Gear.VenomousAbyss.DRUID["RAID_FINDER"]["ALL"] = DRUID_RAID_FINDER_ALL_GEAR

local DRUID_NORMAL_ALL_GEAR = {}
mergeTable(DRUID_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["NORMAL"]["HELM"])
mergeTable(DRUID_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["NORMAL"]["SHOULDERS"])
mergeTable(DRUID_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["NORMAL"]["CHEST"])
mergeTable(DRUID_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["NORMAL"]["GAUNTLETS"])
mergeTable(DRUID_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["NORMAL"]["LEGGINGS"])
ns._Gear.VenomousAbyss.DRUID["NORMAL"]["ALL"] = DRUID_NORMAL_ALL_GEAR

local DRUID_HEROIC_ALL_GEAR = {}
mergeTable(DRUID_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["HEROIC"]["HELM"])
mergeTable(DRUID_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["HEROIC"]["SHOULDERS"])
mergeTable(DRUID_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["HEROIC"]["CHEST"])
mergeTable(DRUID_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["HEROIC"]["GAUNTLETS"])
mergeTable(DRUID_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["HEROIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.DRUID["HEROIC"]["ALL"] = DRUID_HEROIC_ALL_GEAR

local DRUID_MYTHIC_ALL_GEAR = {}
mergeTable(DRUID_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["MYTHIC"]["HELM"])
mergeTable(DRUID_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["MYTHIC"]["SHOULDERS"])
mergeTable(DRUID_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["MYTHIC"]["CHEST"])
mergeTable(DRUID_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["MYTHIC"]["GAUNTLETS"])
mergeTable(DRUID_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.DRUID["MYTHIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.DRUID["MYTHIC"]["ALL"] = DRUID_MYTHIC_ALL_GEAR
