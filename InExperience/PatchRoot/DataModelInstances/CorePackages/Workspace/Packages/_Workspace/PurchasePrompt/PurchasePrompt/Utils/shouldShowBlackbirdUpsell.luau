-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local IAPExperienceModule = require(Parent.IAPExperience)
local GetAppFeaturePoliciesFunction = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local DiscountType = IAPExperienceModule.DiscountType
local IsRequestTypeHiddenFromBlackbirdUpsellFunction = require(script.Parent.Parent.Utils.BlackbirdUpsellRequestTypeGating).isRequestTypeHiddenFromBlackbirdUpsell
local BlackbirdUpsellImpressionTrackerModule = require(script.Parent.BlackbirdUpsellImpressionTracker)
local SharedFlagsModule = require(Parent.SharedFlags)
local _ = require(PurchasePrompt.Flags.FFlagBlackbirdUpsellGateResaleAndTimedOption)
local FFlagBlackbirdUpsellGateTimedOptionModule = require(PurchasePrompt.Flags.FFlagBlackbirdUpsellGateTimedOption)
local FFlagBlackbirdUpsellGateResaleModule = require(PurchasePrompt.Flags.FFlagBlackbirdUpsellGateResale)
local FFlagEnableBlackbirdUpsellImpressionGating = SharedFlagsModule.FFlagEnableBlackbirdUpsellImpressionGating
local FFlagBlackbirdUpsellGateResalePurchaseType = SharedFlagsModule.FFlagBlackbirdUpsellGateResalePurchaseType
local FFlagEnableRobuxUpsellPlusButtonExperiment = IAPExperienceModule.Flags.FFlagEnableRobuxUpsellPlusButtonExperiment
local FIntBlackbirdUpsellMinPriceForDiscountInclusive = SharedFlagsModule.FIntBlackbirdUpsellMinPriceForDiscountInclusive
local FIntBlackbirdUpsellMaxPriceForDiscountInclusive = SharedFlagsModule.FIntBlackbirdUpsellMaxPriceForDiscountInclusive

return function(p1, p2, p3, p4, p5): boolean
	-- upvalues: FFlagBlackbirdUpsellGateTimedOptionModule (copy), FFlagBlackbirdUpsellGateResalePurchaseType (copy), FFlagBlackbirdUpsellGateResaleModule (copy), GetAppFeaturePoliciesFunction (copy), IsRequestTypeHiddenFromBlackbirdUpsellFunction (copy), FIntBlackbirdUpsellMaxPriceForDiscountInclusive (copy), FIntBlackbirdUpsellMinPriceForDiscountInclusive (copy), DiscountType (copy), FFlagEnableRobuxUpsellPlusButtonExperiment (copy), FFlagEnableBlackbirdUpsellImpressionGating (copy), BlackbirdUpsellImpressionTrackerModule (copy)
	if p3 then
		return false
	end
	if FFlagBlackbirdUpsellGateTimedOptionModule and p4 then
		local TimedOptionDays = p4.timedOptionDays
		
		if TimedOptionDays and TimedOptionDays ~= 0 then
			return false
		end
	end
	if FFlagBlackbirdUpsellGateResalePurchaseType and p4 and p4.isPurchaseFromResale == true then
		return false
	end
	if FFlagBlackbirdUpsellGateResaleModule and p4 then
		local CollectibleItemInstanceId = p4.collectibleItemInstanceId
		
		if CollectibleItemInstanceId and CollectibleItemInstanceId ~= "" then
			return false
		end
	end
	if GetAppFeaturePoliciesFunction().getDisableBlackbirdEntrypoints() then
		return false
	end
	if p2 and IsRequestTypeHiddenFromBlackbirdUpsellFunction(p2) then
		return false
	end
	if p1 then
		local BasePriceInRobux = p1.basePriceInRobux
		
		if BasePriceInRobux <= FIntBlackbirdUpsellMinPriceForDiscountInclusive or FIntBlackbirdUpsellMaxPriceForDiscountInclusive ~= 0 and FIntBlackbirdUpsellMaxPriceForDiscountInclusive <= BasePriceInRobux then
			return false
		end
	end
	if p1 then
		local Discounts = p1.discounts
		
		if Discounts then
			for _, Discount in Discounts do
				if Discount.type == DiscountType.BlackbirdSubscription or Discount.type == DiscountType.RobloxPlusSubscription then
					return false
				end
			end
		end
	end
	return if FFlagEnableRobuxUpsellPlusButtonExperiment and p5 or not FFlagEnableBlackbirdUpsellImpressionGating or not BlackbirdUpsellImpressionTrackerModule.hasReachedMaxImpressions() then true else false
end