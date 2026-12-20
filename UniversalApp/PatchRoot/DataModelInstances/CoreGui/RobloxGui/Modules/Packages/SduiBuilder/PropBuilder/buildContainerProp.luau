local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local BuildRepeatedPropModule = require(SduiBuilder.PropBuilder.buildRepeatedProp)
local BuildTablePropModule = require(SduiBuilder.PropBuilder.buildTableProp)
local IsArrayLikeModule = require(SduiBuilder.PropBuilder.isArrayLike)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory

return function(_, Array, p1, p2, p3, p4, _, _, p5, p6)
	-- upvalues: PropResultCategory (copy), IsArrayLikeModule (copy), BuildRepeatedPropModule (copy), BuildTablePropModule (copy)
	local Flag = true
	
	for _ in Array do
		Flag = false
		break
	end
	if Flag then
		return Array, PropResultCategory.Literal
	else
		return if IsArrayLikeModule(Array) then BuildRepeatedPropModule("literal", { array = Array }, p1, p2, p3, p4, nil, nil, p5, p6) else BuildTablePropModule("literal", Array, p1, p2, p3, p4, nil, nil, p5, p6)
	end
end