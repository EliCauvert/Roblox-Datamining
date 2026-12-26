-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 18.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local Components = Foundation.Components
local InputLabelModule = require(Components.InputLabel)
local TextModule = require(Components.Text)
local _ = require(Components.Types)
local ViewModule = require(Components.View)
local GetStateLayerStyleModule = require(Components.Interactable.getStateLayerStyle)
local UseSliderDirectionalInputModule = require(Components.InternalSlider.useSliderDirectionalInput)
local FlagsModule = require(Foundation.Utility.Flags)
local DevAssertModule = require(Foundation.Utility.devAssert)
local GetBindableValueModule = require(Foundation.Utility.getBindableValue)
local MapBindableModule = require(Foundation.Utility.mapBindable)
local UseLastInputModeModule = require(Foundation.Utility.Input.useLastInputMode)
local UsePluginModule = require(Foundation.Providers.Plugin.usePlugin)
local UseStyleTagsModule = require(Foundation.Providers.Style.useStyleTags)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local ControlStateModule = require(Foundation.Enums.ControlState)
local InputLabelSizeModule = require(Foundation.Enums.InputLabelSize)
local InputVariantModule = require(Foundation.Enums.InputVariant)
local InputModeModule = require(Foundation.Utility.Input.InputMode)
local OnChangeCallbackReasonModule = require(Foundation.Enums.OnChangeCallbackReason)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local _ = require(Foundation.Providers.Style.Tokens)
local CalculateInputSliderValueModule = require(script.Parent.calculateInputSliderValue)
local FormatInputSliderValueModule = require(script.Parent.formatInputSliderValue)
local SnapInputSliderValueModule = require(script.Parent.snapInputSliderValue)
local UseInputSliderCaptureModule = require(script.Parent.useInputSliderCapture)
local UseInputSliderFillModule = require(script.Parent.useInputSliderFill)
local UseInputSliderVariantsModule = require(script.Parent.useInputSliderVariants)
local UseTypedValueStepsModule = require(script.Parent.useTypedValueSteps)
local SelectionBehaviorInfo = {
	SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
	SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
	SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
	SelectionBehaviorDown = Enum.SelectionBehavior.Stop
}
local Data = {
	sensitivity = 1,
	isDisabled = false,
	testId = "--foundation-input-slider",
	variant = if FlagsModule.FoundationInputSliderVariant then InputVariantModule.Standard else nil
}

local function ScrubDragDetector(OnDragInfo)
	-- upvalues: ReactModule (copy)
	if OnDragInfo.isPresent then
		return ReactModule.createElement("UIDragDetector", {
			DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
			SelectionModeDragSpeed = UDim2.new(),
			Enabled = OnDragInfo.isEnabled,
			[ReactModule.Tag] = `data-testid={OnDragInfo.testId}`,
			[ReactModule.Event.DragStart] = OnDragInfo.onDragStart,
			[ReactModule.Event.DragContinue] = OnDragInfo.onDragContinue,
			[ReactModule.Event.DragEnd] = OnDragInfo.onDragEnd
		})
	else
		return nil
	end
end

