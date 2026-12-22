local _ = script:FindFirstAncestor("FlyoutSidePanel").Parent

return table.freeze({
	name = "FlyoutSidePanel",
	route = "FlyoutSidePanel",
	layout = { composition = "none", content = "scroll" }
})