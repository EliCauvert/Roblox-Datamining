-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local FlyoutSidePanelIXP = require(Parent.SharedExperimentDefinition).FlyoutSidePanelIXP
local FFlagEnableChartsInFlyout = require(Parent.SharedFlags).FFlagEnableChartsInFlyout

return {
	FLYOUT_SIDE_PANEL_WIDTH = 351,
	FLYOUT_SIDE_PADDING = 42,
	FAVORITES_URI = "roblox://navigation/experience_sort?sortId=Favorites",
	CONTINUE_PLAYING_URI = "roblox://navigation/experience_sort?sortId=Continue",
	SORT_ID_FAVORITES = "100000001",
	SORT_ID_CONTINUE_PLAYING = "100000003",
	ROBLOX_LOGO_ASPECT_RATIO = 5.222222222222222,
	MAX_SHOWN_STATUS_INDICATOR_COUNT = 99,
	FLYOUT_DEFAULT_POLICY = {
		MyLibrary = {
			if require(Parent.SharedFlags).FFlagUserLibrary then "UserLibrary" else "Favorites",
			"ContinuePlaying",
			if FFlagEnableChartsInFlyout and FlyoutSidePanelIXP.isChartsInFlyoutEnabled() then "Charts" else nil,
			"Connections", "Communities", "Inventory", "Trades", "Messages", "Blackbird",
			"Premium", "GiftCards", "Redeem", "Settings", "AdjustScreen", "HelpAndSafety"
		},
		AdditionalNavigation = { "Events", "Moments", "Learn", "CreateGames" }
	}
}