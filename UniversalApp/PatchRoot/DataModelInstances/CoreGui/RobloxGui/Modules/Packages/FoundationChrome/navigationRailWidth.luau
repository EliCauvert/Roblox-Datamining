local WholePixelsModule = require(script:FindFirstAncestor("FoundationChrome").Parent.LayoutCore.wholePixels)

return function(p1, p2)
	-- upvalues: WholePixelsModule (copy)
	return if p2 then WholePixelsModule(p1.Size.Size_100 * 64) else WholePixelsModule(p1.Size.Size_1800)
end