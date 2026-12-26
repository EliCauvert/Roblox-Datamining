-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local SymbolsModule = require(script.Parent.symbols)

return function(...)
	-- upvalues: SymbolsModule (copy)
	local Values = { ... }
	assert(#Values > 1, "Mock Error: tuple only accepts more than 1 value.")
	
	return (setmetatable({ [SymbolsModule.isTuple] = true, values = Values }, {
		__tostring = function(_): string
			-- upvalues: Values (copy)
			local List = {}
			
			for _, Value in ipairs(Values) do
				table.insert(List, (tostring(Value)))
			end
			return "<Tuple values=[" .. table.concat(List, ", ") .. "]>"
		end
	}))
end