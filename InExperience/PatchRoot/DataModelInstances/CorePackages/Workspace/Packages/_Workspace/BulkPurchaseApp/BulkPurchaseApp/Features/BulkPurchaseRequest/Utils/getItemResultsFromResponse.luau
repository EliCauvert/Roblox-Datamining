-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script:FindFirstAncestor("BulkPurchaseApp").Store.Types)
local FilterPurchasableItemsModule = require(script.Parent.filterPurchasableItems)
local GetLineItemsFromPurchaseResponseModule = require(script.Parent.getLineItemsFromPurchaseResponse)
local LineItemToStatusModule = require(script.Parent.lineItemToStatus)

return function(p1, p2)
	-- upvalues: FilterPurchasableItemsModule (copy), GetLineItemsFromPurchaseResponseModule (copy), LineItemToStatusModule (copy)
	local FilterPurchasableItemsModuleResult = FilterPurchasableItemsModule(p2)
	local LineItemsFromPurchaseResponseModule = GetLineItemsFromPurchaseResponseModule(p1)
	local T = {}
	
	for i, Value in FilterPurchasableItemsModuleResult do
		local LineItemsFromPurchaseResponseModuleEntry = LineItemsFromPurchaseResponseModule[i]
		
		if LineItemsFromPurchaseResponseModuleEntry then
			T[Value.id] = LineItemToStatusModule(LineItemsFromPurchaseResponseModuleEntry)
		end
	end
	return T
end