-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local Parent1 = Parent.Parent
local DependenciesModule = require(Parent.dependencies)
local _ = require(Parent.Common.LocalTypes)
local NetworkingContacts = DependenciesModule.NetworkingContacts
local RoduxContacts = DependenciesModule.RoduxContacts
local Promise = DependenciesModule.Promise
local Llama = DependenciesModule.llama
local FriendsStoreChallengeNetworkModule = require(Parent.Networking.friendsStoreChallengeNetwork)
local GetResult = require(Parent1.DataHydration).Friends.FriendsStore.get()

return function(Callback)
	-- upvalues: GetResult (copy), FriendsStoreChallengeNetworkModule (copy), NetworkingContacts (copy), Llama (copy), Promise (copy), RoduxContacts (copy)
	return {
		requestFriendship = function(p1)
			-- upvalues: GetResult (upval), FriendsStoreChallengeNetworkModule (upval)
			return GetResult.RequestFriendship(p1.contactId, nil, { isContact = true }, FriendsStoreChallengeNetworkModule)
		end,
		findContacts = function()
			-- upvalues: Callback (copy), NetworkingContacts (upval)
			return Callback(NetworkingContacts.FindContactFriends.API()):andThen(function(Result)
				return Result.responseBody.userContactIds
			end)
		end,
		getContactEntities = function(p1)
			-- upvalues: Llama (upval), Promise (upval), Callback (copy), NetworkingContacts (upval)
			if Llama.isEmpty(p1) or not p1 then
				return Promise.resolve()
			else
				return Callback(NetworkingContacts.GetContactEntitiesByContactId.API(p1))
			end
		end,
		uploadContacts = function(p1)
			-- upvalues: Callback (copy), NetworkingContacts (upval)
			return Callback(NetworkingContacts.UploadContactsByUser.API(p1))
		end,
		deviceContactsReceived = function(p1)
			-- upvalues: Callback (copy), RoduxContacts (upval)
			return Callback(RoduxContacts.Actions.DeviceContactsReceived(p1))
		end,
		requestSent = function(Id)
			-- upvalues: Callback (copy), RoduxContacts (upval)
			return Callback(RoduxContacts.Actions.RequestSent({ id = Id }))
		end
	}
end