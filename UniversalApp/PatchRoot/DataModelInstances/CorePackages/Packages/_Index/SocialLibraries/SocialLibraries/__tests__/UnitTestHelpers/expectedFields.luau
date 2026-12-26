-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(List, List1)
	local T = {}
	
	for _, Value in ipairs(List1) do
		T[Value] = true
	end
	for i in pairs(T) do
		assert(List[i] ~= nil, string.format("Expected field %q", i))
	end
	for i1 in pairs(List) do
		assert(T[i1] ~= nil, string.format("Did not expect field %q", i1))
	end
end