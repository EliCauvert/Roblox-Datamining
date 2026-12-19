local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UsePreferredTextSizeLineBudgetModule = require(SduiSharedContent.View.React.usePreferredTextSizeLineBudget)
local SduiTextModule = require(Parent.SduiFoundation.Generated.View.React.Components.SduiText)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), UsePreferredTextSizeLineBudgetModule (copy), TypedReactModule (copy), SduiTextModule (copy)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local Largest = math.max(p1.maxLines or 1, 1)
	local FontStyle = p1.fontStyle or UseTokensResult.Typography.BodyMedium
	
	return TypedReactModule.createElement(SduiTextModule, {
		anchorPoint = p1.anchorPoint,
		layoutOrder = p1.layoutOrder,
		position = p1.position,
		size = UDim2.new(if p1.size then p1.size.X else UDim.new(1, 0), UDim.new(0, (math.ceil(Largest * FontStyle.FontSize * FontStyle.LineHeight + UsePreferredTextSizeLineBudgetModule(Largest))))),
		onActivated = p1.onActivated,
		text = p1.text,
		richText = p1.richText,
		fontStyle = p1.fontStyle,
		textStyle = p1.textStyle,
		textWrapped = if p1.textWrapped == nil then Largest > 1 else p1.textWrapped,
		textTruncate = if p1.textTruncate == nil then Enum.TextTruncate.SplitWord else p1.textTruncate,
		textXAlignment = p1.textXAlignment,
		textYAlignment = p1.textYAlignment,
		tag = p1.tag,
		componentConfig = p1.componentConfig,
		sduiContext = p1.sduiContext,
		debugName = p1.debugName,
		analyticsContext = p1.analyticsContext,
		children = p1.children
	})
end)