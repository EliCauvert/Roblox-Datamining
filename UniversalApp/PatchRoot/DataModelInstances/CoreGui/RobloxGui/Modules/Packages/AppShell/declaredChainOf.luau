return function(p1, p2, p3, p4)
	local AncestorsOfResult = p1.ancestorsOf(p3, p4)
	local AncestorsOfResultEntry = AncestorsOfResult[1] or p3
	local ViewContainers = {}
	local t = {}
	local List = {}
	local ViewContainer = nil
	while true do
		local ViewContainer1 = p2.viewContainers[AncestorsOfResultEntry]
		if ViewContainer1 == nil or p2.bar[ViewContainer1] ~= nil then
			return AncestorsOfResult, nil, ViewContainers
		end
		t[ViewContainer1] = true
		table.insert(List, ViewContainer1)
		ViewContainers[AncestorsOfResultEntry] = ViewContainer1
		local AncestorsOfResult1 = p1.ancestorsOf(ViewContainer1, nil)
		
		if #AncestorsOfResult1 == 0 then
			return AncestorsOfResult, nil, ViewContainers
		end
		local Copy = table.clone(AncestorsOfResult1)
		table.move(AncestorsOfResult, 1, #AncestorsOfResult, #Copy + 1, Copy)
		ViewContainer = p2.viewContainers[Copy[1]]
		
		if ViewContainer ~= nil and t[ViewContainer] then
			local MoveResult = table.move(List, table.find(List, ViewContainer), #List, 1, {})
			table.insert(MoveResult, ViewContainer)
			
			return AncestorsOfResult, MoveResult, ViewContainers
		end
		AncestorsOfResult = Copy
		AncestorsOfResultEntry = AncestorsOfResult[1]
	end
end