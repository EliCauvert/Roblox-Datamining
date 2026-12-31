local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local ChartsPage = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.charts.v1beta1.charts_page

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content),
	hydration_stream_mode = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_stream_mode),
	template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry),
	page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content),
	client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)
}, "roblox.apppageplatform.charts.v1beta1.", function()
	-- upvalues: ChartsPage (copy)
	return require(ChartsPage)
end))