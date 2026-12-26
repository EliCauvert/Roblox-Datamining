-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local RoduxUsers = script:FindFirstAncestor("RoduxUsers")
local Parent = RoduxUsers.Parent
local RoduxModule = require(Parent.Rodux)
local CryoModule = require(Parent.Cryo)
local Actions = RoduxUsers.Actions
local Models = RoduxUsers.Models
local UserRemovedModule = require(Actions.UserRemoved)
local UserUpdatedModule = require(Actions.UserUpdated)
local UserModelModule = require(Models.UserModel)

local function _(p1, List)
	local v1 = nil
	
	for i, Value in pairs(List) do
		if Value == p1 then
			v1 = i
			
			return v1
		end
	end
	return v1
end

local function v10(p2, List)
	-- upvalues: CryoModule (copy)
	local T = {}
	
	for _, Value in ipairs(List) do
		if Value.name then
			T[Value.name] = tostring(Value.id)
		end
	end
	return CryoModule.Dictionary.join(p2, T)
end

local T = {}

return function(p3)
	-- upvalues: RoduxModule (copy), T (copy), v10 (copy), UserUpdatedModule (copy), UserModelModule (copy), CryoModule (copy), UserRemovedModule (copy)
	local UsersNetworking = p3.usersNetworking
	local FriendsNetworking = p3.friendsNetworking
	
	return RoduxModule.createReducer(T, {
		[UsersNetworking.GetUserV2FromUserId.Succeeded.name] = function(p4, p5)
			-- upvalues: v10 (upval)
			return v10(p4, { p5.responseBody })
		end,
		[UsersNetworking.GetSkinnyUsersFromUserIds.Succeeded.name] = function(p4, p5)
			-- upvalues: v10 (upval)
			return v10(p4, p5.responseBody.data)
		end,
		[FriendsNetworking.GetFriendsFromUserId.Succeeded.name] = function(p4, p5)
			-- upvalues: v10 (upval)
			return v10(p4, p5.responseBody.data)
		end,
		[FriendsNetworking.GetFriendRequests.Succeeded.name] = function(p4, p5)
			-- upvalues: v10 (upval)
			return v10(p4, p5.responseBody.data)
		end,
		[FriendsNetworking.GetFriendRecommendationsFromUserId.Succeeded.name] = function(p4, p5)
			-- upvalues: v10 (upval)
			return v10(p4, p5.responseBody.data)
		end,
		[UserUpdatedModule.name] = function(p4, p5)
			-- upvalues: UserModelModule (upval), CryoModule (upval)
			assert(UserModelModule.isValid(p5.payload))
			
			return CryoModule.Dictionary.join(p4, { [p5.payload.username] = p5.payload.id })
		end,
		[UserRemovedModule.name] = function(Ids, p4)
			-- upvalues: CryoModule (upval)
			assert(type(p4.payload.id) == "string", "Expected id to be a string")
			local Id = p4.payload.id
			local v2 = nil
			
			for i, Id1 in pairs(Ids) do
				if Id1 == Id then
					v2 = i
					break
				end
			end
			if v2 then
				return CryoModule.Dictionary.join(Ids, { [v2] = CryoModule.None })
			else
				return Ids
			end
		end
	})
end