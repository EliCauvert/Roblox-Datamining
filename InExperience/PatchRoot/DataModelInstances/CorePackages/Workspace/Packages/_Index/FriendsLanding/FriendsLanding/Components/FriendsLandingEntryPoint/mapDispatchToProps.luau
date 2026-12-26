-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local DependenciesModule = require(script:FindFirstAncestor("FriendsLanding").dependencies)
local Promise = DependenciesModule.Promise
local T = DependenciesModule.t
local FriendsNetworking = DependenciesModule.FriendsNetworking
local StrictInterfaceResult = T.strictInterface({
	localUserId = T.string,
	inactiveFriendsNetworkRequestStatus = T.string,
	onResolve = T.union(T.callback, T.table),
	onError = T.union(T.callback, T.table)
})

return function(Callback)
	-- upvalues: StrictInterfaceResult (copy), FriendsNetworking (copy), Promise (copy)
	return {
		refreshPageData = function(p1)
			-- upvalues: StrictInterfaceResult (upval), Callback (copy), FriendsNetworking (upval), Promise (upval)
			assert(StrictInterfaceResult(p1))
			local List = {}
			table.insert(List, Callback(FriendsNetworking.GetFriendRequestsCount.API()))
			
			return Promise.all(List):andThen(p1.onResolve):catch(p1.onError)
		end,
		getFriendRequestsCount = function()
			-- upvalues: Callback (copy), FriendsNetworking (upval)
			return Callback(FriendsNetworking.GetFriendRequestsCount.API())
		end
	}
end