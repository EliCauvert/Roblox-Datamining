local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local OtterModule = require(Parent.Otter)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local UseAnimatedBindingFunction = require(Parent.ReactOtter).useAnimatedBinding
local ActionAffordanceActionModule = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariantModule = require(Foundation.Enums.ActionAffordanceVariant)
local CloseAffordanceVariantModule = require(Foundation.Enums.CloseAffordanceVariant)
local ConstantsModule = require(Foundation.Constants)
local FlagsModule = require(Foundation.Utility.Flags)
local InternalDrawerModule = require(Foundation.Components.InternalDrawer)
local InternalDrawerBackdropModule = require(Foundation.Enums.InternalDrawerBackdrop)
local InternalDrawerLayoutModule = require(Foundation.Enums.InternalDrawerLayout)
local InternalDrawerShadowModule = require(Foundation.Enums.InternalDrawerShadow)
local InternalDrawerSideModule = require(Foundation.Enums.InternalDrawerSide)
local _ = require(Foundation.Enums.OnCloseCallbackReason)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local UseOverlayModule = require(Foundation.Providers.Overlay.useOverlay)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local SheetContextModule = require(script.Parent.SheetContext)
local TypesModule = require(script.Parent.Types)
local TransientOwnerScopeModule = require(Foundation.Providers.Spatial.TransientOwnerScope)
local TransientTierModule = require(Foundation.Enums.TransientTier)
local UseTransientSlotModule = require(Foundation.Providers.Spatial.useTransientSlot)
local SheetTypeModule = require(script.Parent.SheetType)
local UseElevationModule = require(Foundation.Providers.Elevation.useElevation)
local ElevationOwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope
local ElevationLayerModule = require(Foundation.Enums.ElevationLayer)
local DialogSizeModule = require(Foundation.Enums.DialogSize)
local ChildrenHasFullBleedModule = require(script.Parent.childrenHasFullBleed)
local UseHardwareInsetsModule = require(script.Parent.useHardwareInsets)
local UseScreenSizeModule = require(script.Parent.useScreenSize)
local ActionAffordanceModule = require(Foundation.Components.ActionAffordance)
local BackdropModule = require(Foundation.Components.Backdrop)
local CloseAffordanceModule = require(Foundation.Components.CloseAffordance)
local ImageModule = require(Foundation.Components.Image)
local ViewModule = require(Foundation.Components.View)
local UsePreferencesModule = require(Foundation.Providers.Preferences.usePreferences)
local config = {
	[DialogSizeModule.Medium] = { TARGET_WIDTH = 0.4, MIN = 360, MAX = 440 },
	[DialogSizeModule.Large] = { TARGET_WIDTH = 0.5, MIN = 440, MAX = 640 }
}
local config1 = {
	testId = "--foundation-sheet",
	size = DialogSizeModule.Medium
}
local SHADOWIMAGE = ConstantsModule.SHADOW_IMAGE
local SHADOWSIZE = ConstantsModule.SHADOW_SIZE

