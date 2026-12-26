-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local ReactModule = require(Parent.React)
local MutedErrorFunction = require(Parent.Loggers).mutedError
local AXDebugGridShouldErrorOnInvalidRowCount = game:DefineFastFlag("AXDebugGridShouldErrorOnInvalidRowCount", false)
local FFlagAXGridKeepPlaceholderTileOnLoad = require(Parent.AvatarExperienceFlags).FFlagAXGridKeepPlaceholderTileOnLoad

local function GridRow(Frame)
	-- upvalues: ReactModule (copy), FFlagAXGridKeepPlaceholderTileOnLoad (copy)
	local Data = {
		GridRowLayout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}
	
	for LayoutOrder, Item in Frame.items do
		local ItemName = `item-{Frame.getItemId(Item)}-{LayoutOrder}`
		local Name: string? = nil
		
		if FFlagAXGridKeepPlaceholderTileOnLoad and Frame.getItemKey then
			Name = ItemName
			ItemName = Frame.getItemKey(Item, LayoutOrder)
		end
		Data[ItemName] = ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			BackgroundTransparency = 1,
			Name = Name,
			Size = UDim2.new(UDim.new(1 / Frame.itemsPerRow, 0), UDim.new(0, 0)),
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = LayoutOrder
		}, {
			Padding = ReactModule.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, Frame.gapHorizontal / 2),
				PaddingRight = UDim.new(0, Frame.gapHorizontal / 2)
			}),
			Content = Frame.renderItem({
				item = Item,
				index = (Frame.rowIndex - 1) * Frame.itemsPerRow + LayoutOrder,
				gridInformation = {
					row = Frame.rowIndex,
					column = (LayoutOrder - 1) % Frame.itemsPerRow + 1
				}
			})
		})
	end
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = Frame.LayoutOrder
	}, Data)
end

return (ReactModule.forwardRef(function(Frame: Frame, Ref)
	-- upvalues: AXDebugGridShouldErrorOnInvalidRowCount (copy), MutedErrorFunction (copy), ReactModule (copy), GridRow (copy), FFlagAXGridKeepPlaceholderTileOnLoad (copy)
	local ItemsPerRow = if Frame.itemsPerRow <= 0 then 1 else Frame.itemsPerRow
	
	if AXDebugGridShouldErrorOnInvalidRowCount and Frame.itemsPerRow <= 0 then
		MutedErrorFunction(`itemsPerRow must be a positive number greater than 0, received {ItemsPerRow}`)
	end
	local GapVertical = Frame.gapVertical or 0
	local GapHorizontal = Frame.gapHorizontal or 0
	local CeiledItems = math.ceil(#Frame.items / ItemsPerRow)
	local Data = {
		GridLayout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Top,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, GapVertical)
		}),
		Padding = ReactModule.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, -GapHorizontal / 2),
			PaddingRight = UDim.new(0, -GapHorizontal / 2)
		})
	}
	
	for i = 1, CeiledItems do
		local NewI = (i - 1) * ItemsPerRow + 1
		local Items = {}
		table.move(Frame.items, NewI, NewI + ItemsPerRow - 1, NewI, Items)
		local CreateElementFunction = ReactModule.createElement
		local Data1 = {
			items = Items,
			itemsPerRow = ItemsPerRow,
			renderItem = Frame.renderItem,
			getItemId = Frame.getItemId,
			getItemKey = if FFlagAXGridKeepPlaceholderTileOnLoad then Frame.getItemKey else nil
		}
		Data1.LayoutOrder = i
		Data1.gapHorizontal = GapHorizontal
		Data1.rowIndex = i
		Data["row-" .. tostring(i)] = CreateElementFunction(GridRow, Data1)
	end
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = Frame.Size or UDim2.fromScale(1, 1),
		AutomaticSize = Frame.AutomaticSize,
		LayoutOrder = Frame.LayoutOrder,
		ref = Ref
	}, Data)
end))