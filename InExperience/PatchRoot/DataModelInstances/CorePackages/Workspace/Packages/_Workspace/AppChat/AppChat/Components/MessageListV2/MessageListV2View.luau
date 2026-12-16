local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ViewRecyclerModule = require(Parent.ViewRecycler)
local ConversationMessageSkeletonListModule = require(AppChat.Components.ChatConversation.ConversationMessageSkeletonList)
local MessageListContextModule = require(script.Parent.MessageListContext)

local function _()
	-- upvalues: ReactModule (copy), ConversationMessageSkeletonListModule (copy)
	return ReactModule.createElement(ConversationMessageSkeletonListModule, { size = UDim2.fromScale(1, 1) })
end

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), MessageListContextModule (copy), ConversationMessageSkeletonListModule (copy), FoundationModule (copy), ViewRecyclerModule (copy)
	return ReactModule.createElement(MessageListContextModule.Provider, { value = p1.contextValue }, {
		Content = if p1.isLoading then ReactModule.createElement(ConversationMessageSkeletonListModule, { size = UDim2.fromScale(1, 1) }) else ReactModule.createElement(FoundationModule.View, { Size = UDim2.fromScale(1, 1) }, {
			List = ReactModule.createElement(ViewRecyclerModule.VirtualList, p1.listProps),
			Loading = if p1.isListVisible then nil else ReactModule.createElement(ConversationMessageSkeletonListModule, { size = UDim2.fromScale(1, 1) })
		})
	})
end)