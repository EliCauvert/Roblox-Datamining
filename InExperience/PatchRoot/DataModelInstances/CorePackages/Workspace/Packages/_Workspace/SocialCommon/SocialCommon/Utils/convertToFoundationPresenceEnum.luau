-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local PresenceTypesModule = require(SocialCommon.Enums.PresenceTypes)
local FoundationModule = require(Parent.Foundation)
local Map = {
	[PresenceTypesModule.Offline] = FoundationModule.Enums.UserPresence.Away,
	[PresenceTypesModule.Online] = FoundationModule.Enums.UserPresence.Active,
	[PresenceTypesModule.InGame] = FoundationModule.Enums.UserPresence.InExperience,
	[PresenceTypesModule.InStudio] = FoundationModule.Enums.UserPresence.Active,
	Offline = FoundationModule.Enums.UserPresence.Away,
	Online = FoundationModule.Enums.UserPresence.Active,
	InGame = FoundationModule.Enums.UserPresence.InExperience,
	InStudio = FoundationModule.Enums.UserPresence.Active
}

return function(p1)
	-- upvalues: Map (copy), FoundationModule (copy)
	return Map[p1] or FoundationModule.Enums.UserPresence.None
end