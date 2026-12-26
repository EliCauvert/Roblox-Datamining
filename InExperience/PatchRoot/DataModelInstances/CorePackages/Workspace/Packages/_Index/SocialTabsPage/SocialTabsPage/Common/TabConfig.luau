-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local AppPage = require(SocialTabsPage.Parent.RobloxAppEnums).AppPage
local Friends = {
	tabLabelKey = "CommonUI.Features.Label.Friends",
	id = AppPage.SocialTabsFriends,
	getScreen = function()
		-- upvalues: SocialTabsPage (copy)
		return require(SocialTabsPage.Components.TabContent.FriendsTabContent)
	end
}
local Mutuals = {
	tabLabelKey = "Feature.Friends.Mutuals",
	id = AppPage.SocialTabsMutuals,
	getScreen = function()
		-- upvalues: SocialTabsPage (copy)
		return require(SocialTabsPage.Components.TabContent.MutualsTabContent)
	end
}

return {
	Friends = Friends,
	Mutuals = Mutuals,
	routeOrder = { Friends, Mutuals }
}