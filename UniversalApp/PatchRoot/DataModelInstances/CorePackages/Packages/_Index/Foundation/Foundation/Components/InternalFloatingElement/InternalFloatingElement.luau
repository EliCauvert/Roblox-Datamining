local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local UsePreviousFunction = require(Parent.ReactUtils).usePrevious
local ConstantsModule = require(Foundation.Constants)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local _ = require(Foundation.Enums.ElevationLayer)
local ElevationOwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope
local UseElevationModule = require(Foundation.Providers.Elevation.useElevation)
local UseOverlayModule = require(Foundation.Providers.Overlay.useOverlay)
local UseOverlayTransitionModule = require(Foundation.Utility.useOverlayTransition)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseStableContainerModule = require(Foundation.Utility.useStableContainer)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local _ = require(Foundation.Providers.ScreenRegion.ScreenRegion)
local ScreenRegionKindModule = require(Foundation.Providers.ScreenRegion.ScreenRegionKind)
local UseRegionEntryModule = require(Foundation.Providers.ScreenRegion.useRegionEntry)
local config = { testId = "--foundation-floating-element" }
local list = {
	function(p1: number): number
		return 1 - p1
	end
}

local function FloatingContent(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), DashModule (copy), UseTokensModule (copy), UseOverlayModule (copy), UseElevationModule (copy), UseScaledValueModule (copy), ConstantsModule (copy), UseStableContainerModule (copy), ReactModule (copy), list (copy), ViewModule (copy), WithCommonPropsModule (copy), ElevationOwnerScope (copy), ReactRobloxModule (copy)
	local AssignResult1 = nil
	local UseTokensModuleResult = nil
	local Callback = nil
	local Size800 = nil
	local SizeDelta = nil
	local CResult = ReactCompilerRuntimeModule.c(15)
	local AssignResult = DashModule.assign({ LayoutOrder = 1 }, p1)
	AssignResult1 = AssignResult
	UseTokensModuleResult = UseTokensModule()
	local UseOverlayModuleResult = UseOverlayModule()
	local UseElevationModuleResult = UseElevationModule(AssignResult1.layer, { stackAboveOwner = false })
	local UseScaledValueModuleResult = UseScaledValueModule(ConstantsModule.FLOATING_MAX_WIDTH)
	local UseStableContainerModuleResult, UseStableContainerModuleResult2 = UseStableContainerModule()
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	Callback = UseBindingResult2
	Size800 = UseTokensModuleResult.Size.Size_800
	SizeDelta = Size800 - UseTokensModuleResult.Padding.Large
	local config = {
		tag = "size-full",
		ZIndex = UseElevationModuleResult.zIndex,
		testId = ("" .. tostring(AssignResult1.testId)) .. "--container"
	}
	local ZIndex = UseElevationModuleResult.zIndex
	local _Vector2 = Vector2.new(0.5, 1)
	local Progress = AssignResult1.progress
	local MapResult = Progress.map(Progress, function(p2: number): UDim2
		-- upvalues: SizeDelta (ref), UseTokensModuleResult (ref)
		return UDim2.new(0.5, 0, 1, SizeDelta + (1 - p2) * UseTokensModuleResult.Size.Size_800)
	end)
	local MapResult1 = UseBindingResult.map(UseBindingResult, function(p2): UDim2
		-- upvalues: SizeDelta (ref), Size800 (ref)
		return UDim2.new(1, SizeDelta * 2, 0, p2 + Size800 * 2)
	end)
	local SizeConstraint = {
		MaxSize = Vector2.new(UseScaledValueModuleResult + Size800 * 2, 1e999)
	}
	local MapResult2 = nil
	
	if AssignResult1.isAnimating then
		local Progress1 = AssignResult1.progress
		MapResult2 = Progress1.map(Progress1, list[1])
	else
		MapResult2 = nil
	end
	local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, config, {
		Transition = ReactCompilerRuntimeModule.jsx(ViewModule, {
			ZIndex = ZIndex,
			AnchorPoint = _Vector2,
			Position = MapResult,
			Size = MapResult1,
			sizeConstraint = SizeConstraint,
			GroupTransparency = MapResult2,
			ref = UseStableContainerModuleResult2,
			testId = ("" .. tostring(AssignResult1.testId)) .. "--transition"
		})
	})
	local _UDim = UDim.new(0, Size800)
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= _UDim then
		CResultEntry = { tag = "col align-x-center size-full", padding = _UDim }
		CResult[1] = _UDim
		CResult[2] = CResultEntry
	end
	local AssignResult2 = DashModule.assign(WithCommonPropsModule(AssignResult1, {
		tag = "col align-x-center size-full-0 auto-y",
		ref = AssignResult1.forwardRef
	}), {
		onAbsoluteSizeChanged = function(Frame: Frame)
			-- upvalues: Callback (ref), AssignResult1 (ref)
			Callback(Frame.AbsoluteSize.Y)
			
			if AssignResult1.onAbsoluteSizeChanged then
				AssignResult1.onAbsoluteSizeChanged(Frame)
			end
		end
	})
	local CResultEntry1 = CResult[4]
	
	if CResult[3] ~= UseElevationModuleResult then
		CResultEntry1 = { owner = UseElevationModuleResult }
		CResult[3] = UseElevationModuleResult
		CResult[4] = CResultEntry1
	end
	local Children = AssignResult1.children
	local Children1 = AssignResult.children
	local _ = CResult[9]
	local _ = CResult[10]
	local Element2 = CResult[11]
	
	if CResult[5] ~= Children1 or (CResult[6] ~= CResultEntry or CResult[7] ~= AssignResult2 or CResult[8] ~= CResultEntry1) then
		local Element = ReactModule.createElement(ElevationOwnerScope, CResultEntry1, Children)
		local Element1 = ReactModule.createElement(ViewModule, AssignResult2, Element)
		Element2 = ReactModule.createElement(ViewModule, CResultEntry, { Content = Element1 })
		CResult[5] = Children1
		CResult[6] = CResultEntry
		CResult[7] = AssignResult2
		CResult[8] = CResultEntry1
		CResult[9] = Element
		CResult[10] = Element1
		CResult[11] = Element2
	end
	local JsxResult1 = if UseOverlayModuleResult == nil then JsxResult else ReactRobloxModule.createPortal(JsxResult, UseOverlayModuleResult)
	local Element = CResult[15]
	
	if CResult[12] ~= UseStableContainerModuleResult or CResult[13] ~= Element2 or CResult[14] ~= JsxResult1 then
		Element = ReactModule.createElement(ReactModule.Fragment, nil, {
			Overlay = JsxResult1,
			StableContent = ReactRobloxModule.createPortal(Element2, UseStableContainerModuleResult)
		})
		CResult[12] = UseStableContainerModuleResult
		CResult[13] = Element2
		CResult[14] = JsxResult1
		CResult[15] = Element
	end
	return Element
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, ForwardRef)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), ReactModule (copy), ScreenRegionKindModule (copy), UseRegionEntryModule (copy), UseOverlayTransitionModule (copy), UsePreviousFunction (copy), DashModule (copy), FloatingContent (copy)
	local WithDefaultsModuleResult = nil
	local Callback = nil
	local OnCloseCompleteFunction = nil
	local UseOverlayTransitionModuleResult = nil
	local UsePreviousResult = nil
	local CResult = ReactCompilerRuntimeModule.c(2)
	WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	Callback = UseStateResult2
	local Queue = WithDefaultsModuleResult.queue
	local UseRegionEntryModuleResult = UseRegionEntryModule(if Queue then Queue.region else nil, {
		kind = if Queue then Queue.kind else ScreenRegionKindModule.FloatingBanner,
		isOpen = WithDefaultsModuleResult.isOpen,
		isMounted = UseStateResult
	})
	OnCloseCompleteFunction = WithDefaultsModuleResult.onCloseComplete
	UseOverlayTransitionModuleResult = UseOverlayTransitionModule({
		isOpen = WithDefaultsModuleResult.isOpen and UseRegionEntryModuleResult.isVisible,
		onExited = function()
			-- upvalues: WithDefaultsModuleResult (ref), OnCloseCompleteFunction (ref)
			if not WithDefaultsModuleResult.isOpen and OnCloseCompleteFunction then
				OnCloseCompleteFunction()
			end
		end
	})
	UsePreviousResult = UsePreviousFunction(WithDefaultsModuleResult.isOpen)
	ReactModule.useEffect(function()
		-- upvalues: UsePreviousResult (ref), WithDefaultsModuleResult (ref), UseOverlayTransitionModuleResult (ref), OnCloseCompleteFunction (ref)
		if UsePreviousResult and not WithDefaultsModuleResult.isOpen and not UseOverlayTransitionModuleResult.isMounted and OnCloseCompleteFunction then
			OnCloseCompleteFunction()
		end
	end, {
		UsePreviousResult,
		WithDefaultsModuleResult.isOpen,
		UseOverlayTransitionModuleResult.isMounted,
		OnCloseCompleteFunction
	})
	ReactModule.useLayoutEffect(function()
		-- upvalues: Callback (ref), UseOverlayTransitionModuleResult (ref)
		Callback(UseOverlayTransitionModuleResult.isMounted)
	end, { UseOverlayTransitionModuleResult.isMounted })
	
	if not UseOverlayTransitionModuleResult.isMounted then
		return nil
	end
	local AssignResult = DashModule.assign({}, WithDefaultsModuleResult, {
		progress = UseOverlayTransitionModuleResult.progress,
		isAnimating = UseOverlayTransitionModuleResult.isAnimating,
		forwardRef = ForwardRef
	})
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= AssignResult then
		CResultEntry = ReactModule.createElement(FloatingContent, AssignResult)
		CResult[1] = AssignResult
		CResult[2] = CResultEntry
	end
	return CResultEntry
end))