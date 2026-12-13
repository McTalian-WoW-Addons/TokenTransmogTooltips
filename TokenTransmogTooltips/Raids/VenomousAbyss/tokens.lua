local addonName, ns = ...

local mergeTable = ns.mergeTable

-- Reference variables for gear tables
local VenomcastChestRF = ns._Gear.VenomousAbyss.VENOMCAST["RAID_FINDER"]["CHEST"]
local VenomcastChestN = ns._Gear.VenomousAbyss.VENOMCAST["NORMAL"]["CHEST"]
local VenomcastChestH = ns._Gear.VenomousAbyss.VENOMCAST["HEROIC"]["CHEST"]
local VenomcastChestM = ns._Gear.VenomousAbyss.VENOMCAST["MYTHIC"]["CHEST"]
local VenomcastHeadRF = ns._Gear.VenomousAbyss.VENOMCAST["RAID_FINDER"]["HELM"]
local VenomcastHeadN = ns._Gear.VenomousAbyss.VENOMCAST["NORMAL"]["HELM"]
local VenomcastHeadH = ns._Gear.VenomousAbyss.VENOMCAST["HEROIC"]["HELM"]
local VenomcastHeadM = ns._Gear.VenomousAbyss.VENOMCAST["MYTHIC"]["HELM"]
local VenomcastLegsRF = ns._Gear.VenomousAbyss.VENOMCAST["RAID_FINDER"]["LEGGINGS"]
local VenomcastLegsN = ns._Gear.VenomousAbyss.VENOMCAST["NORMAL"]["LEGGINGS"]
local VenomcastLegsH = ns._Gear.VenomousAbyss.VENOMCAST["HEROIC"]["LEGGINGS"]
local VenomcastLegsM = ns._Gear.VenomousAbyss.VENOMCAST["MYTHIC"]["LEGGINGS"]
local VenomcastHandsRF = ns._Gear.VenomousAbyss.VENOMCAST["RAID_FINDER"]["GAUNTLETS"]
local VenomcastHandsN = ns._Gear.VenomousAbyss.VENOMCAST["NORMAL"]["GAUNTLETS"]
local VenomcastHandsH = ns._Gear.VenomousAbyss.VENOMCAST["HEROIC"]["GAUNTLETS"]
local VenomcastHandsM = ns._Gear.VenomousAbyss.VENOMCAST["MYTHIC"]["GAUNTLETS"]
local VenomcastShouldersRF = ns._Gear.VenomousAbyss.VENOMCAST["RAID_FINDER"]["SHOULDERS"]
local VenomcastShouldersN = ns._Gear.VenomousAbyss.VENOMCAST["NORMAL"]["SHOULDERS"]
local VenomcastShouldersH = ns._Gear.VenomousAbyss.VENOMCAST["HEROIC"]["SHOULDERS"]
local VenomcastShouldersM = ns._Gear.VenomousAbyss.VENOMCAST["MYTHIC"]["SHOULDERS"]

