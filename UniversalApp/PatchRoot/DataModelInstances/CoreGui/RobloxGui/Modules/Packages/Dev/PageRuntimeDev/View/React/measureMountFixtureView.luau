local TypedReactModule = require(script:FindFirstAncestor("PageRuntimeDev").Parent.Parent.TypedReact.TypedReact)
local MeasureMountFixtureContainerModule = require(script.Parent.measureMountFixtureContainer)

return function(p1)
	-- upvalues: TypedReactModule (copy), MeasureMountFixtureContainerModule (copy)
	return TypedReactModule.createElement(MeasureMountFixtureContainerModule, { value = p1.held })
end