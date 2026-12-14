local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local ReactUtilsModule = require(Parent.ReactUtils)
local Components = Foundation.Components
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local InputSizeModule = require(Foundation.Enums.InputSize)
local _ = require(Foundation.Enums.InputLabelSize)
local InputVariantModule = require(Foundation.Enums.InputVariant)
local NumberInputControlsVariantModule = require(Foundation.Enums.NumberInputControlsVariant)
local ScrubBehaviorModule = require(Foundation.Enums.ScrubBehavior)
local OnChangeCallbackReasonModule = require(Foundation.Enums.OnChangeCallbackReason)
local FlagsModule = require(Foundation.Utility.Flags)
local IconModule = require(Components.Icon)
local InputFieldModule = require(Components.InputField)
local InternalTextInputModule = require(Components.InternalTextInput)
local TextModule = require(Components.Text)
local _ = require(Components.Types)
local ViewModule = require(Components.View)
local GetBindableValueModule = require(Foundation.Utility.getBindableValue)
local GetInputTextSizeModule = require(Foundation.Utility.getInputTextSize)
local GetMultiLineTextHeightModule = require(Foundation.Utility.getMultiLineTextHeight)
local IsBuilderIconModule = require(Foundation.Utility.isBuilderIcon)
local JoinBindablesModule = require(Foundation.Utility.joinBindables)
local MapBindableModule = require(Foundation.Utility.mapBindable)
local UseIconSizeModule = require(Foundation.Utility.useIconSize)
local UseTextInputVariantsModule = require(Components.TextInput.useTextInputVariants)
local UseTextSizeModule = require(Foundation.Utility.useTextSize)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local NumberInputControlsModule = require(script.Parent.NumberInputControls)
local UseNumberInputVariantsModule = require(script.Parent.useNumberInputVariants)
local ConstantsModule = require(Foundation.Constants)
local CalculateNumberInputValueFromPositionsModule = require(script.Parent.calculateNumberInputValueFromPositions)
local _ = require(Foundation.Enums.InputFocusBehavior)

local function _(p1, p2): number
	local v1 = 10 ^ (p2 or 0)
	
	return math.floor(p1 * v1 + 0.5) / v1
end

