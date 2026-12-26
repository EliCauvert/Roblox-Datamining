-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.0ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)
local DashModule = require(CorePackages.Packages.Dash)
local FFlagAXMarketplaceLicensing = require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXMarketplaceLicensing
local ConstantsModule = require(script.Parent.Parent.Constants)
local _ = require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)
local AvatarExperienceCommonModule = require(CorePackages.Workspace.Packages.AvatarExperienceCommon)
local ItemRestrictions = AvatarExperienceCommonModule.Enums.ItemRestrictions
local GetRawItemLicensingInfoFunction = AvatarExperienceCommonModule.Utils.getRawItemLicensingInfo
local ParseItemLicensingFunction = AvatarExperienceCommonModule.Utils.parseItemLicensing
local MockIdModule = require(script.Parent.Parent.MockId)
local Module = {
	new = function()
		return {}
	end
}

function Module.mock()
	-- upvalues: Module (copy), MockIdModule (copy)
	local NewModule = Module.new()
	NewModule.name = ""
	NewModule.bundleId = MockIdModule()
	NewModule.description = ""
	NewModule.bundleType = ""
	NewModule.creatorId = ""
	NewModule.creatorName = ""
	NewModule.productId = ""
	NewModule.isForSale = false
	NewModule.price = ""
	NewModule.assetIds = {}
	NewModule.numFavorites = 0
	NewModule.costumeId = ""
	NewModule.owned = false
	NewModule.isForSale = false
	NewModule.collectibleItemId = ""
	NewModule.collectibleIsLimited = nil
	NewModule.collectibleProductId = ""
	NewModule.collectibleLowestResalePrice = 0
	NewModule.collectibleLowestAvailableResaleProductId = ""
	NewModule.collectibleLowestAvailableResaleItemInstanceId = ""
	NewModule.collectibleQuantityLimitPerUser = 0
	NewModule.remaining = 0
	NewModule.productType = ""
	
	return NewModule
end

function Module.fromBulkPurchaseResult(p1, p2)
	-- upvalues: Module (copy), ItemRestrictions (copy)
	local NewModule = Module.new()
	local ItemRestrictions1 = if p2 and p2.itemRestrictions then p2.itemRestrictions else {}
	NewModule.resellableCount = if p2 and p2.resellableCount then p2.resellableCount else 0
	
	if p1.status == Enum.MarketplaceItemPurchaseStatus.Success and p1.type == Enum.MarketplaceProductType.AvatarBundle then
		NewModule.owned = true
		
		if ItemRestrictions1[ItemRestrictions.Collectible] or ItemRestrictions1[ItemRestrictions.Limited] or ItemRestrictions1[ItemRestrictions.LimitedUnique] then
			NewModule.resellableCount += 1
		end
	end
	return NewModule
end

function Module.fromGetFavoriteForAsset(p1, IsFavorited)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.bundleId = tostring(p1)
	NewModule.isFavorited = IsFavorited
	
	return NewModule
end

function Module.fromAvatarPreviewItem(p1)
	-- upvalues: Module (copy), FFlagAXMarketplaceLicensing (copy), ParseItemLicensingFunction (copy), GetRawItemLicensingInfoFunction (copy)
	local NewModule = Module.new()
	NewModule.name = p1.name
	NewModule.description = p1.description
	NewModule.price = p1.priceInRobux
	NewModule.isForSale = p1.isPurchasable
	NewModule.productId = tostring(p1.productId)
	NewModule.collectibleItemId = p1.collectibleItemId
	NewModule.collectibleProductId = p1.collectibleProductId
	NewModule.owned = p1.quantityOwned > 0
	NewModule.resellableCount = p1.quantityOwned
	NewModule.creatorId = tostring(p1.creator.id)
	NewModule.creatorName = p1.creator.name
	NewModule.creatorHasVerifiedBadge = p1.creator.hasVerifiedBadge
	NewModule.bundleId = tostring(p1.id)
	NewModule.bundleType = tostring(p1.bundleType)
	NewModule.noPriceStatus = p1.noPriceStatus
	
	if FFlagAXMarketplaceLicensing then
		NewModule.itemLicensingInfo = ParseItemLicensingFunction(GetRawItemLicensingInfoFunction(p1))
	end
	local AssetsInBundle = {}
	
	if p1.assetsInBundle then
		for _, Value in p1.assetsInBundle do
			table.insert(AssetsInBundle, {
				id = tostring(Value.id),
				assetType = tostring(Value.assetType),
				isIncluded = Value.isIncluded,
				meta = Value.meta
			})
		end
	end
	NewModule.assetsInBundle = AssetsInBundle
	
	if p1.itemRestrictions then
		local ItemRestrictions = {}
		
		for _, ItemRestriction in p1.itemRestrictions do
			ItemRestrictions[ItemRestriction] = true
		end
		NewModule.itemRestrictions = ItemRestrictions
	end
	return NewModule
