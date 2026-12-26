-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(List)
	local Meta = setmetatable({}, {
		__index = function(p1, Text: string)
			return (rawget(p1, Text:lower()))
		end,
		__newindex = function(p1, Text: string, p2)
			rawset(p1, Text:lower(), p2)
		end
	})
	
	for i, Value in pairs(List) do
		Meta[i] = Value
	end
	return Meta
end