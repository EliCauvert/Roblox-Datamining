local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local PropTypes = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.prop_types

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	struct = require(script.Parent.Parent.Parent.Parent.Parent.google.protobuf.struct),
	hydration_data_spec = require(script.Parent.hydration_data_spec),
	prop_condition = require(script.Parent.prop_condition),
	prop_types_engine = require(script.Parent.prop_types_engine)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: PropTypes (copy)
	return require(PropTypes)
end))