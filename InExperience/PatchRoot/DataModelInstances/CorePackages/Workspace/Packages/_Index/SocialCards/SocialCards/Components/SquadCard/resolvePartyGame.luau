local CanPartyShowGameModule = require(script.Parent.canPartyShowGame)
local config = { kind = "noGame" }

return function(List, p1, p2, p3)
	-- upvalues: CanPartyShowGameModule (copy), config (copy)
	if not CanPartyShowGameModule(List, p2) then
		return config
	end
	local List1 = {}
	
	for _, UserId in List do
		local v1 = p1[tostring(UserId)]
		local v2: boolean = v1 == nil or v1.userPresenceType ~= "InGame"
		local UniverseId = nil
		local LastLocation = nil
		
		if not v2 then
			UniverseId = v1.universeId
			LastLocation = v1.lastLocation
			v2 = UniverseId == nil or UniverseId == "" or UniverseId == "0" or LastLocation == nil or LastLocation == ""
		end
		if not v2 then
			table.insert(List1, {
				userId = UserId,
				universeId = UniverseId,
				gameName = LastLocation
			})
		end
	end
	local Entry = List1[1]
	
	for _, value in List1 do
		if tostring(value.userId) ~= p3 then
			Entry = value
			break
		end
	end
	if Entry == nil then
		return config
	end
	local PlayingUserIds = {}
	
	for _, value1 in List1 do
		if value1.universeId == Entry.universeId then
			table.insert(PlayingUserIds, value1.userId)
		end
	end
	return {
		kind = "game",
		universeId = Entry.universeId,
		gameName = Entry.gameName,
		playingUserIds = PlayingUserIds
	}
end