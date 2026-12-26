-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local UserLib = script:FindFirstAncestor("UserLib")
local Parent = UserLib.Parent
local Immutable = require(Parent.AppCommonLib).Immutable
local AddUser = require(UserLib.Actions).AddUser
local AddUsers = require(UserLib.Actions).AddUsers
local ReceivedUserPresence = require(UserLib.Actions).ReceivedUserPresence
local RemoveUser = require(UserLib.Actions).RemoveUser
local SetUserIsFriend = require(UserLib.Actions).SetUserIsFriend
local SetUserMembershipType = require(UserLib.Actions).SetUserMembershipType
local SetUserHasRobloxSubscription = require(UserLib.Actions).SetUserHasRobloxSubscription
local SetUserPresence = require(UserLib.Actions).SetUserPresence
local ReceivedDisplayName = require(UserLib.Actions).ReceivedDisplayName
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck

return function(p1, p2)
	-- upvalues: AddUser (copy), Immutable (copy), AddUsers (copy), SetUserIsFriend (copy), SetUserPresence (copy), ReceivedUserPresence (copy), SetUserMembershipType (copy), FFlagEnableBlackbirdCheck (copy), SetUserHasRobloxSubscription (copy), RemoveUser (copy), ReceivedDisplayName (copy)
	local p3 = p1 or {}
	assert(p3, "")
	
	if p2.type == AddUser.name then
		local User = p2.user
		p3 = Immutable.Set(p3, User.id, User)
		
		return p3
	end
	if p2.type == AddUsers.name then
		local JoinDictionariesResults = {}
		
		for i, User in pairs(p2.users) do
			local Entry = p3[i]
			
			if Entry then
				JoinDictionariesResults[i] = Immutable.JoinDictionaries(Entry, User)
			else
				JoinDictionariesResults[i] = User
			end
		end
		p3 = Immutable.JoinDictionaries(p3, JoinDictionariesResults)
		
		return p3
	elseif p2.type == SetUserIsFriend.name then
		local Entry = p3[p2.userId]
		
		if Entry then
			p3 = Immutable.Set(p3, Entry.id, (Immutable.Set(Entry, "isFriend", p2.isFriend)))
			
			return p3
		else
			warn("Setting isFriend on user", p2.userId, "who doesn't exist yet")
			
			return p3
		end
	elseif p2.type == SetUserPresence.name then
		local Entry = p3[p2.userId]
		
		if Entry then
			local JoinDictionariesResult = Immutable.JoinDictionaries(Entry, { presence = p2.presence, lastLocation = p2.lastLocation })
			p3 = Immutable.Set(p3, Entry.id, JoinDictionariesResult)
			
			return p3
		else
			warn("Setting presence on user", p2.userId, "who doesn't exist yet")
			
			return p3
		end
	else
		if p2.type == ReceivedUserPresence.name then
			local Entry = p3[p2.userId]
			
			if Entry then
				p3 = Immutable.JoinDictionaries(p3, {
					[p2.userId] = Immutable.JoinDictionaries(Entry, {
						presence = p2.presence,
						lastLocation = p2.lastLocation,
						placeId = p2.placeId,
						rootPlaceId = p2.rootPlaceId,
						gameInstanceId = p2.gameInstanceId,
						lastOnline = p2.lastOnline,
						universeId = p2.universeId
					})
				})
				
				return p3
			end
		elseif p2.type == SetUserMembershipType.name then
			local Entry = p3[p2.userId]
			
			if Entry then
				p3 = Immutable.JoinDictionaries(p3, {
					[p2.userId] = Immutable.JoinDictionaries(Entry, { membership = p2.membershipType })
				})
				
				return p3
			end
		elseif FFlagEnableBlackbirdCheck and p2.type == SetUserHasRobloxSubscription.name then
			local Entry = p3[p2.userId]
			
			if Entry then
				p3 = Immutable.JoinDictionaries(p3, {
					[p2.userId] = Immutable.JoinDictionaries(Entry, { hasRobloxSubscription = p2.hasRobloxSubscription })
				})
				
				return p3
			end
		elseif p2.type ~= RemoveUser.name then
			if p2.type == ReceivedDisplayName.name then
				local Entry = p3[p2.userId]
				
				if Entry then
					p3 = Immutable.JoinDictionaries(p3, {
						[p2.userId] = Immutable.JoinDictionaries(Entry, { displayName = p2.displayName })
					})
				end
			end
		elseif p3[p2.userId] then
			p3 = Immutable.RemoveFromDictionary(p3, p2.userId)
			
			return p3
		end
		return p3
	end
end