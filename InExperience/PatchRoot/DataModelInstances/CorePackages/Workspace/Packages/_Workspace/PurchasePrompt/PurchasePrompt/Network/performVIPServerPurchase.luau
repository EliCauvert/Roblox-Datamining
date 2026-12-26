-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchaseErrorModule = require(PurchasePrompt.Enums.PurchaseError)
local PromiseModule = require(PurchasePrompt.Promise)
local IAPExperienceModule = require(Parent.IAPExperience)
local _ = require(PurchasePrompt.types)
local ParseVIPServerPurchaseErrorModule = require(PurchasePrompt.Utils.parseVIPServerPurchaseError)
local IsEconomicRestrictionResponseFunction = IAPExperienceModule.Utility.isEconomicRestrictionResponse

return function(p1, p2, p3)
	-- upvalues: IsEconomicRestrictionResponseFunction (copy), PromiseModule (copy), ParseVIPServerPurchaseErrorModule (copy), PurchaseErrorModule (copy)
	return p1.performVIPServerPurchase(p2, p3):andThen(function(Result)
		-- upvalues: IsEconomicRestrictionResponseFunction (upval), PromiseModule (upval), ParseVIPServerPurchaseErrorModule (upval), PurchaseErrorModule (upval)
		if IsEconomicRestrictionResponseFunction(Result) then
			return PromiseModule.reject(Result)
		end
		local ParseVIPServerPurchaseErrorModuleResult = ParseVIPServerPurchaseErrorModule(Result)
		
		if PurchaseErrorModule.isMember(ParseVIPServerPurchaseErrorModuleResult) then
			return PromiseModule.reject(ParseVIPServerPurchaseErrorModuleResult)
		elseif type(Result) == "table" and type(Result.vipServerId) == "number" then
			return Result
		else
			return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
		end
	end)
end