-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GetFFlagUseCommunitiesTranslationFunction = require(script:FindFirstAncestor("AppChat").Parent.SharedFlags).GetFFlagUseCommunitiesTranslation

return function()
	-- upvalues: GetFFlagUseCommunitiesTranslationFunction (copy)
	return {
		icon = "icons/menu/groups",
		iconLarge = "icons/menu/groups_large",
		label = if GetFFlagUseCommunitiesTranslationFunction() then "Feature.SocialTab.Label.Groups" else "CommonUI.Features.Label.sGroups"
	}
end