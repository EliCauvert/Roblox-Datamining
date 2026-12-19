local _ = script:FindFirstAncestor("MockNoFocusTargetBare").Parent

return table.freeze({
	name = "MockNoFocusTargetBare",
	route = "MockNoFocusTargetBare",
	layout = { composition = "discovery", content = "scroll" }
})