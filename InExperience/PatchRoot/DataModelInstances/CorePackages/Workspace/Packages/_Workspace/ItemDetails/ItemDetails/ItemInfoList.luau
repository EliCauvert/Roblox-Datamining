-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("ItemDetails").Parent
local ReactModule = require(Parent.React)
local ItemInfoRowModule = require(script.Parent.ItemInfoRow)
local CryoModule = require(Parent.Cryo)

return function(Frame)
	-- upvalues: ReactModule (copy), CryoModule (copy), ItemInfoRowModule (copy)
	local Data = {
		layout = ReactModule.createElement("UIListLayout", {
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical
		})
	}
	
	for LayoutOrder, Value in Frame.rowData do
		local JoinResult = CryoModule.Dictionary.join(Value, {
			LayoutOrder = LayoutOrder,
			hideDivider = next(Frame.rowData, LayoutOrder) == nil
		})
		table.insert(Data, ReactModule.createElement(ItemInfoRowModule, JoinResult))
	end
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.fromScale(1, 0),
		LayoutOrder = Frame.LayoutOrder
	}, Data)
end