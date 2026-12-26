-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script:FindFirstAncestor("Moments").Components.Feed.FeedTypes)

return function(Tbl, p1)
	local p2 = p1 or {}
	local Copy = table.clone(Tbl)
	
	return {
		fetchAsync = function(_)
			-- upvalues: Copy (copy)
			return { nextCursor = nil, items = table.clone(Copy) }
		end,
		id = p2.id or "snapshot",
		recommendationSource = p2.recommendationSource
	}
end