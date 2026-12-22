local WholePixelsModule = require(script:FindFirstAncestor("UserInfoHeaderWidget").Parent.LayoutCore.wholePixels)

return function(p1)
	-- upvalues: WholePixelsModule (copy)
	local Scale = p1.Config.UI.Scale
	
	return WholePixelsModule((math.max(240, 288 / (if Scale == 0 then 1 else Scale))))
end