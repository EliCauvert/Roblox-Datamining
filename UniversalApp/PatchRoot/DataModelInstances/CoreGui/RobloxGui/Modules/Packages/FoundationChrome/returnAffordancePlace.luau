local WholePixelsModule = require(script:FindFirstAncestor("FoundationChrome").Parent.LayoutCore.wholePixels)

return function(p1)
	-- upvalues: WholePixelsModule (copy)
	return {
		inset = WholePixelsModule(p1.Padding.Medium),
		size = WholePixelsModule(p1.Size.Size_1000)
	}
end