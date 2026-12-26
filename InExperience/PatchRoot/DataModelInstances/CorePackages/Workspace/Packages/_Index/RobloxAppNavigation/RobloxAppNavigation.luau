-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AppNavigationRegistryModule = require(script.AppNavigationRegistry)
local Parent = script.Parent
local FFlagEnableOnScreenAPIIntegration = require(Parent.SharedFlags).FFlagEnableOnScreenAPIIntegration
local FFlagSignalsNavP3hMisc = require(Parent.SharedFlags).FFlagSignalsNavP3hMisc

return {
	AppNavigationRegistry = AppNavigationRegistryModule,
	isNavigationAvailable = AppNavigationRegistryModule.isRegistered,
	NavigationCommands = require(script.NavigationCommands),
	useNavigationProps = require(script.useNavigationProps),
	withNavigationProps = require(script.withNavigationProps),
	withNavigationFocusIgnoringNavigation = if FFlagSignalsNavP3hMisc then require(script.withNavigationFocusIgnoringNavigation) else nil,
	CurrentTabContext = require(script.CurrentTabContext),
	TopBarContext = require(script.TopBarContext),
	resolveNavigationTarget = require(script.resolveNavigationTarget),
	useIsRouteOnScreen = if FFlagEnableOnScreenAPIIntegration then require(script.useIsRouteOnScreen) else nil,
	OnScreenContext = if FFlagEnableOnScreenAPIIntegration then require(script.OnScreenContext) else nil,
	useOnScreenNavigationListener = if FFlagEnableOnScreenAPIIntegration then require(script.useOnScreenNavigationListener) else nil,
	["jest.config"] = script["jest.config"]
}