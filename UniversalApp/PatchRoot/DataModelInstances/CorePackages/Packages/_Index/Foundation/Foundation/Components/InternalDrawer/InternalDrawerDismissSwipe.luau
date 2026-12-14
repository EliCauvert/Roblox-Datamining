local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local ConstantsModule = require(Foundation.Constants)
local _ = require(Foundation.Enums.InternalDrawerSide)
local _ = require(script.Parent.Types)
local OnCloseCallbackReasonModule = require(Foundation.Enums.OnCloseCallbackReason)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local ViewModule = require(Foundation.Components.View)
local DismissSwipeHandlersModule = require(script.Parent.dismissSwipeHandlers)
local DrawerMotionModule = require(script.Parent.drawerMotion)
local SwipeMathModule = require(script.Parent.swipeMath)
local UsePreferencesModule = require(Foundation.Providers.Preferences.usePreferences)
local UseSwipeSessionModule = require(script.Parent.useSwipeSession)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local StateLayers = { false }

return function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), UsePreferencesModule (copy), ReactModule (copy), SwipeMathModule (copy), DrawerMotionModule (copy), OnCloseCallbackReasonModule (copy), UseSwipeSessionModule (copy), DismissSwipeHandlersModule (copy), StateLayers (copy), StateLayerAffordanceModule (copy), ViewModule (copy), DashModule (copy), ConstantsModule (copy)
	local UseTokensModuleResult = nil
	local ReducedMotion = nil
	local UseStateResult = nil
	local UseStateResult2 = nil
	local UseRefResult = nil
	local CResult = ReactCompilerRuntimeModule.c(2)
	UseTokensModuleResult = UseTokensModule()
	ReducedMotion = UsePreferencesModule().reducedMotion
	UseStateResult, UseStateResult2 = ReactModule.useState(false)
	UseRefResult = ReactModule.useRef(nil)
	local ResolveThresholdsResult, ResolveThresholdsResult2 = SwipeMathModule.resolveThresholds(p1.config)
	UseSwipeSessionModule({
		side = p1.side,
		travel = p1.travel,
		isOpen = p1.isOpen,
		distanceFraction = ResolveThresholdsResult,
		velocityThreshold = ResolveThresholdsResult2,
		onClaim = ReactModule.useCallback(function()
			-- upvalues: DrawerMotionModule (upval), p1 (copy)
			DrawerMotionModule.hold(p1.motion)
		end, { p1.motion }),
		setDrag = p1.motion.setDrag,
		onRelease = ReactModule.useCallback(function(p2)
			-- upvalues: p1 (copy), OnCloseCallbackReasonModule (upval), UseStateResult2 (ref), DrawerMotionModule (upval), UseTokensModuleResult (ref), ReducedMotion (ref)
			if p2 then
				p1.onRequestClose(OnCloseCallbackReasonModule.Swipe)
				UseStateResult2(true)
				
				return
			else
				DrawerMotionModule.animate(p1.motion, true, UseTokensModuleResult, ReducedMotion)
			end
		end, {
			p1.motion,
			p1.onRequestClose,
			UseTokensModuleResult,
			ReducedMotion
		}),
		onCancel = ReactModule.useCallback(function()
			-- upvalues: DrawerMotionModule (upval), p1 (copy), UseTokensModuleResult (ref), ReducedMotion (ref)
			DrawerMotionModule.animate(p1.motion, p1.isOpen, UseTokensModuleResult, ReducedMotion)
		end, {
			p1.motion,
			p1.isOpen,
			UseTokensModuleResult,
			ReducedMotion
		})
	}, function(Latest)
		-- upvalues: p1 (copy), UseRefResult (ref)
		return {
			gesture = nil,
			unlock = nil,
			latest = Latest,
			panelRef = p1.panelRef,
			backdropRef = p1.backdropRef,
			scrollingFrameRef = p1.scrollingFrameRef,
			captureRef = UseRefResult
		}
	end, DismissSwipeHandlersModule, p1.isOpen)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (ref), p1 (copy), DrawerMotionModule (upval), UseTokensModuleResult (ref), ReducedMotion (ref), UseStateResult2 (ref)
		if not UseStateResult then return end
		if p1.isOpen then
			DrawerMotionModule.animate(p1.motion, true, UseTokensModuleResult, ReducedMotion)
		end
		UseStateResult2(false)
	end, {
		UseStateResult,
		p1.isOpen,
		p1.motion,
		UseTokensModuleResult,
		ReducedMotion
	})
	local StateLayer = StateLayers[1]
	
	if StateLayer == false then
		StateLayer = { affordance = StateLayerAffordanceModule.None }
		StateLayers[1] = StateLayer
	end
	local Text = ("" .. tostring(p1.testId)) .. "--swipe-capture"
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= Text then
		CResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			Visible = false,
			ZIndex = 5,
			tag = "size-full",
			onActivated = DashModule.noop,
			selection = ConstantsModule.MODAL.DISABLE_SELECTION,
			stateLayer = StateLayer,
			ref = UseRefResult,
			testId = Text
		})
		CResult[1] = Text
		CResult[2] = CResultEntry
	end
	return CResultEntry
end