-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local RoactModule = require(Parent.Roact)
local UIBloxModule = require(Parent.UIBlox)
local ImageSetLabel = UIBloxModule.Core.ImageSet.ImageSetLabel
local GetImageDataFunction = require(Parent.RobloxAppAssets).GetImageData
local WithSelectionCursorProviderFunction = UIBloxModule.App.SelectionImage.withSelectionCursorProvider
local CursorKind = UIBloxModule.App.SelectionImage.CursorKind
local OpenTypeSupport = UIBloxModule.Utility.OpenTypeSupport
local GetFFlagLuaAppFixSelectionCursorFunction = require(Parent.SharedFlags).GetFFlagLuaAppFixSelectionCursor
local GenericTextBox = RoactModule.PureComponent:extend("GenericTextBox")
local GetFFlagLuaAppEnableOpenTypeSupportFunction = require(Parent.SharedFlags).GetFFlagLuaAppEnableOpenTypeSupport
local EnableAndroidPasswordSuggestionEngineFeature = game:GetEngineFeature("EnableAndroidPasswordSuggestion")
GenericTextBox.defaultProps = { PaddingX = 0, PaddingY = 0 }

function GenericTextBox.render(p1)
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

function GenericTextBox.renderWithSelectionCursor(p1, Callback)
	-- upvalues: GetFFlagLuaAppFixSelectionCursorFunction (copy), CursorKind (copy), GetFFlagLuaAppEnableOpenTypeSupportFunction (copy), EnableAndroidPasswordSuggestionEngineFeature (copy), OpenTypeSupport (copy), RoactModule (copy), ImageSetLabel (copy), GetImageDataFunction (copy)
	local Size = p1.props.Size
	local Position = p1.props.Position
	local LayoutOrder = p1.props.LayoutOrder
	local Text = p1.props.Text
	local PropsFont = p1.props.Font
	local TextSize = p1.props.TextSize
	local PlaceholderText = p1.props.PlaceholderText
	local TextXAlignment = p1.props.TextXAlignment
	local TextColor = p1.props.TextColor
	local PlaceholderColor = p1.props.PlaceholderColor
	local ClearTextOnFocus = p1.props.ClearTextOnFocus
	local TextInputType = p1.props.TextInputType
	local ReturnKeyType = p1.props.ReturnKeyType
	local ManualFocusRelease = p1.props.ManualFocusRelease
	local NextSelectionDown = p1.props.NextSelectionDown
	local NextSelectionLeft = p1.props.NextSelectionLeft
	local NextSelectionRight = p1.props.NextSelectionRight
	local NextSelectionUp = p1.props.NextSelectionUp
	local Color = p1.props.Color
	local Transparency = p1.props.Transparency
	local TextTransparency = p1.props.TextTransparency
	local MaxLength = p1.props.maxLength
	local OnChangeTextFunction = p1.props.onChangeText
	local OnAncestryChanged = p1.props.onAncestryChanged
	local OnReturnPressedFromOnScreenKeyboard = p1.props.onReturnPressedFromOnScreenKeyboard
	local OnFocused = p1.props.onFocused
	local OnFocusLost = p1.props.onFocusLost
	local OnMouseEnter = p1.props.onMouseEnter
	local OnMouseLeave = p1.props.onMouseLeave
	local PaddingX = p1.props.PaddingX
	local PaddingY = p1.props.PaddingY
	local TextBoxRef = p1.props.TextBoxRef
	local CallbackResult = if GetFFlagLuaAppFixSelectionCursorFunction() then Callback(CursorKind.InputButton) else nil
	local PasswordStylisticAlternative = if GetFFlagLuaAppEnableOpenTypeSupportFunction() then if p1.props.openTypeFeatures == nil then if TextInputType == Enum.TextInputType.Password or TextInputType == Enum.TextInputType.PasswordShown or TextInputType == Enum.TextInputType.OneTimePassword or EnableAndroidPasswordSuggestionEngineFeature and TextInputType == Enum.TextInputType.NewPassword then OpenTypeSupport:getPasswordStylisticAlternative() elseif EnableAndroidPasswordSuggestionEngineFeature and TextInputType == Enum.TextInputType.NewPasswordShown then OpenTypeSupport:getPasswordStylisticAlternative() elseif TextInputType == Enum.TextInputType.Username then OpenTypeSupport:getUserNameStylisticAlternative() else nil else p1.props.openTypeFeatures else nil
	
	return RoactModule.createElement(ImageSetLabel, {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = Size,
		Position = Position,
		LayoutOrder = LayoutOrder,
		Image = GetImageDataFunction("LuaApp/buttons/buttonFill") or "LuaApp/buttons/buttonFill",
		ImageColor3 = Color,
		ImageTransparency = Transparency,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(8, 8, 9, 9)
	}, {
		UIPadding = RoactModule.createElement("UIPadding", {
			PaddingTop = UDim.new(0, PaddingY),
			PaddingBottom = UDim.new(0, PaddingY),
			PaddingLeft = UDim.new(0, PaddingX),
			PaddingRight = UDim.new(0, PaddingX)
		}),
		TextBox = RoactModule.createElement("TextBox", {
			Size = UDim2.new(1, 0, 1, 0),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Text = Text,
			PlaceholderText = PlaceholderText,
			PlaceholderColor3 = PlaceholderColor,
			Font = PropsFont,
			TextSize = TextSize,
			TextColor3 = TextColor,
			TextTransparency = TextTransparency,
			TextXAlignment = TextXAlignment,
			TextYAlignment = Enum.TextYAlignment.Center,
			BackgroundTransparency = 1,
			ClearTextOnFocus = ClearTextOnFocus,
			OverlayNativeInput = true,
			ClipsDescendants = true,
			TextInputType = TextInputType,
			ReturnKeyType = ReturnKeyType,
			ManualFocusRelease = ManualFocusRelease,
			NextSelectionDown = NextSelectionDown,
			NextSelectionLeft = NextSelectionLeft,
			NextSelectionRight = NextSelectionRight,
			NextSelectionUp = NextSelectionUp,
			SelectionImageObject = CallbackResult,
			OpenTypeFeatures = PasswordStylisticAlternative or nil,
			RichText = if PasswordStylisticAlternative then true else nil,
			[RoactModule.Ref] = TextBoxRef,
			[RoactModule.Change.Text] = function(p2)
				-- upvalues: MaxLength (copy), OnChangeTextFunction (copy)
				if MaxLength then
					local Segment = string.sub(p2.Text, 1, MaxLength)
					
					if Segment ~= p2.Text then
						p2.Text = Segment
						
						return
					end
				end
				if OnChangeTextFunction then
					OnChangeTextFunction(p2)
				end
			end,
			[RoactModule.Event.AncestryChanged] = OnAncestryChanged,
			[RoactModule.Event.ReturnPressedFromOnScreenKeyboard] = OnReturnPressedFromOnScreenKeyboard,
			[RoactModule.Event.Focused] = OnFocused,
			[RoactModule.Event.FocusLost] = OnFocusLost,
			[RoactModule.Event.MouseEnter] = OnMouseEnter,
			[RoactModule.Event.MouseLeave] = OnMouseLeave
		})
	})
end

return GenericTextBox