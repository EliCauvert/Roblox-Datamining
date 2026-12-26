-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script.Parent.Parent.Parent.LeaderboardStore)

return function(p1, p2)
	if not p1 then
		return {}
	end
	local List = {}
	p1.iterateData(function(Name, p3)
		-- upvalues: List (copy)
		table.insert(List, { name = Name, order = p3.order(false) })
	end, false)
	table.sort(List, function(A, B): boolean
		return A.order < B.order
	end)
	local List1 = {}
	
	for i, Value in ipairs(List) do
		if p2 < i then break end
		table.insert(List1, { name = Value.name, order = Value.order })
	end
	return List1
end