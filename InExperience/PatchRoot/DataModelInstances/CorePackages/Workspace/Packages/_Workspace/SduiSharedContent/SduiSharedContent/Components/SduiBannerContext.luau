-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.SduiCompat)
local BannerContext = FoundationModule.BannerContext

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), BannerContext (copy)
	return ReactModule.createElement(BannerContext, {
		text = p1.text,
		variant = p1.variant,
		presentation = p1.presentation,
		icon = p1.icon,
		link = p1.link,
		onClose = p1.onClose,
		AnchorPoint = p1.anchorPoint,
		LayoutOrder = p1.layoutOrder,
		Position = p1.position,
		Visible = p1.visible,
		ZIndex = p1.zIndex,
		testId = p1.testId
	})
end)