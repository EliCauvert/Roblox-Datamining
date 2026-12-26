-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Enums.IconSize)
local _ = require(Foundation.Enums.InputSize)
local _ = require(Foundation.Components.Types)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local Link = { tag = "text-align-x-left" }
local Data = {
	container = { tag = "col size-full-0 auto-y" },
	content = { tag = "row align-y-top size-full-0 auto-y" },
	leading = { tag = "row align-y-top fill auto-y" },
	stack = { tag = "col fill auto-y" },
	message = Link,
	link = Link
}
local LinkContainer = { tag = "size-full-0 auto-y" }
local Map = {
	[false] = {
		message = { tag = "fill auto-y" },
		link = { tag = "auto-xy" },
		linkContainer = { tag = "auto-xy" }
	},
	[true] = {
		message = LinkContainer,
		link = { tag = LinkContainer.tag, padding = {} },
		linkContainer = LinkContainer
	}
}

return function(p1, p2, p3)
	-- upvalues: ComposeStyleVariantModule (copy), Data (copy), Map (copy)
	local Link = { tag = if p3 then "text-truncate-end" else "text-wrap" }
	local Content = { tag = p1.leading.gap }
	local Stack = { tag = p1.stack.gap }
	
	return (ComposeStyleVariantModule(Data, p1, if p2 then { content = Content, stack = Stack } else {
		content = { tag = p1.content.gap },
		leading = Content,
		stack = Stack
	}, Map[p2], { message = Link, link = Link }))
end