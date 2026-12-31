local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local Components = Foundation.Components
local InternalTextInputModule = require(Components.InternalTextInput)
local _ = require(Components.Types)
local ViewModule = require(Components.View)
local ConstantsModule = require(Foundation.Constants)
local BlendTransparenciesModule = require(Foundation.Utility.blendTransparencies)
local GetBindableValueModule = require(Foundation.Utility.getBindableValue)
local GetDisabledStyleModule = require(Foundation.Utility.getDisabledStyle)
local MeasureAncestorScaleModule = require(Foundation.Utility.measureAncestorScale)
local NormalizeFontFaceModule = require(Foundation.Utility.normalizeFontFace)
local UseComposerVariantsModule = require(script.Parent.useComposerVariants)
local UsePreferredInputModule = require(Foundation.Utility.usePreferredInput)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local ComposerLayoutModule = require(Foundation.Enums.ComposerLayout)
local InputVariantModule = require(Foundation.Enums.InputVariant)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local config = {
	minLines = 1,
	maxLines = 5,
	testId = "--foundation-composer",
	density = require(Foundation.Enums.ComposerDensity).Default,
	layout = ComposerLayoutModule.Inline,
	width = UDim.new(1, 0)
}
local Selection = { Selectable = false }
local StateLayer = { affordance = StateLayerAffordanceModule.None }

