-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script.Parent.Parent
local PurchaseErrorModule = require(Parent.Enums.PurchaseError)
local ConstantsModule = require(Parent.Misc.Constants)
local PromiseModule = require(Parent.Promise)
local IsGenericChallengeResponseModule = require(Parent.Utils.isGenericChallengeResponse)
local IsEconomicRestrictionResponseFunction = require(Parent.Parent.IAPExperience).Utility.isEconomicRestrictionResponse
local FFlagEnablePriceChangedErrorHandlingModule = require(Parent.Flags.FFlagEnablePriceChangedErrorHandling)
local FFlagPurchasePromptHandleEngineGcsChallengesModule = require(Parent.Flags.FFlagPurchasePromptHandleEngineGcsChallenges)

return function(p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12)
	-- upvalues: PromiseModule (copy), ConstantsModule (copy), PurchaseErrorModule (copy), IsGenericChallengeResponseModule (copy), IsEconomicRestrictionResponseFunction (copy), FFlagEnablePriceChangedErrorHandlingModule (copy), FFlagPurchasePromptHandleEngineGcsChallengesModule (copy)
	return p1.performPurchaseV2(p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12):andThen(function(Result)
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