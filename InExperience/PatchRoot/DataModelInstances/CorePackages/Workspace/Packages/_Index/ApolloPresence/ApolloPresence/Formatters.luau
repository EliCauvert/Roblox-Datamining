-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("ApolloPresence").Parent
local CryoModule = require(Parent.Cryo)
local PresenceType = require(Parent.GraphQLServer).types.PresenceType
local Map = {
	[PresenceType.Offline] = 0,
	[PresenceType.Online] = 1,
	[PresenceType.InGame] = 2,
	[PresenceType.InStudio] = 3
}
local FoldLeftResult = CryoModule.List.foldLeft(CryoModule.Dictionary.keys(Map), function(p1, p2)
	-- upvalues: Map (copy)
	p1[tostring(Map[p2])] = p2
	
	return p1
end, {})

local function convertToStringWithDefault(GameId): string --[[ Line: 23 | Recovered 4 calls inlined by the compiler ]]
	return if GameId then tostring(GameId) else ""
end

return {
	formatNumberToPresenceType = function(p1)
		-- upvalues: FoldLeftResult (copy), PresenceType (copy)
		return p1 and FoldLeftResult[tostring(p1)] or PresenceType.Offline
	end,
	formatPresenceTypeToNumber = function(p1)
		-- upvalues: Map (copy), PresenceType (copy)
		return p1 and Map[p1] or Map[PresenceType.Offline]
	end,
	formatUserPresence = function(p1)
		-- upvalues: FoldLeftResult (copy), PresenceType (copy), convertToStringWithDefault (copy)
		local Data = { id = p1.id }
		local UserPresenceType = nil
		
		if p1.userPresenceType then
			UserPresenceType = p1.userPresenceType
		else
			local UserPresenceNumber = p1.userPresenceNumber
			UserPresenceType = UserPresenceNumber and FoldLeftResult[tostring(UserPresenceNumber)] or PresenceType.Offline
		end
		Data.userPresenceType = UserPresenceType
		Data.lastLocation = p1.lastLocation or ""
		Data.lastOnline = p1.lastOnline or ""
		local GameId = p1.gameId
		Data.gameId = convertToStringWithDefault(GameId)
		local PlaceId = p1.placeId
		Data.placeId = convertToStringWithDefault(PlaceId)
		local RootPlaceId = p1.rootPlaceId
		Data.rootPlaceId = convertToStringWithDefault(RootPlaceId)
		local UniverseId = p1.universeId
		Data.universeId = convertToStringWithDefault(UniverseId)
		
		return Data
	end
}