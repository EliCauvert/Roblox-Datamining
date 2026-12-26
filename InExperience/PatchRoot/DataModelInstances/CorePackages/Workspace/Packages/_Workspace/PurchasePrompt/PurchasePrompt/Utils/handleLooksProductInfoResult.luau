-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.2ms ]]

local Parent = script:FindFirstAncestor("PurchasePrompt").Parent
local _ = require(script.Parent.Parent.types)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagHideLookDiscountPercentWithIneligibleItemsModule = require(script.Parent.Parent.Flags.FFlagHideLookDiscountPercentWithIneligibleItems)
local FFlagPurchasePromptFetchCartPricingForLooks = SharedFlagsModule.FFlagPurchasePromptFetchCartPricingForLooks
local FIntBlackbirdUpsellMinPriceForDiscountInclusive = SharedFlagsModule.FIntBlackbirdUpsellMinPriceForDiscountInclusive
local FIntBlackbirdUpsellMaxPriceForDiscountInclusive = SharedFlagsModule.FIntBlackbirdUpsellMaxPriceForDiscountInclusive

return function(p1, p2)
	-- upvalues: FFlagPurchasePromptFetchCartPricingForLooks (copy), FIntBlackbirdUpsellMaxPriceForDiscountInclusive (copy), FIntBlackbirdUpsellMinPriceForDiscountInclusive (copy), FFlagHideLookDiscountPercentWithIneligibleItemsModule (copy)
	if not p1 or not p1.look or not p1.look.items then
		return nil
	end
	local Look = p1.look
	local p3 = p2 or {}
	local T = {}
	
	for _, Value in ipairs(p3.excludedAssetIds or {}) do
		T[tostring(Value)] = true
	end
	local T1 = {}
	
	for _, Value1 in ipairs(p3.excludedBundleIds or {}) do
		T1[tostring(Value1)] = true
	end
	local T2 = {}
	
	for _, Value2 in ipairs(p3.timedOptions or {}) do
		T2[Value2.itemType .. ":" .. tostring(Value2.itemId)] = Value2.days
	end
	local PriceInRobux = 0
	local Total = 0
	local AmountInRobuxes = {}
	local LocalizedDiscountAttributions = {}
	local Flag = false
	local Flag1 = false
	local CollectibleItemIds = {}
	local CartPricingRequestedItems = {}
	local PriceInRobux1 = nil
	local DiscountInformation = nil
	local Flag2 = nil
	
	for Type, Item in ipairs(Look.items) do
		local Text = tostring(Item.id)
		
		if (Item.itemType ~= "Asset" or not T[Text]) and (Item.itemType ~= "Bundle" or not T1[Text]) then
			local Entry: number = T2[Item.itemType .. ":" .. Text]
			
			if FFlagPurchasePromptFetchCartPricingForLooks then
				local CollectibleItemId = Item.collectibleItemId or (Item.CollectibleItemId or Item.collectible_item_id)
				
				if type(CollectibleItemId) == "string" and CollectibleItemId ~= "" then
					table.insert(CollectibleItemIds, CollectibleItemId)
					local Data = { collectibleItemId = CollectibleItemId }
					
					if type(Entry) == "number" and Entry > 0 then
						Data.rentalDays = Entry
					else
						Data.isPermanent = true
					end
					table.insert(CartPricingRequestedItems, Data)
				end
			end
			PriceInRobux1 = nil
			DiscountInformation = nil
			
			if Entry and Item.timedOptions then
				Flag2 = false
				
				for _, TimedOption in ipairs(Item.timedOptions) do
					if TimedOption.days == Entry then
						PriceInRobux1 = TimedOption.price or 0
						DiscountInformation = TimedOption.discountInformation
						Flag2 = true
						break
					end
				end
				if not Flag2 then
					PriceInRobux1 = Item.priceInRobux or 0
					DiscountInformation = Item.discountInformation
				end
			else
				PriceInRobux1 = Item.priceInRobux or 0
				DiscountInformation = Item.discountInformation
			end
			PriceInRobux += PriceInRobux1
			local OriginalPrice = DiscountInformation and DiscountInformation.originalPrice or PriceInRobux1
			
			if DiscountInformation and not (OriginalPrice <= FIntBlackbirdUpsellMinPriceForDiscountInclusive or FIntBlackbirdUpsellMaxPriceForDiscountInclusive ~= 0 and OriginalPrice >= FIntBlackbirdUpsellMaxPriceForDiscountInclusive) then
				Flag = true
			else
				Flag1 = true
			end
			if DiscountInformation then
				Total += DiscountInformation.originalPrice or PriceInRobux1
				
				for _, Value3 in ipairs(DiscountInformation.discounts or {}) do
					local DiscountCampaign = Value3.discountCampaign
					
					if DiscountCampaign then
						AmountInRobuxes[DiscountCampaign] = (AmountInRobuxes[DiscountCampaign] or 0) + (Value3.robuxDiscountAmount or 0)
						
						if FFlagPurchasePromptFetchCartPricingForLooks and LocalizedDiscountAttributions[DiscountCampaign] == nil then
							local LocalizedDiscountAttribution = Value3.localizedDiscountAttribution
							
							if LocalizedDiscountAttribution ~= "" then
								LocalizedDiscountAttributions[DiscountCampaign] = LocalizedDiscountAttribution
							end
						end
					end
				end
			else
				Total += PriceInRobux1
			end
		end
	end
	local Flag1_1: boolean = FFlagHideLookDiscountPercentWithIneligibleItemsModule and (Flag and Flag1)
	local PriceDiscountDetails = {}
	
	if Total > 0 then
		for Type, AmountInRobux in pairs(AmountInRobuxes) do
			if AmountInRobux > 0 then
				table.insert(PriceDiscountDetails, {
					Type = Type,
					AmountInRobux = AmountInRobux,
					Percent = if Flag1_1 then 0 else math.round(AmountInRobux / Total * 100),
					LocalizedDiscountAttribution = if FFlagPurchasePromptFetchCartPricingForLooks then LocalizedDiscountAttributions[Type] else nil
				})
			end
		end
	end
	local LooksInfo = {
		IsForSale = true,
		Name = "Looks",
		PriceInRobux = PriceInRobux,
		UserBasePriceInRobux = Total,
		PriceDiscountDetails = PriceDiscountDetails
	}
	
	if FFlagPurchasePromptFetchCartPricingForLooks then
		if #CollectibleItemIds > 0 then
			LooksInfo.CollectibleItemIds = CollectibleItemIds
			LooksInfo.CollectibleItemId = CollectibleItemIds[1]
		end
		if #CartPricingRequestedItems > 0 then
			LooksInfo.CartPricingRequestedItems = CartPricingRequestedItems
		end
	end
	return LooksInfo
end