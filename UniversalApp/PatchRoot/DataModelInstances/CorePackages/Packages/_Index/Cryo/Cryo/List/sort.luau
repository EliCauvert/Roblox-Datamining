-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1, p2)
	local List = {}
	
	for i = 1, #p1 do
		List[i] = p1[i]
	end
	table.sort(List, p2)
	
	return List
end