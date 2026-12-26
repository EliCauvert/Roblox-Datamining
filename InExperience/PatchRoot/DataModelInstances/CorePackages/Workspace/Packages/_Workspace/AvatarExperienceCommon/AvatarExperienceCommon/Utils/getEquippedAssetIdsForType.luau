-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1, p2)
	local List = {}
	
	if not p1 then
		return List
	end
	local v1 = p1[p2]
	
	if v1 then
		for i, _ in v1 do
			table.insert(List, i)
		end
	end
	return List
end