local addonName, ns = ...

local mergeTable = ns.mergeTable

---@class VenomousAbyssMonk
---@field RAID_FINDER table<string, table>
---@field NORMAL table<string, table>
---@field HEROIC table<string, table>
---@field MYTHIC table<string, table>

ns._Gear.VenomousAbyss.MONK = {
	["RAID_FINDER"] = {
		["HELM"] = { [128242] = { 307189 } },
		["SHOULDERS"] = { [128243] = { 307173 } },
		["CHEST"] = { [128244] = { 307213 } },
		["GAUNTLETS"] = { [128248] = { 307197 } },
		["LEGGINGS"] = { [128245] = { 307181 } },
	},
	["NORMAL"] = {
		["HELM"] = { [128215] = { 307188 } },
		["SHOULDERS"] = { [128216] = { 307172 } },
		["CHEST"] = { [128217] = { 307212 } },
		["GAUNTLETS"] = { [128221] = { 307196 } },
		["LEGGINGS"] = { [128218] = { 307180 } },
	},
	["HEROIC"] = {
		["HELM"] = { [128260] = { 307190 } },
		["SHOULDERS"] = { [128261] = { 307174 } },
		["CHEST"] = { [128262] = { 307214 } },
		["GAUNTLETS"] = { [128266] = { 307198 } },
		["LEGGINGS"] = { [128263] = { 307182 } },
	},
	["MYTHIC"] = {
		["HELM"] = { [128271] = { 307191 } },
		["SHOULDERS"] = { [128272] = { 307175 } },
		["CHEST"] = { [128226] = { 307215 } },
		["GAUNTLETS"] = { [128230] = { 307199 } },
		["LEGGINGS"] = { [128227] = { 307183 } },
	},
}

local MONK_RAID_FINDER_ALL_GEAR = {}
mergeTable(MONK_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["RAID_FINDER"]["HELM"])
mergeTable(MONK_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["RAID_FINDER"]["SHOULDERS"])
mergeTable(MONK_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["RAID_FINDER"]["CHEST"])
mergeTable(MONK_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["RAID_FINDER"]["GAUNTLETS"])
mergeTable(MONK_RAID_FINDER_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["RAID_FINDER"]["LEGGINGS"])
ns._Gear.VenomousAbyss.MONK["RAID_FINDER"]["ALL"] = MONK_RAID_FINDER_ALL_GEAR

local MONK_NORMAL_ALL_GEAR = {}
mergeTable(MONK_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["NORMAL"]["HELM"])
mergeTable(MONK_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["NORMAL"]["SHOULDERS"])
mergeTable(MONK_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["NORMAL"]["CHEST"])
mergeTable(MONK_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["NORMAL"]["GAUNTLETS"])
mergeTable(MONK_NORMAL_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["NORMAL"]["LEGGINGS"])
ns._Gear.VenomousAbyss.MONK["NORMAL"]["ALL"] = MONK_NORMAL_ALL_GEAR

local MONK_HEROIC_ALL_GEAR = {}
mergeTable(MONK_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["HEROIC"]["HELM"])
mergeTable(MONK_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["HEROIC"]["SHOULDERS"])
mergeTable(MONK_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["HEROIC"]["CHEST"])
mergeTable(MONK_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["HEROIC"]["GAUNTLETS"])
mergeTable(MONK_HEROIC_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["HEROIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.MONK["HEROIC"]["ALL"] = MONK_HEROIC_ALL_GEAR

local MONK_MYTHIC_ALL_GEAR = {}
mergeTable(MONK_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["MYTHIC"]["HELM"])
mergeTable(MONK_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["MYTHIC"]["SHOULDERS"])
mergeTable(MONK_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["MYTHIC"]["CHEST"])
mergeTable(MONK_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["MYTHIC"]["GAUNTLETS"])
mergeTable(MONK_MYTHIC_ALL_GEAR, ns._Gear.VenomousAbyss.MONK["MYTHIC"]["LEGGINGS"])
ns._Gear.VenomousAbyss.MONK["MYTHIC"]["ALL"] = MONK_MYTHIC_ALL_GEAR
