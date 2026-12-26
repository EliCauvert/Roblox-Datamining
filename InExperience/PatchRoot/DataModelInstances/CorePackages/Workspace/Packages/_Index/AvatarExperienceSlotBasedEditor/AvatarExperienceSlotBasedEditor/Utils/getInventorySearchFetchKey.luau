-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GetInventorySearchKeyModule = require(script.Parent.getInventorySearchKey)

return function(p1, p2): string
	-- upvalues: GetInventorySearchKeyModule (copy)
	return `{GetInventorySearchKeyModule(p1)}-{p2}`
end