local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(_)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, { tag = "size-full-0 auto-y data-testid=BlankPageView" })
end