-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local _ = require(script.Parent.types)

local function getSequenceId(p1) --[[ Line: 7 | Recovered 3 calls inlined by the compiler ]]
	local SequenceId: number = p1.sequenceId
	
	return if typeof(SequenceId) == "number" and SequenceId >= 0 then SequenceId else nil
end

return {
	mergeHistoryIntoMap = function(p1, List, p2)
		-- upvalues: getSequenceId (copy)
		for _, Value in List do
			local SequenceId = getSequenceId(Value)
			
			if SequenceId ~= nil and p2[SequenceId] == nil then
				p1[SequenceId] = Value
			end
		end
	end,
	orderMergedHistoryItems = function(Tbl, List)
		-- upvalues: getSequenceId (copy)
		local Copy = table.clone(Tbl)
		
		for i, Value in List do
			Copy[i] = Value
		end
		local List1 = {}
		
		for _, Value1 in Copy do
			table.insert(List1, Value1)
		end
		table.sort(List1, function(A, B): boolean
			-- upvalues: getSequenceId (upval)
			return (getSequenceId(A) or -1) < (getSequenceId(B) or -1)
		end)
		
		return List1
	end,
	ingestOverlayUpdate = function(p3, _, Tbl, SequenceId: number): boolean
		if typeof(SequenceId) ~= "number" or SequenceId < 0 then
			return false
		else
			local Copy = table.clone(Tbl)
			Copy.sequenceId = SequenceId
			p3[SequenceId] = Copy
			
			return true
		end
	end
}