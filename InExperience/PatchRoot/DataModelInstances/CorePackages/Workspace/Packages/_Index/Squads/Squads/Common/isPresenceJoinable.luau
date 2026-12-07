local Squads = script:FindFirstAncestor("Squads")
local FFlagSquadMemberJoinDialogAndOverflowMenuModule = require(Squads.Flags.FFlagSquadMemberJoinDialogAndOverflowMenu)
local PresenceType = require(Squads.Parent.DataHydration).Presence.PresenceEnums.PresenceType

return function(p1): boolean
	-- upvalues: PresenceType (copy), FFlagSquadMemberJoinDialogAndOverflowMenuModule (copy)
	return if p1 and (p1.userPresenceType == PresenceType.InGame and p1.gameId ~= game.JobId) then if FFlagSquadMemberJoinDialogAndOverflowMenuModule then p1.placeId ~= nil and p1.placeId ~= "" else p1.placeId ~= "" else false
end