local _ = script:FindFirstAncestor("JoinFriends").Parent

return table.freeze({
	name = "JoinFriends",
	route = "PlacesList",
	layout = { composition = "none", content = "scroll" }
})