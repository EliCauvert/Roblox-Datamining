local TextWidthModule = require(script:FindFirstAncestor("FoundationChrome").Parent.LayoutCore.textWidth)

return function(p1, p2)
	-- upvalues: TextWidthModule (copy)
	return TextWidthModule(p1, p2, 1e999)
end