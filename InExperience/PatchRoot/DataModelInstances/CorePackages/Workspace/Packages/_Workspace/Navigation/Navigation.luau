-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script.types)

return {
	canGoBack = require(script.canGoBack),
	getActiveChildNavigationOptionsRecursively = require(script.getActiveChildNavigationOptionsRecursively),
	getActiveRoutes = require(script.getActiveRoutes),
	getCurrentNavigationState = require(script.getCurrentNavigationState),
	getCurrentRouteKey = require(script.getCurrentRouteKey),
	getCurrentRouteState = require(script.getCurrentRouteState),
	getFocusedRoutes = require(script.getFocusedRoutes),
	getRootNavigation = require(script.getRootNavigation),
	getRouteKeyIsInNavigationState = require(script.getRouteKeyIsInNavigationState),
	getRouteIsActive = require(script.getRouteIsActive),
	getRouteIsFocused = require(script.getRouteIsFocused),
	useEarlyIsFocused = require(script.useEarlyIsFocused),
	useNavigation = require(script.useNavigation),
	useNavigationFocus = require(script.useNavigationFocus),
	useRouteName = require(script.useRouteName),
	useStackScreens = require(script.useStackScreens),
	TestUtils = require(script.TestUtils),
	inspectRouteEntry = require(script.inspectRouteEntry),
	ViewState = require(script.ViewState),
	createSignalsNavigationObject = require(script.createSignalsNavigationObject),
	createProjectedNavigationObject = require(script.createProjectedNavigationObject),
	SignalsNavigationContainer = require(script.SignalsNavigationContainer),
	["jest.config"] = script["jest.config"]
}