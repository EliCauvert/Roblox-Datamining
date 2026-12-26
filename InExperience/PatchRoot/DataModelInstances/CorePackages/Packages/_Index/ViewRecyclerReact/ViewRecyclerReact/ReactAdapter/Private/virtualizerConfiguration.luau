-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local _ = require(script:FindFirstAncestor("ViewRecyclerReact").Parent.ViewRecyclerRoblox)

local function toCorePinnedItem(PinnedEndItem) --[[ Line: 12 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FFlagViewRecyclerReact084 (copy)
	return if PinnedEndItem == nil then nil else {
		key = PinnedEndItem.key,
		value = PinnedEndItem.value,
		itemViewType = PinnedEndItem.itemType,
		estimatedLength = if FFlagViewRecyclerReact084 then PinnedEndItem.estimatedLength else nil
	}
end

return function(Tbl, p1)
	-- upvalues: FFlagViewRecyclerReact084 (copy), toCorePinnedItem (copy)
	local Copy = table.clone(Tbl)
	Copy.scrollingFrame = p1.scrollingFrame
	Copy.viewportOverlay = p1.viewportOverlay
	local PinnedStartItem = Tbl.pinnedStartItem
	Copy.pinnedStartItem = toCorePinnedItem(PinnedStartItem)
	local PinnedEndItem = Tbl.pinnedEndItem
	Copy.pinnedEndItem = toCorePinnedItem(PinnedEndItem)
	
	return Copy
end