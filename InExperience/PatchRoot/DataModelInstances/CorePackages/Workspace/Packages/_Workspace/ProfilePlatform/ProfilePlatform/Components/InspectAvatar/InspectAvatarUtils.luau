local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local _ = require(ProfilePlatform.Common.AssetInfo)
local _ = require(Parent.CatalogNetworking)
local GetPriceStatusInShopModule = require(Parent.AvatarExperienceInspectAndBuy.getPriceStatusInShop)
local PriceStatus = require(Parent.AvatarExperienceInspectAndBuy).Enums.PriceStatus
local _ = require(ProfilePlatform.Common.Types)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local SalesLocationType = require(Parent.AvatarExperienceCommon).Enums.SalesLocationType
local _ = require(ProfilePlatform.Analytics.sendProfilePurchaseEvents)
local config = {
	[61] = true,
	[60] = true,
	[55] = true,
	[56] = true,
	[57] = true,
	[58] = true,
	[59] = true,
	[48] = true,
	[9] = true
}
local t = {}

for _, enumItem in Enum.AvatarAssetType:GetEnumItems() do
	if not config[enumItem.Value] then
		t[enumItem.Value] = true
	end
end
local function _(p1)
	-- upvalues: SalesLocationType (copy)
	return if p1.saleLocationType == SalesLocationType.ShopOnly then SalesLocationType.ShopAndAllExperiences else p1.saleLocationType
end

local _ = function(p1, p2, p3)
	return if p2 and p2.quantityOwned ~= nil then p2.quantityOwned > 0 elseif p3 == nil then p1.owned == true else p3
end

local _ = function(p1)
	local ItemRestrictions = p1.itemRestrictions
	
	if not ItemRestrictions or #ItemRestrictions == 0 then
		return nil
	end
	local t = {}
	
	for _, itemRestriction in ItemRestrictions do
		t[itemRestriction] = true
	end
	return t
end

local function buildCollectibleItemDetails(p2, p3, CollectibleLowestAvailableResaleProductId)
	local HasResellers = p2.hasResellers or (p2.unitsAvailableForConsumption or (p2.totalQuantity or (p2.lowestResalePrice or p3 and p3.quantityOwned)))
	
	return if HasResellers then {
		hasResellers = p2.hasResellers,
		unitsAvailableForConsumption = p2.unitsAvailableForConsumption,
		totalQuantity = p2.totalQuantity,
		lowestResalePrice = p2.lowestResalePrice,
		resellableCount = if p3 then p3.quantityOwned else nil,
		collectibleLowestAvailableResaleProductId = CollectibleLowestAvailableResaleProductId
	} else nil
end

local function buildAssetsInBundle(p2, p3)
	local v1 = nil
	
	if p3 and p3.assetsInBundle then
		local List = {}
		
		for _, value in p3.assetsInBundle do
			table.insert(List, {
				id = tostring(value.id),
				assetType = tostring(value.assetType),
				isIncluded = value.isIncluded
			})
		end
		v1 = List
		
		return v1
	else
		if p2.bundledItems then
			local List = {}
			
			for _, bundledItem in p2.bundledItems do
				if bundledItem.type == "Asset" and bundledItem.assetType then
					table.insert(List, {
						id = tostring(bundledItem.id),
						assetType = tostring(bundledItem.assetType)
					})
				end
			end
			if #List > 0 then
				v1 = List
			end
		end
		return v1
	end
end

local function computeBundleParts(p4, p5, p6)
	-- upvalues: t (copy)
	local Count = 0
	local Ids = {}
	
	if p5 and p5.assetsInBundle then
		for _, value in p5.assetsInBundle do
			if p6[tostring(value.id)] then
				Count += 1
				
				if t[value.assetType] == true then
					table.insert(Ids, value.id)
				end
			end
		end
		return Count, Ids
	else
		if p4.bundledItems then
			for _, bundledItem in p4.bundledItems do
				if bundledItem.type == "Asset" then
					Count += 1
					
					if bundledItem.assetType and t[bundledItem.assetType] == true then
						table.insert(Ids, bundledItem.id)
					end
				end
			end
		end
		return Count, Ids
	end
end

local _ = function(p7)
	return if p7.taxonomy and #p7.taxonomy > 0 then p7.taxonomy[1].taxonomyName else nil
end

