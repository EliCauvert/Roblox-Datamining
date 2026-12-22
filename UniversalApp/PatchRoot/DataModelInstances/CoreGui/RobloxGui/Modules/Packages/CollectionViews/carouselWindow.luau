return table.freeze({
	isWindowed = function(p1, p2, p3, p4: number): boolean
		return p1 ~= -1 and (p2 and p4 * 2 < p3)
	end,
	getRenderCount = function(p1: number, p2, p3): number
		return if p2 == 0 then 0 else math.min(p2 + (p3 or 6), p1)
	end,
	getWindowStart = function(p1, p2, p3): number
		local v1 = p2 + p3
		
		return if v1 > 0 then math.max(1, (math.floor(p1 / v1))) else 1
	end
})