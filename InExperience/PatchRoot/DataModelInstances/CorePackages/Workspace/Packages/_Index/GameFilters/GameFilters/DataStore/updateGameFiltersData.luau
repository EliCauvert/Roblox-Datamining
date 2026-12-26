-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local GameFilters = script:FindFirstAncestor("GameFilters")
local _ = require(GameFilters.Parent.DiscoveryTypes)
local GameFilterModelModule = require(GameFilters.DataStore.GameFilterModel)
local SetGameFiltersModule = require(GameFilters.DataStore.SetGameFilters)

return function(p1, p2, List)
	-- upvalues: GameFilterModelModule (copy), SetGameFiltersModule (copy)
	if not List or #List == 0 then
		warn("Found no filters in this sort")
	end
	local FromExploreJsonDataResults = {}
	
	for _, Value in List do
		table.insert(FromExploreJsonDataResults, (GameFilterModelModule.fromExploreJsonData(Value)))
	end
	p1:dispatch(SetGameFiltersModule(p2, FromExploreJsonDataResults, (tick())))
end