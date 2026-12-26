-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

return function(Name, ...)
	local List = { ... }
	assert(type(Name) == "string", "Bad argument #1 to makeActionCreator, expected string")
	
	for i = 1, select("#", ...) do
		assert(typeof(select(i, ...)) == "string", "Bad argument to makeActionCreator, all arguments must be of type string")
	end
	return (setmetatable({ name = Name }, {
		__call = function(_, ...)
			-- upvalues: Name (copy), List (copy)
			local Data = { type = Name }
			assert(select("#", ...) == #List, "Incorrect number of arguments provided to action creator " .. Name)
			
			for i, Value in ipairs(List) do
				Data[Value] = select(i, ...)
			end
			return Data
		end
	}))
end