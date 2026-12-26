-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local ReactModule = require(Parent.React)
local View = require(Parent.Foundation).View
local ItemRowModule = require(InExperienceShop.Components.ItemRow)
local BuildItemGridRowsFunction = require(InExperienceShop.Components.buildItemGridRows).buildItemGridRows
local _ = require(InExperienceShop.Types)

return function(Frame)
	-- upvalues: ReactModule (copy), BuildItemGridRowsFunction (copy), ItemRowModule (copy), View (copy)
	local ItemsPerRow = Frame.itemsPerRow
	local Gap = Frame.gap or "gap-medium"
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: BuildItemGridRowsFunction (upval), Frame (copy), ItemsPerRow (copy)
		return BuildItemGridRowsFunction(Frame.items, ItemsPerRow, Frame.isFeaturedDoubleWidthRobux)
	end, {
		Frame.items,
		ItemsPerRow,
		Frame.isFeaturedDoubleWidthRobux
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), ReactModule (upval), ItemRowModule (upval), ItemsPerRow (copy), Frame (copy)
		local Elements = {}
		
		for LayoutOrder, Items in UseMemoResult do
			Elements["Row" .. LayoutOrder] = ReactModule.createElement(ItemRowModule, {
				items = Items,
				columnCount = ItemsPerRow,
				sectionId = Frame.sectionId,
				rowIndex = LayoutOrder,
				onItemActivated = Frame.onItemActivated,
				renderTile = Frame.renderTile,
				isFeaturedDoubleWidthRobux = Frame.isFeaturedDoubleWidthRobux,
				LayoutOrder = LayoutOrder
			})
		end
		return Elements
	end, {
		UseMemoResult, ItemsPerRow, Frame.sectionId, Frame.onItemActivated,
		Frame.renderTile, Frame.isFeaturedDoubleWidthRobux
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: Frame (copy)
		if Frame.onGridLayoutChange then
			Frame.onGridLayoutChange()
		end
	end, { Frame.onGridLayoutChange })
	
	return ReactModule.createElement(View, {
		tag = `col size-full-0 auto-y {Gap}`,
		LayoutOrder = Frame.LayoutOrder,
		ref = Frame.gridRef,
		onAbsoluteSizeChanged = if Frame.onGridLayoutChange == nil then nil else UseResult
	}, UseMemoResult1)
end