-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local RoduxModule = require(script:FindFirstAncestor("FriendsRodux").Parent.Rodux)
local FollowingStatusesModule = require(script.followingStatuses)

return function(p1)
	-- upvalues: RoduxModule (copy), FollowingStatusesModule (copy)
	return RoduxModule.combineReducers({ followingStatuses = FollowingStatusesModule(p1) })
end