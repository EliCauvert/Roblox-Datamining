-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local PurchaseErrorModule = require(PurchasePrompt.Enums.PurchaseError)
local ConstantsModule = require(PurchasePrompt.Misc.Constants)
local PromiseModule = require(PurchasePrompt.Promise)
local IsGenericChallengeResponseModule = require(PurchasePrompt.Utils.isGenericChallengeResponse)
local Parent = PurchasePrompt.Parent
local IsEconomicRestrictionResponseFunction = require(Parent.IAPExperience).Utility.isEconomicRestrictionResponse
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow = SharedFlagsModule.FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow
local EngineFeatureEnablePurchasePayload = SharedFlagsModule.EngineFeatureEnablePurchasePayload
local FFlagEnablePriceChangedErrorHandlingModule = require(PurchasePrompt.Flags.FFlagEnablePriceChangedErrorHandling)
local FFlagPurchasePromptHandleEngineGcsChallengesModule = require(PurchasePrompt.Flags.FFlagPurchasePromptHandleEngineGcsChallenges)

return function(p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13)
	-- upvalues: FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (copy), EngineFeatureEnablePurchasePayload (copy), PromiseModule (copy), ConstantsModule (copy), PurchaseErrorModule (copy), IsGenericChallengeResponseModule (copy), IsEconomicRestrictionResponseFunction (copy), FFlagEnablePriceChangedErrorHandlingModule (copy), FFlagPurchasePromptHandleEngineGcsChallengesModule (copy)
	return p1.performPurchase(p2, p3, p4, p5, p6, p7, p8, p9, p10, if FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow then p11 else nil, if EngineFeatureEnablePurchasePayload then p12 else nil, p13):andThen(function(Result)
		-- upvalues: PromiseModule (upval), ConstantsModule (upval), PurchaseErrorModule (upval), IsGenericChallengeResponseModule (upval), IsEconomicRestrictionResponseFunction (upval), FFlagEnablePriceChangedErrorHandlingModule (upval)
		if Result.purchased or Result.reason == "AlreadyOwned" then
			return PromiseModule.resolve(Result)
		elseif Result.reason == ConstantsModule.PurchaseFailureReason.EconomyDisabled then
			return PromiseModule.reject(PurchaseErrorModule.PurchaseDisabled)
		elseif Result.reason == ConstantsModule.PurchaseFailureReason.TwoStepVerificationRequired then
			return PromiseModule.reject(PurchaseErrorModule.TwoFactorNeeded)
		elseif Result.transactionStatus == 24 then
			return PromiseModule.reject(PurchaseErrorModule.TwoFactorNeeded)
		elseif IsGenericChallengeResponseModule(Result) then
			return PromiseModule.reject(Result)
		elseif IsEconomicRestrictionResponseFunction(Result) then
			return PromiseModule.reject(Result)
		elseif FFlagEnablePriceChangedErrorHandlingModule and Result.reason == ConstantsModule.PurchaseFailureReason.PriceChanged then
			return PromiseModule.reject(PurchaseErrorModule.PriceChanged)
		else
			return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
		end
	end, function(ChallengeCancelled)
		-- upvalues: PromiseModule (upval), FFlagPurchasePromptHandleEngineGcsChallengesModule (upval), PurchaseErrorModule (upval)
		return PromiseModule.reject(if FFlagPurchasePromptHandleEngineGcsChallengesModule and ChallengeCancelled == PurchaseErrorModule.ChallengeCancelled then ChallengeCancelled else PurchaseErrorModule.UnknownFailure)
	end)
end