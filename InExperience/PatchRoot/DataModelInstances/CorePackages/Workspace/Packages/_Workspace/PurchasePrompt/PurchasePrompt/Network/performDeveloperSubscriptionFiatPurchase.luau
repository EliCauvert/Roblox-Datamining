-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchaseErrorModule = require(PurchasePrompt.Enums.PurchaseError)
local PromiseModule = require(PurchasePrompt.Promise)
local IsEconomicRestrictionResponseFunction = require(Parent.IAPExperience).Utility.isEconomicRestrictionResponse
local ParseSubscriptionErrorModule = require(PurchasePrompt.Utils.parseSubscriptionError)

return function(p1, p2)
	-- upvalues: IsEconomicRestrictionResponseFunction (copy), PromiseModule (copy), ParseSubscriptionErrorModule (copy), PurchaseErrorModule (copy)
	return p1.performSubscriptionPurchase(p2, ""):andThen(function(Result)
		-- upvalues: IsEconomicRestrictionResponseFunction (upval), PromiseModule (upval)
		if IsEconomicRestrictionResponseFunction(Result) then
			return PromiseModule.reject(Result)
		else
			return PromiseModule.resolve(Result)
		end
	end, function(p3)
		-- upvalues: PromiseModule (upval), ParseSubscriptionErrorModule (upval), PurchaseErrorModule (upval)
		if type(p3) == "string" then
			return PromiseModule.reject(ParseSubscriptionErrorModule(p3))
		else
			return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
		end
	end)
end