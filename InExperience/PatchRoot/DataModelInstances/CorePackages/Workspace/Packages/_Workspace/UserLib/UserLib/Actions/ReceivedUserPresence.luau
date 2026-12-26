-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("UserLib").Parent
local MakeActionCreatorFunction = require(Parent.Rodux).makeActionCreator
local _DateTime = require(Parent.Time).DateTime

return MakeActionCreatorFunction(script.Name, function(UserId, Presence, LastLocation, PlaceId, RootPlaceId, GameInstanceId, p1, UniverseId, PreviousUniverseId)
	-- upvalues: _DateTime (copy)
	local UnixTimestamp = 0
	
	if p1 ~= nil then
		local FromIsoDateResult = _DateTime.fromIsoDate(p1)
		
		if FromIsoDateResult ~= nil then
			UnixTimestamp = FromIsoDateResult:GetUnixTimestamp()
		end
	end
	return {
		userId = UserId,
		presence = Presence,
		lastLocation = LastLocation,
		placeId = PlaceId,
		rootPlaceId = RootPlaceId,
		gameInstanceId = GameInstanceId,
		lastOnline = UnixTimestamp,
		universeId = UniverseId,
		previousUniverseId = PreviousUniverseId
	}
end)