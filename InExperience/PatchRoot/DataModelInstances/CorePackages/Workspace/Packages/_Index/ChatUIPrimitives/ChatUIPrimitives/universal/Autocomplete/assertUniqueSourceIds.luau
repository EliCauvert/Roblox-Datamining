-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(List)
	local T = {}
	
	for _, Value in List do
		assert(type(Value.id) == "string" and Value.id ~= "", "Autocomplete source id is required")
		assert(T[Value.id] == nil, "Duplicate autocomplete source id: " .. Value.id)
		T[Value.id] = true
	end
end