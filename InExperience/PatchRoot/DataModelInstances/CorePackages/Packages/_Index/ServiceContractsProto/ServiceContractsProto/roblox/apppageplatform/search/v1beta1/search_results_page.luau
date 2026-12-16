local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local SearchResultsPage = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.search.v1beta1.search_results_page

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities),
	hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content),
	template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry),
	page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
}, "roblox.apppageplatform.search.v1beta1.", function()
	-- upvalues: SearchResultsPage (copy)
	return require(SearchResultsPage)
end))