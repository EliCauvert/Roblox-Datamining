local _ = script:FindFirstAncestor("DemoList").Parent

return table.freeze({
	name = "DemoList",
	route = "DemoList",
	titleKey = "Previews.Title",
	layout = { composition = "discovery", content = "scroll" }
})