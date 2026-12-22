return function(p1)
	local Padding = if p1 then p1.padding else nil
	
	return table.freeze({
		content = p1 and p1.content or "scroll",
		contentDefault = if p1 and p1.contentDefault then p1.contentDefault else "scroll",
		itemSpacing = if p1 then p1.itemSpacing else nil,
		composition = if p1 then p1.composition else "discovery",
		padding = table.freeze({
			top = Padding and Padding.top or 0,
			bottom = Padding and Padding.bottom or 0,
			stickyTop = Padding and Padding.stickyTop or 0
		}),
		sticky = if p1 then p1.sticky == true else false,
		endReachedThreshold = if p1 then p1.endReachedThreshold else nil,
		pullToRefresh = if p1 then p1.pullToRefresh == true else false
	})
end