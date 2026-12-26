-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local Parent1 = Parent.Parent
local RoduxModule = require(Parent1.Rodux)
local Actions = Parent.Actions
local FriendRequestCreatedModule = require(Actions.FriendRequestCreated)
local FriendRequestDeclinedModule = require(Actions.FriendRequestDeclined)
local RemoveIdsFromRequestsStoreModule = require(Parent.Reducers.Friends.utils.removeIdsFromRequestsStore)
local _ = require(Parent.roduxFriendsTypes)
local LlamaModule = require(Parent1.llama)
local T = {}

return function(p1)
	-- upvalues: RoduxModule (copy), T (copy), RemoveIdsFromRequestsStoreModule (copy), LlamaModule (copy), FriendRequestCreatedModule (copy), FriendRequestDeclinedModule (copy)
	local FriendsNetworking = p1.friendsNetworking
	
	return RoduxModule.createReducer(T, {
		[FriendsNetworking.AcceptFriendRequestFromUserId.Succeeded.name] = function(p2, p3)
			-- upvalues: RemoveIdsFromRequestsStoreModule (upval)
			return RemoveIdsFromRequestsStoreModule(p2, p3.ids)
		end,
		[FriendsNetworking.DeclineFriendRequestFromUserId.Succeeded.name] = function(p2, p3)
			-- upvalues: RemoveIdsFromRequestsStoreModule (upval)
			return RemoveIdsFromRequestsStoreModule(p2, p3.ids)
		end,
		[FriendsNetworking.GetFriendRequests.Succeeded.name] = function(p2, p3)
			-- upvalues: LlamaModule (upval)
			local MapResults = {}
			
			for _, Entry in pairs(p3.responseBody.data) do
				if Entry.mutualFriendsList then
					MapResults[tostring(Entry.id)] = LlamaModule.List.map(Entry.mutualFriendsList, function(p4): string
						return (tostring(p4))
					end)
				end
			end
			return (LlamaModule.Dictionary.join(p2, MapResults))
		end,
		[FriendRequestCreatedModule.name] = function(p4, p5)
			-- upvalues: LlamaModule (upval)
			return LlamaModule.Dictionary.join(p4, {
				[tostring(p5.requesteeId)] = LlamaModule.List.map(p5.mutualFriends, function(p6): string
					return (tostring(p6))
				end)
			})
		end,
		[FriendRequestDeclinedModule.name] = function(p4, p5)
			-- upvalues: RemoveIdsFromRequestsStoreModule (upval)
			return RemoveIdsFromRequestsStoreModule(p4, p5.ids)
		end,
		[FriendsNetworking.DeclineAllFriendRequests.Succeeded.name] = function()
			return {}
		end
	})
end