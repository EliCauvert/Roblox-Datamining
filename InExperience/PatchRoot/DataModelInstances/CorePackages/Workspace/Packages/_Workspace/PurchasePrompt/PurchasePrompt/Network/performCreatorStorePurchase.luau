-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent
local PurchaseErrorModule = require(Parent.Enums.PurchaseError)
local _ = require(Parent.Misc.Constants)
local PromiseModule = require(Parent.Promise)

return function(p1, p2, p3)
	-- upvalues: PromiseModule (copy), PurchaseErrorModule (copy)
	return p1.performCreatorStorePurchase(p2, p3):andThen(function(Result)
		-- upvalues: PromiseModule (upval), PurchaseErrorModule (upval)
		if Result.purchaseTransactionStatus == "PURCHASE_TRANSACTION_STATUS_ALREADY_OWNED" or Result.purchaseTransactionStatus == "PURCHASE_TRANSACTION_STATUS_SUCCESS" then
			return PromiseModule.resolve(Result)
		else
			return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
		end
	end, function(_)
		-- upvalues: PromiseModule (upval), PurchaseErrorModule (upval)
		return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
	end)
end