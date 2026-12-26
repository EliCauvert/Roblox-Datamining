-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchaseErrorModule = require(PurchasePrompt.Enums.PurchaseError)
local HttpModule = require(Parent.Http)
local PromiseModule = require(PurchasePrompt.Promise)
local _ = require(PurchasePrompt.Enums.ItemType)
local IAPExperienceModule = require(Parent.IAPExperience)
local Logging = require(Parent.AppCommonLib).Logging
local _ = HttpModule.PerformFetch
local IsEconomicRestrictionResponseFunction = IAPExperienceModule.Utility.isEconomicRestrictionResponse
local _ = require(PurchasePrompt.types)
local _ = require(Parent.AvatarExperienceCommon.PurchaseItemsTypes)
local ConstantsModule = require(PurchasePrompt.Misc.Constants)
local FFlagPurchasePromptFetchCartPricingForLooks = require(PurchasePrompt.Parent.SharedFlags).FFlagPurchasePromptFetchCartPricingForLooks
local FFlagMomentsAvatarRecommendationActions = require(PurchasePrompt.Parent.SharedFlags).FFlagMomentsAvatarRecommendationActions

if FFlagPurchasePromptFetchCartPricingForLooks then
	local function toLegacyLookPurchaseResult(p1, p2)
		-- upvalues: ConstantsModule (copy), FFlagMomentsAvatarRecommendationActions (copy)
		local AssetPurchaseStatus = {}
		local BundlePurchaseStatus = {}
		local Count = 0
		local Count1 = 0
		
		for _, Value in ipairs(p1.fulfillmentGroups or {}) do
			for _, Value1 in ipairs(Value.lineItems or {}) do
				local v1 = p2[Value1.collectibleProductId]
				
				if v1 ~= nil then
					local Success: string = if Value1.status == "SUCCEEDED" then "Success" else "Failure"
					Count1 += 1
					
					if Success == "Success" then
						Count += 1
					end
					if v1.itemType == ConstantsModule.ProductType.Asset then
						AssetPurchaseStatus[v1.itemId] = Success
					else
						BundlePurchaseStatus[v1.itemId] = Success
					end
				end
			end
		end
		return {
			purchaseLookStatus = if Count1 > 0 and Count == Count1 then "Success" elseif Count > 0 then "PartialSuccess" else "Failure",
			assetPurchaseStatus = AssetPurchaseStatus,
			bundlePurchaseStatus = BundlePurchaseStatus,
			robuxSpent = if FFlagMomentsAvatarRecommendationActions and p1.receipt ~= nil then p1.receipt.totalSpentRobux else nil
		}
	end
	
	return function(p3, p4, p5)
		-- upvalues: PromiseModule (copy), PurchaseErrorModule (copy), Logging (copy), IsEconomicRestrictionResponseFunction (copy), toLegacyLookPurchaseResult (copy)
		local T = {}
		local List = {}
		
		for _, Value in ipairs(p5.bulkPurchaseLineItems or {}) do
			T[Value.collectibleProductId] = Value
			table.insert(List, {
				collectibleProductId = Value.collectibleProductId,
				collectibleItemId = Value.collectibleItemId,
				agreedPriceRobux = Value.agreedPriceRobux,
				rentalOption = if Value.rentalDays and Value.rentalDays > 0 then { durationDays = Value.rentalDays } else nil,
				offerIds = Value.offerIds
			})
		end
		if #List == 0 then
			return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
		else
			return p3.performLookPurchaseBulkPurchase(p4, p5.idempotencyKey, List):andThen(function(Result)
				-- upvalues: Logging (upval), PromiseModule (upval), PurchaseErrorModule (upval), IsEconomicRestrictionResponseFunction (upval), toLegacyLookPurchaseResult (upval), T (copy)
				if type(Result) ~= "table" then
					Logging.warn("Response from performLookPurchase is malformed!")
					
					return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
				elseif IsEconomicRestrictionResponseFunction(Result) then
					return PromiseModule.reject(Result)
				else
					local LegacyLookPurchaseResult = toLegacyLookPurchaseResult(Result, T)
					
					if LegacyLookPurchaseResult.purchaseLookStatus == "Success" or LegacyLookPurchaseResult.purchaseLookStatus == "PartialSuccess" then
						return PromiseModule.resolve(LegacyLookPurchaseResult)
					else
						return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
					end
				end
			end, function(p6)
				-- upvalues: PromiseModule (upval)
				return PromiseModule.reject(p6)
			end)
		end
	end
else
	return function(p6, p7, p8)
		-- upvalues: Logging (copy), PromiseModule (copy), PurchaseErrorModule (copy), IsEconomicRestrictionResponseFunction (copy)
		return p6.performLookPurchase(p7, p8):andThen(function(Result)
			-- upvalues: Logging (upval), PromiseModule (upval), PurchaseErrorModule (upval), IsEconomicRestrictionResponseFunction (upval)
			if type(Result) ~= "table" then
				Logging.warn("Response from performLookPurchase is malformed!")
				
				return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
			elseif IsEconomicRestrictionResponseFunction(Result) then
				return PromiseModule.reject(Result)
			elseif Result.purchaseLookStatus == "Success" or Result.purchaseLookStatus == "PartialSuccess" then
				return PromiseModule.resolve(Result)
			else
				return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
			end
		end, function(p9)
			-- upvalues: PromiseModule (upval)
			return PromiseModule.reject(p9)
		end)
	end
end