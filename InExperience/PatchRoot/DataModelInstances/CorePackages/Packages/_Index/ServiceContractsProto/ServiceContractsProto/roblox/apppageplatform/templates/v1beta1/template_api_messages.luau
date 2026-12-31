local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local TemplateApiMessages = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.templates.v1beta1.template_api_messages

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities),
	display_location = require(script.Parent.Parent.Parent.shared.v1beta1.display_location),
	template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
}, "roblox.apppageplatform.templates.v1beta1.", function()
	-- upvalues: TemplateApiMessages (copy)
	return require(TemplateApiMessages)
end))