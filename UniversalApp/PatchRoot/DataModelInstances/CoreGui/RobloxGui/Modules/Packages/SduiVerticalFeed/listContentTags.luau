return table.freeze({
	stickyContentTagOf = function(p1)
		return p1.stickyContentTag or p1.defaultStickyContentTag
	end,
	impressionsTagOf = function(p1, p2, p3)
		return p1.impressionsTag or (p2 or p3)
	end
})