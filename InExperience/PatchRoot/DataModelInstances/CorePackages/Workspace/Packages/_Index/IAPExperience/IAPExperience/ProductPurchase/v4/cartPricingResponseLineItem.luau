-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local IAPExperience = script:FindFirstAncestor("IAPExperience")
local DecodeLuauUnicodeEscapesModule = require(IAPExperience.Utility.decodeLuauUnicodeEscapes)
local DiscountType = require(script.Parent.Parent.PricingTypes).DiscountType
local Config = {
	RobloxPlus = "ROBLOX_PLUS",
	MarketplaceOffer = "MARKETPLACE_OFFER",
	Offer = "OFFER"
}

local function mapCartPricingDiscountType(p1)
	-- upvalues: DiscountType (copy)
	return if p1 == "ROBLOX_PLUS" then DiscountType.RobloxPlusSubscription else DiscountType.Uncategorized
end

local function isOfferDiscountType(p1): boolean
	return p1 == "MARKETPLACE_OFFER" or p1 == "OFFER"
end

local function consolidateRobloxPlusDiscounts(List)
	-- upvalues: DiscountType (copy)
	local List1 = {}
	local Count: number? = nil
	
	for _, Value in List do
		if Value.type ~= DiscountType.RobloxPlusSubscription then
			table.insert(List1, Value)
			continue
		end
		if Count == nil then
			table.insert(List1, {
				type = Value.type,
				amountInRobux = Value.amountInRobux,
				percent = Value.percent,
				localizedDiscountAttribution = Value.localizedDiscountAttribution
			})
			Count = #List1
		else
			local Item = List1[Count]
			Item.amountInRobux += Value.amountInRobux
		end
	end
	return List1
end

return {
	getCartLineSalePriceInRobux = function(p1)
		if type(p1) == "table" then
			local PriceInRobux: number = p1.priceInRobux
			
			return if type(PriceInRobux) == "number" and not (PriceInRobux < 0) then PriceInRobux else nil
		else
			return nil
		end
	end,
	getCartLineRegularPriceInRobux = function(p1, p2)
		if type(p1) == "table" then
			local RegularPriceInRobux = p1.regularPriceInRobux
			
			if type(RegularPriceInRobux) == "number" and p2 <= RegularPriceInRobux then
				return RegularPriceInRobux
			end
		end
		return p2
	end,
	extractCartPricingMarketingOffers = function(p1)
		-- upvalues: DecodeLuauUnicodeEscapesModule (copy)
		local List = {}
		
		if type(p1) ~= "table" then
			return List
		end
		local AvailableOffers = p1.availableOffers
		
		if type(AvailableOffers) ~= "table" then
			return List
		end
		for _, AvailableOffer in AvailableOffers do
			if type(AvailableOffer) == "table" then
				local OfferId = AvailableOffer.offerId
				local LocalizedDescription = AvailableOffer.localizedDescription
				
				if type(OfferId) == "string" and OfferId ~= "" and type(LocalizedDescription) == "string" and LocalizedDescription ~= "" then
					local ExpirationTimeUtc = AvailableOffer.expirationTimeUtc
					table.insert(List, {
						offerId = OfferId,
						localizedDescription = DecodeLuauUnicodeEscapesModule(LocalizedDescription),
						selected = AvailableOffer.selected == true,
						expirationTimeUtc = if type(ExpirationTimeUtc) == "string" and ExpirationTimeUtc ~= "" then ExpirationTimeUtc else nil
					})
				end
			end
		end
		return List
	end,
	extractDiscountRowsFromLineItems = function(List)
		-- upvalues: Config (copy), DiscountType (copy), DecodeLuauUnicodeEscapesModule (copy)
		local List1 = {}
		
		if type(List) ~= "table" then
			return List1
		end
		for _, Value in List do
			if type(Value) == "table" then
				local DiscountInformation = Value.discountInformation
				
				if type(DiscountInformation) == "table" then
					local Discounts = DiscountInformation.discounts
					
					if type(Discounts) == "table" then
						for _, Discount in Discounts do
							if type(Discount) == "table" then
								local RobuxDiscountAmount: number = Discount.robuxDiscountAmount
								local LocalizedDiscountAttribution = Discount.localizedDiscountAttribution
								
								if type(RobuxDiscountAmount) ~= "number" or RobuxDiscountAmount <= 0 or type(LocalizedDiscountAttribution) ~= "string" or LocalizedDiscountAttribution == "" then continue end
								table.insert(List1, {
									percent = 0,
									type = if Discount.discountType == Config.RobloxPlus then DiscountType.RobloxPlusSubscription else DiscountType.Uncategorized,
									amountInRobux = RobuxDiscountAmount,
									localizedDiscountAttribution = DecodeLuauUnicodeEscapesModule(LocalizedDiscountAttribution)
								})
							end
						end
					end
				end
			end
		end
		return List1
	end,
	consolidateRobloxPlusDiscounts = if require(IAPExperience.Parent.SharedFlags).FFlagPurchasePromptFetchCartPricingForLooks then consolidateRobloxPlusDiscounts else nil,
	computePriceWithoutOffersDiscounts = function(List, Total): number
		-- upvalues: Config (copy)
		local Total1: number = Total
		
		if type(List) ~= "table" then
			return Total1
		end
		for _, Value in List do
			if type(Value) == "table" then
				local DiscountInformation = Value.discountInformation
				
				if type(DiscountInformation) == "table" then
					local Discounts = DiscountInformation.discounts
					
					if type(Discounts) == "table" then
						for _, Discount in Discounts do
							if type(Discount) == "table" then
								local DiscountType = Discount.discountType
								
								if DiscountType == Config.MarketplaceOffer or DiscountType == Config.Offer then
									local RobuxDiscountAmount: number = Discount.robuxDiscountAmount
									
									if type(RobuxDiscountAmount) == "number" and RobuxDiscountAmount > 0 then
										Total1 += RobuxDiscountAmount
									end
								end
							end
						end
					end
				end
			end
		end
		return Total1
	end,
	extractCartPricingSavingsSummary = function(p2)
		-- upvalues: DecodeLuauUnicodeEscapesModule (copy)
		if type(p2) ~= "table" then
			return nil
		end
		local SavingsSummary = p2.savingsSummary
		
		if type(SavingsSummary) == "string" and SavingsSummary ~= "" then
			return DecodeLuauUnicodeEscapesModule(SavingsSummary)
		else
			return nil
		end
	end
}