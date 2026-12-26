-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script:FindFirstAncestor("ShareSheet").Recipients.Recipient)

return function(Tbl, List)
	local T = {}
	
	for _, Value in Tbl do
		T[Value.id] = true
	end
	local Copy = table.clone(Tbl)
	
	for _, Value1 in List do
		if not T[Value1.id] then
			table.insert(Copy, Value1)
		end
	end
	return Copy
end