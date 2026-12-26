-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	["jest.config"] = script.Parent["jest.config"],
	UserSearchTile = require(script.Parent.Components.UserSearchTile),
	UserSearchScreen = require(script.Parent.Components.UserSearchScreen),
	UserSearchHydrationLayer = require(script.Parent.Components.UserSearchHydrationLayer),
	UserSearchResultsHeader = require(script.Parent.Components.UserSearchResultsHeader),
	ProfileInsightsContextFetchWrapper = require(script.Parent.Components.ProfileInsightsContextFetchWrapper),
	Analytics = require(script.Parent.Analytics),
	installReducer = require(script.Parent.Rodux.installReducer),
	RoduxKey = require(script.Parent.Common.Constants).RODUX_KEY
}