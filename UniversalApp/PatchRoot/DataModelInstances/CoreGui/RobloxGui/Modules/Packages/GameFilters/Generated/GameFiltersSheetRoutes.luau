local CreateSheetRouteModule = require(script:FindFirstAncestor("GameFilters").Parent.Host.createSheetRoute)

return (table.freeze({
	FilterMenuSheet = CreateSheetRouteModule("GameFilterMenuPeekView"),
	SortMenuSheet = CreateSheetRouteModule("GameSortMenuPeek"),
	Routes = table.freeze({
		FilterMenuSheet = "GameFilterMenuPeekView",
		SortMenuSheet = "GameSortMenuPeek"
	})
}))