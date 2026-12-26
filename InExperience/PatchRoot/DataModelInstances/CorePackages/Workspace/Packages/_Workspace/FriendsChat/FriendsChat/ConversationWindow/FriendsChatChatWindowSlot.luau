-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactModule = require(script:FindFirstAncestor("FriendsChat").Parent.React)
local FriendsChatMessageListModule = require(script.Parent.FriendsChatMessageList)
local _ = require(script.Parent.useConversationHeaderFadeLayout)
local UseConversationMessagePoolModule = require(script.Parent.useConversationMessagePool)

return function(p1)
	-- upvalues: UseConversationMessagePoolModule (copy), ReactModule (copy), FriendsChatMessageListModule (copy)
	local FadeLayout = p1.fadeLayout
	
	return ReactModule.createElement(FriendsChatMessageListModule, {
		layoutOrder = p1.layoutOrder,
		conversationId = p1.conversationId,
		scrollViewChildrenSignal = UseConversationMessagePoolModule({
			conversationId = p1.conversationId,
			shouldReadMessages = p1.hasConversationId,
			chatWindowSettings = p1.hostChatWindowSettings,
			textTransparency = p1.textTransparency,
			isSpatialUIEnabled = p1.isSpatialUIEnabled
		}),
		contentTopPadding = FadeLayout.contentTopPadding,
		messageFadeSequence = FadeLayout.messageFadeSequence,
		onCanvasPositionChanged = FadeLayout.onMessageCanvasPositionChanged,
		onViewportAbsoluteSizeChanged = FadeLayout.onMessageViewportAbsoluteSizeChanged,
		chatWindowSettings = p1.chatWindowSettings,
		transparencyValue = p1.transparencyValue,
		textTransparency = p1.textTransparency,
		isSpatialUIEnabled = p1.isSpatialUIEnabled,
		isChannelBarVisible = p1.isChannelBarVisible,
		scrollToTopOnReset = p1.shouldOpenToOsaSystemMessage,
		onHovered = p1.onHovered,
		onUnhovered = p1.onUnhovered,
		onAbsoluteSizeChanged = p1.onAbsoluteSizeChanged,
		onAbsolutePositionChanged = p1.onAbsolutePositionChanged
	})
end