local config = {
	[ScrubBehaviorModule.On] = 1,
	[ScrubBehaviorModule.Off] = 0
}
local config1 = {
	minimum = -1e999,
	maximum = 1e999,
	step = 1,
	precision = 3,
	value = 0,
	isScrubbable = false,
	hasControls = false,
	testId = "--foundation-number-input",
	variant = InputVariantModule.Standard,
	size = InputSizeModule.Large,
	formatAsString = function(p1): string
		return (tostring(p1))
	end,
	scrubBehavior = ScrubBehaviorModule.Off
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config1 (copy), UseTokensModule (copy), UseTextInputVariantsModule (copy), UseNumberInputVariantsModule (copy), ReactModule (copy), ReactUtilsModule (copy), ScrubBehaviorModule (copy), config (copy), MapBindableModule (copy), GetBindableValueModule (copy), InputSizeModule (copy), UseTextSizeModule (copy), UseIconSizeModule (copy), IsBuilderIconModule (copy), GetMultiLineTextHeightModule (copy), ConstantsModule (copy), FlagsModule (copy), OnChangeCallbackReasonModule (copy), NumberInputControlsVariantModule (copy), NumberInputControlsModule (copy), CalculateNumberInputValueFromPositionsModule (copy), ReactIsModule (copy), GetInputTextSizeModule (copy), InternalTextInputModule (copy), JoinBindablesModule (copy), ViewModule (copy), IconModule (copy), TextModule (copy), WithCommonPropsModule (copy), InputFieldModule (copy)
	local Gui = nil
	local UseTokensModuleResult1 = nil
	local UseTextInputVariantsModuleResult1 = nil
	local Controls = nil
	local UseRefResult = nil
	local UseRefResult1 = nil
	local UseRefResult2 = nil
	local Callback2 = nil
	local Callback1 = nil
	local HasError1 = nil
	local IsNotOnMatch1 = nil
	local Entry = nil
	local UseResult1 = nil
	local UseResult2 = nil
	local UseMemoResult = nil
	local UseMemoResult1 = nil
	local UseMemoResult2 = nil
	local UseMemoResult3 = nil
	local Callback = nil
	local UseBindingResult = nil
	local UseBindingResult2 = nil
	local Offset = nil
	local FontStyle = nil
	local FontSize = nil
	local IsNotPrefixMatch = nil
	local Vector = nil
	local Offset1 = nil
	local Offset2 = nil
	local Small1 = nil
	local Small2 = nil
	local UseMemoResult5 = nil
	local Padding = nil
	local Width1 = nil
	local OnFocus = nil
	local UseResult5 = nil
	local OnFocusLost = nil
	local OnChanged = nil
	local IsNotControlsVariantMatch1 = nil
	local JsxResult1 = nil
	local UseMemoResult8 = nil
	local UseResult11 = nil
	local UseResult13 = nil
	local UseResult15 = nil
	local v1 = nil
	local Transparency1 = nil
	local Transparency2 = nil
	local IsMagnitudeBelow1 = nil
	local UseMemoResult10 = nil
	local UseMemoResult9 = nil
	local CResult = ReactCompilerRuntimeModule.c(30)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config1)
	Gui = WithDefaultsModuleResult
	local UseTokensModuleResult = UseTokensModule()
	UseTokensModuleResult1 = UseTokensModuleResult
	local UseTextInputVariantsModuleResult = UseTextInputVariantsModule(UseTokensModuleResult1, Gui.size, Gui.variant)
	UseTextInputVariantsModuleResult1 = UseTextInputVariantsModuleResult
	Controls = UseNumberInputVariantsModule(UseTokensModuleResult1, Gui.size).controls
	UseRefResult = ReactModule.useRef(nil)
	local UseComposedRefResult = ReactUtilsModule.useComposedRef(UseRefResult, Gui.textBoxRef)
	UseRefResult1 = ReactModule.useRef(nil)
	UseRefResult2 = ReactModule.useRef(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (ref)
		return if UseRefResult.current then UseRefResult.current.getIsFocused() else false
	end, {})
	Callback2 = UseResult
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	Callback1 = UseStateResult2
	local HasError = Gui.hasError or UseStateResult
	HasError1 = HasError
	local ControlsVariant = Gui.controlsVariant
	local On = if Gui.isScrubbable then ScrubBehaviorModule.On else Gui.scrubBehavior
	local IsNotOnMatch: boolean = On and On ~= ScrubBehaviorModule.Off
	IsNotOnMatch1 = IsNotOnMatch
	Entry = config[On]
	UseResult1 = ReactModule.useCallback(function(Value: number): number
		-- upvalues: Gui (ref)
		return (math.clamp(Value, Gui.minimum, Gui.maximum))
	end, { Gui.minimum, Gui.maximum })
	UseResult2 = ReactModule.useCallback(function(p2, Callback)
		-- upvalues: Gui (ref)
		return Callback(p2 / Gui.step) * Gui.step
	end, { Gui.step })
	UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: MapBindableModule (upval), Gui (ref), UseResult2 (ref), UseResult1 (ref)
		return MapBindableModule(Gui.value, function(p2)
			-- upvalues: Gui (upval), UseResult2 (upval), UseResult1 (upval)
			local v2 = 10 ^ (Gui.precision or 0)
			local FlooredRatio = math.floor(p2 * v2 + 0.5) / v2
			local v3 = 10 ^ (Gui.precision or 0)
			local FlooredRatio1 = math.floor((p2 + Gui.step) * v3 + 0.5) / v3
			local v4 = 10 ^ (Gui.precision or 0)
			local FlooredRatio2 = math.floor(UseResult2(p2, math.ceil) * v4 + 0.5) / v4
			
			if FlooredRatio ~= FlooredRatio2 then
				FlooredRatio1 = FlooredRatio2
			end
			return UseResult1(FlooredRatio1)
		end)
	end, {
		Gui.value,
		Gui.step,
		Gui.precision,
		UseResult1,
		UseResult2
	})
	UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: MapBindableModule (upval), Gui (ref), UseResult2 (ref), UseResult1 (ref)
		return MapBindableModule(Gui.value, function(p2)
			-- upvalues: Gui (upval), UseResult2 (upval), UseResult1 (upval)
			local v2 = 10 ^ (Gui.precision or 0)
			local FlooredRatio = math.floor(p2 * v2 + 0.5) / v2
			local v3 = 10 ^ (Gui.precision or 0)
			local FlooredRatio1 = math.floor((p2 - Gui.step) * v3 + 0.5) / v3
			local v4 = 10 ^ (Gui.precision or 0)
			local FlooredRatio2 = math.floor(UseResult2(p2, math.floor) * v4 + 0.5) / v4
			
			if FlooredRatio ~= FlooredRatio2 then
				FlooredRatio1 = FlooredRatio2
			end
			return UseResult1(FlooredRatio1)
		end)
	end, {
		Gui.value,
		Gui.step,
		Gui.precision,
		UseResult1,
		UseResult2
	})
	UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: MapBindableModule (upval), Gui (ref)
		return MapBindableModule(Gui.value, function(Maximum)
			-- upvalues: Gui (upval)
			return Gui.isDisabled or Maximum == Gui.maximum
		end)
	end, { Gui.isDisabled, Gui.value, Gui.maximum })
	UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: MapBindableModule (upval), Gui (ref)
		return MapBindableModule(Gui.value, function(Minimum)
			-- upvalues: Gui (upval)
			return Gui.isDisabled or Minimum == Gui.minimum
		end)
	end, { Gui.isDisabled, Gui.value, Gui.minimum })
	local UseResult3 = ReactModule.useCallback(function(Value: number): number
		-- upvalues: Gui (ref)
		local v2 = 10 ^ (Gui.precision or 0)
		
		return math.floor(math.clamp(Value, Gui.minimum, Gui.maximum) * v2 + 0.5) / v2
	end, { Gui.minimum, Gui.maximum, Gui.precision })
	Callback = UseResult3
	UseBindingResult, UseBindingResult2 = ReactModule.useBinding(Gui.formatAsString(Callback(GetBindableValueModule(Gui.value))))
	local SmallDelta = if Gui.size == InputSizeModule.XSmall then UseTokensModuleResult1.Gap.Small - UseTokensModuleResult1.Gap.XSmall / 2 else UseTokensModuleResult1.Gap.Small
	Offset = SmallDelta
	FontStyle = UseTextInputVariantsModuleResult1.textBox.fontStyle
	FontSize = FontStyle.FontSize
	local IsNotPrefixMatch1: boolean = Gui.prefix and Gui.prefix ~= ""
	local IsNotPrefixMatch11: boolean = if IsNotPrefixMatch1 then IsNotPrefixMatch1 else Gui.suffix and Gui.suffix ~= ""
	IsNotPrefixMatch = IsNotPrefixMatch11
	local UseTextSizeModuleResult = UseTextSizeModule(if Gui.prefix then Gui.prefix .. " " else nil, (ReactModule.useMemo(function()
		-- upvalues: FontStyle (ref), FontSize (ref)
		return {
			Font = FontStyle.Font,
			FontSize = math.floor(FontSize),
			LineHeight = FontStyle.LineHeight
		}
	end, { FontStyle, FontSize })))
	Vector = UseTextSizeModuleResult
	local UseIconSizeModuleResult = UseIconSizeModule(UseTextInputVariantsModuleResult1.icon.size, IsBuilderIconModule(Gui.leadingIcon))
	local UseIconSizeModuleResult1 = UseIconSizeModule(UseTextInputVariantsModuleResult1.icon.size, IsBuilderIconModule(Gui.trailingIcon))
	Offset1 = if Gui.leadingIcon then UseIconSizeModuleResult.X.Offset else 0
	Offset2 = if Gui.trailingIcon then UseIconSizeModuleResult1.X.Offset else 0
	local Small = if Gui.size == InputSizeModule.XSmall then UseTokensModuleResult1.Gap.Small elseif Gui.size == InputSizeModule.Small then UseTokensModuleResult1.Gap.Medium else UseTokensModuleResult1.Gap.Large
	Small1 = if Gui.leadingIcon then Small else 0
	Small2 = if Gui.trailingIcon then Small else 0
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: UseTextInputVariantsModuleResult1 (ref), Offset1 (ref), Small1 (ref), Offset2 (ref), Small2 (ref)
		return {
			left = UDim.new(0, UseTextInputVariantsModuleResult1.container.horizontalPadding.Offset + Offset1 + Small1),
			right = UDim.new(0, UseTextInputVariantsModuleResult1.container.horizontalPadding.Offset + Offset2 + Small2)
		}
	end, {
		UseTextInputVariantsModuleResult1.container.horizontalPadding,
		Small1,
		Small2,
		Offset1,
		Offset2
	})
	UseMemoResult5 = UseMemoResult4
	local UseMemoResult6 = ReactModule.useMemo(function()
		-- upvalues: GetMultiLineTextHeightModule (upval), FontSize (ref), FontStyle (ref), UseTextInputVariantsModuleResult1 (ref)
		local RoundedRatio = math.round((UseTextInputVariantsModuleResult1.container.minHeight - 2 - GetMultiLineTextHeightModule(FontSize, 1, FontStyle.LineHeight)) * 2) / 2
		
		return {
			top = UDim.new(0, math.floor(RoundedRatio / 2) + 1),
			bottom = UDim.new(0, math.ceil(RoundedRatio / 2) + 1),
			left = UDim.new(),
			right = UDim.new()
		}
	end, {
		UseTextInputVariantsModuleResult1.container.minHeight,
		FontStyle,
		FontSize
	})
	Padding = UseMemoResult6
	local Width = if Gui.width then Gui.width else UDim.new(0, ConstantsModule.DEFAULT_NUMBER_INPUT_WIDTH)
	Width1 = Width
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: FlagsModule (upval), UseBindingResult2 (ref), Callback (ref), GetBindableValueModule (upval), Gui (ref)
		if FlagsModule.FoundationNumberInputBetterFormatting then
			UseBindingResult2((tostring(Callback(GetBindableValueModule(Gui.value)))))
		else
			UseBindingResult2((tostring(GetBindableValueModule(Gui.value))))
		end
		if Gui.onFocusGained then
			Gui.onFocusGained()
		end
	end, { Gui.onFocusGained, Gui.value, Callback })
	OnFocus = UseResult4
	UseResult5 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: Callback (ref), UseBindingResult2 (ref), Callback2 (ref), Gui (ref)
		local CallbackResult = Callback(p2)
		UseBindingResult2(if Callback2() then tostring(CallbackResult) else Gui.formatAsString(CallbackResult))
		Gui.onChanged(CallbackResult, p3)
	end, { Gui.onChanged, Gui.formatAsString, Callback, Callback2 })
	local UseResult6 = ReactModule.useCallback(function(p2)
		-- upvalues: Callback1 (ref), UseResult5 (ref), GetBindableValueModule (upval), Gui (ref), OnChangeCallbackReasonModule (upval)
		Callback1(false)
		UseResult5(GetBindableValueModule(Gui.value), OnChangeCallbackReasonModule.FocusLost)
		
		if Gui.onFocusLost then
			Gui.onFocusLost(p2)
		end
	end, { UseResult5, Gui.onFocusLost, Gui.value, Callback })
	OnFocusLost = UseResult6
	local UseResult7 = ReactModule.useCallback(function(p2)
		-- upvalues: UseBindingResult2 (ref), Callback2 (ref), Gui (ref), Callback1 (ref), OnChangeCallbackReasonModule (upval)
		UseBindingResult2(p2)
		
		if not Callback2() then return end
		local Number: number? = tonumber(p2)
		
		if Gui.onTextChanged ~= nil then
			Gui.onTextChanged(p2)
		elseif Number == nil then
			Callback1(true)
			
			return
		end
		if Number ~= nil then
			Callback1(false)
			Gui.onChanged(Number, OnChangeCallbackReasonModule.Keyboard)
		end
	end, { Callback2, Gui.onChanged, Gui.onTextChanged })
	OnChanged = UseResult7
	local UseResult8 = ReactModule.useCallback(function()
		-- upvalues: GetBindableValueModule (upval), UseMemoResult2 (ref), UseResult5 (ref), UseMemoResult (ref), OnChangeCallbackReasonModule (upval)
		if not GetBindableValueModule(UseMemoResult2) then
			UseResult5(GetBindableValueModule(UseMemoResult), OnChangeCallbackReasonModule.Activate)
			
			return
		end
	end, { UseMemoResult2, UseMemoResult, UseResult5 })
	local UseResult9 = ReactModule.useCallback(function()
		-- upvalues: GetBindableValueModule (upval), UseMemoResult3 (ref), UseResult5 (ref), UseMemoResult1 (ref), OnChangeCallbackReasonModule (upval)
		if not GetBindableValueModule(UseMemoResult3) then
			UseResult5(GetBindableValueModule(UseMemoResult1), OnChangeCallbackReasonModule.Activate)
			
			return
		end
	end, { UseMemoResult3, UseMemoResult1, UseResult5 })
	local IsNotControlsVariantMatch: boolean = Gui.hasControls and ControlsVariant ~= NumberInputControlsVariantModule.None and ControlsVariant ~= NumberInputControlsVariantModule.Stacked
	IsNotControlsVariantMatch1 = IsNotControlsVariantMatch
	local JsxResult = if IsNotControlsVariantMatch1 then ReactCompilerRuntimeModule.jsx(NumberInputControlsModule, {
		variant = Gui.variant,
		size = Gui.size,
		increment = { isDisabled = UseMemoResult2, onClick = UseResult8 },
		decrement = { isDisabled = UseMemoResult3, onClick = UseResult9 },
		testId = Gui.testId
	}) else nil
	JsxResult1 = JsxResult
	local UseMemoResult7 = ReactModule.useMemo(function(): UDim
		-- upvalues: IsNotControlsVariantMatch1 (ref), Controls (ref), Offset (ref)
		return if IsNotControlsVariantMatch1 then UDim.new(0, Controls.width + Offset) else UDim.new()
	end, {
		UseTokensModuleResult1,
		ControlsVariant,
		[3] = UseTokensModuleResult1.Gap.XSmall,
		[4] = Controls,
		[5] = Offset,
		[6] = IsNotControlsVariantMatch1
	})
	UseMemoResult8 = UseMemoResult7
	local UseResult10 = ReactModule.useCallback(function(_, p2)
		-- upvalues: Gui (ref), UseRefResult2 (ref), UseRefResult1 (ref), GetBindableValueModule (upval)
		local Value = Gui.value
		UseRefResult2.current = false
		
		if Value then
			UseRefResult1.current = { position = p2.X, value = GetBindableValueModule(Value) }
		end
	end, { Gui.value })
	UseResult11 = UseResult10
	local UseResult12 = ReactModule.useCallback(function(_, p2)
		-- upvalues: UseRefResult1 (ref), FlagsModule (upval), UseRefResult2 (ref), Gui (ref), CalculateNumberInputValueFromPositionsModule (upval), Entry (ref), UseResult5 (ref), OnChangeCallbackReasonModule (upval)
		if UseRefResult1.current then
			if FlagsModule.FoundationNumberInputScrubEndedAlone then
				if not UseRefResult2.current then
					UseRefResult2.current = true
					
					if FlagsModule.FoundationNumberInputScrubCallbackProps and Gui.onScrubStarted then
						Gui.onScrubStarted()
					end
				end
			elseif FlagsModule.FoundationNumberInputScrubCallbackProps and Gui.onScrubStarted and not UseRefResult2.current then
				Gui.onScrubStarted()
				UseRefResult2.current = true
			end
			UseResult5(CalculateNumberInputValueFromPositionsModule(UseRefResult1.current.value, UseRefResult1.current.position, p2.X, Gui.step, Entry), OnChangeCallbackReasonModule.Drag)
		end
	end, {
		UseResult5,
		Gui.step,
		Callback,
		if FlagsModule.FoundationNumberInputScrubCallbackProps then Gui.onScrubStarted else nil,
		Entry
	})
	UseResult13 = UseResult12
	local UseResult14 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (ref), FlagsModule (upval), Gui (ref), UseRefResult2 (ref)
		if UseRefResult1.current then
			UseRefResult1.current = nil
			
			if FlagsModule.FoundationNumberInputScrubCallbackProps and Gui.onScrubEnded and UseRefResult2.current then
				Gui.onScrubEnded()
			end
		end
		UseRefResult2.current = false
	end, {
		if FlagsModule.FoundationNumberInputScrubCallbackProps then Gui.onScrubEnded else nil
	})
	UseResult15 = UseResult14
	v1 = nil
	Transparency1 = nil
	Transparency2 = nil
	
	if FlagsModule.FoundationFixColorOnScrubbableNumberInput then
		local FgStyle = UseTextInputVariantsModuleResult1.container.fgStyle
		local BgStyle = UseTextInputVariantsModuleResult1.container.bgStyle
		local _Color3 = BgStyle and BgStyle.Color3
		v1 = if _Color3 then BgStyle.Color3 else UseTokensModuleResult1.Color.Shift.Shift_100.Color3
		local Transparency = FgStyle and FgStyle.Transparency
		Transparency1 = if Transparency then FgStyle.Transparency else UseTokensModuleResult1.Color.None.Transparency
		local Transparency3 = BgStyle and BgStyle.Transparency
		Transparency2 = if Transparency3 then BgStyle.Transparency else UseTokensModuleResult1.Color.None.Transparency
	else
		Transparency1 = UseTokensModuleResult1.Color.Shift.Shift_300.Transparency
		Transparency2 = UseTokensModuleResult1.Color.Shift.Shift_100.Transparency
	end
	local IsMagnitudeBelow: boolean = math.abs(Gui.maximum) < 1e999 and math.abs(Gui.minimum) < 1e999
	IsMagnitudeBelow1 = IsMagnitudeBelow
	UseMemoResult10 = nil
	UseMemoResult9 = nil
	
	if FlagsModule.FoundationNumberInputScrubbingUsesOffset then
		UseMemoResult10 = ReactModule.useMemo(function(): NumberSequence
			-- upvalues: Transparency1 (ref), Transparency2 (ref)
			return NumberSequence.new({
				NumberSequenceKeypoint.new(0, Transparency1),
				NumberSequenceKeypoint.new(0.499, Transparency1),
				NumberSequenceKeypoint.new(0.5, Transparency2),
				NumberSequenceKeypoint.new(1, Transparency2)
			})
		end, { Transparency1, Transparency2 })
		UseMemoResult9 = ReactModule.useMemo(function()
			-- upvalues: MapBindableModule (upval), Gui (ref), IsMagnitudeBelow1 (ref), UseResult1 (ref)
			return MapBindableModule(Gui.value, function(p2): Vector2
				-- upvalues: IsMagnitudeBelow1 (upval), UseResult1 (upval), Gui (upval)
				local MinimumRatio = 0
				
				if p2 and IsMagnitudeBelow1 then
					local UseResultResult = UseResult1(p2)
					MinimumRatio = if Gui.maximum == Gui.minimum then 1 else (UseResultResult - Gui.minimum) / (Gui.maximum - Gui.minimum)
				end
				return if MinimumRatio <= 0 then Vector2.new(-1, 0) elseif MinimumRatio >= 1 then Vector2.new(1, 0) else Vector2.new(MinimumRatio - 0.5, 0)
			end)
		end, {
			Gui.value,
			UseResult1,
			Gui.maximum,
			Gui.minimum,
			IsMagnitudeBelow1
		})
	else
		UseMemoResult10 = ReactModule.useMemo(function()
			-- upvalues: MapBindableModule (upval), Gui (ref), UseResult1 (ref), Transparency2 (ref), Transparency1 (ref)
			return MapBindableModule(Gui.value, function(p2): NumberSequence
				-- upvalues: Gui (upval), UseResult1 (upval), Transparency2 (upval), Transparency1 (upval)
				local MinimumRatio = 0
				
				if p2 and Gui.maximum and Gui.minimum then
					local UseResultResult = UseResult1(p2)
					MinimumRatio = if Gui.maximum == Gui.minimum then 1 else (UseResultResult - Gui.minimum) / (Gui.maximum - Gui.minimum)
				end
				if MinimumRatio == 0 then
					return NumberSequence.new(Transparency2)
				end
				if MinimumRatio == 1 then
					return NumberSequence.new(Transparency1)
				end
				if MinimumRatio <= 0 and MinimumRatio >= 1 then
					return NumberSequence.new(Transparency2)
				end
				local List = {
					NumberSequenceKeypoint.new(0, Transparency1),
					NumberSequenceKeypoint.new(MinimumRatio, Transparency1),
					NumberSequenceKeypoint.new(math.min(MinimumRatio + 0.001, 1), Transparency2)
				}
				
				if MinimumRatio < 0.999 then
					table.insert(List, NumberSequenceKeypoint.new(1, Transparency2))
				end
				return NumberSequence.new(List)
			end)
		end, {
			Transparency1,
			Transparency2,
			[3] = Gui.value,
			[4] = UseResult1,
			[5] = Gui.maximum,
			[6] = Gui.minimum
		})
	end
	ReactModule.useEffect(function()
		-- upvalues: Callback2 (ref), ReactIsModule (upval), Gui (ref), UseBindingResult2 (ref), Callback (ref)
		if not Callback2() and not ReactIsModule.isBinding(Gui.value) then
			UseBindingResult2(Gui.formatAsString(Callback(Gui.value)))
		end
	end, { Gui.value, Gui.formatAsString, Callback, Callback2 })
	local Label = Gui.label
	local InputTextSizeModule = GetInputTextSizeModule(Gui.size)
	local IsRequired = Gui.isRequired
	local IsDisabled = Gui.isDisabled
	local Hint = Gui.hint
	local v2 = v1
	local UseMemoResult11 = UseMemoResult10
	local UseMemoResult12 = UseMemoResult9
	local Input: (any) -> any = CResult[28]
	
	if CResult[1] ~= p1.focusBehavior or CResult[2] ~= WithDefaultsModuleResult or CResult[3] ~= UseTokensModuleResult or (CResult[4] ~= UseTextInputVariantsModuleResult or CResult[5] ~= UseResult or (CResult[6] ~= HasError or CResult[7] ~= IsNotOnMatch or CResult[8] ~= UseResult3 or CResult[9] ~= SmallDelta or CResult[10] ~= IsNotPrefixMatch11 or CResult[11] ~= UseTextSizeModuleResult or CResult[12] ~= UseMemoResult4 or CResult[13] ~= UseMemoResult6 or CResult[14] ~= Width or CResult[15] ~= UseResult4 or CResult[16] ~= UseResult6 or CResult[17] ~= UseResult7 or CResult[18] ~= IsNotControlsVariantMatch or CResult[19] ~= JsxResult or (CResult[20] ~= UseMemoResult7 or CResult[21] ~= UseResult10 or (CResult[22] ~= UseResult12 or CResult[23] ~= UseResult14 or CResult[24] ~= IsMagnitudeBelow or CResult[25] ~= v2 or CResult[26] ~= UseMemoResult11 or CResult[27] ~= UseMemoResult12)))) then
		Input = function(Ref)
			-- upvalues: IsNotControlsVariantMatch1 (ref), JsxResult1 (ref), ReactModule (upval), InternalTextInputModule (upval), Gui (ref), JoinBindablesModule (upval), UseBindingResult (ref), Callback2 (ref), Callback (ref), HasError1 (ref), UseTextInputVariantsModuleResult1 (ref), Vector (ref), p1 (copy), OnChanged (ref), OnFocusLost (ref), OnFocus (ref), IsNotOnMatch1 (ref), UseResult11 (ref), UseResult13 (ref), UseResult15 (ref), FlagsModule (upval), IsMagnitudeBelow1 (ref), v1 (ref), UseMemoResult10 (ref), UseMemoResult9 (ref), UseTokensModuleResult1 (ref), ViewModule (upval), IconModule (upval), IsNotPrefixMatch (ref), TextModule (upval), UseMemoResult5 (ref), Padding (ref), Width1 (ref), UseMemoResult8 (ref), Offset (ref)
			local JsxResult1_1 = IsNotControlsVariantMatch1 and JsxResult1
			
			return ReactModule.createElement(ViewModule, {
				tag = "row align-y-center auto-y",
				Size = UDim2.new(Width1.Scale - UseMemoResult8.Scale, Width1.Offset - UseMemoResult8.Offset, 0, 0),
				layout = {
					FillDirection = Enum.FillDirection.Horizontal,
					Padding = UDim.new(0, Offset),
					SortOrder = Enum.SortOrder.LayoutOrder
				}
			}, {
				InputField = ReactModule.createElement(ViewModule, { tag = "size-full-0 auto-y" }, {
					Input = ReactModule.createElement(InternalTextInputModule, {
						inputRef = Gui.inputRef,
						text = JoinBindablesModule({ text = UseBindingResult, value = Gui.value }, function(p2)
							-- upvalues: Callback2 (upval), Gui (upval), Callback (upval)
							return if Callback2() then p2.text else Gui.formatAsString(Callback(p2.value))
						end),
						hasError = HasError1,
						variant = Gui.variant,
						size = Gui.size,
						Selectable = Gui.Selectable,
						NextSelectionUp = Gui.NextSelectionUp,
						NextSelectionDown = Gui.NextSelectionDown,
						NextSelectionLeft = Gui.NextSelectionLeft,
						NextSelectionRight = Gui.NextSelectionRight,
						horizontalPadding = {
							left = UseTextInputVariantsModuleResult1.container.horizontalPadding,
							right = UseTextInputVariantsModuleResult1.container.horizontalPadding,
							innerLeft = if Vector and Vector.X > 0 then UDim.new(0, Vector.X) else nil
						},
						focusBehavior = p1.focusBehavior,
						onChanged = OnChanged,
						onFocusLost = OnFocusLost,
						onFocus = OnFocus,
						onDragStarted = if IsNotOnMatch1 then UseResult11 else nil,
						onDrag = if IsNotOnMatch1 then UseResult13 else nil,
						onDragEnded = if IsNotOnMatch1 then UseResult15 else nil,
						onReturnPressed = Gui.onReturnPressed,
						ref = Ref,
						backgroundGradient = if FlagsModule.FoundationNumberInputScrubbingUsesOffset then if IsNotOnMatch1 and IsMagnitudeBelow1 then ReactModule.createElement("UIGradient", {
							Color = ColorSequence.new(v1),
							Transparency = UseMemoResult10,
							Offset = UseMemoResult9
						}) else nil elseif IsNotOnMatch1 and UseMemoResult10 then ReactModule.createElement("UIGradient", {
							Rotation = 0,
							Color = if FlagsModule.FoundationFixColorOnScrubbableNumberInput then ColorSequence.new(v1) else ColorSequence.new(UseTokensModuleResult1.Color.Shift.Shift_300.Color3),
							Transparency = UseMemoResult10
						}) else nil,
						trailingElement = if Gui.trailingIcon then ReactModule.createElement(ViewModule, { tag = "row align-y-center size-0-full auto-x" }, ReactModule.createElement(IconModule, {
							name = Gui.trailingIcon,
							style = UseTextInputVariantsModuleResult1.icon.style,
							size = UseTextInputVariantsModuleResult1.icon.size
						})) else nil,
						leadingElement = if Gui.leadingIcon then ReactModule.createElement(ViewModule, { tag = "row align-y-center size-0-full auto-x" }, ReactModule.createElement(IconModule, {
							name = Gui.leadingIcon,
							style = UseTextInputVariantsModuleResult1.icon.style,
							size = UseTextInputVariantsModuleResult1.icon.size
						})) else nil,
						isDisabled = Gui.isDisabled,
						LayoutOrder = if JsxResult1_1 then 0 else nil,
						testId = `{Gui.testId}--field`
					}),
					Units = if IsNotPrefixMatch then ReactModule.createElement(TextModule, {
						tag = "text-align-x-left text-align-y-center content-muted",
						RichText = true,
						ClipsDescendants = true,
						fontStyle = UseTextInputVariantsModuleResult1.textBox.fontStyle,
						Size = UDim2.new(1, -(UseMemoResult5.left.Offset + UseMemoResult5.right.Offset), 1, 0),
						Position = UDim2.fromOffset(UseMemoResult5.left.Offset, 0),
						Text = UseBindingResult:map(function(p2): string
							-- upvalues: Gui (upval)
							return `{if Gui.prefix then Gui.prefix .. " " else ""}<font transparency="1">{p2}</font>{if Gui.suffix then " " .. Gui.suffix else ""}`
						end),
						padding = Padding,
						testId = `{Gui.testId}--units`
					}) else nil
				}),
				Controls = if JsxResult1_1 then JsxResult1 else nil
			})
		end
		
		CResult[1] = p1.focusBehavior
		CResult[2] = WithDefaultsModuleResult
		CResult[3] = UseTokensModuleResult
		CResult[4] = UseTextInputVariantsModuleResult
		CResult[5] = UseResult
		CResult[6] = HasError
		CResult[7] = IsNotOnMatch
		CResult[8] = UseResult3
		CResult[9] = SmallDelta
		CResult[10] = IsNotPrefixMatch11
		CResult[11] = UseTextSizeModuleResult
		CResult[12] = UseMemoResult4
		CResult[13] = UseMemoResult6
		CResult[14] = Width
		CResult[15] = UseResult4
		CResult[16] = UseResult6
		CResult[17] = UseResult7
		CResult[18] = IsNotControlsVariantMatch
		CResult[19] = JsxResult
		CResult[20] = UseMemoResult7
		CResult[21] = UseResult10
		CResult[22] = UseResult12
		CResult[23] = UseResult14
		CResult[24] = IsMagnitudeBelow
		CResult[25] = v2
		CResult[26] = UseMemoResult11
		CResult[27] = UseMemoResult12
		CResult[28] = Input
	end
	local WithCommonPropsModuleResult = WithCommonPropsModule(Gui, {
		width = Width1,
		ref = Ref,
		hasError = HasError1,
		label = Label,
		size = InputTextSizeModule,
		isRequired = IsRequired,
		isDisabled = IsDisabled,
		hint = Hint,
		textBoxRef = UseComposedRefResult,
		input = Input
	})
	local CResultEntry = CResult[30]
	
	if CResult[29] ~= WithCommonPropsModuleResult then
		CResultEntry = ReactModule.createElement(InputFieldModule, WithCommonPropsModuleResult)
		CResult[29] = WithCommonPropsModuleResult
		CResult[30] = CResultEntry
	end
	return CResultEntry
end))