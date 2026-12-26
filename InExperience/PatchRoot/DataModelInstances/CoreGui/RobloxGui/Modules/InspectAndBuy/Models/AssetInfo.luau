-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.4ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)
local DashModule = require(CorePackages.Packages.Dash)
local FFlagAXMarketplaceLicensing = require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXMarketplaceLicensing
local FFlagAXIaBPlusExclusiveUpsell = require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXIaBPlusExclusiveUpsell
local Parent = script.Parent.Parent
local MockIdModule = require(Parent.MockId)
local ConstantsModule = require(Parent.Constants)
local _ = require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)
local AvatarExperienceCommonModule = require(CorePackages.Workspace.Packages.AvatarExperienceCommon)
local ItemRestrictions = AvatarExperienceCommonModule.Enums.ItemRestrictions
local GetRawItemLicensingInfoFunction = AvatarExperienceCommonModule.Utils.getRawItemLicensingInfo
local ParseItemLicensingFunction = AvatarExperienceCommonModule.Utils.parseItemLicensing
local GetFFlagIBEnableCollectiblesSystemSupportModule = require(Parent.Flags.GetFFlagIBEnableCollectiblesSystemSupport)

local function v12(X: number): number --[[ Line: 58 | Recovered 9 calls inlined by the compiler ]]
	return math.round(X * 100) / 100
end

local Module = {
	new = function()
		return {}
	end
}

function Module.mock()
	-- upvalues: Module (copy), MockIdModule (copy), GetFFlagIBEnableCollectiblesSystemSupportModule (copy)
	local NewModule = Module.new()
	NewModule.name = ""
	NewModule.assetId = MockIdModule()
	NewModule.assetTypeId = ""
	NewModule.creatorId = ""
	NewModule.creatorName = ""
	NewModule.creatorHasVerifiedBadge = false
	NewModule.owned = false
	NewModule.isForSale = false
	NewModule.description = ""
	NewModule.price = ""
	NewModule.productId = ""
	NewModule.isLimited = false
	NewModule.isLimitedUnique = not GetFFlagIBEnableCollectiblesSystemSupportModule() and nil
	NewModule.collectibleIsLimited = not GetFFlagIBEnableCollectiblesSystemSupportModule() and nil
	NewModule.bundlesAssetIsIn = {}
	NewModule.parentBundleId = nil
	NewModule.numFavorites = 0
	NewModule.minimumMembershipLevel = 0
	NewModule.collectibleItemId = ""
	NewModule.collectibleProductId = ""
	NewModule.collectibleLowestResalePrice = 0
	NewModule.collectibleLowestAvailableResaleProductId = ""
	NewModule.collectibleLowestAvailableResaleItemInstanceId = ""
	NewModule.collectibleQuantityLimitPerUser = 0
	NewModule.remaining = 0
	NewModule.creatingUniverseId = nil
	
	return NewModule
end

function Module.fromBulkPurchaseResult(p1, p2)
	-- upvalues: Module (copy), ItemRestrictions (copy)
	local NewModule = Module.new()
	local ItemRestrictions1 = if p2 and p2.itemRestrictions then p2.itemRestrictions else {}
	NewModule.resellableCount = if p2 and p2.resellableCount then p2.resellableCount else 0
	
	if p1.status == Enum.MarketplaceItemPurchaseStatus.Success and p1.type == Enum.MarketplaceProductType.AvatarAsset then
		NewModule.owned = true
		
		if ItemRestrictions1[ItemRestrictions.Collectible] or ItemRestrictions1[ItemRestrictions.Limited] or ItemRestrictions1[ItemRestrictions.LimitedUnique] then
			NewModule.resellableCount += 1
		end
	end
	return NewModule
end

