local _ = script:FindFirstAncestor("Chat").Parent

return table.freeze({
	name = "Chat",
	route = "Chat",
	titleKey = "CommonUI.Features.Label.Chat",
	layout = { composition = "discovery", content = "scroll" }
})