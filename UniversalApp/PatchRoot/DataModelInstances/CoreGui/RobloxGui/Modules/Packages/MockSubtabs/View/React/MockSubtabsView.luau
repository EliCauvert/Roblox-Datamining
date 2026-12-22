local Parent = script:FindFirstAncestor("MockSubtabs").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(_)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, { tag = "auto-xy data-testid=MockSubtabsView" })
end