-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local Parent = script.Parent.Parent
local PurchaseErrorModule = require(Parent.Enums.PurchaseError)
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.Parent.LuauPolyfill)
local FFlagRefreshPriceOnRetryAfterUpsellModule = require(Parent.Flags.FFlagRefreshPriceOnRetryAfterUpsell)
local FFlagEnableFetchCartPricingDuringInExperience = require(Parent.Parent.SharedFlags).FFlagEnableFetchCartPricingDuringInExperience
local GetCatalogItemDetailsModule = require(Parent.Network.getCatalogItemDetails)
local GetResellersModule = require(Parent.Network.getResellers)
local ResolveRefreshedExpectedPriceModule = require(Parent.Utils.resolveRefreshedExpectedPrice)
local FFlagFixTimedOptionRefreshModule = require(Parent.Flags.FFlagFixTimedOptionRefresh)
local ResolveRefreshedProductInfoModule = require(Parent.Utils.resolveRefreshedProductInfo)

local function convertDiscountInfoToPriceDiscountDetails(DiscountInformation)
	if not DiscountInformation or type(DiscountInformation.discounts) ~= "table" then
		return nil
	end
	local List = {}
	
	for _, Discount in ipairs(DiscountInformation.discounts) do
		table.insert(List, {
			Type = Discount.discountCampaign,
			AmountInRobux = Discount.robuxDiscountAmount,
			Percent = Discount.robuxDiscountPercentage
		})
	end
	return List
end

local function normalizeBundleFields(p1)
	-- upvalues: convertDiscountInfoToPriceDiscountDetails (copy)
	if not p1.UserBasePriceInRobux then
		local DiscountInformation = p1.discountInformation
		p1.UserBasePriceInRobux = p1.BasePriceInRobux or ((if DiscountInformation then DiscountInformation.originalPrice else nil) or (p1.PriceInRobux or ((if p1.product then p1.product.priceInRobux else nil) or 0)))
	end
	if not p1.PriceDiscountDetails and p1.discountInformation then
		p1.PriceDiscountDetails = convertDiscountInfoToPriceDiscountDetails(p1.discountInformation)
	end
	return p1
end

return function(p1, p2, p3, Callback)
	-- upvalues: FFlagEnableFetchCartPricingDuringInExperience (copy), normalizeBundleFields (copy), PromiseModule (copy), PurchaseErrorModule (copy), FFlagRefreshPriceOnRetryAfterUpsellModule (copy), GetCatalogItemDetailsModule (copy), GetResellersModule (copy), FFlagFixTimedOptionRefreshModule (copy), ResolveRefreshedProductInfoModule (copy), ResolveRefreshedExpectedPriceModule (copy)
	local BundleDetails = p1.getBundleDetails(p2):andThen(function(Result)
		-- upvalues: FFlagEnableFetchCartPricingDuringInExperience (upval), Callback (copy), normalizeBundleFields (upval), PromiseModule (upval)
		if FFlagEnableFetchCartPricingDuringInExperience and Result.collectibleItemDetail and Result.collectibleItemDetail.collectibleItemId and Callback then
			return Callback(Result.collectibleItemDetail.collectibleItemId):andThen(function()
				-- upvalues: normalizeBundleFields (upval), Result (copy)
				return (normalizeBundleFields(Result))
			end):catch(function()
				-- upvalues: normalizeBundleFields (upval), Result (copy)
				return (normalizeBundleFields(Result))
			end)
		else
			return PromiseModule.resolve((normalizeBundleFields(Result)))
		end
	end):catch(function(_)
		-- upvalues: PromiseModule (upval), PurchaseErrorModule (upval)
		return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
	end)
	
	if FFlagRefreshPriceOnRetryAfterUpsellModule and p3 then
		local CollectibleItemId = p3.collectibleItemId
		local CollectibleItemInstanceId = p3.collectibleItemInstanceId
		
		return PromiseModule.all({
			bundleDetails = BundleDetails,
			refreshedExpectedPrice = PromiseModule.all({
				catalogItemDetails = GetCatalogItemDetailsModule(p1, p2, "bundle"):catch(function()
					return nil
				end),
				resellersData = if CollectibleItemInstanceId and CollectibleItemInstanceId ~= "" and CollectibleItemId and CollectibleItemId ~= "" then GetResellersModule(p1, CollectibleItemId, 10):catch(function()
					return nil
				end) else PromiseModule.resolve(nil)
			}):andThen(function(Result)
				-- upvalues: FFlagFixTimedOptionRefreshModule (upval), ResolveRefreshedProductInfoModule (upval), CollectibleItemInstanceId (copy), p3 (copy), ResolveRefreshedExpectedPriceModule (upval)
				if FFlagFixTimedOptionRefreshModule then
					return ResolveRefreshedProductInfoModule(Result.catalogItemDetails, Result.resellersData, CollectibleItemInstanceId, p3.timedOptionDays)
				else
					return (ResolveRefreshedExpectedPriceModule(Result.catalogItemDetails, Result.resellersData, CollectibleItemInstanceId, p3.timedOptionDays))
				end
			end)
		}):andThen(function(Result)
			-- upvalues: FFlagFixTimedOptionRefreshModule (upval)
			local BundleDetails = Result.bundleDetails
			
			if FFlagFixTimedOptionRefreshModule then
				local RefreshedExpectedPrice = Result.refreshedExpectedPrice
				
				if RefreshedExpectedPrice ~= nil then
					for i, Value in pairs(RefreshedExpectedPrice) do
						BundleDetails[i] = Value
					end
					return BundleDetails
				end
			else
				BundleDetails.refreshedExpectedPrice = Result.refreshedExpectedPrice
			end
			return BundleDetails
		end)
	else
		return BundleDetails
	end
end