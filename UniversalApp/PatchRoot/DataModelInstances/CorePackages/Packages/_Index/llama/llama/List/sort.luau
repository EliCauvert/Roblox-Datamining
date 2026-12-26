-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CopyModule = require(script.Parent.copy)

return function(p1, p2)
	-- upvalues: CopyModule (copy)
	local ValueType = type(p1)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local CopyModuleResult = CopyModule(p1)
	table.sort(CopyModuleResult, p2)
	
	return CopyModuleResult
end