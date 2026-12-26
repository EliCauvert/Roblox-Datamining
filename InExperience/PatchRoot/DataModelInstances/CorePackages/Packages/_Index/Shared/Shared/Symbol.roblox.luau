-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	named = function(p1)
		assert(type(p1) == "string", "Symbols must be created using a string name!")
		local Proxy = newproxy(true)
		local Formatted = string.format("Symbol(%s)", p1)
		
		getmetatable(Proxy).__tostring = function()
			-- upvalues: Formatted (copy)
			return Formatted
		end
		
		return Proxy
	end
}