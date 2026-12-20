local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local ExperienceDetailsPage = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.experiencedetails.v1beta1.experience_details_page

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content),
	template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry),
	page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content),
	client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)
}, "roblox.apppageplatform.experiencedetails.v1beta1.", function()
	-- upvalues: ExperienceDetailsPage (copy)
	return require(ExperienceDetailsPage)
end))