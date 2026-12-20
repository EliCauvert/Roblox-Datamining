return function(p1: number, p2: number, p3: number, p4, p5: number): boolean
	return p3 > 0 and p2 > 0 and (if p5 == nil then p3 else math.min(p3, p5)) - (p1 + p2) <= (p4 or 0)
end