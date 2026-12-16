local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local SeededRecommendationsPage = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.friendrecommendations.v1beta1.seeded_recommendations_page

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content),
	page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content),
	template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
}, "roblox.apppageplatform.friendrecommendations.v1beta1.", function()
	-- upvalues: SeededRecommendationsPage (copy)
	return require(SeededRecommendationsPage)
end))