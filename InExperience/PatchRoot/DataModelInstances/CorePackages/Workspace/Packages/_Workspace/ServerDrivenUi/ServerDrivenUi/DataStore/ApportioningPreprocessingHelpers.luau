-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local FlaggedMutedErrorFunction = require(script:FindFirstAncestor("ServerDrivenUi").Parent.Loggers).flaggedMutedError

local function v0(p1, Key, Capacity, SortIndex)
	p1[Key] = {
		gridApportioningMetadata = { { sortIndex = SortIndex, capacity = Capacity } }
	}
end

local function v1(p1, Capacity, SortIndex)
	-- upvalues: FlaggedMutedErrorFunction (copy)
	for i, Value in p1.gridApportioningMetadata do
		if Value.sortIndex == SortIndex then
			FlaggedMutedErrorFunction("ApportioningSameSortIndex", `Multiple collections at sort index {SortIndex}`)
		elseif SortIndex < Value.sortIndex then
			table.insert(p1.gridApportioningMetadata, i, { sortIndex = SortIndex, capacity = Capacity })
			
			return
		end
	end
	table.insert(p1.gridApportioningMetadata, { sortIndex = SortIndex, capacity = Capacity })
end

return {
	addToApportioningData = function(p2, p3, Capacity, SortIndex)
		-- upvalues: v1 (copy), v0 (copy)
		local v1 = p2[p3]
		
		if v1 then
			v1(v1, Capacity, SortIndex)
		else
			v0(p2, p3, Capacity, SortIndex)
		end
	end,
	populateStartingItemIndices = function(List)
		for _, Value in List do
			local NewCapacity = 1
			
			for _, Value1 in Value.gridApportioningMetadata do
				Value1.startingItemIndex = NewCapacity
				NewCapacity += Value1.capacity
			end
		end
	end
}