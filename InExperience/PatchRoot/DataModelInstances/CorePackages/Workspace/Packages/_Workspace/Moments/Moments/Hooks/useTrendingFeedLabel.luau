-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Moments = script:FindFirstAncestor("Moments")
local LocalizationModule = require(Moments.Parent.Localization)
local UseIsPersonalizedFeedModule = require(Moments.Hooks.useIsPersonalizedFeed)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Config = {
	recommended = "Feature.Moments.Label.FeedRecommended",
	trending = "Feature.Moments.Label.FeedTrending"
}
local Config1 = { recommended = "Recommended", trending = "Trending" }

return function()
	-- upvalues: UseLocalizationFunction (copy), Config (copy), UseIsPersonalizedFeedModule (copy), Config1 (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local Recommended: string = if UseIsPersonalizedFeedModule() then "recommended" else "trending"
	local UseLocalizationResultEntry = UseLocalizationResult[Recommended]
	
	return if UseLocalizationResultEntry == nil or UseLocalizationResultEntry == "" then Config1[Recommended] else UseLocalizationResultEntry
end