local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local BuildNestedComponentPropModule = require(SduiBuilder.PropBuilder.buildNestedComponentProp)

return function(p1, p2, p3, p4, p5, p6, _, _, p7, p8)
	-- upvalues: BuildNestedComponentPropModule (copy)
	return BuildNestedComponentPropModule(p1, p2, p3, p4, p5, p6, true, nil, p7, p8)
end