local VenomcuredChestRF = ns._Gear.VenomousAbyss.VENOMCURED["RAID_FINDER"]["CHEST"]
local VenomcuredChestN = ns._Gear.VenomousAbyss.VENOMCURED["NORMAL"]["CHEST"]
local VenomcuredChestH = ns._Gear.VenomousAbyss.VENOMCURED["HEROIC"]["CHEST"]
local VenomcuredChestM = ns._Gear.VenomousAbyss.VENOMCURED["MYTHIC"]["CHEST"]
local VenomcuredHeadRF = ns._Gear.VenomousAbyss.VENOMCURED["RAID_FINDER"]["HELM"]
local VenomcuredHeadN = ns._Gear.VenomousAbyss.VENOMCURED["NORMAL"]["HELM"]
local VenomcuredHeadH = ns._Gear.VenomousAbyss.VENOMCURED["HEROIC"]["HELM"]
local VenomcuredHeadM = ns._Gear.VenomousAbyss.VENOMCURED["MYTHIC"]["HELM"]
local VenomcuredLegsRF = ns._Gear.VenomousAbyss.VENOMCURED["RAID_FINDER"]["LEGGINGS"]
local VenomcuredLegsN = ns._Gear.VenomousAbyss.VENOMCURED["NORMAL"]["LEGGINGS"]
local VenomcuredLegsH = ns._Gear.VenomousAbyss.VENOMCURED["HEROIC"]["LEGGINGS"]
local VenomcuredLegsM = ns._Gear.VenomousAbyss.VENOMCURED["MYTHIC"]["LEGGINGS"]
local VenomcuredHandsRF = ns._Gear.VenomousAbyss.VENOMCURED["RAID_FINDER"]["GAUNTLETS"]
local VenomcuredHandsN = ns._Gear.VenomousAbyss.VENOMCURED["NORMAL"]["GAUNTLETS"]
local VenomcuredHandsH = ns._Gear.VenomousAbyss.VENOMCURED["HEROIC"]["GAUNTLETS"]
local VenomcuredHandsM = ns._Gear.VenomousAbyss.VENOMCURED["MYTHIC"]["GAUNTLETS"]
local VenomcuredShouldersRF = ns._Gear.VenomousAbyss.VENOMCURED["RAID_FINDER"]["SHOULDERS"]
local VenomcuredShouldersN = ns._Gear.VenomousAbyss.VENOMCURED["NORMAL"]["SHOULDERS"]
local VenomcuredShouldersH = ns._Gear.VenomousAbyss.VENOMCURED["HEROIC"]["SHOULDERS"]
local VenomcuredShouldersM = ns._Gear.VenomousAbyss.VENOMCURED["MYTHIC"]["SHOULDERS"]

local VenomforgedChestRF = ns._Gear.VenomousAbyss.VENOMFORGED["RAID_FINDER"]["CHEST"]
local VenomforgedChestN = ns._Gear.VenomousAbyss.VENOMFORGED["NORMAL"]["CHEST"]
local VenomforgedChestH = ns._Gear.VenomousAbyss.VENOMFORGED["HEROIC"]["CHEST"]
local VenomforgedChestM = ns._Gear.VenomousAbyss.VENOMFORGED["MYTHIC"]["CHEST"]
local VenomforgedHeadRF = ns._Gear.VenomousAbyss.VENOMFORGED["RAID_FINDER"]["HELM"]
local VenomforgedHeadN = ns._Gear.VenomousAbyss.VENOMFORGED["NORMAL"]["HELM"]
local VenomforgedHeadH = ns._Gear.VenomousAbyss.VENOMFORGED["HEROIC"]["HELM"]
local VenomforgedHeadM = ns._Gear.VenomousAbyss.VENOMFORGED["MYTHIC"]["HELM"]
local VenomforgedLegsRF = ns._Gear.VenomousAbyss.VENOMFORGED["RAID_FINDER"]["LEGGINGS"]
local VenomforgedLegsN = ns._Gear.VenomousAbyss.VENOMFORGED["NORMAL"]["LEGGINGS"]
local VenomforgedLegsH = ns._Gear.VenomousAbyss.VENOMFORGED["HEROIC"]["LEGGINGS"]
local VenomforgedLegsM = ns._Gear.VenomousAbyss.VENOMFORGED["MYTHIC"]["LEGGINGS"]
local VenomforgedHandsRF = ns._Gear.VenomousAbyss.VENOMFORGED["RAID_FINDER"]["GAUNTLETS"]
local VenomforgedHandsN = ns._Gear.VenomousAbyss.VENOMFORGED["NORMAL"]["GAUNTLETS"]
local VenomforgedHandsH = ns._Gear.VenomousAbyss.VENOMFORGED["HEROIC"]["GAUNTLETS"]
local VenomforgedHandsM = ns._Gear.VenomousAbyss.VENOMFORGED["MYTHIC"]["GAUNTLETS"]
local VenomforgedShouldersRF = ns._Gear.VenomousAbyss.VENOMFORGED["RAID_FINDER"]["SHOULDERS"]
local VenomforgedShouldersN = ns._Gear.VenomousAbyss.VENOMFORGED["NORMAL"]["SHOULDERS"]
local VenomforgedShouldersH = ns._Gear.VenomousAbyss.VENOMFORGED["HEROIC"]["SHOULDERS"]
local VenomforgedShouldersM = ns._Gear.VenomousAbyss.VENOMFORGED["MYTHIC"]["SHOULDERS"]