end

function Module.fromGetAssetBundles(p2)
	-- upvalues: Module (copy), ConstantsModule (copy)
	local NewModule = Module.new()
	NewModule.name = p2.name
	NewModule.bundleId = tostring(p2.id)
	NewModule.description = p2.description
	NewModule.bundleType = p2.bundleType
	NewModule.creatorId = tostring(p2.creator.id)
	NewModule.creatorName = p2.creator.name
	NewModule.productId = tostring(p2.product.id)
	
	if p2.collectibleItemDetail then
		NewModule.isForSale = p2.collectibleItemDetail.saleStatus == ConstantsModule.SaleStatus.OnSale
		NewModule.collectibleItemId = p2.collectibleItemDetail.collectibleItemId or ""
		NewModule.collectibleProductId = p2.collectibleItemDetail.collectibleProductId or ""
		NewModule.collectibleLowestResalePrice = p2.collectibleItemDetail.lowestResalePrice or 0
		NewModule.collectibleLowestAvailableResaleProductId = p2.collectibleItemDetail.lowestAvailableResaleProductId or ""
		NewModule.collectibleLowestAvailableResaleItemInstanceId = p2.collectibleItemDetail.lowestAvailableResaleItemInstanceId or ""
		NewModule.collectibleQuantityLimitPerUser = p2.collectibleItemDetail.quantityLimitPerUser or 0
		NewModule.productType = ConstantsModule.ProductType.CollectibleItem
		NewModule.price = p2.collectibleItemDetail.price
		NewModule.remaining = p2.collectibleItemDetail.unitsAvailable or 0
		NewModule.collectibleIsLimited = p2.collectibleItemDetail.collectibleItemType == "Limited"
		NewModule.saleLocation = p2.collectibleItemDetail.saleLocation
	end
	NewModule.assetIds = {}
	
	for _, Item in pairs(p2.items) do
		if Item.type == "UserOutfit" then
			NewModule.costumeId = tostring(Item.id)
		else
			table.insert(NewModule.assetIds, (tostring(Item.id)))
		end
	end
	return NewModule
end

function Module.fromGetItemDetailsV2(p3)
	-- upvalues: Module (copy), GetRawItemLicensingInfoFunction (copy), FFlagAXMarketplaceLicensing (copy), ParseItemLicensingFunction (copy), CryoModule (copy)
	local NewModule = Module.new()
	NewModule.bundleId = tostring(p3.id)
	NewModule.isForSale = p3.isPurchasable
	NewModule.price = p3.price or 0
	NewModule.hasResellers = p3.hasResellers
	NewModule.collectibleItemId = p3.collectibleItemId
	NewModule.remaining = p3.unitsAvailableForConsumption
	NewModule.collectibleTotalQuantity = p3.totalQuantity
	NewModule.collectibleLowestResalePrice = p3.lowestResalePrice
	NewModule.isOffSale = p3.isOffSale
	NewModule.saleLocationType = p3.saleLocationType
	NewModule.numFavorites = p3.favoriteCount
	NewModule.catalogPriceStatus = p3.priceStatus
	local RawItemLicensingInfo = GetRawItemLicensingInfoFunction(p3)
	
	if FFlagAXMarketplaceLicensing and RawItemLicensingInfo ~= nil then
		NewModule.itemLicensingInfo = ParseItemLicensingFunction(RawItemLicensingInfo) or CryoModule.None
	end
	local AssetsInBundle = {}
	
	if p3.bundledItems then
		for _, BundledItem in p3.bundledItems do
			table.insert(AssetsInBundle, { id = tostring(BundledItem.id), name = BundledItem.name })
		end
	end
	NewModule.assetsInBundle = AssetsInBundle
	
	return NewModule
