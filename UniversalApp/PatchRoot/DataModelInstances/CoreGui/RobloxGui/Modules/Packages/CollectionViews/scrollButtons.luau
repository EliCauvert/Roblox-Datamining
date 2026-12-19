return table.freeze({
	shouldShow = function(p1, p2, p3)
		return if p2 then if p3 == nil then p1 else p3 else false
	end,
	getMaxIndex = function(p1, p2): number
		return (math.max(0, p1 - p2))
	end,
	clampIndex = function(p1: number, p2, p3): number
		return (math.max(0, (math.min(math.max(0, p2 - p3), p1))))
	end
})