function Module.fromAvatarPreviewItem(p1)
	-- upvalues: Module (copy), FFlagAXMarketplaceLicensing (copy), ParseItemLicensingFunction (copy), GetRawItemLicensingInfoFunction (copy), FFlagAXIaBPlusExclusiveUpsell (copy)
	local NewModule = Module.new()
	NewModule.name = p1.name
	NewModule.description = p1.description
	NewModule.price = p1.priceInRobux
	NewModule.productId = tostring(p1.productId)
	NewModule.collectibleItemId = p1.collectibleItemId
	NewModule.owned = p1.quantityOwned > 0
	NewModule.resellableCount = p1.quantityOwned
	NewModule.creatorId = tostring(p1.creator.id)
	NewModule.creatorName = p1.creator.name
	NewModule.creatorHasVerifiedBadge = p1.creator.hasVerifiedBadge
	NewModule.assetId = tostring(p1.id)
	NewModule.assetTypeId = tostring(p1.assetType)
	NewModule.productId = tostring(p1.productId)
	NewModule.isForSale = p1.isPurchasable
	NewModule.noPriceStatus = p1.noPriceStatus
	NewModule.meta = p1.meta
	
	if FFlagAXMarketplaceLicensing then
		NewModule.itemLicensingInfo = ParseItemLicensingFunction(GetRawItemLicensingInfoFunction(p1))
	end
	if FFlagAXIaBPlusExclusiveUpsell then
		NewModule.isPlusExclusive = p1.isPlusExclusive
	end
	if p1.itemRestrictions then
		local ItemRestrictions = {}
		
		for _, ItemRestriction in p1.itemRestrictions do
			ItemRestrictions[ItemRestriction] = true
		end
		NewModule.itemRestrictions = ItemRestrictions
	end
	return NewModule
end

function Module.fromGetProductInfo(p2)
	-- upvalues: Module (copy), ConstantsModule (copy), GetFFlagIBEnableCollectiblesSystemSupportModule (copy)
	local NewModule = Module.new()
	NewModule.name = p2.Name
	NewModule.description = p2.Description
	NewModule.price = p2.PriceInRobux
	NewModule.productType = p2.ProductType
	NewModule.remaining = p2.Remaining
	NewModule.creatorId = tostring(p2.Creator.Id)
	NewModule.creatorName = p2.Creator.Name
	NewModule.assetId = tostring(p2.AssetId)
	NewModule.assetTypeId = tostring(p2.AssetTypeId)
	NewModule.productId = tostring(p2.ProductId)
	NewModule.isForSale = p2.IsForSale
	NewModule.canBeSoldInThisGame = p2.CanBeSoldInThisGame
	NewModule.saleLocation = p2.SaleLocation
	NewModule.remaining = p2.Remaining or 0
	
	if NewModule.productType == ConstantsModule.ProductType.CollectibleItem then
		NewModule.collectibleItemId = p2.CollectibleItemId or ""
		NewModule.collectibleProductId = p2.CollectibleProductId or ""
		
		if p2.CollectiblesItemDetails then
			NewModule.collectibleLowestResalePrice = p2.CollectiblesItemDetails.CollectibleLowestResalePrice or 0
			NewModule.collectibleLowestAvailableResaleProductId = p2.CollectiblesItemDetails.CollectibleLowestAvailableResaleProductId or ""
			NewModule.collectibleLowestAvailableResaleItemInstanceId = p2.CollectiblesItemDetails.CollectibleLowestAvailableResaleItemInstanceId or ""
			NewModule.collectibleQuantityLimitPerUser = p2.CollectiblesItemDetails.CollectibleQuantityLimitPerUser or 0
			NewModule.collectibleIsLimited = p2.CollectiblesItemDetails.IsLimited
		end
	end
	NewModule.creatorHasVerifiedBadge = p2.Creator.HasVerifiedBadge
	
	if GetFFlagIBEnableCollectiblesSystemSupportModule() then
		NewModule.isLimited = p2.IsLimited
		NewModule.isLimitedUnique = p2.IsLimitedUnique
		
		return NewModule
	else
		NewModule.isLimited = p2.IsLimited or p2.IsLimitedUnique
		
		return NewModule
	end
end

function Module.fromHumanoidDescription(p2)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.assetId = tostring(p2)
	
	return NewModule
end

