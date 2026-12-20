local _ = script:FindFirstAncestor("MockPageDetail").Parent

return table.freeze({
	name = "MockPageDetail",
	route = "MockPageDetail",
	titleKey = "LuaAppsNext.MockPageDetail.Title",
	layout = { composition = "detail", content = "scroll" }
})