-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")

return (require(AppChat.Parent.RoactNavigation).createRobloxSwitchNavigator({
	{
		[require(AppChat.EnumScreens).EmptyConversation] = {
			screen = require(AppChat.Components.ChatConversation.EmptyConversationScreen),
			navigationOptions = {
				backButtonEnabled = false,
				isRoot = true,
				tabBarVisible = true,
				headerText = { raw = "testing", shouldLocalize = false }
			}
		}
	},
	{
		ConversationStackNavigator = require(script.Parent.ConversationStackNavigatorConnector)
	}
}))