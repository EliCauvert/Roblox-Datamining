-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local TextModule = require(Foundation.Components.Text)
local ViewModule = require(Foundation.Components.View)
local _ = require(Foundation.Enums.PaginationSize)
local PaginationUtilsModule = require(script.Parent.Parent.paginationUtils)

return ReactModule.memo(function(Frame)
	-- upvalues: ReactModule (copy), ViewModule (copy), PaginationUtilsModule (copy), TextModule (copy)
	return ReactModule.createElement(ViewModule, {
		LayoutOrder = Frame.LayoutOrder,
		tag = PaginationUtilsModule.getCircularSlotTag(Frame.slotSize),
		testId = Frame.testId
	}, {
		Text = ReactModule.createElement(TextModule, {
			Text = "...",
			LayoutOrder = 1,
			tag = PaginationUtilsModule.getPageLabelTag(Frame.slotSize)
		})
	})
end)