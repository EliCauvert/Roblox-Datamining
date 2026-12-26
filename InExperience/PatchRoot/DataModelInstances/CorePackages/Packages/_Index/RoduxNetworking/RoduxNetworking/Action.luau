-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(Name, Callback)
	assert(type(Name) == "string", "A name must be provided to create an Action")
	assert(type(Callback) == "function", "A function must be provided to create an Action")
	
	return (setmetatable({ name = Name }, {
		__call = function(_, ...)
			-- upvalues: Callback (copy), Name (copy)
			local CallbackResult = Callback(...)
			assert(type(CallbackResult) == "table", "An action must return a table")
			CallbackResult.type = Name
			
			return CallbackResult
		end
	}))
end