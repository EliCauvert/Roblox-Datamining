-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local _ = PurchasePrompt.Parent
local PurchaseErrorModule = require(PurchasePrompt.Enums.PurchaseError)
local PromiseModule = require(PurchasePrompt.Promise)
local ParseSubscriptionErrorModule = require(PurchasePrompt.Utils.parseSubscriptionError)

return function(p1, p2, p3)
	-- upvalues: PromiseModule (copy), ParseSubscriptionErrorModule (copy), PurchaseErrorModule (copy)
	return p1.performDeveloperSubscriptionRobuxPurchase(p2, p3):andThen(function()
		-- upvalues: PromiseModule (upval)
		return PromiseModule.resolve()
	end, function(p4)
		-- upvalues: PromiseModule (upval), ParseSubscriptionErrorModule (upval), PurchaseErrorModule (upval)
		if type(p4) == "string" then
			return PromiseModule.reject(ParseSubscriptionErrorModule(p4))
		else
			return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
		end
	end)
end