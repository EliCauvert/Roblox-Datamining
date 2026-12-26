-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Text = FoundationModule.Text
local ResponsiveModule = require(Parent.Responsive)

return function(Label)
	-- upvalues: UseTokensFunction (copy), ResponsiveModule (copy), ReactModule (copy), Text (copy)
	local UseTokensResult = UseTokensFunction()
	local IsUseOrientationResultMatch = ResponsiveModule.useOrientation() == ResponsiveModule.BreakpointConfig.Enum.Portrait
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = Label.LayoutOrder
	}, {
		ItemCardFooterLayout = ReactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			Padding = UDim.new(0, UseTokensResult.Gap.XSmall)
		}),
		ItemCardFooterInfo = if Label.title then ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = 1,
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y
		}, {
			ItemCardFooterInfoLayout = ReactModule.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Left,
				Padding = UDim.new(0, UseTokensResult.Gap.XXSmall)
			}),
			ItemCardFooterInfoTitle = if Label.title then ReactModule.createElement(Text, {
				LayoutOrder = 1,
				textStyle = UseTokensResult.Color.Content.Emphasis,
				fontStyle = if IsUseOrientationResultMatch then UseTokensResult.Typography.CaptionSmall else UseTokensResult.Typography.CaptionMedium,
				Text = Label.title,
				TextXAlignment = if Label.TextXAlignment then Label.TextXAlignment else Enum.TextXAlignment.Left,
				Size = UDim2.fromScale(1, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				TextTruncate = Enum.TextTruncate.SplitWord
			}) else nil
		}) else nil
	})
end