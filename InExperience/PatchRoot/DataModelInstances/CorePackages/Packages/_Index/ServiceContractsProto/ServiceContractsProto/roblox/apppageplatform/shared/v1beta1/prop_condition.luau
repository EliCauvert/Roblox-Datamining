local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local PropCondition = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.prop_condition

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: PropCondition (copy)
	return require(PropCondition)
end))