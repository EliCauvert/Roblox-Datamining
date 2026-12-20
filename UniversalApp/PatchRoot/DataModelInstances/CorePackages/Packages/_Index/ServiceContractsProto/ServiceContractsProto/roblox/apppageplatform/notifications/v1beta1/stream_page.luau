local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local StreamPage = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.notifications.v1beta1.stream_page

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities),
	hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content),
	page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content),
	template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
}, "roblox.apppageplatform.notifications.v1beta1.", function()
	-- upvalues: StreamPage (copy)
	return require(StreamPage)
end))