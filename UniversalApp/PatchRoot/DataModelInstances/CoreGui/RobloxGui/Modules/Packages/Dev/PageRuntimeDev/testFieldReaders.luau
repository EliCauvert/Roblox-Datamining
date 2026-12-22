local Parent = script:FindFirstAncestor("PageRuntimeDev").Parent.Parent

return table.freeze({
	listItems = require(Parent.PageRuntime.listItemsOf),
	listMounts = require(Parent.PageRuntime.listMountsOf),
	listOverscan = require(Parent.PageRuntime.listOverscanOf),
	content = require(Parent.PageRuntime.contentOf),
	declaredContent = require(Parent.PageRuntime.declaredContentOf),
	replacesBody = require(Parent.PageRuntime.replacesBodyOf),
	connectEndReached = require(Parent.PageRuntime.connectEndReached)
})