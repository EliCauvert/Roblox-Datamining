local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local GamesRequestsModule = require(Games.Generated.GamesRequests)
local UniverseGamePassesModule = require(Games.StoreExtensions.UniverseGamePasses)

local function logError(p1)
	-- upvalues: Parent (copy)
	require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics).reportError("GamePassStore", "Failed to fetch game passes", { err = tostring(p1) })
end

local CreateEntityStoreModule = require(Parent.Data.createEntityStore)

return require(Parent.Host.hostScoped)("Games.UniverseGamePasses", function(p1)
	-- upvalues: UniverseGamePassesModule (copy), logError (copy), GamesRequestsModule (copy), CreateEntityStoreModule (copy), Games (copy)
	local NewUniverseGamePasses = UniverseGamePassesModule.create(p1)
	local EntityStoreModule = CreateEntityStoreModule(p1, {
		name = "Games.UniverseGamePasses",
		cache = { sanitizeItem = NewUniverseGamePasses.sanitizeItem },
		resolver = { canMultiGet = false, logError = logError },
		fetchData = function(UniverseId)
			-- upvalues: GamesRequestsModule (upval), NewUniverseGamePasses (copy)
			return GamesRequestsModule.GetUniverseGamePasses({ universeId = UniverseId }):andThen(function(Result)
				-- upvalues: NewUniverseGamePasses (upval), UniverseId (copy)
				return NewUniverseGamePasses.fromResponse(Result, UniverseId)
			end)
		end
	})
	local Copy = table.clone(EntityStoreModule)
	
	function Copy.clear()
		-- upvalues: Games (upval), EntityStoreModule (copy)
		require(Games.Generated.DataStores.GamePassDataStore).get().clear()
		EntityStoreModule.clear()
	end
	
	local Copy1 = table.clone(Copy)
	Copy1.updateMany = NewUniverseGamePasses.api(Copy).updateMany
	
	return Copy1
end)