-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.Style)
local ItemCardThumbnail = require(Parent.AvatarExperienceUIKit).ItemCardComponents.ItemCardThumbnail
local _ = require(Parent.AvatarExperienceCommon)
local ItemStatusToItemStatusKeyModule = require(BulkPurchaseApp.Enums.ItemStatusToItemStatusKey)
local FFlagBulkPurchaseEnablePurchaseOptionsModule = require(BulkPurchaseApp.Flags.FFlagBulkPurchaseEnablePurchaseOptions)
local _ = require(script.Parent.BulkPurchaseRequestItem)
local _ = require(script.Parent.BulkPurchaseRequestOwnedItem)
local _ = require(script.Parent.BulkPurchaseRequestUnpurchasableItem)

local function toCardPropsWithId(Tbl, Id) --[[ Line: 37 | Recovered 3 calls inlined by the compiler ]]
	local Copy = table.clone(Tbl)
	Copy.id = Id
	
	return Copy
end

return {
	mapItemsToRowPresentation = function(List, p1)
		-- upvalues: FFlagBulkPurchaseEnablePurchaseOptionsModule (copy), ReactModule (copy), ItemCardThumbnail (copy), toCardPropsWithId (copy)
		local List1 = {}
		
		for _, Value in List do
			local List2 = { { type = "price", price = Value.cost } }
			
			if Value.originalPrice then
				table.insert(List2, {
					type = "price",
					strikethrough = true,
					price = Value.originalPrice
				})
			end
			if FFlagBulkPurchaseEnablePurchaseOptionsModule and p1 and Value.timedOptionDays and Value.timedOptionDays > 0 then
				local TimedOptionDays = Value.timedOptionDays
				table.insert(List2, {
					type = "badge",
					text = p1:Format(if TimedOptionDays == 1 then "Feature.Durables.ItemDetails.WearTimeOptions.Button.XDay" else "Feature.Durables.ItemDetails.WearTimeOptions.Button.XDays", { num = tostring(TimedOptionDays) })
				})
			end
			local Id = Value.id
			table.insert(List1, toCardPropsWithId({
				presentationSlot = ReactModule.createElement(ItemCardThumbnail, { url = Value.image }),
				title = Value.name,
				priceLineContent = List2
			}, Id))
		end
		return List1
	end,
	mapOwnedItemsToRowPresentation = function(List, ColorStyle, p2)
		-- upvalues: ReactModule (copy), ItemCardThumbnail (copy), toCardPropsWithId (copy)
		local List1 = {}
		
		for _, Value in List do
			local Id = Value.id
			table.insert(List1, toCardPropsWithId({
				presentationSlot = ReactModule.createElement(ItemCardThumbnail, { url = Value.image }),
				title = Value.name,
				priceLineContent = {
					{
						type = "text",
						text = p2.itemOwned:gsub("{.*}", (tostring(Value.ownedCount))),
						colorStyle = ColorStyle
					}
				}
			}, Id))
		end
		return List1
	end,
	mapUnpurchasableItemsToRowPresentation = function(List, p3, p4, p5)
		-- upvalues: ItemStatusToItemStatusKeyModule (copy), ReactModule (copy), ItemCardThumbnail (copy), toCardPropsWithId (copy)
		local List1 = {}
		
		for _, Value in List do
			local Id = Value.id
			table.insert(List1, toCardPropsWithId({
				presentationSlot = ReactModule.createElement(ItemCardThumbnail, { url = Value.image }),
				title = Value.name,
				priceLineContent = {
					{
						type = "text",
						text = p3[ItemStatusToItemStatusKeyModule[Value.status]],
						colorStyle = if Value.status == Enum.MarketplaceItemPurchaseStatus.Success then p4 else p5
					}
				}
			}, Id))
		end
		return List1
	end
}