-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local RoduxModule = require(Parent.Rodux)
local _ = require(AvatarExperienceCatalog.Stores.createAXShoppingCartStore)
local FFlagAXMISSaveWearFix = require(Parent.AvatarExperienceFlags).FFlagAXMISSaveWearFix

return RoduxModule.makeActionCreator(script.Name, function(p1)
	-- upvalues: FFlagAXMISSaveWearFix (copy)
	return {
		equippableAssets = p1.equippableAssets,
		items = p1.items,
		replaceAllEquippedAssets = p1.replaceAllEquippedAssets,
		shouldClearEquippedMakeup = p1.shouldClearEquippedMakeup,
		bodyColor3s = p1.bodyColor3s,
		bodyScales = p1.bodyScales,
		bodyPartColorRangeIds = p1.bodyPartColorRangeIds,
		makeupAssetsOnHumanoid = if FFlagAXMISSaveWearFix then p1.makeupAssetsOnHumanoid else nil
	}
end)