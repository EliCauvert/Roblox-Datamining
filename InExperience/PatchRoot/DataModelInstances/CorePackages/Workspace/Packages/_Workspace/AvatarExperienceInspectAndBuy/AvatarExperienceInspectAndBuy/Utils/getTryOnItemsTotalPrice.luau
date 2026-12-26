-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local _ = require(Parent.AXCommon)
local _ = require(AvatarExperienceInspectAndBuy.Types)
local PriceStatusModule = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local GetPriceStatusModule = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatus)
local _ = require(AvatarExperienceInspectAndBuy.Utils.getPriceLineContent)
local GetPriceInRobuxFunction = require(AvatarExperienceInspectAndBuy.Utils.itemDetailsUtils).getPriceInRobux
local GetPriceStatusInShopModule = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatusInShop)
local IsPurchasableItemFunction = require(AvatarExperienceInspectAndBuy.Utils.bulkPurchaseUtils).isPurchasableItem
local FFlagAXIaBEnableShopContext = require(Parent.AvatarExperienceFlags).FFlagAXIaBEnableShopContext
local FIntBlackbirdUpsellMinPriceForDiscountInclusive = require(Parent.SharedFlags).FIntBlackbirdUpsellMinPriceForDiscountInclusive
local FIntBlackbirdUpsellMaxPriceForDiscountInclusive = require(Parent.SharedFlags).FIntBlackbirdUpsellMaxPriceForDiscountInclusive
local Flags = { isShopContext = true }

local function getDiscount(ItemData, Free) --[[ Line: 52 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: PriceStatusModule (copy)
	if Free == PriceStatusModule.PurchaseFromRoblox then
		local DiscountInformation = ItemData.discountInformation
		
		return if DiscountInformation and DiscountInformation.totalDiscountAmount and DiscountInformation.totalDiscountAmount > 0 then DiscountInformation else nil
	else
		return nil
	end
end

local function isDiscountEligible(p1): boolean --[[ Line: 68 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FIntBlackbirdUpsellMaxPriceForDiscountInclusive (copy), FIntBlackbirdUpsellMinPriceForDiscountInclusive (copy)
	return p1 ~= nil and (FIntBlackbirdUpsellMinPriceForDiscountInclusive < p1.originalPrice and (FIntBlackbirdUpsellMaxPriceForDiscountInclusive == 0 or p1.originalPrice < FIntBlackbirdUpsellMaxPriceForDiscountInclusive))
end

local function classifyPriceStatus(p1, p2)
	-- upvalues: FFlagAXIaBEnableShopContext (copy), GetPriceStatusInShopModule (copy), GetPriceStatusModule (copy)
	if FFlagAXIaBEnableShopContext and p2.isShopContext then
		return GetPriceStatusInShopModule(p1)
	else
		return GetPriceStatusModule(p1, true)
	end
end

return function(List, p1)
	-- upvalues: Flags (copy), FFlagAXIaBEnableShopContext (copy), GetPriceStatusInShopModule (copy), GetPriceStatusModule (copy), IsPurchasableItemFunction (copy), PriceStatusModule (copy), GetPriceInRobuxFunction (copy), FIntBlackbirdUpsellMaxPriceForDiscountInclusive (copy), FIntBlackbirdUpsellMinPriceForDiscountInclusive (copy), getDiscount (copy), isDiscountEligible (copy)
	local p2 = p1 or Flags
	local TotalPrice = 0
	local OriginalPrice = 0
	local ItemCount = 0
	local Flag = false
	local Flag1 = false
	
	for _, Value in List do
		if Value.isEquipped then
			local ItemData = Value.itemData
			local PriceStatusInShopModule = if FFlagAXIaBEnableShopContext and p2.isShopContext then GetPriceStatusInShopModule(ItemData) else GetPriceStatusModule(ItemData, true)
			
			if IsPurchasableItemFunction(PriceStatusInShopModule) then
				local PriceInRobux = nil
				if PriceStatusInShopModule == PriceStatusModule.Free then
					PriceInRobux = GetPriceInRobuxFunction(Value.itemData, PriceStatusInShopModule) or 0
				else
					local PriceInRobux1 = GetPriceInRobuxFunction(Value.itemData, PriceStatusInShopModule)
					
					if PriceInRobux1 ~= nil then
						PriceInRobux = PriceInRobux1
					else
						continue
					end
				end
				local ItemData1 = Value.itemData
				local Discount = getDiscount(ItemData1, PriceStatusInShopModule)
				TotalPrice += PriceInRobux
				OriginalPrice += if Discount then Discount.originalPrice else PriceInRobux
				
				if isDiscountEligible(Discount) then
					Flag = true
				else
					Flag1 = true
				end
				ItemCount += 1
			end
		end
	end
	return {
		totalPrice = TotalPrice,
		originalPrice = OriginalPrice,
		itemCount = ItemCount,
		hasNonDiscountedItems = Flag and Flag1
	}
end