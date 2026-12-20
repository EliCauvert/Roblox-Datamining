local TypedReactModule = require(script:FindFirstAncestor("SduiPage").Parent.TypedReact.TypedReact)

return (TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement(require(script.Parent.SduiPageEntry), p1)
end))