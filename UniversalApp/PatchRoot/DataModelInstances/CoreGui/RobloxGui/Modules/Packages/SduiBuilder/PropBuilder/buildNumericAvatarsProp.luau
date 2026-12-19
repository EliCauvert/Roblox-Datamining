local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local BuildRepeatedPropModule = require(SduiBuilder.PropBuilder.buildRepeatedProp)
local ParseNumericAvatarsModule = require(SduiBuilder.PropBuilder.parseNumericAvatars)

return function(p1, p2, p3, p4, p5, p6, _, _, p7, p8)
	-- upvalues: BuildRepeatedPropModule (copy), ParseNumericAvatarsModule (copy)
	return BuildRepeatedPropModule(p1, p2, p3, p4, p5, p6, ParseNumericAvatarsModule, nil, p7, p8, true)
end