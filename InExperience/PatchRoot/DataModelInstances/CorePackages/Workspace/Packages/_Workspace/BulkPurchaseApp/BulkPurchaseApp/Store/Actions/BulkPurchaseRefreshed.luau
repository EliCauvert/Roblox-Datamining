-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local RoduxModule = require(BulkPurchaseApp.Parent.Rodux)
local _ = require(BulkPurchaseApp.Store.Types)
local FFlagAXAddOffersToBulkPurchaseModule = require(BulkPurchaseApp.Flags.FFlagAXAddOffersToBulkPurchase)

return RoduxModule.makeActionCreator("BulkPurchaseRefreshed", function(ItemData, OrderRequest, Balance, TotalCost, Options, DiscountInformation, p1)
	-- upvalues: FFlagAXAddOffersToBulkPurchaseModule (copy)
	return {
		itemData = ItemData,
		balance = Balance,
		totalCost = TotalCost,
		orderRequest = OrderRequest,
		options = Options,
		discountInformation = DiscountInformation,
		offerData = if FFlagAXAddOffersToBulkPurchaseModule then p1 else nil
	}
end)