local function _(Label): number
	local ScaledTextSize = Label.TextSize * math.max(1, Label.LineHeight)
	
	return if ScaledTextSize <= 0 then 1 else math.max(0, (math.round((Label.TextBounds.Y - Label.TextSize) / ScaledTextSize))) + 1
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, Callback)
	-- upvalues: WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UsePreferredInputModule (copy), UseComposerVariantsModule (copy), ComposerLayoutModule (copy), ReactModule (copy), GetBindableValueModule (copy), MeasureAncestorScaleModule (copy), ReactIsModule (copy), BlendTransparenciesModule (copy), ConstantsModule (copy), GetDisabledStyleModule (copy), WithCommonPropsModule (copy), Selection (copy), StateLayer (copy), ViewModule (copy), InternalTextInputModule (copy), InputVariantModule (copy), NormalizeFontFaceModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseTokensModuleResult = UseTokensModule()
	local IsUsePreferredInputModuleResultMatch = UsePreferredInputModule() == Enum.PreferredInput.Touch
	local UseComposerVariantsModuleResult = UseComposerVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.density)
	local FontStyle = UseComposerVariantsModuleResult.fontStyle
	local ActionInset = UseComposerVariantsModuleResult.actionInset
	local InlineRadius = UseComposerVariantsModuleResult.inlineRadius
	local StackedRadius = UseComposerVariantsModuleResult.stackedRadius
	local ExtraStackedTextInsetY = UseComposerVariantsModuleResult.extraStackedTextInsetY
	local StackedTextInsetX = UseComposerVariantsModuleResult.stackedTextInsetX
	local LeadingGapTag = UseComposerVariantsModuleResult.leadingGapTag
	local HasHeader = WithDefaultsModuleResult.header ~= nil
	local HasLeading = WithDefaultsModuleResult.leading ~= nil
	local HasTrailing = WithDefaultsModuleResult.trailing ~= nil
	local Inverted: boolean = WithDefaultsModuleResult.isDisabled == true and not (HasHeader or (HasLeading or HasTrailing))
	local Largest = math.max(1, WithDefaultsModuleResult.minLines)
	local IsLayoutMatch: boolean = WithDefaultsModuleResult.layout == ComposerLayoutModule.Stacked or (HasHeader or Largest > 1)
	local UseStateResult, UseStateResult2 = ReactModule.useState(IsLayoutMatch)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(IsLayoutMatch)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseRefResult3 = ReactModule.useRef(IsLayoutMatch)
	local UseRefResult4 = ReactModule.useRef(IsLayoutMatch)
	UseRefResult4.current = IsLayoutMatch
	local UseRefResult5 = ReactModule.useRef(nil)
	local UseRefResult6 = ReactModule.useRef(0)
	local UseRefResult7 = ReactModule.useRef(-1)
	local UseRefResult8 = ReactModule.useRef(-1)
	local UseRefResult9 = ReactModule.useRef(nil)
	local UseRefResult10 = ReactModule.useRef(nil)
	local UseRefResult11 = ReactModule.useRef(nil)
	local UseRefResult12 = ReactModule.useRef(WithDefaultsModuleResult.density)
	local UseRefResult13 = ReactModule.useRef(HasLeading)
	local UseRefResult14 = ReactModule.useRef(HasTrailing)
	local UseRefResult15 = ReactModule.useRef(WithDefaultsModuleResult.text)
	UseRefResult15.current = WithDefaultsModuleResult.text
	ReactModule.useImperativeHandle(WithDefaultsModuleResult.textBoxRef, function()
		-- upvalues: UseRefResult1 (copy)
		return {
			focus = function()
				-- upvalues: UseRefResult1 (upval)
				if UseRefResult1.current then
					UseRefResult1.current.focus()
				end
			end,
			releaseFocus = function()
				-- upvalues: UseRefResult1 (upval)
				if UseRefResult1.current then
					UseRefResult1.current.releaseFocus()
				end
			end,
			getIsFocused = function()
				-- upvalues: UseRefResult1 (upval)
				return if UseRefResult1.current then UseRefResult1.current.getIsFocused() else false
			end,
			getCursorPosition = function()
				-- upvalues: UseRefResult1 (upval)
				return if UseRefResult1.current then UseRefResult1.current.getCursorPosition() else -1
			end,
			getSelectionStart = function()
				-- upvalues: UseRefResult1 (upval)
				return if UseRefResult1.current then UseRefResult1.current.getSelectionStart() else -1
			end,
			setCursorPosition = function(p2)
				-- upvalues: UseRefResult1 (upval)
				if UseRefResult1.current then
					UseRefResult1.current.setCursorPosition(p2)
				end
			end,
			setSelectionStart = function(p2)
				-- upvalues: UseRefResult1 (upval)
				if UseRefResult1.current then
					UseRefResult1.current.setSelectionStart(p2)
				end
			end
		}
	end, {})
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult3 (copy), UseBindingResult2 (copy), UseStateResult2 (copy)
		if Current ~= UseRefResult3.current then
			UseRefResult3.current = Current
			UseBindingResult2(Current)
			UseStateResult2(Current)
		end
	end, {})
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult4 (copy), UseResult (copy), UseRefResult (copy), UseRefResult2 (copy), UseRefResult9 (copy), UseRefResult5 (copy), GetBindableValueModule (upval), UseRefResult15 (copy), UseRefResult10 (copy), UseRefResult11 (copy)
		if UseRefResult4.current then
			UseResult(true)
			
			return
		end
		local Current = UseRefResult2.current
		local Current1 = UseRefResult9.current
		
		if not UseRefResult.current or not Current or not UseRefResult5.current or not Current1 then
			UseResult(false)
			
			return
		end
		local BindableValueModule = if p2 == nil then GetBindableValueModule(UseRefResult15.current) else p2
		
		if BindableValueModule == "" then
			UseRefResult10.current = ""
			UseRefResult11.current = Current1
			UseResult(false)
			
			return
		end
		if BindableValueModule ~= UseRefResult10.current or Current1 ~= UseRefResult11.current then
			UseRefResult10.current = BindableValueModule
			UseRefResult11.current = Current1
			Current.Text = BindableValueModule
			local ScaledTextSize = Current.TextSize * math.max(1, Current.LineHeight)
			UseResult((if ScaledTextSize <= 0 then 1 else math.max(0, (math.round((Current.TextBounds.Y - Current.TextSize) / ScaledTextSize))) + 1) > 1)
			
			return
		end
	end, { UseResult })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult4 (copy), UseRefResult (copy), UseRefResult2 (copy), UseRefResult6 (copy), UseResult1 (copy), UseRefResult7 (copy), UseRefResult8 (copy), UseRefResult9 (copy), MeasureAncestorScaleModule (upval), UseRefResult3 (copy), UseRefResult5 (copy)
		if UseRefResult4.current then return end
		local Current = UseRefResult.current
		local Current1 = UseRefResult2.current
		local Current2: number = UseRefResult6.current
		
		if not Current or not Current1 or Current2 <= 0 then
			UseResult1()
			
			return
		end
		local X = Current.AbsoluteSize.X
		
		if X == UseRefResult7.current and Current2 == UseRefResult8.current and UseRefResult9.current ~= nil then return end
		UseRefResult7.current = X
		UseRefResult8.current = Current2
		local MeasureAncestorScaleModuleResult = MeasureAncestorScaleModule(Current)
		local XRatio = X / MeasureAncestorScaleModuleResult
		local CurrentRatio = Current2 / MeasureAncestorScaleModuleResult
		
		if not UseRefResult3.current then
			UseRefResult5.current = XRatio - CurrentRatio
		end
		if UseRefResult5.current then
			local Largest = math.max(0, XRatio - UseRefResult5.current)
			
			if Largest ~= UseRefResult9.current then
				UseRefResult9.current = Largest
				Current1.Size = UDim2.fromOffset(Largest, 10000)
			end
		end
		UseResult1()
	end, { UseResult1 })
	local UseResult3 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult6 (copy), UseResult2 (copy)
		UseRefResult6.current = Current
		UseResult2()
	end, { UseResult2 })
	ReactModule.useLayoutEffect(function()
		-- upvalues: WithDefaultsModuleResult (copy), UseRefResult12 (copy), HasLeading (copy), UseRefResult13 (copy), HasTrailing (copy), UseRefResult14 (copy), UseRefResult5 (copy), UseRefResult7 (copy), UseRefResult8 (copy), UseRefResult9 (copy), UseRefResult10 (copy), UseRefResult11 (copy), IsLayoutMatch (copy), UseResult (copy), UseResult2 (copy), UseResult1 (copy)
		if WithDefaultsModuleResult.density ~= UseRefResult12.current or (HasLeading ~= UseRefResult13.current or HasTrailing ~= UseRefResult14.current) then
			UseRefResult12.current = WithDefaultsModuleResult.density
			UseRefResult13.current = HasLeading
			UseRefResult14.current = HasTrailing
			UseRefResult5.current = nil
			UseRefResult7.current = -1
			UseRefResult8.current = -1
			UseRefResult9.current = nil
			UseRefResult10.current = nil
			UseRefResult11.current = nil
		end
		if IsLayoutMatch then
			UseRefResult7.current = -1
			UseRefResult8.current = -1
			UseRefResult9.current = nil
			UseRefResult10.current = nil
			UseRefResult11.current = nil
			UseResult(true)
			
			return
		else
			UseResult2()
			UseResult1()
		end
	end, {
		IsLayoutMatch, WithDefaultsModuleResult.density, HasLeading, HasTrailing,
		WithDefaultsModuleResult.text, UseResult, UseResult2, UseResult1
	})
	ReactModule.useEffect(function()
		-- upvalues: ReactIsModule (upval), WithDefaultsModuleResult (copy), ReactModule (upval), UseResult1 (copy)
		return if ReactIsModule.isBinding(WithDefaultsModuleResult.text) then ReactModule.__subscribeToBinding(WithDefaultsModuleResult.text, function(p2)
			-- upvalues: UseResult1 (upval)
			UseResult1(p2)
		end) else nil
	end, { WithDefaultsModuleResult.text, UseResult1 })
	local UseResult4 = ReactModule.useCallback(function(p2)
		-- upvalues: WithDefaultsModuleResult (copy), UseResult1 (copy)
		WithDefaultsModuleResult.onChanged(p2)
		UseResult1(p2)
	end, { WithDefaultsModuleResult.onChanged, UseResult1 })
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy), WithDefaultsModuleResult (copy)
		UseStateResult2_1(true)
		
		if WithDefaultsModuleResult.onFocusGained then
			WithDefaultsModuleResult.onFocusGained()
		end
	end, { WithDefaultsModuleResult.onFocusGained })
	local UseResult6 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2_1 (copy), WithDefaultsModuleResult (copy)
		UseStateResult2_1(false)
		
		if WithDefaultsModuleResult.onFocusLost then
			WithDefaultsModuleResult.onFocusLost(p2)
		end
	end, { WithDefaultsModuleResult.onFocusLost })
	local HasLeading1: boolean = HasLeading or HasTrailing
	local HasLeading1_1: boolean = UseStateResult and HasLeading1
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseBindingResult (copy), ExtraStackedTextInsetY (copy)
		return UseBindingResult:map(function(p2): UDim
			-- upvalues: ExtraStackedTextInsetY (upval)
			return UDim.new(0, if p2 then ExtraStackedTextInsetY else 0)
		end)
	end, { UseBindingResult, ExtraStackedTextInsetY })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: ActionInset (copy), UseBindingResult (copy), HasLeading1 (copy), ExtraStackedTextInsetY (copy)
		return {
			left = UDim.new(0, ActionInset),
			right = UDim.new(0, ActionInset),
			top = UseBindingResult:map(function(p2): UDim
				-- upvalues: ActionInset (upval)
				return UDim.new(0, if p2 then 0 else ActionInset)
			end),
			bottom = UseBindingResult:map(function(p2): UDim
				-- upvalues: ActionInset (upval), HasLeading1 (upval), ExtraStackedTextInsetY (upval)
				return if p2 then UDim.new(0, if HasLeading1 then ExtraStackedTextInsetY else 0) else UDim.new(0, ActionInset)
			end)
		}
	end, {
		UseBindingResult,
		ActionInset,
		HasLeading1,
		ExtraStackedTextInsetY
	})
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: HasLeading1 (copy), UseMemoResult (copy)
		return if HasLeading1 then UDim.new(0, 0) else UseMemoResult
	end, { HasLeading1, UseMemoResult })
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: UseBindingResult (copy), HasLeading (copy), StackedTextInsetX (copy)
		return UseBindingResult:map(function(p2): UDim
			-- upvalues: HasLeading (upval), StackedTextInsetX (upval)
			return UDim.new(0, if p2 or not HasLeading then StackedTextInsetX else 0)
		end)
	end, { UseBindingResult, HasLeading, StackedTextInsetX })
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: UseBindingResult (copy), HasTrailing (copy), StackedTextInsetX (copy)
		return UseBindingResult:map(function(p2): UDim
			-- upvalues: HasTrailing (upval), StackedTextInsetX (upval)
			return UDim.new(0, if p2 or not HasTrailing then StackedTextInsetX else 0)
		end)
	end, { UseBindingResult, HasTrailing, StackedTextInsetX })
	local UseMemoResult5 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult3 (copy), UseMemoResult4 (copy)
		return { left = UseMemoResult3, right = UseMemoResult4 }
	end, { UseMemoResult3, UseMemoResult4 })
	local UseMemoResult6 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), UseMemoResult2 (copy)
		return { top = UseMemoResult, bottom = UseMemoResult2 }
	end, { UseMemoResult, UseMemoResult2 })
	local Alert = if WithDefaultsModuleResult.hasError then UseTokensModuleResult.Color.System.Alert elseif UseStateResult1 then UseTokensModuleResult.Color.Stroke.Emphasis else UseTokensModuleResult.Color.Stroke.Default
	local UseResult7 = ReactModule.useCallback(function(p2)
		-- upvalues: UseResult2 (copy), WithDefaultsModuleResult (copy)
		UseResult2()
		
		if WithDefaultsModuleResult.onAbsoluteSizeChanged then
			WithDefaultsModuleResult.onAbsoluteSizeChanged(p2)
		end
	end, {
		UseResult2,
		WithDefaultsModuleResult.onAbsoluteSizeChanged
	})
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = "col auto-y",
		ref = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult (copy), Callback (copy)
			UseRefResult.current = Current
			
			if typeof(Callback) == "function" then
				Callback(Current)
				
				return
			end
			if typeof(Callback) == "table" and Callback ~= nil then
				Callback.current = Current
			end
		end, { Callback }),
		Size = UDim2.new(WithDefaultsModuleResult.width, UDim.new(0, 0)),
		onActivated = ReactModule.useCallback(function()
			-- upvalues: WithDefaultsModuleResult (copy), UseRefResult1 (copy)
			if not WithDefaultsModuleResult.isDisabled and UseRefResult1.current then
				UseRefResult1.current.focus(true)
			end
		end, { WithDefaultsModuleResult.isDisabled }),
		selection = Selection,
		stateLayer = StateLayer,
		cornerRadius = ReactModule.useMemo(function()
			-- upvalues: UseBindingResult (copy), StackedRadius (copy), InlineRadius (copy)
			return UseBindingResult:map(function(p2): UDim
				-- upvalues: StackedRadius (upval), InlineRadius (upval)
				return UDim.new(0, if p2 then StackedRadius else InlineRadius)
			end)
		end, { UseBindingResult, StackedRadius, InlineRadius }),
		backgroundStyle = GetDisabledStyleModule(UseTokensModuleResult.Color.Surface.Surface_100, Inverted),
		stroke = ReactModule.useMemo(function()
			-- upvalues: Alert (copy), Inverted (copy), BlendTransparenciesModule (upval), ConstantsModule (upval), UseTokensModuleResult (copy)
			return {
				Color = Alert.Color3,
				Transparency = if Inverted then BlendTransparenciesModule(Alert.Transparency, ConstantsModule.DISABLED_TRANSPARENCY) else Alert.Transparency,
				Thickness = UseTokensModuleResult.Stroke.Standard
			}
		end, { Alert, Inverted, UseTokensModuleResult.Stroke.Standard })
	})
	WithCommonPropsModuleResult.onAbsoluteSizeChanged = UseResult7
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, {
		Header = if WithDefaultsModuleResult.header == nil then nil else ReactModule.createElement(ViewModule, {
			LayoutOrder = 1,
			tag = "col gap-small size-full-0 auto-y",
			testId = `{WithDefaultsModuleResult.testId}--header`
		}, { Content = WithDefaultsModuleResult.header }),
		Row = ReactModule.createElement(ViewModule, {
			LayoutOrder = 2,
			tag = "row align-y-center gap-small size-full-0 auto-y",
			padding = UseMemoResult1,
			testId = `{WithDefaultsModuleResult.testId}--row`
		}, {
			Leading = if UseStateResult or WithDefaultsModuleResult.leading == nil then nil else ReactModule.createElement(ViewModule, {
				LayoutOrder = 1,
				tag = LeadingGapTag,
				testId = `{WithDefaultsModuleResult.testId}--leading`
			}, { Content = WithDefaultsModuleResult.leading }),
			Input = ReactModule.createElement(ViewModule, { LayoutOrder = 2, tag = "fill auto-y" }, {
				TextInput = ReactModule.createElement(InternalTextInputModule, {
					ref = UseRefResult1,
					text = WithDefaultsModuleResult.text,
					size = UseComposerVariantsModuleResult.inputSize,
					variant = InputVariantModule.Utility,
					numLines = Largest,
					maxLines = WithDefaultsModuleResult.maxLines,
					submitOnReturn = WithDefaultsModuleResult.onReturnPressed ~= nil,
					manualFocusRelease = IsUsePreferredInputModuleResultMatch,
					verticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
					onTextBoxWidthChanged = UseResult3,
					onReturnPressed = WithDefaultsModuleResult.onReturnPressed,
					onChanged = UseResult4,
					onFocus = UseResult5,
					onFocusLost = UseResult6,
					isDisabled = WithDefaultsModuleResult.isDisabled,
					hasError = WithDefaultsModuleResult.hasError,
					placeholder = WithDefaultsModuleResult.placeholder,
					Selectable = WithDefaultsModuleResult.Selectable,
					NextSelectionUp = WithDefaultsModuleResult.NextSelectionUp,
					NextSelectionDown = WithDefaultsModuleResult.NextSelectionDown,
					NextSelectionLeft = WithDefaultsModuleResult.NextSelectionLeft,
					NextSelectionRight = WithDefaultsModuleResult.NextSelectionRight,
					horizontalPadding = UseMemoResult5,
					verticalPadding = UseMemoResult6,
					testId = `{WithDefaultsModuleResult.testId}--input`
				})
			}),
			Trailing = if UseStateResult or WithDefaultsModuleResult.trailing == nil then nil else ReactModule.createElement(ViewModule, {
				LayoutOrder = 3,
				tag = "row align-y-center gap-small auto-xy",
				testId = `{WithDefaultsModuleResult.testId}--trailing`
			}, { Content = WithDefaultsModuleResult.trailing })
		}),
		Footer = if HasLeading1_1 then ReactModule.createElement(ViewModule, {
			LayoutOrder = 3,
			tag = "row align-y-center gap-small size-full-0 auto-y",
			padding = UseComposerVariantsModuleResult.footerPadding,
			testId = `{WithDefaultsModuleResult.testId}--footer`
		}, {
			Leading = if WithDefaultsModuleResult.leading == nil then nil else ReactModule.createElement(ViewModule, {
				LayoutOrder = 1,
				tag = `shrink {LeadingGapTag}`,
				testId = `{WithDefaultsModuleResult.testId}--leading`
			}, { Content = WithDefaultsModuleResult.leading }),
			Spacer = if WithDefaultsModuleResult.leading == nil or WithDefaultsModuleResult.trailing == nil then nil else ReactModule.createElement(ViewModule, {
				LayoutOrder = 2,
				tag = "fill",
				testId = `{WithDefaultsModuleResult.testId}--spacer`
			}),
			Trailing = if WithDefaultsModuleResult.trailing == nil then nil else ReactModule.createElement(ViewModule, {
				LayoutOrder = 3,
				tag = if WithDefaultsModuleResult.leading == nil then "row align-x-right align-y-center fill gap-small auto-y" else "row align-y-center gap-small auto-xy",
				testId = `{WithDefaultsModuleResult.testId}--trailing`
			}, { Content = WithDefaultsModuleResult.trailing })
		}) else nil,
		WrapMeasurer = if IsLayoutMatch then nil else ReactModule.createElement("TextBox", {
			ref = UseRefResult2,
			Visible = false,
			Active = false,
			TextEditable = false,
			ClearTextOnFocus = false,
			MultiLine = true,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			FontFace = NormalizeFontFaceModule(FontStyle.Font),
			TextSize = FontStyle.FontSize,
			LineHeight = FontStyle.LineHeight,
			Size = UDim2.fromOffset(0, 0),
			[ReactModule.Tag] = `data-testid={WithDefaultsModuleResult.testId}--wrap-measurer`
		})
	})
end))