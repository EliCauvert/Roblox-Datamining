-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

local AvatarExperienceUIKit = script:FindFirstAncestor("AvatarExperienceUIKit")
local Parent = AvatarExperienceUIKit.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local Text = FoundationModule.Text
local Icon = FoundationModule.Icon
local Badge = FoundationModule.Badge
local IconSize = FoundationModule.Enums.IconSize
local BadgeVariant = FoundationModule.Enums.BadgeVariant
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseDesignTokensFunction = require(Parent.Style).useDesignTokens
local GetLocalizedPriceModule = require(AvatarExperienceUIKit.ItemCard.Utils.getLocalizedPrice)
local FFlagAXDurablesFooter = AvatarExperienceFlagsModule.FFlagAXDurablesFooter
local FFlagAXItemCardComponentsMemo = AvatarExperienceFlagsModule.FFlagAXItemCardComponentsMemo
local FFlagAXIaBPlusExclusiveUpsell = AvatarExperienceFlagsModule.FFlagAXIaBPlusExclusiveUpsell

local function renderIconTextPair(p1)
	-- upvalues: ReactModule (copy), Icon (copy), IconSize (copy), Text (copy)
	local Elements = {}
	
	if p1.iconName then
		Elements[p1.iconKey] = ReactModule.createElement(Icon, {
			name = p1.iconName,
			style = p1.resolvedColorStyle,
			size = IconSize.Small,
			LayoutOrder = p1.iconLayoutOrder,
			testId = p1.iconKey
		})
	end
	Elements[p1.textKey] = ReactModule.createElement(Text, {
		textStyle = p1.resolvedColorStyle,
		fontStyle = p1.tokens.Typography.BodyMedium,
		LayoutOrder = p1.textLayoutOrder,
		Text = p1.text,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		AutomaticSize = Enum.AutomaticSize.XY,
		TextTruncate = Enum.TextTruncate.SplitWord
	})
	
	return Elements
end

local function renderContentChildren(p1, PriceLineName, IconLayoutOrder, p2, ResolvedColorStyle, Tokens, DesignTokens)
	-- upvalues: GetLocalizedPriceModule (copy), FFlagAXIaBPlusExclusiveUpsell (copy), renderIconTextPair (copy)
	local Icon = nil
	local Text = nil
	local TextIcon: string? = nil
	local v1: string? = nil
	
	if p1.type == "price" then
		Icon = "robux"
		Text = GetLocalizedPriceModule(p1.price)
		TextIcon = "RobuxIcon"
		v1 = "Amount"
	elseif p1.type == "timedOption" then
		Icon = p1.icon
		Text = p1.text
		TextIcon = "TimedOptionIcon"
		v1 = "TimedOptionText"
	else
		if p1.type ~= "text" then
			return {}
		end
		Icon = if FFlagAXIaBPlusExclusiveUpsell then p1.icon else nil
		Text = p1.text
		TextIcon = if FFlagAXIaBPlusExclusiveUpsell then "TextIcon" else "Text"
		v1 = "Text"
	end
	return (renderIconTextPair({
		iconName = Icon,
		text = Text,
		iconKey = `{PriceLineName}{TextIcon}`,
		textKey = `{PriceLineName}{v1}`,
		iconLayoutOrder = IconLayoutOrder,
		textLayoutOrder = if Icon then p2 else IconLayoutOrder,
		resolvedColorStyle = ResolvedColorStyle,
		tokens = Tokens,
		designTokens = DesignTokens
	}))
end

local function ItemCardPriceLine(Frame: Frame)
	-- upvalues: UseTokensFunction (copy), UseDesignTokensFunction (copy), ReactModule (copy), Badge (copy), BadgeVariant (copy), IconSize (copy), FFlagAXDurablesFooter (copy), renderContentChildren (copy), Icon (copy), FFlagAXIaBPlusExclusiveUpsell (copy), Text (copy), GetLocalizedPriceModule (copy)
	local UseTokensResult = UseTokensFunction()
	local UseDesignTokensResult = UseDesignTokensFunction()
	
	if Frame.content.type == "badge" then
		return (ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutomaticSize = Enum.AutomaticSize.XY,
			LayoutOrder = Frame.LayoutOrder
		}, {
			Padding = ReactModule.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, UseTokensResult.Padding.XSmall)
			}),
			Badge = ReactModule.createElement(Badge, {
				text = Frame.content.text,
				variant = BadgeVariant.Neutral,
				Position = UDim2.new(0, 0, 0, -UseTokensResult.Gap.XXSmall)
			})
		}))
	end
	local ColorStyle = if Frame.content and Frame.content.colorStyle then Frame.content.colorStyle else UseTokensResult.Color.Content.Emphasis
	local IconSize1 = if Frame.content and Frame.content.iconSize then Frame.content.iconSize else IconSize.Small
	local FontStyle = if Frame.content and Frame.content.fontStyle then Frame.content.fontStyle else UseTokensResult.Typography.BodyMedium
	
	if not FFlagAXDurablesFooter or Frame.content.type ~= "multi" then
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.fromScale(1, 0),
			LayoutOrder = Frame.LayoutOrder
		}, {
			ItemCardPriceLineLayout = ReactModule.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Left,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, UseTokensResult.Gap.XXSmall)
			}),
			ItemCardPriceLineRobuxIcon = if Frame.content.type == "price" then ReactModule.createElement(Icon, {
				name = "robux",
				LayoutOrder = 1,
				testId = "priceLineRobuxIcon",
				style = ColorStyle,
				size = IconSize1
			}) else nil,
			ItemCardPriceLineTextIcon = if FFlagAXIaBPlusExclusiveUpsell and Frame.content.type == "text" and Frame.content.icon then ReactModule.createElement(Icon, {
				LayoutOrder = 1,
				testId = "priceLineTextIcon",
				name = Frame.content.icon,
				style = ColorStyle,
				size = IconSize1
			}) else nil,
			ItemCardPriceLineAmount = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				textStyle = ColorStyle,
				fontStyle = FontStyle,
				Text = if Frame.content.type == "price" then GetLocalizedPriceModule(Frame.content.price) else Frame.content.text,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Center,
				AutomaticSize = Enum.AutomaticSize.XY,
				TextTruncate = Enum.TextTruncate.SplitWord
			})
		})
	end
	local Content = Frame.content
	local Data = {
		ItemCardPriceLineLayout = ReactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, UseTokensResult.Gap.XXSmall)
		})
	}
	local LayoutOrder = 1
	
	for i, Content1 in Content.contents do
		if i > 1 then
			Data[`priceLineSpacer{i}`] = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(UseTokensResult.Gap.XSmall, 0),
				LayoutOrder = LayoutOrder
			})
			LayoutOrder += 1
		end
		if Content1.type == "badge" then
			Data[`priceLine{i}Badge`] = ReactModule.createElement(Badge, {
				text = Content1.text,
				variant = BadgeVariant.Neutral,
				Position = UDim2.new(0, 0, 0, -UseTokensResult.Gap.XXSmall)
			})
			LayoutOrder += 1
		else
			for i1, Value in renderContentChildren(Content1, `priceLine{i}`, LayoutOrder, LayoutOrder + 1, if Content1.colorStyle then Content1.colorStyle else UseTokensResult.Color.Content.Emphasis, UseTokensResult, UseDesignTokensResult) do
				Data[i1] = Value
			end
			LayoutOrder += 2
		end
	end
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.fromScale(1, 0),
		LayoutOrder = Frame.LayoutOrder
	}, Data)
end

return if FFlagAXItemCardComponentsMemo then ReactModule.memo(ItemCardPriceLine) else ItemCardPriceLine