local AssertFunction = require(script:FindFirstAncestor("CollectionLayout").Parent.ArgCheck.argCheck).assert

return function(p1: number, p2, p3: number, p4, p5): number
	-- upvalues: AssertFunction (copy)
	if p1 <= 0 then
		return 0
	else
		AssertFunction(p1 >= 1)
		
		return (math.max(1, (p4 - (p3 * 2 + p5.carouselPeek) - p2 * (p1 - 1)) / p1))
	end
end