-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local Parent = script:FindFirstAncestor("ProfileInsights").Parent
local CryoModule = require(Parent.Cryo)
local CreateSignalFunction = require(Parent.Signals).createSignal
local FFlagPlayerSearchEnableOnlineFrequents = require(Parent.SharedFlags).FFlagPlayerSearchEnableOnlineFrequents
local FFlagProfileInsightsParseClassmates = require(Parent.SharedFlags).FFlagProfileInsightsParseClassmates
local FFlagProfileInsightsKeyByRankingStrategy = require(Parent.SharedFlags).FFlagProfileInsightsKeyByRankingStrategy
local FFlagTrustedFriendCandidatesSection = require(Parent.SharedFlags).FFlagTrustedFriendCandidatesSection
local FFlagCoplayHistoryGameJoinCard = require(Parent.SharedFlags).FFlagCoplayHistoryGameJoinCard

local function hasNumberValue(FriendRequestOriginSource): boolean --[[ Line: 53 | Recovered 4 calls inlined by the compiler ]]
	return FriendRequestOriginSource ~= nil and FriendRequestOriginSource ~= -1
end

local Data = {
	mutualFriendInsight = {
		field = "mutualFriends",
		hasValue = function(p1): boolean
			return #p1.mutualFriends > 0
		end
	},
	offlineFrequentsInsight = {
		field = "isOfflineFrequents",
		hasValue = function(p1): boolean
			return p1.isOfflineFrequents == true
		end
	},
	playedTogetherInsight = if FFlagPlayerSearchEnableOnlineFrequents then {
		field = "isOfflineFrequents",
		hasValue = function(p1): boolean
			return p1.isOfflineFrequents == true
		end
	} else nil,
	friendshipAgeInsight = {
		field = "friendshipAgeUnixSeconds",
		hasValue = function(p1): boolean
			-- upvalues: hasNumberValue (copy)
			local FriendshipAgeUnixSeconds = p1.friendshipAgeUnixSeconds
			
			return hasNumberValue(FriendshipAgeUnixSeconds)
		end
	},
	friendRequestOriginInsight = {
		field = "friendRequestOriginSource",
		hasValue = function(p1): boolean
			-- upvalues: FFlagTrustedFriendCandidatesSection (copy), hasNumberValue (copy)
			if FFlagTrustedFriendCandidatesSection then
				local FriendRequestOriginSource = p1.friendRequestOriginSource
				
				return hasNumberValue(FriendRequestOriginSource)
			else
				local FriendRequestOriginSource = p1.friendRequestOriginSource
				
				return hasNumberValue(FriendRequestOriginSource)
			end
		end
	},
	accountCreationDateInsight = {
		field = "accountCreationDateUnixSeconds",
		hasValue = function(p1): boolean
			-- upvalues: hasNumberValue (copy)
			local AccountCreationDateUnixSeconds = p1.accountCreationDateUnixSeconds
			
			return hasNumberValue(AccountCreationDateUnixSeconds)
		end
	},
	accountLocationInsight = {
		field = "localizedCountryName",
		hasValue = function(p1): boolean
			local LocalizedCountryName = p1.localizedCountryName
			
			return LocalizedCountryName ~= nil and LocalizedCountryName ~= ""
		end
	},
	classmatesInsight = if FFlagProfileInsightsParseClassmates then {
		field = "isClassmate",
		hasValue = function(p1): boolean
			return p1.isClassmate == true
		end
	} else nil
}

local function getRankedInsightKeys(ProfileInsights, p1)
	-- upvalues: Data (copy)
	local List = {}
	
	for _, ProfileInsight in ProfileInsights do
		for i, Entry in Data do
			if ProfileInsight[i] and Entry and table.find(List, Entry.field) == nil and Entry.hasValue(p1) then
				table.insert(List, Entry.field)
			end
		end
	end
	return List
end

