local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local MarketplaceCatalogCategoryData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.marketplace_catalog_category_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: MarketplaceCatalogCategoryData (copy)
	return require(MarketplaceCatalogCategoryData)
end))