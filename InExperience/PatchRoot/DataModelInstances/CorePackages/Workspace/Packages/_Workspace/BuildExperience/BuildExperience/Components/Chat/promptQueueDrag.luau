-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Module = {
	computeRowTops = function(Heights, Gap)
		local Totals = {}
		local Total = 0
		
		for i, Height in Heights do
			Totals[i] = Total
			Total += Height + Gap
		end
		return Totals
	end,
	computeTotalHeight = function(Heights, Gap): number
		local Total = 0
		
		for _, Height in Heights do
			Total += Height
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
			if not (NewDraggedTop <= RowTops[i] + Heights[i] / 2) then break end
			DraggedIndex1 = i
		end
		if DraggedIndex1 == DraggedIndex then
			for i = DraggedIndex + 1, CountHeights do
				if not (RowTops[i] + Heights[i] / 2 <= NewDraggedTop) then break end
				DraggedIndex1 = i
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
		
		for _, Key1 in Keys do
			Totals[Key1] = Total
			Total += p1[Key1] + p2
		end
		Totals[Key] = p3
		
		return Totals
	end
}

local function computeDraggedTop(p4, p5): number --[[ Line: 109 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Module (copy)
	return (math.clamp(p4.startTop + (p5 - p4.startPointerY), 0, (math.max(0, Module.computeTotalHeight(p4.heights, p4.gap) - p4.heights[p4.draggedIndex]))))
end

function Module.startDrag(List, Tbl, Gap, Value, StartPointerY, p4)
	-- upvalues: Module (copy)
	local FoundIndex: number? = table.find(List, Value)
	local p5 = p4 or 1
	
	if FoundIndex == nil or FoundIndex < p5 or #List ~= #Tbl then
		return nil
	else
		local RowTop = Module.computeRowTops(Tbl, Gap)[FoundIndex]
		
		return {
			ids = table.clone(List),
			heights = table.clone(Tbl),
			gap = Gap,
			draggedIndex = FoundIndex,
			minIndex = p5,
			startTop = RowTop,
			startPointerY = StartPointerY,
			draggedTop = RowTop,
			targetIndex = FoundIndex
		}
	end
end

function Module.moveDrag(Tbl, p4)
	-- upvalues: Module (copy), computeDraggedTop (copy)
	local Copy = table.clone(Tbl)
	Copy.draggedTop = computeDraggedTop(Tbl, p4)
	Copy.targetIndex = Module.computeDragTargetIndex(Module.computeRowTops(Tbl.heights, Tbl.gap), Tbl.heights, Tbl.draggedIndex, Copy.draggedTop, Tbl.minIndex)
	
	return Copy
end

function Module.matchesList(p4, Ids): boolean
	if #Ids ~= #p4.ids then
		return false
	end
	for i, Id in Ids do
		if p4.ids[i] ~= Id then
			return false
		end
	end
	return true
end

function Module.finishDrag(p5, p6)
	-- upvalues: Module (copy)
	if Module.matchesList(p5, p6) and p5.targetIndex ~= p5.draggedIndex then
		return p5.ids[p5.draggedIndex], p5.targetIndex
	else
		return nil, nil
	end
end

function Module.isOutsideList(p5, p6: number, p7: number, p8: number): boolean
	return not (p7 <= 0) and (p5 < p6 - p8 or p6 + p7 + p8 < p5)
end

return Module