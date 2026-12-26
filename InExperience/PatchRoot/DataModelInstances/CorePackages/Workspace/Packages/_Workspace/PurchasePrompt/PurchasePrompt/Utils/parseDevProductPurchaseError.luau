-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local PurchaseErrorModule = require(script:FindFirstAncestor("PurchasePrompt").Enums.PurchaseError)

return function(p1)
	-- upvalues: PurchaseErrorModule (copy)
	return if PurchaseErrorModule.isMember(p1) then p1 elseif type(p1) == "table" and p1.errorCode == "PendingProductsLimitExceeded" then PurchaseErrorModule.PendingProductsLimitExceeded else p1
end