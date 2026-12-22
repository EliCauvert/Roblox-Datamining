local MockListPage = script:FindFirstAncestor("MockListPage")

return {
	carousel = require(MockListPage.View.React.CarouselRow),
	text = require(MockListPage.View.React.TextRow),
	collectionGrid = require(MockListPage.View.React.CollectionGridRow)
}