local ComputeStickyOffsetModule = require(script.Parent.computeStickyOffset)

return function(p1, MaxValue: number, p2): number
	-- upvalues: ComputeStickyOffsetModule (copy)
	return (math.clamp(0 - ComputeStickyOffsetModule(p1, p2), 0, MaxValue))
end