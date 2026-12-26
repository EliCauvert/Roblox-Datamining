-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.9ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local ItemPurchaseActionTypeEnumModule = require(AvatarExperienceCommon.Enums.ItemPurchaseActionTypeEnum)
local SalesLocationTypeModule = require(AvatarExperienceCommon.Enums.SalesLocationType)
local ItemRestrictionsModule = require(AvatarExperienceCommon.Enums.ItemRestrictions)
local FFlagAXDurablesForMIS = require(Parent.AvatarExperienceFlags).FFlagAXDurablesForMIS

local function getExperienceCount(p1): number --[[ Line: 30 | Recovered 2 calls inlined by the compiler ]]
	return #(if p1 then p1.experiences or {} else {})
end

local function getAvailableInExperienceOnly(p1): boolean --[[ Line: 35 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: SalesLocationTypeModule (copy)
	return p1.saleLocationType == SalesLocationTypeModule.ExperiencesDevApiOnly
end

local function getHasLimitedAmount(p1) --[[ Line: 39 | Recovered 11 calls inlined by the compiler ]]
	-- upvalues: ItemRestrictionsModule (copy)
	local ItemRestrictions = p1.itemRestrictions
	local ItemRestriction = ItemRestrictions and ItemRestrictions[ItemRestrictionsModule.LimitedUnique]
	local ItemRestriction1 = ItemRestrictions and ItemRestrictions[ItemRestrictionsModule.Collectible]
	
	return ItemRestrictions and ItemRestrictions[ItemRestrictionsModule.Limited] or (ItemRestriction or ItemRestriction1)
end

local function getUserHasReachedQuantityLimit(p1, p2, p3): boolean
	-- upvalues: ItemRestrictionsModule (copy)
	local ItemRestrictions = p1.itemRestrictions
	local ItemRestriction = ItemRestrictions and ItemRestrictions[ItemRestrictionsModule.LimitedUnique]
	local ItemRestriction1 = ItemRestrictions and ItemRestrictions[ItemRestrictionsModule.Collectible]
	
	if (not ItemRestrictions or not ItemRestrictions[ItemRestrictionsModule.Limited]) and (not ItemRestriction and not ItemRestriction1) and p1.isOwned then
		return true
	end
	if not p2 or not p2.quantityLimitPerUser then
		return false
	end
	local Flag = nil
	if p2 then
		Flag = false
		
		if p2.quantityLimitPerUser > 0 then
			return p2.quantityLimitPerUser <= p3
		end
	else
		Flag = false
	end
	return Flag
end

local function getOriginalStockAvailable(p1): boolean
	-- upvalues: ItemRestrictionsModule (copy), getHasLimitedAmount (copy)
	local HasLimitedAmount = getHasLimitedAmount(p1)
	
	return HasLimitedAmount and (p1.numberRobloxHasAvailable and p1.numberRobloxHasAvailable > 0) or not HasLimitedAmount
end

local function getButtonTypeIsPurchaseFromResale(p1, p2): boolean
	-- upvalues: SalesLocationTypeModule (copy), ItemRestrictionsModule (copy), getHasLimitedAmount (copy)
	if p2 and p1.hasResellers then
		local IsSaleLocationTypeMatch = p1.saleLocationType == SalesLocationTypeModule.ExperiencesDevApiOnly
		local HasLimitedAmount = getHasLimitedAmount(p1)
		local Inverted: boolean = not (HasLimitedAmount and (p1.numberRobloxHasAvailable and p1.numberRobloxHasAvailable > 0) or not HasLimitedAmount) or (p1.isOffSale == true or IsSaleLocationTypeMatch)
		
		return (if p1.priceInRobux and p1.lowestResalePrice then p1.lowestResalePrice < p1.priceInRobux else p1.lowestResalePrice ~= nil) or Inverted
	else
		return false
	end
end

local function getButtonTypeIsFree(p1): boolean --[[ Line: 87 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SalesLocationTypeModule (copy), getAvailableInExperienceOnly (copy)
	return not p1.isOffSale and (not getAvailableInExperienceOnly(p1) and p1.priceInRobux == 0)
end

local function getButtonTypeIsExperienceLink(p1, p2): boolean
	-- upvalues: SalesLocationTypeModule (copy), ItemRestrictionsModule (copy), getHasLimitedAmount (copy), getExperienceCount (copy)
	if p1.isOffSale then
		return false
	else
		local HasLimitedAmount = getHasLimitedAmount(p1)
		local IsNumberRobloxHasAvailableAbove: boolean = HasLimitedAmount and (p1.numberRobloxHasAvailable and p1.numberRobloxHasAvailable > 0) or not HasLimitedAmount
		local IsExperienceCountAbove = getExperienceCount(p2) > 0
		
		return p1.saleLocationType == SalesLocationTypeModule.ExperiencesDevApiOnly and (IsExperienceCountAbove and IsNumberRobloxHasAvailableAbove)
	end
end

local function getButtonTypeIsSoldOut(p1, p2): boolean
	-- upvalues: ItemRestrictionsModule (copy), getHasLimitedAmount (copy)
	local HasLimitedAmount = getHasLimitedAmount(p1)
	local IsNumberRobloxHasAvailableAbove: boolean = HasLimitedAmount and (p1.numberRobloxHasAvailable and p1.numberRobloxHasAvailable > 0) or not HasLimitedAmount
	local HasResellers = p2 and p1.hasResellers
	
	return not IsNumberRobloxHasAvailableAbove and not HasResellers
end

local function getButtonTypeIsCustomizeLink(p1, p2, p3, p4): boolean
	-- upvalues: FFlagAXDurablesForMIS (copy), ItemRestrictionsModule (copy), getHasLimitedAmount (copy)
	local IsOwned = not getHasLimitedAmount(p1) and p1.isOwned or (if p2 and p2.quantityLimitPerUser and (p2 and p2.quantityLimitPerUser > 0) then p2.quantityLimitPerUser <= p3 else false)
	local HasResellers = p4 and p1.hasResellers
	local HasLimitedAmount = getHasLimitedAmount(p1)
	local Inverted = not (HasLimitedAmount and (p1.numberRobloxHasAvailable and p1.numberRobloxHasAvailable > 0) or not HasLimitedAmount) or (IsOwned or p1.isOffSale)
	
	return (if FFlagAXDurablesForMIS then p1.isOwned and not p1.expirationTime else p1.isOwned) and (Inverted and not HasResellers)
end

local function getButtonTypeIsPurchasableFromRoblox(p1): boolean --[[ Line: 127 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SalesLocationTypeModule (copy), getAvailableInExperienceOnly (copy)
	return not p1.isOffSale and not getAvailableInExperienceOnly(p1)
end

local function getButtonTypeIsQuantityLimitExceeded(_, p1, p2): boolean --[[ Line: 134 | Recovered 1 call inlined by the compiler ]]
	return p1 ~= nil and p1.quantityLimitPerUser ~= nil and (p1.quantityLimitPerUser > 0 and p1.quantityLimitPerUser <= p2)
end

return function(p1, p2, p3, p4)
	-- upvalues: ItemPurchaseActionTypeEnumModule (copy), FFlagAXDurablesForMIS (copy), ItemRestrictionsModule (copy), SalesLocationTypeModule (copy), getHasLimitedAmount (copy), getButtonTypeIsQuantityLimitExceeded (copy), getAvailableInExperienceOnly (copy), getExperienceCount (copy), getButtonTypeIsFree (copy), getButtonTypeIsPurchasableFromRoblox (copy)
	if not p1 then
		return ItemPurchaseActionTypeEnumModule.Disabled
	end
	if getButtonTypeIsQuantityLimitExceeded(nil, p2, p3) then
		return ItemPurchaseActionTypeEnumModule.QuantityLimitExceeded
	end
	local IsOwned = not getHasLimitedAmount(p1) and p1.isOwned or (if p2 and p2.quantityLimitPerUser and (p2 and p2.quantityLimitPerUser > 0) then p2.quantityLimitPerUser <= p3 else false)
	local HasResellers = p4 and p1.hasResellers
	local HasLimitedAmount = getHasLimitedAmount(p1)
	local Inverted = not (HasLimitedAmount and (p1.numberRobloxHasAvailable and p1.numberRobloxHasAvailable > 0) or not HasLimitedAmount) or (IsOwned or p1.isOffSale)
	
	if (if FFlagAXDurablesForMIS then p1.isOwned and not p1.expirationTime else p1.isOwned) and (Inverted and not HasResellers) then
		return ItemPurchaseActionTypeEnumModule.CustomizeLink
	end
	local HasLimitedAmount1 = getHasLimitedAmount(p1)
	local IsNumberRobloxHasAvailableAbove: boolean = HasLimitedAmount1 and (p1.numberRobloxHasAvailable and p1.numberRobloxHasAvailable > 0) or not HasLimitedAmount1
	local HasResellers1 = p4 and p1.hasResellers
	
	if not IsNumberRobloxHasAvailableAbove and not HasResellers1 then
		return ItemPurchaseActionTypeEnumModule.SoldOut
	end
	local IsLowestResalePriceBelow = nil
	if p4 and p1.hasResellers then
		local AvailableInExperienceOnly: boolean = getAvailableInExperienceOnly(p1)
		local HasLimitedAmount2 = getHasLimitedAmount(p1)
		local Inverted1: boolean = not (HasLimitedAmount2 and (p1.numberRobloxHasAvailable and p1.numberRobloxHasAvailable > 0) or not HasLimitedAmount2) or (p1.isOffSale == true or AvailableInExperienceOnly)
		IsLowestResalePriceBelow = (if p1.priceInRobux and p1.lowestResalePrice then p1.lowestResalePrice < p1.priceInRobux else p1.lowestResalePrice ~= nil) or Inverted1
	else
		IsLowestResalePriceBelow = false
	end
	if IsLowestResalePriceBelow then
		return ItemPurchaseActionTypeEnumModule.PurchaseFromResale
	end
	local Enabled = nil
	if p1.isOffSale then
		Enabled = false
	else
		local HasLimitedAmount3 = getHasLimitedAmount(p1)
		local IsNumberRobloxHasAvailableAbove1: boolean = HasLimitedAmount3 and (p1.numberRobloxHasAvailable and p1.numberRobloxHasAvailable > 0) or not HasLimitedAmount3
		local IsExperienceCountAbove = getExperienceCount(p2) > 0
		Enabled = getAvailableInExperienceOnly(p1) and (IsExperienceCountAbove and IsNumberRobloxHasAvailableAbove1)
	end
	if Enabled then
		return ItemPurchaseActionTypeEnumModule.ExperienceLink
	elseif getButtonTypeIsFree(p1) then
		return ItemPurchaseActionTypeEnumModule.Free
	else
		local ButtonTypeIsPurchasableFromRoblox: boolean = getButtonTypeIsPurchasableFromRoblox(p1)
		
		return if ButtonTypeIsPurchasableFromRoblox then ItemPurchaseActionTypeEnumModule.PurchaseFromRoblox else ItemPurchaseActionTypeEnumModule.Disabled
	end
end