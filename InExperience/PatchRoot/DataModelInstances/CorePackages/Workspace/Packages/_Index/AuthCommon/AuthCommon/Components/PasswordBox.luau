-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.5ms ]]

local UserInputService = game:GetService("UserInputService")
local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local RoactRoduxModule = require(Parent.RoactRodux)
local RoactAppExperimentModule = require(Parent.RoactAppExperiment)
local RoactModule = require(Parent.Roact)
local UIBloxModule = require(Parent.UIBlox)
local NormalizeFontFaceFunction = require(Parent.Foundation).Utility.normalizeFontFace
local WithStyleFunction = UIBloxModule.Style.withStyle
local ImageSetLabel = UIBloxModule.Core.ImageSet.ImageSetLabel
local GetImageDataFunction = require(Parent.RobloxAppAssets).GetImageData
local AreaTestModule = require(AuthCommon.Utils.AreaTest)
local WithSelectionCursorProviderFunction = UIBloxModule.App.SelectionImage.withSelectionCursorProvider
local CursorKind = UIBloxModule.App.SelectionImage.CursorKind
local OpenTypeSupport = UIBloxModule.Utility.OpenTypeSupport
local GetFFlagLuaAppFixSelectionCursorFunction = require(Parent.SharedFlags).GetFFlagLuaAppFixSelectionCursor
local GetFFlagEnableTextFieldContentTypeFunction = require(Parent.SharedFlags).GetFFlagEnableTextFieldContentType
local GetFFlagLuaAppEnableOpenTypeSupportFunction = require(Parent.SharedFlags).GetFFlagLuaAppEnableOpenTypeSupport
local GuiObjectInputSinkEngineFeature = game:GetEngineFeature("GuiObjectInputSink")
local EnableKeyboardVisibilityCheckOnPasswordFocus = game:DefineFastFlag("EnableKeyboardVisibilityCheckOnPasswordFocus", false)
local EnableAndroidPasswordSuggestionEngineFeature = game:GetEngineFeature("EnableAndroidPasswordSuggestion")
local FFlagAndroidPasswordSuggestionExperimentEnrollmentBypass = require(Parent.SharedFlags).FFlagAndroidPasswordSuggestionExperimentEnrollmentBypass
local FStringLuaMultiPageSignupIxpLayer = require(Parent.SharedFlags).FStringLuaMultiPageSignupIxpLayer
local PasswordBox = RoactModule.PureComponent:extend("PasswordBox")

