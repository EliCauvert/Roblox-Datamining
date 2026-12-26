-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local LegacyFriendsRodux = script:FindFirstAncestor("LegacyFriendsRodux")
local Parent = LegacyFriendsRodux.Parent
local Immutable = require(Parent.AppCommonLib).Immutable
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local FetchUserFriendsStarted = require(LegacyFriendsRodux.Actions).FetchUserFriendsStarted
local FetchUserFriendsFailed = require(LegacyFriendsRodux.Actions).FetchUserFriendsFailed
local FetchUserFriendsCompleted = require(LegacyFriendsRodux.Actions).FetchUserFriendsCompleted

local function setFieldPerUser(RetrievalStatus, Str, UserId, Done)
	-- upvalues: Immutable (copy)
	return Immutable.JoinDictionaries(RetrievalStatus, {
		[Str] = Immutable.JoinDictionaries(RetrievalStatus[Str] or {}, { [UserId] = Done })
	})
end

local function setRetrievalStatus(p1, p2, p3)
	-- upvalues: setFieldPerUser (copy)
	return setFieldPerUser(p1, "retrievalStatus", p2, p3)
end

local function setRetrievalFailureResponse(p1, p2, p3)
	-- upvalues: setFieldPerUser (copy)
	return setFieldPerUser(p1, "retrievalFailureResponse", p2, p3)
end

return function(p1, p2)
	-- upvalues: FetchUserFriendsStarted (copy), RetrievalStatus (copy), setFieldPerUser (copy), FetchUserFriendsFailed (copy), FetchUserFriendsCompleted (copy)
	local p3 = p1 or { retrievalStatus = {}, retrievalFailureResponse = {} }
	
	if p2.type == FetchUserFriendsStarted.name then
		p3 = setFieldPerUser(p3, "retrievalStatus", p2.userId, RetrievalStatus.Fetching)
		
		return p3
	end
	if p2.type == FetchUserFriendsFailed.name then
		p3 = setFieldPerUser(setFieldPerUser(p3, "retrievalStatus", p2.userId, RetrievalStatus.Failed), "retrievalFailureResponse", p2.userId, p2.response)
		
		return p3
	end
	if p2.type == FetchUserFriendsCompleted.name then
		p3 = setFieldPerUser(p3, "retrievalStatus", p2.userId, RetrievalStatus.Done)
	end
	return p3
end