-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local AppSplitViewModule = require(script.Parent.AppSplitView)
local FFlagSplitPaneEnableStackVisibilityRules = require(script.Parent.SharedFlags).FFlagSplitPaneEnableStackVisibilityRules

return {
	SplitPaneStore = require(script.Stores.SplitPaneStore),
	SplitPaneTelemetry = require(script.Telemetry.SplitPaneTelemetry),
	useSplitLayoutStatus = require(script.Hooks.useSplitLayoutStatus),
	useSplitPaneRender = require(script.Hooks.useSplitPaneRender),
	SplitPaneContext = require(script.Context.SplitPaneContext),
	PaneHostContext = require(script.Context.PaneHostContext),
	SplitPaneNavigationLayout = require(script.Components.SplitPaneNavigationLayout),
	isSupportPaneScreen = require(script.Utils.isSupportPaneScreen),
	isSupportPaneTopRoute = require(script.Utils.isSupportPaneTopRoute),
	expandSupportPaneIfCollapsed = require(script.Utils.supportPaneInputRules).expandSupportPaneIfCollapsed,
	routeIdentityMatches = require(script.Utils.routeIdentityMatches),
	SplitPaneVariant = require(script.Utils.SplitPaneVariant),
	getOnScreenContextValue = require(script.Utils.getOnScreenContextValue),
	getTopOpaqueScreenIndex = if FFlagSplitPaneEnableStackVisibilityRules then require(script.Utils.getTopOpaqueScreenIndex) else nil,
	getVisibleScreenIndices = if FFlagSplitPaneEnableStackVisibilityRules then require(script.Utils.getVisibleScreenIndices) else nil,
	stackScreenRules = if FFlagSplitPaneEnableStackVisibilityRules then require(script.Utils.stackScreenRules) else nil,
	OnScreenCardProvider = require(script.Components.OnScreenCardProvider),
	OnScreenStore = require(script.Stores.OnScreenStore),
	createNavigationHandle = require(script.Utils.createNavigationHandle),
	routeIdentity = require(script.Utils.routeIdentity),
	NavigateDownWithHandle = require(script.Thunks.NavigateDownWithHandle),
	SplitPaneSlot = AppSplitViewModule.Enums.SplitPaneSlot,
	SplitL3SessionHelper = require(script.Utils.SplitL3SessionHelper),
	SplitL3SessionManager = require(script.Components.SplitL3SessionManager),
	SupportPaneMode = AppSplitViewModule.Enums.SupportPaneMode,
	["jest.config"] = script["jest.config"],
	getSplitPaneEducationalTourStore = require(script.Stores.getSplitPaneEducationalTourStore),
	SplitPaneEducationalTourCollapsedControl = require(script.Components.SplitPaneEducationalTourCollapsedControl),
	isSplitPaneTourSupported = require(script.Utils.isSplitPaneTourSupported)
}