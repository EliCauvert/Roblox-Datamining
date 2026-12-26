-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local MemoFunction = ReactModule.memo
local ImageSetLabel = require(Parent.UIBlox).Core.ImageSet.ImageSetLabel
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local BaseCellModule = require(script.Parent.BaseCell)
local TestStyle = require(AppChat.SocialLibraries).Components.TestStyle
local _ = require(AppChat.types)
local Data = {
	Text = "titleText",
	primaryIconSize = 32,
	isDisabled = false,
	secondaryIcon = "",
	secondaryIconSize = 24,
	iconCellWidth = 60,
	LayoutOrder = 0,
	showDivider = true,
	Size = UDim2.new(1, 0, 1, 0),
	onActivated = function()
		print("IconWithTextCell onActivated")
	end,
	style = CryoModule.Dictionary.join(TestStyle, { Tokens = { Color = { None = {} } } })
}

return MemoFunction(function(p1)
	-- upvalues: CryoModule (copy), Data (copy), UseTokensFunction (copy), ReactModule (copy), BaseCellModule (copy), ImageSetLabel (copy), NormalizeFontFaceFunction (copy)
	local JoinResult = CryoModule.Dictionary.join(Data, p1)
	local Style = JoinResult.style
	local Theme = Style.Theme
	local StyleFont = Style.Font
	local UseTokensResult = UseTokensFunction()
	local NoPrimaryIcon = JoinResult.primaryIcon == nil
	
	return ReactModule.createElement(BaseCellModule, {
		Size = JoinResult.Size,
		BackgroundColor3 = Theme.BackgroundDefault.Color,
		BackgroundTransparency = Style.Tokens.Color.None.Transparency,
		onPressedBackgroundColor3 = Theme.BackgroundOnPress.Color,
		onPressedBackgroundTransparency = Theme.BackgroundOnPress.Transparency,
		LayoutOrder = JoinResult.LayoutOrder,
		onActivated = JoinResult.onActivated,
		showDivider = JoinResult.showDivider,
		dividerColor3 = Theme.Divider.Color,
		dividerTransparency = Theme.Divider.Transparency,
		isDisabled = JoinResult.isDisabled,
		avatarCircleCellWidth = JoinResult.iconCellWidth,
		testId = p1.testId
	}, {
		leftFrame = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.fromScale(0, 0.5),
			Size = UDim2.new(1, -JoinResult.iconCellWidth, 1, 0)
		}, {
			leftListLayout = ReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center
			}),
			imageFrame = if NoPrimaryIcon then nil else ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				LayoutOrder = 1,
				Size = UDim2.new(0, JoinResult.iconCellWidth, 0, JoinResult.primaryIconSize)
			}, {
				primaryIcon = ReactModule.createElement(ImageSetLabel, {
					BorderSizePixel = 0,
					BackgroundTransparency = 1,
					Position = UDim2.fromScale(0.5, 0.5),
					AnchorPoint = Vector2.new(0.5, 0.5),
					Image = JoinResult.primaryIcon,
					Size = UDim2.new(0, JoinResult.primaryIconSize, 0, JoinResult.primaryIconSize),
					ImageColor3 = Theme.IconEmphasis.Color
				})
			}),
			text = ReactModule.createElement("TextLabel", {
				BackgroundTransparency = 1,
				LayoutOrder = 2,
				Size = UDim2.new(1, if NoPrimaryIcon then 0 else -JoinResult.iconCellWidth, 1, 0),
				Text = JoinResult.Text,
				TextSize = StyleFont.Header2.RelativeSize * StyleFont.BaseSize,
				FontFace = NormalizeFontFaceFunction(UseTokensResult.Typography.TitleLarge.Font),
				TextColor3 = Theme.TextEmphasis.Color,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd
			})
		}),
		rightFrame = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.fromScale(1, 0.5),
			Size = UDim2.fromOffset(JoinResult.iconCellWidth, JoinResult.iconCellWidth)
		}, {
			secondaryIcon = JoinResult.secondaryIcon and ReactModule.createElement("ImageLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromScale(0.5, 0.5),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Image = JoinResult.secondaryIcon,
				Size = UDim2.fromOffset(JoinResult.secondaryIconSize, JoinResult.secondaryIconSize)
			})
		})
	})
end)