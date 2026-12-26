-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local PresenceType = require(ProfilePlatform.Rodux.Presence).Enums.PresenceType
local EnumsModule = require(ProfilePlatform.Common.Enums)
local Map = {
	[PresenceType.Offline] = EnumsModule.PresenceTypes.Offline,
	[PresenceType.Online] = EnumsModule.PresenceTypes.Online,
	[PresenceType.InGame] = EnumsModule.PresenceTypes.InGame,
	[PresenceType.InStudio] = EnumsModule.PresenceTypes.InStudio,
	Offline = EnumsModule.PresenceTypes.Offline,
	Online = EnumsModule.PresenceTypes.Online,
	InGame = EnumsModule.PresenceTypes.InGame,
	InStudio = EnumsModule.PresenceTypes.InStudio
}

return function(p1, p2)
	-- upvalues: Map (copy), EnumsModule (copy)
	local Entry = Map[p1] or EnumsModule.PresenceTypes.Offline
	
	return if Entry == EnumsModule.PresenceTypes.InGame and p2 == nil then EnumsModule.PresenceTypes.Online else Entry
end