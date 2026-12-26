-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent.Parent
local DependenciesModule = require(Parent.dependencies)
local PresenceTypes = require(Parent.Analytics.Enums).PresenceTypes
local PresenceType = DependenciesModule.RoduxPresence.Enums.PresenceType
local Map = {
	[PresenceType.InGame] = PresenceTypes.InGame,
	[PresenceType.InStudio] = PresenceTypes.InStudio,
	[PresenceType.Offline] = PresenceTypes.Offline,
	[PresenceType.Online] = PresenceTypes.Online
}

return function(p1)
	-- upvalues: PresenceTypes (copy), Map (copy)
	return if p1 then if type(p1) == "string" and p1 ~= "" then PresenceTypes[p1] else Map[p1] else nil
end