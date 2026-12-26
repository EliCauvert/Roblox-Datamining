-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.2ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local RoactModule = require(Parent.Roact)
local _ = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local NormalizeFontFaceFunction = require(Parent.Foundation).Utility.normalizeFontFace
local WithStyleFunction = UIBloxModule.Style.withStyle
local PasswordBoxModule = require(AuthCommon.Components.PasswordBox)
local GenericTextBoxModule = require(AuthCommon.Components.GenericTextBox)
local AuthStatefulRoundCornerBorderModule = require(AuthCommon.Components.AuthStatefulRoundCornerBorder)
local GetFFlagEnableAuthStatefulTextInputUpdatesFunction = require(Parent.SharedFlags).GetFFlagEnableAuthStatefulTextInputUpdates
local FFlagPasswordFieldPlaceholderColorModule = require(AuthCommon.Flags.FFlagPasswordFieldPlaceholderColor)
local FFlagAuthTextInputHideEmptyErrorLabel = require(Parent.SharedFlags).FFlagAuthTextInputHideEmptyErrorLabel
local ExtendResult = RoactModule.PureComponent:extend(script.Name)
ExtendResult.defaultProps = {
	text = "",
	textInputHeight = 30,
	textInputListPadding = 12,
	textInputType = Enum.TextInputType.NoSuggestions,
	borderState = AuthStatefulRoundCornerBorderModule.BorderState.Default
}

