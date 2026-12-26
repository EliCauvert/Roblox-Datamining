-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local RoduxFriends = script:FindFirstAncestor("RoduxFriends")
local LlamaModule = require(RoduxFriends.Parent.llama)
local Actions = RoduxFriends.Actions
local FriendshipCreatedModule = require(Actions.FriendshipCreated)
local FriendshipDestroyedModule = require(Actions.FriendshipDestroyed)
local AddUserModule = require(script.Parent.utils.addUser)
local RemoveUserModule = require(script.Parent.utils.removeUser)
local SetFriendshipsInStoreModule = require(script.Parent.utils.setFriendshipsInStore)
local RemoveTargetUserFriendshipInStoreModule = require(script.Parent.utils.removeTargetUserFriendshipInStore)
local CountUserFriendsInStoreModule = require(script.Parent.utils.countUserFriendsInStore)
local Config = { byUserId = {}, countsByUserId = {} }

return function(p1)
	-- upvalues: Config (copy), FriendshipCreatedModule (copy), LlamaModule (copy), AddUserModule (copy), FriendshipDestroyedModule (copy), RemoveUserModule (copy), SetFriendshipsInStoreModule (copy), CountUserFriendsInStoreModule (copy), RemoveTargetUserFriendshipInStoreModule (copy)
	local FriendsNetworking = p1.friendsNetworking
	
	return function(p2, p3)
		-- upvalues: Config (upval), FriendshipCreatedModule (upval), LlamaModule (upval), AddUserModule (upval), FriendshipDestroyedModule (upval), RemoveUserModule (upval), FriendsNetworking (copy), SetFriendshipsInStoreModule (upval), CountUserFriendsInStoreModule (upval), RemoveTargetUserFriendshipInStoreModule (upval)
		local p4 = p2 or Config
		
		if p3 and p3.type == FriendshipCreatedModule.name then
			assert(type(p3.payload.userId1) == "string", "Expected userId1 to be a string")
			assert(type(p3.payload.userId2) == "string", "Expected userId2 to be a string")
			
			return LlamaModule.Dictionary.join(p4.countsByUserId, {
				[p3.payload.userId1] = #AddUserModule(p4.byUserId[p3.payload.userId1], p3.payload.userId2),
				[p3.payload.userId2] = #AddUserModule(p4.byUserId[p3.payload.userId2], p3.payload.userId1)
			})
		elseif p3 and p3.type == FriendshipDestroyedModule.name then
			assert(type(p3.payload.userId1) == "string", "Expected userId1 to be a string")
			assert(type(p3.payload.userId2) == "string", "Expected userId2 to be a string")
			
			return LlamaModule.Dictionary.join(p4.countsByUserId, {
				[p3.payload.userId1] = #RemoveUserModule(p4.byUserId[p3.payload.userId1], p3.payload.userId2),
				[p3.payload.userId2] = #RemoveUserModule(p4.byUserId[p3.payload.userId2], p3.payload.userId1)
			})
		elseif p3 and p3.type == FriendsNetworking.GetFriendsFromUserId.Succeeded.name then
			return CountUserFriendsInStoreModule((SetFriendshipsInStoreModule(p4.byUserId, p3)))
		elseif p3 and p3.type == FriendsNetworking.UnfriendTargetUserId.Succeeded.name then
			return CountUserFriendsInStoreModule((RemoveTargetUserFriendshipInStoreModule(p2.byUserId, p3)))
		else
			return p4.countsByUserId
		end
	end
end