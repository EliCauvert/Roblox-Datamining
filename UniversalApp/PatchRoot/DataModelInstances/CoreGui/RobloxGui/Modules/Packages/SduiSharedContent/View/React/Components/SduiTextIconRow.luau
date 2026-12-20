local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local CheckAndFormatPossibleLinkModule = require(Parent.Localization.checkAndFormatPossibleLink)
local ReactResult = require(Parent.TextIconRow.Components.TextIconRow).react()
local ImageSetPropsModule = require(Parent.Tile.imageSetProps)
local HeightFunction = require(Parent.LayoutCore.textLinesHeight).height

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), HeightFunction (copy), CheckAndFormatPossibleLinkModule (copy), TypedReactModule (copy), ReactResult (copy), ImageSetPropsModule (copy)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local FontStyle = p1.fontStyle or UseTokensResult.Typography.HeadingSmall
	local TextColor = p1.textColor or UseTokensResult.Color.Content.Emphasis.Color3
	local HeightResult = HeightFunction(FontStyle, 1, (TypedFoundationHooksReactModule.useTextSizeOffset()))
	local CheckAndFormatPossibleLinkModuleResult, CheckAndFormatPossibleLinkModuleResult2 = CheckAndFormatPossibleLinkModule(p1.text)
	
	return TypedReactModule.createElement(ReactResult, {
		testIdPrefix = "--sdui-text-icon-row",
		text = CheckAndFormatPossibleLinkModuleResult2,
		isRichText = CheckAndFormatPossibleLinkModuleResult,
		fontStyle = FontStyle,
		textColor = TextColor,
		height = HeightResult,
		gap = p1.gap,
		textFlexMode = p1.textFlexMode,
		icon = if p1.icon == nil then nil else ImageSetPropsModule(p1.icon),
		iconWidth = p1.iconWidth,
		iconColor = p1.iconColor,
		iconFirst = p1.iconFirst,
		onActivated = p1.onActivated,
		selectable = p1.selectable,
		position = p1.position,
		anchorPoint = p1.anchorPoint,
		automaticSize = p1.automaticSize,
		size = p1.size,
		textSize = p1.size,
		layoutOrder = p1.layoutOrder,
		zIndex = p1.zIndex,
		cornerRadius = p1.cornerRadius
	})
end)