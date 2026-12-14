local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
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
local t = {}
local t1 = {}
local config = { testId = "--foundation-navigation-drawer", width = 320 }

local function NavigationDrawer(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), NavigationDrawer (copy), WithDefaultsModule (copy), config (copy), UseElevationModule (copy), ElevationLayerModule (copy), UseHardwareInsetsModule (copy), UseOverlayModule (copy), UseScaledValueModule (copy), SwipeBehaviorModule (copy), t (copy), t1 (copy), InternalDrawerModule (copy), InternalDrawerSideModule (copy), InternalDrawerBackdropModule (copy), InternalDrawerLayoutModule (copy), InternalDrawerShadowModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(16, NavigationDrawer)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseElevationModuleResult = UseElevationModule(ElevationLayerModule.Drawer, { stackAboveOwner = false })
	local UseHardwareInsetsModuleResult = UseHardwareInsetsModule((UseOverlayModule()))
	local UseScaledValueModuleResult = UseScaledValueModule(WithDefaultsModuleResult.width)
	local IsSwipeMatch: boolean = WithDefaultsModuleResult.swipe == SwipeBehaviorModule.Open or WithDefaultsModuleResult.swipe == SwipeBehaviorModule.OpenAndDismiss
	local IsSwipeMatch1: boolean = WithDefaultsModuleResult.swipe == SwipeBehaviorModule.Dismiss or WithDefaultsModuleResult.swipe == SwipeBehaviorModule.OpenAndDismiss
	local IsOpen = WithDefaultsModuleResult.isOpen
	local OnClose = WithDefaultsModuleResult.onClose
	local OnOpenComplete = WithDefaultsModuleResult.onOpenComplete
	local OnCloseComplete = WithDefaultsModuleResult.onCloseComplete
	local Left = UseHardwareInsetsModuleResult.left
	local Header = WithDefaultsModuleResult.header
	local Footer = WithDefaultsModuleResult.footer
	local T = if IsSwipeMatch1 then t else nil
	local T1 = if IsSwipeMatch then t1 else nil
	local OnOpen = WithDefaultsModuleResult.onOpen
	local TestId = WithDefaultsModuleResult.testId
	local Children = WithDefaultsModuleResult.children
	local CgResultEntry = CgResult[16]
	
	if CgResult[1] ~= Ref or CgResult[2] ~= Children or CgResult[3] ~= Footer or CgResult[4] ~= Header or CgResult[5] ~= IsOpen or CgResult[6] ~= OnClose or CgResult[7] ~= OnCloseComplete or CgResult[8] ~= OnOpen or CgResult[9] ~= OnOpenComplete or CgResult[10] ~= TestId or CgResult[11] ~= UseElevationModuleResult or CgResult[12] ~= Left or CgResult[13] ~= UseScaledValueModuleResult or CgResult[14] ~= T or CgResult[15] ~= T1 then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(InternalDrawerModule, {
			backgroundColor = "bg-surface-100",
			elevation = UseElevationModuleResult,
			isOpen = IsOpen,
			onRequestClose = OnClose,
			onOpenComplete = OnOpenComplete,
			onCloseComplete = OnCloseComplete,
			side = InternalDrawerSideModule.Start,
			width = UseScaledValueModuleResult,
			outerBleed = Left,
			backdrop = InternalDrawerBackdropModule.Dismissible,
			layout = InternalDrawerLayoutModule.FullBleed,
			shadow = InternalDrawerShadowModule.Overlay300,
			header = Header,
			footer = Footer,
			swipeToDismiss = T,
			swipeToOpen = T1,
			onRequestOpen = OnOpen,
			testId = TestId,
			ref = Ref
		}, Children)
		CgResult[1] = Ref
		CgResult[2] = Children
		CgResult[3] = Footer
		CgResult[4] = Header
		CgResult[5] = IsOpen
		CgResult[6] = OnClose
		CgResult[7] = OnCloseComplete
		CgResult[8] = OnOpen
		CgResult[9] = OnOpenComplete
		CgResult[10] = TestId
		CgResult[11] = UseElevationModuleResult
		CgResult[12] = Left
		CgResult[13] = UseScaledValueModuleResult
		CgResult[14] = T
		CgResult[15] = T1
		CgResult[16] = CgResultEntry
	end
	return CgResultEntry
end

return ReactModule.memo(ReactModule.forwardRef(NavigationDrawer))