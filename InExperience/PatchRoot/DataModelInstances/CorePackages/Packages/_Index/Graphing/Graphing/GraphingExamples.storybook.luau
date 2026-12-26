-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent

return {
	name = "Graphing Examples",
	storyRoots = { Graphing.Stories },
	roact = require(Parent.React),
	reactRoblox = require(Parent.ReactRoblox)
}