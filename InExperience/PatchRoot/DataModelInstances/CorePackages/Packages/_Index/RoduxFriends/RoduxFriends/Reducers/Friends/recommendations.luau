-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local RoduxModule = require(script:FindFirstAncestor("RoduxFriends").Parent.Rodux)
local ByUserIdModule = require(script.byUserId)
local BySourceModule = require(script.bySource)
local HasIncomingFriendRequestModule = require(script.hasIncomingFriendRequest)

return function(p1)
	-- upvalues: RoduxModule (copy), ByUserIdModule (copy), BySourceModule (copy), HasIncomingFriendRequestModule (copy)
	return RoduxModule.combineReducers({
		byUserId = ByUserIdModule(p1),
		bySource = BySourceModule(p1),
		hasIncomingFriendRequest = HasIncomingFriendRequestModule(p1)
	})
end