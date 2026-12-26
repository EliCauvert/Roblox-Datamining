-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.SduiCompat)
local Badge = FoundationModule.Badge
local FFlagSduiBadgeShape = require(Parent.SharedFlags).FFlagSduiBadgeShape

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), Badge (copy), FFlagSduiBadgeShape (copy)
	return ReactModule.createElement(Badge, {
		text = p1.text,
		icon = p1.icon,
		variant = p1.variant,
		shape = if FFlagSduiBadgeShape then p1.shape else nil,
		testId = p1.testId,
		onAbsoluteSizeChanged = p1.onAbsoluteSizeChanged,
		onAbsolutePositionChanged = p1.onAbsolutePositionChanged,
		AnchorPoint = p1.anchorPoint,
		LayoutOrder = p1.layoutOrder,
		Position = p1.position,
		Visible = p1.visible,
		ZIndex = p1.zIndex
	})
end)