-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local ReactModule = require(Parent.React)
local DiscountType = require(Parent.IAPExperience).DiscountType
local _ = require(BulkPurchaseApp.Store.Types)
local FFlagAXAddOffersToBulkPurchaseModule = require(BulkPurchaseApp.Flags.FFlagAXAddOffersToBulkPurchase)

return function(p1, PriceInRobux, p2)
	-- upvalues: ReactModule (copy), DiscountType (copy), FFlagAXAddOffersToBulkPurchaseModule (copy)
	return ReactModule.useMemo(function()
		-- upvalues: p1 (copy), DiscountType (upval), PriceInRobux (copy), FFlagAXAddOffersToBulkPurchaseModule (upval), p2 (copy)
		if not p1 then
			return nil
		end
		local Discounts = {}
		
		for _, Discount in p1.discounts do
			table.insert(Discounts, {
				type = DiscountType[Discount.discountCampaign] or DiscountType.Uncategorized,
				amountInRobux = Discount.robuxDiscountAmount or 0,
				percent = Discount.robuxDiscountPercentage or 0,
				localizedDiscountAttribution = Discount.localizedDiscountAttribution
			})
		end
		return {
			itemPrice = {
				basePriceInRobux = p1.originalPrice,
				priceInRobux = PriceInRobux,
				discounts = Discounts
			},
			savingsSummary = if FFlagAXAddOffersToBulkPurchaseModule then p2 else nil
		}
	end, { p1, PriceInRobux, p2 })
end