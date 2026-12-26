-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("SearchResults").Parent
local _ = require(Parent.UniversalAppPolicy)
local FFlagSduiConditionalPropsAppPolicyCondition = require(Parent.SharedFlags).FFlagSduiConditionalPropsAppPolicyCondition
local SearchConfig = {
	SearchOmnisearchExperiences = "SearchOmnisearchExperiences",
	SearchPowerSearch = "SearchPowerSearch",
	SearchMarketplace = "SearchMarketplace",
	SearchOmnisearchGameItems = "SearchOmnisearchGameItems",
	HomeRecommendedForYou = "HomeRecommendedForYou"
}
local Methods = {
	[SearchConfig.SearchOmnisearchExperiences] = function(p1)
		return p1.getShowInContextPersonalizedRecommendationsSearchOmnisearchExperiences()
	end,
	[SearchConfig.SearchPowerSearch] = function(p1)
		return p1.getShowInContextPersonalizedRecommendationsSearchPowerSearch()
	end,
	[SearchConfig.SearchMarketplace] = function(p1)
		return p1.getShowInContextPersonalizedRecommendationsSearchMarketplace()
	end,
	[SearchConfig.SearchOmnisearchGameItems] = function(p1)
		return p1.getShowInContextPersonalizedRecommendationsSearchOmnisearchGameItems()
	end,
	[SearchConfig.HomeRecommendedForYou] = function(p1)
		return p1.getShowInContextPersonalizedRecommendationsHomeRecommendedForYou()
	end
}

return {
	Surface = SearchConfig,
	isInContextRecommendationsEnabled = function(p1, p2)
		-- upvalues: Methods (copy), FFlagSduiConditionalPropsAppPolicyCondition (copy)
		local Method = Methods[p2]
		
		return Method ~= nil and (FFlagSduiConditionalPropsAppPolicyCondition and p1.getShowInContextPersonalizedRecommendationsSettings() and Method(p1) or false)
	end
}