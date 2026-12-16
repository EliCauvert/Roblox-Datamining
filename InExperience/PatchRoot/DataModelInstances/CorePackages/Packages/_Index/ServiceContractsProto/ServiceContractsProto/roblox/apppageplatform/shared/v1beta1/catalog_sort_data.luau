local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local CatalogSortData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.catalog_sort_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	background_layer = require(script.Parent.background_layer)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: CatalogSortData (copy)
	return require(CatalogSortData)
end))