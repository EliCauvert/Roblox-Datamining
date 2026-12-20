local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local ExperimentalPropTypes = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.experimental_prop_types

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	prop_types = require(script.Parent.prop_types),
	prop_types_engine = require(script.Parent.prop_types_engine)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: ExperimentalPropTypes (copy)
	return require(ExperimentalPropTypes)
end))