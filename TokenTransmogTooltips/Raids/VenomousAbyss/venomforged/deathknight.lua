local addonName, ns = ...

local mergeTable = ns.mergeTable

---@class VenomousAbyssDeathknight
---@field RAID_FINDER table<string, table>
---@field NORMAL table<string, table>
---@field HEROIC table<string, table>
---@field MYTHIC table<string, table>

ns._Gear.VenomousAbyss.DEATHKNIGHT = {
	["RAID_FINDER"] = {
		["HELM"] = { [131868] = { 306829 } },
		["SHOULDERS"] = { [131869] = { 306813 } },
		["CHEST"] = { [131870] = { 306853 } },
		["GAUNTLETS"] = { [131874] = { 306837 } },
		["LEGGINGS"] = { [131871] = { 306821 } },
	},
	["NORMAL"] = {
		["HELM"] = { [131877] = { 306828 } },
		["SHOULDERS"] = { [131878] = { 306812 } },
		["CHEST"] = { [131879] = { 306852 } },
		["GAUNTLETS"] = { [131883] = { 306836 } },
		["LEGGINGS"] = { [131880] = { 306820 } },
	},
	["HEROIC"] = {
		["HELM"] = { [131832] = { 306830 } },
		["SHOULDERS"] = { [131833] = { 306814 } },
		["CHEST"] = { [131834] = { 306854 } },
		["GAUNTLETS"] = { [131838] = { 306838 } },
		["LEGGINGS"] = { [131835] = { 306822 } },
	},
	["MYTHIC"] = {
		["HELM"] = { [131892] = { 306831 } },
		["SHOULDERS"] = { [131893] = { 306815 } },
		["CHEST"] = { [131861] = { 306855 } },
		["GAUNTLETS"] = { [131865] = { 306839 } },
		["LEGGINGS"] = { [131862] = { 306823 } },
	},
}

local DEATHKNIGHT_RAID_FINDER_ALL_GEAR = {}
mergeTable(DEATHKNIGHT_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["RAID_FINDER"]["HELM"])
mergeTable(DEATHKNIGHT_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["RAID_FINDER"]["SHOULDERS"])
mergeTable(DEATHKNIGHT_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["RAID_FINDER"]["CHEST"])
mergeTable(DEATHKNIGHT_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["RAID_FINDER"]["GAUNTLETS"])
mergeTable(DEATHKNIGHT_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["RAID_FINDER"]["LEGGINGS"])
ns._Gear.VenomousAbyss.DEATHKNIGHT["RAID_FINDER"]["ALL"] = DEATHKNIGHT_RAID_FINDER_ALL_GEAR

local DEATHKNIGHT_NORMAL_ALL_GEAR = {}
mergeTable(DEATHKNIGHT_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["NORMAL"]["HELM"])
mergeTable(DEATHKNIGHT_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["NORMAL"]["SHOULDERS"])
mergeTable(DEATHKNIGHT_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["NORMAL"]["CHEST"])
mergeTable(DEATHKNIGHT_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["NORMAL"]["GAUNTLETS"])
mergeTable(DEATHKNIGHT_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["NORMAL"]["LEGGINGS"])
ns._Gear.VenomousAbyss.DEATHKNIGHT["NORMAL"]["ALL"] = DEATHKNIGHT_NORMAL_ALL_GEAR

local DEATHKNIGHT_HEROIC_ALL_GEAR = {}
mergeTable(DEATHKNIGHT_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["HEROIC"]["HELM"])
mergeTable(DEATHKNIGHT_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["HEROIC"]["SHOULDERS"])
mergeTable(DEATHKNIGHT_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["HEROIC"]["CHEST"])
mergeTable(DEATHKNIGHT_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["HEROIC"]["GAUNTLETS"])
mergeTable(DEATHKNIGHT_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["HEROIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.DEATHKNIGHT["HEROIC"]["ALL"] = DEATHKNIGHT_HEROIC_ALL_GEAR

local DEATHKNIGHT_MYTHIC_ALL_GEAR = {}
mergeTable(DEATHKNIGHT_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["MYTHIC"]["HELM"])
mergeTable(DEATHKNIGHT_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["MYTHIC"]["SHOULDERS"])
mergeTable(DEATHKNIGHT_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["MYTHIC"]["CHEST"])
mergeTable(DEATHKNIGHT_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["MYTHIC"]["GAUNTLETS"])
mergeTable(DEATHKNIGHT_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.DEATHKNIGHT["MYTHIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.DEATHKNIGHT["MYTHIC"]["ALL"] = DEATHKNIGHT_MYTHIC_ALL_GEAR
