-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent.Parent
local DependenciesModule = require(Parent.dependencies)
local PresenceTypes = require(Parent.Analytics.Enums).PresenceTypes
local PresenceType = DependenciesModule.RoduxPresence.Enums.PresenceType
local Map = {
	[PresenceType.InGame] = PresenceTypes.InGame.rawValue(),
	[PresenceType.InStudio] = PresenceTypes.InStudio.rawValue(),
	[PresenceType.Offline] = PresenceTypes.Offline.rawValue(),
	[PresenceType.Online] = PresenceTypes.Online.rawValue()
}

return function(p1)
	-- upvalues: Map (copy)
	return Map[p1]
end