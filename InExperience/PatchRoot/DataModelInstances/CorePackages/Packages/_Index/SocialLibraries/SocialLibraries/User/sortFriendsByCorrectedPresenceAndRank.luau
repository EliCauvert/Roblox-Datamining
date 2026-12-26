-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local DependenciesModule = require(script:FindFirstAncestor("SocialLibraries").dependencies)
local UserModel = DependenciesModule.UserModel
local T = DependenciesModule.t
local PresenceType = DependenciesModule.RoduxPresence.Enums.PresenceType
local Map = {
	[PresenceType.InGame.rawValue()] = 3,
	[PresenceType.Online.rawValue()] = 2,
	[PresenceType.InStudio.rawValue()] = 1,
	[PresenceType.Offline.rawValue()] = 0
}
local Map1 = {
	[UserModel.PresenceType.IN_GAME] = 3,
	[UserModel.PresenceType.ONLINE] = 2,
	[UserModel.PresenceType.IN_STUDIO] = 1,
	[UserModel.PresenceType.OFFLINE] = 0
}

local function _(p1)
	-- upvalues: PresenceType (copy)
	local UserPresenceType = p1.userPresenceType
	local LastLocation = p1.lastLocation or ""
	
	if (UserPresenceType == PresenceType.InGame or UserPresenceType == PresenceType.InStudio) and #LastLocation == 0 then
		return PresenceType.Online.rawValue()
	else
		return UserPresenceType.rawValue()
	end
end

local function v7(p1) --[[ Line: 51 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: UserModel (copy)
	local Presence = p1.presence
	local LastLocation = p1.lastLocation or ""
	
	return if (Presence == UserModel.PresenceType.IN_GAME or Presence == UserModel.PresenceType.IN_STUDIO) and #LastLocation == 0 then UserModel.PresenceType.ONLINE else Presence
end

local function v8(p1) --[[ Line: 63 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: PresenceType (copy), T (copy), Map (copy)
	local UserPresenceType = p1.userPresenceType
	local LastLocation = p1.lastLocation or ""
	local RawValueResult = if (UserPresenceType == PresenceType.InGame or UserPresenceType == PresenceType.InStudio) and #LastLocation == 0 then PresenceType.Online.rawValue() else UserPresenceType.rawValue()
	
	return T.number(RawValueResult) and Map[RawValueResult] or Map[PresenceType.Offline]
end

local _ = function(p1)
	-- upvalues: UserModel (copy), T (copy), Map1 (copy), v7 (copy)
	local v1 = v7(p1)
	
	return T.string(v1) and Map1[v1] or Map1[UserModel.PresenceType.OFFLINE]
end

local _ = function(p1, p2)
	-- upvalues: PresenceType (copy), T (copy), Map (copy), UserModel (copy), Map1 (copy), v8 (copy), v7 (copy)
	local v1 = 0
	local v2 = 0
	
	if p1.userPresenceType and p2.userPresenceType then
		v1 = v8(p1)
		local UserPresenceType = p2.userPresenceType
		local LastLocation = p2.lastLocation or ""
		local RawValueResult = if (UserPresenceType == PresenceType.InGame or UserPresenceType == PresenceType.InStudio) and #LastLocation == 0 then PresenceType.Online.rawValue() else UserPresenceType.rawValue()
		v2 = if T.number(RawValueResult) then Map[RawValueResult] else nil
		
		if not v2 then
			v2 = Map[PresenceType.Offline]
			
			return v1, v2
		end
	elseif p1.presence and p2.presence then
		local v3 = v7(p1)
		v1 = T.string(v3) and Map1[v3] or Map1[UserModel.PresenceType.OFFLINE]
		local v4 = v7(p2)
		v2 = T.string(v4) and Map1[v4] or Map1[UserModel.PresenceType.OFFLINE]
	end
	return v1, v2
end

local _ = function(p1, p2)
	return p1.username or (p1.name or ""), p2.username or (p2.name or "")
end

return function(p1, p2): boolean
	-- upvalues: PresenceType (copy), T (copy), Map (copy), UserModel (copy), Map1 (copy), v8 (copy), v7 (copy)
	local v1 = 0
	local v2 = 0
	
	if p1.userPresenceType and p2.userPresenceType then
		v1 = v8(p1)
		v2 = v8(p2)
	elseif p1.presence and p2.presence then
		local v3 = v7(p1)
		v1 = T.string(v3) and Map1[v3] or Map1[UserModel.PresenceType.OFFLINE]
		local v4 = v7(p2)
		v2 = T.string(v4) and Map1[v4] or Map1[UserModel.PresenceType.OFFLINE]
	end
	local A: number = v1
	local B: number = v2
	
	if A ~= B then
		return B < A
	end
	local FriendRank = T.number(p1.friendRank) and p1.friendRank or 0
	local FriendRank1 = T.number(p2.friendRank) and p2.friendRank or 0
	
	if FriendRank == FriendRank1 then
		local DisplayName = T.string(p1.displayName) and p1.displayName or ""
		local DisplayName1 = T.string(p2.displayName) and p2.displayName or ""
		
		return if string.lower(DisplayName) == string.lower(DisplayName1) then string.lower(p1.username or (p1.name or "")) < string.lower(p2.username or (p2.name or "")) else string.lower(DisplayName) < string.lower(DisplayName1)
	else
		return FriendRank < FriendRank1
	end
end