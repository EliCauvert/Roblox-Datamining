-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SetLocalUserIdModule = require(script:FindFirstAncestor("UserLib").Actions.SetLocalUserId)

return function(p1, p2)
	-- upvalues: SetLocalUserIdModule (copy)
	return if p2.type == SetLocalUserIdModule.name then p2.userId else p1 or ""
end