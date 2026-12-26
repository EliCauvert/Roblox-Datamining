-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local GetModalWindowWidthModule = require(script.Parent.getModalWindowWidth)

return function(p1, p2)
	-- upvalues: GetModalWindowWidthModule (copy)
	return GetModalWindowWidthModule(p1) - 2 * (p2 or 24)
end