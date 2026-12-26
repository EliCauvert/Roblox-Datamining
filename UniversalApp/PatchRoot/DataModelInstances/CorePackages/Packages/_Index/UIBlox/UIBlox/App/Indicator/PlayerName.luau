-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.3ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local Parent2 = Parent1.Parent
local ReactModule = require(Parent2.React)
local CryoModule = require(Parent2.Cryo)
local FoundationModule = require(Parent2.Foundation)
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local _ = require(Parent.ImageSet.ImagesTypes)
local _ = require(Parent.Style.StyleTypes)
local Label = require(Parent1.Core.ImageSet.ImageSetComponent).Label
local Skeleton = FoundationModule.Skeleton
local UseStyleModule = require(Parent1.Core.Style.useStyle)
local UIBloxConfigModule = require(Parent1.UIBloxConfig)
local OpenTypeSupportModule = require(Parent1.Utility.OpenTypeSupport)

local function getStyleDefaults(p1)
	return {
		iconLabelSpacing = p1.Size.Size_50,
		iconSize = p1.Size.Size_400,
		iconColorStyle = p1.Color.Content.Default,
		labelTypography = p1.Typography.CaptionMedium,
		labelColorStyle = p1.Color.Content.Default
	}
end

local function getDisplayNameStyleDefaults(p1)
	return {
		iconLabelSpacing = p1.Size.Size_50,
		iconSize = p1.Size.Size_400,
		labelTypography = p1.Typography.TitleLarge,
		labelColorStyle = p1.Color.Content.Emphasis
	}
end

local function getUserNameStyleDefaults(p1)
	return {
		iconLabelSpacing = p1.Size.Size_50,
		iconSize = p1.Size.Size_300,
		iconColorStyle = p1.Color.Content.Default,
		labelTypography = p1.Typography.CaptionMedium,
		labelColorStyle = p1.Color.Content.Default
	}
end

local function NameItem(p1)
	-- upvalues: CryoModule (copy), ReactModule (copy), NormalizeFontFaceFunction (copy), Label (copy), Skeleton (copy), UIBloxConfigModule (copy)
	local LayoutOrder = p1.layoutOrder
	local IsReversed = p1.isReversed
	local ItemProps = p1.itemProps
	local Icon = ItemProps.icon
	local LabelText = ItemProps.labelText
	local UseTextAsIcon = ItemProps.useTextAsIcon
	local OnActivated = ItemProps.onActivated
	local IsLoading = ItemProps.isLoading ~= nil and ItemProps.isLoading
	local JoinResult = CryoModule.Dictionary.join(p1.itemStyleDefaults, ItemProps.styleProps or {})
	local IconLabelSpacing = JoinResult.iconLabelSpacing
	local IconSize: number = JoinResult.iconSize
	local IconColorStyle = JoinResult.iconColorStyle or {}
	local LabelTypography = JoinResult.labelTypography
	local LabelColorStyle = JoinResult.labelColorStyle
	local Icon1 = not IsLoading and Icon
	local OnActivated1 = not IsLoading and OnActivated
	local Largest = if IsLoading then if Icon then math.max(IconSize, LabelTypography.FontSize) else LabelTypography.FontSize else nil
	local TextLabel = if Icon1 then if UseTextAsIcon then ReactModule.createElement("TextLabel", {
		BackgroundTransparency = 1,
		Selectable = false,
		LayoutOrder = if IsReversed then 2 else 1,
		Size = UDim2.fromOffset(IconSize, IconSize),
		Text = Icon,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
		FontFace = NormalizeFontFaceFunction(LabelTypography.Font),
		TextSize = IconSize,
		TextColor3 = IconColorStyle.Color3,
		TextTransparency = if IconColorStyle.Transparency then IconColorStyle.Transparency else 0
	}) else ReactModule.createElement(Label, {
		BackgroundTransparency = 1,
		Selectable = false,
		LayoutOrder = if IsReversed then 2 else 1,
		Size = UDim2.fromOffset(IconSize, IconSize),
		Image = Icon,
		ImageColor3 = IconColorStyle.Color3,
		ImageTransparency = if IconColorStyle.Transparency then IconColorStyle.Transparency else 0
	}) else nil
	
	return ReactModule.createElement(if OnActivated1 then "TextButton" else "Frame", {
		Text = if OnActivated1 then "" else nil,
		AutoButtonColor = not OnActivated1 and nil,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		LayoutOrder = LayoutOrder,
		Selectable = if OnActivated1 then true else false,
		[ReactModule.Event.Activated] = if OnActivated1 then OnActivated else nil
	}, {
		ListLayout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, IconLabelSpacing)
		}),
		Shimmer = if IsLoading then ReactModule.createElement(Skeleton, { Size = UDim2.new(1, 0, 0, Largest) }) else nil,
		Icon = TextLabel,
		Label = if IsLoading then nil else ReactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			Selectable = false,
			LayoutOrder = if IsReversed then 1 else 2,
			AutomaticSize = Enum.AutomaticSize.XY,
			Size = UDim2.fromScale(0, 0),
			Text = LabelText,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			FontFace = NormalizeFontFaceFunction(LabelTypography.Font),
			TextSize = LabelTypography.FontSize,
			TextColor3 = LabelColorStyle.Color3,
			TextTransparency = LabelColorStyle.Transparency,
			OpenTypeFeatures = if UIBloxConfigModule.enableOpenTypeSupport and p1.openTypeFeatures then p1.openTypeFeatures else nil
		})
	})
