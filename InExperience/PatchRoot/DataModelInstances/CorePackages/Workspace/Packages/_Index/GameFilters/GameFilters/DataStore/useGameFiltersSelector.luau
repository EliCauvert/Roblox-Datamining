-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GameFilters = script:FindFirstAncestor("GameFilters")
local Parent = GameFilters.Parent
local _ = require(Parent.DiscoveryTypes)
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local GameFiltersReducerModule = require(GameFilters.DataStore.GameFiltersReducer)

return function(p1)
	-- upvalues: UseSelectorFunction (copy), GameFiltersReducerModule (copy)
	return (UseSelectorFunction(function(p2)
		-- upvalues: GameFiltersReducerModule (upval), p1 (copy)
		return p2.Personalization[GameFiltersReducerModule.key][p1]
	end))
end