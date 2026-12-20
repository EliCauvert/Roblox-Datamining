local CompositionTagsModule = require(script:FindFirstAncestor("PageRuntime").Parent.AppComposition.CompositionTags)
local Frozen = table.freeze({
	discovery = CompositionTagsModule.Layout.Discovery,
	detail = CompositionTagsModule.Layout.Detail
})
local Frozen1 = table.freeze({})

return function(p1)
	-- upvalues: Frozen1 (copy), CompositionTagsModule (copy), Frozen (copy)
	return if p1 == "none" then Frozen1 else table.freeze({
		root = `{CompositionTagsModule.ContentRegion.Root} {Frozen[p1]}`,
		body = CompositionTagsModule.ContentRegion.Body
	})
end