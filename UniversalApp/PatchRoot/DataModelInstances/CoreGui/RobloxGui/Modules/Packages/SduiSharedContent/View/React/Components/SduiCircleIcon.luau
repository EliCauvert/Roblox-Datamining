local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local _UDim2 = UDim2.fromScale(1, 1)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), TypedReactModule (copy), FoundationModule (copy), _UDim2 (copy)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "radius-circle align-x-center align-y-center aspect-1-1",
		Size = p1.size or _UDim2,
		backgroundStyle = p1.backgroundStyle or UseTokensResult.Color.Surface.Surface_100,
		LayoutOrder = p1.layoutOrder
	}, {
		Icon = if p1.iconName then TypedReactModule.createElement(FoundationModule.Icon, { name = p1.iconName, size = p1.iconSize }) else nil
	})
end)