function ExtendResult.render(p1)
	-- upvalues: GetFFlagEnableAuthStatefulTextInputUpdatesFunction (copy), FFlagAuthTextInputHideEmptyErrorLabel (copy), WithStyleFunction (copy), RoactModule (copy), NormalizeFontFaceFunction (copy), AuthStatefulRoundCornerBorderModule (copy), PasswordBoxModule (copy), FFlagPasswordFieldPlaceholderColorModule (copy), GenericTextBoxModule (copy)
	local Props = p1.props
	local Text = Props.text
	local TextInputType = Props.textInputType
	local TextInputHeight = Props.textInputHeight
	local TextInputListPadding = if GetFFlagEnableAuthStatefulTextInputUpdatesFunction() then Props.textInputListPadding else 12
	local LayoutOrder = Props.layoutOrder
	local BorderState = Props.borderState
	local PlaceholderText = Props.placeholderText
	local OnChangeTextCallback = Props.onChangeTextCallback
	local OnFocused = Props.onFocused
	local OnFocusLost = Props.onFocusLost
	local LabelText = Props.labelText
	local ErrorText = Props.errorText
	
	if FFlagAuthTextInputHideEmptyErrorLabel and ErrorText == "" then
		ErrorText = nil
	end
	local MaxLength = Props.maxLength
	local IsTextInputTypeMatch = Props.textInputType == Enum.TextInputType.Password
	
	return WithStyleFunction(function(p2)
		-- upvalues: Props (copy), RoactModule (upval), LayoutOrder (copy), TextInputListPadding (copy), LabelText (copy), NormalizeFontFaceFunction (upval), AuthStatefulRoundCornerBorderModule (upval), TextInputHeight (copy), GetFFlagEnableAuthStatefulTextInputUpdatesFunction (upval), BorderState (copy), IsTextInputTypeMatch (copy), PasswordBoxModule (upval), Text (copy), PlaceholderText (copy), FFlagPasswordFieldPlaceholderColorModule (upval), OnChangeTextCallback (copy), GenericTextBoxModule (upval), TextInputType (copy), OnFocused (copy), OnFocusLost (copy), MaxLength (copy), ErrorText (ref)
		local BodyFont = p2.Font.Body.Font
		local ScaledBaseSize = p2.Font.BaseSize * p2.Font.Body.RelativeSize
		local Color = p2.Theme.TextDefault.Color
		local Transparency = p2.Theme.TextDefault.Transparency
		local Color1 = p2.Theme.BackgroundUIContrast.Color
		local Transparency1 = p2.Theme.BackgroundUIContrast.Transparency
		local Color2 = p2.Theme.UIDefault.Color
		local Color3 = p2.Theme.TextEmphasis.Color
		
		if Props.placeholderTextColor then
			Color2 = Props.placeholderTextColor
		end
		if Props.labelTextColor then
			Color3 = Props.labelTextColor
		end
		if Props.textBarColor then
			Color1 = Props.textBarColor
		end
		return RoactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = LayoutOrder,
			Size = UDim2.new(1, 0, 0, 0)
		}, {
			ListLayout = RoactModule.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				Padding = UDim.new(0, TextInputListPadding)
			}),
			TextBoxLabel = LabelText and RoactModule.createElement("TextLabel", {
				LayoutOrder = 1,
				BackgroundTransparency = 1,
				TextWrapped = true,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Text = LabelText,
				FontFace = NormalizeFontFaceFunction(p2.Tokens.Typography.CaptionLarge.Font),
				TextSize = p2.Font.BaseSize * p2.Font.CaptionHeader.RelativeSize,
				TextColor3 = Color3,
				TextTransparency = p2.Theme.TextEmphasis.Transparency,
				TextXAlignment = Enum.TextXAlignment.Left
			}),
			TextBox = RoactModule.createElement(AuthStatefulRoundCornerBorderModule, {
				size = UDim2.new(1, 0, 0, TextInputHeight),
				layoutOrder = if GetFFlagEnableAuthStatefulTextInputUpdatesFunction() then 2 else LayoutOrder,
				borderState = BorderState
			}, {
				PasswordBox = IsTextInputTypeMatch and RoactModule.createElement(PasswordBoxModule, {
					ManualFocusRelease = false,
					CaptureFocusOnTapStart = true,
					LayoutOrder = if GetFFlagEnableAuthStatefulTextInputUpdatesFunction() then nil else 2,
					Size = UDim2.new(1, 0, 1, 0),
					Color = Color1,
					Transparency = Transparency1,
					TextSize = ScaledBaseSize,
					TextColor = Color,
					TextTransparency = Transparency,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = Text,
					PlaceholderText = PlaceholderText,
					PlaceholderColor3 = if FFlagPasswordFieldPlaceholderColorModule then nil else Color2,
					PlaceholderColor = if FFlagPasswordFieldPlaceholderColorModule then Color2 else nil,
					onChangeText = OnChangeTextCallback
				}),
				GenericTextBox = not IsTextInputTypeMatch and RoactModule.createElement(GenericTextBoxModule, {
					ClearTextOnFocus = false,
					PaddingX = 12,
					LayoutOrder = if GetFFlagEnableAuthStatefulTextInputUpdatesFunction() then nil else 2,
					Size = UDim2.new(1, 0, 1, 0),
					Text = Text,
					Font = BodyFont,
					TextSize = ScaledBaseSize,
					TextColor = Color,
					TextTransparency = Transparency,
					TextXAlignment = Enum.TextXAlignment.Left,
					Color = Color1,
					Transparency = Transparency1,
					TextInputType = TextInputType,
					onChangeText = OnChangeTextCallback,
					PlaceholderText = PlaceholderText,
					PlaceholderColor = Color2,
					onFocused = OnFocused,
					onFocusLost = OnFocusLost,
					TextBoxRef = if GetFFlagEnableAuthStatefulTextInputUpdatesFunction then Props.textBoxRef else nil,
					maxLength = MaxLength
				})
			}),
			ErrorText = ErrorText and RoactModule.createElement("TextLabel", {
				LayoutOrder = 3,
				BackgroundTransparency = 1,
				TextWrapped = true,
				Text = ErrorText,
				TextSize = p2.Font.CaptionBody.RelativeSize * p2.Font.BaseSize,
				FontFace = NormalizeFontFaceFunction(p2.Tokens.Typography.TitleLarge.Font),
				TextColor3 = p2.Theme.Alert.Color,
				TextXAlignment = Enum.TextXAlignment.Left,
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.new(1, 0, 0, 0)
			})
		})
	end)
end

return ExtendResult