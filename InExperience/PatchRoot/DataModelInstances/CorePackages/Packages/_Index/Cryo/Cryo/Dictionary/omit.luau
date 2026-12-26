-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(Tbl, ...)
	local Copy = table.clone(Tbl)
	
	for _, Value in { ... } do
		Copy[Value] = nil
	end
	return Copy
end