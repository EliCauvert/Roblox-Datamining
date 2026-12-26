-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local GlobalConfigModule = require(script.Parent.Parent.GlobalConfig)

return function(...)
	-- upvalues: GlobalConfigModule (copy)
	if not GlobalConfigModule.actionValidation then return end
	return assert(...)
end