function PasswordBox.init(p1)
	-- upvalues: RoactModule (copy), AreaTestModule (copy), EnableKeyboardVisibilityCheckOnPasswordFocus (copy), UserInputService (copy)
	p1.state = { hidePassword = true, containerSize = Vector2.new(0, 0) }
	
	function p1.getHidePassword()
		-- upvalues: p1 (copy)
		local Props = p1.props
		
		return if Props.hidePassword == nil then p1.state.hidePassword else Props.hidePassword
	end
	
	p1.isMounted = false
	p1.passwordBoxRef = RoactModule.createRef()
	local Ref = RoactModule.createRef()
	
	function p1.getPasswordTextBoxRef()
		-- upvalues: p1 (copy), Ref (copy)
		return p1.props.TextBoxRef or Ref
	end
	
	function p1.isTouchPositionInPasswordBox(p2)
		-- upvalues: p1 (copy), AreaTestModule (upval)
		if p1.passwordBoxRef.current then
			local AbsolutePosition = p1.passwordBoxRef.current.AbsolutePosition
			
			return AreaTestModule.IsPointInRect(Rect.new(AbsolutePosition, AbsolutePosition + p1.passwordBoxRef.current.AbsoluteSize), p2)
		else
			return false
		end
	end
	
	p1.tapBeganInTextbox = false
	
	function p1.tapEventBegan(Position, _)
		-- upvalues: p1 (copy), EnableKeyboardVisibilityCheckOnPasswordFocus (upval), UserInputService (upval)
		local Props = p1.props
		
		if Props.CentralOverlayBlocksInput and Props.centralOverlay and Props.centralOverlay.OverlayType ~= nil then return end
		if EnableKeyboardVisibilityCheckOnPasswordFocus and not UserInputService.OnScreenKeyboardVisible then return end
		p1.tapBeganInTextbox = p1.isTouchPositionInPasswordBox(Position)
		local Current = p1.getPasswordTextBoxRef().current
		local FocusedTextBox = UserInputService:GetFocusedTextBox()
		
		if Current and FocusedTextBox ~= Current and p1.tapBeganInTextbox and Props.CaptureFocusOnTapStart then
			if FocusedTextBox then
				FocusedTextBox:ReleaseFocus()
			end
			Current:CaptureFocus()
		end
	end
	
	function p1.tapEventEnded(Position, _)
		-- upvalues: p1 (copy), UserInputService (upval)
		if p1.tapBeganInTextbox then
			p1.tapBeganInTextbox = false
			
			return
		end
		local FocusedTextBox = UserInputService:GetFocusedTextBox()
		local Current = p1.getPasswordTextBoxRef().current
		
		if not FocusedTextBox or FocusedTextBox ~= Current then return end
		if not p1.isTouchPositionInPasswordBox(Position) then
			Current:ReleaseFocus()
		end
	end
	
	function p1.onAbsoluteSizeChanged(Frame)
		-- upvalues: p1 (copy)
		local ContainerSize = p1.state.containerSize
		local AbsoluteSize = Frame.AbsoluteSize
		
		if AbsoluteSize.X > 0 and AbsoluteSize.Y > 0 and ContainerSize ~= AbsoluteSize then
			spawn(function()
				-- upvalues: p1 (upval), AbsoluteSize (copy)
				if p1.isMounted then
					p1:setState({ containerSize = AbsoluteSize })
				end
			end)
		end
	end
	
	function p1:onTogglerActivated()
		-- upvalues: p1 (copy)
		local OnToggleCallbackFunction: (any) -> () = p1.props.onToggleCallback
		local HidePassword = p1.getHidePassword()
		
		if OnToggleCallbackFunction then
			OnToggleCallbackFunction(HidePassword)
		end
		if p1.isMounted then
			p1:setState({ hidePassword = not HidePassword })
		end
	end
	
	function p1.shouldTakeInput(Input): boolean
		-- upvalues: p1 (copy)
		local Props = p1.props
		
		if Props.Disabled then
			return false
		else
			local IsUserInputTypeMatch: boolean = Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch
			
			return not Props.ManualFocusRelease and IsUserInputTypeMatch
		end
	end
end

PasswordBox.defaultProps = {
	PaddingX = 10,
	PaddingY = 7,
	ClearTextOnFocus = false,
	IsKeyboardOverlayUsed = true,
	TextXAlignment = Enum.TextXAlignment.Left
}

function PasswordBox.didMount(p1)
	-- upvalues: UserInputService (copy)
	local Props = p1.props
	p1.isMounted = true
	
	if Props.IsKeyboardOverlayUsed then
		p1.inputBeganConnection = UserInputService.InputBegan:Connect(function(Input, GameProcessed)
			-- upvalues: p1 (copy)
			if p1.shouldTakeInput(Input) then
				p1.tapEventBegan(Input.Position, GameProcessed)
			end
		end)
		p1.inputEndedConnection = UserInputService.InputEnded:Connect(function(Input, GameProcessed)
			-- upvalues: p1 (copy)
			if p1.shouldTakeInput(Input) then
				p1.tapEventEnded(Input.Position, GameProcessed)
			end
		end)
	end
end

function PasswordBox.willUnmount(p1)
	local Props = p1.props
	p1.isMounted = false
	
	if Props.IsKeyboardOverlayUsed then
		if p1.inputBeganConnection then
			p1.inputBeganConnection:disconnect()
		end
		if p1.inputEndedConnection then
			p1.inputEndedConnection:disconnect()
		end
	end
end

function PasswordBox.render(p1)
	-- upvalues: GetFFlagLuaAppFixSelectionCursorFunction (copy), WithSelectionCursorProviderFunction (copy)
	if GetFFlagLuaAppFixSelectionCursorFunction() then
		return WithSelectionCursorProviderFunction(function(p2)
			-- upvalues: p1 (copy)
			return p1:renderWithSelectionCursor(p2)
		end)
	else
		return p1:renderWithSelectionCursor(nil)
	end
end

