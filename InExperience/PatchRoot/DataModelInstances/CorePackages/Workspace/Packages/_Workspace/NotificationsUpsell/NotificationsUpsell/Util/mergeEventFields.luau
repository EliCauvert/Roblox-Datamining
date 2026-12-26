-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Tbl, List)
	if List == nil then
		return Tbl
	end
	local Copy = table.clone(Tbl)
	
	for i, Value in List do
		Copy[i] = Value
	end
	return Copy
end