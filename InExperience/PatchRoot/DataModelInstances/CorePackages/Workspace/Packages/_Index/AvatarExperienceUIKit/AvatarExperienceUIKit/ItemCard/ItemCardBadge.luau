-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local Text = FoundationModule.Text
local UseTokensFunction = FoundationModule.Hooks.useTokens
local ItemCardIconModule = require(script.Parent.ItemCardIcon)

return function(Frame)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), Text (copy), ItemCardIconModule (copy)
	local UseTokensResult = UseTokensFunction()
	local ItemCardBadgeInfo = {
		ItemCardBadgeCornerRadius = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0.5, 0) }),
		Border = if Frame.displayBorder then ReactModule.createElement("UIStroke", {
			Color = UseTokensResult.Color.Stroke.Default.Color3,
			Transparency = UseTokensResult.Color.Stroke.Default.Transparency,
			Thickness = UseTokensResult.Stroke.Thick
		}) else nil,
		ItemCardBadgeLayout = ReactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, UseTokensResult.Gap.XSmall)
		}),
		ItemCardBadgePadding = ReactModule.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, UseTokensResult.Padding.Small),
			PaddingRight = UDim.new(0, UseTokensResult.Padding.Small),
			PaddingTop = UDim.new(0, UseTokensResult.Padding.Small),
			PaddingBottom = UDim.new(0, UseTokensResult.Padding.Small)
		})
	}
	
	for LayoutOrder, Value in Frame.content do
		if Value.type ~= "text" then
			ItemCardBadgeInfo[Value.icon .. tostring(LayoutOrder)] = ReactModule.createElement(ItemCardIconModule, { icon = Value.icon, LayoutOrder = LayoutOrder })
		elseif Value.text ~= "" then
			ItemCardBadgeInfo[Value.text .. tostring(LayoutOrder)] = ReactModule.createElement(Text, {
				textStyle = UseTokensResult.Color.Content.Emphasis,
				fontStyle = UseTokensResult.Typography.TitleSmall,
				LayoutOrder = LayoutOrder,
				Text = Value.text,
				TextXAlignment = Enum.TextXAlignment.Left,
				Size = UDim2.fromScale(0, 0),
				AutomaticSize = Enum.AutomaticSize.XY,
				TextTruncate = Enum.TextTruncate.AtEnd
			})
		end
	end
	return ReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		BackgroundColor3 = UseTokensResult.Color.OverMedia.OverMedia_100.Color3,
		BackgroundTransparency = UseTokensResult.Color.OverMedia.OverMedia_100.Transparency,
		LayoutOrder = Frame.LayoutOrder,
		Size = UDim2.fromScale(0, 0),
		AutomaticSize = Enum.AutomaticSize.XY
	}, ItemCardBadgeInfo)
end