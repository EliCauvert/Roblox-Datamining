local Parent = script:FindFirstAncestor("CollectionViewsDev").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function()
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.Button, {
		text = "Show More",
		onActivated = function() end
	})
end