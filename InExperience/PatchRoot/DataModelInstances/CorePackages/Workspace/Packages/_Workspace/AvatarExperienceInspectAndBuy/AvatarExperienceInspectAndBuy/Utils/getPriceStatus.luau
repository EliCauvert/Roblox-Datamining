-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 16.5ms ]]

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local AXCommonModule = require(Parent.AXCommon)
local PriceStatusModule = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local ItemRestrictions = AXCommonModule.Enums.ItemRestrictions
local SalesLocationType = AXCommonModule.Enums.SalesLocationType
local NoPriceStatus = AXCommonModule.Enums.NoPriceStatus
local FFlagAXPurchaseFromQuantityFirst = require(Parent.AvatarExperienceFlags).FFlagAXPurchaseFromQuantityFirst
local _ = require(AvatarExperienceInspectAndBuy.Types)

local function getAvailableInExperienceOnly(p1): boolean --[[ Line: 21 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: SalesLocationType (copy)
	return p1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly
end

local function getHasLimitedAmount(p1) --[[ Line: 28 | Recovered 15 calls inlined by the compiler ]]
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

local function gethasReachedQuantityLimitOfLimitedItem(p1): boolean
	-- upvalues: ItemRestrictions (copy), getHasLimitedAmount (copy)
	local ItemRestrictions1 = p1.itemRestrictions
	local ItemRestriction = ItemRestrictions1 and ItemRestrictions1[ItemRestrictions.LimitedUnique]
	local ItemRestriction1 = ItemRestrictions1 and ItemRestrictions1[ItemRestrictions.Collectible]
	
	if (not ItemRestrictions1 or not ItemRestrictions1[ItemRestrictions.Limited]) and (not ItemRestriction and not ItemRestriction1) then
		return false
	elseif p1.collectibleItemDetails then
		local IsQuantityLimitPerUserBelow: boolean = if p1.collectibleItemDetails.quantityLimitPerUser and p1.collectibleItemDetails.resellableCount then p1.collectibleItemDetails.quantityLimitPerUser > 0 and p1.collectibleItemDetails.quantityLimitPerUser <= p1.collectibleItemDetails.resellableCount else false
		local HasResellers = p1.collectibleItemDetails.hasResellers or false
		local HasLimitedAmount = getHasLimitedAmount(p1)
		local Inverted: boolean = not (HasLimitedAmount and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount) or (IsQuantityLimitPerUserBelow or p1.isOffSale == true)
		
		return p1.isOwned == true and (Inverted and not HasResellers)
	else
		return false
	end
end

local function getIsFree(p1): boolean --[[ Line: 103 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SalesLocationType (copy), NoPriceStatus (copy), getAvailableInExperienceOnly (copy)
	if p1.isOffSale then
		return false
	else
		local Inverted = not getAvailableInExperienceOnly(p1)
		
		return p1.noPriceStatus == NoPriceStatus.Free or (Inverted and p1.priceInRobux == 0 or p1.catalogPriceStatus == "Free")
	end
end

local function getIsExperienceOnly(p1): boolean
	-- upvalues: SalesLocationType (copy), ItemRestrictions (copy), FFlagAXPurchaseFromQuantityFirst (copy), NoPriceStatus (copy), getHasLimitedAmount (copy)
	if p1.isOffSale then
		return false
	else
		local HasLimitedAmount = getHasLimitedAmount(p1)
		local IsUnitsAvailableForConsumptionAbove: boolean = HasLimitedAmount and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount
		
		return (p1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly or (p1.saleLocationType == SalesLocationType.MyExperiencesOnly or p1.saleLocationType == SalesLocationType.ExperiencesById)) and IsUnitsAvailableForConsumptionAbove or not FFlagAXPurchaseFromQuantityFirst and p1.noPriceStatus == NoPriceStatus.InExperience
	end
end

local function getIsPurchaseFromResale(p1, p2): boolean
	-- upvalues: FFlagAXPurchaseFromQuantityFirst (copy), ItemRestrictions (copy), SalesLocationType (copy), getHasLimitedAmount (copy)
	if not p1.collectibleItemDetails or not p1.collectibleItemDetails.hasResellers then
		return false
	end
	if FFlagAXPurchaseFromQuantityFirst and p2 then
		local HasLimitedAmount = getHasLimitedAmount(p1)
		
		return not (HasLimitedAmount and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount)
	end
	local IsSaleLocationTypeMatch: boolean = p1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly or (p1.saleLocationType == SalesLocationType.MyExperiencesOnly or p1.saleLocationType == SalesLocationType.ExperiencesById)
	
	if p2 and IsSaleLocationTypeMatch then
		local HasLimitedAmount = getHasLimitedAmount(p1)
		
		return not (HasLimitedAmount and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount)
	end
	if p1.collectibleItemDetails and p1.collectibleItemDetails.lowestResalePrice ~= nil and p1.saleLocationType == SalesLocationType.ShopOnly then
		return true
	end
	local IsLowestResalePriceBelow: boolean = if p1.priceInRobux and p1.collectibleItemDetails and p1.collectibleItemDetails.lowestResalePrice and p1.catalogPriceStatus ~= "Free" then p1.collectibleItemDetails.lowestResalePrice < p1.priceInRobux else p1.collectibleItemDetails and p1.collectibleItemDetails.lowestResalePrice ~= nil
	local HasLimitedAmount = getHasLimitedAmount(p1)
	local Inverted: boolean = not (HasLimitedAmount and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount) or p1.isOffSale == true
	
	if not p2 then
		return IsLowestResalePriceBelow or Inverted
	end
	local IsLowestResalePriceBelow1: boolean = IsLowestResalePriceBelow
	local Flag = nil
	
	if not IsLowestResalePriceBelow1 then
		Flag = Inverted
		IsLowestResalePriceBelow1 = Flag
	end
	if IsLowestResalePriceBelow1 then
		local HasLimitedAmount1 = getHasLimitedAmount(p1)
		local Flag1 = false
		
		if HasLimitedAmount1 and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount1 then
			Flag = true
			
			if p1.isOffSale ~= true then
				Flag1 = true
			end
		else
			Flag1 = true
		end
		if Flag1 then
			local HasLimitedAmount2 = getHasLimitedAmount(p1)
			Flag = not (HasLimitedAmount2 and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount2)
		end
	end
	return Flag
end

local function getIsSoldOut(p1): boolean
	-- upvalues: ItemRestrictions (copy), getHasLimitedAmount (copy)
	local HasLimitedAmount = getHasLimitedAmount(p1)
	local IsUnitsAvailableForConsumptionAbove: boolean = HasLimitedAmount and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount
	local HasResellers = p1.collectibleItemDetails and p1.collectibleItemDetails.hasResellers
	
	return not IsUnitsAvailableForConsumptionAbove and not HasResellers
end

local function getIsOwned(p1): boolean
	-- upvalues: ItemRestrictions (copy), getHasLimitedAmount (copy)
	local IsOwned = not getHasLimitedAmount(p1) and p1.isOwned or (if p1.collectibleItemDetails and p1.collectibleItemDetails.quantityLimitPerUser and p1.collectibleItemDetails.quantityLimitPerUser > 0 then p1.collectibleItemDetails.quantityLimitPerUser <= p1.collectibleItemDetails.resellableCount else false)
	local HasResellers = p1.collectibleItemDetails and p1.collectibleItemDetails.hasResellers
	local HasLimitedAmount = getHasLimitedAmount(p1)
	local Inverted = not (HasLimitedAmount and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount) or (IsOwned or p1.isOffSale)
	
	return p1.isOwned and (Inverted and not HasResellers)
end

local function getIsPurchasableFromRoblox(p1): boolean --[[ Line: 228 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: NoPriceStatus (copy), SalesLocationType (copy), getAvailableInExperienceOnly (copy)
	return not p1.isOffSale and p1.noPriceStatus ~= NoPriceStatus.OffSale and not getAvailableInExperienceOnly(p1)
end

local function getIsOffSale(p1) --[[ Line: 238 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: NoPriceStatus (copy)
	return p1.isOffSale or p1.noPriceStatus == NoPriceStatus.OffSale
end

local function getIsShopOnly(p1): boolean --[[ Line: 246 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SalesLocationType (copy)
	return p1.saleLocationType == SalesLocationType.ShopOnly
end

return function(p1, p2)
	-- upvalues: PriceStatusModule (copy), gethasReachedQuantityLimitOfLimitedItem (copy), ItemRestrictions (copy), getIsPurchaseFromResale (copy), SalesLocationType (copy), FFlagAXPurchaseFromQuantityFirst (copy), NoPriceStatus (copy), getHasLimitedAmount (copy), getAvailableInExperienceOnly (copy), getIsShopOnly (copy), getIsOffSale (copy), getIsFree (copy), getIsPurchasableFromRoblox (copy)
	if not p1 then
		return PriceStatusModule.Unavailable
	end
	if gethasReachedQuantityLimitOfLimitedItem(p1) then
		return PriceStatusModule.QuantityLimitReached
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
	if getIsPurchaseFromResale(p1, p2) then
		return PriceStatusModule.PurchaseFromResale
	end
	local Enabled = nil
	if p1.isOffSale then
		Enabled = false
	else
		local HasLimitedAmount2 = getHasLimitedAmount(p1)
		local IsUnitsAvailableForConsumptionAbove1: boolean = HasLimitedAmount2 and (p1.collectibleItemDetails and (p1.collectibleItemDetails.unitsAvailableForConsumption and p1.collectibleItemDetails.unitsAvailableForConsumption > 0)) or not HasLimitedAmount2
		Enabled = (getAvailableInExperienceOnly(p1) or (p1.saleLocationType == SalesLocationType.MyExperiencesOnly or p1.saleLocationType == SalesLocationType.ExperiencesById)) and IsUnitsAvailableForConsumptionAbove1 or not FFlagAXPurchaseFromQuantityFirst and p1.noPriceStatus == NoPriceStatus.InExperience
	end
	if Enabled then
		return PriceStatusModule.InExperienceOnly
	end
	if getIsShopOnly(p1) then
		return PriceStatusModule.Unavailable
	end
	local IsFree: boolean = getIsFree(p1)
	if IsFree then
		return PriceStatusModule.Free
	elseif getIsPurchasableFromRoblox(p1) then
		return PriceStatusModule.PurchaseFromRoblox
	else
		local IsOffSale = getIsOffSale(p1)
		
		return if IsOffSale then PriceStatusModule.OffSale else PriceStatusModule.Unavailable
	end
end