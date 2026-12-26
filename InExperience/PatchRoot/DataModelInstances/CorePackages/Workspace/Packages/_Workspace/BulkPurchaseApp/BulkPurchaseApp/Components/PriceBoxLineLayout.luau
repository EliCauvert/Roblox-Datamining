-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("BulkPurchaseApp").Parent
local ReactModule = require(Parent.React)
local View = require(Parent.Foundation).View

return function(Frame)
	-- upvalues: ReactModule (copy), View (copy)
	return ReactModule.createElement(View, {
		tag = "row align-y-center gap-large size-full-0 auto-y",
		LayoutOrder = Frame.LayoutOrder
	}, {
		Start = ReactModule.createElement(View, { LayoutOrder = 1, tag = "fill auto-y" }, { Content = Frame.startSlot }),
		End = ReactModule.createElement(View, { LayoutOrder = 2, tag = "auto-xy" }, { Content = Frame.endSlot })
	})
end