local VenomwovenChestRF = ns._Gear.VenomousAbyss.VENOMWOVEN["RAID_FINDER"]["CHEST"]
local VenomwovenChestN = ns._Gear.VenomousAbyss.VENOMWOVEN["NORMAL"]["CHEST"]
local VenomwovenChestH = ns._Gear.VenomousAbyss.VENOMWOVEN["HEROIC"]["CHEST"]
local VenomwovenChestM = ns._Gear.VenomousAbyss.VENOMWOVEN["MYTHIC"]["CHEST"]
local VenomwovenHeadRF = ns._Gear.VenomousAbyss.VENOMWOVEN["RAID_FINDER"]["HELM"]
local VenomwovenHeadN = ns._Gear.VenomousAbyss.VENOMWOVEN["NORMAL"]["HELM"]
local VenomwovenHeadH = ns._Gear.VenomousAbyss.VENOMWOVEN["HEROIC"]["HELM"]
local VenomwovenHeadM = ns._Gear.VenomousAbyss.VENOMWOVEN["MYTHIC"]["HELM"]
local VenomwovenLegsRF = ns._Gear.VenomousAbyss.VENOMWOVEN["RAID_FINDER"]["LEGGINGS"]
local VenomwovenLegsN = ns._Gear.VenomousAbyss.VENOMWOVEN["NORMAL"]["LEGGINGS"]
local VenomwovenLegsH = ns._Gear.VenomousAbyss.VENOMWOVEN["HEROIC"]["LEGGINGS"]
local VenomwovenLegsM = ns._Gear.VenomousAbyss.VENOMWOVEN["MYTHIC"]["LEGGINGS"]
local VenomwovenHandsRF = ns._Gear.VenomousAbyss.VENOMWOVEN["RAID_FINDER"]["GAUNTLETS"]
local VenomwovenHandsN = ns._Gear.VenomousAbyss.VENOMWOVEN["NORMAL"]["GAUNTLETS"]
local VenomwovenHandsH = ns._Gear.VenomousAbyss.VENOMWOVEN["HEROIC"]["GAUNTLETS"]
local VenomwovenHandsM = ns._Gear.VenomousAbyss.VENOMWOVEN["MYTHIC"]["GAUNTLETS"]
local VenomwovenShouldersRF = ns._Gear.VenomousAbyss.VENOMWOVEN["RAID_FINDER"]["SHOULDERS"]
local VenomwovenShouldersN = ns._Gear.VenomousAbyss.VENOMWOVEN["NORMAL"]["SHOULDERS"]
local VenomwovenShouldersH = ns._Gear.VenomousAbyss.VENOMWOVEN["HEROIC"]["SHOULDERS"]
local VenomwovenShouldersM = ns._Gear.VenomousAbyss.VENOMWOVEN["MYTHIC"]["SHOULDERS"]

local VenomcastAllGearRF = ns._Gear.VenomousAbyss.VENOMCAST["RAID_FINDER"]["ALL"]
local VenomcastAllGearN = ns._Gear.VenomousAbyss.VENOMCAST["NORMAL"]["ALL"]
local VenomcastAllGearH = ns._Gear.VenomousAbyss.VENOMCAST["HEROIC"]["ALL"]
local VenomcastAllGearM = ns._Gear.VenomousAbyss.VENOMCAST["MYTHIC"]["ALL"]
local VenomcuredAllGearRF = ns._Gear.VenomousAbyss.VENOMCURED["RAID_FINDER"]["ALL"]
local VenomcuredAllGearN = ns._Gear.VenomousAbyss.VENOMCURED["NORMAL"]["ALL"]
local VenomcuredAllGearH = ns._Gear.VenomousAbyss.VENOMCURED["HEROIC"]["ALL"]
local VenomcuredAllGearM = ns._Gear.VenomousAbyss.VENOMCURED["MYTHIC"]["ALL"]
local VenomforgedAllGearRF = ns._Gear.VenomousAbyss.VENOMFORGED["RAID_FINDER"]["ALL"]
local VenomforgedAllGearN = ns._Gear.VenomousAbyss.VENOMFORGED["NORMAL"]["ALL"]
local VenomforgedAllGearH = ns._Gear.VenomousAbyss.VENOMFORGED["HEROIC"]["ALL"]
local VenomforgedAllGearM = ns._Gear.VenomousAbyss.VENOMFORGED["MYTHIC"]["ALL"]
local VenomwovenAllGearRF = ns._Gear.VenomousAbyss.VENOMWOVEN["RAID_FINDER"]["ALL"]
local VenomwovenAllGearN = ns._Gear.VenomousAbyss.VENOMWOVEN["NORMAL"]["ALL"]
local VenomwovenAllGearH = ns._Gear.VenomousAbyss.VENOMWOVEN["HEROIC"]["ALL"]
local VenomwovenAllGearM = ns._Gear.VenomousAbyss.VENOMWOVEN["MYTHIC"]["ALL"]

