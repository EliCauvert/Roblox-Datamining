-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GameFilters = script:FindFirstAncestor("GameFilters")
local SetGameFiltersModule = require(GameFilters.DataStore.SetGameFilters)
local Parent = GameFilters.Parent
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.DiscoveryTypes)

return {
	key = "GameFiltersKey",
	reducer = function(p1, p2)
		-- upvalues: SetGameFiltersModule (copy), CryoModule (copy)
		local p3 = p1 or {}
		
		if p2.type == SetGameFiltersModule.name then
			p3 = CryoModule.Dictionary.join(p3, {
				[p2.groupId] = {
					allFilters = p2.filters,
					updatedTimestamp = p2.updatedTimestamp
				}
			})
		end
		return p3
	end
}