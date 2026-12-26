-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local HardBreakElement = require(InlineRichText.Parent.InlineLayout).Components.InlineLayoutElements.HardBreakElement
local _ = require(InlineRichText.Types)

return function(_, _)
	-- upvalues: HardBreakElement (copy)
	return { HardBreakElement }
end