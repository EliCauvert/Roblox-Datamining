-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AppPage = require(script:FindFirstAncestor("DiscoveryUtils").Parent.RobloxAppEnums).AppPage
local OmniRecommendationsPageType = { PAGE_TYPE_HOME = "Home" }

return {
	toAppPage = function(PageTypeHome)
		-- upvalues: OmniRecommendationsPageType (copy), AppPage (copy)
		return if PageTypeHome == OmniRecommendationsPageType.PAGE_TYPE_HOME then AppPage.Home else nil
	end,
	fromAppPage = function(Home)
		-- upvalues: AppPage (copy), OmniRecommendationsPageType (copy)
		return if Home == AppPage.Home then OmniRecommendationsPageType.PAGE_TYPE_HOME else nil
	end,
	OmniRecommendationsPageType = OmniRecommendationsPageType
}