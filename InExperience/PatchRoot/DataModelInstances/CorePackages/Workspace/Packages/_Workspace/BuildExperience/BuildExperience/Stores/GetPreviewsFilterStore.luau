-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local SignalsModule = require(BuildExperience.Parent.Signals)
local CreateMyCreationsFilterStoreModule = require(BuildExperience.Stores.GetMyCreationsFilterStore.createMyCreationsFilterStore)
local GamesFilterModule = require(BuildExperience.Stores.GetMyCreationsFilterStore.GamesFilter)

return SignalsModule.createComputed(function()
	-- upvalues: CreateMyCreationsFilterStoreModule (copy), GamesFilterModule (copy)
	local MyCreationsFilterStoreModule = CreateMyCreationsFilterStoreModule()
	MyCreationsFilterStoreModule.setFilter({ games = GamesFilterModule.SharedGames })
	
	return MyCreationsFilterStoreModule
end)