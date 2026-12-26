-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local HttpService = game:GetService("HttpService")
local CryoModule = require(Parent.Cryo)
local _ = require(script.Parent.Parent.generatedTypes)
local _ = require(Parent.LuauPolyfill)
local ProfileInsightsConnectorModule = require(script.Parent.Parent.connectors.ProfileInsightsConnector)
local FindProfileInsightsByUserIdsFunction = ProfileInsightsConnectorModule.findProfileInsightsByUserIds
local FindProfileInsightsByUserIdsFeedFunction = ProfileInsightsConnectorModule.findProfileInsightsByUserIdsFeed
local FFlagPlayerSearchEnableOnlineFrequents = require(Parent.SharedFlags).FFlagPlayerSearchEnableOnlineFrequents

local function _(p1, p2)
	for _, ProfileInsight in p1.profileInsights do
		if ProfileInsight[p2] then
			return ProfileInsight[p2]
		end
	end
	return {}
end

return {
	ProfileInsights = {
		targetUserId = function(p3)
			return p3.targetUser
		end,
		mutualFriends = function(p3)
			-- upvalues: CryoModule (copy)
			local MutualFriendInsight = nil
			local MutualFriends = nil
			for _, ProfileInsight in p3.profileInsights do
				if ProfileInsight.mutualFriendInsight then
					MutualFriendInsight = ProfileInsight.mutualFriendInsight
					MutualFriends = if MutualFriendInsight then MutualFriendInsight.mutualFriends else {}
					
					if MutualFriends then
						return CryoModule.List.foldLeft(CryoModule.Dictionary.keys(MutualFriends), function(List, Id)
							-- upvalues: MutualFriends (copy)
							local MutualFriend = MutualFriends[Id]
							table.insert(List, {
								id = Id,
								username = MutualFriend.username,
								displayName = MutualFriend.displayName
							})
							
							return List
						end, {})
					else
						return {}
					end
				end
			end
			MutualFriendInsight = {}
			MutualFriends = if MutualFriendInsight then MutualFriendInsight.mutualFriends else {}
			
			if MutualFriends then
				return CryoModule.List.foldLeft(CryoModule.Dictionary.keys(MutualFriends), function(List, Id)
					-- upvalues: MutualFriends (copy)
					local MutualFriend = MutualFriends[Id]
					table.insert(List, {
						id = Id,
						username = MutualFriend.username,
						displayName = MutualFriend.displayName
					})
					
					return List
				end, {})
			else
				return {}
			end
		end,
		isOfflineFrequents = function(p4): boolean
			-- upvalues: FFlagPlayerSearchEnableOnlineFrequents (copy)
			local Flag = false
			local OfflineFrequentsInsight = nil
			
			for _, ProfileInsight in p4.profileInsights do
				if ProfileInsight.offlineFrequentsInsight then
					OfflineFrequentsInsight = ProfileInsight.offlineFrequentsInsight
					Flag = true
					break
				end
			end
			if not Flag then
				OfflineFrequentsInsight = {}
			end
			local PlayedTogetherInsight = nil
			if FFlagPlayerSearchEnableOnlineFrequents then
				for _, ProfileInsight in p4.profileInsights do
					if ProfileInsight.playedTogetherInsight then
						PlayedTogetherInsight = ProfileInsight.playedTogetherInsight
						return if FFlagPlayerSearchEnableOnlineFrequents then if OfflineFrequentsInsight and OfflineFrequentsInsight.havePlayedTogether or PlayedTogetherInsight and PlayedTogetherInsight.havePlayedTogether then true else false elseif OfflineFrequentsInsight and OfflineFrequentsInsight.havePlayedTogether then true else false
					end
				end
				PlayedTogetherInsight = {}
			else
				PlayedTogetherInsight = nil
			end
			return if FFlagPlayerSearchEnableOnlineFrequents then if OfflineFrequentsInsight and OfflineFrequentsInsight.havePlayedTogether or PlayedTogetherInsight and PlayedTogetherInsight.havePlayedTogether then true else false elseif OfflineFrequentsInsight and OfflineFrequentsInsight.havePlayedTogether then true else false
		end,
		friendshipAgeUnixSeconds = function(p5)
			local FriendshipAgeInsight = nil
			for _, ProfileInsight in p5.profileInsights do
				if ProfileInsight.friendshipAgeInsight then
					FriendshipAgeInsight = ProfileInsight.friendshipAgeInsight
					return FriendshipAgeInsight.friendsSinceDateTime and FriendshipAgeInsight.friendsSinceDateTime.seconds or -1
				end
			end
			FriendshipAgeInsight = {}
			return FriendshipAgeInsight.friendsSinceDateTime and FriendshipAgeInsight.friendsSinceDateTime.seconds or -1
		end,
		friendRequestOriginSource = function(p6)
			local FriendRequestOriginInsight = nil
			for _, ProfileInsight in p6.profileInsights do
				if ProfileInsight.friendRequestOriginInsight then
					FriendRequestOriginInsight = ProfileInsight.friendRequestOriginInsight
					return FriendRequestOriginInsight.friendRequestOriginSource or -1
				end
			end
			FriendRequestOriginInsight = {}
			return FriendRequestOriginInsight.friendRequestOriginSource or -1
		end,
		accountCreationDateUnixSeconds = function(p7)
			local AccountCreationDateInsight = nil
			for _, ProfileInsight in p7.profileInsights do
				if ProfileInsight.accountCreationDateInsight then
					AccountCreationDateInsight = ProfileInsight.accountCreationDateInsight
					return AccountCreationDateInsight.accountCreatedDateTime and AccountCreationDateInsight.accountCreatedDateTime.seconds or -1
				end
			end
			AccountCreationDateInsight = {}
			return AccountCreationDateInsight.accountCreatedDateTime and AccountCreationDateInsight.accountCreatedDateTime.seconds or -1
		end,
		localizedCountryName = function(p8)
			local AccountLocationInsight = nil
			for _, ProfileInsight in p8.profileInsights do
				if ProfileInsight.accountLocationInsight then
					AccountLocationInsight = ProfileInsight.accountLocationInsight
					return AccountLocationInsight and AccountLocationInsight.localizedCountryName or ""
				end
			end
			AccountLocationInsight = {}
			return AccountLocationInsight and AccountLocationInsight.localizedCountryName or ""
		end,
		userAgeVerifiedBracket = function(p9): string
			local UserAgeVerifiedInsight = nil
			for _, ProfileInsight in p9.profileInsights do
				if ProfileInsight.userAgeVerifiedInsight then
					UserAgeVerifiedInsight = ProfileInsight.userAgeVerifiedInsight
					return if UserAgeVerifiedInsight and UserAgeVerifiedInsight.namespace and UserAgeVerifiedInsight.verifiedAgeBandLabel then `{UserAgeVerifiedInsight.namespace}.{UserAgeVerifiedInsight.verifiedAgeBandLabel}` else ""
				end
			end
			UserAgeVerifiedInsight = {}
			return if UserAgeVerifiedInsight and UserAgeVerifiedInsight.namespace and UserAgeVerifiedInsight.verifiedAgeBandLabel then `{UserAgeVerifiedInsight.namespace}.{UserAgeVerifiedInsight.verifiedAgeBandLabel}` else ""
		end
	},
	ProfileInsightsPages = {
		id = function(p10)
			-- upvalues: HttpService (copy)
			return if p10.pageId then p10.pageId else HttpService:GenerateGUID(false)
		end,
		profileInsights = function(p10)
			return p10.profileInsights
		end
	},
	Query = {
		profilesInsights = function(_, p10, p11)
			-- upvalues: FindProfileInsightsByUserIdsFeedFunction (copy), FFlagPlayerSearchEnableOnlineFrequents (copy)
			return FindProfileInsightsByUserIdsFeedFunction(p10.userIds, p10.count, p10.pageId, if FFlagPlayerSearchEnableOnlineFrequents then p10.rankingStrategy else nil, p11.fetchImpl)
		end,
		profilesInsightsByUserIds = function(_, p10, p11)
			-- upvalues: FindProfileInsightsByUserIdsFunction (copy)
			return FindProfileInsightsByUserIdsFunction(p10.userIds, p10.count, p10.rankingStrategy, p11.fetchImpl)
		end
	}
}