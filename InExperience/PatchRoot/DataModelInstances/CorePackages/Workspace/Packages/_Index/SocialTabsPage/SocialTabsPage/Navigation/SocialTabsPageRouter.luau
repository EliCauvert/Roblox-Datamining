-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Module = {}

for _, Value in require(script:FindFirstAncestor("SocialTabsPage").Common.TabConfig).routeOrder do
	table.insert(Module, { [Value.id] = { getScreen = Value.getScreen } })
end
return Module