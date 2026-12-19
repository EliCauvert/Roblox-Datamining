local _ = script:FindFirstAncestor("MockCallOverlayCall").Parent

return table.freeze({
	name = "MockCallOverlayCall",
	route = "MockCallOverlayCall",
	layout = { composition = "none", content = "scroll" }
})