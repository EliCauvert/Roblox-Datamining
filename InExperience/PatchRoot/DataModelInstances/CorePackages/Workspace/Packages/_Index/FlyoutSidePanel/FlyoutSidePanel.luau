-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script.Parent
local CreateLazyComponentFunction = require(Parent.RoactUtils).Components.createLazyComponent
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSendLogOutClickTelemetry = SharedFlagsModule.FFlagSendLogOutClickTelemetry
local FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled = SharedFlagsModule.FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled
local FFlagRenameMessagesToInboxIxpEnabled = SharedFlagsModule.FFlagRenameMessagesToInboxIxpEnabled
local FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore = SharedFlagsModule.FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore

return {
	Components = {
		FlyoutSidePanelComponent = CreateLazyComponentFunction(function()
			return require(script.Components.FlyoutSidePanelComponent)
		end),
		FlyoutProfileCard = CreateLazyComponentFunction(function()
			return require(script.Components.FlyoutProfileCard)
		end),
		FlyoutLeftHeader = require(script.Components.FlyoutLeftHeader),
		FlyoutHamburgerButton = require(script.Components.FlyoutHamburgerButton)
	},
	Utils = {
		shouldShowLeftHeader = require(script.Utils.shouldShowLeftHeader),
		sendMoreLegacyAndFlyoutItemClickEvent = if FFlagSendLogOutClickTelemetry then require(script.Analytics.FlyoutAnalytics).sendMoreLegacyAndFlyoutItemClickEvent else nil,
		logCTAChangeMorePageFlyoutButtonTextExposure = if FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled then require(script.Utils.logCTAChangeMorePageFlyoutButtonTextExposure) else nil,
		logRenameMessagesToInboxExposure = if FFlagRenameMessagesToInboxIxpEnabled then require(script.Utils.logRenameMessagesToInboxExposure) else nil
	},
	Hooks = {
		useOpenFlyoutSidePanel = require(script.Hooks.useOpenFlyoutSidePanel),
		useFriendRequestsBadgeCount = if FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then require(script.Hooks.useFriendRequestsBadgeCount) else nil
	},
	FlyoutScrollAwayControl = require(script.FlyoutScrollAwayControl),
	["jest.config"] = script["jest.config"]
}