-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local _ = require(script.AvatarRoute.Types)
local _ = require(script.Types.NavigationType)

return {
	AvatarRoute = {
		Context = {
			AvatarRouteContext = require(script.AvatarRoute.Context.AvatarRouteContext)
		},
		Hooks = {
			useAvatarRoute = require(script.AvatarRoute.Hooks.useAvatarRoute)
		},
		RouteInfo = require(script.AvatarRoute.RouteInfo),
		AvatarRoute = require(script.AvatarRoute.AvatarRoute),
		AvatarScreenProperties = require(script.AvatarRoute.AvatarScreenProperties),
		getActiveAvatarScreen = require(script.AvatarRoute.getActiveAvatarScreen)
	},
	Enums = {
		AvatarScreen = require(script.Enums.AvatarScreen),
		AvatarEditorNavigation = require(script.Enums.AvatarEditorNavigation),
		AvatarRootNavigationAction = require(script.Enums.AvatarRootNavigationAction),
		UnifiedLoggingSurface = require(script.Enums.UnifiedLoggingSurface),
		DiscoveryTabCategory = require(script.Enums.DiscoveryTabCategory),
		CustomGetStateForAction = require(script.Enums.CustomGetStateForAction)
	},
	Actions = {
		DeregisterCustomGetStateForAction = require(script.NavigationActions.DeregisterCustomGetStateForAction),
		RegisterCustomGetStateForAction = require(script.NavigationActions.RegisterCustomGetStateForAction),
		ClearScreens = require(script.NavigationActions.ClearScreens),
		AvatarExperienceActions = require(script.NavigationActions.AvatarExperienceActions)
	},
	BackHandlerRegistry = require(script.BackHandlerRegistry),
	Debug = {
		logOnOverlayClosed = require(script.Debug.logOnOverlayClosed)
	},
	withMappedNavigationParams = require(script.withMappedNavigationParams),
	Thunks = {
		NavigateWithLock = require(script.Thunks.NavigateWithLock),
		NavigateDownToAvatarScreen = require(script.Thunks.NavigateDownToAvatarScreen)
	},
	Utils = {
		closeGiftSendFlow = require(script.Utils.closeGiftSendFlow)
	},
	["jest.config"] = script["jest.config"]
}