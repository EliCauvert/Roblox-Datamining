-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("BulkPurchaseApp").Parent
local ReactModule = require(Parent.React)
local UseDesignTokensFunction = require(Parent.Style).useDesignTokens
local ItemModule = require(script.Parent.Item)

return function(Frame)
	-- upvalues: UseDesignTokensFunction (copy), ReactModule (copy), ItemModule (copy)
	local Data = {
		Layout = ReactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
			Padding = UDim.new(0, UseDesignTokensFunction().Size.Size_300)
		})
	}
	
	for LayoutOrder, Item in Frame.items do
		Data[Item.id] = ReactModule.createElement(ItemModule, {
			name = Item.name,
			image = Item.image,
			endSlot = Item.endSlot,
			LayoutOrder = LayoutOrder
		})
	end
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = Frame.LayoutOrder,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y
	}, Data)
end