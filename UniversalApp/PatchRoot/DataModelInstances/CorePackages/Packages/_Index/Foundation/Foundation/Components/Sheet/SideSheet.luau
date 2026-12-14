local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local OtterModule = require(Parent.Otter)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local UseAnimatedBindingFunction = require(Parent.ReactOtter).useAnimatedBinding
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
local SheetTypeModule = require(script.Parent.SheetType)
local UseElevationModule = require(Foundation.Providers.Elevation.useElevation)
local ElevationOwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope
local ElevationLayerModule = require(Foundation.Enums.ElevationLayer)
local DialogSizeModule = require(Foundation.Enums.DialogSize)
local ChildrenHasFullBleedModule = require(script.Parent.childrenHasFullBleed)
local UseHardwareInsetsModule = require(script.Parent.useHardwareInsets)
local UseScreenSizeModule = require(script.Parent.useScreenSize)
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
local list = {
	{ tag = "size-full" },
	{ tag = "col items-center size-full-full clip" },
	function(p1): boolean
		return not p1
	end
}

local function DrawerSideSheet(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config1 (copy), UseTokensModule (copy), UseElevationModule (copy), ElevationLayerModule (copy), UseScreenSizeModule (copy), UseHardwareInsetsModule (copy), UseOverlayModule (copy), config (copy), ReactModule (copy), ChildrenHasFullBleedModule (copy), DashModule (copy), SheetTypeModule (copy), InternalDrawerLayoutModule (copy), InternalDrawerSideModule (copy), InternalDrawerBackdropModule (copy), InternalDrawerShadowModule (copy), SheetContextModule (copy), ViewModule (copy), list (copy), CloseAffordanceVariantModule (copy), CloseAffordanceModule (copy), InternalDrawerModule (copy)
	local WithDefaultsModuleResult1 = nil
	local IsDisplaySizeMatch = nil
	local Callback = nil
	local Callback1 = nil
	local UseBindingResult = nil
	local UseBindingResult2 = nil
	local UseBindingResult1 = nil
	local UseBindingResult2_1 = nil
	local ChildrenHasFullBleedModuleResult = nil
	local UseBindingResult3 = nil
	local UseBindingResult2_2 = nil
	local UseBindingResult4 = nil
	local UseBindingResult2_3 = nil
	local UseRefResult = nil
	local ContentStartRef = nil
	local SetContentStartRef = nil
	local CResult = ReactCompilerRuntimeModule.c(36)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config1)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UseTokensModuleResult = UseTokensModule()
	local UseElevationModuleResult = UseElevationModule(ElevationLayerModule.Sheet, { stackAboveOwner = false })
	local UseScreenSizeModuleResult = UseScreenSizeModule()
	local UseHardwareInsetsModuleResult = UseHardwareInsetsModule((UseOverlayModule()))
	IsDisplaySizeMatch = WithDefaultsModuleResult1.displaySize == Enum.DisplaySize.Small
	local Right = if IsDisplaySizeMatch then UseHardwareInsetsModuleResult.right else 0
	local Entry = config[WithDefaultsModuleResult1.size]
	local Scale = UseTokensModuleResult.Config.UI.Scale
	local X = UseScreenSizeModuleResult.X
	local MAX = Entry.MAX
	local MIN = Entry.MIN
	local TARGETWIDTH = Entry.TARGET_WIDTH
	local CResultEntry = CResult[6]
	
	if CResult[1] ~= Scale or CResult[2] ~= X or CResult[3] ~= MAX or CResult[4] ~= MIN or CResult[5] ~= TARGETWIDTH then
		CResultEntry = math.clamp(UseScreenSizeModuleResult.X * Entry.TARGET_WIDTH, Entry.MIN * UseTokensModuleResult.Config.UI.Scale, Entry.MAX * UseTokensModuleResult.Config.UI.Scale)
		CResult[1] = Scale
		CResult[2] = X
		CResult[3] = MAX
		CResult[4] = MIN
		CResult[5] = TARGETWIDTH
		CResult[6] = CResultEntry
	end
	local UseStateResult, UseStateResult2 = ReactModule.useState(true)
	Callback = UseStateResult2
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: Callback (ref)
		Callback(false)
	end, {})
	Callback1 = UseResult
	local UseResult1 = ReactModule.useCallback(function(_)
		-- upvalues: Callback1 (ref)
		Callback1()
	end, { Callback1 })
	local SheetRef = WithDefaultsModuleResult1.sheetRef
	local CResultEntry1: () -> any = CResult[8]
	local CResultEntry2 = CResult[9]
	
	if CResult[7] ~= UseResult then
		CResultEntry1 = function()
			-- upvalues: Callback1 (ref)
			return { close = Callback1 }
		end
		
		CResultEntry2 = { Callback1 }
		CResult[7] = UseResult
		CResult[8] = CResultEntry1
		CResult[9] = CResultEntry2
	end
	ReactModule.useImperativeHandle(SheetRef, CResultEntry1, CResultEntry2)
	UseBindingResult, UseBindingResult2 = ReactModule.useBinding(false)
	UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(false)
	ChildrenHasFullBleedModuleResult = ChildrenHasFullBleedModule(WithDefaultsModuleResult1.children)
	UseBindingResult3, UseBindingResult2_2 = ReactModule.useBinding(0)
	UseBindingResult4, UseBindingResult2_3 = ReactModule.useBinding(0)
	UseRefResult = ReactModule.useRef(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	ContentStartRef = UseStateResult1
	SetContentStartRef = UseStateResult2_1
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: DashModule (upval), UseBindingResult (ref), UseBindingResult2 (ref), UseBindingResult4 (ref), UseBindingResult2_3 (ref), UseBindingResult1 (ref), UseBindingResult2_1 (ref), ChildrenHasFullBleedModuleResult (ref), UseBindingResult3 (ref), UseBindingResult2_2 (ref), Callback1 (ref), IsDisplaySizeMatch (ref), SheetTypeModule (upval), WithDefaultsModuleResult1 (ref), UseRefResult (ref), ContentStartRef (ref), SetContentStartRef (ref)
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
			closeSheet = Callback1,
			hasRadius = not IsDisplaySizeMatch,
			sheetType = SheetTypeModule.Side,
			testId = WithDefaultsModuleResult1.testId,
			closeAffordanceRef = UseRefResult,
			contentStartRef = ContentStartRef,
			setContentStartRef = SetContentStartRef
		}
	end, {
		WithDefaultsModuleResult1.testId, Callback1, ContentStartRef, UseRefResult,
		ChildrenHasFullBleedModuleResult, IsDisplaySizeMatch
	})
	local OnClose = WithDefaultsModuleResult1.onClose
	local FullBleed = if IsDisplaySizeMatch then InternalDrawerLayoutModule.FullBleed else InternalDrawerLayoutModule.Inset
	local TestId = WithDefaultsModuleResult1.testId
	local OnClose1 = WithDefaultsModuleResult.onClose
	local TestId1 = WithDefaultsModuleResult.testId
	local CResultEntry3 = CResult[19]
	
	if CResult[10] ~= Ref or CResult[11] ~= OnClose1 or CResult[12] ~= TestId1 or CResult[13] ~= UseElevationModuleResult or CResult[14] ~= Right or CResult[15] ~= CResultEntry or CResult[16] ~= UseStateResult or CResult[17] ~= UseResult1 or CResult[18] ~= FullBleed then
		CResultEntry3 = {
			backgroundColor = "bg-surface-100",
			scrolls = false,
			elevation = UseElevationModuleResult,
			isOpen = UseStateResult,
			onRequestClose = UseResult1,
			onCloseComplete = OnClose,
			side = InternalDrawerSideModule.End,
			backdrop = InternalDrawerBackdropModule.Dismissible,
			width = CResultEntry,
			outerBleed = Right,
			layout = FullBleed,
			shadow = InternalDrawerShadowModule.Overlay300,
			testId = TestId,
			ref = Ref
		}
		CResult[10] = Ref
		CResult[11] = OnClose1
		CResult[12] = TestId1
		CResult[13] = UseElevationModuleResult
		CResult[14] = Right
		CResult[15] = CResultEntry
		CResult[16] = UseStateResult
		CResult[17] = UseResult1
		CResult[18] = FullBleed
		CResult[19] = CResultEntry3
	end
	local Children = WithDefaultsModuleResult1.children
	local Children1 = WithDefaultsModuleResult.children
	local _ = CResult[22]
	local CResultEntry4 = CResult[23]
	
	if CResult[20] ~= Children1 or CResult[21] ~= UseMemoResult then
		local JsxResult = ReactCompilerRuntimeModule.jsx(SheetContextModule.Provider, { value = UseMemoResult }, Children)
		CResultEntry4 = ReactModule.createElement(ViewModule, list[2], JsxResult)
		CResult[20] = Children1
		CResult[21] = UseMemoResult
		CResult[22] = JsxResult
		CResult[23] = CResultEntry4
	end
	local OverMedia = if ChildrenHasFullBleedModuleResult then CloseAffordanceVariantModule.OverMedia else CloseAffordanceVariantModule.Utility
	local _UDim2 = UDim2.new(1, -UseTokensModuleResult.Margin.Small, 0, UseTokensModuleResult.Margin.Small)
	local _Vector2 = Vector2.new(1, 0)
	local CResultEntry41 = CResult[25]
	
	if CResult[24] ~= true then
		CResultEntry41 = UseBindingResult1.map(UseBindingResult1, list[3])
		CResult[24] = true
		CResult[25] = CResultEntry41
	end
	local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--close-affordance"
	local JsxResult = CResult[31]
	
	if CResult[26] ~= UseResult or CResult[27] ~= UseStateResult1 or (CResult[28] ~= OverMedia or CResult[29] ~= _UDim2 or CResult[30] ~= Text) then
		JsxResult = ReactCompilerRuntimeModule.jsx(CloseAffordanceModule, {
			onActivated = Callback1,
			ref = UseRefResult,
			NextSelectionDown = ContentStartRef,
			variant = OverMedia,
			Position = _UDim2,
			AnchorPoint = _Vector2,
			Visible = CResultEntry41,
			testId = Text
		})
		CResult[26] = UseResult
		CResult[27] = UseStateResult1
		CResult[28] = OverMedia
		CResult[29] = _UDim2
		CResult[30] = Text
		CResult[31] = JsxResult
	end
	local _ = CResult[35]
	local Element1 = CResult[36]
	
	if CResult[32] ~= CResultEntry3 or (CResult[33] ~= CResultEntry4 or CResult[34] ~= JsxResult) then
		local Element = ReactModule.createElement(ViewModule, list[1], { Body = CResultEntry4, CloseAffordance = JsxResult })
		Element1 = ReactModule.createElement(InternalDrawerModule, CResultEntry3, { Content = Element })
		CResult[32] = CResultEntry3
		CResult[33] = CResultEntry4
		CResult[34] = JsxResult
		CResult[35] = Element
		CResult[36] = Element1
	end
	return Element1
