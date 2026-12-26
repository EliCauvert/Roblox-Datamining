-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")

return table.freeze({
	IdentityKind = require(ViewRecycler.Core.Enums.IdentityKind),
	ITEM_PLACEMENT_KEYS = table.freeze({
		"mainAxisOffset",
		"mainAxisLength",
		"mainAxisEndLimit",
		"zIndex"
	}),
	PinnedPosition = require(ViewRecycler.Core.Enums.PinnedPosition)
})