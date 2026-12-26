-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local ReactModule = require(Parent.React)
local StyledTextLabel = require(Parent.UIBlox).App.Text.StyledTextLabel
local PriceDeprecatedModule = require(BulkPurchaseApp.Components.Price_DEPRECATED)
local ItemStatusModule = require(BulkPurchaseApp.Components.ItemStatus)

return {
	mapItemsToPresentation_DEPRECATED = function(List, FontStyle, ColorStyle)
		-- upvalues: ReactModule (copy), PriceDeprecatedModule (copy)
		local List1 = {}
		
		for _, Value in List do
			table.insert(List1, {
				id = Value.id,
				name = Value.name,
				image = Value.image,
				endSlot = ReactModule.createElement(PriceDeprecatedModule, {
					amount = Value.cost,
					fontStyle = FontStyle,
					colorStyle = ColorStyle
				})
			})
		end
		return List1
	end,
	mapOwnedItemsToPresentation_DEPRECATED = function(List, FontStyle, ColorStyle, p1)
		-- upvalues: ReactModule (copy), StyledTextLabel (copy)
		local List1 = {}
		
		for _, Value in List do
			table.insert(List1, {
				id = Value.id,
				name = Value.name,
				image = Value.image,
				endSlot = ReactModule.createElement(StyledTextLabel, {
					fontStyle = FontStyle,
					colorStyle = ColorStyle,
					textXAlignment = Enum.TextXAlignment.Right,
					textYAlignment = Enum.TextYAlignment.Top,
					lineHeight = FontStyle.LineHeight,
					size = UDim2.fromScale(1, 1),
					text = p1.itemOwned:gsub("{.*}", (tostring(Value.ownedCount)))
				})
			})
		end
		return List1
	end,
	mapUnpurchasableItemsToPresentation_DEPRECATED = function(List)
		-- upvalues: ReactModule (copy), ItemStatusModule (copy)
		local List1 = {}
		
		for _, Value in List do
			table.insert(List1, {
				id = Value.id,
				name = Value.name,
				image = Value.image,
				endSlot = ReactModule.createElement(ItemStatusModule, { status = Value.status })
			})
		end
		return List1
	end
}