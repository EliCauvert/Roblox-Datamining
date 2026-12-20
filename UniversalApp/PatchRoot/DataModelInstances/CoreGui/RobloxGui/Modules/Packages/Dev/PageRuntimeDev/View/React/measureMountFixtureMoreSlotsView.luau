local TypedReactModule = require(script:FindFirstAncestor("PageRuntimeDev").Parent.Parent.TypedReact.TypedReact)
local MeasureMountFixtureViewModule = require(script.Parent.measureMountFixtureView)

return function(p1)
	-- upvalues: TypedReactModule (copy), MeasureMountFixtureViewModule (copy)
	TypedReactModule.useRef(nil)
	TypedReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		return p1.value
	end, { p1.value })
	TypedReactModule.useRef(nil)
	
	return TypedReactModule.createElement(MeasureMountFixtureViewModule, { held = 1, value = p1.value })
end