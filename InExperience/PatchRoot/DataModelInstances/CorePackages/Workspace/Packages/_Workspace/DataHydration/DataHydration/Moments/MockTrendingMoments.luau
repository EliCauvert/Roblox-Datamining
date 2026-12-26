-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script:FindFirstAncestor("DataHydration").Parent.MomentsTypes)
local Module = {}

for _, Value in require(script.Parent.MomentFixtures).buildMomentFeedItems(1, 10) do
	table.insert(Module, Value.moment)
end
return Module