end

return function(p1)
	-- upvalues: UseStyleModule (copy), ReactModule (copy), NameItem (copy), UIBloxConfigModule (copy), OpenTypeSupportModule (copy)
	local UseStyleModuleResult = UseStyleModule()
	local DisplayNameItem = p1.displayNameItem
	local UserNameItem = p1.userNameItem
	local VendorNameItem = p1.vendorNameItem
	local AliasItem = p1.aliasItem
	local CreateElementFunction = ReactModule.createElement
	local Str = "Frame"
	local Properties = {
		BackgroundTransparency = 1,
		Selectable = false,
		Position = p1.position,
		AnchorPoint = p1.anchorPoint,
		Size = p1.size,
		AutomaticSize = p1.automaticSize or Enum.AutomaticSize.Y,
		LayoutOrder = p1.layoutOrder
	}
	local Data = {
		ListLayout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, p1.namesSpacing or UseStyleModuleResult.Tokens.Size.Size_100)
		})
	}
	local Element = nil
	
	if DisplayNameItem then
		local Tokens = UseStyleModuleResult.Tokens
		Element = ReactModule.createElement(NameItem, {
			layoutOrder = 1,
			isReversed = true,
			itemProps = DisplayNameItem,
			itemStyleDefaults = {
				iconLabelSpacing = Tokens.Size.Size_50,
				iconSize = Tokens.Size.Size_400,
				labelTypography = Tokens.Typography.TitleLarge,
				labelColorStyle = Tokens.Color.Content.Emphasis
			}
		})
	else
		Element = nil
	end
	Data.DisplayName = Element
	local Element1 = nil
	
	if UserNameItem then
		local Tokens = UseStyleModuleResult.Tokens
		Element1 = ReactModule.createElement(NameItem, {
			layoutOrder = 2,
			itemProps = UserNameItem,
			openTypeFeatures = if UIBloxConfigModule.enableOpenTypeSupport then OpenTypeSupportModule:getUserNameStylisticAlternative() else nil,
			itemStyleDefaults = {
				iconLabelSpacing = Tokens.Size.Size_50,
				iconSize = Tokens.Size.Size_300,
				iconColorStyle = Tokens.Color.Content.Default,
				labelTypography = Tokens.Typography.CaptionMedium,
				labelColorStyle = Tokens.Color.Content.Default
			}
		})
	else
		Element1 = nil
	end
	Data.UserName = Element1
	local Element2 = nil
	
	if VendorNameItem then
		local Tokens = UseStyleModuleResult.Tokens
		Element2 = ReactModule.createElement(NameItem, {
			layoutOrder = 3,
			itemProps = VendorNameItem,
			itemStyleDefaults = {
				iconLabelSpacing = Tokens.Size.Size_50,
				iconSize = Tokens.Size.Size_400,
				iconColorStyle = Tokens.Color.Content.Default,
				labelTypography = Tokens.Typography.CaptionMedium,
				labelColorStyle = Tokens.Color.Content.Default
			}
		})
	else
		Element2 = nil
	end
	Data.VendorName = Element2
	local Element3 = nil
	
	if AliasItem then
		local Tokens = UseStyleModuleResult.Tokens
		Element3 = ReactModule.createElement(NameItem, {
			layoutOrder = 4,
			itemProps = AliasItem,
			itemStyleDefaults = {
				iconLabelSpacing = Tokens.Size.Size_50,
				iconSize = Tokens.Size.Size_400,
				iconColorStyle = Tokens.Color.Content.Default,
				labelTypography = Tokens.Typography.CaptionMedium,
				labelColorStyle = Tokens.Color.Content.Default
			}
		})
	else
		Element3 = nil
	end
	Data.Alias = Element3
	
	return CreateElementFunction(Str, Properties, Data)
end