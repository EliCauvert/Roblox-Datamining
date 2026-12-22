local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens
local StatusIndicatorVariant = FoundationModule.Enums.StatusIndicatorVariant
local MemoResult = TypedReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), TypedReactModule (copy), FoundationModule (copy), StatusIndicatorVariant (copy)
	local Size50 = UseTokensFunction().Size.Size_50
	
	return TypedReactModule.createElement(FoundationModule.StatusIndicator, {
		ZIndex = 2,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0.5, Size50, 0.5, -Size50),
		Visible = p1.visible,
		variant = StatusIndicatorVariant.Emphasis
	})
end)

local function isPositive(p1: number): boolean
	return p1 > 0
end

local MemoResult1 = TypedReactModule.memo(function(p1)
	-- upvalues: isPositive (copy), TypedReactModule (copy), FoundationModule (copy), StatusIndicatorVariant (copy)
	local Count = p1.count
	
	return TypedReactModule.createElement(FoundationModule.StatusIndicator, {
		ZIndex = 2,
		max = 99,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0.5, 0.5),
		Visible = Count:map(isPositive),
		variant = StatusIndicatorVariant.Emphasis,
		value = Count
	})
end)

return function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy), MemoResult (copy), MemoResult1 (copy)
	local Badge = p1.badge
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "auto-xy radius-circle",
		LayoutOrder = p1.layoutOrder
	}, {
		IconButton = TypedReactModule.createElement(FoundationModule.IconButton, {
			ZIndex = 1,
			isCircular = true,
			icon = p1.icon,
			onActivated = p1.onActivated,
			testId = p1.testId
		}),
		Badge = if Badge == nil then nil elseif Badge.kind == "dot" then TypedReactModule.createElement(MemoResult, { visible = Badge.visible }) else TypedReactModule.createElement(MemoResult1, { count = Badge.count })
	})
end