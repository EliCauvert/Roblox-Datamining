local TypedReactModule = require(script:FindFirstAncestor("PageRuntime").Parent.TypedReact.TypedReact)

return function(p1, p2)
	-- upvalues: TypedReactModule (copy)
	return if p2 == nil or p2.none == "" then TypedReactModule.memo(p1) else p1
end