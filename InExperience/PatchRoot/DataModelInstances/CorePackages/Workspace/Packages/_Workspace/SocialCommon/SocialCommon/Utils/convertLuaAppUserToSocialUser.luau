-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local DashModule = require(script:FindFirstAncestor("SocialCommon").Parent.Dash)

return function(p1)
	-- upvalues: DashModule (copy)
	return DashModule.join(p1, { name = p1.username, gameInstanceId = p1.gameId })
end