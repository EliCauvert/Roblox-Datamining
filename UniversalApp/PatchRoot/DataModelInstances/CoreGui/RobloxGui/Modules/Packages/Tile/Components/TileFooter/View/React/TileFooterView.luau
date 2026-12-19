local Parent = script:FindFirstAncestor("Tile").Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ImageSetPropsModule = require(Parent.Tile.imageSetProps)
local HeightFunction = require(Parent.LayoutCore.textLinesHeight).height
local StateLayer = {
	affordance = FoundationModule.Enums.StateLayerAffordance.None
}
local config = { Selectable = true }
local config1 = { Selectable = false }

return function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), TypedReactModule (copy), FoundationModule (copy), HeightFunction (copy), ImageSetPropsModule (copy), StateLayer (copy), config (copy), config1 (copy)
	local LayoutOrder = p1.layoutOrder
	local AnchorPoint = p1.anchorPoint
	local AutomaticSize = p1.automaticSize
	local Size = p1.size
	local ZIndex = p1.zIndex
	local Position = p1.position
	local Selectable = p1.selectable
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local FontStyle = p1.fontStyle
	local BodyMedium = if FontStyle == nil or type(FontStyle.FontSize) ~= "number" or type(FontStyle.LineHeight) ~= "number" then UseTokensResult.Typography.BodyMedium else FontStyle
	local FontStyle1 = FontStyle or UseTokensResult.Typography.BodyMedium
	
	local function textElement(Tbl, p2)
		-- upvalues: FontStyle1 (copy), TypedReactModule (upval), FoundationModule (upval)
		local Copy = table.clone(Tbl)
		Copy.fontStyle = FontStyle1
		Copy.textStyle = { Transparency = 0, Color3 = Tbl.TextColor3 }
		Copy.TextColor3 = nil
		Copy.TextTransparency = nil
		
		return TypedReactModule.createElement(FoundationModule.Text, Copy, p2)
	end
	
	local TextColor = p1.textColor or UseTokensResult.Color.Content.Default.Color3
	local _UDim2: UDim2 = if p1.iconWidth then UDim2.new(0, p1.iconWidth, 0, p1.iconWidth) else UDim2.new(0, UseTokensResult.Size.Size_350, 0, UseTokensResult.Size.Size_350)
	local ImageStyle = { Transparency = 0, Color3 = p1.iconColor or TextColor }
	local HeightResult = HeightFunction(BodyMedium, 1, (TypedFoundationHooksReactModule.useTextSizeOffset()))
	local TextIconGap = p1.textIconGap or UseTokensResult.Gap.XSmall
	local SectionGap = p1.sectionGap or UseTokensResult.Gap.Small
	local HasOnActivated = p1.onActivated ~= nil
	
	if not p1.leftIcon and (not p1.leftIconComponent and (not p1.rightIcon and (not p1.rightIconComponent and not p1.rightText))) and not HasOnActivated then
		return textElement({
			[TypedReactModule.Tag] = if p1.testId then `data-testid={p1.testId}` else nil,
			Position = Position,
			AnchorPoint = AnchorPoint,
			AutomaticSize = AutomaticSize or Enum.AutomaticSize.X,
			Size = Size or UDim2.new(0, 0, 0, HeightResult),
			LayoutOrder = LayoutOrder,
			ZIndex = ZIndex,
			Text = p1.leftText or "",
			TextColor3 = TextColor,
			TextTransparency = 0,
			TextWrapped = false,
			TextTruncate = Enum.TextTruncate.SplitWord,
			TextXAlignment = Enum.TextXAlignment.Left
		}, {
			FlexItem = if p1.leftTextFlexMode then TypedReactModule.createElement("UIFlexItem", { FlexMode = p1.leftTextFlexMode }) else nil
		})
	end
	local HasRightIcon: boolean = p1.rightIcon ~= nil or p1.rightIconComponent ~= nil or p1.rightText ~= nil
	local config2 = {
		TextTransparency = 0,
		TextWrapped = false,
		LayoutOrder = 2,
		Text = p1.leftText or "",
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, HeightResult),
		TextColor3 = TextColor,
		TextTruncate = Enum.TextTruncate.SplitWord,
		TextXAlignment = Enum.TextXAlignment.Left
	}
	local LeftTextFlexMode = p1.leftTextFlexMode or (if HasRightIcon then Enum.UIFlexMode.Shrink else nil)
	local config3 = {
		FlexItem = if LeftTextFlexMode then TypedReactModule.createElement("UIFlexItem", { FlexMode = LeftTextFlexMode }) else nil
	}
	
	if HasRightIcon then
		config2.padding = { right = UDim.new(0, SectionGap - TextIconGap) }
	end
	local TextElementResult = textElement(config2, config3)
	
	local function icon(LeftIcon, LayoutOrder)
		-- upvalues: ImageSetPropsModule (upval), TypedReactModule (upval), FoundationModule (upval), _UDim2 (copy), ImageStyle (copy)
		if LeftIcon then
			local ImageSetPropsModuleResult = ImageSetPropsModule(LeftIcon)
			
			return TypedReactModule.createElement(FoundationModule.Image, {
				LayoutOrder = LayoutOrder,
				Size = _UDim2,
				imageStyle = ImageStyle,
				Image = ImageSetPropsModuleResult.Image,
				imageRect = ImageSetPropsModuleResult.imageRect
			})
		else
			return nil
		end
	end
	
	local config4 = {
		UIListLayout = TypedReactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.Name,
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, TextIconGap),
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center
		}),
		["1_LeftIcon"] = p1.leftIconComponent or icon(p1.leftIcon, 1),
		["2_LeftText"] = TextElementResult,
		["3_RightIcon"] = p1.rightIconComponent or icon(p1.rightIcon, 3),
		["4_RightText"] = if p1.rightText then textElement({
			TextTransparency = 0,
			TextWrapped = false,
			LayoutOrder = 4,
			Text = p1.rightText,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.new(0, 0, 0, HeightResult),
			TextColor3 = TextColor,
			TextTruncate = Enum.TextTruncate.SplitWord,
			TextXAlignment = Enum.TextXAlignment.Left
		}, {
			FlexItem = TypedReactModule.createElement("UIFlexItem", {
				FlexMode = p1.rightTextFlexMode or Enum.UIFlexMode.Shrink
			})
		}) else nil
	}
	local HasLeftTextFlexMode: boolean = Size == nil and AutomaticSize == nil and (LeftTextFlexMode ~= nil or p1.rightText ~= nil)
	local AutomaticSize1 = AutomaticSize or (if HasLeftTextFlexMode then Enum.AutomaticSize.None else Enum.AutomaticSize.X)
	local Size1 = Size or UDim2.new(if HasLeftTextFlexMode then 1 else 0, 0, 0, HeightResult)
	
	return if HasOnActivated then TypedReactModule.createElement(FoundationModule.View, {
		testId = p1.testId,
		Position = Position,
		AnchorPoint = AnchorPoint,
		AutomaticSize = AutomaticSize1,
		Size = Size1,
		LayoutOrder = LayoutOrder,
		ZIndex = ZIndex,
		onActivated = p1.onActivated,
		stateLayer = StateLayer,
		selection = if Selectable then config else config1
	}, config4) else TypedReactModule.createElement("Frame", {
		[TypedReactModule.Tag] = if p1.testId then `data-testid={p1.testId}` else nil,
		Position = Position,
		AnchorPoint = AnchorPoint,
		AutomaticSize = AutomaticSize1,
		Size = Size1,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = LayoutOrder,
		ZIndex = ZIndex,
		Selectable = Selectable ~= nil and Selectable
	}, config4)
end