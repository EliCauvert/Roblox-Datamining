-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local GetMutualFriendsTextModule = require(SocialCommon.Utils.getMutualFriendsText)
local RecommendationContextTypeModule = require(SocialCommon.Enums.RecommendationContextType)
local FFlagShowClassmatesOnPYMKModule = require(Parent.SharedFlags.FFlagShowClassmatesOnPYMK)
local FFlagProfilePlatformSeededPymk = require(Parent.SharedFlags).FFlagProfilePlatformSeededPymk
local Images = require(Parent.UIBlox).App.ImageSet.Images

return function(p1)
	-- upvalues: FFlagProfilePlatformSeededPymk (copy), RecommendationContextTypeModule (copy), Images (copy), GetMutualFriendsTextModule (copy), FFlagShowClassmatesOnPYMKModule (copy)
	local Classmates = nil
	local IconsStatusPlayerFriend = nil
	local RawValueResult = p1.recommendation.contextType and p1.recommendation.contextType.rawValue()
	local MutualFriendsCount = p1.recommendation.mutualFriendsCount or 0
	
	if p1.recommendation.hasIncomingFriendRequest then
		Classmates = p1.localized.connectionRequests
		IconsStatusPlayerFriend = nil
	end
	if FFlagProfilePlatformSeededPymk and RawValueResult == RecommendationContextTypeModule.FriendOfSeed.rawValue() then
		Classmates = p1.localized.friendOfSeed
		IconsStatusPlayerFriend = Images["icons/status/player/friend"]
	elseif RawValueResult == RecommendationContextTypeModule.Contacts.rawValue() then
		Classmates = p1.localized.contacts
	elseif RawValueResult == RecommendationContextTypeModule.MutualFriends.rawValue() and MutualFriendsCount > 0 then
		Classmates = GetMutualFriendsTextModule({
			mutualFriendsCount = MutualFriendsCount,
			localized = {
				mutualConnections = p1.localized.mutualConnections,
				singularMutualConnection = p1.localized.singularMutualConnection
			}
		})
		IconsStatusPlayerFriend = Images["icons/status/player/friend"]
	elseif RawValueResult == RecommendationContextTypeModule.Frequents.rawValue() then
		Classmates = p1.localized.frequents
	elseif FFlagShowClassmatesOnPYMKModule and RawValueResult == RecommendationContextTypeModule.Classmates.rawValue() then
		Classmates = p1.localized.classmates
	end
	return { text = Classmates, icon = IconsStatusPlayerFriend }
end