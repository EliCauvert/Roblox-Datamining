-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script.Parent.Parent
local PurchaseErrorModule = require(Parent.Enums.PurchaseError)
local PromiseModule = require(Parent.Promise)
local FFlagAddPurchaseOptionForProvidingBalance = require(Parent.Parent.SharedFlags).FFlagAddPurchaseOptionForProvidingBalance

return function(p1, p2, p3, p4, Robux)
	-- upvalues: FFlagAddPurchaseOptionForProvidingBalance (copy), PromiseModule (copy), PurchaseErrorModule (copy)
	if FFlagAddPurchaseOptionForProvidingBalance and Robux ~= nil then
		return PromiseModule.resolve({ hasFailed = false, robux = Robux })
	else
		return p1.getBalanceInfo():andThen(function(Result)
			-- upvalues: p2 (copy), p3 (copy), PromiseModule (upval)
			if p2.isStudio() and not p3 then
				Result.robux = 2147483647
			end
			Result.hasFailed = false
			
			return PromiseModule.resolve(Result)
		end):catch(function(_)
			-- upvalues: p4 (copy), PromiseModule (upval), PurchaseErrorModule (upval)
			if p4 then
				return PromiseModule.resolve({ robux = 0, hasFailed = true })
			else
				return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
			end
		end)
	end
end