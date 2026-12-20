local _ = script:FindFirstAncestor("MockListPage").Parent

return table.freeze({
	name = "MockListPage",
	route = "MockListPage",
	titleKey = "LuaAppsNext.MockListPage.Title",
	layout = {
		composition = "discovery",
		content = "list",
		itemSpacing = "Gap.Large",
		rowViews = {
			collectionGridBand = "collectionGrid",
			collectionGridHeader = "collectionGrid",
			collectionGridShowMore = "collectionGrid"
		},
		rows = { "carousel", "text", "collectionGrid" }
	}
})