-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(List, p1)
	if #List <= 1 then
		return { p1 }
	end
	local List1 = {}
	
	for _, Value in List do
		if Value ~= p1 then
			table.insert(List1, Value)
		end
	end
	return if #List1 == 0 then { p1 } else List1
end