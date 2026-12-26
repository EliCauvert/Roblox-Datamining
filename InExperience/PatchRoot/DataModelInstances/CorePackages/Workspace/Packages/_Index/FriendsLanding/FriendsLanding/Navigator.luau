-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local DependenciesModule = require(FriendsLanding.dependencies)
local RoactNavigation = DependenciesModule.RoactNavigation

return (RoactNavigation.createRobloxStackNavigator({
	{
		ModalStackNavigator = {
			screen = require(FriendsLanding.Navigator.ModalStackNavigator),
			navigationOptions = { transparent = true, absorbInputSelectable = false }
		}
	},
	{
		[require(FriendsLanding.EnumScreens).GenericToast] = {
			screen = DependenciesModule.SocialLibraries.Components.ToastScreen,
			navigationOptions = {
				overlayEnabled = true,
				overlayTransparency = 1,
				absorbInput = false
			}
		}
	}
}, { mode = RoactNavigation.StackPresentationStyle.Overlay }))