function Module.fromHumanoidDescriptionAccessory(p2)
	-- upvalues: Module (copy), v12 (copy)
	local NewModule = Module.new()
	NewModule.assetId = tostring(p2.AssetId)
	NewModule.meta = {}
	NewModule.meta.position = {
		x = v12(p2.Position.X),
		y = v12(p2.Position.Y),
		z = v12(p2.Position.Z)
	}
	NewModule.meta.rotation = {
		x = v12(p2.Rotation.X),
		y = v12(p2.Rotation.Y),
		z = v12(p2.Rotation.Z)
	}
	NewModule.meta.scale = {
		x = v12(p2.Scale.X),
		y = v12(p2.Scale.Y),
		z = v12(p2.Scale.Z)
	}
	
	if p2.IsLayered then
		NewModule.meta.order = p2.Order
	end
	return NewModule
end

function Module.fromGetAssetBundles(p2, BundlesAssetIsIn)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.assetId = tostring(p2)
	NewModule.bundlesAssetIsIn = BundlesAssetIsIn
	
	return NewModule
end

function Module.fromGetFavoriteForAsset(p2, IsFavorited)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.assetId = tostring(p2)
	NewModule.isFavorited = IsFavorited
	
	return NewModule
end

function Module.fromBundleInfo(p2, p3)
	-- upvalues: Module (copy), ConstantsModule (copy)
	local NewModule = Module.new()
	NewModule.assetId = tostring(p2)
	NewModule.parentBundleId = p3.bundleId
	NewModule.bundlesAssetIsIn = { p3.bundleId }
	NewModule.collectibleItemId = p3.collectibleItemId
	NewModule.collectibleProductId = p3.collectibleProductId
	NewModule.collectibleLowestResalePrice = p3.collectibleLowestResalePrice
	NewModule.collectibleLowestAvailableResaleProductId = p3.collectibleLowestAvailableResaleProductId
	NewModule.collectibleLowestAvailableResaleItemInstanceId = p3.collectibleLowestAvailableResaleItemInstanceId
	NewModule.collectibleQuantityLimitPerUser = p3.collectibleQuantityLimitPerUser
	NewModule.collectibleIsLimited = p3.collectibleIsLimited
	NewModule.isForSale = p3.isForSale
	NewModule.remaining = p3.remaining
	NewModule.owned = p3.owned
	
	if not NewModule.collectibleIsLimited then
		NewModule.isForSale = NewModule.isForSale and not NewModule.owned
	end
	NewModule.description = p3.description or ""
	NewModule.productType = ConstantsModule.ProductType.CollectibleItem
	
	if p3.price then
		NewModule.price = p3.price
	end
	return NewModule
end

function Module.fromGetAssetFavoriteCount(p2, NumFavorites)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.assetId = tostring(p2)
	NewModule.numFavorites = NumFavorites
	
	return NewModule
end

function Module.fromGetEconomyProductInfo(p2, Owned, Price, IsForSale, PremiumPricing)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.assetId = tostring(p2.assetId)
	NewModule.owned = Owned
	
	if Price then
		NewModule.price = Price
	end
	NewModule.isForSale = IsForSale
	NewModule.premiumPricing = PremiumPricing
	
	return NewModule
end

function Module.fromGetItemDetailsV2(p2)
	-- upvalues: Module (copy), GetRawItemLicensingInfoFunction (copy), FFlagAXMarketplaceLicensing (copy), ParseItemLicensingFunction (copy), CryoModule (copy)
	local NewModule = Module.new()
	NewModule.assetId = tostring(p2.id)
	NewModule.isForSale = p2.isPurchasable
	NewModule.price = p2.price or 0
	NewModule.hasResellers = p2.hasResellers
	NewModule.collectibleItemId = p2.collectibleItemId
	local ItemRestrictions = {}
	
	if p2.itemRestrictions then
		for _, ItemRestriction in p2.itemRestrictions do
			ItemRestrictions[ItemRestriction] = true
		end
		NewModule.itemRestrictions = ItemRestrictions
	end
	NewModule.saleLocationType = p2.saleLocationType
	NewModule.remaining = p2.unitsAvailableForConsumption
	NewModule.collectibleTotalQuantity = p2.totalQuantity
	NewModule.collectibleLowestResalePrice = p2.lowestResalePrice
	NewModule.isOffSale = p2.isOffSale
	NewModule.saleLocationType = p2.saleLocationType
	NewModule.numFavorites = p2.favoriteCount
	NewModule.catalogPriceStatus = p2.priceStatus
	NewModule.timedOptions = p2.timedOptions
	local RawItemLicensingInfo = GetRawItemLicensingInfoFunction(p2)
	
	if FFlagAXMarketplaceLicensing and RawItemLicensingInfo ~= nil then
		NewModule.itemLicensingInfo = ParseItemLicensingFunction(RawItemLicensingInfo) or CryoModule.None
	end
	return NewModule
