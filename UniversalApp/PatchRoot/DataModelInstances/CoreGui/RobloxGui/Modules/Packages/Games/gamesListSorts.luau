return table.freeze({
	refresh = function()
		require(script.Parent.Generated.DataStores.GamesListSortsDataStore).get().getAndFetch("GamesList")
	end,
	get = function()
		return require(script.Parent.Generated.DataStores.GamesListSortsDataStore).get().get("GamesList")
	end
})