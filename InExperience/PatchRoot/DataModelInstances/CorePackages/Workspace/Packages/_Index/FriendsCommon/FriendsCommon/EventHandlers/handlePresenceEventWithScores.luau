-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Parent = script:FindFirstAncestor("FriendsCommon").Parent
local Queries = require(Parent.ApolloLocalState).queries
local ApolloFriendsModule = require(Parent.ApolloFriends)
local ApolloPresenceModule = require(Parent.ApolloPresence)
local _ = require(Parent.GraphQLServer)
local SocialLuaAnalyticsModule = require(Parent.SocialLuaAnalytics)
local LoggingProtocolModule = require(Parent.LoggingProtocol)

local function rtnPresenceToGraphQLPresence(p1)
	-- upvalues: ApolloPresenceModule (copy)
	return {
		__typename = "UserPresence",
		id = tostring(p1.userId),
		userPresenceType = ApolloPresenceModule.Formatters.formatNumberToPresenceType(p1.userPresenceType),
		lastLocation = p1.lastLocation,
		lastOnline = p1.lastOnline or "",
		gameId = p1.gameId or "",
		placeId = p1.placeId and tostring(p1.placeId) or "",
		rootPlaceId = p1.rootPlaceId and tostring(p1.rootPlaceId) or "",
		universeId = p1.universeId and tostring(p1.universeId) or ""
	}
end

local function toUserIdToFriendMap(OnlineFriendsByUserId)
	local T = {}
	
	for _, Value in OnlineFriendsByUserId do
		T[Value.id] = table.clone(Value)
	end
	return T
end

local function userIdFriendMapToList(List) --[[ Line: 60 | Recovered 1 call inlined by the compiler ]]
	local List1 = {}
	
	for _, Value in List do
		table.insert(List1, Value)
	end
	return List1
end

local Emitter = SocialLuaAnalyticsModule.Telemetry.createEmitter({
	telemetryImpl = LoggingProtocolModule.default,
	defaultTelemetryConfig = {
		links = "https://docs.google.com/document/d/1uRCdl8pEuiW9wDiOTL39JPMGLhgxtpvVgiXovE8Xof4",
		throttlingThousandths = game:DefineFastInt("FriendsCommonAnalyticsThrottlingThousandths", 10000)
	},
	getSharedInfo = function()
		return {}
	end
})
local FriendsSortFeRtnMessage = SocialLuaAnalyticsModule.Telemetry.new({
	name = "FriendsSortFeRtnMessage",
	description = "User received an rtn message v2",
	lastUpdated = { 2026, 3, 18 },
	backendsList = {
		{
			type = "EventIngest",
			format = function(p1, _)
				return p1
			end
		}
	}
})

return function(p1)
	-- upvalues: ApolloFriendsModule (copy), Queries (copy), toUserIdToFriendMap (copy), rtnPresenceToGraphQLPresence (copy), Emitter (copy), FriendsSortFeRtnMessage (copy), userIdFriendMapToList (copy)
	local Variables = {
		userId = p1.localUserId,
		sort = ApolloFriendsModule.Enums.Sort.FriendshipScore
	}
	local Query = p1.apolloClient:readQuery({
		query = Queries.onlineFriendsByUserId,
		variables = Variables
	})
	local UserIdToFriendMap = if Query and Query.onlineFriendsByUserId then toUserIdToFriendMap(Query.onlineFriendsByUserId) else {}
	local List = {}
	
	for _, UpdatedPresence in pairs(p1.updatedPresences) do
		local Text = tostring(UpdatedPresence.userId)
		local UpdatedSortScore = p1.updatedSortScores[Text]
		table.insert(List, Text)
		
		if UpdatedPresence.userPresenceType == 0 then
			UserIdToFriendMap[Text] = nil
		elseif UserIdToFriendMap[Text] == nil then
			UserIdToFriendMap[Text] = {
				__typename = "Friend",
				id = tostring(UpdatedPresence.userId),
				targetUserId = p1.localUserId,
				presence = rtnPresenceToGraphQLPresence(UpdatedPresence),
				sortScore = UpdatedSortScore
			}
		else
			local UserIdToFriend = UserIdToFriendMap[Text]
			UserIdToFriend.presence = rtnPresenceToGraphQLPresence(UpdatedPresence)
			UserIdToFriend.sortScore = UpdatedSortScore
		end
	end
	p1.apolloClient:writeQuery({
		query = Queries.onlineFriendsByUserId,
		variables = Variables,
		data = {
			onlineFriendsByUserId = userIdFriendMapToList(UserIdToFriendMap)
		}
	})
	
	if p1.rtnMessageId ~= nil then
		Emitter.emit(FriendsSortFeRtnMessage, {
			sortType = "Carousel",
			messageId = p1.rtnMessageId,
			userId = tonumber(p1.localUserId),
			friendIds = table.concat(List, ",")
		})
	end
end