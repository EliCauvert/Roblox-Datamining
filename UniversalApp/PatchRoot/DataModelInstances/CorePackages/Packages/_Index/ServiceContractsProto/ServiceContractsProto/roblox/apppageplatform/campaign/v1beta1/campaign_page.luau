local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local CampaignPage = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.campaign.v1beta1.campaign_page

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content),
	template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry),
	page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
}, "roblox.apppageplatform.campaign.v1beta1.", function()
	-- upvalues: CampaignPage (copy)
	return require(CampaignPage)
end))