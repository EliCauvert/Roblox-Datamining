-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("GenericAbuseReporting").Parent.React)

return function(p1)
	-- upvalues: ReactModule (copy)
	return ReactModule.createElement("UIListLayout", {
		FillDirection = p1.FillDirection,
		HorizontalAlignment = p1.HorizontalAlignment,
		Padding = p1.Padding,
		SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = p1.VerticalAlignment,
		ref = p1.Ref
	})
end