-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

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

local function v6(RawValueResult) --[[ Line: 43 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: T (copy), Map (copy), PresenceType (copy)
	return T.number(RawValueResult) and Map[RawValueResult] or Map[PresenceType.Offline]
end

local function v7(Presence) --[[ Line: 48 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: T (copy), Map1 (copy), UserModel (copy)
	return T.string(Presence) and Map1[Presence] or Map1[UserModel.PresenceType.OFFLINE]
end

local function v8(p1, p2)
	-- upvalues: T (copy), Map (copy), PresenceType (copy), Map1 (copy), UserModel (copy), v6 (copy), v7 (copy)
	local v1 = 0
	local v2 = 0
	
	if p1.userPresenceType and p2.userPresenceType then
		local RawValueResult = p1.userPresenceType.rawValue()
		v1 = v6(RawValueResult)
		local RawValueResult1 = p2.userPresenceType.rawValue()
		v2 = if T.number(RawValueResult1) then Map[RawValueResult1] else nil
		
		if not v2 then
			v2 = Map[PresenceType.Offline]
			
			return v1, v2
		end
	elseif p1.presence and p2.presence then
		local Presence = p1.presence
		v1 = v7(Presence)
		local Presence1 = p2.presence
		v2 = v7(Presence1)
	end
	return v1, v2
end

local function _(p1, p2)
	return p1.username or (p1.name or ""), p2.username or (p2.name or "")
end

return function(p1, p2): boolean
	-- upvalues: v8 (copy), T (copy)
	local v1, v2 = v8(p1, p2)
	
	if v1 ~= v2 then
		return v2 < v1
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