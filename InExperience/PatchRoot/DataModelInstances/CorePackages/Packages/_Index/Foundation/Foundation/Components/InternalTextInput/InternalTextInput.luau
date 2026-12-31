local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local ReactUtilsModule = require(Parent.ReactUtils)
local Components = Foundation.Components
local IconModule = require(Components.Icon)
local PaddingModule = require(Components.Padding)
local ScrollViewModule = require(Components.ScrollView)
local _ = require(Components.Types)
local ViewModule = require(Components.View)
local ConstantsModule = require(Foundation.Constants)
local FlagsModule = require(Foundation.Utility.Flags)
local UserInputService = require(Foundation.Utility.Wrappers.Services).UserInputService
local BlendTransparenciesModule = require(Foundation.Utility.blendTransparencies)
local CanSetManualFocusReleaseModule = require(Foundation.Utility.canSetManualFocusRelease)
local GetBindableValueModule = require(Foundation.Utility.getBindableValue)
local GetDisabledStyleModule = require(Foundation.Utility.getDisabledStyle)
local GetMultiLineTextHeightModule = require(Foundation.Utility.getMultiLineTextHeight)
local GetReturnInsertionModule = require(script.Parent.getReturnInsertion)
local IsPluginSecurityModule = require(Foundation.Utility.isPluginSecurity)
local MapBindableModule = require(Foundation.Utility.mapBindable)
local NormalizeFontFaceModule = require(Foundation.Utility.normalizeFontFace)
local TruncateTextToCursorModule = require(script.Parent.truncateTextToCursor)
local UseBindableModule = require(Foundation.Utility.useBindable)
local UsePreferredInputModule = require(Foundation.Utility.usePreferredInput)
local UseStyleTagsModule = require(Foundation.Providers.Style.useStyleTags)
local UseTextInputVariantsModule = require(Components.TextInput.useTextInputVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local UseTouchFocusSuppressionModule = require(Foundation.Utility.useTouchFocusSuppression)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local InputFocusBehaviorModule = require(Foundation.Enums.InputFocusBehavior)
local RadiusModule = require(Foundation.Enums.Radius)
local _ = require(Foundation.Enums.ControlState)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local config = {
	numLines = 1,
	testId = "--foundation-internal-text-input",
	Selectable = true,
	size = require(Foundation.Enums.InputSize).Large,
	variant = require(Foundation.Enums.InputVariant).Standard
}
local Success = nil

local function _()
	-- upvalues: Success (ref)
	if Success == nil then
		local TextBox = Instance.new("TextBox")
		Success = pcall(function()
			-- upvalues: TextBox (copy)
			TextBox.ShouldEmitReturnEvents = false
		end)
		TextBox:Destroy()
	end
	return Success
end

local MemoResult = ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactModule (copy), PaddingModule (copy), FlagsModule (copy), NormalizeFontFaceModule (copy), CanSetManualFocusReleaseModule (copy), Success (ref), IsPluginSecurityModule (copy)
	local IsBoundsChecker = p1.isBoundsChecker
	local IsMultiLine = p1.isMultiLine or IsBoundsChecker
	local Config = if p1.padding then {
		Padding = ReactModule.createElement(PaddingModule, { value = p1.padding }),
		Children = ReactModule.createElement(ReactModule.Fragment, nil, p1.children)
	} else p1.children
	local CreateElementFunction = ReactModule.createElement
	local v1 = "TextBox"
	local config = {
		ClearTextOnFocus = false,
		Selectable = false,
		Active = if FlagsModule.FoundationInternalTextInputComposerSupport then not IsBoundsChecker and not p1.isDisabled and nil else not IsBoundsChecker and nil,
		Visible = not IsBoundsChecker and nil,
		FontFace = NormalizeFontFaceModule(p1.fontStyle.Font),
		TextSize = p1.fontStyle.FontSize,
		LineHeight = p1.fontStyle.LineHeight,
		TextColor3 = if p1.textStyle then p1.textStyle.Color3 else nil,
		TextTransparency = if p1.textStyle then p1.textStyle.Transparency else nil,
		MultiLine = IsMultiLine,
		TextWrapped = IsMultiLine,
		TextYAlignment = if IsMultiLine then Enum.TextYAlignment.Top else Enum.TextYAlignment.Center,
		TextEditable = not IsBoundsChecker and not p1.isDisabled,
		Interactable = p1.Interactable,
		ManualFocusRelease = not IsBoundsChecker and p1.manualFocusRelease and CanSetManualFocusReleaseModule() or nil
	}
	local ShouldEmitReturnEvents = nil
	repeat
		if not IsBoundsChecker and p1.manualFocusRelease and IsMultiLine and CanSetManualFocusReleaseModule() then
			if Success == nil then
				local TextBox = Instance.new("TextBox")
				Success = pcall(function()
					-- upvalues: TextBox (copy)
					TextBox.ShouldEmitReturnEvents = false
				end)
				TextBox:Destroy()
			end
			if Success then
				ShouldEmitReturnEvents = true
				break
			end
		end
		ShouldEmitReturnEvents = nil
	until true
	config.ShouldEmitReturnEvents = ShouldEmitReturnEvents
	config.PlaceholderText = p1.placeholder
	config.TextInputType = if IsPluginSecurityModule() then p1.textInputType else nil
	config.Size = if p1.Size == nil then UDim2.fromScale(1, 1) else p1.Size
	config.AutomaticSize = p1.automaticSize
	config.Text = if IsBoundsChecker then p1.boundsText else p1.text
	config.ref = Ref
	config[ReactModule.Tag] = p1.tag
	config[ReactModule.Change.Text] = p1.onTextChanged
	config[ReactModule.Change.CursorPosition] = p1.onCursorPositionChanged
	config[ReactModule.Change.SelectionStart] = p1.onSelectionStartChanged
	config[ReactModule.Change.AbsoluteSize] = p1.onAbsoluteSizeChanged
	config[ReactModule.Event.Focused] = p1.onFocusGained
	config[ReactModule.Event.FocusLost] = p1.onFocusLost
	config[ReactModule.Event.InputChanged] = p1.onInputChanged
	config[ReactModule.Event.InputEnded] = p1.onInputEnded
	
	return CreateElementFunction(v1, config, Config)
end))

