-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	new = function(p1)
		local Proxy = newproxy(true)
		local SymbolName: string = if p1 then ("Symbol(%s)"):format(p1) else "Symbol()"
		
		getmetatable(Proxy).__tostring = function()
			-- upvalues: SymbolName (ref)
			return SymbolName
		end
		
		return Proxy
	end
}