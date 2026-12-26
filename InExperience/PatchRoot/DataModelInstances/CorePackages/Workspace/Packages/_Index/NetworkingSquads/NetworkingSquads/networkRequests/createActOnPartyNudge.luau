-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local SquadUrlModule = require(script.Parent.Parent.SQUAD_URL)
local _ = require(script.Parent.Parent.networkingSquadTypes)

return function(p1)
	-- upvalues: SquadUrlModule (copy)
	return (p1.roduxNetworking.POST("ActOnPartyNudge", function(Callback, p2)
		-- upvalues: SquadUrlModule (upval)
		return Callback(SquadUrlModule):path("group-up"):path("v1"):path("act-on-party-nudge"):body({
			action = p2.action,
			nudgeId = p2.nudgeId,
			squadId = p2.squadId,
			leaveExisting = p2.leaveExisting,
			partyAttemptId = p2.partyAttemptId,
			squadLocation = p2.squadLocation,
			parentChannelId = p2.parentChannelId,
			universeId = if game.GameId > 0 then game.GameId else nil,
			placeId = if game.PlaceId > 0 then game.PlaceId else nil,
			gameInstanceId = if game.JobId == "" then nil else game.JobId
		})
	end))
end