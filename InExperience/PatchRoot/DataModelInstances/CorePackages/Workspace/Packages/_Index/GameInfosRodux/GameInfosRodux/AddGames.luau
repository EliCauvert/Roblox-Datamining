-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("GameInfosRodux").Parent
local MakeActionCreatorFunction = require(Parent.Rodux).makeActionCreator
local _ = require(Parent.DiscoveryTypes)

return MakeActionCreatorFunction(script.Name, function(Games)
	assert(type(Games) == "table", string.format("AddGames action expects games to be a table, was %s", (type(Games))))
	
	return { games = Games }
end)