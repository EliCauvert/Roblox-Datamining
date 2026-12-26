-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(List)
	local List1 = {}
	
	for _, Value in List do
		local Success, Result = pcall(BrickColor.new, Value)
		
		if Success and Result then
			table.insert(List1, Result)
		else
			warn(`createBrickColorsFromIds: Failed to create BrickColor with ID {Value}`)
		end
	end
	return List1
end