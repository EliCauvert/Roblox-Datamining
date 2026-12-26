-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(List, p1, p2): boolean
	local Flag = false
	
	for _, Value in List do
		local v1 = Value[p2]
		
		if v1 and not p1[v1] then
			p1[v1] = true
			Flag = true
		end
	end
	return Flag
end