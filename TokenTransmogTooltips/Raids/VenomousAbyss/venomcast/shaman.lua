local addonName, ns = ...

local mergeTable = ns.mergeTable

---@class VenomousAbyssShaman
---@field RAID_FINDER table<string, table>
---@field NORMAL table<string, table>
---@field HEROIC table<string, table>
---@field MYTHIC table<string, table>

ns._Gear.VenomousAbyss.SHAMAN = {
	["RAID_FINDER"] = {
		["HELM"] = { [133120] = { 306901 } },
		["SHOULDERS"] = { [133121] = { 306885 } },
		["CHEST"] = { [133119] = { 306924 } },
		["GAUNTLETS"] = { [133125] = { 306909 } },
		["LEGGINGS"] = { [133122] = { 306892 } },
	},
	["NORMAL"] = {
		["HELM"] = { [133102] = { 306900 } },
		["SHOULDERS"] = { [133103] = { 306884 } },
		["CHEST"] = { [133101] = { 306925 } },
		["GAUNTLETS"] = { [133107] = { 306908 } },
		["LEGGINGS"] = { [133104] = { 306893 } },
	},
	["HEROIC"] = {
		["HELM"] = { [133111] = { 306902 } },
		["SHOULDERS"] = { [133112] = { 306886 } },
		["CHEST"] = { [133110] = { 306926 } },
		["GAUNTLETS"] = { [133116] = { 306910 } },
		["LEGGINGS"] = { [133113] = { 306894 } },
	},
	["MYTHIC"] = {
		["HELM"] = { [133128] = { 306903 } },
		["SHOULDERS"] = { [133129] = { 306887 } },
		["CHEST"] = { [133074] = { 306927 } },
		["GAUNTLETS"] = { [133080] = { 306911 } },
		["LEGGINGS"] = { [133077] = { 306895 } },
	},
}

local SHAMAN_RAID_FINDER_ALL_GEAR = {}
mergeTable(SHAMAN_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["RAID_FINDER"]["HELM"])
mergeTable(SHAMAN_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["RAID_FINDER"]["SHOULDERS"])
mergeTable(SHAMAN_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["RAID_FINDER"]["CHEST"])
mergeTable(SHAMAN_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["RAID_FINDER"]["GAUNTLETS"])
mergeTable(SHAMAN_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["RAID_FINDER"]["LEGGINGS"])
ns._Gear.VenomousAbyss.SHAMAN["RAID_FINDER"]["ALL"] = SHAMAN_RAID_FINDER_ALL_GEAR

local SHAMAN_NORMAL_ALL_GEAR = {}
mergeTable(SHAMAN_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["NORMAL"]["HELM"])
mergeTable(SHAMAN_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["NORMAL"]["SHOULDERS"])
mergeTable(SHAMAN_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["NORMAL"]["CHEST"])
mergeTable(SHAMAN_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["NORMAL"]["GAUNTLETS"])
mergeTable(SHAMAN_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["NORMAL"]["LEGGINGS"])
ns._Gear.VenomousAbyss.SHAMAN["NORMAL"]["ALL"] = SHAMAN_NORMAL_ALL_GEAR

local SHAMAN_HEROIC_ALL_GEAR = {}
mergeTable(SHAMAN_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["HEROIC"]["HELM"])
mergeTable(SHAMAN_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["HEROIC"]["SHOULDERS"])
mergeTable(SHAMAN_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["HEROIC"]["CHEST"])
mergeTable(SHAMAN_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["HEROIC"]["GAUNTLETS"])
mergeTable(SHAMAN_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["HEROIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.SHAMAN["HEROIC"]["ALL"] = SHAMAN_HEROIC_ALL_GEAR

local SHAMAN_MYTHIC_ALL_GEAR = {}
mergeTable(SHAMAN_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["MYTHIC"]["HELM"])
mergeTable(SHAMAN_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["MYTHIC"]["SHOULDERS"])
mergeTable(SHAMAN_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["MYTHIC"]["CHEST"])
mergeTable(SHAMAN_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["MYTHIC"]["GAUNTLETS"])
mergeTable(SHAMAN_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.SHAMAN["MYTHIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.SHAMAN["MYTHIC"]["ALL"] = SHAMAN_MYTHIC_ALL_GEAR
