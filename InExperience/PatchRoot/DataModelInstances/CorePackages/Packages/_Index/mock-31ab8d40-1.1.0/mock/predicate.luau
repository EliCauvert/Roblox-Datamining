-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SymbolsModule = require(script.Parent.symbols)

return function(Callback)
	-- upvalues: SymbolsModule (copy)
	assert(type(Callback) == "function", "Mock Error: Mock.predicate must be given a function")
	
	return (setmetatable({ [SymbolsModule.isPredicate] = true, predicate = Callback }, {
		__tostring = function(): string
			return "<Predicate>"
		end
	}))
end