local _ = function()
	-- upvalues: UserInputService (copy)
	return UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: WithDefaultsModule (copy), config (copy), UseTokensModule (copy), FlagsModule (copy), ReactModule (copy), GetBindableValueModule (copy), ReactIsModule (copy), UseTextInputVariantsModule (copy), UseStyleTagsModule (copy), UsePreferredInputModule (copy), UseTouchFocusSuppressionModule (copy), GetDisabledStyleModule (copy), InputFocusBehaviorModule (copy), UserInputService (copy), GetReturnInsertionModule (copy), GetMultiLineTextHeightModule (copy), UseBindableModule (copy), TruncateTextToCursorModule (copy), ReactUtilsModule (copy), MemoResult (copy), MapBindableModule (copy), ViewModule (copy), StateLayerAffordanceModule (copy), WithCommonPropsModule (copy), BlendTransparenciesModule (copy), ConstantsModule (copy), RadiusModule (copy), ScrollViewModule (copy), IconModule (copy)
	if p1.Selectable == nil then
		p1.Selectable = true
	end
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseTokensModuleResult = UseTokensModule()
	local Largest = math.max(1, WithDefaultsModuleResult.numLines)
	local MaxLines = if FlagsModule.FoundationInternalTextInputComposerSupport then WithDefaultsModuleResult.maxLines else nil
	local Largest1: number = if MaxLines then math.max(Largest, MaxLines) else Largest
	local Count = nil
	local Callback = nil
	
	if FlagsModule.FoundationInternalTextInputComposerSupport then
		Count, Callback = ReactModule.useBinding(Largest)
	end
	local HasMaxLines: boolean = MaxLines ~= nil or Largest > 1
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseRefResult3 = nil
	local UseRefResult4 = nil
	local UseRefResult5 = nil
	local UseRefResult6 = nil
	
	if FlagsModule.FoundationInternalTextInputComposerSupport then
		UseRefResult3 = ReactModule.useRef(nil)
		UseRefResult4 = ReactModule.useRef(0)
		UseRefResult5 = ReactModule.useRef(nil)
		UseRefResult6 = ReactModule.useRef(0)
	end
	local UseRefResult7 = ReactModule.useRef(nil)
	local UseRefResult8 = ReactModule.useRef("")
	local UseRefResult9 = ReactModule.useRef(GetBindableValueModule(WithDefaultsModuleResult.text))
	
	if FlagsModule.FoundationInternalTextInputComposerSupport then
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult9 (copy), ReactIsModule (upval), WithDefaultsModuleResult (copy), ReactModule (upval)
			local function syncExternalText(Current)
				-- upvalues: UseRefResult9 (upval)
				UseRefResult9.current = Current
			end
			
			if ReactIsModule.isBinding(WithDefaultsModuleResult.text) then
				local Text = WithDefaultsModuleResult.text
				UseRefResult9.current = Text:getValue()
				
				return ReactModule.__subscribeToBinding(Text, syncExternalText)
			else
				UseRefResult9.current = WithDefaultsModuleResult.text
				
				return nil
			end
		end, { WithDefaultsModuleResult.text })
	end
	local UseRefResult10 = ReactModule.useRef(nil)
	local UseRefResult11 = ReactModule.useRef(Vector2.zero)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(false)
	local UseResult = ReactModule.useCallback(function(p3)
		-- upvalues: UseBindingResult2 (copy), UseStateResult2 (copy)
		UseBindingResult2(p3)
		UseStateResult2(p3)
	end, {})
	local UseTextInputVariantsModuleResult = UseTextInputVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.size, WithDefaultsModuleResult.variant, WithDefaultsModuleResult.radius, UseStateResult, WithDefaultsModuleResult.hasError)
	local Container = UseTextInputVariantsModuleResult.container
	local UseStyleTagsModuleResult = UseStyleTagsModule(UseTextInputVariantsModuleResult.textBox.tag)
	local UsePreferredInputModuleResult = UsePreferredInputModule()
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local IsUsePreferredInputModuleResultMatch = UsePreferredInputModuleResult == Enum.PreferredInput.Touch
	local v1 = nil
	local v2 = nil
	
	if FlagsModule.FoundationInternalTextInputComposerSupport then
		local UseRefResult12 = ReactModule.useRef(IsUsePreferredInputModuleResultMatch)
		UseRefResult12.current = IsUsePreferredInputModuleResultMatch
		v1 = UseRefResult12
		v2 = UseTouchFocusSuppressionModule(IsUsePreferredInputModuleResultMatch)
	end
	local Standard: number = UseTokensModuleResult.Stroke.Standard
	local ScaledCeiled = math.ceil(Standard) * 2
	local ScaledCeiled1 = math.ceil(UseTokensModuleResult.Stroke.Thick) * 2
	local DisabledStyleModule = GetDisabledStyleModule(UseTokensModuleResult.Color.Content.Emphasis, WithDefaultsModuleResult.isDisabled)
	local FontStyle = UseTextInputVariantsModuleResult.textBox.fontStyle
	local FontSize = FontStyle.FontSize
	local LineHeight = FontStyle.LineHeight
	local UseResult3 = ReactModule.useCallback(function(SelectionStart)
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy)
		if UseRefResult.current then
			UseRefResult.current.SelectionStart = SelectionStart
		end
		if UseRefResult1.current then
			UseRefResult1.current.SelectionStart = SelectionStart
		end
	end, {})
	local UseResult4 = ReactModule.useCallback(function(CursorPosition)
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy)
		if UseRefResult.current then
			UseRefResult.current.CursorPosition = CursorPosition
		end
		if UseRefResult1.current then
			UseRefResult1.current.CursorPosition = CursorPosition
		end
	end, {})
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy), UseResult3 (copy), UseResult4 (copy)
		local Current = UseRefResult.current or UseRefResult1.current
		
		if Current == nil or Current.Parent == nil then return end
		local Length = utf8.len(Current.Text)
		
		if Length then
			UseResult3(0)
			UseResult4(Length + 1)
		end
	end, { UseResult3, UseResult4 })
	local UseResult6 = ReactModule.useCallback(function(p3)
		-- upvalues: FlagsModule (upval), v2 (ref), HasMaxLines (copy), IsUsePreferredInputModuleResultMatch (copy), UseStateResult1 (copy), UseRefResult (copy), UseRefResult8 (copy), UseStateResult2_1 (copy), UseRefResult1 (copy), WithDefaultsModuleResult (copy), InputFocusBehaviorModule (upval), UseResult5 (copy)
		if FlagsModule.FoundationInternalTextInputComposerSupport and v2 then
			if not p3 then
				v2.clear()
			elseif v2.consumeSuppression() then return end
		end
		if FlagsModule.FoundationInternalTextInputComposerSupport and HasMaxLines and IsUsePreferredInputModuleResultMatch and not UseStateResult1 then
			if UseRefResult.current and UseRefResult.current.Parent then
				UseRefResult8.current = UseRefResult.current.Text
			end
			UseStateResult2_1(true)
			
			return
		else
			local Current = FlagsModule.FoundationInternalTextInputComposerSupport and UseRefResult1.current or UseRefResult.current
			
			if Current == nil then return end
			Current:CaptureFocus()
			
			if WithDefaultsModuleResult.focusBehavior == InputFocusBehaviorModule.Highlight then
				task.spawn(UseResult5)
			end
		end
	end, {
		UseResult5, WithDefaultsModuleResult.focusBehavior, HasMaxLines,
		IsUsePreferredInputModuleResultMatch, UseStateResult1, v2
	})
	local UseResult7 = ReactModule.useCallback(function()
		-- upvalues: FlagsModule (upval), UseResult6 (copy)
		if FlagsModule.FoundationInternalTextInputComposerSupport then
			UseResult6(true)
			
			return
		else
			UseResult6()
		end
	end, { UseResult6 })
	local UseResult8 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), FlagsModule (upval), HasMaxLines (copy), v1 (ref), UseRefResult1 (copy), UseStateResult2_1 (copy), UseResult (copy), v2 (ref)
		if UseRefResult.current then
			UseRefResult.current:ReleaseFocus()
		end
		if FlagsModule.FoundationInternalTextInputComposerSupport then
			local IsFocused = HasMaxLines and (v1 ~= nil and (v1.current and (UseRefResult1.current ~= nil and UseRefResult1.current:IsFocused())))
			
			if UseRefResult1.current then
				UseRefResult1.current:ReleaseFocus()
			end
			if not IsFocused then
				UseStateResult2_1(false)
			end
			UseResult(false)
			
			if v2 then
				v2.suppress()
			end
		end
	end, { UseResult, HasMaxLines, v1, v2 })
	
	if FlagsModule.FoundationInternalTextInputComposerSupport then
		local UseRefResult13 = ReactModule.useRef(WithDefaultsModuleResult.isDisabled == true)
		ReactModule.useEffect(function()
			-- upvalues: WithDefaultsModuleResult (copy), UseRefResult13 (copy), HasMaxLines (copy), IsUsePreferredInputModuleResultMatch (copy), UseRefResult1 (copy), UseRefResult (copy), UseStateResult2_1 (copy), UseResult (copy)
			local IsIsDisabled = WithDefaultsModuleResult.isDisabled == true
			
			if IsIsDisabled == UseRefResult13.current then return end
			UseRefResult13.current = IsIsDisabled
			local IsFocused = IsIsDisabled and (HasMaxLines and (IsUsePreferredInputModuleResultMatch and (UseRefResult1.current ~= nil and UseRefResult1.current:IsFocused())))
			for _, TextBox in { UseRefResult.current, UseRefResult1.current } do
				if TextBox ~= nil then
					if IsIsDisabled then
						TextBox.TextEditable = false
						TextBox.Active = false
						TextBox:ReleaseFocus()
					else
						TextBox.TextEditable = true
						TextBox.Active = true
					end
				end
			end
			if IsIsDisabled then
				if not IsFocused then
					UseStateResult2_1(false)
				end
				UseResult(false)
			end
		end, {
			WithDefaultsModuleResult.isDisabled,
			IsUsePreferredInputModuleResultMatch,
			HasMaxLines,
			UseResult
		})
	end
	local UseResult9 = ReactModule.useCallback(function()
		-- upvalues: FlagsModule (upval), UseRefResult1 (copy), UseRefResult (copy)
		local Current = FlagsModule.FoundationInternalTextInputComposerSupport and UseRefResult1.current or UseRefResult.current
		
		return if Current then Current:IsFocused() else nil
	end, {})
	local UseResult10 = ReactModule.useCallback(function()
		-- upvalues: FlagsModule (upval), UseRefResult1 (copy), UseRefResult (copy)
		local Current = FlagsModule.FoundationInternalTextInputComposerSupport and UseRefResult1.current or UseRefResult.current
		
		return if Current then Current.SelectionStart else nil
	end, {})
	local UseResult11 = ReactModule.useCallback(function()
		-- upvalues: FlagsModule (upval), UseRefResult1 (copy), UseRefResult (copy)
		local Current = FlagsModule.FoundationInternalTextInputComposerSupport and UseRefResult1.current or UseRefResult.current
		
		return if Current then Current.CursorPosition else nil
	end, {})
	local UseResult12 = ReactModule.useCallback(function()
		-- upvalues: FlagsModule (upval), UseRefResult1 (copy), UseRefResult (copy)
		local Current = FlagsModule.FoundationInternalTextInputComposerSupport and UseRefResult1.current or UseRefResult.current
		
		if Current then
			Current.Text = ""
		end
	end, {})
	ReactModule.useImperativeHandle(p2, function()
		-- upvalues: UseResult9 (copy), UseResult6 (copy), UseResult8 (copy), UseResult10 (copy), UseResult11 (copy), UseResult4 (copy), UseResult3 (copy)
		return {
			getIsFocused = UseResult9,
			focus = UseResult6,
			releaseFocus = UseResult8,
			getSelectionStart = UseResult10,
			getCursorPosition = UseResult11,
			setCursorPosition = UseResult4,
			setSelectionStart = UseResult3
		}
	end, {
		UseResult11, UseResult9, UseResult10, UseResult6, UseResult8, UseResult4,
		UseResult3
	})
	local Callback1 = nil
	local Callback4 = nil
	local Callback3 = nil
	local Callback2 = nil
	
	if FlagsModule.FoundationInternalTextInputComposerSupport then
		Callback1 = ReactModule.useCallback(function(Label)
			-- upvalues: Callback (ref)
			if Callback and Label.AbsoluteSize.X ~= 0 then
				Callback(math.max(0, (math.round((Label.TextBounds.Y - Label.TextSize) / (Label.TextSize * math.max(1, Label.LineHeight))))) + 1)
				
				return
			end
		end, {})
		Callback4 = ReactModule.useCallback(function(Frame)
			-- upvalues: Callback1 (ref), WithDefaultsModuleResult (copy), UseRefResult4 (ref)
			if Callback1 then
				Callback1(Frame)
			end
			local X: number = Frame.AbsoluteSize.X
			
			if WithDefaultsModuleResult.onTextBoxWidthChanged and UseRefResult4 and X > 0 and X ~= UseRefResult4.current then
				UseRefResult4.current = X
				WithDefaultsModuleResult.onTextBoxWidthChanged(X)
			end
		end, {
			Callback1,
			WithDefaultsModuleResult.onTextBoxWidthChanged
		})
		Callback3 = ReactModule.useCallback(function(TextBox)
			-- upvalues: UseRefResult5 (ref), UseRefResult6 (ref)
			if not UseRefResult5 or not UseRefResult6 then return end
			local SelectionStart: number = TextBox.SelectionStart
			local CursorPosition: number = TextBox.CursorPosition
			
			if SelectionStart >= 1 and CursorPosition >= 1 and SelectionStart ~= CursorPosition then
				local UseRefResult = UseRefResult6
				UseRefResult.current += 1
				UseRefResult5.current = {
					startPosition = math.min(SelectionStart, CursorPosition),
					endPosition = math.max(SelectionStart, CursorPosition)
				}
				
				return
			end
			if UseRefResult5.current ~= nil then
				local UseRefResult = UseRefResult6
				UseRefResult.current += 1
				local Current = UseRefResult6.current
				task.defer(function()
					-- upvalues: UseRefResult6 (upval), Current (copy), UseRefResult5 (upval)
					if UseRefResult6.current == Current then
						UseRefResult5.current = nil
					end
				end)
			end
		end, {})
		Callback2 = ReactModule.useCallback(function(TextBox, p3): boolean
			-- upvalues: WithDefaultsModuleResult (copy), HasMaxLines (copy), IsUsePreferredInputModuleResultMatch (copy), UserInputService (upval), UseRefResult9 (copy), UseRefResult5 (ref), GetReturnInsertionModule (upval)
			if not WithDefaultsModuleResult.submitOnReturn or not HasMaxLines or IsUsePreferredInputModuleResultMatch or (UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)) then
				return false
			end
			local Current = UseRefResult9.current
			local ReturnInsertionModule = GetReturnInsertionModule(Current, p3, TextBox.CursorPosition, if UseRefResult5 then UseRefResult5.current else nil)
			
			if not ReturnInsertionModule then
				return false
			end
			TextBox.Text = Current
			TextBox.CursorPosition = ReturnInsertionModule.position + #ReturnInsertionModule.replacedText
			
			if ReturnInsertionModule.replacedText ~= "" then
				TextBox.SelectionStart = ReturnInsertionModule.position
			end
			if WithDefaultsModuleResult.onReturnPressed then
				WithDefaultsModuleResult.onReturnPressed()
			end
			return true
		end, {
			WithDefaultsModuleResult.submitOnReturn,
			WithDefaultsModuleResult.onReturnPressed,
			HasMaxLines,
			IsUsePreferredInputModuleResultMatch
		})
	end
	local UseResult13 = ReactModule.useCallback(function(p3)
		-- upvalues: UseRefResult8 (copy), FlagsModule (upval), WithDefaultsModuleResult (copy), UseRefResult9 (copy), Callback2 (ref), UseRefResult5 (ref), HasMaxLines (copy), UseRefResult2 (copy), UseRefResult3 (ref), Callback1 (ref)
		if p3 == nil or p3.Parent == nil or UseRefResult8.current ~= "" then return end
		local Text = p3.Text
		
		if FlagsModule.FoundationInternalTextInputComposerSupport and WithDefaultsModuleResult.isDisabled then return end
		if Text == UseRefResult9.current then return end
		if FlagsModule.FoundationInternalTextInputComposerSupport then
			if Callback2 and Callback2(p3, Text) then return end
			if UseRefResult5 then
				UseRefResult5.current = nil
			end
		end
		UseRefResult9.current = Text
		
		if HasMaxLines and UseRefResult2.current then
			UseRefResult2.current.Text = Text
		end
		if FlagsModule.FoundationInternalTextInputComposerSupport and UseRefResult3 and UseRefResult3.current and Callback1 then
			UseRefResult3.current.Text = Text
			Callback1(UseRefResult3.current)
		end
		WithDefaultsModuleResult.onChanged(Text)
	end, {
		WithDefaultsModuleResult.onChanged, WithDefaultsModuleResult.isDisabled,
		HasMaxLines, UseStateResult1, Callback1, Callback2
	})
	local UseRefResult14 = ReactModule.useRef(false)
	local UseResult14 = ReactModule.useCallback(function()
		-- upvalues: WithDefaultsModuleResult (copy), HasMaxLines (copy), IsUsePreferredInputModuleResultMatch (copy), UseRefResult (copy), UseRefResult8 (copy), UseStateResult2_1 (copy), UseResult (copy), InputFocusBehaviorModule (upval), UseRefResult1 (copy), UseRefResult14 (copy)
		if WithDefaultsModuleResult.isDisabled then return end
		if HasMaxLines and IsUsePreferredInputModuleResultMatch then
			if UseRefResult.current and UseRefResult.current.Parent then
				UseRefResult8.current = UseRefResult.current.Text
			end
			UseStateResult2_1(true)
		end
		UseResult(true)
		
		if WithDefaultsModuleResult.onFocus then
			WithDefaultsModuleResult.onFocus()
		end
		local FocusBehavior = WithDefaultsModuleResult.focusBehavior
		
		if FocusBehavior == InputFocusBehaviorModule.Clear then
			UseRefResult8.current = ""
			
			if UseRefResult.current then
				UseRefResult.current.Text = ""
			end
			if UseRefResult1.current then
				UseRefResult1.current.Text = ""
				
				return
			end
		elseif FocusBehavior == InputFocusBehaviorModule.Highlight then
			UseRefResult14.current = true
		end
	end, {
		WithDefaultsModuleResult.onFocus,
		WithDefaultsModuleResult.isDisabled,
		IsUsePreferredInputModuleResultMatch,
		HasMaxLines,
		WithDefaultsModuleResult.focusBehavior
	})
	local UseResult15 = ReactModule.useCallback(function(_, Input)
		-- upvalues: UseRefResult14 (copy)
		if Input.UserInputType == Enum.UserInputType.MouseMovement then
			UseRefResult14.current = false
		end
	end, {})
	local UseResult16 = ReactModule.useCallback(function(_, Input)
		-- upvalues: UseRefResult14 (copy), UseResult5 (copy)
		if not UseRefResult14.current then return end
		UseRefResult14.current = false
		
		if Input.UserInputType == Enum.UserInputType.MouseButton1 then
			UseResult5()
			
			return
		end
	end, { UseResult3, UseResult4, UseResult5 })
	local UseResult17 = ReactModule.useCallback(function(_, p3, p4)
		-- upvalues: UseResult (copy), UseRefResult14 (copy), FlagsModule (upval), UseRefResult5 (ref), HasMaxLines (copy), UseStateResult2_1 (copy), WithDefaultsModuleResult (copy)
		UseResult(false)
		UseRefResult14.current = false
		
		if FlagsModule.FoundationInternalTextInputComposerSupport and UseRefResult5 then
			UseRefResult5.current = nil
		end
		if HasMaxLines then
			UseStateResult2_1(false)
		end
		if WithDefaultsModuleResult.onFocusLost then
			WithDefaultsModuleResult.onFocusLost(p4)
		end
		if p3 and WithDefaultsModuleResult.onReturnPressed then
			WithDefaultsModuleResult.onReturnPressed()
		end
	end, {
		WithDefaultsModuleResult.onReturnPressed,
		HasMaxLines,
		WithDefaultsModuleResult.onFocusLost
	})
	local UseResult18 = ReactModule.useCallback(function(p3, Current)
		-- upvalues: UseRefResult10 (copy), WithDefaultsModuleResult (copy)
		UseRefResult10.current = Current
		
		if WithDefaultsModuleResult.onDragStarted then
			WithDefaultsModuleResult.onDragStarted(p3, Current)
		end
	end, { WithDefaultsModuleResult.onDragStarted })
	local UseResult19 = ReactModule.useCallback(function(p3, p4)
		-- upvalues: WithDefaultsModuleResult (copy)
		if WithDefaultsModuleResult.onDrag then
			WithDefaultsModuleResult.onDrag(p3, p4)
		end
	end, { WithDefaultsModuleResult.onDrag })
	local UseResult20 = ReactModule.useCallback(function(p3, Current)
		-- upvalues: UseRefResult10 (copy), UseResult6 (copy), UseResult8 (copy), UseResult (copy), WithDefaultsModuleResult (copy)
		if UseRefResult10.current == Current then
			UseResult6()
		else
			UseResult8()
			UseResult(false)
		end
		UseRefResult10.current = nil
		
		if WithDefaultsModuleResult.onDragEnded then
			WithDefaultsModuleResult.onDragEnded(p3, Current)
		end
	end, { WithDefaultsModuleResult.onDragEnded })
	local UseMemoResult6 = ReactModule.useMemo(function()
		-- upvalues: Container (copy), UseTokensModuleResult (copy)
		return {
			radius = UDim.new(0, Container.radius),
			offset = UseTokensModuleResult.Stroke.Thick,
			borderWidth = UseTokensModuleResult.Stroke.Thick
		}
	end, { UseTokensModuleResult, Container.radius })
	local UseMemoResult7 = ReactModule.useMemo(function()
		-- upvalues: GetMultiLineTextHeightModule (upval), FontSize (copy), Largest (copy), LineHeight (copy)
		return GetMultiLineTextHeightModule(FontSize, Largest, LineHeight)
	end, { FontSize, Largest, LineHeight })
	local UseMemoResult8, UseMemoResult2_1 = ReactModule.useMemo(function()
		-- upvalues: Container (copy), ScaledCeiled (copy), GetMultiLineTextHeightModule (upval), FontSize (copy), LineHeight (copy), UseMemoResult7 (copy)
		local RoundedRatio = math.round((Container.minHeight - ScaledCeiled - GetMultiLineTextHeightModule(FontSize, 1, LineHeight)) * 2) / 2
		
		return {
			top = UDim.new(0, (math.floor(RoundedRatio / 2))),
			bottom = UDim.new(0, (math.ceil(RoundedRatio / 2))),
			left = UDim.new(0, 0),
			right = UDim.new(0, 0)
		}, UseMemoResult7 + math.round(RoundedRatio) + ScaledCeiled
	end, {
		Container.minHeight, ScaledCeiled, ScaledCeiled1, FontSize, UseMemoResult7,
		LineHeight
	})
	local UseMemoResult9 = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult (copy)
		return {
			left = if WithDefaultsModuleResult.horizontalPadding then WithDefaultsModuleResult.horizontalPadding.innerLeft else nil,
			right = if WithDefaultsModuleResult.horizontalPadding then WithDefaultsModuleResult.horizontalPadding.innerRight else nil
		}
	end, { WithDefaultsModuleResult.horizontalPadding })
	local NewOffset = UseMemoResult8.bottom.Offset + UseMemoResult8.top.Offset
	local _UDim2 = UDim2.new(1, 0, 0, UseMemoResult7 + NewOffset)
	local UseBindableModuleResult = nil
	local UseBindableModuleResult1 = nil
	local UseMemoResult = UseMemoResult8
	local UseMemoResult1 = UDim2.new(1, 0, 0, UseMemoResult2_1)
	local UseMemoResult2: UDim2 = _UDim2
	local UseMemoResult3: UDim2 = _UDim2
	
	if FlagsModule.FoundationInternalTextInputComposerSupport then
		UseBindableModuleResult = UseBindableModule(WithDefaultsModuleResult.verticalPadding and WithDefaultsModuleResult.verticalPadding.top or UDim.new(0, 0))
		UseBindableModuleResult1 = UseBindableModule(WithDefaultsModuleResult.verticalPadding and WithDefaultsModuleResult.verticalPadding.bottom or UDim.new(0, 0))
		UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: UseBindableModuleResult (ref), UseBindableModuleResult1 (ref), UseMemoResult8 (copy)
			return {
				top = UseBindableModuleResult:map(function(p3): UDim
					-- upvalues: UseMemoResult8 (upval)
					return UDim.new(0, UseMemoResult8.top.Offset + p3.Offset)
				end),
				bottom = UseBindableModuleResult1:map(function(p3): UDim
					-- upvalues: UseMemoResult8 (upval)
					return UDim.new(0, UseMemoResult8.bottom.Offset + p3.Offset)
				end),
				left = UDim.new(0, 0),
				right = UDim.new(0, 0)
			}
		end, {
			UseMemoResult8,
			UseBindableModuleResult,
			UseBindableModuleResult1
		})
		UseMemoResult1, UseMemoResult2, UseMemoResult3 = ReactModule.useMemo(function()
			-- upvalues: UseBindableModuleResult (ref), UseBindableModuleResult1 (ref), MaxLines (copy), Count (ref), ReactModule (upval), UseMemoResult2_1 (copy), _UDim2 (copy), Largest (copy), Largest1 (copy), GetMultiLineTextHeightModule (upval), FontSize (copy), LineHeight (copy), UseMemoResult7 (copy)
			local Top = UseBindableModuleResult
			local Bottom = UseBindableModuleResult1
			
			if MaxLines and Count then
				local JoinBindingsResult = ReactModule.joinBindings({ count = Count, top = Top, bottom = Bottom })
				
				return JoinBindingsResult:map(function(p3): UDim2
					-- upvalues: Largest (upval), Largest1 (upval), GetMultiLineTextHeightModule (upval), FontSize (upval), LineHeight (upval), UseMemoResult7 (upval), UseMemoResult2_1 (upval)
					return UDim2.new(1, 0, 0, UseMemoResult2_1 + (p3.top.Offset + p3.bottom.Offset) + (GetMultiLineTextHeightModule(FontSize, math.clamp(p3.count, Largest, Largest1), LineHeight) - UseMemoResult7))
				end), JoinBindingsResult:map(function(p3): UDim2
					-- upvalues: Largest (upval), Largest1 (upval), GetMultiLineTextHeightModule (upval), FontSize (upval), LineHeight (upval), UseMemoResult7 (upval), _UDim2 (upval)
					return _UDim2 + UDim2.fromOffset(0, p3.top.Offset + p3.bottom.Offset + (GetMultiLineTextHeightModule(FontSize, math.clamp(p3.count, Largest, Largest1), LineHeight) - UseMemoResult7))
				end), JoinBindingsResult:map(function(p3): UDim2
					-- upvalues: Largest (upval), GetMultiLineTextHeightModule (upval), FontSize (upval), LineHeight (upval), UseMemoResult7 (upval), _UDim2 (upval)
					return _UDim2 + UDim2.fromOffset(0, p3.top.Offset + p3.bottom.Offset + (GetMultiLineTextHeightModule(FontSize, math.max(p3.count, Largest), LineHeight) - UseMemoResult7))
				end)
			else
				local JoinBindingsResult = ReactModule.joinBindings({ top = Top, bottom = Bottom })
				
				return JoinBindingsResult:map(function(p3): UDim2
					-- upvalues: UseMemoResult2_1 (upval)
					return UDim2.new(1, 0, 0, UseMemoResult2_1 + (p3.top.Offset + p3.bottom.Offset))
				end), JoinBindingsResult:map(function(p3): UDim2
					-- upvalues: _UDim2 (upval)
					return _UDim2 + UDim2.fromOffset(0, p3.top.Offset + p3.bottom.Offset)
				end), JoinBindingsResult:map(function(p3): UDim2
					-- upvalues: _UDim2 (upval)
					return _UDim2 + UDim2.fromOffset(0, p3.top.Offset + p3.bottom.Offset)
				end)
			end
		end, {
			MaxLines ~= nil, Count, Largest, Largest1, FontSize, LineHeight,
			UseMemoResult7, UseMemoResult2_1, _UDim2, UseBindableModuleResult,
			UseBindableModuleResult1
		})
	end
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: HasMaxLines (copy)
		return if HasMaxLines then {
			FillDirection = Enum.FillDirection.Vertical,
			ItemLineAlignment = Enum.ItemLineAlignment.Center
		} else nil
	end, { HasMaxLines })
	local VerticalScrollBarInset = FlagsModule.FoundationInternalTextInputComposerSupport and WithDefaultsModuleResult.verticalScrollBarInset or Enum.ScrollBarInset.Always
	local UseMemoResult5 = ReactModule.useMemo(function()
		-- upvalues: HasMaxLines (copy), VerticalScrollBarInset (copy)
		return if HasMaxLines then {
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.fromOffset(0, 0),
			ScrollingDirection = Enum.ScrollingDirection.Y,
			VerticalScrollBarInset = VerticalScrollBarInset
		} else nil
	end, { HasMaxLines, VerticalScrollBarInset })
	local UseResult1 = ReactModule.useCallback(function(Label)
		-- upvalues: FlagsModule (upval), Callback3 (ref), UseRefResult7 (copy), UseRefResult2 (copy), TruncateTextToCursorModule (upval), UseMemoResult8 (copy), UseBindableModuleResult (ref), UseBindableModuleResult1 (ref)
		if FlagsModule.FoundationInternalTextInputComposerSupport and Callback3 then
			Callback3(Label)
		end
		local Current = UseRefResult7.current
		local Current1 = UseRefResult2.current
		
		if Current == nil or Current1 == nil then return end
		local ScaledTextSize = Label.TextSize * Label.LineHeight
		local Y = Current.CanvasPosition.Y
		Current1.Text = TruncateTextToCursorModule(Label)
		local Y1 = Current1.TextBounds.Y
		local Offset = UseMemoResult8.top.Offset
		local Offset1 = UseMemoResult8.bottom.Offset
		
		if FlagsModule.FoundationInternalTextInputComposerSupport then
			if UseBindableModuleResult then
				Offset += UseBindableModuleResult:getValue().Offset
			end
			if UseBindableModuleResult1 then
				Offset1 += UseBindableModuleResult1:getValue().Offset
			end
		end
		local Y2 = if FlagsModule.FoundationInternalTextInputComposerSupport then Y else Y - Offset + Offset1
		local YDelta = Y + Current.AbsoluteSize.Y - Offset - Offset1
		
		if Y1 - ScaledTextSize < Y2 then
			Current.CanvasPosition += Vector2.new(0, Y1 - ScaledTextSize - Y2)
		end
		if YDelta < Y1 then
			Current.CanvasPosition += Vector2.new(0, Y1 - YDelta)
		end
	end, {
		UseMemoResult8,
		Callback3,
		UseBindableModuleResult,
		UseBindableModuleResult1
	})
	local HasMaxLines1 = MaxLines ~= nil
	local UseResult2 = nil
	
	if FlagsModule.FoundationInternalTextInputComposerSupport then
		ReactModule.useLayoutEffect(function()
			-- upvalues: UseRefResult3 (ref), Callback4 (ref)
			if UseRefResult3 and UseRefResult3.current and Callback4 then
				Callback4(UseRefResult3.current)
			end
		end, { HasMaxLines1, UseStateResult1, Callback4 })
		UseResult2 = ReactModule.useCallback(function(TextBox)
			-- upvalues: UseResult1 (copy)
			if TextBox:IsFocused() then
				TextBox.CursorPosition = TextBox.CursorPosition
				UseResult1(TextBox)
				
				return
			end
		end, { UseResult1 })
	end
	local UseResult21 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult7 (copy), UseRefResult11 (copy)
		if Current ~= nil then
			UseRefResult7.current = Current
			Current.ClipsDescendants = true
			Current.CanvasPosition = UseRefResult11.current
			
			return
		end
	end, {})
	local UseResult22 = ReactModule.useCallback(function(TextBox)
		-- upvalues: UseRefResult8 (copy), FlagsModule (upval), UseRefResult7 (copy)
		if TextBox then
			TextBox.Text = UseRefResult8.current
			UseRefResult8.current = ""
			
			if FlagsModule.FoundationInternalTextInputComposerSupport and UseRefResult7.current then
				UseRefResult7.current.CanvasPosition = Vector2.zero
			end
			task.delay(0, function()
				-- upvalues: TextBox (copy)
				if TextBox.Parent ~= nil then
					TextBox:CaptureFocus()
				end
			end)
		end
	end, {})
	local UseResult23 = ReactModule.useCallback(function(ScrollFrame)
		-- upvalues: UseRefResult11 (copy)
		UseRefResult11.current = ScrollFrame.CanvasPosition
	end, {})
	local UseMemoResult10 = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult (copy), ReactModule (upval), UseResult18 (copy), UseResult19 (copy), UseResult20 (copy), UseStateResult (copy)
		return if WithDefaultsModuleResult.onDragStarted or WithDefaultsModuleResult.onDrag or WithDefaultsModuleResult.onDragEnded then ReactModule.createElement("UIDragDetector", {
			DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
			[ReactModule.Event.DragStart] = UseResult18,
			[ReactModule.Event.DragContinue] = UseResult19,
			[ReactModule.Event.DragEnd] = UseResult20,
			Enabled = not UseStateResult and not WithDefaultsModuleResult.isDisabled
		}) else nil
	end, {
		UseResult18,
		UseResult19,
		UseResult20,
		UseStateResult,
		WithDefaultsModuleResult.isDisabled
	})
	local UseBindableModuleResult2 = UseBindableModule(WithDefaultsModuleResult.horizontalPadding and WithDefaultsModuleResult.horizontalPadding.left or UDim.new(0, 0))
	local UseBindableModuleResult3 = UseBindableModule(WithDefaultsModuleResult.horizontalPadding and WithDefaultsModuleResult.horizontalPadding.right or UDim.new(0, 0))
	local UseMemoResult11 = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult (copy), Container (copy), UseTokensModuleResult (copy)
		return if WithDefaultsModuleResult.hasClearButton then UDim2.fromOffset(0, (Container.minHeight - UseTokensModuleResult.Stroke.Standard) / 2) else nil
	end, {
		WithDefaultsModuleResult.hasClearButton,
		Container.minHeight,
		UseTokensModuleResult.Stroke.Standard
	})
	local UseComposedRefResult = ReactUtilsModule.useComposedRef(UseRefResult1, UseResult22)
	local Element = if MaxLines then ReactModule.createElement(MemoResult, {
		isBoundsChecker = true,
		boundsText = WithDefaultsModuleResult.text,
		fontStyle = FontStyle,
		Size = UDim2.new(1, 0, 0, (math.max(10000, GetMultiLineTextHeightModule(FontSize, Largest1 + 1, LineHeight)))),
		ref = UseRefResult3,
		onTextChanged = Callback1,
		onAbsoluteSizeChanged = Callback4
	}) else nil
	local ManualFocusRelease = if FlagsModule.FoundationInternalTextInputComposerSupport then WithDefaultsModuleResult.manualFocusRelease else nil
	local HasMaxLines2: boolean = FlagsModule.FoundationInternalTextInputComposerSupport and MaxLines ~= nil
	local Element1 = if UseStateResult1 then nil else ReactModule.createElement(MemoResult, {
		text = WithDefaultsModuleResult.text,
		placeholder = WithDefaultsModuleResult.placeholder,
		textInputType = WithDefaultsModuleResult.textInputType,
		fontStyle = FontStyle,
		textStyle = DisabledStyleModule,
		isMultiLine = HasMaxLines,
		isDisabled = WithDefaultsModuleResult.isDisabled,
		manualFocusRelease = ManualFocusRelease,
		ref = UseRefResult,
		tag = `{UseStyleTagsModuleResult or ""} data-testid={WithDefaultsModuleResult.testId}--textbox`,
		Interactable = if UseMemoResult10 == nil then nil else UseBindingResult,
		Size = if HasMaxLines2 then UDim2.fromScale(1, 1) elseif HasMaxLines then UseMemoResult2 else nil,
		automaticSize = if HasMaxLines2 then nil else MapBindableModule(WithDefaultsModuleResult.text, function(p3)
			-- upvalues: HasMaxLines (copy), UseStateResult1 (copy)
			return if HasMaxLines and not UseStateResult1 and p3 ~= "" then Enum.AutomaticSize.Y else nil
		end),
		padding = if HasMaxLines2 then nil else UseMemoResult,
		onFocusGained = UseResult14,
		onFocusLost = if HasMaxLines and IsUsePreferredInputModuleResultMatch then nil else UseResult17,
		onTextChanged = UseResult13,
		onCursorPositionChanged = if HasMaxLines then UseResult1 else nil,
		onSelectionStartChanged = if HasMaxLines then Callback3 else nil,
		onInputChanged = UseResult15,
		onInputEnded = UseResult16,
		onAbsoluteSizeChanged = if MaxLines then UseResult2 else nil
	}, {
		BoundsChecker = if HasMaxLines then ReactModule.createElement(MemoResult, {
			isBoundsChecker = true,
			fontStyle = FontStyle,
			textStyle = DisabledStyleModule,
			Size = if HasMaxLines2 then UDim2.fromScale(1, 1) else UDim2.new(1, 0, 1, NewOffset),
			ref = UseRefResult2
		}) else nil,
		AutoGrowMeasurer = Element
	})
	local Element2 = if HasMaxLines and UseStateResult1 then ReactModule.createElement(MemoResult, {
		text = WithDefaultsModuleResult.text,
		placeholder = WithDefaultsModuleResult.placeholder,
		textInputType = WithDefaultsModuleResult.textInputType,
		fontStyle = FontStyle,
		textStyle = DisabledStyleModule,
		isMultiLine = HasMaxLines,
		isDisabled = WithDefaultsModuleResult.isDisabled,
		manualFocusRelease = ManualFocusRelease,
		padding = UseMemoResult,
		ref = UseComposedRefResult,
		tag = `{UseStyleTagsModuleResult or ""} data-testid={WithDefaultsModuleResult.testId}--mobile-textbox`,
		Interactable = if UseMemoResult10 == nil then nil else UseBindingResult,
		Size = if HasMaxLines2 then UDim2.fromScale(1, 1) else UseMemoResult2,
		onFocusGained = if HasMaxLines2 then UseResult14 else nil,
		onFocusLost = if HasMaxLines and IsUsePreferredInputModuleResultMatch then UseResult17 else nil,
		onTextChanged = UseResult13,
		onCursorPositionChanged = if HasMaxLines then UseResult1 else nil,
		onAbsoluteSizeChanged = if MaxLines then UseResult2 else nil
	}, { AutoGrowMeasurer = Element }) else nil
	local Element3 = if HasMaxLines2 and IsUsePreferredInputModuleResultMatch and not UseStateResult1 and not WithDefaultsModuleResult.isDisabled then ReactModule.createElement(ViewModule, {
		tag = "size-full",
		ZIndex = 2,
		onActivated = UseResult7,
		selection = { Selectable = false },
		stateLayer = { affordance = StateLayerAffordanceModule.None },
		testId = `{WithDefaultsModuleResult.testId}--mobile-focus-target`
	}) else nil
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		ref = WithDefaultsModuleResult.inputRef,
		Size = UseMemoResult1,
		selection = {
			Selectable = WithDefaultsModuleResult.Selectable and not WithDefaultsModuleResult.isDisabled,
			NextSelectionUp = WithDefaultsModuleResult.NextSelectionUp,
			NextSelectionDown = WithDefaultsModuleResult.NextSelectionDown,
			NextSelectionLeft = WithDefaultsModuleResult.NextSelectionLeft,
			NextSelectionRight = WithDefaultsModuleResult.NextSelectionRight
		},
		cursor = UseMemoResult6,
		stroke = if Container.strokeStyle and Container.strokeThickness then {
			Color = Container.strokeStyle.Color3,
			Transparency = if WithDefaultsModuleResult.isDisabled then BlendTransparenciesModule(Container.strokeStyle.Transparency, ConstantsModule.DISABLED_TRANSPARENCY) else Container.strokeStyle.Transparency,
			Thickness = Container.strokeThickness,
			BorderStrokePosition = if UseStateResult then Enum.BorderStrokePosition.Center else Enum.BorderStrokePosition.Inner
		} else nil,
		cornerRadius = if WithDefaultsModuleResult.radius == RadiusModule.Circle then UDim.new(0, (math.ceil(Container.minHeight / 2))) else nil,
		padding = {
			left = UseBindableModuleResult2:map(function(p3): UDim
				-- upvalues: Standard (copy)
				return UDim.new(0, Standard) + p3
			end),
			right = if WithDefaultsModuleResult.trailingElement == nil and WithDefaultsModuleResult.hasClearButton then UDim.new(0, Standard) else UseBindableModuleResult3:map(function(p3): UDim
				-- upvalues: Standard (copy)
				return UDim.new(0, Standard) + p3
			end),
			top = UDim.new(0, Standard),
			bottom = UDim.new(0, Standard)
		},
		onActivated = if WithDefaultsModuleResult.isDisabled then nil else UseResult7,
		isDisabled = WithDefaultsModuleResult.isDisabled,
		backgroundStyle = if WithDefaultsModuleResult.backgroundGradient then GetDisabledStyleModule({ Transparency = 0.001, Color3 = Color3.new(1, 1, 1) }, WithDefaultsModuleResult.isDisabled) elseif Container.bgStyle then GetDisabledStyleModule({
			Color3 = Container.bgStyle.Color3,
			Transparency = Container.bgStyle.Transparency
		}, WithDefaultsModuleResult.isDisabled) else nil,
		stateLayer = { affordance = StateLayerAffordanceModule.None },
		tag = Container.tag,
		testId = `{WithDefaultsModuleResult.testId}--outer-container`
	}), {
		DragDetector = UseMemoResult10,
		Background = WithDefaultsModuleResult.backgroundGradient,
		Leading = if WithDefaultsModuleResult.leadingElement then ReactModule.createElement(ViewModule, {
			LayoutOrder = 1,
			tag = "size-0-full auto-x",
			GroupTransparency = if WithDefaultsModuleResult.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else nil,
			testId = `{WithDefaultsModuleResult.testId}--leading`
		}, WithDefaultsModuleResult.leadingElement) else nil,
		TextBoxWrapper = ReactModule.createElement(if HasMaxLines then ScrollViewModule else ViewModule, {
			LayoutOrder = 2,
			tag = "fill size-full clip",
			selection = { Selectable = false },
			scroll = UseMemoResult5,
			layout = UseMemoResult4,
			onCanvasPositionChanged = if HasMaxLines then UseResult23 else nil,
			scrollingFrameRef = if HasMaxLines then UseResult21 else nil,
			padding = UseMemoResult9,
			testId = `{WithDefaultsModuleResult.testId}--textbox-wrapper`
		}, if HasMaxLines2 then {
			TextContent = ReactModule.createElement(ViewModule, {
				Size = if UseStateResult1 then UseMemoResult2 else UseMemoResult3,
				padding = if UseStateResult1 then nil else UseMemoResult,
				testId = `{WithDefaultsModuleResult.testId}--text-content`
			}, {
				TextBox = Element1,
				MobileFocusTarget = Element3,
				MobileTextBox = Element2
			})
		} else { TextBox = Element1, MobileTextBox = Element2 }),
		Clear = if WithDefaultsModuleResult.hasClearButton then ReactModule.createElement(ViewModule, {
			LayoutOrder = 3,
			isDisabled = WithDefaultsModuleResult.isDisabled,
			GroupTransparency = if WithDefaultsModuleResult.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else nil,
			Visible = MapBindableModule(WithDefaultsModuleResult.text, function(p3): boolean
				return p3 ~= ""
			end),
			tag = UseTextInputVariantsModuleResult.clearButton.tag
		}, {
			ClearButton = ReactModule.createElement(ViewModule, {
				tag = "anchor-center-left auto-xy",
				onActivated = UseResult12,
				padding = UDim.new(0, UseTextInputVariantsModuleResult.clearButton.padding),
				Position = UseMemoResult11,
				stateLayer = { affordance = StateLayerAffordanceModule.None },
				testId = `{WithDefaultsModuleResult.testId}--clear-button`
			}, {
				Icon = ReactModule.createElement(IconModule, { name = UseTextInputVariantsModuleResult.clearButton.icon })
			})
		}) else nil,
		Trailing = if WithDefaultsModuleResult.trailingElement then ReactModule.createElement(ViewModule, {
			LayoutOrder = 4,
			tag = "size-0-full auto-x",
			GroupTransparency = if WithDefaultsModuleResult.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else nil,
			testId = `{WithDefaultsModuleResult.testId}--trailing`
		}, WithDefaultsModuleResult.trailingElement) else nil
	})
end))