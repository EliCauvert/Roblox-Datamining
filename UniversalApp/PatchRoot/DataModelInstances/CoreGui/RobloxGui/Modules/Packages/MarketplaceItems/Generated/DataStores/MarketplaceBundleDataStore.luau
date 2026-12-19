local MarketplaceItems = script:FindFirstAncestor("MarketplaceItems")
local Parent = MarketplaceItems.Parent
local MarketplaceBundleModule = require(MarketplaceItems.StoreExtensions.MarketplaceBundle)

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
	local BundledItems = Tbl.bundledItems
	
	if BundledItems ~= nil then
		local Buffer = table.create(#BundledItems)
		
		for _, bundledItem in BundledItems do
			local Copy2 = table.clone(bundledItem)
			Copy2.assetType = if bundledItem.assetType == nil then bundledItem.asset_type else bundledItem.assetType
			Copy2.asset_type = nil
			table.insert(Buffer, Copy2)
		end
		Copy.bundledItems = Buffer
	end
	return Copy
end

local CreateEntityStoreModule = require(Parent.Data.createEntityStore)

return require(Parent.Host.hostScoped)("MarketplaceItems.MarketplaceBundle", function(p1)
	-- upvalues: MarketplaceBundleModule (copy), normalize (copy), CreateEntityStoreModule (copy)
	local NewMarketplaceBundle = MarketplaceBundleModule.create(p1)
	local EntityStoreModule = CreateEntityStoreModule(p1, {
		name = "MarketplaceItems.MarketplaceBundle",
		normalize = normalize
	})
	local Copy = table.clone(EntityStoreModule)
	Copy.getCreatingUniverseId = NewMarketplaceBundle.api(EntityStoreModule).getCreatingUniverseId
	
	return Copy
end)