return {
	isWearableAssetType = function(p7): boolean
		-- upvalues: t (copy)
		return t[p7] == true
	end,
	expandBundleToAssetIds = function(p7)
		local Ids = {}
		
		if p7.bundledItems then
			for _, bundledItem in p7.bundledItems do
				if bundledItem.type == "Asset" then
					table.insert(Ids, bundledItem.id)
				end
			end
		end
		return Ids
	end,
	collectBundleComponentIds = function(List, p8)
		local t = {}
		
		for _, value in List do
			local v2 = p8[value]
			
			if v2 and v2.assetsInBundle then
				for _, value1 in v2.assetsInBundle do
					t[tostring(value1.id)] = true
				end
			end
		end
		return t
	end,
	buildItemData = function(p9, p10, p11, p12, p13, CollectibleLowestAvailableResaleProductId)
		-- upvalues: computeBundleParts (copy), SalesLocationType (copy), buildCollectibleItemDetails (copy), buildAssetsInBundle (copy)
		local AssetType = p9.assetType or p9.bundleType
		local BundleParts, BundleParts2 = computeBundleParts(p9, p10, p11)
		local config = {
			id = tostring(p9.id),
			name = p9.name,
			itemType = p9.itemType or "Asset",
			itemSubType = if AssetType then tostring(AssetType) else nil,
			priceInRobux = p9.price,
			creator = {
				creatorId = tostring(p9.creatorTargetId or ""),
				creatorName = p9.creatorName,
				creatorHasVerifiedBadge = p9.creatorHasVerifiedBadge
			},
			saleLocationType = if p9.saleLocationType == SalesLocationType.ShopOnly then SalesLocationType.ShopAndAllExperiences else p9.saleLocationType,
			isOffSale = p9.isOffSale,
			isOwned = if p10 and p10.quantityOwned ~= nil then p10.quantityOwned > 0 elseif p13 == nil then p9.owned == true else p13,
			noPriceStatus = if p10 then p10.noPriceStatus else nil,
			catalogPriceStatus = p9.priceStatus,
			collectibleItemId = p9.collectibleItemId
		}
		local ItemRestrictions = p9.itemRestrictions
		local ItemRestrictions1 = nil
		
		if ItemRestrictions and #ItemRestrictions ~= 0 then
			local t = {}
			
			for _, itemRestriction in ItemRestrictions do
				t[itemRestriction] = true
			end
			ItemRestrictions1 = t
		else
			ItemRestrictions1 = nil
		end
		config.itemRestrictions = ItemRestrictions1
		config.collectibleItemDetails = buildCollectibleItemDetails(p9, p10, CollectibleLowestAvailableResaleProductId)
		config.assetsInBundle = buildAssetsInBundle(p9, p10)
		config.collectibleProductId = if p10 then p10.collectibleProductId else p12
		config.bundlePartsCount = BundleParts
		config.bundleAssetIds = BundleParts2
		config.taxonomyName = if p9.taxonomy and #p9.taxonomy > 0 then p9.taxonomy[1].taxonomyName else nil
		
		return config
	end,
	isPurchasableStatus = function(Free): boolean
		-- upvalues: PriceStatus (copy)
		return Free == PriceStatus.Free or (Free == PriceStatus.PurchaseFromRoblox or Free == PriceStatus.PurchaseFromResale)
	end,
	isItemPurchasable = function(p14): boolean
		-- upvalues: GetPriceStatusInShopModule (copy), PriceStatus (copy)
		if p14.isOwned then
			return false
		else
			local PriceStatusInShopModule = GetPriceStatusInShopModule(p14)
			
			return (PriceStatusInShopModule == PriceStatus.Free or (PriceStatusInShopModule == PriceStatus.PurchaseFromRoblox or PriceStatusInShopModule == PriceStatus.PurchaseFromResale)) and p14.collectibleProductId ~= nil
		end
	end,
	getEffectivePrice = function(p14)
		-- upvalues: GetPriceStatusInShopModule (copy), PriceStatus (copy)
		return (if GetPriceStatusInShopModule(p14) == PriceStatus.PurchaseFromResale then p14.collectibleItemDetails and p14.collectibleItemDetails.lowestResalePrice else p14.priceInRobux) or 0
	end,
	buildPurchaseRequest = function(List)
		-- upvalues: GetPriceStatusInShopModule (copy), PriceStatus (copy), EnumsModule (copy)
		local config = {
			totalPrice = 0,
			count = 0,
			lineItems = {},
			purchasedWearIds = {},
			purchasedItemIds = {},
			purchasedBundleIds = {},
			purchasedItems = {}
		}
		local t = {}
		
		for _, value in List do
			local Id = value.id
			
			if Id then
				local HasCollectibleProductId = nil
				if value.isOwned then
					HasCollectibleProductId = false
				else
					local PriceStatusInShopModule = GetPriceStatusInShopModule(value)
					HasCollectibleProductId = (PriceStatusInShopModule == PriceStatus.Free or (PriceStatusInShopModule == PriceStatus.PurchaseFromRoblox or PriceStatusInShopModule == PriceStatus.PurchaseFromResale)) and value.collectibleProductId ~= nil
				end
				if HasCollectibleProductId then
					local LowestResalePrice = (if GetPriceStatusInShopModule(value) == PriceStatus.PurchaseFromResale then value.collectibleItemDetails and value.collectibleItemDetails.lowestResalePrice else value.priceInRobux) or 0
					table.insert(config.lineItems, {
						collectibleProductId = GetPriceStatusInShopModule(value) == PriceStatus.PurchaseFromResale and value.collectibleItemDetails and value.collectibleItemDetails.collectibleLowestAvailableResaleProductId or value.collectibleProductId,
						agreedPriceRobux = LowestResalePrice
					})
					config.totalPrice += LowestResalePrice
					config.count += 1
					table.insert(config.purchasedItemIds, Id)
					table.insert(config.purchasedItems, {
						itemId = Id,
						itemType = value.itemType,
						itemSubType = tonumber(value.itemSubType),
						priceInRobux = LowestResalePrice
					})
					
					if value.itemType == EnumsModule.ItemTypes.Bundle then
						table.insert(config.purchasedBundleIds, Id)
					end
					local Number: number? = tonumber(Id)
					local BundleAssetIds = if #value.bundleAssetIds > 0 then value.bundleAssetIds elseif Number then { Number } else {}
					for _, bundleAssetId in BundleAssetIds do
						if not t[bundleAssetId] then
							t[bundleAssetId] = true
							table.insert(config.purchasedWearIds, bundleAssetId)
						end
					end
				end
			end
		end
		return config
	end,
	sortDisplayItems = function(List)
		-- upvalues: GetPriceStatusInShopModule (copy), PriceStatus (copy)
		table.sort(List, function(A, B): boolean
			-- upvalues: GetPriceStatusInShopModule (upval), PriceStatus (upval)
			local function _(p14): number
				-- upvalues: GetPriceStatusInShopModule (upval), PriceStatus (upval)
				local PriceStatusInShopModule = GetPriceStatusInShopModule(p14)
				local IsPriceStatusInShopModuleMatch: boolean = PriceStatusInShopModule == PriceStatus.Free or (PriceStatusInShopModule == PriceStatus.PurchaseFromRoblox or PriceStatusInShopModule == PriceStatus.PurchaseFromResale)
				
				return if IsPriceStatusInShopModuleMatch then 0 elseif PriceStatusInShopModule == PriceStatus.Owned or PriceStatusInShopModule == PriceStatus.QuantityLimitReached then 1 else 2
			end
			
			local PriceStatusInShopModule = GetPriceStatusInShopModule(A)
			local IsPriceStatusInShopModuleMatch: boolean = PriceStatusInShopModule == PriceStatus.Free or (PriceStatusInShopModule == PriceStatus.PurchaseFromRoblox or PriceStatusInShopModule == PriceStatus.PurchaseFromResale)
			local v3: number = if IsPriceStatusInShopModuleMatch then 0 elseif PriceStatusInShopModule == PriceStatus.Owned or PriceStatusInShopModule == PriceStatus.QuantityLimitReached then 1 else 2
			local PriceStatusInShopModule1 = GetPriceStatusInShopModule(B)
			local IsPriceStatusInShopModuleMatch1: boolean = PriceStatusInShopModule1 == PriceStatus.Free or (PriceStatusInShopModule1 == PriceStatus.PurchaseFromRoblox or PriceStatusInShopModule1 == PriceStatus.PurchaseFromResale)
			
			return v3 < (if IsPriceStatusInShopModuleMatch1 then 0 elseif PriceStatusInShopModule1 == PriceStatus.Owned or PriceStatusInShopModule1 == PriceStatus.QuantityLimitReached then 1 else 2)
		end)
		
		return List
	end,
	getPriceStatus = function(p14)
		-- upvalues: GetPriceStatusInShopModule (copy)
		return GetPriceStatusInShopModule(p14)
	end,
	PriceStatusEnum = PriceStatus
}