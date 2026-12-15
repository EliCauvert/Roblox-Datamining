local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local _ = require(script.Parent.custom_options)
local Specs = script.specs

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	marketplace_catalog_item_common = require(script.Parent.marketplace_catalog_item_common)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: Specs (copy)
	return require(Specs)
end))