local function createProfileInsight(UserId, p2)
	-- upvalues: CryoModule (copy), FFlagPlayerSearchEnableOnlineFrequents (copy), FFlagCoplayHistoryGameJoinCard (copy), FFlagProfileInsightsParseClassmates (copy), FFlagProfileInsightsKeyByRankingStrategy (copy), getRankedInsightKeys (copy)
	local Data = {
		targetUserId = "",
		isOfflineFrequents = false,
		userId = UserId,
		mutualFriends = {}
	}
	
	if not p2 or type(p2) ~= "table" then
		return Data
	end
	if p2.targetUser then
		Data.targetUserId = tostring(p2.targetUser)
	end
	for _, ProfileInsight in p2.profileInsights do
		if ProfileInsight.mutualFriendInsight and ProfileInsight.mutualFriendInsight.mutualFriends then
			local MutualFriends = ProfileInsight.mutualFriendInsight.mutualFriends
			Data.mutualFriends = CryoModule.List.foldLeft(CryoModule.Dictionary.keys(MutualFriends), function(List, Id)
				-- upvalues: MutualFriends (copy)
				local MutualFriend = MutualFriends[Id]
				table.insert(List, {
					id = Id,
					username = MutualFriend.username,
					displayName = MutualFriend.displayName
				})
				
				return List
			end, {})
		end
		if ProfileInsight.offlineFrequentsInsight then
			Data.isOfflineFrequents = ProfileInsight.offlineFrequentsInsight.havePlayedTogether
		end
		if FFlagPlayerSearchEnableOnlineFrequents and ProfileInsight.playedTogetherInsight then
			local PlayedTogetherInsight = ProfileInsight.playedTogetherInsight
			Data.isOfflineFrequents = Data.isOfflineFrequents or PlayedTogetherInsight.havePlayedTogether
		end
		if FFlagCoplayHistoryGameJoinCard then
			local PlayedTogetherInsight = ProfileInsight.playedTogetherInsight
			
			if PlayedTogetherInsight and PlayedTogetherInsight.havePlayedTogether then
				local Number: number? = tonumber(PlayedTogetherInsight.mostFrequentUniverseId)
				
				if Number ~= nil and Number > 0 then
					Data.mostFrequentUniverseId = tostring(PlayedTogetherInsight.mostFrequentUniverseId)
				end
			end
		end
		if ProfileInsight.friendshipAgeInsight then
			local FriendshipAgeInsight = ProfileInsight.friendshipAgeInsight
			Data.friendshipAgeUnixSeconds = FriendshipAgeInsight.friendsSinceDateTime and FriendshipAgeInsight.friendsSinceDateTime.seconds or -1
		end
		if ProfileInsight.friendRequestOriginInsight then
			Data.friendRequestOriginSource = ProfileInsight.friendRequestOriginInsight.friendRequestOriginSource or -1
		end
		if ProfileInsight.accountCreationDateInsight then
			local AccountCreationDateInsight = ProfileInsight.accountCreationDateInsight
			Data.accountCreationDateUnixSeconds = AccountCreationDateInsight.accountCreatedDateTime and AccountCreationDateInsight.accountCreatedDateTime.seconds or -1
		end
		if ProfileInsight.accountLocationInsight then
			local AccountLocationInsight = ProfileInsight.accountLocationInsight
			Data.localizedCountryName = AccountLocationInsight and AccountLocationInsight.localizedCountryName or ""
		end
		if FFlagProfileInsightsParseClassmates and ProfileInsight.classmatesInsight then
			Data.isClassmate = ProfileInsight.classmatesInsight.isClassmate == true
		end
		if ProfileInsight.accountCreationDateInsight then
			local AccountCreationDateInsight = ProfileInsight.accountCreationDateInsight
			
			if AccountCreationDateInsight and AccountCreationDateInsight.namespace and AccountCreationDateInsight.verifiedAgeBandLabel then
				Data.userAgeVerifiedBracket = `{AccountCreationDateInsight.namespace}.{AccountCreationDateInsight.verifiedAgeBandLabel}`
			end
		end
	end
	if FFlagProfileInsightsKeyByRankingStrategy then
		Data.rankedInsightKeys = getRankedInsightKeys(p2.profileInsights, Data)
	end
	return Data
end

return {
	createProfileInsightsSignalList = function()
		-- upvalues: CreateSignalFunction (copy)
		local Signal, Signal2 = CreateSignalFunction({})
		
		return {
			getProfileInsights = Signal,
			setProfileInsights = Signal2
		}
	end,
	createProfileInsightsList = function(List)
		-- upvalues: createProfileInsight (copy)
		local List1 = {}
		
		if not List or type(List) ~= "table" then
			return List1
		end
		for _, Value in List do
			table.insert(List1, (createProfileInsight(Value.targetUser, Value)))
		end
		return List1
	end,
	createProfileInsight = createProfileInsight
}