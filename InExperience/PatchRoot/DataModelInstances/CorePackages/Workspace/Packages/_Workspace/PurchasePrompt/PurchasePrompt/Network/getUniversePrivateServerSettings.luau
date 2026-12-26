-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent.Parent
local PurchaseErrorModule = require(Parent.Enums.PurchaseError)
local PromiseModule = require(Parent.Promise)

return function(p1, p2)
	-- upvalues: PromiseModule (copy), PurchaseErrorModule (copy)
	return p1.getUniversePrivateServerSettings(p2):andThen(function(Result)
		-- upvalues: PromiseModule (upval), PurchaseErrorModule (upval)
		local PrivateServerData = Result.privateServerData
		
		if PrivateServerData == nil then
			return PromiseModule.reject(PurchaseErrorModule.UnknownFailureNoItemName)
		elseif PrivateServerData.isAvailable == false then
			return PromiseModule.reject(PurchaseErrorModule.VIPServerUnavailable)
		else
			return PromiseModule.resolve(Result)
		end
	end, function()
		-- upvalues: PromiseModule (upval), PurchaseErrorModule (upval)
		return PromiseModule.reject(PurchaseErrorModule.UnknownFailureNoItemName)
	end)
end