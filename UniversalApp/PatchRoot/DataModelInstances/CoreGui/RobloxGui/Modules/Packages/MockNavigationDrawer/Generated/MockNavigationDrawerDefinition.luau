local _ = script:FindFirstAncestor("MockNavigationDrawer").Parent

return table.freeze({
	name = "MockNavigationDrawer",
	route = "MockNavigationDrawer",
	layout = { composition = "none", content = "scroll" }
})