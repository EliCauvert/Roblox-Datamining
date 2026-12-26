-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1): string
	local List = {}
	
	for _, Value in utf8.codes(p1) do
		table.insert(List, string.format("%x", Value))
	end
	return table.concat(List, "-")
end