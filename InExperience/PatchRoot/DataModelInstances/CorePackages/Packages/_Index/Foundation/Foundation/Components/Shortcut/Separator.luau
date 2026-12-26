-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local TextModule = require(Foundation.Components.Text)
local ShortcutSeparatorModule = require(Foundation.Enums.ShortcutSeparator)
local _ = require(script.Parent.useShortcutVariants)
local Map = {
	[ShortcutSeparatorModule.Or] = "/",
	[ShortcutSeparatorModule.More] = "…"
}

return function(Frame)
	-- upvalues: ReactModule (copy), TextModule (copy), Map (copy)
	return ReactModule.createElement(TextModule, {
		Text = Map[Frame.separator],
		tag = Frame.variantProps.separator.tag,
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId
	})
end