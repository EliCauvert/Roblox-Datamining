-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.2ms ]]

local function parseEligibleOffers(EligibleOffers)
	assert(type(EligibleOffers) == "table", "Expected EligibleOffers to be a table")
	local List = {}
	
	for _, EligibleOffer in ipairs(EligibleOffers) do
		assert(type(EligibleOffer) == "table", "Expected each EligibleOffer to be a table")
		table.insert(List, {
			Duration = tonumber(EligibleOffer.Duration) or 0,
			OfferType = tostring(EligibleOffer.OfferType or ""),
			PeriodType = tostring(EligibleOffer.PeriodType or "")
		})
	end
	return List
end

local function parseRobloxSubscriptionDiscounts(PrivateServerDiscounts)
	if type(PrivateServerDiscounts) ~= "table" then
		return nil
	end
	local List = {}
	
	for _, PrivateServerDiscount in ipairs(PrivateServerDiscounts) do
		if type(PrivateServerDiscount) == "table" then
			table.insert(List, {
				DiscountPercent = tonumber(PrivateServerDiscount.DiscountPercent) or 0,
				PeriodIndex = tonumber(PrivateServerDiscount.PeriodIndex) or 0,
				TierId = tostring(PrivateServerDiscount.TierId or "")
			})
		end
	end
	return List
end

local function parseFeatureConfig(FeatureConfig)
	-- upvalues: parseRobloxSubscriptionDiscounts (copy)
	assert(type(FeatureConfig) == "table", "Expected FeatureConfig to be a table")
	
	return {
		IsRobuxTransferEnabled = FeatureConfig.IsRobuxTransferEnabled == true,
		IsTradingEnabled = FeatureConfig.IsTradingEnabled == true,
		IsUgcPublishingEnabled = FeatureConfig.IsUgcPublishingEnabled == true,
		VirtualTransactionDiscounts = parseRobloxSubscriptionDiscounts(FeatureConfig.VirtualTransactionDiscounts),
		PrivateServerDiscounts = parseRobloxSubscriptionDiscounts(FeatureConfig.PrivateServerDiscounts)
	}
end

