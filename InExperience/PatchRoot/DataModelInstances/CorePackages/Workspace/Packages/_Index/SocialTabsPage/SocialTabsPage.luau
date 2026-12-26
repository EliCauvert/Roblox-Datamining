-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	["jest.config"] = script["jest.config"],
	RoduxKey = require(script.Common.Constants).RODUX_KEY,
	installReducer = require(script.Rodux.installReducer),
	SocialTabsPage = require(script.Components.SocialTabsPage),
	SocialTabsPageNavigator = require(script.Navigation.SocialTabsPageNavigator),
	SocialTabsContext = require(script.Contexts.SocialTabsContext),
	useSocialTabsContext = require(script.Contexts.useSocialTabsContext)
}