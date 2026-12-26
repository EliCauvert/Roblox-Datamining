-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local CryoModule = require(Parent.Cryo)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local UseCountdownBindingFunction = require(Parent.InterventionShared).Hooks.useCountdownBinding
local Images = UIBloxModule.App.ImageSet.Images
local ImageSetLabel = UIBloxModule.Core.ImageSet.ImageSetLabel
local Interactable = UIBloxModule.Core.Control.Interactable
local Data = {
	bodyText = "Chat Disabled",
	defaultCountdownString = "",
	onActivated = function() end,
	contentVerticalAlignment = Enum.VerticalAlignment.Top
}

return function(p1)
	-- upvalues: CryoModule (copy), Data (copy), FoundationModule (copy), UseCountdownBindingFunction (copy), ReactModule (copy), Interactable (copy), ImageSetLabel (copy), Images (copy)
	local UnionResult = CryoModule.Dictionary.union(Data, p1)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseCountdownBindingResult = UseCountdownBindingFunction(UnionResult.endTimestamp, UnionResult.defaultCountdownString)
	local Center = if UnionResult.contentVerticalAlignment == Enum.VerticalAlignment.Center then Enum.TextYAlignment.Center elseif UnionResult.contentVerticalAlignment == Enum.VerticalAlignment.Bottom then Enum.TextYAlignment.Bottom else Enum.TextYAlignment.Top
	
	return ReactModule.createElement(Interactable, {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, 0),
		[ReactModule.Event.Activated] = UnionResult.onActivated,
		ref = UnionResult.navigationTargetRef
	}, {
		uiListLayout = ReactModule.createElement("UIListLayout", {
			Padding = UDim.new(0, UseTokensResult.Gap.Small),
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = UnionResult.contentVerticalAlignment,
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		disabledText = ReactModule.createElement(FoundationModule.Text, {
			BackgroundTransparency = 1,
			TextWrapped = false,
			tag = "fill",
			LayoutOrder = 1,
			Size = UDim2.new(0, 0, 1, 0),
			Text = UnionResult.bodyText,
			fontStyle = CryoModule.Dictionary.join(UseTokensResult.Typography.BodyLarge, { FontSize = UnionResult.contentSize }),
			TextSize = UnionResult.contentSize,
			textStyle = UseTokensResult.Color.System.Alert,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Center,
			TextTruncate = Enum.TextTruncate.AtEnd
		}),
		countdownText = if UnionResult.endTimestamp == nil then nil else ReactModule.createElement(FoundationModule.Text, {
			BackgroundTransparency = 1,
			TextWrapped = false,
			LayoutOrder = 2,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.new(0, 0, 1, 0),
			Text = UseCountdownBindingResult,
			fontStyle = CryoModule.Dictionary.join(UseTokensResult.Typography.BodyLarge, { FontSize = UnionResult.contentSize }),
			TextSize = UnionResult.contentSize,
			textStyle = UseTokensResult.Color.Content.Emphasis,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Center
		}),
		icon = ReactModule.createElement(ImageSetLabel, {
			BackgroundTransparency = 1,
			LayoutOrder = 3,
			Size = UDim2.new(0, UnionResult.contentSize, 0, UnionResult.contentSize),
			ImageColor3 = UseTokensResult.Color.System.Alert.Color3,
			ImageTransparency = UseTokensResult.Color.System.Alert.Transparency,
			Image = Images["icons/status/error_large"]
		})
	})
end