local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local SearchAutocomplete = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.search.v1beta1.search_autocomplete

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content),
	page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
}, "roblox.apppageplatform.search.v1beta1.", function()
	-- upvalues: SearchAutocomplete (copy)
	return require(SearchAutocomplete)
end))