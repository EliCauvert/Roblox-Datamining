-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local List = { require(script.Parent.MessageEffect).ChatWindowEnlarge }

return function(List1)
	-- upvalues: List (copy)
	local List2 = {}
	
	if List1 then
		for _, Value in List do
			if table.find(List1, Value) then
				table.insert(List2, Value)
			end
		end
	end
	return List2
end