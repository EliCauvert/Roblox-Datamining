-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local RoactNavigationModule = require(AppChat.Parent.RoactNavigation)
local EnumScreensModule = require(AppChat.EnumScreens)

return function(p1, ConversationId, ExtraParams)
	-- upvalues: EnumScreensModule (copy), RoactNavigationModule (copy)
	p1.navigate(EnumScreensModule.ChatLanding, nil, RoactNavigationModule.StackActions.reset({
		index = 2,
		actions = {
			RoactNavigationModule.Actions.navigate({
				routeName = EnumScreensModule.ChatConversation,
				params = { conversationId = ConversationId }
			}),
			RoactNavigationModule.Actions.navigate({
				routeName = EnumScreensModule.SquadLobby,
				params = {
					conversationId = ConversationId,
					extraParams = ExtraParams
				}
			})
		}
	}))
end