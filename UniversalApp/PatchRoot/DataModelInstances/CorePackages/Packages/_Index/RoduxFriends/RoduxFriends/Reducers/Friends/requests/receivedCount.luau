-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local RoduxFriends = script:FindFirstAncestor("RoduxFriends")
local RoduxModule = require(RoduxFriends.Parent.Rodux)
local RequestReceivedCountUpdatedModule = require(RoduxFriends.Actions.RequestReceivedCountUpdated)

return function(p1)
	-- upvalues: RoduxModule (copy), RequestReceivedCountUpdatedModule (copy)
	return RoduxModule.createReducer(0, {
		[RequestReceivedCountUpdatedModule.name] = function(_, p2)
			assert(type(p2.payload.count) == "number", "Expected count to be a number")
			
			return p2.payload.count
		end,
		[p1.friendsNetworking.GetFriendRequestsCount.Succeeded.name] = function(_, p2)
			return p2.responseBody.count
		end
	})
end