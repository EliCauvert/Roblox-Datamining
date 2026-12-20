local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local GameItemDetailsPage = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.devstore.v1beta1.game_item_details_page

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities),
	hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content),
	template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry),
	page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
}, "roblox.apppageplatform.devstore.v1beta1.", function()
	-- upvalues: GameItemDetailsPage (copy)
	return require(GameItemDetailsPage)
end))