local _ = script:FindFirstAncestor("CollectionLayout").Parent
local ValueSetsModule = require(script.Parent.ValueSets)

return function(p1, p2, p3)
	-- upvalues: ValueSetsModule (copy)
	local GetResult = ValueSetsModule.get(p1)
	
	for _, value in GetResult do
		if p2 <= value.maxWidth then
			return value.items[p3] or 1
		end
	end
	local GetResultEntry = GetResult[#GetResult]
	
	return if GetResultEntry == nil then 1 else GetResultEntry.items[p3] or 1
end