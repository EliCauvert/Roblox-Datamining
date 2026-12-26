-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.2ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local _ = require(ProfilePlatform.Common.AssetInfo)
local _ = require(Parent.CatalogNetworking)
local AvatarExperienceInspectAndBuyModule = require(Parent.AvatarExperienceInspectAndBuy)
local GetPriceStatusInShopFunction = AvatarExperienceInspectAndBuyModule.Utils.getPriceStatusInShop
local PriceStatus = AvatarExperienceInspectAndBuyModule.Enums.PriceStatus
local _ = require(ProfilePlatform.Common.Types)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local SalesLocationType = require(Parent.AvatarExperienceCommon).Enums.SalesLocationType
local _ = require(ProfilePlatform.Analytics.sendProfilePurchaseEvents)
local Set = {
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
local T = {}

for _, EnumItem in Enum.AvatarAssetType:GetEnumItems() do
	if not Set[EnumItem.Value] then
		T[EnumItem.Value] = true
	end
end
local function normalizeSaleLocationType(p1) --[[ Line: 185 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SalesLocationType (copy)
	return if p1.saleLocationType == SalesLocationType.ShopOnly then SalesLocationType.ShopAndAllExperiences else p1.saleLocationType
end

local function resolveIsOwned(p1, p2, p3) --[[ Line: 194 | Recovered 1 call inlined by the compiler ]]
	return if p2 and p2.quantityOwned ~= nil then p2.quantityOwned > 0 elseif p3 == nil then p1.owned == true else p3
end

local function buildItemRestrictions(p1)
	local ItemRestrictions = p1.itemRestrictions
	
	if not ItemRestrictions or #ItemRestrictions == 0 then
		return nil
	end
	local T = {}
	
	for _, ItemRestriction in ItemRestrictions do
		T[ItemRestriction] = true
	end
	return T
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
		
		for _, Value in p3.assetsInBundle do
			table.insert(List, {
				id = tostring(Value.id),
				assetType = tostring(Value.assetType),
				isIncluded = Value.isIncluded
			})
		end
		v1 = List
		
		return v1
	else
		if p2.bundledItems then
			local List = {}
			
			for _, BundledItem in p2.bundledItems do
				if BundledItem.type == "Asset" and BundledItem.assetType then
					table.insert(List, {
						id = tostring(BundledItem.id),
						assetType = tostring(BundledItem.assetType)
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
	-- upvalues: T (copy)
	local Count = 0
	local Ids = {}
	
	if p5 and p5.assetsInBundle then
		for _, Value in p5.assetsInBundle do
			if p6[tostring(Value.id)] then
				Count += 1
				
				if T[Value.assetType] == true then
					table.insert(Ids, Value.id)
				end
			end
		end
		return Count, Ids
	else
		if p4.bundledItems then
			for _, BundledItem in p4.bundledItems do
				if BundledItem.type == "Asset" then
					Count += 1
					
					if BundledItem.assetType and T[BundledItem.assetType] == true then
						table.insert(Ids, BundledItem.id)
					end
				end
			end
		end
		return Count, Ids
	end
end

local function extractTaxonomyName(p7) --[[ Line: 305 | Recovered 1 call inlined by the compiler ]]
	return if p7.taxonomy and #p7.taxonomy > 0 then p7.taxonomy[1].taxonomyName else nil
end

return {
	isWearableAssetType = function(p7): boolean
		-- upvalues: T (copy)
		return T[p7] == true
	end,
	expandBundleToAssetIds = function(p7)
		local Ids = {}
		
		if p7.bundledItems then
			for _, BundledItem in p7.bundledItems do
				if BundledItem.type == "Asset" then
					table.insert(Ids, BundledItem.id)
				end
			end
		end
		return Ids
	end,
	collectBundleComponentIds = function(List, p8)
		local T = {}
		
		for _, Value in List do
			local v2 = p8[Value]
			
			if v2 and v2.assetsInBundle then
				for _, Value1 in v2.assetsInBundle do
					T[tostring(Value1.id)] = true
				end
			end
		end
		return T
	end,
	buildItemData = function(p9, p10, p11, p12, p13, CollectibleLowestAvailableResaleProductId)
		-- upvalues: computeBundleParts (copy), SalesLocationType (copy), buildCollectibleItemDetails (copy), buildAssetsInBundle (copy), normalizeSaleLocationType (copy), resolveIsOwned (copy), extractTaxonomyName (copy)
		local AssetType = p9.assetType or p9.bundleType
		local BundleParts, BundleParts2 = computeBundleParts(p9, p10, p11)
		local Data = {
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
			saleLocationType = normalizeSaleLocationType(p9),
			isOffSale = p9.isOffSale,
			isOwned = resolveIsOwned(p9, p10, p13),
			noPriceStatus = if p10 then p10.noPriceStatus else nil,
			catalogPriceStatus = p9.priceStatus,
			collectibleItemId = p9.collectibleItemId
		}
		local ItemRestrictions = p9.itemRestrictions
		local ItemRestrictions1 = nil
		
		if ItemRestrictions and #ItemRestrictions ~= 0 then
			local T = {}
			
			for _, ItemRestriction in ItemRestrictions do
				T[ItemRestriction] = true
			end
			ItemRestrictions1 = T
		else
			ItemRestrictions1 = nil
		end
		Data.itemRestrictions = ItemRestrictions1
		Data.collectibleItemDetails = buildCollectibleItemDetails(p9, p10, CollectibleLowestAvailableResaleProductId)
		Data.assetsInBundle = buildAssetsInBundle(p9, p10)
		Data.collectibleProductId = if p10 then p10.collectibleProductId else p12
		Data.bundlePartsCount = BundleParts
		Data.bundleAssetIds = BundleParts2
		Data.taxonomyName = extractTaxonomyName(p9)
		
		return Data
	end,
	isPurchasableStatus = function(Free): boolean
		-- upvalues: PriceStatus (copy)
		return Free == PriceStatus.Free or (Free == PriceStatus.PurchaseFromRoblox or Free == PriceStatus.PurchaseFromResale)
	end,
	isItemPurchasable = function(p14): boolean
		-- upvalues: GetPriceStatusInShopFunction (copy), PriceStatus (copy)
		if p14.isOwned then
			return false
		else
			local PriceStatusInShop = GetPriceStatusInShopFunction(p14)
			
			return (PriceStatusInShop == PriceStatus.Free or (PriceStatusInShop == PriceStatus.PurchaseFromRoblox or PriceStatusInShop == PriceStatus.PurchaseFromResale)) and p14.collectibleProductId ~= nil
		end
	end,
	getEffectivePrice = function(p14)
		-- upvalues: GetPriceStatusInShopFunction (copy), PriceStatus (copy)
		return (if GetPriceStatusInShopFunction(p14) == PriceStatus.PurchaseFromResale then p14.collectibleItemDetails and p14.collectibleItemDetails.lowestResalePrice else p14.priceInRobux) or 0
	end,
	buildPurchaseRequest = function(List, p14)
		-- upvalues: GetPriceStatusInShopFunction (copy), PriceStatus (copy), EnumsModule (copy)
		local Data = {
			totalPrice = 0,
			count = 0,
			lineItems = {},
			purchasedWearIds = {},
			purchasedItemIds = {},
			purchasedBundleIds = {},
			purchasedItems = if p14 then {} else nil
		}
		local T = {}
		
		for _, Value in List do
			local Id = Value.id
			
			if Id then
				local HasCollectibleProductId = nil
				if Value.isOwned then
					HasCollectibleProductId = false
				else
					local PriceStatusInShop = GetPriceStatusInShopFunction(Value)
					HasCollectibleProductId = (PriceStatusInShop == PriceStatus.Free or (PriceStatusInShop == PriceStatus.PurchaseFromRoblox or PriceStatusInShop == PriceStatus.PurchaseFromResale)) and Value.collectibleProductId ~= nil
				end
				if HasCollectibleProductId then
					local LowestResalePrice = (if GetPriceStatusInShopFunction(Value) == PriceStatus.PurchaseFromResale then Value.collectibleItemDetails and Value.collectibleItemDetails.lowestResalePrice else Value.priceInRobux) or 0
					local CollectibleLowestAvailableResaleProductId = GetPriceStatusInShopFunction(Value) == PriceStatus.PurchaseFromResale and Value.collectibleItemDetails and Value.collectibleItemDetails.collectibleLowestAvailableResaleProductId or Value.collectibleProductId
					table.insert(Data.lineItems, {
						collectibleProductId = CollectibleLowestAvailableResaleProductId,
						agreedPriceRobux = LowestResalePrice
					})
					Data.totalPrice += LowestResalePrice
					Data.count += 1
					table.insert(Data.purchasedItemIds, Id)
					
					if Data.purchasedItems then
						table.insert(Data.purchasedItems, {
							itemId = Id,
							itemType = Value.itemType,
							itemSubType = tonumber(Value.itemSubType),
							priceInRobux = LowestResalePrice
						})
					end
					if Value.itemType == EnumsModule.ItemTypes.Bundle then
						table.insert(Data.purchasedBundleIds, Id)
					end
					local Number: number? = tonumber(Id)
					
					for _, Value1 in if #Value.bundleAssetIds > 0 then Value.bundleAssetIds elseif Number then { Number } else {} do
						if not T[Value1] then
							T[Value1] = true
							table.insert(Data.purchasedWearIds, Value1)
						end
					end
				end
			end
		end
		return Data
	end,
	sortDisplayItems = function(List)
		-- upvalues: GetPriceStatusInShopFunction (copy), PriceStatus (copy)
		table.sort(List, function(A, B): boolean
			-- upvalues: GetPriceStatusInShopFunction (upval), PriceStatus (upval)
			local function sortKey(p15): number --[[ Line: 353 | Recovered 2 calls inlined by the compiler ]]
				-- upvalues: GetPriceStatusInShopFunction (upval), PriceStatus (upval)
				local PriceStatusInShop = GetPriceStatusInShopFunction(p15)
				local IsPriceStatusInShopMatch: boolean = PriceStatusInShop == PriceStatus.Free or (PriceStatusInShop == PriceStatus.PurchaseFromRoblox or PriceStatusInShop == PriceStatus.PurchaseFromResale)
				
				return if IsPriceStatusInShopMatch then 0 elseif PriceStatusInShop == PriceStatus.Owned or PriceStatusInShop == PriceStatus.QuantityLimitReached then 1 else 2
			end
			
			
			
			local SortKeyResult: number = sortKey(A)
			
			return SortKeyResult < sortKey(B)
		end)
		
		return List
	end,
	getPriceStatus = function(p15)
		-- upvalues: GetPriceStatusInShopFunction (copy)
		return GetPriceStatusInShopFunction(p15)
	end,
	PriceStatusEnum = PriceStatus
}