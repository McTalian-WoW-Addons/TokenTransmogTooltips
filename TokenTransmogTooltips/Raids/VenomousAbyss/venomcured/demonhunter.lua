local addonName, ns = ...

local mergeTable = ns.mergeTable

---@class VenomousAbyssDemonhunter
---@field RAID_FINDER table<string, table>
---@field NORMAL table<string, table>
---@field HEROIC table<string, table>
---@field MYTHIC table<string, table>

ns._Gear.VenomousAbyss.DEMONHUNTER = {
	["RAID_FINDER"] = {
		["HELM"] = { [131513] = { 307333 } },
		["SHOULDERS"] = { [131514] = { 307317 } },
		["CHEST"] = { [131515] = { 307357 } },
		["GAUNTLETS"] = { [131519] = { 307341 } },
		["LEGGINGS"] = { [131516] = { 307325 } },
	},
	["NORMAL"] = {
		["HELM"] = { [131531] = { 307332 } },
		["SHOULDERS"] = { [131532] = { 307316 } },
		["CHEST"] = { [131533] = { 307356 } },
		["GAUNTLETS"] = { [131537] = { 307340 } },
		["LEGGINGS"] = { [131534] = { 307324 } },
	},
	["HEROIC"] = {
		["HELM"] = { [131495] = { 307334 } },
		["SHOULDERS"] = { [131496] = { 307318 } },
		["CHEST"] = { [131497] = { 307358 } },
		["GAUNTLETS"] = { [131501] = { 307342 } },
		["LEGGINGS"] = { [131498] = { 307326 } },
	},
	["MYTHIC"] = {
		["HELM"] = { [131486] = { 307335 } },
		["SHOULDERS"] = { [131540] = { 307319 } },
		["CHEST"] = { [131488] = { 307359 } },
		["GAUNTLETS"] = { [131492] = { 307343 } },
		["LEGGINGS"] = { [131489] = { 307327 } },
	},
}

local DEMONHUNTER_RAID_FINDER_ALL_GEAR = {}
mergeTable(DEMONHUNTER_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["RAID_FINDER"]["HELM"])
mergeTable(DEMONHUNTER_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["RAID_FINDER"]["SHOULDERS"])
mergeTable(DEMONHUNTER_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["RAID_FINDER"]["CHEST"])
mergeTable(DEMONHUNTER_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["RAID_FINDER"]["GAUNTLETS"])
mergeTable(DEMONHUNTER_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["RAID_FINDER"]["LEGGINGS"])
ns._Gear.VenomousAbyss.DEMONHUNTER["RAID_FINDER"]["ALL"] = DEMONHUNTER_RAID_FINDER_ALL_GEAR

local DEMONHUNTER_NORMAL_ALL_GEAR = {}
mergeTable(DEMONHUNTER_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["NORMAL"]["HELM"])
mergeTable(DEMONHUNTER_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["NORMAL"]["SHOULDERS"])
mergeTable(DEMONHUNTER_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["NORMAL"]["CHEST"])
mergeTable(DEMONHUNTER_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["NORMAL"]["GAUNTLETS"])
mergeTable(DEMONHUNTER_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["NORMAL"]["LEGGINGS"])
ns._Gear.VenomousAbyss.DEMONHUNTER["NORMAL"]["ALL"] = DEMONHUNTER_NORMAL_ALL_GEAR

local DEMONHUNTER_HEROIC_ALL_GEAR = {}
mergeTable(DEMONHUNTER_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["HEROIC"]["HELM"])
mergeTable(DEMONHUNTER_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["HEROIC"]["SHOULDERS"])
mergeTable(DEMONHUNTER_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["HEROIC"]["CHEST"])
mergeTable(DEMONHUNTER_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["HEROIC"]["GAUNTLETS"])
mergeTable(DEMONHUNTER_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["HEROIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.DEMONHUNTER["HEROIC"]["ALL"] = DEMONHUNTER_HEROIC_ALL_GEAR

local DEMONHUNTER_MYTHIC_ALL_GEAR = {}
mergeTable(DEMONHUNTER_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["MYTHIC"]["HELM"])
mergeTable(DEMONHUNTER_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["MYTHIC"]["SHOULDERS"])
mergeTable(DEMONHUNTER_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["MYTHIC"]["CHEST"])
mergeTable(DEMONHUNTER_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["MYTHIC"]["GAUNTLETS"])
mergeTable(DEMONHUNTER_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEMONHUNTER["MYTHIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.DEMONHUNTER["MYTHIC"]["ALL"] = DEMONHUNTER_MYTHIC_ALL_GEAR