end

function Module.fromGetItemDetails(p4)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.bundleId = tostring(p4.Id)
	NewModule.owned = p4.Owned
	NewModule.isForSale = p4.IsPurchasable
	NewModule.price = p4.Price or 0
	NewModule.hasResellers = p4.HasResellers
	NewModule.collectibleItemId = p4.CollectibleItemId
	NewModule.remaining = p4.UnitsAvailableForConsumption
	NewModule.collectibleTotalQuantity = p4.TotalQuantity
	NewModule.collectibleLowestResalePrice = p4.LowestResalePrice
	NewModule.isOffSale = p4.IsOffSale
	NewModule.saleLocationType = p4.SaleLocationType
	NewModule.numFavorites = p4.FavoriteCount
	NewModule.catalogPriceStatus = p4.PriceStatus
	local AssetsInBundle = {}
	
	if p4.BundledItems then
		for _, BundledItem in p4.BundledItems do
			table.insert(AssetsInBundle, { id = tostring(BundledItem.Id), name = BundledItem.Name })
		end
	end
	NewModule.assetsInBundle = AssetsInBundle
	
	return NewModule
end

function Module.fromGetBundleFavoriteCount(p5, NumFavorites)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.bundleId = tostring(p5)
	NewModule.numFavorites = NumFavorites
	
	return NewModule
end

function Module.fromGetEconomyProductInfo(Owned, p5, Price, IsForSale)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.bundleId = tostring(p5)
	NewModule.owned = Owned
	NewModule.price = Price
	NewModule.isForSale = IsForSale
	
	return NewModule
end

function Module.fromPurchaseSuccess(p5)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.bundleId = tostring(p5)
	NewModule.owned = true
	
	return NewModule
end

function Module.getSaleDetailsForCollectibles(p5)
	-- upvalues: DashModule (copy), ConstantsModule (copy)
	local JoinDeepResult = DashModule.joinDeep({}, p5)
	
	if p5.productType == ConstantsModule.ProductType.CollectibleItem then
		local SaleLocation = JoinDeepResult.saleLocation
		local IsNotSaleLocationTypeIdMatch: boolean = SaleLocation and SaleLocation.saleLocationTypeId ~= ConstantsModule.SaleLocationType.ShopOnly
		local IsNotSaleLocationTypeIdMatch1: boolean = SaleLocation and SaleLocation.saleLocationTypeId ~= ConstantsModule.SaleLocationType.ShopAndExperiencesById
		local HasFoundIndex: boolean = SaleLocation and (SaleLocation.saleLocationTypeId == ConstantsModule.SaleLocationType.ShopAndExperiencesById and type(SaleLocation.universeIds) == "table" and table.find(SaleLocation.universeIds, game.GameId) ~= nil)
		local IsNotSaleLocationTypeIdMatch2: boolean = SaleLocation and SaleLocation.saleLocationTypeId ~= ConstantsModule.SaleLocationType.ExperiencesDevApiOnly
		JoinDeepResult.isForSale = JoinDeepResult.isForSale and (IsNotSaleLocationTypeIdMatch and (if IsNotSaleLocationTypeIdMatch1 then IsNotSaleLocationTypeIdMatch2 else HasFoundIndex and IsNotSaleLocationTypeIdMatch2))
		
		if not p5.collectibleIsLimited then
			JoinDeepResult.isForSale = JoinDeepResult.isForSale and not JoinDeepResult.owned
		end
	end
	return JoinDeepResult
end

return Module