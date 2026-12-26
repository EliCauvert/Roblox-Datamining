-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")

return {
	ConfirmSignedInWebsite = require(NavigationRodux.Thunks.ConfirmSignedInWebsite),
	NavigateBack = require(NavigationRodux.Thunks.NavigateBack),
	NavigateDown = require(NavigationRodux.Thunks.NavigateDown),
	NavigateSideways = require(NavigationRodux.Thunks.NavigateSideways),
	NavigateToRoute = require(NavigationRodux.Thunks.NavigateToRoute),
	NavigateFromWebView = require(NavigationRodux.Thunks.NavigateFromWebView),
	RNAdapterThunk = require(NavigationRodux.Thunks.RNAdapterThunk),
	SetNavigationLocked = require(NavigationRodux.Thunks.SetNavigationLocked),
	NavigateDownToGroups = require(NavigationRodux.Thunks.NavigateDownToGroups),
	NavigateDownToNotifications = require(NavigationRodux.Thunks.NavigateDownToNotifications),
	NavigateDownToPrivacySettings = require(NavigationRodux.Thunks.NavigateDownToPrivacySettings),
	NavigateDownToNotificationSettings = require(NavigationRodux.Thunks.NavigateDownToNotificationSettings),
	NavigateDownToReportAbuse = require(NavigationRodux.Thunks.NavigateDownToReportAbuse),
	NavigateDownToViewUserProfile = require(NavigationRodux.Thunks.NavigateDownToViewUserProfile)
}