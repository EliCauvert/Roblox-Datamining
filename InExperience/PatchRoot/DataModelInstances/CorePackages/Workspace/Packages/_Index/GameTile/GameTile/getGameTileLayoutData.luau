-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script:FindFirstAncestor("GameTile").GameTileTypes)
local T = {}

return function(p1, p2)
	-- upvalues: T (copy)
	return if p1 and p1.layoutDataBySort and p2 and p2 ~= "" and p1.layoutDataBySort[p2] then p1.layoutDataBySort[p2] elseif p1 and p1.defaultLayoutData then p1.defaultLayoutData else T
end