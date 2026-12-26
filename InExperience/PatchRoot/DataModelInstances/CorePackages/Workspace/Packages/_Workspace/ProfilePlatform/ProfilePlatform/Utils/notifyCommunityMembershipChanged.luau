-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local DataHydrationModule = require(script:FindFirstAncestor("ProfilePlatform").Parent.DataHydration)

return function()
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.Group.getGroupInfoStore(false).notifyMembershipChanged()
end