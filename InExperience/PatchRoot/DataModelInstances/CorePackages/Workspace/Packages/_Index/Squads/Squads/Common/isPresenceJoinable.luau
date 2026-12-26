-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local FFlagSquadMemberJoinDialogAndOverflowMenuModule = require(Squads.Flags.FFlagSquadMemberJoinDialogAndOverflowMenu)
local PresenceType = require(Parent.DataHydration).Presence.PresenceEnums.PresenceType

return function(p1): boolean
	-- upvalues: PresenceType (copy), FFlagSquadMemberJoinDialogAndOverflowMenuModule (copy)
	return if p1 and (p1.userPresenceType == PresenceType.InGame and p1.gameId ~= game.JobId) then if FFlagSquadMemberJoinDialogAndOverflowMenuModule then p1.placeId ~= nil and p1.placeId ~= "" else p1.placeId ~= "" else false
end