local PromptQueueDragModule = {
	computeRowTops = function(Heights, Gap)
		local Totals = {}
		local Total = 0
		
		for i, height in Heights do
			Totals[i] = Total
			Total += height + Gap
		end
		return Totals
	end,
	computeTotalHeight = function(Heights, Gap): number
		local Total = 0
		
		for _, height in Heights do
			Total += height
		end
		return Total + Gap * math.max(0, #Heights - 1)
	end,
	computeDragTargetIndex = function(RowTops, Heights, DraggedIndex: number, DraggedTop, MinIndex): number
		local CountHeights = #Heights
		
		if DraggedIndex < 1 or CountHeights < DraggedIndex then
			return DraggedIndex
		end
		local NewDraggedTop = DraggedTop + Heights[DraggedIndex] / 2
		local DraggedIndex1: number = DraggedIndex
		
		for i = DraggedIndex - 1, 1, -1 do
			if NewDraggedTop > RowTops[i] + Heights[i] / 2 then break end
			DraggedIndex1 = i
		end
		if DraggedIndex1 == DraggedIndex then
			for i1 = DraggedIndex + 1, CountHeights do
				if RowTops[i1] + Heights[i1] / 2 > NewDraggedTop then break end
				DraggedIndex1 = i1
			end
		end
		return (math.max(DraggedIndex1, (math.min(MinIndex or 1, DraggedIndex))))
	end,
	computeDragLayout = function(p1, p2, Key, Value: number, p3)
		local Keys = {}
		
		for i = 1, #p1 do
			if i ~= Key then
				table.insert(Keys, i)
			end
		end
		table.insert(Keys, math.clamp(Value, 1, #Keys + 1), Key)
		local Totals = {}
		local Total = 0
		
		for _, key in Keys do
			Totals[key] = Total
			Total += p1[key] + p2
		end
		Totals[Key] = p3
		
		return Totals
	end
}

local function _(p4, p5): number
	-- upvalues: PromptQueueDragModule (copy)
	return (math.clamp(p4.startTop + (p5 - p4.startPointerY), 0, (math.max(0, PromptQueueDragModule.computeTotalHeight(p4.heights, p4.gap) - p4.heights[p4.draggedIndex]))))
end

function PromptQueueDragModule.startDrag(List, Tbl, Gap, Value, StartPointerY, p4)
	-- upvalues: PromptQueueDragModule (copy)
	local FoundIndex: number? = table.find(List, Value)
	local P17 = p4 or 1
	
	if FoundIndex == nil or FoundIndex < P17 or #List ~= #Tbl then
		return nil
	else
		local RowTop = PromptQueueDragModule.computeRowTops(Tbl, Gap)[FoundIndex]
		
		return {
			ids = table.clone(List),
			heights = table.clone(Tbl),
			gap = Gap,
			draggedIndex = FoundIndex,
			minIndex = P17,
			startTop = RowTop,
			startPointerY = StartPointerY,
			draggedTop = RowTop,
			targetIndex = FoundIndex
		}
	end
end

function PromptQueueDragModule.moveDrag(Tbl, p4)
	-- upvalues: PromptQueueDragModule (copy)
	local Copy = table.clone(Tbl)
	Copy.draggedTop = math.clamp(Tbl.startTop + (p4 - Tbl.startPointerY), 0, (math.max(0, PromptQueueDragModule.computeTotalHeight(Tbl.heights, Tbl.gap) - Tbl.heights[Tbl.draggedIndex])))
	Copy.targetIndex = PromptQueueDragModule.computeDragTargetIndex(PromptQueueDragModule.computeRowTops(Tbl.heights, Tbl.gap), Tbl.heights, Tbl.draggedIndex, Copy.draggedTop, Tbl.minIndex)
	
	return Copy
end

function PromptQueueDragModule.matchesList(p4, Ids): boolean
	if #Ids ~= #p4.ids then
		return false
	end
	for i, id in Ids do
		if p4.ids[i] ~= id then
			return false
		end
	end
	return true
end

function PromptQueueDragModule.finishDrag(p5, p6)
	-- upvalues: PromptQueueDragModule (copy)
	if PromptQueueDragModule.matchesList(p5, p6) and p5.targetIndex ~= p5.draggedIndex then
		return p5.ids[p5.draggedIndex], p5.targetIndex
	else
		return nil, nil
	end
end

function PromptQueueDragModule.isOutsideList(p5, p6: number, p7: number, p8: number): boolean
	return p7 > 0 and (p5 < p6 - p8 or p6 + p7 + p8 < p5)
end

return PromptQueueDragModule