local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local BadgeDetailsPage = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.badges.v1beta1.badge_details_page

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities),
	hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content),
	page_entry = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry),
	template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry),
	page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
}, "roblox.apppageplatform.badges.v1beta1.", function()
	-- upvalues: BadgeDetailsPage (copy)
	return require(BadgeDetailsPage)
end))