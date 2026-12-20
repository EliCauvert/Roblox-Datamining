return function(p1: number, p2, p3): number
	return if p2 == nil then p1 else math.min(p1, p2 * p3)
end