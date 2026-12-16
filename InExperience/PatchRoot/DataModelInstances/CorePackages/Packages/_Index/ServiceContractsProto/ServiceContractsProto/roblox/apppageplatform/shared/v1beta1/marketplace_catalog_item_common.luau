local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local MarketplaceCatalogItemCommon = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.marketplace_catalog_item_common

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: MarketplaceCatalogItemCommon (copy)
	return require(MarketplaceCatalogItemCommon)
end))