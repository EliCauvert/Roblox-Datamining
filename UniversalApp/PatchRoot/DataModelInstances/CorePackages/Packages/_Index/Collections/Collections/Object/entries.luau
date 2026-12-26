-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local _ = require(script.Parent.Parent.Parent.ES7Types)

return function(Text: string)
	assert(Text ~= nil, "cannot get entries from a nil value")
	local ValueType = typeof(Text)
	local List = {}
	
	if ValueType == "table" then
		for i, Value in pairs(Text) do
			table.insert(List, { i, Value })
		end
		return List
	else
		if ValueType == "string" then
			for i1 = 1, string.len(Text) do
				List[i1] = { tostring(i1), (string.sub(Text, i1, i1)) }
			end
		end
		return List
	end
end