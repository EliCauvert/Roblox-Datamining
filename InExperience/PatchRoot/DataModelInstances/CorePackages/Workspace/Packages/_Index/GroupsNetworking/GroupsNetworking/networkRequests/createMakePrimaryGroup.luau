-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local GroupsUrlModule = require(script:FindFirstAncestor("GroupsNetworking").GROUPS_URL)

return function(p1)
	-- upvalues: GroupsUrlModule (copy)
	return p1.roduxNetworking.POST("MakePrimaryGroup", function(Callback, p2)
		-- upvalues: GroupsUrlModule (upval)
		return Callback(GroupsUrlModule):path("v1"):path("user"):path("groups"):path("primary"):body({ groupId = p2.groupId })
	end)
end