local function DrawerSideSheet(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), config1 (copy), UseTokensModule (copy), FlagsModule (copy), UseElevationModule (copy), ElevationLayerModule (copy), UseTransientSlotModule (copy), TransientTierModule (copy), UseScreenSizeModule (copy), UseOverlayModule (copy), UseHardwareInsetsModule (copy), config (copy), ReactModule (copy), ChildrenHasFullBleedModule (copy), DashModule (copy), SheetTypeModule (copy), InternalDrawerModule (copy), InternalDrawerSideModule (copy), InternalDrawerBackdropModule (copy), InternalDrawerLayoutModule (copy), InternalDrawerShadowModule (copy), ViewModule (copy), SheetContextModule (copy), ActionAffordanceModule (copy), ActionAffordanceActionModule (copy), ActionAffordanceVariantModule (copy), CloseAffordanceModule (copy), CloseAffordanceVariantModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config1)
	local UseTokensModuleResult = UseTokensModule()
	local UseElevationModuleResult = if FlagsModule.FoundationSpatialModelV2 then nil else UseElevationModule(ElevationLayerModule.Sheet, { stackAboveOwner = false })
	local UseTransientSlotModuleResult = if FlagsModule.FoundationSpatialModelV2 then UseTransientSlotModule({ tier = TransientTierModule.EdgeSheet }) else nil
	local UseScreenSizeModuleResult = UseScreenSizeModule()
	local UseHardwareInsetsModuleResult = UseHardwareInsetsModule((UseOverlayModule()))
	local IsDisplaySizeMatch = WithDefaultsModuleResult.displaySize == Enum.DisplaySize.Small
	local Right = if IsDisplaySizeMatch then UseHardwareInsetsModuleResult.right else 0
	local Entry = config[WithDefaultsModuleResult.size]
	local ClampedValue = math.clamp(UseScreenSizeModuleResult.X * Entry.TARGET_WIDTH, Entry.MIN * UseTokensModuleResult.Config.UI.Scale, Entry.MAX * UseTokensModuleResult.Config.UI.Scale)
	local UseStateResult, UseStateResult2 = ReactModule.useState(true)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	local UseResult1 = ReactModule.useCallback(function(_)
		-- upvalues: UseResult (copy)
		UseResult()
	end, { UseResult })
	ReactModule.useImperativeHandle(WithDefaultsModuleResult.sheetRef, function()
		-- upvalues: UseResult (copy)
		return { close = UseResult }
	end, { UseResult })
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(false)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(false)
	local ChildrenHasFullBleedModuleResult = ChildrenHasFullBleedModule(WithDefaultsModuleResult.children)
	local UseBindingResult3, UseBindingResult2_2 = ReactModule.useBinding(0)
	local UseBindingResult4, UseBindingResult2_3 = ReactModule.useBinding(0)
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	
	return ReactModule.createElement(InternalDrawerModule, {
		backgroundColor = "bg-surface-100",
		scrolls = false,
		elevation = if FlagsModule.FoundationSpatialModelV2 then UseTransientSlotModuleResult else UseElevationModuleResult,
		isOpen = UseStateResult,
		onRequestClose = UseResult1,
		onCloseComplete = WithDefaultsModuleResult.onClose,
		side = InternalDrawerSideModule.End,
		backdrop = InternalDrawerBackdropModule.Dismissible,
		width = ClampedValue,
		outerBleed = Right,
		layout = if IsDisplaySizeMatch then InternalDrawerLayoutModule.FullBleed else InternalDrawerLayoutModule.Inset,
		shadow = InternalDrawerShadowModule.Overlay300,
		testId = WithDefaultsModuleResult.testId,
		ref = Ref
	}, {
		Content = ReactModule.createElement(ViewModule, { tag = "size-full" }, {
			Body = ReactModule.createElement(ViewModule, { tag = "col items-center size-full-full clip" }, ReactModule.createElement(SheetContextModule.Provider, {
				value = ReactModule.useMemo(function()
					-- upvalues: DashModule (upval), UseBindingResult (copy), UseBindingResult2 (copy), UseBindingResult4 (copy), UseBindingResult2_3 (copy), UseBindingResult1 (copy), UseBindingResult2_1 (copy), ChildrenHasFullBleedModuleResult (copy), UseBindingResult3 (copy), UseBindingResult2_2 (copy), UseResult (copy), IsDisplaySizeMatch (copy), SheetTypeModule (upval), WithDefaultsModuleResult (copy), UseRefResult (copy), UseStateResult1 (copy), UseStateResult2_1 (copy)
					return {
						actionsHeight = 0,
						sheetHeightAvailable = 0,
						safeAreaPadding = 0,
						bottomPadding = 0,
						innerScrollingEnabled = true,
						setActionsHeight = DashModule.noop,
						hasActionsDivider = UseBindingResult,
						setHasActionsDivider = UseBindingResult2,
						setSheetHeightAvailable = DashModule.noop,
						innerScrollY = UseBindingResult4,
						setInnerScrollY = UseBindingResult2_3,
						hasHeader = UseBindingResult1,
						setHasHeader = UseBindingResult2_1,
						hasFullBleed = ChildrenHasFullBleedModuleResult,
						fullBleedHeight = UseBindingResult3,
						setFullBleedHeight = UseBindingResult2_2,
						closeSheet = UseResult,
						hasRadius = not IsDisplaySizeMatch,
						sheetType = SheetTypeModule.Side,
						testId = WithDefaultsModuleResult.testId,
						closeAffordanceRef = UseRefResult,
						contentStartRef = UseStateResult1,
						setContentStartRef = UseStateResult2_1
					}
				end, {
					WithDefaultsModuleResult.testId, UseResult, UseStateResult1, UseRefResult,
					ChildrenHasFullBleedModuleResult, IsDisplaySizeMatch
				})
			}, WithDefaultsModuleResult.children)),
			CloseAffordance = if FlagsModule.FoundationDeprecateCloseAffordance then ReactModule.createElement(ActionAffordanceModule, {
				onActivated = UseResult,
				action = ActionAffordanceActionModule.Dismiss,
				ref = UseRefResult,
				NextSelectionDown = UseStateResult1,
				variant = if ChildrenHasFullBleedModuleResult then ActionAffordanceVariantModule.OverMedia else ActionAffordanceVariantModule.Utility,
				Position = UDim2.new(1, -UseTokensModuleResult.Margin.Small, 0, UseTokensModuleResult.Margin.Small),
				AnchorPoint = Vector2.new(1, 0),
				ZIndex = if FlagsModule.FoundationSheetCloseAffordanceZIndex then 2 else nil,
				Visible = UseBindingResult1:map(function(p2): boolean
					return not p2
				end),
				testId = `{WithDefaultsModuleResult.testId}--close-affordance`
			}) else ReactModule.createElement(CloseAffordanceModule, {
				onActivated = UseResult,
				ref = UseRefResult,
				NextSelectionDown = UseStateResult1,
				variant = if ChildrenHasFullBleedModuleResult then CloseAffordanceVariantModule.OverMedia else CloseAffordanceVariantModule.Utility,
				Position = UDim2.new(1, -UseTokensModuleResult.Margin.Small, 0, UseTokensModuleResult.Margin.Small),
				AnchorPoint = Vector2.new(1, 0),
				ZIndex = if FlagsModule.FoundationSheetCloseAffordanceZIndex then 2 else nil,
				Visible = UseBindingResult1:map(function(p2): boolean
					return not p2
				end),
				testId = `{WithDefaultsModuleResult.testId}--close-affordance`
			})
		})
	})
