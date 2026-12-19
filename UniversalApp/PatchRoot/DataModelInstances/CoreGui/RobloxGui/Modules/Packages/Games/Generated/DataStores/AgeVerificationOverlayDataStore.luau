local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local GamesRequestsModule = require(Games.Generated.GamesRequests)
local AgeVerificationOverlayModule = require(Games.StoreExtensions.AgeVerificationOverlay)
local CreateEntityStoreModule = require(Parent.Data.createEntityStore)

return require(Parent.Host.hostScoped)("Games.AgeVerificationOverlay", function(p1)
	-- upvalues: AgeVerificationOverlayModule (copy), HostFlagsModule (copy), GamesRequestsModule (copy), CreateEntityStoreModule (copy)
	local NewAgeVerificationOverlay = AgeVerificationOverlayModule.create(p1)
	
	return (CreateEntityStoreModule(p1, {
		name = "Games.AgeVerificationOverlay",
		cache = {
			timeToLiveSec = HostFlagsModule().FIntLuaAppThrottleRefreshPlayabilityIntervalSeconds
		},
		resolver = {
			canMultiGet = false,
			logError = NewAgeVerificationOverlay.logError
		},
		fetchData = function(UniverseId)
			-- upvalues: GamesRequestsModule (upval), NewAgeVerificationOverlay (copy)
			return GamesRequestsModule.GetShowAgeVerificationOverlay({ universeId = UniverseId }):andThen(function(Result)
				-- upvalues: NewAgeVerificationOverlay (upval), UniverseId (copy)
				return NewAgeVerificationOverlay.fromResponse(Result, UniverseId)
			end)
		end
	}))
end)