local RaidFinderAllGear = {}
mergeTable(RaidFinderAllGear, VenomcastAllGearRF)
mergeTable(RaidFinderAllGear, VenomcuredAllGearRF)
mergeTable(RaidFinderAllGear, VenomforgedAllGearRF)
mergeTable(RaidFinderAllGear, VenomwovenAllGearRF)

local NormalAllGear = {}
mergeTable(NormalAllGear, VenomcastAllGearN)
mergeTable(NormalAllGear, VenomcuredAllGearN)
mergeTable(NormalAllGear, VenomforgedAllGearN)
mergeTable(NormalAllGear, VenomwovenAllGearN)

local HeroicAllGear = {}
mergeTable(HeroicAllGear, VenomcastAllGearH)
mergeTable(HeroicAllGear, VenomcuredAllGearH)
mergeTable(HeroicAllGear, VenomforgedAllGearH)
mergeTable(HeroicAllGear, VenomwovenAllGearH)

local MythicAllGear = {}
mergeTable(MythicAllGear, VenomcastAllGearM)
mergeTable(MythicAllGear, VenomcuredAllGearM)
mergeTable(MythicAllGear, VenomforgedAllGearM)
mergeTable(MythicAllGear, VenomwovenAllGearM)

ns.Raids.VenomousAbyss = {

	-- https://www.wowhead.com/item=270909/slumbering-coil-curio
	[270909] = { -- All Gear
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = RaidFinderAllGear,
			[Enum.ItemCreationContext.RaidNormal] = NormalAllGear,
			[Enum.ItemCreationContext.RaidHeroic] = HeroicAllGear,
			[Enum.ItemCreationContext.RaidMythic] = MythicAllGear,
		},
	},

	--#region Venomcast (Hunter, Shaman, Evoker)
	-- https://www.wowhead.com/item=270928/venomcast-icon
	[270928] = { -- Chest
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomcastChestRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomcastChestN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomcastChestH,
			[Enum.ItemCreationContext.RaidMythic] = VenomcastChestM,
		},
	},
	-- https://www.wowhead.com/item=270916/venomcast-effigy
	[270916] = { -- Head
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomcastHeadRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomcastHeadN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomcastHeadH,
			[Enum.ItemCreationContext.RaidMythic] = VenomcastHeadM,
		},
	},
	-- https://www.wowhead.com/item=270920/venomcast-relic
	[270920] = { -- Leg
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomcastLegsRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomcastLegsN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomcastLegsH,
			[Enum.ItemCreationContext.RaidMythic] = VenomcastLegsM,
		},
	},
	-- https://www.wowhead.com/item=270912/venomcast-idol
	[270912] = { -- Hand
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomcastHandsRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomcastHandsN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomcastHandsH,
			[Enum.ItemCreationContext.RaidMythic] = VenomcastHandsM,
		},
	},
	-- https://www.wowhead.com/item=270924/venomcast-remnant
	[270924] = { -- Shoulder
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomcastShouldersRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomcastShouldersN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomcastShouldersH,
			[Enum.ItemCreationContext.RaidMythic] = VenomcastShouldersM,
		},
	},
	--#endregion

	--#region Venomcured (Rogue, Monk, Druid, Demon Hunter)
	-- https://www.wowhead.com/item=270927/venomcured-icon
	[270927] = { -- Chest
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomcuredChestRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomcuredChestN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomcuredChestH,
			[Enum.ItemCreationContext.RaidMythic] = VenomcuredChestM,
		},
	},
	-- https://www.wowhead.com/item=270915/venomcured-effigy
	[270915] = { -- Head
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomcuredHeadRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomcuredHeadN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomcuredHeadH,
			[Enum.ItemCreationContext.RaidMythic] = VenomcuredHeadM,
		},
	},
	-- https://www.wowhead.com/item=270919/venomcured-relic
	[270919] = { -- Leg
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomcuredLegsRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomcuredLegsN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomcuredLegsH,
			[Enum.ItemCreationContext.RaidMythic] = VenomcuredLegsM,
		},
	},
	-- https://www.wowhead.com/item=270911/venomcured-idol
	[270911] = { -- Hand
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomcuredHandsRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomcuredHandsN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomcuredHandsH,
			[Enum.ItemCreationContext.RaidMythic] = VenomcuredHandsM,
		},
	},
	-- https://www.wowhead.com/item=270923/venomcured-remnant
	[270923] = { -- Shoulder
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomcuredShouldersRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomcuredShouldersN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomcuredShouldersH,
			[Enum.ItemCreationContext.RaidMythic] = VenomcuredShouldersM,
		},
	},
	--#endregion

	--#region Venomforged (Warrior, Paladin, Death Knight)
	-- https://www.wowhead.com/item=270929/venomforged-icon
	[270929] = { -- Chest
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomforgedChestRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomforgedChestN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomforgedChestH,
			[Enum.ItemCreationContext.RaidMythic] = VenomforgedChestM,
		},
	},
	-- https://www.wowhead.com/item=270917/venomforged-effigy
	[270917] = { -- Head
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomforgedHeadRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomforgedHeadN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomforgedHeadH,
			[Enum.ItemCreationContext.RaidMythic] = VenomforgedHeadM,
		},
	},
	-- https://www.wowhead.com/item=270921/venomforged-relic
	[270921] = { -- Leg
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomforgedLegsRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomforgedLegsN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomforgedLegsH,
			[Enum.ItemCreationContext.RaidMythic] = VenomforgedLegsM,
		},
	},
	-- https://www.wowhead.com/item=270913/venomforged-idol
	[270913] = { -- Hand
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomforgedHandsRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomforgedHandsN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomforgedHandsH,
			[Enum.ItemCreationContext.RaidMythic] = VenomforgedHandsM,
		},
	},
	-- https://www.wowhead.com/item=270925/venomforged-remnant
	[270925] = { -- Shoulder
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomforgedShouldersRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomforgedShouldersN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomforgedShouldersH,
			[Enum.ItemCreationContext.RaidMythic] = VenomforgedShouldersM,
		},
	},
	--#endregion

	--#region Venomwoven (Priest, Mage, Warlock)
	-- https://www.wowhead.com/item=270926/venomwoven-icon
	[270926] = { -- Chest
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomwovenChestRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomwovenChestN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomwovenChestH,
			[Enum.ItemCreationContext.RaidMythic] = VenomwovenChestM,
		},
	},
	-- https://www.wowhead.com/item=270914/venomwoven-effigy
	[270914] = { -- Head
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomwovenHeadRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomwovenHeadN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomwovenHeadH,
			[Enum.ItemCreationContext.RaidMythic] = VenomwovenHeadM,
		},
	},
	-- https://www.wowhead.com/item=270918/venomwoven-relic
	[270918] = { -- Leg
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomwovenLegsRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomwovenLegsN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomwovenLegsH,
			[Enum.ItemCreationContext.RaidMythic] = VenomwovenLegsM,
		},
	},
	-- https://www.wowhead.com/item=270910/venomwoven-idol
	[270910] = { -- Hand
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomwovenHandsRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomwovenHandsN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomwovenHandsH,
			[Enum.ItemCreationContext.RaidMythic] = VenomwovenHandsM,
		},
	},
	-- https://www.wowhead.com/item=270922/venomwoven-remnant
	[270922] = { -- Shoulder
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = VenomwovenShouldersRF,
			[Enum.ItemCreationContext.RaidNormal] = VenomwovenShouldersN,
			[Enum.ItemCreationContext.RaidHeroic] = VenomwovenShouldersH,
			[Enum.ItemCreationContext.RaidMythic] = VenomwovenShouldersM,
		},
	},
	--#endregion
}
