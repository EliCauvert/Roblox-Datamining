-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local FFlagPresenceLocationType = require(script:FindFirstAncestor("DataHydration").Parent.SharedFlags).FFlagPresenceLocationType
local PresenceTypeModule = require(script.Parent.Enums.PresenceType)
local Map = {
	[0] = PresenceTypeModule.Offline,
	[1] = PresenceTypeModule.Online,
	[2] = PresenceTypeModule.InGame,
	[3] = PresenceTypeModule.InStudio
}

local function coerceStringField(GameId): string --[[ Line: 38 | Recovered 5 calls inlined by the compiler ]]
	return if GameId == nil then "" else tostring(GameId)
end

local function mapRawPresenceTypeToEnum(UserPresenceType)
	-- upvalues: Map (copy), PresenceTypeModule (copy)
	return if type(UserPresenceType) == "number" then Map[UserPresenceType] or PresenceTypeModule.Offline elseif type(UserPresenceType) == "string" and (UserPresenceType == "Offline" or UserPresenceType == "Online" or UserPresenceType == "InGame" or UserPresenceType == "InStudio") then UserPresenceType elseif UserPresenceType == PresenceTypeModule.Offline or UserPresenceType == PresenceTypeModule.Online or UserPresenceType == PresenceTypeModule.InGame or UserPresenceType == PresenceTypeModule.InStudio then UserPresenceType else PresenceTypeModule.Offline
end

return function(p1, p2)
	-- upvalues: mapRawPresenceTypeToEnum (copy), FFlagPresenceLocationType (copy), coerceStringField (copy)
	local UserId = p1 and p1.userId or p2
	
	if p1 and type(p1) == "table" and UserId then
		local LastLocation = p1.lastLocation
		local CoerceStringFieldResult: string = coerceStringField(LastLocation)
		local GameId = p1.gameId
		local CoerceStringFieldResult1: string = coerceStringField(GameId)
		local PlaceId = p1.placeId
		local CoerceStringFieldResult2: string = coerceStringField(PlaceId)
		local RootPlaceId = p1.rootPlaceId
		local CoerceStringFieldResult3: string = coerceStringField(RootPlaceId)
		local UniverseId = p1.universeId
		
		return {
			id = tostring(UserId),
			userPresenceType = mapRawPresenceTypeToEnum(p1.userPresenceType),
			lastLocation = CoerceStringFieldResult,
			lastOnline = p1.lastOnline,
			gameId = CoerceStringFieldResult1,
			placeId = CoerceStringFieldResult2,
			rootPlaceId = CoerceStringFieldResult3,
			universeId = coerceStringField(UniverseId),
			locationType = if FFlagPresenceLocationType then p1.locationType else nil
		}
	else
		return nil
	end
end