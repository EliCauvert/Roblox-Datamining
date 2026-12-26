-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AppPageShell = script:FindFirstAncestor("AppPageShell")
local AppCompositionModule = require(AppPageShell.Parent.AppComposition)
local _ = require(AppPageShell.PageTypes)
local CompositionTags = AppCompositionModule.CompositionTags
local Frozen = table.freeze({})

return function(p1)
	-- upvalues: Frozen (copy), CompositionTags (copy)
	return if p1 and p1.enabled == false then Frozen else {
		root = `{CompositionTags.ContentRegion.Root} {p1 and p1.layout or CompositionTags.Layout.Discovery}`,
		body = CompositionTags.ContentRegion.Body,
		header = CompositionTags.ContentRegion.Header
	}
end