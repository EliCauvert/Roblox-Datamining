-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

return function(List, List1)
	local Segments = {}
	
	for _, Text in List1 do
		if string.sub(Text, 1, 6) == "names." then
			table.insert(Segments, (string.sub(Text, 7)))
		end
	end
	if List == nil or #Segments == 0 then
		return List
	end
	local List2 = {}
	
	for _, Value in List do
		local Copy = if type(Value.names) == "table" then table.clone(Value.names) else {}
		
		for _, Segment in Segments do
			if type(Copy[Segment]) ~= "string" then
				Copy[Segment] = ""
			end
		end
		local Copy1 = table.clone(Value)
		Copy1.names = Copy
		table.insert(List2, Copy1)
	end
	return List2
end