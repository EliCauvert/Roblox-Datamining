-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.3ms ]]

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local AXCommonModule = require(AvatarExperienceInspectAndBuy.Parent.AXCommon)
local PriceStatusModule = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local ItemRestrictions = AXCommonModule.Enums.ItemRestrictions
local SalesLocationType = AXCommonModule.Enums.SalesLocationType
local NoPriceStatus = AXCommonModule.Enums.NoPriceStatus
local _ = require(AvatarExperienceInspectAndBuy.Types)

local function getAvailableInExperienceOnly(p1): boolean --[[ Line: 32 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: SalesLocationType (copy)
	return p1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly
end

local function getHasLimitedAmount(p1) --[[ Line: 36 | Recovered 10 calls inlined by the compiler ]]
	-- upvalues: ItemRestrictions (copy)
	local ItemRestrictions1 = p1.itemRestrictions
	local ItemRestriction = ItemRestrictions1 and ItemRestrictions1[ItemRestrictions.LimitedUnique]
	local ItemRestriction1 = ItemRestrictions1 and ItemRestrictions1[ItemRestrictions.Collectible]
	
	return ItemRestrictions1 and ItemRestrictions1[ItemRestrictions.Limited] or (ItemRestriction or ItemRestriction1)
end

local function getUserHasReachedQuantityLimit(p1)
	-- upvalues: ItemRestrictions (copy)
	local ItemRestrictions1 = p1.itemRestrictions
	local ItemRestriction = ItemRestrictions1 and ItemRestrictions1[ItemRestrictions.LimitedUnique]
	local ItemRestriction1 = ItemRestrictions1 and ItemRestrictions1[ItemRestrictions.Collectible]
	
	return (not ItemRestrictions1 or not ItemRestrictions1[ItemRestrictions.Limited]) and (not ItemRestriction and not ItemRestriction1) and p1.isOwned or (if p1.collectibleItemDetails and p1.collectibleItemDetails.quantityLimitPerUser then p1.collectibleItemDetails.quantityLimitPerUser > 0 and p1.collectibleItemDetails.quantityLimitPerUser <= p1.collectibleItemDetails.resellableCount else false)
end

local function getOriginalStockAvailable(p1): boolean
	-- upvalues: ItemRestrictions (copy), getHasLimitedAmount (copy)
	local HasLimitedAmount = getHasLimitedAmount(p1)
	
	return HasLimitedAmount and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount
end

local function getIsOwned(p1): boolean
	-- upvalues: ItemRestrictions (copy), getHasLimitedAmount (copy)
	local IsOwned = not getHasLimitedAmount(p1) and p1.isOwned or (if p1.collectibleItemDetails and p1.collectibleItemDetails.quantityLimitPerUser and p1.collectibleItemDetails.quantityLimitPerUser > 0 then p1.collectibleItemDetails.quantityLimitPerUser <= p1.collectibleItemDetails.resellableCount else false)
	local HasResellers = p1.collectibleItemDetails and p1.collectibleItemDetails.hasResellers
	local HasLimitedAmount = getHasLimitedAmount(p1)
	local Inverted = not (HasLimitedAmount and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount) or (IsOwned or p1.isOffSale)
	
	return p1.isOwned and (Inverted and not HasResellers)
end

local function getIsSoldOut(p1): boolean
	-- upvalues: ItemRestrictions (copy), getHasLimitedAmount (copy)
	local HasLimitedAmount = getHasLimitedAmount(p1)
	local IsUnitsAvailableForConsumptionAbove: boolean = HasLimitedAmount and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount
	local HasResellers = p1.collectibleItemDetails and p1.collectibleItemDetails.hasResellers
	
	return not IsUnitsAvailableForConsumptionAbove and not HasResellers
end

local function getIsPurchaseFromResale(p1): boolean
	-- upvalues: ItemRestrictions (copy), getHasLimitedAmount (copy)
	if p1.collectibleItemDetails and p1.collectibleItemDetails.hasResellers then
		local HasLimitedAmount = getHasLimitedAmount(p1)
		local Inverted: boolean = not (HasLimitedAmount and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount) or p1.isOffSale == true
		
		return (if p1.priceInRobux and p1.collectibleItemDetails and p1.collectibleItemDetails.lowestResalePrice and p1.catalogPriceStatus ~= "Free" then p1.collectibleItemDetails.lowestResalePrice < p1.priceInRobux else p1.collectibleItemDetails and p1.collectibleItemDetails.lowestResalePrice ~= nil) or Inverted
	else
		return false
	end
end

local function getIsExperienceOnly(p1): boolean
	-- upvalues: SalesLocationType (copy), ItemRestrictions (copy), getHasLimitedAmount (copy)
	if p1.isOffSale then
		return false
	else
		local HasLimitedAmount = getHasLimitedAmount(p1)
		local IsUnitsAvailableForConsumptionAbove: boolean = HasLimitedAmount and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount
		
		return (p1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly or (p1.saleLocationType == SalesLocationType.MyExperiencesOnly or p1.saleLocationType == SalesLocationType.ExperiencesById)) and IsUnitsAvailableForConsumptionAbove
	end
end

local function getIsFree(p1): boolean --[[ Line: 107 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SalesLocationType (copy), NoPriceStatus (copy), getAvailableInExperienceOnly (copy)
	if p1.isOffSale then
		return false
	else
		local Inverted = not getAvailableInExperienceOnly(p1)
		
		return p1.noPriceStatus == NoPriceStatus.Free or (Inverted and p1.priceInRobux == 0 or p1.catalogPriceStatus == "Free")
	end
end

local function getIsPurchasableFromRoblox(p1): boolean --[[ Line: 117 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: NoPriceStatus (copy), SalesLocationType (copy), getAvailableInExperienceOnly (copy)
	return not p1.isOffSale and p1.noPriceStatus ~= NoPriceStatus.OffSale and not getAvailableInExperienceOnly(p1)
end

return function(p1)
	-- upvalues: PriceStatusModule (copy), ItemRestrictions (copy), getIsPurchaseFromResale (copy), SalesLocationType (copy), NoPriceStatus (copy), getHasLimitedAmount (copy), getAvailableInExperienceOnly (copy), getIsFree (copy), getIsPurchasableFromRoblox (copy)
	if not p1 then
		return PriceStatusModule.Unavailable
	end
	local IsOwned = not getHasLimitedAmount(p1) and p1.isOwned or (if p1.collectibleItemDetails and p1.collectibleItemDetails.quantityLimitPerUser and p1.collectibleItemDetails.quantityLimitPerUser > 0 then p1.collectibleItemDetails.quantityLimitPerUser <= p1.collectibleItemDetails.resellableCount else false)
	local HasResellers = p1.collectibleItemDetails and p1.collectibleItemDetails.hasResellers
	local HasLimitedAmount = getHasLimitedAmount(p1)
	local Inverted = not (HasLimitedAmount and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount) or (IsOwned or p1.isOffSale)
	
	if p1.isOwned and (Inverted and not HasResellers) then
		return PriceStatusModule.Owned
	end
	local HasLimitedAmount1 = getHasLimitedAmount(p1)
	local IsUnitsAvailableForConsumptionAbove: boolean = HasLimitedAmount1 and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount1
	local HasResellers1 = p1.collectibleItemDetails and p1.collectibleItemDetails.hasResellers
	
	if not IsUnitsAvailableForConsumptionAbove and not HasResellers1 then
		return PriceStatusModule.SoldOut
	end
	if getIsPurchaseFromResale(p1) then
		return PriceStatusModule.PurchaseFromResale
	end
	local Enabled = nil
	if p1.isOffSale then
		Enabled = false
	else
		local HasLimitedAmount2 = getHasLimitedAmount(p1)
		local IsUnitsAvailableForConsumptionAbove1: boolean = HasLimitedAmount2 and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount2
		Enabled = (getAvailableInExperienceOnly(p1) or (p1.saleLocationType == SalesLocationType.MyExperiencesOnly or p1.saleLocationType == SalesLocationType.ExperiencesById)) and IsUnitsAvailableForConsumptionAbove1
	end
	if Enabled then
		return PriceStatusModule.InExperienceOnly
	end
	local IsFree: boolean = getIsFree(p1)
	if IsFree then
		return PriceStatusModule.Free
	else
		local IsPurchasableFromRoblox: boolean = getIsPurchasableFromRoblox(p1)
		
		return if IsPurchasableFromRoblox then PriceStatusModule.PurchaseFromRoblox else PriceStatusModule.Unavailable
	end
end