function PasswordBox.renderWithSelectionCursor(p1, Callback)
	-- upvalues: EnableAndroidPasswordSuggestionEngineFeature (copy), GetFFlagEnableTextFieldContentTypeFunction (copy), WithStyleFunction (copy), GetFFlagLuaAppFixSelectionCursorFunction (copy), CursorKind (copy), RoactModule (copy), ImageSetLabel (copy), GetImageDataFunction (copy), NormalizeFontFaceFunction (copy), GuiObjectInputSinkEngineFeature (copy), GetFFlagLuaAppEnableOpenTypeSupportFunction (copy), OpenTypeSupport (copy)
	local Props = p1.props
	local Size = Props.Size
	local Position = Props.Position
	local LayoutOrder = Props.LayoutOrder
	local Text = Props.Text
	local TextSize = Props.TextSize
	local PlaceholderText = Props.PlaceholderText
	local TextXAlignment = Props.TextXAlignment
	local TextColor = Props.TextColor
	local PlaceholderColor = Props.PlaceholderColor
	local ClearTextOnFocus = Props.ClearTextOnFocus
	local Color = Props.Color
	local Transparency = Props.Transparency
	local TextTransparency = Props.TextTransparency
	local ReturnKeyType = Props.ReturnKeyType
	local NextSelectionDown = Props.NextSelectionDown
	local NextSelectionLeft = Props.NextSelectionLeft
	local NextSelectionRight = Props.NextSelectionRight
	local NextSelectionUp = Props.NextSelectionUp
	local PaddingX = Props.PaddingX
	local PaddingY = Props.PaddingY
	local HidePassword = p1.getHidePassword()
	local Y = p1.state.containerSize.Y
	local OnFocused = Props.onFocused
	local OnFocusLost = Props.onFocusLost
	local OnMouseEnter = Props.onMouseEnter
	local OnMouseLeave = Props.onMouseLeave
	local EnablePasswordSuggestion = Props.IsNewPassword and Props.enablePasswordSuggestion
	local NewPassword = EnablePasswordSuggestion and EnableAndroidPasswordSuggestionEngineFeature and Enum.TextInputType.NewPassword or Enum.TextInputType.Password
	local NewPasswordShown = EnablePasswordSuggestion and EnableAndroidPasswordSuggestionEngineFeature and Enum.TextInputType.NewPasswordShown or (GetFFlagEnableTextFieldContentTypeFunction() and Enum.TextInputType.PasswordShown or Enum.TextInputType.NoSuggestions)
	
	return WithStyleFunction(function(p2)
		-- upvalues: GetFFlagLuaAppFixSelectionCursorFunction (upval), Callback (copy), CursorKind (upval), RoactModule (upval), ImageSetLabel (upval), Size (copy), Position (copy), LayoutOrder (copy), GetImageDataFunction (upval), Color (copy), Transparency (copy), p1 (copy), Y (copy), Text (copy), PlaceholderText (copy), PlaceholderColor (copy), NormalizeFontFaceFunction (upval), GuiObjectInputSinkEngineFeature (upval), GetFFlagLuaAppEnableOpenTypeSupportFunction (upval), OpenTypeSupport (upval), TextSize (copy), TextColor (copy), TextTransparency (copy), TextXAlignment (copy), ClearTextOnFocus (copy), Props (copy), HidePassword (copy), NewPassword (copy), NewPasswordShown (copy), ReturnKeyType (copy), NextSelectionDown (copy), NextSelectionLeft (copy), NextSelectionRight (copy), NextSelectionUp (copy), OnFocused (copy), OnFocusLost (copy), OnMouseEnter (copy), OnMouseLeave (copy), PaddingY (copy), PaddingX (copy)
		local CallbackResult = if GetFFlagLuaAppFixSelectionCursorFunction() then Callback(CursorKind.InputButton) else nil
		
		return RoactModule.createElement(ImageSetLabel, {
			Size = Size,
			Position = Position,
			LayoutOrder = LayoutOrder,
			BackgroundTransparency = 1,
			Image = GetImageDataFunction("LuaApp/buttons/buttonFill") or "LuaApp/buttons/buttonFill",
			ImageColor3 = Color,
			ImageTransparency = Transparency,
			BorderSizePixel = 0,
			ScaleType = Enum.ScaleType.Slice,
			SliceCenter = Rect.new(8, 8, 9, 9),
			[RoactModule.Ref] = p1.passwordBoxRef,
			[RoactModule.Change.AbsoluteSize] = p1.onAbsoluteSizeChanged
		}, {
			TextBoxContainer = RoactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, -Y, 1, 0)
			}, {
				TextBox = RoactModule.createElement("TextBox", {
					Size = UDim2.new(1, 0, 1, 0),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					AnchorPoint = Vector2.new(0.5, 0.5),
					Text = Text,
					PlaceholderText = PlaceholderText,
					PlaceholderColor3 = PlaceholderColor,
					FontFace = NormalizeFontFaceFunction(p2.Tokens.Typography.BodyLarge.Font),
					InputSink = if GuiObjectInputSinkEngineFeature then Enum.InputSink.None else nil,
					OpenTypeFeatures = if GetFFlagLuaAppEnableOpenTypeSupportFunction() then OpenTypeSupport:getPasswordStylisticAlternative() else nil,
					TextSize = TextSize,
					TextColor3 = TextColor,
					TextTransparency = TextTransparency,
					TextXAlignment = TextXAlignment,
					TextYAlignment = Enum.TextYAlignment.Center,
					BackgroundTransparency = 1,
					ClearTextOnFocus = ClearTextOnFocus,
					OverlayNativeInput = true,
					ManualFocusRelease = Props.IsKeyboardOverlayUsed,
					ClipsDescendants = true,
					TextInputType = HidePassword and NewPassword or NewPasswordShown,
					ReturnKeyType = ReturnKeyType,
					NextSelectionDown = NextSelectionDown,
					NextSelectionLeft = NextSelectionLeft,
					NextSelectionRight = NextSelectionRight,
					NextSelectionUp = NextSelectionUp,
					SelectionImageObject = CallbackResult,
					[RoactModule.Ref] = p1.getPasswordTextBoxRef(),
					[RoactModule.Change.Text] = Props.onChangeText,
					[RoactModule.Event.ReturnPressedFromOnScreenKeyboard] = Props.onReturnPressedFromOnScreenKeyboard,
					[RoactModule.Event.Focused] = OnFocused,
					[RoactModule.Event.FocusLost] = OnFocusLost,
					[RoactModule.Event.MouseEnter] = OnMouseEnter,
					[RoactModule.Event.MouseLeave] = OnMouseLeave
				}),
				UIPadding = RoactModule.createElement("UIPadding", {
					PaddingTop = UDim.new(0, PaddingY),
					PaddingBottom = UDim.new(0, PaddingY),
					PaddingLeft = UDim.new(0, PaddingX),
					PaddingRight = UDim.new(0, PaddingX)
				})
			}),
			Toggler = RoactModule.createElement("TextButton", {
				Position = UDim2.new(1, 0, 0.5, 0),
				Size = UDim2.new(0, Y, 1, 0),
				AnchorPoint = Vector2.new(1, 0.5),
				Text = "",
				BackgroundTransparency = 1,
				SelectionImageObject = CallbackResult,
				[RoactModule.Event.Activated] = p1.onTogglerActivated
			}, {
				ImageLabel = RoactModule.createElement(ImageSetLabel, {
					BackgroundTransparency = 1,
					Size = UDim2.new(0, 16, 0, 16),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					AnchorPoint = Vector2.new(0.5, 0.5),
					Image = if HidePassword then GetImageDataFunction("LuaApp/icons/actions_privacy_show") or "LuaApp/icons/actions_privacy_show" else GetImageDataFunction("LuaApp/icons/actions_edit_hide") or "LuaApp/icons/actions_edit_hide",
					ImageColor3 = p2.Theme.IconDefault.Color,
					ImageTransparency = p2.Theme.IconDefault.Transparency
				})
			})
		})
	end)
end

local v1 = RoactRoduxModule.connect(function(p1, _)
	return { centralOverlay = p1.CentralOverlay }
end)(PasswordBox)

if EnableAndroidPasswordSuggestionEngineFeature then
	v1 = RoactAppExperimentModule.connectBrowserTrackerLayer({ FStringLuaMultiPageSignupIxpLayer }, function(p1, _)
		-- upvalues: FStringLuaMultiPageSignupIxpLayer (copy), FFlagAndroidPasswordSuggestionExperimentEnrollmentBypass (copy)
		return {
			enablePasswordSuggestion = (p1[FStringLuaMultiPageSignupIxpLayer] or {}).enablePasswordSuggestion or (FFlagAndroidPasswordSuggestionExperimentEnrollmentBypass or false)
		}
	end)(v1)
end
return v1