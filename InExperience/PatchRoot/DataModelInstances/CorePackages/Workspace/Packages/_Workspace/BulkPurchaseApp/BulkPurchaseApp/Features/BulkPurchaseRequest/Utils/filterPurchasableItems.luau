-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local _ = require(BulkPurchaseApp.Store.Types)
local PurchasableStateEnumModule = require(BulkPurchaseApp.Enums.PurchasableStateEnum)

return function(List)
	-- upvalues: PurchasableStateEnumModule (copy)
	local List1 = {}
	
	for _, Value in List do
		if Value.purchasableState == PurchasableStateEnumModule.Purchasable then
			table.insert(List1, Value)
		end
	end
	return List1
end