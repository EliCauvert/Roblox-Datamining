-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local _ = require(script.Parent.Parent.Parent.ES7Types)

return function(Text: string)
	if Text == nil then
		error("cannot extract values from a nil value")
	end
	local ValueType = typeof(Text)
	local List = nil
	
	if ValueType == "table" then
		List = {}
		
		for _, Value in pairs(Text) do
			table.insert(List, Value)
		end
		return List
	else
		if ValueType == "string" then
			local Length = Text:len()
			List = table.create(Length)
			
			for i = 1, Length do
				List[i] = Text:sub(i, i)
			end
		end
		return List
	end
end