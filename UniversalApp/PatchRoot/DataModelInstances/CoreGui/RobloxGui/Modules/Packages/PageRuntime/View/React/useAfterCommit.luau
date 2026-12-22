local TypedReactModule = require(script:FindFirstAncestor("PageRuntime").Parent.TypedReact.TypedReact)

return function(Callback, p1)
	-- upvalues: TypedReactModule (copy)
	TypedReactModule.useEffect(function()
		-- upvalues: Callback (copy)
		Callback()
	end, p1)
end