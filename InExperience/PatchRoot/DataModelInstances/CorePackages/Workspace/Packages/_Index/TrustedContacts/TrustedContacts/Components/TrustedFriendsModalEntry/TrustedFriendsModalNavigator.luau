-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local RoactNavigationModule = require(Parent.RoactNavigation)
local AppPage = require(Parent.RobloxAppEnums).AppPage

return (RoactNavigationModule.createRobloxStackNavigator({
	{
		[AppPage.TrustedFriendsUserModal] = {
			getScreen = function()
				-- upvalues: TrustedContacts (copy)
				return require(TrustedContacts.Components.TrustedContactsModal).Screen
			end,
			navigationOptions = {
				renderUnderlyingPage = true,
				disableBackButton = true,
				overlayEnabled = true
			}
		}
	},
	{
		[AppPage.TrustedFriendsVPCPrologue] = {
			getScreen = function()
				-- upvalues: TrustedContacts (copy)
				return require(TrustedContacts.Components.TrustedFriendsVPCPrologue).Screen
			end,
			navigationOptions = {
				renderUnderlyingPage = true,
				disableBackButton = true,
				overlayEnabled = true
			}
		}
	}
}, {
	keepVisitedScreensMounted = false,
	initialRouteName = AppPage.TrustedFriendsUserModal,
	backBehavior = RoactNavigationModule.BackBehavior.History
}))