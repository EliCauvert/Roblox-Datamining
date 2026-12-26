-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("AppChat").Parent.React)

return function(p1)
	-- upvalues: ReactModule (copy)
	return ReactModule.createElement("UIListLayout", {
		HorizontalAlignment = p1.HorizontalAlignment,
		FillDirection = p1.FillDirection,
		VerticalAlignment = p1.VerticalAlignment,
		SortOrder = Enum.SortOrder.LayoutOrder
	})
end