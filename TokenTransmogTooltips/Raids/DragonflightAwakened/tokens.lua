local addonName, ns = ...

-- Awakened tier tokens drop in all three Dragonflight raids and cover each
-- class's tier set from one of them, so this reuses that raid's class data.
local voti = ns._Gear.VotI
local aberrus = ns._Gear.Aberrus
local amirdrassil = ns._Gear.Amirdrassil

local DREADFUL = {
	DEATHKNIGHT = amirdrassil.DEATHKNIGHT,
	DEMONHUNTER = amirdrassil.DEMONHUNTER,
	WARLOCK = aberrus.WARLOCK,
}
local MYSTIC = {
	DRUID = aberrus.DRUID,
	HUNTER = voti.HUNTER,
	MAGE = amirdrassil.MAGE,
}
local VENERATED = {
	PALADIN = aberrus.PALADIN,
	PRIEST = aberrus.PRIEST,
	SHAMAN = amirdrassil.SHAMAN,
}
local ZENITH = {
	EVOKER = voti.EVOKER,
	MONK = voti.MONK,
	ROGUE = aberrus.ROGUE,
	WARRIOR = aberrus.WARRIOR,
}

local function awakenedToken(group, slot)
	local function forDifficulty(difficulty)
		local classes = {}
		for className, gear in pairs(group) do
			classes[className] = gear[difficulty][slot]
		end
		return classes
	end

	local raidFinder = forDifficulty("RAID_FINDER")
	local normal = forDifficulty("NORMAL")
	local heroic = forDifficulty("HEROIC")
	local mythic = forDifficulty("MYTHIC")

	return {
		Difficulties = {
			[Enum.ItemCreationContext.RaidFinder] = raidFinder,
			[Enum.ItemCreationContext.RaidNormal] = normal,
			[Enum.ItemCreationContext.RaidHeroic] = heroic,
			[Enum.ItemCreationContext.RaidMythic] = mythic,
			[Enum.ItemCreationContext.RaidFinderExtended] = raidFinder,
			[Enum.ItemCreationContext.RaidNormalExtended] = normal,
			[Enum.ItemCreationContext.RaidHeroicExtended] = heroic,
			[Enum.ItemCreationContext.RaidMythicExtended] = mythic,
		},
	}
end

ns.Raids.DragonflightAwakened = {
	--#region Dreadful (Death Knight, Demon Hunter, Warlock)
	--#region Chest
	-- https://www.wowhead.com/item=217316/dreadful-fleeting-hourglass
	[217316] = awakenedToken(DREADFUL, "CHEST"),
	--#endregion
	--#region Hands
	-- https://www.wowhead.com/item=217320/dreadful-quickened-bronzestone
	[217320] = awakenedToken(DREADFUL, "GAUNTLETS"),
	--#endregion
	--#region Head
	-- https://www.wowhead.com/item=217324/dreadful-decelerating-chronograph
	[217324] = awakenedToken(DREADFUL, "HELM"),
	--#endregion
	--#region Legs
	-- https://www.wowhead.com/item=217328/dreadful-ephemeral-hypersphere
	[217328] = awakenedToken(DREADFUL, "LEGGINGS"),
	--#endregion
	--#region Shoulders
	-- https://www.wowhead.com/item=217332/dreadful-synchronous-timestrand
	[217332] = awakenedToken(DREADFUL, "SHOULDERS"),
	--#endregion
	--#endregion

	--#region Mystic (Druid, Hunter, Mage)
	--#region Chest
	-- https://www.wowhead.com/item=217317/mystic-fleeting-hourglass
	[217317] = awakenedToken(MYSTIC, "CHEST"),
	--#endregion
	--#region Hands
	-- https://www.wowhead.com/item=217321/mystic-quickened-bronzestone
	[217321] = awakenedToken(MYSTIC, "GAUNTLETS"),
	--#endregion
	--#region Head
	-- https://www.wowhead.com/item=217325/mystic-decelerating-chronograph
	[217325] = awakenedToken(MYSTIC, "HELM"),
	--#endregion
	--#region Legs
	-- https://www.wowhead.com/item=217329/mystic-ephemeral-hypersphere
	[217329] = awakenedToken(MYSTIC, "LEGGINGS"),
	--#endregion
	--#region Shoulders
	-- https://www.wowhead.com/item=217333/mystic-synchronous-timestrand
	[217333] = awakenedToken(MYSTIC, "SHOULDERS"),
	--#endregion
	--#endregion

	--#region Venerated (Paladin, Priest, Shaman)
	--#region Chest
	-- https://www.wowhead.com/item=217318/venerated-fleeting-hourglass
	[217318] = awakenedToken(VENERATED, "CHEST"),
	--#endregion
	--#region Hands
	-- https://www.wowhead.com/item=217322/venerated-quickened-bronzestone
	[217322] = awakenedToken(VENERATED, "GAUNTLETS"),
	--#endregion
	--#region Head
	-- https://www.wowhead.com/item=217326/venerated-decelerating-chronograph
	[217326] = awakenedToken(VENERATED, "HELM"),
	--#endregion
	--#region Legs
	-- https://www.wowhead.com/item=217330/venerated-ephemeral-hypersphere
	[217330] = awakenedToken(VENERATED, "LEGGINGS"),
	--#endregion
	--#region Shoulders
	-- https://www.wowhead.com/item=217334/venerated-synchronous-timestrand
	[217334] = awakenedToken(VENERATED, "SHOULDERS"),
	--#endregion
	--#endregion

	--#region Zenith (Evoker, Monk, Rogue, Warrior)
	--#region Chest
	-- https://www.wowhead.com/item=217319/zenith-fleeting-hourglass
	[217319] = awakenedToken(ZENITH, "CHEST"),
	--#endregion
	--#region Hands
	-- https://www.wowhead.com/item=217323/zenith-quickened-bronzestone
	[217323] = awakenedToken(ZENITH, "GAUNTLETS"),
	--#endregion
	--#region Head
	-- https://www.wowhead.com/item=217327/zenith-decelerating-chronograph
	[217327] = awakenedToken(ZENITH, "HELM"),
	--#endregion
	--#region Legs
	-- https://www.wowhead.com/item=217331/zenith-ephemeral-hypersphere
	[217331] = awakenedToken(ZENITH, "LEGGINGS"),
	--#endregion
	--#region Shoulders
	-- https://www.wowhead.com/item=217335/zenith-synchronous-timestrand
	[217335] = awakenedToken(ZENITH, "SHOULDERS"),
	--#endregion
	--#endregion
}
