local UserSearch = script:FindFirstAncestor("UserSearch")
local PresenceTypes = require(UserSearch.Parent.SocialCommon).Enums.PresenceTypes
local _ = require(UserSearch.Common.LocalTypes)

local function _(p1): string
	return if p1 == nil then "" else tostring(p1)
end

return function(p1, Id)
	-- upvalues: PresenceTypes (copy)
	local GameId = p1.gameId
	local Text: string = if GameId == nil then "" else tostring(GameId)
	local PlaceId = p1.placeId
	local Text1: string = if PlaceId == nil then "" else tostring(PlaceId)
	local RootPlaceId = p1.rootPlaceId
	local Text2: string = if RootPlaceId == nil then "" else tostring(RootPlaceId)
	local UniverseId = p1.universeId
	
	return {
		gameId = Text,
		id = Id,
		lastLocation = p1.lastLocation or "",
		lastOnline = p1.lastOnline or "",
		placeId = Text1,
		rootPlaceId = Text2,
		universeId = if UniverseId == nil then "" else tostring(UniverseId),
		userPresenceType = PresenceTypes.InGame
	}
end