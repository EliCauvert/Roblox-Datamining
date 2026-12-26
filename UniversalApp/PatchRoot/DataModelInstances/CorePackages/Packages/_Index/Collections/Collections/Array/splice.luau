-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local _ = require(script.Parent.Parent.Parent.ES7Types)

return function(List, Value: number, p1, ...)
	if #List < Value then
		for i = 1, select("#", ...) do
			table.insert(List, (select(i, ...)))
		end
		return {}
	else
		local CountList = #List
		
		if Value < 1 then
			Value = math.max(CountList - math.abs(Value), 1)
		end
		local List1 = {}
		local p2 = p1 or CountList
		
		if p2 > 0 then
			for _ = Value, math.min(CountList, Value + math.max(0, p2 - 1)) do
				table.insert(List1, (table.remove(List, Value)))
			end
		end
		for i = select("#", ...), 1, -1 do
			table.insert(List, Value, (select(i, ...)))
		end
		return List1
	end
end