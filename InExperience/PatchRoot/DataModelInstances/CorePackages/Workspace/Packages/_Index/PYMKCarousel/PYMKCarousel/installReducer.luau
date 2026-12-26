-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local DependenciesModule = require(PYMKCarousel.dependencies)
local Rodux = DependenciesModule.Rodux
local RoduxNetworking = DependenciesModule.RoduxNetworking
local RoduxAnalyticsModule = require(script.RoduxAnalytics)
local UsersModule = require(script.Users)
local FriendsModule = require(script.Friends)
local _ = require(PYMKCarousel.Common.OmniTypes)

return function(p1)
	-- upvalues: Rodux (copy), UsersModule (copy), FriendsModule (copy), RoduxNetworking (copy), RoduxAnalyticsModule (copy)
	return if p1.contentType and p1.treatmentType then Rodux.combineReducers({
		Users = UsersModule(p1),
		Friends = FriendsModule(p1),
		NetworkStatus = RoduxNetworking.installReducer(),
		Analytics = RoduxAnalyticsModule(p1)
	}) else nil
end