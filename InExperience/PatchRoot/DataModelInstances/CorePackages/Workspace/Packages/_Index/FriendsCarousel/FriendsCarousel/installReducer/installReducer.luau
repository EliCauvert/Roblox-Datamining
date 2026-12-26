-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local DependenciesModule = require(script:FindFirstAncestor("FriendsCarousel").dependencies)
local Rodux = DependenciesModule.Rodux
local RoduxNetworking = DependenciesModule.RoduxNetworking
local FriendsModule = require(script.Parent.Friends)

return function()
	-- upvalues: Rodux (copy), FriendsModule (copy), RoduxNetworking (copy)
	return Rodux.combineReducers({
		Friends = FriendsModule,
		NetworkStatus = RoduxNetworking.installReducer()
	})
end