-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SymbolsModule = require(script.Parent.symbols)

return function(p1): boolean
	-- upvalues: SymbolsModule (copy)
	local Meta = getmetatable(p1)
	
	return if Meta then Meta[SymbolsModule.isMagicMock] ~= nil else false
end