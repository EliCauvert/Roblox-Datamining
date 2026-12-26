-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

return {
	named = function(p1)
		assert(type(p1) == "string", "Symbols must be created using a string name!")
		local Proxy = newproxy(true)
		local SymbolName: string = ("Symbol(%s)"):format(p1)
		
		getmetatable(Proxy).__tostring = function()
			-- upvalues: SymbolName (copy)
			return SymbolName
		end
		
		return Proxy
	end,
	unnamed = function()
		local Proxy = newproxy(true)
		
		getmetatable(Proxy).__tostring = function(): string
			return "Unnamed Symbol"
		end
		
		return Proxy
	end
}