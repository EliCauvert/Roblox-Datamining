-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local RoduxUsers = script:FindFirstAncestor("RoduxUsers")
local Parent = RoduxUsers.Parent
local RoduxModule = require(Parent.Rodux)
local CryoModule = require(Parent.Cryo)
local Actions = RoduxUsers.Actions
local Models = RoduxUsers.Models
local UserRemovedModule = require(Actions.UserRemoved)
local UserUpdatedModule = require(Actions.UserUpdated)
local UserModelModule = require(Models.UserModel)
local T = {}

local function v10(p1, List)
	-- upvalues: UserModelModule (copy), CryoModule (copy)
	local NewResults = {}
	
	for _, Value in ipairs(List) do
		local Text = tostring(Value.id)
		NewResults[Text] = UserModelModule.new({
			id = Text,
			username = Value.name or "",
			displayName = Value.displayName or "",
			hasVerifiedBadge = Value.hasVerifiedBadge,
			created = Value.created
		})
	end
	return CryoModule.Dictionary.join(p1, NewResults)
end

return function(p2)
	-- upvalues: RoduxModule (copy), T (copy), v10 (copy), UserUpdatedModule (copy), UserModelModule (copy), CryoModule (copy), UserRemovedModule (copy)
	local UsersNetworking = p2.usersNetworking
	local FriendsNetworking = p2.friendsNetworking
	
	return RoduxModule.createReducer(T, {
		[UsersNetworking.GetUserV2FromUserId.Succeeded.name] = function(p3, p4)
			-- upvalues: v10 (upval)
			return v10(p3, { p4.responseBody })
		end,
		[UsersNetworking.GetSkinnyUsersFromUserIds.Succeeded.name] = function(p3, p4)
			-- upvalues: v10 (upval)
			return v10(p3, p4.responseBody.data)
		end,
		[FriendsNetworking.GetFriendsFromUserId.Succeeded.name] = function(p3, p4)
			-- upvalues: v10 (upval)
			return v10(p3, p4.responseBody.data)
		end,
		[FriendsNetworking.GetFriendRequests.Succeeded.name] = function(p3, p4)
			-- upvalues: v10 (upval)
			return v10(p3, p4.responseBody.data)
		end,
		[FriendsNetworking.GetFriendRecommendationsFromUserId.Succeeded.name] = function(p3, p4)
			-- upvalues: v10 (upval)
			return v10(p3, p4.responseBody.data)
		end,
		[UserUpdatedModule.name] = function(p3, p4)
			-- upvalues: UserModelModule (upval), CryoModule (upval)
			assert(UserModelModule.isValid(p4.payload))
			
			return CryoModule.Dictionary.join(p3, { [p4.payload.id] = p4.payload })
		end,
		[UserRemovedModule.name] = function(p3, p4)
			-- upvalues: CryoModule (upval)
			assert(type(p4.payload.id) == "string", "Expected id to be a string")
			
			return CryoModule.Dictionary.join(p3, { [p4.payload.id] = CryoModule.None })
		end
	})
end