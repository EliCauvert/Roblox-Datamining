-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local _ = require(Parent.PYMKCarousel)
local FriendsRecommendationsModule = require(Parent.DataHydration.FriendsRecommendations)
local ContextType = FriendsRecommendationsModule.Enums.ContextType
local FFlagShowClassmatesOnPYMKModule = require(Parent.SharedFlags.FFlagShowClassmatesOnPYMK)
local FFlagProfilePlatformSeededPymk = require(Parent.SharedFlags).FFlagProfilePlatformSeededPymk
local RecommendationType = FriendsRecommendationsModule.FriendRecommendations.RecommendationType

return function(List, p1)
	-- upvalues: RecommendationType (copy), ContextType (copy), FFlagShowClassmatesOnPYMKModule (copy), FFlagProfilePlatformSeededPymk (copy)
	local List1 = {}
	
	for _, Value in List do
		local v1 = p1[Value.id]
		
		if v1 ~= nil then
			if v1.recommendationType == RecommendationType.User then
				local MutualFriendsCount = v1.mutualFriendsCount or 0
				table.insert(List1, {
					id = Value.id,
					rank = Value.rank,
					contextType = if v1.contextType == ContextType.MutualFriends and MutualFriendsCount > 0 then ContextType.MutualFriends elseif v1.contextType == ContextType.Frequents then ContextType.Frequents elseif FFlagShowClassmatesOnPYMKModule and v1.contextType == ContextType.Classmates then ContextType.Classmates elseif FFlagProfilePlatformSeededPymk and v1.contextType == ContextType.FriendOfSeed then ContextType.FriendOfSeed else ContextType.None,
					mutualFriendsCount = MutualFriendsCount,
					hasIncomingFriendRequest = Value.hasPendingFriendRequest
				})
			elseif v1.recommendationType == RecommendationType.Contact then
				table.insert(List1, {
					mutualFriendsCount = 0,
					id = Value.id,
					rank = Value.rank,
					contextType = ContextType.Contacts,
					hasIncomingFriendRequest = Value.hasPendingFriendRequest,
					entityDisplayName = v1.contactName,
					thumbnailEntities = {
						avatarImageUrl = v1.avatarThumbnailUrl,
						headshotImageUrl = v1.headshotThumbnailUrl
					}
				})
			end
		end
	end
	return List1
end