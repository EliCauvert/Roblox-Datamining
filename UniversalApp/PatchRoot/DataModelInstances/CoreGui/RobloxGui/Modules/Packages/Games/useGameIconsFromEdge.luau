local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GamesExperimentsModule = require(Games.Generated.GamesExperiments)

return function(): boolean
	-- upvalues: HostFlagsModule (copy), GetRuntimeHostFunction (copy), GamesExperimentsModule (copy)
	if HostFlagsModule().FFlagForceGetGameIconsFromThumbnailsDeliveryApi then
		return true
	else
		local GetGamesiconsFromEdge = GetRuntimeHostFunction().experiments.variant(GamesExperimentsModule.ServeThumbnailsFromEdge.layer, "get_gamesicons_from_edge")
		
		return GetGamesiconsFromEdge ~= nil and GetGamesiconsFromEdge ~= false
	end
end