local addonName, ns = ...

local mergeTable = ns.mergeTable

---@class VenomousAbyssHunter
---@field RAID_FINDER table<string, table>
---@field NORMAL table<string, table>
---@field HEROIC table<string, table>
---@field MYTHIC table<string, table>

ns._Gear.VenomousAbyss.HUNTER = {
	["RAID_FINDER"] = {
		["HELM"] = { [128047] = { 306973 } },
		["SHOULDERS"] = { [128045] = { 306957 } },
		["CHEST"] = { [128046] = { 306997 } },
		["GAUNTLETS"] = { [128051] = { 306981 } },
		["LEGGINGS"] = { [128048] = { 306965 } },
	},
	["NORMAL"] = {
		["HELM"] = { [128056] = { 306972 } },
		["SHOULDERS"] = { [128054] = { 306956 } },
		["CHEST"] = { [128055] = { 306996 } },
		["GAUNTLETS"] = { [128060] = { 306980 } },
		["LEGGINGS"] = { [128057] = { 306964 } },
	},
	["HEROIC"] = {
		["HELM"] = { [128038] = { 306974 } },
		["SHOULDERS"] = { [128036] = { 306958 } },
		["CHEST"] = { [128037] = { 306998 } },
		["GAUNTLETS"] = { [128042] = { 306982 } },
		["LEGGINGS"] = { [128039] = { 306966 } },
	},
	["MYTHIC"] = {
		["HELM"] = { [128074] = { 306975 } },
		["SHOULDERS"] = { [128063] = { 306959 } },
		["CHEST"] = { [128010] = { 306999 } },
		["GAUNTLETS"] = { [128015] = { 306983 } },
		["LEGGINGS"] = { [128012] = { 306967 } },
	},
}

local HUNTER_RAID_FINDER_ALL_GEAR = {}
mergeTable(HUNTER_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["RAID_FINDER"]["HELM"])
mergeTable(HUNTER_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["RAID_FINDER"]["SHOULDERS"])
mergeTable(HUNTER_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["RAID_FINDER"]["CHEST"])
mergeTable(HUNTER_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["RAID_FINDER"]["GAUNTLETS"])
mergeTable(HUNTER_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["RAID_FINDER"]["LEGGINGS"])
ns._Gear.VenomousAbyss.HUNTER["RAID_FINDER"]["ALL"] = HUNTER_RAID_FINDER_ALL_GEAR

local HUNTER_NORMAL_ALL_GEAR = {}
mergeTable(HUNTER_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["NORMAL"]["HELM"])
mergeTable(HUNTER_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["NORMAL"]["SHOULDERS"])
mergeTable(HUNTER_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["NORMAL"]["CHEST"])
mergeTable(HUNTER_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["NORMAL"]["GAUNTLETS"])
mergeTable(HUNTER_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["NORMAL"]["LEGGINGS"])
ns._Gear.VenomousAbyss.HUNTER["NORMAL"]["ALL"] = HUNTER_NORMAL_ALL_GEAR

local HUNTER_HEROIC_ALL_GEAR = {}
mergeTable(HUNTER_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["HEROIC"]["HELM"])
mergeTable(HUNTER_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["HEROIC"]["SHOULDERS"])
mergeTable(HUNTER_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["HEROIC"]["CHEST"])
mergeTable(HUNTER_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["HEROIC"]["GAUNTLETS"])
mergeTable(HUNTER_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["HEROIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.HUNTER["HEROIC"]["ALL"] = HUNTER_HEROIC_ALL_GEAR

local HUNTER_MYTHIC_ALL_GEAR = {}
mergeTable(HUNTER_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["MYTHIC"]["HELM"])
mergeTable(HUNTER_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["MYTHIC"]["SHOULDERS"])
mergeTable(HUNTER_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["MYTHIC"]["CHEST"])
mergeTable(HUNTER_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["MYTHIC"]["GAUNTLETS"])
mergeTable(HUNTER_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.HUNTER["MYTHIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.HUNTER["MYTHIC"]["ALL"] = HUNTER_MYTHIC_ALL_GEAR
