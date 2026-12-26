-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local GraphQLServer = script:FindFirstAncestor("GraphQLServer")
local Parent = GraphQLServer.Parent
local GraphQLError = require(GraphQLServer.Parent.GraphQL).GraphQLError
local _ = require(GraphQLServer.graphql.generatedTypes)
local _ = require(Parent.LuauPolyfill)
local FriendsConnectorModule = require(GraphQLServer.graphql.connectors.FriendsConnector)
local GetAllFriendsByUserIdFunction = FriendsConnectorModule.getAllFriendsByUserId
local GetOnlineFriendsByUserIdFunction = FriendsConnectorModule.getOnlineFriendsByUserId

local function convertToStringWithDefault(GameInstanceId): string --[[ Line: 20 | Recovered 4 calls inlined by the compiler ]]
	return if GameInstanceId then tostring(GameInstanceId) else ""
end

return {
	UserPresence = {
		id = function(p1)
			return p1.id
		end,
		userPresenceType = function(p1)
			return p1.userPresence.UserPresenceType
		end,
		gameId = function(p1): string
			-- upvalues: convertToStringWithDefault (copy)
			local GameInstanceId = p1.userPresence.gameInstanceId
			
			return convertToStringWithDefault(GameInstanceId)
		end,
		placeId = function(p1): string
			-- upvalues: convertToStringWithDefault (copy)
			local PlaceId = p1.userPresence.placeId
			
			return convertToStringWithDefault(PlaceId)
		end,
		rootPlaceId = function(p1): string
			-- upvalues: convertToStringWithDefault (copy)
			local RootPlaceId = p1.userPresence.rootPlaceId
			
			return convertToStringWithDefault(RootPlaceId)
		end,
		universeId = function(p1): string
			-- upvalues: convertToStringWithDefault (copy)
			local UniverseId = p1.userPresence.universeId
			
			return convertToStringWithDefault(UniverseId)
		end,
		lastLocation = function(p1)
			return p1.userPresence.lastLocation
		end,
		lastOnline = function(p1)
			return p1.userPresence.lastOnline
		end
	},
	Friend = {
		targetUserId = function(_, _, _, p1)
			return p1.variableValues.userId
		end,
		displayName = function()
			-- upvalues: GraphQLError (copy)
			return GraphQLError.new("The displayName field is being deprecated, please use UserProfile to retrieve names")
		end,
		presence = function(p1)
			return p1
		end,
		hasVerifiedBadge = function(_): boolean
			return false
		end,
		sortScore = function(p1)
			return p1.sortScore or 0
		end
	},
	AllFriendsPage = {
		targetUserId = function(_, _, _, p1)
			return p1.variableValues.userId
		end,
		curCursor = function(_, _, _, p1)
			return p1.variableValues.pageCursor or ""
		end,
		nextCursor = function(p1)
			return p1.NextCursor or ""
		end,
		prevCursor = function(p1)
			return p1.PreviousCursor or ""
		end,
		friends = function(p1)
			return p1.PageItems or {}
		end
	},
	Query = {
		allFriendsByUserId = function(_, p1, p2)
			-- upvalues: GetAllFriendsByUserIdFunction (copy)
			return GetAllFriendsByUserIdFunction(p1, p2.fetchImpl)
		end,
		onlineFriendsByUserId = function(_, p1, p2)
			-- upvalues: GetOnlineFriendsByUserIdFunction (copy)
			return GetOnlineFriendsByUserIdFunction(p1, p2.fetchImpl)
		end
	}
}