return function(p1)
	local List = {}
	
	if p1.headerHeight ~= nil then
		table.insert(List, {
			kind = "header",
			key = `{p1.key}:header`,
			estimatedHeight = p1.headerHeight
		})
	end
	local Largest = 0
	
	for i in p1.layout do
		Largest = math.max(Largest, i)
	end
	local Smallest = math.min(Largest, (math.max(0, p1.displayedRowCount)))
	local Count = 0
	local FirstIndex = 1
	while FirstIndex <= Smallest do
		local Largest1: number = FirstIndex
		local Count1: number = FirstIndex
		while Count1 <= Largest1 do
			local LayoutEntry = p1.layout[Count1] or {}
			for _, value in LayoutEntry do
				if value > 0 then
					Largest1 = math.max(Largest1, Count1 + math.max(1, p1.getRowSpan(value)) - 1)
				end
			end
			Count1 += 1
		end
		local Smallest1 = math.min(Largest1, Smallest)
		Count += 1
		local NewSmallest = Smallest1 - FirstIndex + 1
		table.insert(List, {
			kind = "band",
			key = `{p1.key}:band{Count}`,
			firstIndex = FirstIndex,
			lastIndex = Smallest1,
			estimatedHeight = math.round(NewSmallest * p1.rowHeight + (NewSmallest - 1) * p1.verticalGap),
			gapBefore = if Count > 1 then p1.verticalGap elseif p1.headerHeight == nil then nil else p1.headerGap
		})
		FirstIndex = Smallest1 + 1
	end
	if p1.showMoreHeight ~= nil and FirstIndex <= Largest then
		table.insert(List, {
			kind = "showMore",
			key = `{p1.key}:showMore`,
			estimatedHeight = p1.showMoreHeight,
			gapBefore = p1.showMoreGap
		})
	end
	return List
end