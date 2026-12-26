-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local DataHydrationModule = require(Parent.DataHydration)
local FriendRequestsModule = require(Parent.FriendRequests)
local _ = require(script.Parent.SuggestedUserTypes)
local UseGetFriendRequestsListFunction = FriendRequestsModule.useGetFriendRequestsList
local GetResult = DataHydrationModule.Friends.FriendsStore.get()
local Flags = { skipFetch = true }

return function(p1, p2)
	-- upvalues: UseGetFriendRequestsListFunction (copy), Flags (copy), ReactModule (copy), SignalsModule (copy), GetResult (copy), SignalsReactModule (copy)
	local UseGetFriendRequestsListResult, UseGetFriendRequestsListResult2 = UseGetFriendRequestsListFunction(if p2 then nil else Flags)
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseGetFriendRequestsListResult (copy), GetResult (upval), Flags (upval)
		return SignalsModule.createComputed(function(p3)
			-- upvalues: UseGetFriendRequestsListResult (upval), GetResult (upval), Flags (upval)
			local List = {}
			
			for _, Value in UseGetFriendRequestsListResult do
				local DataResult = GetResult.GetFriendshipStatus(Value.id, Flags).data(p3)
				
				if DataResult == nil or DataResult == Enum.FriendStatus.FriendRequestReceived then
					table.insert(List, Value)
				end
			end
			return List
		end)
	end, { UseGetFriendRequestsListResult })))
	
	return ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult (copy), p1 (copy), UseGetFriendRequestsListResult2 (copy)
		local Items = {}
		local SenderUserIds = {}
		
		for i, Request in UseSignalStateResult do
			if i <= p1 then
				table.insert(Items, { userId = Request.id, request = Request })
			end
			table.insert(SenderUserIds, Request.id)
		end
		return {
			items = Items,
			isLoading = UseGetFriendRequestsListResult2,
			senderUserIds = SenderUserIds
		}
	end, {
		UseSignalStateResult,
		UseGetFriendRequestsListResult2,
		p1
	})
end