end

local function SideSheet(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), config1 (copy), UseOverlayModule (copy), UseTokensModule (copy), FlagsModule (copy), UseElevationModule (copy), ElevationLayerModule (copy), UseTransientSlotModule (copy), TransientTierModule (copy), UsePreferencesModule (copy), UseHardwareInsetsModule (copy), UseScreenSizeModule (copy), config (copy), ReactModule (copy), UseAnimatedBindingFunction (copy), ChildrenHasFullBleedModule (copy), OtterModule (copy), DashModule (copy), SheetTypeModule (copy), ReactRobloxModule (copy), ViewModule (copy), StateLayerAffordanceModule (copy), TypesModule (copy), SheetContextModule (copy), TransientOwnerScopeModule (copy), ElevationOwnerScope (copy), ActionAffordanceModule (copy), ActionAffordanceActionModule (copy), ActionAffordanceVariantModule (copy), CloseAffordanceModule (copy), CloseAffordanceVariantModule (copy), ImageModule (copy), SHADOWIMAGE (copy), SHADOWSIZE (copy), BackdropModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config1)
	local UseOverlayModuleResult = UseOverlayModule()
	local UseTokensModuleResult = UseTokensModule()
	local UseElevationModuleResult = if FlagsModule.FoundationSpatialModelV2 then nil else UseElevationModule(ElevationLayerModule.Sheet, { stackAboveOwner = false })
	local UseTransientSlotModuleResult = if FlagsModule.FoundationSpatialModelV2 then UseTransientSlotModule({ tier = TransientTierModule.EdgeSheet }) else nil
	local ReducedMotion = UsePreferencesModule().reducedMotion
	local Right: number = UseHardwareInsetsModule(UseOverlayModuleResult).right
	local IsDisplaySizeMatch = WithDefaultsModuleResult.displaySize == Enum.DisplaySize.Small
	local ClampedValue = math.clamp(UseScreenSizeModule().X * config[WithDefaultsModuleResult.size].TARGET_WIDTH, config[WithDefaultsModuleResult.size].MIN * UseTokensModuleResult.Config.UI.Scale, config[WithDefaultsModuleResult.size].MAX * UseTokensModuleResult.Config.UI.Scale)
	local Medium = UseTokensModuleResult.Padding.Medium
	local UseRefResult = ReactModule.useRef(false)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = UseAnimatedBindingFunction(1, function()
		-- upvalues: UseRefResult (copy), WithDefaultsModuleResult (copy)
		if UseRefResult.current then
			WithDefaultsModuleResult.onClose()
		end
	end)
	local Negated = -(Right + (if IsDisplaySizeMatch then 0 else Medium))
	local UseAnimatedBindingResult1, UseAnimatedBindingResult2_1 = UseAnimatedBindingFunction(Negated)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(false)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(false)
	local ChildrenHasFullBleedModuleResult = ChildrenHasFullBleedModule(WithDefaultsModuleResult.children)
	local UseBindingResult3, UseBindingResult2_2 = ReactModule.useBinding(0)
	local UseBindingResult4, UseBindingResult2_3 = ReactModule.useBinding(0)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: ReducedMotion (copy), UseAnimatedBindingResult2_1 (copy), OtterModule (upval), ClampedValue (copy), UseAnimatedBindingResult2 (copy), UseTokensModuleResult (copy)
		if ReducedMotion then
			UseAnimatedBindingResult2_1((OtterModule.instant(ClampedValue)))
			UseAnimatedBindingResult2((OtterModule.instant(0)))
			
			return
		else
			UseAnimatedBindingResult2_1(OtterModule.ease(ClampedValue, {
				easingStyle = UseTokensModuleResult.Ease.StandardOut,
				duration = UseTokensModuleResult.Time.Time_300
			}))
			UseAnimatedBindingResult2(OtterModule.ease(0, { duration = UseTokensModuleResult.Time.Time_100 }))
		end
	end, { ClampedValue, ReducedMotion })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), ReducedMotion (copy), UseAnimatedBindingResult2_1 (copy), OtterModule (upval), Negated (copy), UseAnimatedBindingResult2 (copy), UseTokensModuleResult (copy)
		if UseRefResult.current then return end
		if ReducedMotion then
			UseRefResult.current = true
			UseAnimatedBindingResult2_1(OtterModule.instant(Negated))
			UseAnimatedBindingResult2(OtterModule.instant(1))
			
			return
		else
			UseAnimatedBindingResult2_1(OtterModule.ease(Negated, {
				easingStyle = UseTokensModuleResult.Ease.StandardIn,
				duration = UseTokensModuleResult.Time.Time_100
			}))
			UseAnimatedBindingResult2(OtterModule.ease(1, { duration = UseTokensModuleResult.Time.Time_100 }))
			UseRefResult.current = true
		end
	end, { Negated, ReducedMotion })
	ReactModule.useImperativeHandle(WithDefaultsModuleResult.sheetRef, function()
		-- upvalues: UseResult (copy)
		return { close = UseResult }
	end, {})
	local _UDim2 = UDim2.new(0, ClampedValue + (if IsDisplaySizeMatch then Right else 0), 1, if IsDisplaySizeMatch then 0 else -Medium * 2)
	local MapResult = UseAnimatedBindingResult1:map(function(p2): UDim2
		-- upvalues: IsDisplaySizeMatch (copy), Medium (copy)
		return UDim2.new(1, if IsDisplaySizeMatch then -p2 else -(p2 + Medium), 0, if IsDisplaySizeMatch then 0 else Medium)
	end)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: DashModule (upval), UseBindingResult (copy), UseBindingResult2 (copy), UseBindingResult4 (copy), UseBindingResult2_3 (copy), UseBindingResult1 (copy), UseBindingResult2_1 (copy), ChildrenHasFullBleedModuleResult (copy), UseBindingResult3 (copy), UseBindingResult2_2 (copy), UseResult (copy), IsDisplaySizeMatch (copy), SheetTypeModule (upval), WithDefaultsModuleResult (copy), UseRefResult1 (copy), UseStateResult (copy), UseStateResult2 (copy)
		return {
			actionsHeight = 0,
			sheetHeightAvailable = 0,
			safeAreaPadding = 0,
			bottomPadding = 0,
			innerScrollingEnabled = true,
			setActionsHeight = DashModule.noop,
			hasActionsDivider = UseBindingResult,
			setHasActionsDivider = UseBindingResult2,
			setSheetHeightAvailable = DashModule.noop,
			innerScrollY = UseBindingResult4,
			setInnerScrollY = UseBindingResult2_3,
			hasHeader = UseBindingResult1,
			setHasHeader = UseBindingResult2_1,
			hasFullBleed = ChildrenHasFullBleedModuleResult,
			fullBleedHeight = UseBindingResult3,
			setFullBleedHeight = UseBindingResult2_2,
			closeSheet = UseResult,
			hasRadius = not IsDisplaySizeMatch,
			sheetType = SheetTypeModule.Side,
			testId = WithDefaultsModuleResult.testId,
			closeAffordanceRef = UseRefResult1,
			contentStartRef = UseStateResult,
			setContentStartRef = UseStateResult2
		}
	end, {
		WithDefaultsModuleResult.testId, UseResult, UseStateResult, UseRefResult1,
		ChildrenHasFullBleedModuleResult, IsDisplaySizeMatch
	})
	
	return UseOverlayModuleResult and ReactRobloxModule.createPortal(ReactModule.createElement(ViewModule, {
		tag = "size-full",
		ZIndex = if FlagsModule.FoundationSpatialModelV2 then UseTransientSlotModuleResult.zIndex else UseElevationModuleResult.zIndex,
		ref = if FlagsModule.FoundationSpatialModelV2 then UseTransientSlotModuleResult.rootRef else nil,
		testId = `{WithDefaultsModuleResult.testId}--surface`
	}, {
		Sheet = ReactModule.createElement(ViewModule, {
			ClipsDescendants = true,
			ZIndex = 3,
			Size = _UDim2,
			Position = MapResult,
			padding = if IsDisplaySizeMatch and Right > 0 then { right = UDim.new(0, Right) } else nil,
			stateLayer = { affordance = StateLayerAffordanceModule.None },
			onActivated = DashModule.noop,
			ref = Ref,
			selection = TypesModule.nonSelectable,
			selectionGroup = TypesModule.isolatedSelectionGroup,
			tag = {
				["stroke-standard stroke-default bg-surface-100"] = true,
				["radius-large"] = not IsDisplaySizeMatch
			},
			testId = WithDefaultsModuleResult.testId
		}, {
			Content = ReactModule.createElement(ViewModule, { tag = "col items-center size-full-full clip" }, ReactModule.createElement(SheetContextModule.Provider, { value = UseMemoResult }, if FlagsModule.FoundationSpatialModelV2 then ReactModule.createElement(TransientOwnerScopeModule, { owner = UseTransientSlotModuleResult.owner }, WithDefaultsModuleResult.children) else ReactModule.createElement(ElevationOwnerScope, { owner = UseElevationModuleResult }, WithDefaultsModuleResult.children))),
			CloseAffordance = if FlagsModule.FoundationDeprecateCloseAffordance then ReactModule.createElement(ActionAffordanceModule, {
				onActivated = UseResult,
				action = ActionAffordanceActionModule.Dismiss,
				ref = UseRefResult1,
				NextSelectionDown = UseStateResult,
				variant = if ChildrenHasFullBleedModuleResult then ActionAffordanceVariantModule.OverMedia else ActionAffordanceVariantModule.Utility,
				Position = UDim2.new(1, -UseTokensModuleResult.Margin.Small, 0, UseTokensModuleResult.Margin.Small),
				AnchorPoint = Vector2.new(1, 0),
				ZIndex = if FlagsModule.FoundationSheetCloseAffordanceZIndex then 2 else nil,
				Visible = UseBindingResult1:map(function(p2): boolean
					return not p2
				end),
				testId = `{WithDefaultsModuleResult.testId}--close-affordance`
			}) else ReactModule.createElement(CloseAffordanceModule, {
				onActivated = UseResult,
				ref = UseRefResult1,
				NextSelectionDown = UseStateResult,
				variant = if ChildrenHasFullBleedModuleResult then CloseAffordanceVariantModule.OverMedia else CloseAffordanceVariantModule.Utility,
				Position = UDim2.new(1, -UseTokensModuleResult.Margin.Small, 0, UseTokensModuleResult.Margin.Small),
				AnchorPoint = Vector2.new(1, 0),
				ZIndex = if FlagsModule.FoundationSheetCloseAffordanceZIndex then 2 else nil,
				Visible = UseBindingResult1:map(function(p2): boolean
					return not p2
				end),
				testId = `{WithDefaultsModuleResult.testId}--close-affordance`
			})
		}),
		Shadow = ReactModule.createElement(ImageModule, {
			ZIndex = 2,
			Image = SHADOWIMAGE,
			Size = _UDim2 + UDim2.fromOffset(SHADOWSIZE * 2, SHADOWSIZE * 2),
			Position = MapResult:map(function(p2): UDim2
				-- upvalues: SHADOWSIZE (upval)
				return p2 + UDim2.fromOffset(-SHADOWSIZE, -SHADOWSIZE)
			end),
			slice = {
				scale = 2,
				center = Rect.new(SHADOWSIZE, SHADOWSIZE, SHADOWSIZE + 1, SHADOWSIZE + 1)
			},
			imageStyle = UseTokensModuleResult.Color.Extended.Black.Black_10
		}),
		Backdrop = if FlagsModule.FoundationSideSheetInternalBackdrop then ReactModule.createElement(BackdropModule, {
			ZIndex = 1,
			transparency = UseAnimatedBindingResult,
			onActivated = UseResult,
			testId = `{WithDefaultsModuleResult.testId}--backdrop`
		}) else ReactModule.createElement(ViewModule, {
			ZIndex = 1,
			Size = UDim2.fromScale(2, 2),
			Position = UDim2.fromScale(-0.5, -0.5),
			stateLayer = { affordance = StateLayerAffordanceModule.None },
			backgroundStyle = UseAnimatedBindingResult:map(function(Alpha: number)
				-- upvalues: UseTokensModuleResult (copy)
				return {
					Color3 = UseTokensModuleResult.Color.Common.Backdrop.Color3,
					Transparency = math.lerp(UseTokensModuleResult.Color.Common.Backdrop.Transparency, 1, Alpha)
				}
			end),
			onActivated = UseResult,
			testId = `{WithDefaultsModuleResult.testId}--backdrop`
		})
	}), UseOverlayModuleResult)
end

return ReactModule.memo(ReactModule.forwardRef(if FlagsModule.FoundationSideSheetInternalDrawer then DrawerSideSheet else SideSheet))