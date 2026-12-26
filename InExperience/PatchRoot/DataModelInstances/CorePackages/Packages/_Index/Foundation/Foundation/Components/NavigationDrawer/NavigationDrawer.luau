-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ElevationLayerModule = require(Foundation.Enums.ElevationLayer)
local InternalDrawerModule = require(Foundation.Components.InternalDrawer)
local InternalDrawerBackdropModule = require(Foundation.Enums.InternalDrawerBackdrop)
local InternalDrawerLayoutModule = require(Foundation.Enums.InternalDrawerLayout)
local InternalDrawerShadowModule = require(Foundation.Enums.InternalDrawerShadow)
local InternalDrawerSideModule = require(Foundation.Enums.InternalDrawerSide)
local _ = require(Foundation.Components.InternalDrawer.Types)
local _ = require(Foundation.Enums.OnCloseCallbackReason)
local SwipeBehaviorModule = require(Foundation.Enums.SwipeBehavior)
local UseElevationModule = require(Foundation.Providers.Elevation.useElevation)
local UseHardwareInsetsModule = require(Foundation.Components.Sheet.useHardwareInsets)
local UseOverlayModule = require(Foundation.Providers.Overlay.useOverlay)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local T = {}
local T1 = {}
local Config = { testId = "--foundation-navigation-drawer", width = 320 }

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Config (copy), UseElevationModule (copy), ElevationLayerModule (copy), UseOverlayModule (copy), UseHardwareInsetsModule (copy), UseScaledValueModule (copy), SwipeBehaviorModule (copy), ReactModule (copy), InternalDrawerModule (copy), InternalDrawerSideModule (copy), InternalDrawerBackdropModule (copy), InternalDrawerLayoutModule (copy), InternalDrawerShadowModule (copy), T (copy), T1 (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Config)
	local UseElevationModuleResult = UseElevationModule(ElevationLayerModule.Drawer, { stackAboveOwner = false })
	local UseHardwareInsetsModuleResult = UseHardwareInsetsModule((UseOverlayModule()))
	local UseScaledValueModuleResult = UseScaledValueModule(WithDefaultsModuleResult.width)
	local IsSwipeMatch: boolean = WithDefaultsModuleResult.swipe == SwipeBehaviorModule.Open or WithDefaultsModuleResult.swipe == SwipeBehaviorModule.OpenAndDismiss
	local IsSwipeMatch1: boolean = WithDefaultsModuleResult.swipe == SwipeBehaviorModule.Dismiss or WithDefaultsModuleResult.swipe == SwipeBehaviorModule.OpenAndDismiss
	
	return ReactModule.createElement(InternalDrawerModule, {
		backgroundColor = "bg-surface-100",
		elevation = UseElevationModuleResult,
		isOpen = WithDefaultsModuleResult.isOpen,
		onRequestClose = WithDefaultsModuleResult.onClose,
		onOpenComplete = WithDefaultsModuleResult.onOpenComplete,
		onCloseComplete = WithDefaultsModuleResult.onCloseComplete,
		side = InternalDrawerSideModule.Start,
		width = UseScaledValueModuleResult,
		outerBleed = UseHardwareInsetsModuleResult.left,
		backdrop = InternalDrawerBackdropModule.Dismissible,
		layout = InternalDrawerLayoutModule.FullBleed,
		shadow = InternalDrawerShadowModule.Overlay300,
		header = WithDefaultsModuleResult.header,
		footer = WithDefaultsModuleResult.footer,
		swipeToDismiss = if IsSwipeMatch1 then T else nil,
		swipeToOpen = if IsSwipeMatch then T1 else nil,
		onRequestOpen = WithDefaultsModuleResult.onOpen,
		testId = WithDefaultsModuleResult.testId,
		ref = Ref
	}, WithDefaultsModuleResult.children)
end))