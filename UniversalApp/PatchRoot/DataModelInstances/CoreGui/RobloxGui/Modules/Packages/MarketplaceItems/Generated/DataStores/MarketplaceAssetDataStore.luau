local MarketplaceItems = script:FindFirstAncestor("MarketplaceItems")
local Parent = MarketplaceItems.Parent
local MarketplaceAssetModule = require(MarketplaceItems.StoreExtensions.MarketplaceAsset)

local function normalize(Tbl)
	local Copy = table.clone(Tbl)
	local Taxonomy = Tbl.taxonomy
	
	if Taxonomy ~= nil then
		local Buffer = table.create(#Taxonomy)
		
		for _, value in Taxonomy do
			local Copy1 = table.clone(value)
			Copy1.taxonomyId = if value.taxonomyId == nil then value.taxonomy_id else value.taxonomyId
			Copy1.taxonomy_id = nil
			Copy1.taxonomyName = if value.taxonomyName == nil then value.taxonomy_name else value.taxonomyName
			Copy1.taxonomy_name = nil
			table.insert(Buffer, Copy1)
		end
		Copy.taxonomy = Buffer
	end
	return Copy
end

local CreateEntityStoreModule = require(Parent.Data.createEntityStore)

return require(Parent.Host.hostScoped)("MarketplaceItems.MarketplaceAsset", function(p1)
	-- upvalues: MarketplaceAssetModule (copy), normalize (copy), CreateEntityStoreModule (copy)
	local NewMarketplaceAsset = MarketplaceAssetModule.create(p1)
	local EntityStoreModule = CreateEntityStoreModule(p1, {
		name = "MarketplaceItems.MarketplaceAsset",
		normalize = normalize
	})
	local Copy = table.clone(EntityStoreModule)
	Copy.getCreatingUniverseId = NewMarketplaceAsset.api(EntityStoreModule).getCreatingUniverseId
	
	return Copy
end)