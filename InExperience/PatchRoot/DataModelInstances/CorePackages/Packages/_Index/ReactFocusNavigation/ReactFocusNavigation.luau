-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FocusNavigationModule = require(script.Parent.FocusNavigation)
local FocusBehaviorHooksModule = require(script.FocusBehaviorHooks)

return {
	FocusNavigationService = FocusNavigationModule.FocusNavigationService,
	EngineInterface = FocusNavigationModule.EngineInterface,
	FocusNavigationContext = require(script.FocusNavigationContext),
	useActiveEventMap = require(script.useActiveEventMap),
	useFocusedGuiObject = require(script.useFocusedGuiObject),
	useEventDispatched = require(script.useEventDispatched),
	useFocusGuiObject = require(script.useFocusGuiObject),
	useEventMap = require(script.useEventMap),
	useEventHandler = require(script.useEventHandler),
	useEventHandlerMap = require(script.useEventHandlerMap),
	useContainerFocusBehavior = require(script.useContainerFocusBehavior),
	useDefaultFocusBehavior = FocusBehaviorHooksModule.useDefaultFocusBehavior,
	useMostRecentFocusBehavior = FocusBehaviorHooksModule.useMostRecentFocusBehavior,
	useMostRecentOrDefaultFocusBehavior = FocusBehaviorHooksModule.useMostRecentOrDefaultFocusBehavior,
	useDispatchSyntheticEvent = require(script.useDispatchSyntheticEvent)
}