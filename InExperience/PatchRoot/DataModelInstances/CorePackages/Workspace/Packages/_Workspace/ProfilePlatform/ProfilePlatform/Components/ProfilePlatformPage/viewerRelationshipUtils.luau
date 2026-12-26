-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local _ = require(ProfilePlatform.Common.Types)
local GetDeepValueModule = require(ProfilePlatform.Utils.getDeepValue)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local FriendStatusModule = require(ProfilePlatform.Analytics.FriendStatus)
local Data = {
	Friends = FriendStatusModule.Friends,
	Self = FriendStatusModule.Self,
	RequestSent = FriendStatusModule.RequestSent,
	RequestReceived = FriendStatusModule.RequestReceived,
	None = FriendStatusModule.NotFriends,
	Invalid = FriendStatusModule.Unknown,
	Ineligible = FriendStatusModule.Ineligible,
	_ = FriendStatusModule.Unknown
}

local function getTrustedFriendStatusString(p1) --[[ Line: 27 | Recovered 1 call inlined by the compiler ]]
	return p1 and p1.trustedFriendStatus or nil
end

local function mapFriendshipStatusToAnalyticsFriendStatus(p1)
	-- upvalues: Data (copy)
	return Data[p1]
end

return {
	getViewerRelationshipFromProfileResponse = function(p1)
		-- upvalues: GetDeepValueModule (copy), EnumsModule (copy)
		return GetDeepValueModule(p1, `responseBody.components.{EnumsModule.Components.UserProfileHeader}.viewerRelationship`)
	end,
	getContextualInformationFromProfileResponse = function(p1)
		-- upvalues: GetDeepValueModule (copy), EnumsModule (copy)
		return GetDeepValueModule(p1, `responseBody.components.{EnumsModule.Components.UserProfileHeader}.contextualInformation`)
	end,
	mapViewerRelationshipAndContextToAnalyticsFriendStatus = function(p1, p2)
		-- upvalues: EnumsModule (copy), FriendStatusModule (copy), Data (copy)
		local FriendshipStatus = p1 and p1.friendshipStatus or "Invalid"
		
		return if p2 and p2.context == EnumsModule.ContextualTypes.AccountDeleted and FriendshipStatus == "Friends" then FriendStatusModule.Ineligible else Data[FriendshipStatus]
	end,
	isViewerTrustedFriendsFromViewerRelationship = function(p1): boolean
		-- upvalues: getTrustedFriendStatusString (copy)
		return getTrustedFriendStatusString(p1) == "TrustedFriends"
	end
}