local function parseRobloxSubscriptionProductDetails(RobloxSubscriptionProductDetails) --[[ Line: 96 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: parseFeatureConfig (copy)
	assert(type(RobloxSubscriptionProductDetails) == "table", "Expected RobloxSubscriptionProductDetails to be a table")
	
	return {
		FeatureConfig = parseFeatureConfig(RobloxSubscriptionProductDetails.FeatureConfig)
	}
end

local function parseProductTypeDetails(p1)
	-- upvalues: parseFeatureConfig (copy), parseRobloxSubscriptionProductDetails (copy)
	assert(type(p1) == "table", "Expected ProductTypeDetails to be a table")
	local T = {}
	local RobloxSubscriptionProductDetails = p1.RobloxSubscriptionProductDetails
	T.RobloxSubscriptionProductDetails = parseRobloxSubscriptionProductDetails(RobloxSubscriptionProductDetails)
	
	return T
end

local function parseLocalizedPrice(LocalizedPrice)
	assert(type(LocalizedPrice) == "table", "Expected LocalizedPrice to be a table")
	
	return {
		CurrencyCode = tostring(LocalizedPrice.CurrencyCode or ""),
		Nanos = tonumber(LocalizedPrice.Nanos) or 0,
		Units = tonumber(LocalizedPrice.Units) or 0
	}
end

local function parseProductKey(ProductKey)
	return if type(ProductKey) == "table" then {
		Id = tostring(ProductKey.Id or ""),
		Type = tostring(ProductKey.Type or "")
	} else { Id = "", Type = "" }
end

local function parseEligibleOffersFromRest(EligibleOffers)
	if type(EligibleOffers) ~= "table" then
		return {}
	end
	local List = {}
	
	for _, EligibleOffer in ipairs(EligibleOffers) do
		if type(EligibleOffer) == "table" then
			local FreeTrialOffer = if type(EligibleOffer.freeTrialOffer) == "table" then EligibleOffer.freeTrialOffer else nil
			table.insert(List, {
				Duration = tonumber(FreeTrialOffer and FreeTrialOffer.duration) or 0,
				OfferType = tostring(EligibleOffer.offerType or ""),
				PeriodType = tostring(FreeTrialOffer and FreeTrialOffer.periodType or "")
			})
		end
	end
	return List
end

local function parseDiscountsFromRest(PrivateServerDiscounts)
	if type(PrivateServerDiscounts) ~= "table" then
		return nil
	end
	local List = {}
	
	for _, PrivateServerDiscount in ipairs(PrivateServerDiscounts) do
		if type(PrivateServerDiscount) == "table" then
			table.insert(List, {
				DiscountPercent = tonumber(PrivateServerDiscount.discountPercent) or 0,
				PeriodIndex = tonumber(PrivateServerDiscount.periodIndex) or 0,
				TierId = tostring(PrivateServerDiscount.tierId or "")
			})
		end
	end
	return List
end

local function parseFeatureConfigFromRest(FeatureConfig)
	-- upvalues: parseDiscountsFromRest (copy)
	local FeatureConfig1 = if type(FeatureConfig) == "table" then FeatureConfig else {}
	
	return {
		IsRobuxTransferEnabled = FeatureConfig1.isRobuxTransferEnabled == true,
		IsTradingEnabled = FeatureConfig1.isTradingEnabled == true,
		IsUgcPublishingEnabled = FeatureConfig1.isUgcPublishingEnabled == true,
		VirtualTransactionDiscounts = parseDiscountsFromRest(FeatureConfig1.virtualTransactionDiscounts),
		PrivateServerDiscounts = parseDiscountsFromRest(FeatureConfig1.privateServerDiscounts)
	}
end

local function parseLocalizedPriceFromRest(LocalizedPrice)
	local LocalizedPrice1 = if type(LocalizedPrice) == "table" then LocalizedPrice else {}
	
	return {
		CurrencyCode = tostring(LocalizedPrice1.currencyCode or ""),
		Nanos = tonumber(LocalizedPrice1.nanos) or 0,
		Units = tonumber(LocalizedPrice1.units) or 0
	}
end

local function parseProductKeyFromRest(ProductKey)
	return if type(ProductKey) == "table" then {
		Id = tostring(ProductKey.id or ""),
		Type = tostring(ProductKey.type or "")
	} else { Id = "", Type = "" }
end

local Module = {
	new = function(p1)
		return p1
	end
}

function Module.format(List)
	-- upvalues: parseEligibleOffers (copy), parseLocalizedPrice (copy), parseProductKey (copy), parseFeatureConfig (copy), Module (copy), parseRobloxSubscriptionProductDetails (copy)
	assert(type(List) == "table", "Expected products response to be a table")
	local NewResults = {}
	
	for _, Value in ipairs(List) do
		if type(Value) == "table" then
			assert(type(Value.PeriodType) == "string" and Value.PeriodType ~= "", "Missing or invalid PeriodType")
			local Data = {
				EligibleOffers = parseEligibleOffers(Value.EligibleOffers),
				LocalizedPrice = parseLocalizedPrice(Value.LocalizedPrice),
				LocalizedPriceDisplayString = type(Value.LocalizedPriceDisplayString) == "string" and Value.LocalizedPriceDisplayString or nil,
				PeriodType = tostring(Value.PeriodType),
				ProductKey = parseProductKey(Value.ProductKey)
			}
			local ProductTypeDetails = Value.ProductTypeDetails
			assert(type(ProductTypeDetails) == "table", "Expected ProductTypeDetails to be a table")
			local ProductTypeDetails1 = {}
			local RobloxSubscriptionProductDetails = ProductTypeDetails.RobloxSubscriptionProductDetails
			ProductTypeDetails1.RobloxSubscriptionProductDetails = parseRobloxSubscriptionProductDetails(RobloxSubscriptionProductDetails)
			Data.ProductTypeDetails = ProductTypeDetails1
			table.insert(NewResults, Module.new(Data))
		else
			error("Expected each product to be a table")
		end
	end
	return NewResults
end

function Module.formatFromRest(p1)
	-- upvalues: parseEligibleOffersFromRest (copy), parseLocalizedPriceFromRest (copy), parseProductKeyFromRest (copy), parseFeatureConfigFromRest (copy), Module (copy)
	assert(type(p1) == "table", "Expected products response to be a table")
	local Products = p1.products
	
	if type(Products) ~= "table" then
		return {}
	end
	local NewResults = {}
	
	for _, Product in ipairs(Products) do
		if type(Product) == "table" and type(Product.periodType) == "string" and Product.periodType ~= "" then
			table.insert(NewResults, Module.new({
				EligibleOffers = parseEligibleOffersFromRest(Product.eligibleOffers),
				LocalizedPrice = parseLocalizedPriceFromRest(Product.localizedPrice),
				LocalizedPriceDisplayString = type(Product.localizedPriceDisplayString) == "string" and Product.localizedPriceDisplayString or nil,
				PeriodType = tostring(Product.periodType),
				ProductKey = parseProductKeyFromRest(Product.productKey),
				ProductTypeDetails = {
					RobloxSubscriptionProductDetails = {
						FeatureConfig = parseFeatureConfigFromRest(Product.productTypeDetails and (Product.productTypeDetails.robloxSubscriptionProductDetails and Product.productTypeDetails.robloxSubscriptionProductDetails.featureConfig))
					}
				}
			}))
		end
	end
	return NewResults
end

function Module.mock(List)
	-- upvalues: Module (copy)
	local Data = {
		LocalizedPriceDisplayString = "$12.99",
		PeriodType = "Month",
		EligibleOffers = {
			{
				Duration = 1,
				OfferType = "FreeTrial",
				PeriodType = "Month"
			}
		},
		LocalizedPrice = { CurrencyCode = "USD", Nanos = 990000000, Units = 12 },
		ProductKey = { Id = "8429606799668938154", Type = "Blackbird" },
		ProductTypeDetails = {
			RobloxSubscriptionProductDetails = {
				FeatureConfig = {
					IsRobuxTransferEnabled = true,
					IsTradingEnabled = true,
					IsUgcPublishingEnabled = true,
					VirtualTransactionDiscounts = {
						{
							DiscountPercent = 1,
							PeriodIndex = 0,
							TierId = "percent_1"
						},
						{
							DiscountPercent = 50,
							PeriodIndex = 2,
							TierId = "percent_50"
						}
					},
					PrivateServerDiscounts = {
						{ DiscountPercent = 100, PeriodIndex = 0, TierId = "free" }
					}
				}
			}
		}
	}
	
	if type(List) == "table" then
		for i, Value in pairs(List) do
			Data[i] = Value
		end
	end
	return Module.new(Data)
end

return Module