end

local StateLayers = {
	false,
	{ tag = "col items-center size-full-full clip" },
	function(p1): boolean
		return not p1
	end,
	function(p1): UDim2
		-- upvalues: SHADOWSIZE (copy)
		return p1 + UDim2.fromOffset(-SHADOWSIZE, -SHADOWSIZE)
	end,
	false,
	false
}

local function SideSheet(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config1 (copy), UseOverlayModule (copy), UseTokensModule (copy), UseElevationModule (copy), ElevationLayerModule (copy), UsePreferencesModule (copy), UseHardwareInsetsModule (copy), UseScreenSizeModule (copy), config (copy), ReactModule (copy), UseAnimatedBindingFunction (copy), ChildrenHasFullBleedModule (copy), OtterModule (copy), DashModule (copy), SheetTypeModule (copy), StateLayers (copy), StateLayerAffordanceModule (copy), ElevationOwnerScope (copy), SheetContextModule (copy), ViewModule (copy), CloseAffordanceVariantModule (copy), CloseAffordanceModule (copy), TypesModule (copy), SHADOWSIZE (copy), ImageModule (copy), SHADOWIMAGE (copy), FlagsModule (copy), BackdropModule (copy), ReactRobloxModule (copy)
	local WithDefaultsModuleResult1 = nil
	local UseTokensModuleResult1 = nil
	local ReducedMotion = nil
	local IsDisplaySizeMatch1 = nil
	local ClampedValue = nil
	local Medium = nil
	local UseRefResult = nil
	local Callback1 = nil
	local Negated = nil
	local Callback = nil
	local UseBindingResult = nil
	local UseBindingResult2 = nil
	local UseBindingResult1 = nil
	local UseBindingResult2_1 = nil
	local ChildrenHasFullBleedModuleResult = nil
	local UseBindingResult3 = nil
	local UseBindingResult2_2 = nil
	local UseBindingResult4 = nil
	local UseBindingResult2_3 = nil
	local UseRefResult1 = nil
	local ContentStartRef = nil
	local SetContentStartRef = nil
	local OnActivated = nil
	local CResult = ReactCompilerRuntimeModule.c(52)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config1)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UseOverlayModuleResult = UseOverlayModule()
	local UseTokensModuleResult = UseTokensModule()
	UseTokensModuleResult1 = UseTokensModuleResult
	local UseElevationModuleResult = UseElevationModule(ElevationLayerModule.Sheet, { stackAboveOwner = false })
	ReducedMotion = UsePreferencesModule().reducedMotion
	local UseHardwareInsetsModuleResult = UseHardwareInsetsModule(UseOverlayModuleResult)
	local UseScreenSizeModuleResult = UseScreenSizeModule()
	local Right: number = UseHardwareInsetsModuleResult.right
	local IsDisplaySizeMatch = WithDefaultsModuleResult1.displaySize == Enum.DisplaySize.Small
	IsDisplaySizeMatch1 = IsDisplaySizeMatch
	ClampedValue = math.clamp(UseScreenSizeModuleResult.X * config[WithDefaultsModuleResult1.size].TARGET_WIDTH, config[WithDefaultsModuleResult1.size].MIN * UseTokensModuleResult1.Config.UI.Scale, config[WithDefaultsModuleResult1.size].MAX * UseTokensModuleResult1.Config.UI.Scale)
	Medium = UseTokensModuleResult1.Padding.Medium
	UseRefResult = ReactModule.useRef(false)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = UseAnimatedBindingFunction(1, function()
		-- upvalues: UseRefResult (ref), WithDefaultsModuleResult1 (ref)
		if UseRefResult.current then
			WithDefaultsModuleResult1.onClose()
		end
	end)
	Callback1 = UseAnimatedBindingResult2
	Negated = -(Right + (if IsDisplaySizeMatch1 then 0 else Medium))
	local UseAnimatedBindingResult1, UseAnimatedBindingResult2_1 = UseAnimatedBindingFunction(Negated)
	Callback = UseAnimatedBindingResult2_1
	UseBindingResult, UseBindingResult2 = ReactModule.useBinding(false)
	UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(false)
	ChildrenHasFullBleedModuleResult = ChildrenHasFullBleedModule(WithDefaultsModuleResult1.children)
	UseBindingResult3, UseBindingResult2_2 = ReactModule.useBinding(0)
	UseBindingResult4, UseBindingResult2_3 = ReactModule.useBinding(0)
	UseRefResult1 = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ContentStartRef = UseStateResult
	SetContentStartRef = UseStateResult2
	ReactModule.useEffect(function()
		-- upvalues: ReducedMotion (ref), Callback (ref), OtterModule (upval), ClampedValue (ref), Callback1 (ref), UseTokensModuleResult1 (ref)
		if ReducedMotion then
			Callback((OtterModule.instant(ClampedValue)))
			Callback1((OtterModule.instant(0)))
			
			return
		else
			Callback(OtterModule.ease(ClampedValue, {
				easingStyle = UseTokensModuleResult1.Ease.StandardOut,
				duration = UseTokensModuleResult1.Time.Time_300
			}))
			Callback1(OtterModule.ease(0, { duration = UseTokensModuleResult1.Time.Time_100 }))
		end
	end, { ClampedValue, ReducedMotion })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (ref), ReducedMotion (ref), Callback (ref), OtterModule (upval), Negated (ref), Callback1 (ref), UseTokensModuleResult1 (ref)
		if UseRefResult.current then return end
		if ReducedMotion then
			UseRefResult.current = true
			Callback(OtterModule.instant(Negated))
			Callback1(OtterModule.instant(1))
			
			return
		else
			Callback(OtterModule.ease(Negated, {
				easingStyle = UseTokensModuleResult1.Ease.StandardIn,
				duration = UseTokensModuleResult1.Time.Time_100
			}))
			Callback1(OtterModule.ease(1, { duration = UseTokensModuleResult1.Time.Time_100 }))
			UseRefResult.current = true
		end
	end, { Negated, ReducedMotion })
	OnActivated = UseResult
	ReactModule.useImperativeHandle(WithDefaultsModuleResult1.sheetRef, function()
		-- upvalues: OnActivated (ref)
		return { close = OnActivated }
	end, {})
	local _UDim2 = UDim2.new(0, ClampedValue + (if IsDisplaySizeMatch1 then Right else 0), 1, if IsDisplaySizeMatch1 then 0 else -Medium * 2)
	local MapFunction = UseAnimatedBindingResult1.map
	local Medium1 = UseTokensModuleResult.Padding.Medium
	local CResultEntry: (any) -> UDim2 = CResult[3]
	
	if CResult[1] ~= Medium1 or CResult[2] ~= IsDisplaySizeMatch then
		CResultEntry = function(p2): UDim2
			-- upvalues: IsDisplaySizeMatch1 (ref), Medium (ref)
			return UDim2.new(1, if IsDisplaySizeMatch1 then -p2 else -(p2 + Medium), 0, if IsDisplaySizeMatch1 then 0 else Medium)
		end
		
		CResult[1] = Medium1
		CResult[2] = IsDisplaySizeMatch
		CResult[3] = CResultEntry
	end
	local MapResult = MapFunction(UseAnimatedBindingResult1, CResultEntry)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: DashModule (upval), UseBindingResult (ref), UseBindingResult2 (ref), UseBindingResult4 (ref), UseBindingResult2_3 (ref), UseBindingResult1 (ref), UseBindingResult2_1 (ref), ChildrenHasFullBleedModuleResult (ref), UseBindingResult3 (ref), UseBindingResult2_2 (ref), OnActivated (ref), IsDisplaySizeMatch1 (ref), SheetTypeModule (upval), WithDefaultsModuleResult1 (ref), UseRefResult1 (ref), ContentStartRef (ref), SetContentStartRef (ref)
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
			closeSheet = OnActivated,
			hasRadius = not IsDisplaySizeMatch1,
			sheetType = SheetTypeModule.Side,
			testId = WithDefaultsModuleResult1.testId,
			closeAffordanceRef = UseRefResult1,
			contentStartRef = ContentStartRef,
			setContentStartRef = SetContentStartRef
		}
	end, {
		WithDefaultsModuleResult1.testId, OnActivated, ContentStartRef, UseRefResult1,
		ChildrenHasFullBleedModuleResult, IsDisplaySizeMatch1
	})
	local Portal = nil
	
	if UseOverlayModuleResult then
		local ZIndex = UseElevationModuleResult.zIndex
		local Text1 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--surface"
		local CResultEntry1 = CResult[6]
		
		if CResult[4] ~= ZIndex or CResult[5] ~= Text1 then
			CResultEntry1 = { tag = "size-full", ZIndex = ZIndex, testId = Text1 }
			CResult[4] = ZIndex
			CResult[5] = Text1
			CResult[6] = CResultEntry1
		end
		local Padding = nil
		if IsDisplaySizeMatch1 and Right > 0 then
			local _UDim = UDim.new(0, Right)
			local CResultEntry2 = CResult[8]
			
			if CResult[7] ~= _UDim then
				CResultEntry2 = { right = _UDim }
				CResult[7] = _UDim
				CResult[8] = CResultEntry2
			end
			Padding = CResultEntry2
		else
			Padding = nil
		end
		local StateLayer1 = StateLayers[1]
		
		if StateLayer1 == false then
			StateLayer1 = { affordance = StateLayerAffordanceModule.None }
			StateLayers[1] = StateLayer1
		end
		local CResultEntry3 = CResult[10]
		
		if CResult[9] ~= IsDisplaySizeMatch then
			CResultEntry3 = {
				["stroke-standard stroke-default bg-surface-100"] = true,
				["radius-large"] = not IsDisplaySizeMatch1
			}
			CResult[9] = IsDisplaySizeMatch
			CResult[10] = CResultEntry3
		end
		local TestId = WithDefaultsModuleResult1.testId
		local Children = WithDefaultsModuleResult1.children
		local Children1 = WithDefaultsModuleResult.children
		local _ = CResult[14]
		local _ = CResult[15]
		local CResultEntry2 = CResult[16]
		
		if CResult[11] ~= Children1 or CResult[12] ~= UseElevationModuleResult or CResult[13] ~= UseMemoResult then
			local JsxResult1 = ReactCompilerRuntimeModule.jsx(ElevationOwnerScope, { owner = UseElevationModuleResult }, Children)
			local JsxResult2 = ReactCompilerRuntimeModule.jsx(SheetContextModule.Provider, { value = UseMemoResult }, JsxResult1)
			CResultEntry2 = ReactModule.createElement(ViewModule, StateLayers[2], JsxResult2)
			CResult[11] = Children1
			CResult[12] = UseElevationModuleResult
			CResult[13] = UseMemoResult
			CResult[14] = JsxResult1
			CResult[15] = JsxResult2
			CResult[16] = CResultEntry2
		end
		local OverMedia = if ChildrenHasFullBleedModuleResult then CloseAffordanceVariantModule.OverMedia else CloseAffordanceVariantModule.Utility
		local _UDim2_1 = UDim2.new(1, -UseTokensModuleResult1.Margin.Small, 0, UseTokensModuleResult1.Margin.Small)
		local CResultEntry31 = CResult[18]
		
		if CResult[17] ~= true then
			CResultEntry31 = UseBindingResult1.map(UseBindingResult1, StateLayers[3])
			CResult[17] = true
			CResult[18] = CResultEntry31
		end
		local Text2 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--close-affordance"
		local JsxResult = CResult[24]
		
		if CResult[19] ~= UseStateResult or CResult[20] ~= UseResult or CResult[21] ~= OverMedia or (CResult[22] ~= _UDim2_1 or CResult[23] ~= Text2) then
			JsxResult = ReactCompilerRuntimeModule.jsx(CloseAffordanceModule, {
				onActivated = OnActivated,
				ref = UseRefResult1,
				NextSelectionDown = ContentStartRef,
				variant = OverMedia,
				Position = _UDim2_1,
				AnchorPoint = Vector2.new(1, 0),
				Visible = CResultEntry31,
				testId = Text2
			})
			CResult[19] = UseStateResult
			CResult[20] = UseResult
			CResult[21] = OverMedia
			CResult[22] = _UDim2_1
			CResult[23] = Text2
			CResult[24] = JsxResult
		end
		local TestId1 = WithDefaultsModuleResult.testId
		local JsxResult3 = CResult[33]
		
		if CResult[25] ~= Ref or CResult[26] ~= TestId1 or (CResult[27] ~= _UDim2 or CResult[28] ~= MapResult or CResult[29] ~= Padding or CResult[30] ~= CResultEntry3 or (CResult[31] ~= CResultEntry2 or CResult[32] ~= JsxResult)) then
			JsxResult3 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				ClipsDescendants = true,
				ZIndex = 3,
				Size = _UDim2,
				Position = MapResult,
				padding = Padding,
				stateLayer = StateLayer1,
				onActivated = DashModule.noop,
				ref = Ref,
				selection = TypesModule.nonSelectable,
				selectionGroup = TypesModule.isolatedSelectionGroup,
				tag = CResultEntry3,
				testId = TestId
			}, { Content = CResultEntry2, CloseAffordance = JsxResult })
			CResult[25] = Ref
			CResult[26] = TestId1
			CResult[27] = _UDim2
			CResult[28] = MapResult
			CResult[29] = Padding
			CResult[30] = CResultEntry3
			CResult[31] = CResultEntry2
			CResult[32] = JsxResult
			CResult[33] = JsxResult3
		end
		local Size: UDim2 = _UDim2 + UDim2.fromOffset(SHADOWSIZE * 2, SHADOWSIZE * 2)
		local MapResult1 = MapResult.map(MapResult, StateLayers[4])
		local _Rect = Rect.new(SHADOWSIZE, SHADOWSIZE, SHADOWSIZE + 1, SHADOWSIZE + 1)
		local StateLayer2 = StateLayers[5]
		
		if StateLayer2 == false then
			StateLayer2 = { scale = 2, center = _Rect }
			StateLayers[5] = StateLayer2
		end
		local Black10 = UseTokensModuleResult1.Color.Extended.Black.Black_10
		local Black10_1 = UseTokensModuleResult.Color.Extended.Black.Black_10
		local JsxResult4 = CResult[37]
		
		if CResult[34] ~= Black10_1 or CResult[35] ~= Size or CResult[36] ~= MapResult1 then
			JsxResult4 = ReactCompilerRuntimeModule.jsx(ImageModule, {
				ZIndex = 2,
				Image = SHADOWIMAGE,
				Size = Size,
				Position = MapResult1,
				slice = StateLayer2,
				imageStyle = Black10
			})
			CResult[34] = Black10_1
			CResult[35] = Size
			CResult[36] = MapResult1
			CResult[37] = JsxResult4
		end
		local Backdrop = nil
		if FlagsModule.FoundationSideSheetInternalBackdrop then
			local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--backdrop"
			local CResultEntry11 = CResult[47]
			
			if CResult[44] ~= UseAnimatedBindingResult or CResult[45] ~= UseResult or CResult[46] ~= Text then
				CResultEntry11 = ReactCompilerRuntimeModule.jsx(BackdropModule, {
					ZIndex = 1,
					transparency = UseAnimatedBindingResult,
					onActivated = OnActivated,
					testId = Text
				})
				CResult[44] = UseAnimatedBindingResult
				CResult[45] = UseResult
				CResult[46] = Text
				CResult[47] = CResultEntry11
			end
			Backdrop = CResultEntry11
		else
			local StateLayer = StateLayers[6]
			
			if StateLayer == false then
				StateLayer = { affordance = StateLayerAffordanceModule.None }
				StateLayers[6] = StateLayer
			end
			local MapFunction1 = UseAnimatedBindingResult.map
			local CResultEntry4: (number) -> any = CResult[39]
			
			if CResult[38] ~= UseTokensModuleResult then
				CResultEntry4 = function(Alpha: number)
					-- upvalues: UseTokensModuleResult1 (ref)
					return {
						Color3 = UseTokensModuleResult1.Color.Common.Backdrop.Color3,
						Transparency = math.lerp(UseTokensModuleResult1.Color.Common.Backdrop.Transparency, 1, Alpha)
					}
				end
				
				CResult[38] = UseTokensModuleResult
				CResult[39] = CResultEntry4
			end
			local MapResult2 = MapFunction1(UseAnimatedBindingResult, CResultEntry4)
			local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--backdrop"
			local CResultEntry5 = CResult[43]
			
			if CResult[40] ~= UseResult or CResult[41] ~= MapResult2 or CResult[42] ~= Text then
				CResultEntry5 = ReactCompilerRuntimeModule.jsx(ViewModule, {
					ZIndex = 1,
					Size = UDim2.fromScale(2, 2),
					Position = UDim2.fromScale(-0.5, -0.5),
					stateLayer = StateLayer,
					backgroundStyle = MapResult2,
					onActivated = OnActivated,
					testId = Text
				})
				CResult[40] = UseResult
				CResult[41] = MapResult2
				CResult[42] = Text
				CResult[43] = CResultEntry5
			end
			Backdrop = CResultEntry5
		end
		local Element = CResult[52]
		
		if CResult[48] ~= CResultEntry1 or (CResult[49] ~= JsxResult3 or CResult[50] ~= JsxResult4 or CResult[51] ~= Backdrop) then
			Element = ReactModule.createElement(ViewModule, CResultEntry1, {
				Sheet = JsxResult3,
				Shadow = JsxResult4,
				Backdrop = Backdrop
			})
			CResult[48] = CResultEntry1
			CResult[49] = JsxResult3
			CResult[50] = JsxResult4
			CResult[51] = Backdrop
			CResult[52] = Element
		end
		Portal = ReactRobloxModule.createPortal(Element, UseOverlayModuleResult)
	else
		Portal = UseOverlayModuleResult
	end
	return Portal
end

return ReactModule.memo(ReactModule.forwardRef(if FlagsModule.FoundationSideSheetInternalDrawer then DrawerSideSheet else SideSheet))