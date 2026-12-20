local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local GameDeveloperProductStatusesModule = require(Games.StoreExtensions.GameDeveloperProductStatuses)

local function logError(p1)
	-- upvalues: Parent (copy)
	require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics).reportError("GameDeveloperProductStore", "Failed to fetch developer product statuses", { err = tostring(p1) })
end

local CreateEntityStoreModule = require(Parent.Data.createEntityStore)

return require(Parent.Host.hostScoped)("Games.GameDeveloperProductStatuses", function(p1)
	-- upvalues: GameDeveloperProductStatusesModule (copy), logError (copy), CreateEntityStoreModule (copy), Games (copy)
	local NewGameDeveloperProductStatuses = GameDeveloperProductStatusesModule.create(p1)
	local EntityStoreModule = CreateEntityStoreModule(p1, {
		name = "Games.GameDeveloperProductStatuses",
		cache = {
			sanitizeItem = NewGameDeveloperProductStatuses.sanitizeItem
		},
		resolver = { canMultiGet = false, logError = logError },
		fetchData = NewGameDeveloperProductStatuses.fetchData
	})
	local Copy = table.clone(EntityStoreModule)
	
	function Copy.clear()
		-- upvalues: Games (upval), EntityStoreModule (copy)
		require(Games.Generated.DataStores.GameDeveloperProductDataStore).get().clear()
		EntityStoreModule.clear()
	end
	
	local Copy1 = table.clone(Copy)
	Copy1.fetchStatuses = NewGameDeveloperProductStatuses.api(Copy).fetchStatuses
	
	return Copy1
end)