-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Parent = script:FindFirstAncestor("CollectionViews").Parent
local ReactModule = require(Parent.React)
local ArgCheckModule = require(Parent.ArgCheck)

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), ArgCheckModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), ReactModule (upval), ArgCheckModule (upval)
		if p1.numToRender == 0 or p1.numItemsForSizing == 0 then
			return nil
		end
		local StartingIndexDelta = p1.startingIndex - 1
		local NumItemsForSizing: number = p1.numItemsForSizing
		local NumItemsForSizingDelta = NumItemsForSizing - 1
		local FlooredNumItemsForSizingDelta = math.floor(NumItemsForSizingDelta / NumItemsForSizing * p1.columnGap)
		local _UDim2 = UDim2.new(1 / NumItemsForSizing, -FlooredNumItemsForSizingDelta, 1, 0)
		local NewColumnGap = p1.columnGap + (FlooredNumItemsForSizingDelta * NumItemsForSizing - p1.columnGap * NumItemsForSizingDelta) / NumItemsForSizingDelta
		local Data = {
			Layout = ReactModule.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = UDim.new(0, NewColumnGap),
				HorizontalAlignment = Enum.HorizontalAlignment.Left
			})
		}
		
		if StartingIndexDelta > 0 then
			Data.Padding = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				LayoutOrder = 0,
				Size = UDim2.new(StartingIndexDelta * _UDim2.X.Scale, (StartingIndexDelta - 1) * NewColumnGap + StartingIndexDelta * _UDim2.X.Offset, 0, 0)
			})
		end
		ArgCheckModule.assert(p1.startingIndex >= 1 and p1.startingIndex <= #p1.items)
		ArgCheckModule.assert(p1.startingIndex <= p1.endingIndex and p1.endingIndex <= #p1.items)
		
		for i = p1.startingIndex, p1.endingIndex do
			if i >= 1 and i <= #p1.items then
				local RenderItemResult, RenderItemResult2 = p1.renderItem(p1.items[i], i, _UDim2)
				Data[RenderItemResult2 .. tostring(i % p1.numToRender + 1)] = RenderItemResult
			end
		end
		return Data
	end, {
		p1.columnGap, p1.startingIndex, p1.endingIndex, p1.items, p1.numToRender,
		p1.renderItem, p1.sideMargin, p1.totalItemsOnCanvas, p1.numItemsForSizing
	})
	
	return ReactModule.createElement(ReactModule.Fragment, nil, UseMemoResult)
end)