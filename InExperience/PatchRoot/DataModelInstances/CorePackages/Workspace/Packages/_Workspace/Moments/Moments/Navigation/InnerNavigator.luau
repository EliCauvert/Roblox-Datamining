-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Moments = script:FindFirstAncestor("Moments")
local RoactNavigationModule = require(Moments.Parent.RoactNavigation)
local RoutesModule = require(Moments.Navigation.Routes)
local TrendingScreenModule = require(Moments.Components.TrendingScreen)
local MomentsFeed = RoutesModule.MomentsFeed

return (RoactNavigationModule.createRobloxSwitchNavigator({ { [MomentsFeed] = { screen = TrendingScreenModule } } }, {
	keepVisitedScreensMounted = true,
	initialRouteName = MomentsFeed,
	backBehavior = RoactNavigationModule.BackBehavior.History
}))