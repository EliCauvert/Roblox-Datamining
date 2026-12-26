-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace

return function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), NormalizeFontFaceFunction (copy)
	local UseTokensResult = UseTokensFunction()
	local Data = {
		TabsLayout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Top,
			SortOrder = Enum.SortOrder.LayoutOrder,
			HorizontalFlex = Enum.UIFlexAlignment.Fill,
			Padding = UDim.new(0, UseTokensResult.Gap.XSmall)
		})
	}
	local Text = nil
	
	for LayoutOrder, State in p1.states do
		local Emphasis = if State.isSelected then UseTokensResult.Color.Stroke.Emphasis else UseTokensResult.Color.Stroke.Muted
		Data[`{LayoutOrder}-{State.text}`] = ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			BackgroundColor3 = Emphasis.Color3,
			Transparency = Emphasis.Transparency,
			Size = UDim2.new(1, 0, 0, UseTokensResult.Size.Size_150),
			LayoutOrder = LayoutOrder
		})
		
		if State.isSelected then
			Text = State.text
		end
	end
	return ReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = p1.ZIndex
	}, {
		ListLayout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 0)
		}),
		Padding = if p1.paddingTop or p1.paddingBottom or p1.paddingLeft or p1.paddingRight then ReactModule.createElement("UIPadding", {
			PaddingTop = p1.paddingTop,
			PaddingBottom = p1.paddingBottom,
			PaddingLeft = p1.paddingLeft,
			PaddingRight = p1.paddingRight
		}) else nil,
		Tabs = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y
		}, Data),
		Label = if Text then ReactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			TextWrapped = true,
			LayoutOrder = 2,
			Size = UDim2.fromScale(1, 0),
			Text = Text,
			FontFace = NormalizeFontFaceFunction(UseTokensResult.Typography.TitleLarge.Font),
			TextSize = UseTokensResult.Typography.TitleLarge.FontSize,
			TextColor3 = UseTokensResult.Color.Content.Emphasis.Color3,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top
		}) else nil
	})
end