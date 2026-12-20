local _ = script:FindFirstAncestor("CollectionViews").Parent

return table.freeze({
	band = require(script.Parent.Parent.Parent.Components.CollectionGrid.View.React.GridBandView),
	showMore = require(script.Parent.Parent.Parent.Components.CollectionGrid.View.React.CollectionGridShowMoreRow)
})