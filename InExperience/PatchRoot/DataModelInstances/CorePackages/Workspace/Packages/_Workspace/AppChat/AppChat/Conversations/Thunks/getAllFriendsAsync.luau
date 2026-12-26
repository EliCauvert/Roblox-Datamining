-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Players = game:GetService("Players")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local NetworkingFriendsModule = require(AppChat.Http.NetworkingFriends)
local PromiseModule = require(Parent.Promise)
local RoduxNetworkingModule = require(AppChat.Http.RoduxNetworking)
local AddUsersFunction = require(Parent.UserLib).Actions.AddUsers
local SetUserIsFriendFunction = require(Parent.UserLib).Actions.SetUserIsFriend
local UserModel = require(Parent.UserLib).Models.UserModel

return function()
	-- upvalues: Players (copy), NetworkingFriendsModule (copy), RoduxNetworkingModule (copy), PromiseModule (copy), UserModel (copy), SetUserIsFriendFunction (copy), AddUsersFunction (copy)
	return function(p1)
		-- upvalues: Players (upval), NetworkingFriendsModule (upval), RoduxNetworkingModule (upval), PromiseModule (upval), UserModel (upval), SetUserIsFriendFunction (upval), AddUsersFunction (upval)
		local LocalPlayer = Players.LocalPlayer
		assert(LocalPlayer, "Local Player not found")
		local UserId = LocalPlayer.UserId
		
		if NetworkingFriendsModule.GetFriendsFromUserId.getStatus(p1:getState(), UserId) == RoduxNetworkingModule.Enum.NetworkStatus.Fetching then
			return PromiseModule.resolve({})
		else
			return p1:dispatch(NetworkingFriendsModule.GetFriendsFromUserId.API(UserId)):andThen(function(Result)
				-- upvalues: p1 (copy), UserModel (upval), SetUserIsFriendFunction (upval), AddUsersFunction (upval)
				local Data = Result.responseBody.data
				local Users = p1:getState().Users or {}
				local FromDataTableResults = {}
				
				for _, Entry in ipairs(Data) do
					local Text = tostring(Entry.id)
					
					if Users[Text] == nil then
						FromDataTableResults[Text] = UserModel.fromDataTable({
							isFriend = true,
							id = Entry.id,
							name = Entry.name,
							displayName = Entry.displayName
						})
					else
						p1:dispatch(SetUserIsFriendFunction(Text, true))
					end
				end
				p1:dispatch(AddUsersFunction(FromDataTableResults))
				
				return Result
			end):catch(function(Err)
				warn("NetworkingFriends failure in getAllFriendsAsync, Status: " .. tostring(Err))
			end)
		end
	end
end