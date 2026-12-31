local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local DataHydrationModule = require(Parent.DataHydration)
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local _ = require(ProfilePlatform.Components.ProfileTemplateSection.Types)

local function fetchItemDetails(Items)
	-- upvalues: HttpClientModule (copy), HttpModule (copy)
	return HttpClientModule.asPromise(HttpClientModule.fetch({
		method = "POST",
		analyticsKey = "catalog.items.details.post",
		url = `{HttpModule.Url.CATALOG_URL}v1/catalog/items/details`,
		body = { items = Items },
		decode = function(p1)
			return p1.data
		end
	}))
end

return {
	robloxComponentType = "ProfileCollectionsCarousel",
	getInputData = function(p1)
		if typeof(p1) ~= "table" or typeof(p1.assets) ~= "table" then
			return nil
		end
		local Items = {}
		
		for _, asset in p1.assets do
			if asset.assetId and asset.itemType then
				table.insert(Items, {
					item_id = tostring(asset.assetId),
					item_type = asset.itemType
				})
			end
		end
		return if #Items == 0 then nil else { items = Items }
	end,
	loadData = function(p2)
		-- upvalues: DataHydrationModule (copy), EnumsModule (copy), fetchItemDetails (copy)
		local MarketplaceAssetStore = DataHydrationModule.MarketplaceAsset.getMarketplaceAssetStore(false)
		local MarketplaceBundleStore = DataHydrationModule.MarketplaceBundle.getMarketplaceBundleStore(false)
		local Items = {}
		
		for _, item in p2.items do
			local DataResult = if item.item_type == EnumsModule.ItemTypes.Bundle then MarketplaceBundleStore.getMarketplaceBundleInfo(item.item_id).data(false) else MarketplaceAssetStore.getMarketplaceAssetInfo(item.item_id).data(false)
			
			if not DataResult or not DataResult.name or not DataResult.itemRestrictions or DataResult.price == nil and DataResult.isOffSale == nil then
				table.insert(Items, { id = tonumber(item.item_id), itemType = item.item_type })
			end
		end
		if #Items ~= 0 then
			fetchItemDetails(Items):andThen(function(Result)
				-- upvalues: EnumsModule (upval), MarketplaceAssetStore (copy), MarketplaceBundleStore (copy)
				local t = {}
				local t1 = {}
				
				for _, value in Result do
					local Text = tostring(value.id)
					local config = {
						id = Text,
						name = value.name,
						itemRestrictions = value.itemRestrictions,
						price = value.price,
						isOffSale = value.isOffSale,
						lowestResalePrice = value.lowestResalePrice
					}
					
					if value.itemType == EnumsModule.ItemTypes.Bundle then
						t1[Text] = config
					else
						t[Text] = config
					end
				end
				if next(t) then
					MarketplaceAssetStore.updateMarketplaceAssetInfos(t)
				end
				if next(t1) then
					MarketplaceBundleStore.updateMarketplaceBundleInfos(t1)
				end
			end):catch(function() end)
			
			return
		end
	end
}