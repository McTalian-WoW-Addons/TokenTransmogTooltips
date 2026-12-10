--- Awakened tier tokens reuse class data from three raids; these check that
--- each token points at the right class, slot, and difficulty.

local loader = require("TokenTransmogTooltips_spec._mocks.data_loader")

describe("Awakened tokens", function()
	local ns

	setup(function()
		ns = loader.loadAllRaidData()
	end)

	it("should define all 20 tokens", function()
		for tokenId = 217316, 217335 do
			assert.is_table(ns.Raids.DragonflightAwakened[tokenId], "missing token " .. tokenId)
		end
	end)

	it("should take each class's gear from the raid that was reissued", function()
		-- Zenith chest: Evoker and Monk from VotI, Rogue and Warrior from Aberrus
		local chest = ns.Raids.DragonflightAwakened[217319].Difficulties[Enum.ItemCreationContext.RaidHeroicExtended]
		assert.are.equal(ns._Gear.VotI.EVOKER.HEROIC.CHEST, chest.EVOKER)
		assert.are.equal(ns._Gear.VotI.MONK.HEROIC.CHEST, chest.MONK)
		assert.are.equal(ns._Gear.Aberrus.ROGUE.HEROIC.CHEST, chest.ROGUE)
		assert.are.equal(ns._Gear.Aberrus.WARRIOR.HEROIC.CHEST, chest.WARRIOR)
	end)

	it("should resolve extended and base contexts to the same data", function()
		local pairsToCheck = {
			{ "RaidFinder", "RaidFinderExtended" },
			{ "RaidNormal", "RaidNormalExtended" },
			{ "RaidHeroic", "RaidHeroicExtended" },
			{ "RaidMythic", "RaidMythicExtended" },
		}
		for tokenId, token in pairs(ns.Raids.DragonflightAwakened) do
			for _, names in ipairs(pairsToCheck) do
				local base = token.Difficulties[Enum.ItemCreationContext[names[1]]]
				assert.is_table(base, tokenId .. " missing " .. names[1])
				assert.are.equal(base, token.Difficulties[Enum.ItemCreationContext[names[2]]])
			end
		end
	end)
end)
