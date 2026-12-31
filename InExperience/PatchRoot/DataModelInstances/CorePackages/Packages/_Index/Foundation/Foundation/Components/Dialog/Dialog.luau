local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local OtterModule = require(Parent.Otter)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local UseAnimatedBindingFunction = require(Parent.ReactOtter).useAnimatedBinding
local ActionAffordanceModule = require(Foundation.Components.ActionAffordance)
local ActionAffordanceActionModule = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariantModule = require(Foundation.Enums.ActionAffordanceVariant)
local BackdropModule = require(Foundation.Components.Backdrop)
local CloseAffordanceModule = require(Foundation.Components.CloseAffordance)
local ConstantsModule = require(Foundation.Constants)
local ImageModule = require(Foundation.Components.Image)
local ViewModule = require(Foundation.Components.View)
local UseOverlayModule = require(Foundation.Providers.Overlay.useOverlay)
local OnCloseCallbackReasonModule = require(Foundation.Enums.OnCloseCallbackReason)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local FlagsModule = require(Foundation.Utility.Flags)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UsePreferencesModule = require(Foundation.Providers.Preferences.usePreferences)
local TypesModule = require(script.Parent.Types)
local _ = require(Foundation.Components.Types)
local UseDialogVariantsFunction = require(script.Parent.useDialogVariants).useDialogVariants
local DialogProviderModule = require(script.Parent.DialogProvider)
local UseDialogModule = require(script.Parent.useDialog)
local UseDialogResponsiveSizeModule = require(script.Parent.useDialogResponsiveSize)
local UseElevationModule = require(Foundation.Providers.Elevation.useElevation)
local ElevationOwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope
local ElevationLayerModule = require(Foundation.Enums.ElevationLayer)
local TransientOwnerScopeModule = require(Foundation.Providers.Spatial.TransientOwnerScope)
local TransientTierModule = require(Foundation.Enums.TransientTier)
local UseTransientSlotModule = require(Foundation.Providers.Spatial.useTransientSlot)
local config = {
	disablePortal = true,
	hasBackdrop = false,
	testId = "--foundation-dialog",
	size = require(Foundation.Enums.DialogSize).Medium
}
local SHADOWIMAGE = ConstantsModule.SHADOW_IMAGE
local SHADOWSIZE = ConstantsModule.SHADOW_SIZE

