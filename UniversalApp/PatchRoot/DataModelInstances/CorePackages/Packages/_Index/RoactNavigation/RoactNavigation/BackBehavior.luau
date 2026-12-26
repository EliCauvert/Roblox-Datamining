-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local NavigationSymbolModule = require(script.Parent.NavigationSymbol)
local Module = {
	None = NavigationSymbolModule("NONE"),
	InitialRoute = NavigationSymbolModule("INITIAL_ROUTE"),
	Order = NavigationSymbolModule("ORDER"),
	History = NavigationSymbolModule("HISTORY")
}
setmetatable(Module, {
	__index = function(_, p1)
		error(("%q is not a valid member of BackBehavior"):format((tostring(p1))), 2)
	end
})

return Module