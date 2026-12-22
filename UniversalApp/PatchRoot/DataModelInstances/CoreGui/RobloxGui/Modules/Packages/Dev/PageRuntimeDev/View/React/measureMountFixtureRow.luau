local TypedReactModule = require(script:FindFirstAncestor("PageRuntimeDev").Parent.Parent.TypedReact.TypedReact)

return function(_)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("Frame")
end