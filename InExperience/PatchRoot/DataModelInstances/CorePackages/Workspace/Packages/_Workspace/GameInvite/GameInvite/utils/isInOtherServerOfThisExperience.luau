-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local DataHydrationModule = require(script:FindFirstAncestor("GameInvite").Parent.DataHydration)
local IsInThisServerModule = require(script.Parent.isInThisServer)
local InGame = DataHydrationModule.Presence.PresenceEnums.PresenceType.InGame

local function isInThisUniverse(p1, UniverseId): boolean
	return UniverseId ~= "" and (UniverseId ~= "0" and p1.universeId == UniverseId)
end

local function isInAnotherServer(p1, p2): boolean --[[ Line: 17 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: IsInThisServerModule (copy)
	return p2 ~= "" and (p1.gameId ~= "" and not IsInThisServerModule(p1, p2))
end

return function(p1, UniverseId, p2): boolean
	-- upvalues: InGame (copy), IsInThisServerModule (copy), isInAnotherServer (copy)
	return p1 ~= nil and (p1.userPresenceType == InGame and (UniverseId ~= "" and (UniverseId ~= "0" and p1.universeId == UniverseId and isInAnotherServer(p1, p2))))
end