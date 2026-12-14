local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local MotionModule = require(Parent.Motion)
local UseMotionFunction = MotionModule.useMotion
local AnimatePresence = MotionModule.AnimatePresence
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local InputSizeModule = require(Foundation.Enums.InputSize)
local SpinnerModule = require(script.Parent.Spinner)
local EndAlignedIconsModule = require(script.Parent.endAlignedIcons)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local FillBehaviorModule = require(Foundation.Enums.FillBehavior)
local ControlStateModule = require(Foundation.Enums.ControlState)
local ButtonIconModule = require(script.Parent.ButtonIcon)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local ConstantsModule = require(Foundation.Constants)
local FlagsModule = require(Foundation.Utility.Flags)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local UseButtonMotionStatesModule = require(script.Parent.useButtonMotionStates)
local UseButtonVariantsModule = require(script.Parent.useButtonVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local UsePresentationContextFunction = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local config = {
	[ButtonVariantModule.Link] = {
		format = "<u>%s</u>",
		controlState = { ControlStateModule.Hover, ControlStateModule.Pressed }
	}
}

local function onProgressChange(p1: number): NumberSequence
	-- upvalues: ConstantsModule (copy)
	return NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(math.max(0, p1 - 0.0001), 0),
		NumberSequenceKeypoint.new(math.min(1, p1 + 0.0001), ConstantsModule.DISABLED_TRANSPARENCY),
		NumberSequenceKeypoint.new(1, ConstantsModule.DISABLED_TRANSPARENCY)
	})
end

local function _(p1, p2)
	return p2:map(function(p3)
		-- upvalues: p1 (copy)
		return if p1 == nil then p3 else p1 + (1 - p1) * p3
	end)
end

