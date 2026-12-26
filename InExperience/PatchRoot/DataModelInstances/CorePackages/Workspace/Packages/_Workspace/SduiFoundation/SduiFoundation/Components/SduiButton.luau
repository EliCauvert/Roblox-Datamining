-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.SduiCompat)
local FFlagLuaAppSduiGameTileFeedback = require(Parent.SharedFlags).FFlagLuaAppSduiGameTileFeedback

return function(p1)
	-- upvalues: ReactModule (copy), FoundationModule (copy), FFlagLuaAppSduiGameTileFeedback (copy)
	return ReactModule.createElement(FoundationModule.Button, {
		ref = if FFlagLuaAppSduiGameTileFeedback then p1.buttonRef else nil,
		AnchorPoint = p1.anchorPoint,
		LayoutOrder = p1.layoutOrder,
		Position = p1.position,
		Selectable = p1.selectable,
		Visible = p1.visible,
		ZIndex = p1.zIndex,
		cursor = p1.cursorType,
		fillBehavior = p1.fillBehavior,
		icon = p1.icon,
		inputDelay = p1.inputDelay,
		isDisabled = p1.isDisabled,
		isLoading = p1.isLoading,
		onActivated = p1.onActivated,
		size = p1.size,
		tag = p1.tag,
		testId = p1.testId,
		text = p1.text,
		variant = p1.variant,
		width = p1.width
	})
end