local function isSelectedState(SelectedPressed): boolean --[[ Line: 140 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ControlStateModule (copy)
	return SelectedPressed == ControlStateModule.Selected or SelectedPressed == ControlStateModule.SelectedPressed
end

local function isHoveredState(Hover): boolean --[[ Line: 144 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: ControlStateModule (copy)
	return Hover == ControlStateModule.Hover or Hover == ControlStateModule.Pressed
end

local function isPointerOver(p1, p2): boolean
	-- upvalues: ControlStateModule (copy), isHoveredState (copy)
	return isHoveredState(p1) or isHoveredState(p2)
end

local function getFieldStateLayerStyle(p1, p2, p3)
	-- upvalues: GetStateLayerStyleModule (copy), ControlStateModule (copy), isHoveredState (copy)
	if p3 then
		return GetStateLayerStyleModule(p1, nil, ControlStateModule.Pressed)
	elseif isHoveredState(p2) then
		return GetStateLayerStyleModule(p1, nil, p2)
	else
		return nil
	end
end

local function resolveSensitivity(Sensitivity: number): number --[[ Line: 167 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DevAssertModule (copy)
	local IsSensitivityAbove = Sensitivity > 0
	DevAssertModule(IsSensitivityAbove, `InputSlider: sensitivity must be positive, got {Sensitivity}.`)
	
	return if IsSensitivityAbove then Sensitivity else 1
end

local function resolveStep(Step: number) --[[ Line: 173 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DevAssertModule (copy)
	if Step == nil then
		return nil
	else
		local IsStepAbove = Step > 0
		DevAssertModule(IsStepAbove, `InputSlider: step must be positive, got {Step}.`)
		
		return if IsStepAbove then Step else nil
	end
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), UsePluginModule (copy), UseLastInputModeModule (copy), DevAssertModule (copy), ReactModule (copy), FlagsModule (copy), ControlStateModule (copy), GetBindableValueModule (copy), CalculateInputSliderValueModule (copy), OnChangeCallbackReasonModule (copy), FormatInputSliderValueModule (copy), SnapInputSliderValueModule (copy), UseTypedValueStepsModule (copy), UseInputSliderCaptureModule (copy), UseSliderDirectionalInputModule (copy), InputModeModule (copy), UseInputSliderVariantsModule (copy), UseInputSliderFillModule (copy), MapBindableModule (copy), InputVariantModule (copy), GetStateLayerStyleModule (copy), UseStyleTagsModule (copy), ViewModule (copy), WithCommonPropsModule (copy), SelectionBehaviorInfo (copy), StateLayerAffordanceModule (copy), InputLabelModule (copy), InputLabelSizeModule (copy), ScrubDragDetector (copy), DashModule (copy), TextModule (copy), resolveStep (copy), resolveSensitivity (copy), isSelectedState (copy), isHoveredState (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseTokensModuleResult = UseTokensModule()
	local UsePluginModuleResult = UsePluginModule()
	local UseLastInputModeModuleResult = UseLastInputModeModule()
	local Range = WithDefaultsModuleResult.range
	local Step: number = WithDefaultsModuleResult.step
	local ResolveStepResult = resolveStep(Step)
	local Sensitivity: number = WithDefaultsModuleResult.sensitivity
	local ResolveSensitivityResult: number = resolveSensitivity(Sensitivity)
	local IsDisabled = WithDefaultsModuleResult.isDisabled
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(false)
	local UseRefResult3 = if FlagsModule.FoundationSliderSharedCapture then nil else ReactModule.useRef(0)
	local UseRefResult4 = ReactModule.useRef(false)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	local IsCaptured = false
	local Callback = nil
	
	if not FlagsModule.FoundationSliderSharedCapture then
		IsCaptured, Callback = ReactModule.useState(false)
	end
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState(ControlStateModule.Initialize)
	local UseStateResult5, UseStateResult2_4 = ReactModule.useState(ControlStateModule.Initialize)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding("")
	local IsSelectedState = if FlagsModule.FoundationSliderSharedCapture then nil else isSelectedState(UseStateResult4)
	local UseResult = ReactModule.useCallback(function(): number
		-- upvalues: GetBindableValueModule (upval), WithDefaultsModuleResult (copy), Range (copy)
		return (math.clamp(GetBindableValueModule(WithDefaultsModuleResult.value), Range.Min, Range.Max))
	end, { WithDefaultsModuleResult.value, Range })
	local UseResult1 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: UseResult (copy), WithDefaultsModuleResult (copy)
		if p2 ~= UseResult() then
			WithDefaultsModuleResult.onValueChanged(p2, p3)
		end
	end, { WithDefaultsModuleResult.onValueChanged, UseResult })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), IsDisabled (copy)
		local Current = UseRefResult.current
		
		if Current ~= nil and not IsDisabled then
			Current:CaptureFocus()
			task.defer(function()
				-- upvalues: Current (copy)
				if Current.Parent ~= nil and Current:IsFocused() then
					Current.SelectionStart = 1
					Current.CursorPosition = utf8.len(Current.Text) + 1
				end
			end)
		end
	end, { IsDisabled })
	local UseResult3 = ReactModule.useCallback(function(_, Vector)
		-- upvalues: IsDisabled (copy), UseStateResult2_2 (copy), UseRefResult1 (copy), UseResult (copy)
		if not IsDisabled then
			UseStateResult2_2(true)
			UseRefResult1.current = {
				hasStarted = false,
				pressX = Vector.X,
				originX = Vector.X,
				startValue = UseResult()
			}
		end
	end, { IsDisabled, UseResult })
	local UseResult4 = ReactModule.useCallback(function(_, Vector)
		-- upvalues: UseRefResult1 (copy), UseRefResult4 (copy), UseStateResult2_1 (copy), WithDefaultsModuleResult (copy), UseResult1 (copy), CalculateInputSliderValueModule (upval), ResolveSensitivityResult (copy), ResolveStepResult (copy), Range (copy), OnChangeCallbackReasonModule (upval)
		local Current = UseRefResult1.current
		
		if Current == nil then return end
		if not Current.hasStarted then
			if math.abs(Vector.X - Current.pressX) < 3 then return end
			Current.hasStarted = true
			Current.originX = Vector.X
			UseRefResult4.current = false
			UseStateResult2_1(true)
			
			if WithDefaultsModuleResult.onDragStarted then
				WithDefaultsModuleResult.onDragStarted()
			end
		end
		UseResult1(CalculateInputSliderValueModule(Current.startValue, Vector.X - Current.originX, ResolveSensitivityResult * 0.25, ResolveStepResult, Range), OnChangeCallbackReasonModule.Drag)
	end, {
		WithDefaultsModuleResult.onDragStarted,
		UseResult1,
		ResolveSensitivityResult,
		ResolveStepResult,
		Range
	})
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_2 (copy), UseRefResult1 (copy), UseStateResult2_1 (copy), WithDefaultsModuleResult (copy), UseResult2 (copy)
		UseStateResult2_2(false)
		local Current = UseRefResult1.current
		UseRefResult1.current = nil
		
		if Current == nil then return end
		if Current.hasStarted then
			UseStateResult2_1(false)
			
			if WithDefaultsModuleResult.onDragEnded then
				WithDefaultsModuleResult.onDragEnded()
			end
		else
			UseResult2()
		end
	end, { WithDefaultsModuleResult.onDragEnded, UseResult2 })
	local UseRefResult5 = ReactModule.useRef(WithDefaultsModuleResult.onDragEnded)
	UseRefResult5.current = WithDefaultsModuleResult.onDragEnded
	local UseResult6 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), UseStateResult2_1 (copy), UseRefResult5 (copy)
		local Current = UseRefResult1.current
		UseRefResult1.current = nil
		
		if Current == nil or not Current.hasStarted then return end
		UseStateResult2_1(false)
		
		if UseRefResult5.current then
			UseRefResult5.current()
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), UseRefResult5 (copy)
		return function()
			-- upvalues: UseRefResult1 (upval), UseRefResult5 (upval)
			local Current = UseRefResult1.current
			UseRefResult1.current = nil
			
			if Current ~= nil and Current.hasStarted and UseRefResult5.current then
				UseRefResult5.current()
			end
		end
	end, {})
	local UseResult7 = ReactModule.useCallback(function(p2)
		-- upvalues: FormatInputSliderValueModule (upval), UseResult (copy), UseRefResult2 (copy), UseBindingResult2 (copy), UseStateResult2 (copy)
		local FormatInputSliderValueModuleResult = FormatInputSliderValueModule(UseResult())
		UseRefResult2.current = false
		UseBindingResult2(FormatInputSliderValueModuleResult)
		p2.Text = FormatInputSliderValueModuleResult
		UseStateResult2(true)
	end, { UseResult })
	local UseResult8 = ReactModule.useCallback(function(p2, p3, Input)
		-- upvalues: UseStateResult2 (copy), UseRefResult2 (copy), FormatInputSliderValueModule (upval), UseResult (copy), SnapInputSliderValueModule (upval), ResolveStepResult (copy), Range (copy), UseRefResult4 (copy), UseResult1 (copy), OnChangeCallbackReasonModule (upval)
		UseStateResult2(false)
		local IsKeyCodeMatch: boolean = Input ~= nil and Input.KeyCode == Enum.KeyCode.Escape
		
		if UseRefResult2.current or IsKeyCodeMatch then
			UseRefResult2.current = false
			
			return
		end
		local Number: number? = tonumber(p2.Text)
		
		if Number == nil or Number ~= Number or p2.Text == FormatInputSliderValueModule(UseResult()) then return end
		local SnapInputSliderValueModuleResult = SnapInputSliderValueModule(Number, ResolveStepResult, Range)
		
		if SnapInputSliderValueModuleResult ~= UseResult() then
			UseRefResult4.current = true
		end
		UseResult1(SnapInputSliderValueModuleResult, if p3 then OnChangeCallbackReasonModule.Keyboard else OnChangeCallbackReasonModule.FocusLost)
	end, { UseResult, UseResult1, Range, ResolveStepResult })
	local UseResult9 = ReactModule.useCallback(function(p2)
		-- upvalues: UseBindingResult2 (copy)
		UseBindingResult2(p2.Text)
	end, {})
	local UseResult10 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseRefResult2 (copy)
		local Current = UseRefResult.current
		
		if Current and Current:IsFocused() then
			UseRefResult2.current = true
			Current:ReleaseFocus()
		end
	end, {})
	
	if FlagsModule.FoundationInputSliderTypedValueSteps then
		UseTypedValueStepsModule({
			defaultStep = 1,
			isTyping = UseStateResult,
			isDisabled = IsDisabled,
			textBoxRef = UseRefResult,
			step = ResolveStepResult,
			range = Range,
			getValue = UseResult,
			changeValue = UseResult1
		})
	end
	local UseInputSliderCaptureModuleResult = if FlagsModule.FoundationSliderSharedCapture then UseInputSliderCaptureModule({
		getValue = UseResult,
		changeValue = UseResult1,
		range = Range,
		step = ResolveStepResult,
		isDisabled = IsDisabled,
		isFocused = UseStateResult,
		lastInputMode = UseLastInputModeModuleResult
	}) else nil
	
	if FlagsModule.FoundationSliderSharedCapture then
		IsCaptured = UseInputSliderCaptureModuleResult.isCaptured
	end
	local UseStateResult6 = UseStateResult or (UseStateResult1 or IsCaptured)
	local StartCapture = if FlagsModule.FoundationSliderSharedCapture then UseInputSliderCaptureModuleResult.startCapture else ReactModule.useCallback(function()
		-- upvalues: UseRefResult3 (copy), UseResult (copy), Callback (ref)
		UseRefResult3.current = UseResult()
		Callback(true)
	end, { UseResult })
	local CommitCapture = if FlagsModule.FoundationSliderSharedCapture then UseInputSliderCaptureModuleResult.commitCapture else ReactModule.useCallback(function()
		-- upvalues: Callback (ref)
		Callback(false)
	end, {})
	local UseResult11 = if FlagsModule.FoundationSliderSharedCapture then nil else ReactModule.useCallback(function()
		-- upvalues: UseResult1 (copy), UseRefResult3 (copy), OnChangeCallbackReasonModule (upval), Callback (ref)
		UseResult1(UseRefResult3.current, OnChangeCallbackReasonModule.Keyboard)
		Callback(false)
	end, { UseResult1 })
	local UseMemoResult = if FlagsModule.FoundationSliderSharedCapture then nil else ReactModule.useMemo(function()
		-- upvalues: UseResult (copy), ResolveStepResult (copy), Range (copy), UseResult1 (copy), OnChangeCallbackReasonModule (upval), UseResult11 (copy)
		return {
			getValue = UseResult,
			onStep = function(A: number)
				-- upvalues: ResolveStepResult (upval), UseResult (upval), Range (upval), UseResult1 (upval), OnChangeCallbackReasonModule (upval)
				if ResolveStepResult == nil then
					local UseResultResult: number = UseResult()
					A = math.clamp(UseResultResult + math.sign(A - UseResultResult) * 1, Range.Min, Range.Max)
				end
				UseResult1(A, OnChangeCallbackReasonModule.Keyboard)
			end,
			onExit = UseResult11
		}
	end, {
		UseResult,
		UseResult1,
		UseResult11,
		ResolveStepResult,
		Range
	})
	
	if not FlagsModule.FoundationSliderSharedCapture then
		UseSliderDirectionalInputModule(IsCaptured and not IsDisabled, ResolveStepResult or 1, Range, false, UseMemoResult)
		ReactModule.useEffect(function()
			-- upvalues: UseLastInputModeModuleResult (copy), InputModeModule (upval), IsCaptured (ref), IsSelectedState (copy), UseStateResult (copy), Callback (ref)
			local IsNotUseLastInputModeModuleResultMatch: boolean = UseLastInputModeModuleResult ~= nil and UseLastInputModeModuleResult ~= InputModeModule.Directional
			
			if IsCaptured and (not IsSelectedState or UseStateResult or IsNotUseLastInputModeModuleResultMatch) then
				Callback(false)
			end
		end, {
			IsCaptured,
			IsSelectedState,
			UseStateResult,
			UseLastInputModeModuleResult
		})
	end
	local UseResult12 = ReactModule.useCallback(function(_, Input)
		-- upvalues: IsCaptured (ref), CommitCapture (copy), UseResult2 (copy), StartCapture (copy)
		local IsKeyCodeMatch: boolean = Input.KeyCode == Enum.KeyCode.Return or Input.KeyCode == Enum.KeyCode.KeypadEnter
		
		if not IsKeyCodeMatch and Input.KeyCode ~= Enum.KeyCode.ButtonA then return end
		if IsCaptured then
			CommitCapture()
			
			return
		end
		if IsKeyCodeMatch then
			UseResult2()
		else
			StartCapture()
		end
	end, { IsCaptured, CommitCapture, UseResult2, StartCapture })
	ReactModule.useEffect(function()
		-- upvalues: IsDisabled (copy), FlagsModule (upval), Callback (ref), UseResult10 (copy), UseResult6 (copy)
		if IsDisabled then
			if not FlagsModule.FoundationSliderSharedCapture then
				Callback(false)
			end
			UseResult10()
			UseResult6()
		end
	end, { IsDisabled, UseResult6 })
	local UseStateResult1_1 = not IsDisabled and (not UseStateResult and (UseStateResult1 or (isHoveredState(UseStateResult4) or isHoveredState(UseStateResult5))))
	ReactModule.useEffect(function()
		-- upvalues: UsePluginModuleResult (copy), UseStateResult1_1 (copy)
		if UsePluginModuleResult == nil or not UseStateResult1_1 then return end
		local Mouse = UsePluginModuleResult:GetMouse()
		local Icon = Mouse.Icon
		Mouse.Icon = "rbxasset://SystemCursors/SizeEW"
		
		return function()
			-- upvalues: Mouse (copy), Icon (copy)
			Mouse.Icon = Icon
		end
	end, { UsePluginModuleResult, UseStateResult1_1 })
	local UseInputSliderVariantsModuleResult = UseInputSliderVariantsModule(UseTokensModuleResult, UseStateResult6, IsDisabled, WithDefaultsModuleResult.variant, UseStateResult1_1 or IsCaptured)
	local UseInputSliderFillModuleResult = UseInputSliderFillModule(WithDefaultsModuleResult.value, Range, UseInputSliderVariantsModuleResult.fill.filledStyle, UseInputSliderVariantsModuleResult.fill.unfilledStyle, UseRefResult4)
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseStateResult (copy), UseBindingResult (copy), MapBindableModule (upval), WithDefaultsModuleResult (copy), FormatInputSliderValueModule (upval), Range (copy)
		if UseStateResult then
			return UseBindingResult
		else
			return MapBindableModule(WithDefaultsModuleResult.value, function(Value: number)
				-- upvalues: FormatInputSliderValueModule (upval), Range (upval)
				return FormatInputSliderValueModule((math.clamp(Value, Range.Min, Range.Max)))
			end)
		end
	end, {
		UseStateResult,
		UseBindingResult,
		WithDefaultsModuleResult.value,
		Range
	})
	local IsVariantMatch: boolean = FlagsModule.FoundationInputSliderVariant and WithDefaultsModuleResult.variant == InputVariantModule.Utility
	local BackgroundStyle = nil
	
	if IsDisabled or UseStateResult or (IsCaptured or IsVariantMatch) then
		BackgroundStyle = nil
	elseif UseStateResult1 then
		BackgroundStyle = GetStateLayerStyleModule(UseTokensModuleResult, nil, ControlStateModule.Pressed)
	else
		local IsHoveredState: boolean = isHoveredState(UseStateResult4)
		BackgroundStyle = if IsHoveredState then GetStateLayerStyleModule(UseTokensModuleResult, nil, UseStateResult4) else nil
	end
	local UseStyleTagsModuleResult = UseStyleTagsModule(UseInputSliderVariantsModuleResult.textBox.tag)
	local OnDragInfo = {
		isPresent = UseStateResult1 or (UseStateResult3 or UseLastInputModeModuleResult ~= InputModeModule.Directional),
		isEnabled = not UseStateResult and (not IsDisabled or UseStateResult3),
		onDragStart = UseResult3,
		onDragContinue = UseResult4,
		onDragEnd = UseResult5
	}
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		Size = UDim2.new(WithDefaultsModuleResult.width or UDim.new(1, 0), UDim.new()),
		tag = UseInputSliderVariantsModuleResult.container.tag,
		selectionGroup = if IsCaptured then SelectionBehaviorInfo else nil,
		ref = Ref
	}), {
		Label = if WithDefaultsModuleResult.label and WithDefaultsModuleResult.label ~= "" then ReactModule.createElement(ViewModule, {
			tag = "auto-xy",
			LayoutOrder = 1,
			onStateChanged = UseStateResult2_4,
			stateLayer = { affordance = StateLayerAffordanceModule.None },
			selection = { Selectable = false },
			isDisabled = IsDisabled,
			testId = `{WithDefaultsModuleResult.testId}--label`
		}, {
			Text = ReactModule.createElement(InputLabelModule, {
				Text = WithDefaultsModuleResult.label,
				size = InputLabelSizeModule.XSmall,
				isDisabled = IsDisabled,
				testId = `{WithDefaultsModuleResult.testId}--label-text`
			}),
			DragDetector = ReactModule.createElement(ScrubDragDetector, DashModule.join(OnDragInfo, {
				testId = `{WithDefaultsModuleResult.testId}--label--drag-detector`
			}))
		}) else nil,
		Field = ReactModule.createElement(ViewModule, {
			LayoutOrder = 2,
			tag = UseInputSliderVariantsModuleResult.field.tag,
			stateLayer = { affordance = StateLayerAffordanceModule.None },
			backgroundStyle = UseInputSliderVariantsModuleResult.field.backgroundStyle,
			cursor = UseInputSliderVariantsModuleResult.field.cursor,
			onStateChanged = UseStateResult2_3,
			onActivated = UseResult12,
			isDisabled = IsDisabled,
			ref = if FlagsModule.FoundationSliderSharedCapture then UseInputSliderCaptureModuleResult.fieldRef else nil,
			testId = `{WithDefaultsModuleResult.testId}--field`
		}, {
			Fill = ReactModule.createElement("UIGradient", {
				Color = UseInputSliderFillModuleResult.color,
				Transparency = UseInputSliderFillModuleResult.transparency,
				Offset = UseInputSliderFillModuleResult.offset,
				[ReactModule.Tag] = `data-testid={WithDefaultsModuleResult.testId}--fill`
			}),
			DragDetector = ReactModule.createElement(ScrubDragDetector, DashModule.join(OnDragInfo, {
				testId = `{WithDefaultsModuleResult.testId}--field--drag-detector`
			})),
			StateLayer = if BackgroundStyle then ReactModule.createElement(ViewModule, {
				tag = "size-full radius-small",
				ZIndex = 2,
				backgroundStyle = BackgroundStyle,
				testId = `{WithDefaultsModuleResult.testId}--state-layer`
			}) else nil,
			Content = ReactModule.createElement(ViewModule, {
				tag = "row align-y-center gap-xxsmall size-full padding-x-small",
				ZIndex = 3
			}, {
				Value = ReactModule.createElement("TextBox", {
					Text = UseMemoResult1,
					ClearTextOnFocus = false,
					TextEditable = not IsDisabled,
					Interactable = UseStateResult,
					Selectable = false,
					AutomaticSize = Enum.AutomaticSize.X,
					Size = UDim2.fromScale(0, 1),
					TextColor3 = UseInputSliderVariantsModuleResult.textBox.TextColor3,
					TextTransparency = UseInputSliderVariantsModuleResult.textBox.TextTransparency,
					LayoutOrder = 1,
					ref = UseRefResult,
					[ReactModule.Tag] = `{UseStyleTagsModuleResult} data-testid={WithDefaultsModuleResult.testId}--textbox`,
					[ReactModule.Event.Focused] = UseResult7,
					[ReactModule.Event.FocusLost] = UseResult8,
					[ReactModule.Change.Text] = UseResult9
				}),
				Suffix = if WithDefaultsModuleResult.suffix then ReactModule.createElement(TextModule, {
					LayoutOrder = 2,
					Text = WithDefaultsModuleResult.suffix,
					tag = UseInputSliderVariantsModuleResult.suffix.tag,
					textStyle = UseInputSliderVariantsModuleResult.suffix.textStyle,
					testId = `{WithDefaultsModuleResult.testId}--suffix`
				}) else nil
			})
		})
	})
end))