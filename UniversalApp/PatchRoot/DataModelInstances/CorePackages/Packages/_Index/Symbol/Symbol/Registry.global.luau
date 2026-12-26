-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SymbolModule = require(script.Parent.Symbol)
local NewResults = {}

return {
	getOrInit = function(Key)
		-- upvalues: NewResults (ref), SymbolModule (copy)
		if NewResults[Key] == nil then
			NewResults[Key] = SymbolModule.new(Key)
		end
		return NewResults[Key]
	end,
	__clear = function()
		-- upvalues: NewResults (ref)
		NewResults = {}
	end
}