local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local PageEntryContent = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.page_entry_content

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	struct = require(script.Parent.Parent.Parent.Parent.Parent.google.protobuf.struct),
	timestamp = require(script.Parent.Parent.Parent.Parent.Parent.google.protobuf.timestamp),
	background_layer = require(script.Parent.background_layer),
	config_driven_form_data = require(script.Parent.config_driven_form_data),
	custom_form_data = require(script.Parent.custom_form_data),
	page_entry = require(script.Parent.page_entry)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: PageEntryContent (copy)
	return require(PageEntryContent)
end))