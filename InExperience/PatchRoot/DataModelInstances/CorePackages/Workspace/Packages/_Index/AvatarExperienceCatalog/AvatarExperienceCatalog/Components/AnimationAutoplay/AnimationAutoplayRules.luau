-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local _ = require(script.Parent.Types)

return {
	groupIntoRows = function(List2)
		local T = {}
		local GroupIds = {}
		
		for _, Value in List2 do
			local List = T[Value.groupId]
			
			if List == nil then
				List = {}
				T[Value.groupId] = List
				table.insert(GroupIds, Value.groupId)
			end
			table.insert(List, Value)
		end
		local List3 = {}
		
		for _, GroupId in GroupIds do
			local List1 = T[GroupId]
			table.sort(List1, function(A, B): boolean
				return if A.y == B.y then A.x < B.x else A.y < B.y
			end)
			local List4 = {}
			local Y = -math.huge
			
			for _, Value in List1 do
				if Value.isCarousel and #List4 > 0 then
					table.insert(List4[#List4], Value)
				elseif Y + Value.height / 2 < Value.y then
					Y = Value.y
					table.insert(List4, { Value })
				else
					table.insert(List4[#List4], Value)
				end
			end
			for _, Value in List4 do
				table.sort(Value, function(A, B): boolean
					return A.x < B.x
				end)
				local Config = {
					top = math.huge,
					isFullyVisible = true,
					visibleHeight = 0,
					keys = {}
				}
				
				for _, Value1 in Value do
					table.insert(Config.keys, Value1.key)
					Config.top = math.min(Config.top, Value1.y)
					Config.visibleHeight = math.max(Config.visibleHeight, Value1.visibleHeight)
					
					if Value1.visibleHeight < Value1.height - 1 then
						Config.isFullyVisible = false
					end
				end
				table.insert(List3, Config)
			end
		end
		table.sort(List3, function(A, B): boolean
			return A.top < B.top
		end)
		
		return List3
	end,
	pickRow = function(List)
		local v1 = nil
		
		for _, Value in List do
			if Value.isFullyVisible then
				return Value
			elseif v1 == nil or v1.visibleHeight < Value.visibleHeight then
				v1 = Value
			end
		end
		return v1
	end,
	nextInRow = function(Entry, Value)
		if #Entry == 0 then
			return nil
		else
			local FoundIndex = if Value then table.find(Entry, Value) else nil
			
			return if FoundIndex == nil then Entry[1] else Entry[FoundIndex % #Entry + 1]
		end
	end,
	chooseActiveKey = function(p1)
		if p1.inputMode ~= "Touch" then
			return nil, nil
		elseif p1.selectedKey then
			return p1.selectedKey, "Selected"
		else
			local Row = p1.row
			
			if Row == nil or #Row == 0 then
				return nil, nil
			elseif p1.rowCurrentKey and table.find(Row, p1.rowCurrentKey) then
				return p1.rowCurrentKey, "Row"
			else
				return Row[1], "Row"
			end
		end
	end
}