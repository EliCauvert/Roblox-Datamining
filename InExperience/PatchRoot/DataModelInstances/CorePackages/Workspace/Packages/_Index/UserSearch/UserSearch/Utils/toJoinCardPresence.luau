-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local UserSearch = script:FindFirstAncestor("UserSearch")
local PresenceTypes = require(UserSearch.Parent.SocialCommon).Enums.PresenceTypes
local _ = require(UserSearch.Common.LocalTypes)

local function toIdString(GameId): string --[[ Line: 21 | Recovered 4 calls inlined by the compiler ]]
	return if GameId == nil then "" else tostring(GameId)
end

return function(p1, Id)
	-- upvalues: PresenceTypes (copy), toIdString (copy)
	local GameId = p1.gameId
	local IdString: string = toIdString(GameId)
	local PlaceId = p1.placeId
	local IdString1: string = toIdString(PlaceId)
	local RootPlaceId = p1.rootPlaceId
	local IdString2: string = toIdString(RootPlaceId)
	local UniverseId = p1.universeId
	
	return {
		gameId = IdString,
		id = Id,
		lastLocation = p1.lastLocation or "",
		lastOnline = p1.lastOnline or "",
		placeId = IdString1,
		rootPlaceId = IdString2,
		universeId = toIdString(UniverseId),
		userPresenceType = PresenceTypes.InGame
	}
end