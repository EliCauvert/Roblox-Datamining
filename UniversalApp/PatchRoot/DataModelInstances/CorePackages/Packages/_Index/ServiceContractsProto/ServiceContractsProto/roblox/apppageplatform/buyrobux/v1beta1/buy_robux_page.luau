local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local BuyRobuxPage = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.buyrobux.v1beta1.buy_robux_page

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities),
	hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content),
	page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content),
	template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
}, "roblox.apppageplatform.buyrobux.v1beta1.", function()
	-- upvalues: BuyRobuxPage (copy)
	return require(BuyRobuxPage)
end))