end

function Module.fromGetItemDetails(p3)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.assetId = tostring(p3.Id)
	NewModule.owned = p3.Owned
	NewModule.isForSale = p3.IsPurchasable
	NewModule.price = p3.Price or 0
	NewModule.hasResellers = p3.HasResellers
	NewModule.collectibleItemId = p3.CollectibleItemId
	local ItemRestrictions = {}
	
	if p3.ItemRestrictions then
		for _, ItemRestriction in p3.ItemRestrictions do
			ItemRestrictions[ItemRestriction] = true
		end
		NewModule.itemRestrictions = ItemRestrictions
	end
	NewModule.saleLocationType = p3.SaleLocationType
	NewModule.remaining = p3.UnitsAvailableForConsumption
	NewModule.collectibleTotalQuantity = p3.TotalQuantity
	NewModule.collectibleLowestResalePrice = p3.LowestResalePrice
	NewModule.isOffSale = p3.IsOffSale
	NewModule.saleLocationType = p3.SaleLocationType
	NewModule.numFavorites = p3.FavoriteCount
	NewModule.catalogPriceStatus = p3.PriceStatus
	NewModule.creatingUniverseId = p3.CreatingUniverseId
	
	return NewModule
end

function Module.fromPurchaseSuccess(p4)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.assetId = tostring(p4)
	NewModule.owned = true
	
	return NewModule
end

function Module.fromGetVersionInfo(p4, p5)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.assetId = tostring(p4)
	NewModule.creatingUniverseId = if p5.creatingUniverseId then tostring(p5.creatingUniverseId) else nil
	
	return NewModule
end

function Module.getSaleDetailsForCollectibles(p4)
	-- upvalues: DashModule (copy), ConstantsModule (copy)
	local JoinDeepResult = DashModule.joinDeep({}, p4)
	local SaleLocation = p4.saleLocation
	
	if p4.productType == ConstantsModule.ProductType.CollectibleItem then
		local IsNotSaleLocationTypeMatch: boolean = SaleLocation and SaleLocation.SaleLocationType ~= ConstantsModule.SaleLocationType.ShopOnly
		local IsNotSaleLocationTypeMatch1: boolean = SaleLocation and SaleLocation.SaleLocationType ~= ConstantsModule.SaleLocationType.ShopAndExperiencesById
		local HasFoundIndex: boolean = SaleLocation and (SaleLocation.SaleLocationType == ConstantsModule.SaleLocationType.ShopAndExperiencesById and type(SaleLocation.UniverseIds) == "table" and table.find(SaleLocation.UniverseIds, game.GameId) ~= nil)
		local IsNotSaleLocationTypeMatch2: boolean = SaleLocation and SaleLocation.SaleLocationType ~= ConstantsModule.SaleLocationType.ExperiencesDevApiOnly
		JoinDeepResult.isForSale = p4.isForSale and (p4.canBeSoldInThisGame and (IsNotSaleLocationTypeMatch and (if IsNotSaleLocationTypeMatch1 then IsNotSaleLocationTypeMatch2 else HasFoundIndex and IsNotSaleLocationTypeMatch2)))
		
		if not p4.collectibleIsLimited then
			JoinDeepResult.isForSale = JoinDeepResult.isForSale and not JoinDeepResult.owned
			
			return JoinDeepResult
		end
	else
		JoinDeepResult.isForSale = p4.isForSale and p4.canBeSoldInThisGame
		
		if p4.canBeSoldInThisGame == nil then
			JoinDeepResult.isForSale = p4.isForSale
		end
	end
	return JoinDeepResult
end

return Module