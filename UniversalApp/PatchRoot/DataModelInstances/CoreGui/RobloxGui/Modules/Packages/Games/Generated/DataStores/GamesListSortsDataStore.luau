local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local GamesListSortsModule = require(Games.StoreExtensions.GamesListSorts)
local CreateEntityStoreModule = require(Parent.Data.createEntityStore)

return require(Parent.Host.hostScoped)("Games.GamesListSorts", function(p1)
	-- upvalues: GamesListSortsModule (copy), HostFlagsModule (copy), CreateEntityStoreModule (copy)
	local NewGamesListSorts = GamesListSortsModule.create(p1)
	
	return (CreateEntityStoreModule(p1, {
		name = "Games.GamesListSorts",
		cache = {
			timeToLiveSec = HostFlagsModule().FIntLuaAppGamesListSortTokenExpiryInSec
		},
		resolver = {
			canMultiGet = false,
			shouldReplaceItems = true,
			logError = NewGamesListSorts.logError
		},
		fetchData = NewGamesListSorts.fetchData
	}))
end)