-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local RoactNavigationModule = require(AppChat.Parent.RoactNavigation)
local EnumScreensModule = require(AppChat.EnumScreens)

return function(p1, ConversationId, ExtraParams)
	-- upvalues: RoactNavigationModule (copy), EnumScreensModule (copy)
	p1.reset({
		RoactNavigationModule.Actions.navigate({ routeName = EnumScreensModule.ChatLanding }),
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
	}, 3)
end