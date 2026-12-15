local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local Specs = script.specs

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	struct = require(script.Parent.Parent.Parent.Parent.Parent.google.protobuf.struct),
	client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities),
	config_driven_form_data = require(script.Parent.Parent.Parent.shared.v1beta1.config_driven_form_data),
	hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content),
	page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content),
	template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
}, "roblox.apppageplatform.settings.v1beta1.", function()
	-- upvalues: Specs (copy)
	return require(Specs)
end))