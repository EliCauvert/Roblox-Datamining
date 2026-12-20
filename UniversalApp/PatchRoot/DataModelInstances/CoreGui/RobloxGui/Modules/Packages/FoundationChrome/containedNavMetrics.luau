local WholePixelsModule = require(script:FindFirstAncestor("FoundationChrome").Parent.LayoutCore.wholePixels)

return {
	navWidth = function(p1)
		-- upvalues: WholePixelsModule (copy)
		return WholePixelsModule(p1.Size.Size_1200)
	end,
	panelMargin = function(p1)
		-- upvalues: WholePixelsModule (copy)
		return WholePixelsModule(p1.Padding.Large)
	end,
	buttonHeight = function(p1)
		-- upvalues: WholePixelsModule (copy)
		return WholePixelsModule(p1.Size.Size_1000)
	end
}