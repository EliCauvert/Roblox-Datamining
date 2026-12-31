local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local SeeAll = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.experienceleaderboard.v1beta1.see_all

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities),
	hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content),
	page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content),
	template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
}, "roblox.apppageplatform.experienceleaderboard.v1beta1.", function()
	-- upvalues: SeeAll (copy)
	return require(SeeAll)
end))