local config1 = {
	isDisabled = false,
	isLoading = false,
	inputDelay = 0,
	testId = "--foundation-button",
	variant = ButtonVariantModule.Standard,
	size = InputSizeModule.Medium,
	width = UDim.new(0, 0)
}
local list = {
	function(p1, p2)
		return p2:map(function(p3)
			-- upvalues: p1 (copy)
			return if p1 == nil then p3 else p1 + (1 - p1) * p3
		end)
	end,
	{},
	{},
	{ plain = true }
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config1 (copy), ReactModule (copy), ControlStateModule (copy), ReactOtterModule (copy), EndAlignedIconsModule (copy), UseTokensModule (copy), UsePresentationContextFunction (copy), UseButtonVariantsModule (copy), UseButtonMotionStatesModule (copy), ConstantsModule (copy), UseMotionFunction (copy), config (copy), list (copy), FillBehaviorModule (copy), WithCommonPropsModule (copy), FlagsModule (copy), SpinnerModule (copy), AnimatePresence (copy), ButtonIconModule (copy), ViewModule (copy), TextModule (copy), onProgressChange (copy)
	local Gui = nil
	local InputDelay = nil
	local UseStateResult = nil
	local UseStateResult2 = nil
	local Callback1 = nil
	local UseTokensModuleResult = nil
	local UseButtonVariantsModuleResult1 = nil
	local UseButtonMotionStatesModuleResult = nil
	local Callback2 = nil
	local Callback = nil
	local IsNotTextMatch = nil
	local CResult = ReactCompilerRuntimeModule.c(67)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config1)
	Gui = WithDefaultsModuleResult
	InputDelay = Gui.inputDelay
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(ControlStateModule.Initialize)
	UseStateResult, UseStateResult2 = ReactModule.useState(InputDelay > 0)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0, function()
		-- upvalues: UseStateResult2 (ref)
		UseStateResult2(false)
	end)
	Callback1 = UseAnimatedBindingResult2
	local EndAlignedIconsModuleEntry = Gui.icon and EndAlignedIconsModule[Gui.icon]
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (ref), Callback1 (ref), ReactOtterModule (upval)
		if UseStateResult == false then
			Callback1(ReactOtterModule.instant(0))
		end
	end, { UseStateResult })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (ref), UseStateResult2 (ref), InputDelay (ref), Callback1 (ref), ReactOtterModule (upval)
		if UseStateResult then
			UseStateResult2(false)
		end
		if InputDelay > 0 then
			UseStateResult2(true)
			Callback1((ReactOtterModule.ease(1, {
				duration = InputDelay,
				easingStyle = Enum.EasingStyle.Quad
			})))
		end
	end, { InputDelay })
	UseTokensModuleResult = UseTokensModule()
	local UsePresentationContextResult = UsePresentationContextFunction()
	local UseButtonVariantsModuleResult = UseButtonVariantsModule(UseTokensModuleResult, Gui.size, Gui.variant, if UsePresentationContextResult then UsePresentationContextResult.colorNamespace else nil)
	UseButtonVariantsModuleResult1 = UseButtonVariantsModuleResult
	UseButtonMotionStatesModuleResult = UseButtonMotionStatesModule(UseButtonVariantsModuleResult1.content.style.Transparency, ConstantsModule.DISABLED_TRANSPARENCY)
	local UseMotionResult, UseMotionResult2 = UseMotionFunction(UseButtonMotionStatesModuleResult.Default)
	Callback2 = UseMotionResult2
	local UseMotionResult1, UseMotionResult2_1 = UseMotionFunction(UseButtonMotionStatesModuleResult.Default)
	Callback = UseMotionResult2_1
	ReactModule.useEffect(function()
		-- upvalues: Gui (ref), Callback (ref), UseButtonMotionStatesModuleResult (ref)
		if Gui.isLoading then
			Callback(UseButtonMotionStatesModuleResult.Loading)
			
			return
		else
			Callback(UseButtonMotionStatesModuleResult.Default)
		end
	end, { Gui.isLoading })
	ReactModule.useEffect(function()
		-- upvalues: Gui (ref), Callback2 (ref), UseButtonMotionStatesModuleResult (ref)
		if Gui.isDisabled then
			Callback2(UseButtonMotionStatesModuleResult.Disabled)
			
			return
		else
			Callback2(UseButtonMotionStatesModuleResult.Default)
		end
	end, { Gui.isDisabled })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseButtonVariantsModuleResult1 (ref), UseTokensModuleResult (ref)
		return {
			radius = UDim.new(0, UseButtonVariantsModuleResult1.container.radius),
			offset = UseTokensModuleResult.Size.Size_200,
			borderWidth = UseTokensModuleResult.Stroke.Thicker
		}
	end, {
		UseTokensModuleResult,
		UseButtonVariantsModuleResult1.container.radius
	})
	IsNotTextMatch = Gui.text and Gui.text ~= ""
	local UseResult = ReactModule.useCallback(function(Value)
		-- upvalues: config (upval), Gui (ref), IsNotTextMatch (ref)
		local Entry = config[Gui.variant]
		
		return if IsNotTextMatch and Entry and table.find(Entry.controlState, Value) then Entry.format:format(Gui.text) else Gui.text
	end, { Gui.text, Gui.variant, IsNotTextMatch })
	local IsOffsetMatch: boolean = Gui.width.Scale == 0 and Gui.width.Offset == 0
	local X = if IsOffsetMatch then Enum.AutomaticSize.X else nil
	local _UDim = UDim.new(0, UseButtonVariantsModuleResult1.container.radius)
	local BackgroundStyle = nil
	
	if UseButtonVariantsModuleResult1.container.style then
		local Transparency1 = UseMotionResult.transparency
		local CResultEntry3 = CResult[3]
		
		if CResult[1] ~= UseButtonVariantsModuleResult or CResult[2] ~= Transparency1 then
			local v1 = list[1](UseButtonVariantsModuleResult1.container.style.Transparency, UseMotionResult.transparency)
			local MapFunction1 = v1.map
			local CResultEntry4: (any) -> any = CResult[5]
			
			if CResult[4] ~= UseButtonVariantsModuleResult then
				CResultEntry4 = function(Transparency)
					-- upvalues: UseButtonVariantsModuleResult1 (ref)
					return {
						Color3 = UseButtonVariantsModuleResult1.container.style.Color3,
						Transparency = Transparency
					}
				end
				
				CResult[4] = UseButtonVariantsModuleResult
				CResult[5] = CResultEntry4
			end
			CResultEntry3 = MapFunction1(v1, CResultEntry4)
			CResult[1] = UseButtonVariantsModuleResult
			CResult[2] = Transparency1
			CResult[3] = CResultEntry3
		end
		BackgroundStyle = CResultEntry3
	else
		BackgroundStyle = nil
	end
	local FlexItem = nil
	if Gui.fillBehavior then
		local Fill = if Gui.fillBehavior == FillBehaviorModule.Fill then Enum.UIFlexMode.Fill else Enum.UIFlexMode.Shrink
		local CResultEntry5 = CResult[7]
		
		if CResult[6] ~= Fill then
			CResultEntry5 = { FlexMode = Fill }
			CResult[6] = Fill
			CResult[7] = CResultEntry5
		end
		FlexItem = CResultEntry5
	else
		FlexItem = nil
	end
	local Stroke = nil
	if UseButtonVariantsModuleResult1.container.stroke then
		local Color = UseButtonVariantsModuleResult1.container.stroke.Color
		local Transparency2 = UseButtonVariantsModuleResult.container.stroke.Transparency
		local Transparency3 = UseMotionResult.transparency
		local CResultEntry6 = CResult[10]
		
		if CResult[8] ~= Transparency2 or CResult[9] ~= Transparency3 then
			CResultEntry6 = list[1](UseButtonVariantsModuleResult1.container.stroke.Transparency, UseMotionResult.transparency)
			CResult[8] = Transparency2
			CResult[9] = Transparency3
			CResult[10] = CResultEntry6
		end
		local Color1 = UseButtonVariantsModuleResult.container.stroke.Color
		local CResultEntry7 = CResult[13]
		
		if CResult[11] ~= Color1 or CResult[12] ~= CResultEntry6 then
			CResultEntry7 = { Color = Color, Transparency = CResultEntry6 }
			CResult[11] = Color1
			CResult[12] = CResultEntry6
			CResult[13] = CResultEntry7
		end
		Stroke = CResultEntry7
	else
		Stroke = nil
	end
	local _UDim2 = UDim2.new(if Gui.fillBehavior == FillBehaviorModule.Fill then 1 else Gui.width.Scale, if Gui.fillBehavior == FillBehaviorModule.Fill then 0 else Gui.width.Offset, 0, UseButtonVariantsModuleResult1.container.height)
	local Selectable = not Gui.isDisabled and Gui.Selectable
	local NextSelectionUp = Gui.NextSelectionUp
	local NextSelectionDown = Gui.NextSelectionDown
	local NextSelectionLeft = Gui.NextSelectionLeft
	local NextSelectionRight = Gui.NextSelectionRight
	local NextSelectionDown1 = WithDefaultsModuleResult.NextSelectionDown
	local NextSelectionLeft1 = WithDefaultsModuleResult.NextSelectionLeft
	local NextSelectionRight1 = WithDefaultsModuleResult.NextSelectionRight
	local NextSelectionUp1 = WithDefaultsModuleResult.NextSelectionUp
	local Selection = CResult[19]
	
	if CResult[14] ~= NextSelectionDown1 or CResult[15] ~= NextSelectionLeft1 or CResult[16] ~= NextSelectionRight1 or CResult[17] ~= NextSelectionUp1 or CResult[18] ~= Selectable then
		Selection = {
			Selectable = Selectable,
			NextSelectionUp = NextSelectionUp,
			NextSelectionDown = NextSelectionDown,
			NextSelectionLeft = NextSelectionLeft,
			NextSelectionRight = NextSelectionRight
		}
		CResult[14] = NextSelectionDown1
		CResult[15] = NextSelectionLeft1
		CResult[16] = NextSelectionRight1
		CResult[17] = NextSelectionUp1
		CResult[18] = Selectable
		CResult[19] = Selection
	end
	local WithCommonPropsModuleResult = WithCommonPropsModule(Gui, {
		AutomaticSize = X,
		cornerRadius = _UDim,
		backgroundStyle = BackgroundStyle,
		flexItem = FlexItem,
		stroke = Stroke,
		Size = _UDim2,
		selection = Selection,
		cursor = UseMemoResult,
		onActivated = Gui.onActivated,
		onStateChanged = UseBindingResult2,
		isDisabled = Gui.isDisabled or Gui.isLoading or UseStateResult,
		stateLayer = UseButtonVariantsModuleResult1.container.stateLayer,
		tag = UseButtonVariantsModuleResult1.container.tag,
		ref = Ref
	})
	local Loading = nil
	
	if Gui.isLoading then
		local SizeDelta = UseButtonVariantsModuleResult1.icon.size - (if FlagsModule.FoundationUsePath2DSpinner then UDim2.fromOffset(UseTokensModuleResult.Padding.XSmall, UseTokensModuleResult.Padding.XSmall) else UDim2.fromOffset(0, 0))
		local Transparency4 = UseMotionResult.transparency
		local CResultEntry8 = CResult[22]
		
		if CResult[20] ~= UseButtonVariantsModuleResult or CResult[21] ~= Transparency4 then
			local MapFunction2 = Transparency4.map
			local CResultEntry1: (any) -> any = CResult[24]
			
			if CResult[23] ~= UseButtonVariantsModuleResult then
				CResultEntry1 = function(Transparency)
					-- upvalues: UseButtonVariantsModuleResult1 (ref)
					return {
						Color3 = UseButtonVariantsModuleResult1.content.style.Color3,
						Transparency = Transparency
					}
				end
				
				CResult[23] = UseButtonVariantsModuleResult
				CResult[24] = CResultEntry1
			end
			CResultEntry8 = MapFunction2(Transparency4, CResultEntry1)
			CResult[20] = UseButtonVariantsModuleResult
			CResult[21] = Transparency4
			CResult[22] = CResultEntry8
		end
		local Text = ("" .. tostring(Gui.testId)) .. "--spinner"
		local _ = CResult[28]
		local _ = CResult[29]
		local CResultEntry2 = CResult[30]
		
		if CResult[25] ~= SizeDelta or CResult[26] ~= CResultEntry8 or CResult[27] ~= Text then
			local JsxResult = ReactCompilerRuntimeModule.jsx(SpinnerModule, { Size = SizeDelta, style = CResultEntry8, testId = Text })
			local Element = ReactModule.createElement(AnimatePresence, list[3], { Spinner = JsxResult })
			CResultEntry2 = ReactCompilerRuntimeModule.els("Folder", list[2], { PresenceWrapper = Element }, list[4])
			CResult[25] = SizeDelta
			CResult[26] = CResultEntry8
			CResult[27] = Text
			CResult[28] = JsxResult
			CResult[29] = Element
			CResult[30] = CResultEntry2
		end
		Loading = CResultEntry2
	else
		Loading = nil
	end
	local IconWrapper = nil
	if Gui.icon then
		local Size = if Gui.icon then UseButtonVariantsModuleResult1.icon.size else nil
		local LayoutOrder = if Gui.icon then if EndAlignedIconsModuleEntry then 3 else 1 else nil
		local Text = if Gui.icon then ("" .. tostring(Gui.testId)) .. "--icon-wrapper" else nil
		local Icon = Gui.icon
		local IsLoading = Gui.isLoading
		local Variant = Gui.variant
		local Size1 = Gui.size
		local Transparency5 = UseMotionResult.transparency
		local TextTransparency1 = UseMotionResult1.textTransparency
		local TestId = Gui.testId
		local Icon1 = WithDefaultsModuleResult.icon
		local IsLoading1 = WithDefaultsModuleResult.isLoading
		local Size2 = WithDefaultsModuleResult.size
		local TestId1 = WithDefaultsModuleResult.testId
		local Variant1 = WithDefaultsModuleResult.variant
		local _ = CResult[41]
		local JsxResult1 = CResult[42]
		
		if CResult[31] ~= Icon1 or (CResult[32] ~= IsLoading1 or CResult[33] ~= Size2 or CResult[34] ~= TestId1 or CResult[35] ~= Variant1 or CResult[36] ~= Transparency5 or CResult[37] ~= TextTransparency1 or CResult[38] ~= Size or CResult[39] ~= LayoutOrder or CResult[40] ~= Text) then
			local JsxResult = ReactCompilerRuntimeModule.jsx(ButtonIconModule, {
				icon = Icon,
				isLoading = IsLoading,
				variant = Variant,
				size = Size1,
				disabledTransparencyBinding = Transparency5,
				textTransparencyBinding = TextTransparency1,
				testId = TestId
			})
			JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, { Size = Size, LayoutOrder = LayoutOrder, testId = Text }, { Icon = JsxResult })
			CResult[31] = Icon1
			CResult[32] = IsLoading1
			CResult[33] = Size2
			CResult[34] = TestId1
			CResult[35] = Variant1
			CResult[36] = Transparency5
			CResult[37] = TextTransparency1
			CResult[38] = Size
			CResult[39] = LayoutOrder
			CResult[40] = Text
			CResult[41] = JsxResult
			CResult[42] = JsxResult1
		end
		IconWrapper = JsxResult1
	else
		IconWrapper = nil
	end
	local Text = nil
	if IsNotTextMatch then
		local CResultEntry11 = CResult[44]
		
		if CResult[43] ~= UseResult then
			CResultEntry11 = UseBindingResult.map(UseBindingResult, UseResult)
			CResult[43] = UseResult
			CResult[44] = CResultEntry11
		end
		local HasEntry = config[Gui.variant] ~= nil
		local Tag = UseButtonVariantsModuleResult1.text.tag
		local Transparency6 = UseMotionResult.transparency
		local TextTransparency2 = UseMotionResult1.textTransparency
		local MapResult = CResult[48]
		
		if CResult[45] ~= UseButtonVariantsModuleResult or CResult[46] ~= Transparency6 or CResult[47] ~= TextTransparency2 then
			local Transparency = UseMotionResult.transparency
			local TextTransparency = UseMotionResult1.textTransparency
			local CResultEntry = CResult[51]
			
			if CResult[49] ~= Transparency or CResult[50] ~= TextTransparency then
				CResultEntry = { Transparency, TextTransparency }
				CResult[49] = Transparency
				CResult[50] = TextTransparency
				CResult[51] = CResultEntry
			end
			local JoinBindingsResult = ReactModule.joinBindings(CResultEntry)
			local MapFunction = JoinBindingsResult.map
			local v2: (any) -> any = CResult[53]
			
			if CResult[52] ~= UseButtonVariantsModuleResult then
				v2 = function(Entry)
					-- upvalues: UseButtonVariantsModuleResult1 (ref)
					return {
						Color3 = UseButtonVariantsModuleResult1.content.style.Color3,
						Transparency = Entry[2] + Entry[1]
					}
				end
				
				CResult[52] = UseButtonVariantsModuleResult
				CResult[53] = v2
			end
			MapResult = MapFunction(JoinBindingsResult, v2)
			CResult[45] = UseButtonVariantsModuleResult
			CResult[46] = Transparency6
			CResult[47] = TextTransparency2
			CResult[48] = MapResult
		end
		local Text1 = ("" .. tostring(Gui.testId)) .. "--text"
		local Tag1 = UseButtonVariantsModuleResult.text.tag
		local CResultEntry12 = CResult[59]
		
		if CResult[54] ~= Tag1 or CResult[55] ~= CResultEntry11 or CResult[56] ~= HasEntry or CResult[57] ~= MapResult or CResult[58] ~= Text1 then
			CResultEntry12 = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 2,
				Text = CResultEntry11,
				RichText = HasEntry,
				tag = Tag,
				textStyle = MapResult,
				testId = Text1
			})
			CResult[54] = Tag1
			CResult[55] = CResultEntry11
			CResult[56] = HasEntry
			CResult[57] = MapResult
			CResult[58] = Text1
			CResult[59] = CResultEntry12
		end
		Text = CResultEntry12
	else
		Text = nil
	end
	local Gradient = nil
	if UseStateResult then
		local MapResult1 = UseAnimatedBindingResult.map(UseAnimatedBindingResult, onProgressChange)
		local CResultEntry9 = CResult[61]
		
		if CResult[60] ~= MapResult1 then
			CResultEntry9 = ReactCompilerRuntimeModule.el("UIGradient", { Transparency = MapResult1 }, nil, ReactCompilerRuntimeModule.PK)
			CResult[60] = MapResult1
			CResult[61] = CResultEntry9
		end
		Gradient = CResultEntry9
	else
		Gradient = nil
	end
	local CResultEntry10 = CResult[67]
	
	if CResult[62] ~= WithCommonPropsModuleResult or CResult[63] ~= Loading or CResult[64] ~= IconWrapper or CResult[65] ~= Text or CResult[66] ~= Gradient then
		CResultEntry10 = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, {
			Loading = Loading,
			IconWrapper = IconWrapper,
			Text = Text,
			Gradient = Gradient
		})
		CResult[62] = WithCommonPropsModuleResult
		CResult[63] = Loading
		CResult[64] = IconWrapper
		CResult[65] = Text
		CResult[66] = Gradient
		CResult[67] = CResultEntry10
	end
	return CResultEntry10
end))