local function Dialog(p1)
	-- upvalues: DashModule (copy), UseDialogVariantsFunction (copy), UseScaledValueModule (copy), ReactModule (copy), UseOverlayModule (copy), FlagsModule (copy), UseElevationModule (copy), ElevationLayerModule (copy), UseTransientSlotModule (copy), TransientTierModule (copy), UseDialogModule (copy), UseDialogResponsiveSizeModule (copy), UseTokensModule (copy), UsePreferencesModule (copy), UseAnimatedBindingFunction (copy), OtterModule (copy), ViewModule (copy), ImageModule (copy), SHADOWIMAGE (copy), SHADOWSIZE (copy), WithCommonPropsModule (copy), StateLayerAffordanceModule (copy), TypesModule (copy), ActionAffordanceModule (copy), ActionAffordanceActionModule (copy), ActionAffordanceVariantModule (copy), CloseAffordanceModule (copy), TransientOwnerScopeModule (copy), ElevationOwnerScope (copy), BackdropModule (copy), OnCloseCallbackReasonModule (copy), ReactRobloxModule (copy)
	local AssignResult = DashModule.assign({}, p1, { LayoutOrder = 1 })
	local UseDialogVariantsResult = UseDialogVariantsFunction()
	local UseScaledValueModuleResult = UseScaledValueModule(UseDialogVariantsResult.inner.maxWidth)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(Vector2.new(0, 0))
	local UseOverlayModuleResult = UseOverlayModule()
	local UseElevationModuleResult = if FlagsModule.FoundationSpatialModelV2 then nil else UseElevationModule(ElevationLayerModule.Dialog, { stackAboveOwner = false })
	local UseTransientSlotModuleResult = if FlagsModule.FoundationSpatialModelV2 then UseTransientSlotModule({ tier = TransientTierModule.CentralDialog }) else nil
	local UseDialogModuleResult = UseDialogModule()
	UseDialogResponsiveSizeModule(AssignResult.size)
	local UseTokensModuleResult = UseTokensModule()
	local ReducedMotion = UsePreferencesModule().reducedMotion
	local Size800 = UseTokensModuleResult.Size.Size_800
	local UseStateResult, UseStateResult2 = ReactModule.useState(true)
	local UseRefResult = ReactModule.useRef(false)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = UseAnimatedBindingFunction(1)
	local UseAnimatedBindingResult1, UseAnimatedBindingResult2_1 = UseAnimatedBindingFunction(Size800, function()
		-- upvalues: UseRefResult (copy), AssignResult (copy), UseRefResult1 (copy), UseStateResult2 (copy)
		if not UseRefResult.current then
			UseStateResult2(false)
		elseif AssignResult.onClose then
			AssignResult.onClose(UseRefResult1.current)
			
			return
		end
	end)
	ReactModule.useEffect(function()
		-- upvalues: ReducedMotion (copy), UseAnimatedBindingResult2_1 (copy), OtterModule (upval), UseAnimatedBindingResult2 (copy), UseTokensModuleResult (copy)
		if ReducedMotion then
			UseAnimatedBindingResult2_1((OtterModule.instant(0)))
			UseAnimatedBindingResult2((OtterModule.instant(0)))
			
			return
		else
			UseAnimatedBindingResult2_1(OtterModule.ease(0, {
				easingStyle = UseTokensModuleResult.Ease.StandardOut,
				duration = UseTokensModuleResult.Time.Time_300
			}))
			UseAnimatedBindingResult2(OtterModule.ease(0, { duration = UseTokensModuleResult.Time.Time_100 }))
		end
	end, {})
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy), ReducedMotion (copy), UseAnimatedBindingResult2_1 (copy), OtterModule (upval), Size800 (copy), UseAnimatedBindingResult2 (copy), UseTokensModuleResult (copy), UseStateResult2 (copy)
		if UseRefResult.current then return end
		UseRefResult1.current = Current
		
		if ReducedMotion then
			UseRefResult.current = true
			UseAnimatedBindingResult2_1(OtterModule.instant(Size800))
			UseAnimatedBindingResult2(OtterModule.instant(1))
			
			return
		else
			UseAnimatedBindingResult2_1(OtterModule.ease(Size800, {
				easingStyle = UseTokensModuleResult.Ease.StandardIn,
				duration = UseTokensModuleResult.Time.Time_200
			}))
			UseAnimatedBindingResult2(OtterModule.ease(1, { duration = UseTokensModuleResult.Time.Time_100 }))
			UseStateResult2(true)
			UseRefResult.current = true
		end
	end, { Size800, ReducedMotion })
	local UseMemoResult = ReactModule.useMemo(function()
		return Instance.new("Folder")
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy)
		return function()
			-- upvalues: UseMemoResult (upval)
			UseMemoResult:Destroy()
		end
	end, { UseMemoResult })
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseResult1 = ReactModule.useCallback(function(Parent)
		-- upvalues: UseMemoResult (copy), UseStateResult2_1 (copy)
		if Parent then
			UseMemoResult.Parent = Parent
			UseStateResult2_1(true)
			
			return
		else
			UseMemoResult.Parent = nil
			UseStateResult2_1(false)
		end
	end, { UseMemoResult })
	local Element = ReactModule.createElement(ViewModule, { ZIndex = 2, tag = UseDialogVariantsResult.container.tag }, {
		Shadow = if FlagsModule.FoundationDialogOverlayShadow then ReactModule.createElement(ViewModule, {
			tag = "shadow-overlay-300 radius-large",
			Size = UseBindingResult:map(function(Vector): UDim2
				return UDim2.fromOffset(Vector.X, Vector.Y)
			end),
			testId = `{AssignResult.testId}--shadow`
		}) else ReactModule.createElement(ImageModule, {
			Image = SHADOWIMAGE,
			Size = UseBindingResult:map(function(Vector): UDim2
				-- upvalues: SHADOWSIZE (upval)
				return UDim2.fromOffset(Vector.X + SHADOWSIZE * 2, Vector.Y + SHADOWSIZE * 2)
			end),
			slice = {
				scale = 2,
				center = Rect.new(SHADOWSIZE, SHADOWSIZE, SHADOWSIZE, SHADOWSIZE)
			},
			imageStyle = UseDialogVariantsResult.shadow.imageStyle,
			testId = `{AssignResult.testId}--shadow`
		})
	})
	local Element1 = ReactModule.createElement(ViewModule, { ZIndex = 3, tag = UseDialogVariantsResult.container.tag }, {
		DialogInner = ReactModule.createElement(ViewModule, WithCommonPropsModule(AssignResult, {
			tag = UseDialogVariantsResult.inner.tag,
			ref = AssignResult.forwardRef,
			sizeConstraint = { MaxSize = Vector2.new(UseScaledValueModuleResult, 1e999) },
			stateLayer = { affordance = StateLayerAffordanceModule.None },
			selection = TypesModule.nonSelectable,
			selectionGroup = TypesModule.isolatedSelectionGroup,
			onActivated = DashModule.noop
		}), {
			CloseAffordance = if AssignResult.onClose then if FlagsModule.FoundationDeprecateCloseAffordance then ReactModule.createElement(ActionAffordanceModule, {
				ZIndex = 2,
				onActivated = if UseResult and not ReducedMotion then UseResult else AssignResult.onClose,
				action = ActionAffordanceActionModule.Dismiss,
				variant = if UseDialogModuleResult.hasHeroMedia then ActionAffordanceVariantModule.OverMedia else ActionAffordanceVariantModule.Utility,
				ref = UseDialogModuleResult.closeAffordanceRef,
				NextSelectionDown = UseDialogModuleResult.contentStartRef,
				Position = UDim2.new(1, -UseDialogVariantsResult.closeAffordance.offset, 0, UseDialogVariantsResult.closeAffordance.offset),
				AnchorPoint = Vector2.new(1, 0),
				testId = `{AssignResult.testId}--close-affordance`
			}) else ReactModule.createElement(CloseAffordanceModule, {
				ZIndex = 2,
				onActivated = if UseResult and not ReducedMotion then UseResult else AssignResult.onClose,
				ref = UseDialogModuleResult.closeAffordanceRef,
				NextSelectionDown = UseDialogModuleResult.contentStartRef,
				Position = UDim2.new(1, -UseDialogVariantsResult.closeAffordance.offset, 0, UseDialogVariantsResult.closeAffordance.offset),
				AnchorPoint = Vector2.new(1, 0),
				testId = `{AssignResult.testId}--close-affordance`
			}) else nil,
			DialogBody = ReactModule.createElement(ViewModule, {
				tag = UseDialogVariantsResult.body.tag,
				onAbsoluteSizeChanged = function(Frame)
					-- upvalues: UseBindingResult2 (copy)
					local AbsoluteSize = Frame.AbsoluteSize
					
					if AbsoluteSize.X > 0 and AbsoluteSize.Y > 0 then
						UseBindingResult2(AbsoluteSize)
					end
				end,
				testId = `{AssignResult.testId}--body`
			}, if FlagsModule.FoundationSpatialModelV2 then ReactModule.createElement(TransientOwnerScopeModule, { owner = UseTransientSlotModuleResult.owner }, AssignResult.children) else ReactModule.createElement(ElevationOwnerScope, { owner = UseElevationModuleResult }, AssignResult.children))
		})
	})
	local Element2 = ReactModule.createElement(ViewModule, {
		tag = "size-full padding-y-xlarge",
		ZIndex = if FlagsModule.FoundationSpatialModelV2 then UseTransientSlotModuleResult.zIndex else UseElevationModuleResult.zIndex,
		ref = if FlagsModule.FoundationSpatialModelV2 then UseTransientSlotModuleResult.rootRef else nil,
		testId = `{AssignResult.testId}--container`
	}, {
		Backdrop = if AssignResult.hasBackdrop then if FlagsModule.FoundationDialogInternalBackdrop then ReactModule.createElement(BackdropModule, {
			ZIndex = 2,
			transparency = if ReducedMotion then nil else UseAnimatedBindingResult,
			onActivated = function()
				-- upvalues: AssignResult (copy), UseResult (copy), ReducedMotion (copy), OnCloseCallbackReasonModule (upval)
				if AssignResult.onClose then
					if UseResult and not ReducedMotion then
						UseResult(OnCloseCallbackReasonModule.BackdropClick)
						
						return
					end
					AssignResult.onClose(OnCloseCallbackReasonModule.BackdropClick)
				end
			end,
			testId = `{AssignResult.testId}--backdrop`
		}) else ReactModule.createElement(ViewModule, {
			tag = "position-center-center anchor-center-center",
			ZIndex = 2,
			Size = UDim2.fromScale(2, 2),
			stateLayer = { affordance = StateLayerAffordanceModule.None },
			onActivated = function()
				-- upvalues: AssignResult (copy), UseResult (copy), ReducedMotion (copy), OnCloseCallbackReasonModule (upval)
				if AssignResult.onClose then
					if UseResult and not ReducedMotion then
						UseResult(OnCloseCallbackReasonModule.BackdropClick)
						
						return
					end
					AssignResult.onClose(OnCloseCallbackReasonModule.BackdropClick)
				end
			end,
			backgroundStyle = if ReducedMotion or not UseAnimatedBindingResult then UseDialogVariantsResult.backdrop.backgroundStyle else UseAnimatedBindingResult:map(function(Alpha: number)
				-- upvalues: UseDialogVariantsResult (copy)
				return {
					Color3 = UseDialogVariantsResult.backdrop.backgroundStyle.Color3,
					Transparency = math.lerp(UseDialogVariantsResult.backdrop.backgroundStyle.Transparency, 1, Alpha)
				}
			end),
			testId = `{AssignResult.testId}--backdrop`
		}) else nil,
		DialogContentWrapper = ReactModule.createElement(ViewModule, {
			ZIndex = 2,
			ref = if ReducedMotion then nil else UseResult1,
			Position = if ReducedMotion or not UseAnimatedBindingResult1 then nil else UseAnimatedBindingResult1:map(function(YOffset): UDim2
				return UDim2.new(0.5, 0, 0.5, YOffset)
			end),
			sizeConstraint = if ReducedMotion then nil else {
				MaxSize = Vector2.new(UseScaledValueModuleResult + (if FlagsModule.FoundationDialogOverlayShadow then UseTokensModuleResult.Size.Size_1400 * 2 else SHADOWSIZE * 2), 1e999)
			},
			testId = `{AssignResult.testId}--content-wrapper`,
			tag = {
				["anchor-center-center size-full"] = not ReducedMotion,
				["size-full"] = ReducedMotion
			},
			GroupTransparency = if ReducedMotion or not UseStateResult then nil else UseAnimatedBindingResult1:map(function(p2)
				-- upvalues: Size800 (copy)
				return p2 / Size800
			end)
		}, if ReducedMotion then { DialogShadowWrapper = Element, Dialog = Element1 } else nil)
	})
	
	return if ReducedMotion then if AssignResult.disablePortal or UseOverlayModuleResult == nil then Element2 else ReactRobloxModule.createPortal(Element2, UseOverlayModuleResult) else ReactModule.createElement(ReactModule.Fragment, nil, {
		Main = if AssignResult.disablePortal or UseOverlayModuleResult == nil then Element2 else ReactRobloxModule.createPortal(Element2, UseOverlayModuleResult),
		StableContent = if UseStateResult1 then ReactRobloxModule.createPortal(ReactModule.createElement(ReactModule.Fragment, nil, { DialogShadowWrapper = Element, Dialog = Element1 }), UseMemoResult) else nil
	})
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, ForwardRef)
	-- upvalues: WithDefaultsModule (copy), config (copy), ReactModule (copy), DialogProviderModule (copy), Dialog (copy), DashModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	
	return ReactModule.createElement(DialogProviderModule, {
		size = WithDefaultsModuleResult.size,
		responsiveSize = WithDefaultsModuleResult.size,
		testId = WithDefaultsModuleResult.testId
	}, {
		Dialog = ReactModule.createElement(Dialog, DashModule.assign({}, WithDefaultsModuleResult, { forwardRef = ForwardRef }))
	})
end))