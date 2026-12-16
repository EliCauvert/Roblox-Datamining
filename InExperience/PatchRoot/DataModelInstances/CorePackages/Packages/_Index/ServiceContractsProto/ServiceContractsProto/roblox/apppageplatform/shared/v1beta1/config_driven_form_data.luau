local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local ConfigDrivenFormData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.config_driven_form_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	struct = require(script.Parent.Parent.Parent.Parent.Parent.google.protobuf.struct)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: ConfigDrivenFormData (copy)
	return require(ConfigDrivenFormData)
end))