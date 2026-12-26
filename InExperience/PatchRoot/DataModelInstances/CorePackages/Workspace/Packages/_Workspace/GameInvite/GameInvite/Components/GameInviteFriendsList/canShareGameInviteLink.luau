-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ServerTypeModule = require(script:FindFirstAncestor("GameInvite").Enums.ServerType)

return function(p1: number, p2, Enabled): boolean
	-- upvalues: ServerTypeModule (copy)
	return p1 > 0 and (p2.isCoreScript and (p2.serverType == ServerTypeModule.StandardServer and Enabled == true))
end