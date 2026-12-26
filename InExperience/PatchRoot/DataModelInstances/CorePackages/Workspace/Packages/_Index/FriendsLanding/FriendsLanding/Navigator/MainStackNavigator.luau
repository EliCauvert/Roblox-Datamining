-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local _ = FriendsLanding.Parent
local DependenciesModule = require(FriendsLanding.dependencies)
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local RoactNavigation = DependenciesModule.RoactNavigation
local FriendsLandingScreenModule = require(FriendsLanding.Components.FriendsLandingScreen)
local NavigationOptionsModule = require(FriendsLanding.Components.FriendsLandingScreen.NavigationOptions)

return (RoactNavigation.createRobloxStackNavigator({
	{
		[require(FriendsLanding.EnumScreens).FriendsLanding] = {
			screen = FriendsLandingScreenModule,
			navigationOptions = NavigationOptionsModule
		}
	}
}, {
	transitionConfig = function()
		-- upvalues: UserGameSettings (copy), RoactNavigation (copy)
		return if UserGameSettings.ReducedMotion then RoactNavigation.StackViewTransitionConfigs.FadeInPlace else RoactNavigation.StackViewTransitionConfigs.SlideFromRight
	end
}))