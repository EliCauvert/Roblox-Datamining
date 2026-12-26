-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ParseFunction = require(script.Parent.Parent.GraphQL).parse
local _ = require(script.Parent.Interfaces)

return {
	parseSelectionSet = function(p1, p2)
		-- upvalues: ParseFunction (copy)
		return ParseFunction(p1, p2).definitions[1].selectionSet
	end
}