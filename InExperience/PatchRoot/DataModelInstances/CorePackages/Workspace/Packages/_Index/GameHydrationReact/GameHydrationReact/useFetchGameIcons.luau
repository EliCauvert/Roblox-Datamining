-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GameHydrationReact = script:FindFirstAncestor("GameHydrationReact")
local _ = require(GameHydrationReact.Parent.DataHydration)
local UseGameIconsForSizeModule = require(GameHydrationReact.useGameIconsForSize)

return function(p1, p2)
	-- upvalues: UseGameIconsForSizeModule (copy)
	return UseGameIconsForSizeModule(p1, p2, true)
end