local TypedReactModule = require(script:FindFirstAncestor("PageRuntimeDev").Parent.Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: TypedReactModule (copy)
	TypedReactModule.useRef(nil)
	
	if p1.value == 2 then
		error("measureMountFixtureThrowView threw")
	end
	TypedReactModule.useRef(nil)
	
	return nil
end