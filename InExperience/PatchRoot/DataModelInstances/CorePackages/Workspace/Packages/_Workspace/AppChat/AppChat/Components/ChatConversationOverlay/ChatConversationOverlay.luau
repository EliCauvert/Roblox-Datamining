local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local GetChatEntryConfigStoreFunction = require(Parent.SocialCommon).Stores.GetChatEntryConfigStore
local ChatConversationOverlayViewModule = require(script.Parent.ChatConversationOverlayView)
local ChatConversationProvidersModule = require(script.Parent.ChatConversationProviders)
local UseKeyboardInsetFunction = require(script.Parent.useKeyboardInset).useKeyboardInset
local UseTopInsetFunction = require(script.Parent.useTopInset).useTopInset
local UseChatConversationOverlayViewModelModule = require(script.Parent.useChatConversationOverlayViewModel)

return function(p1)
	-- upvalues: UseChatConversationOverlayViewModelModule (copy), UseKeyboardInsetFunction (copy), UseTopInsetFunction (copy), ReactModule (copy), SignalsReactModule (copy), GetChatEntryConfigStoreFunction (copy), ChatConversationOverlayViewModule (copy), ChatConversationProvidersModule (copy)
	local UseChatConversationOverlayViewModelModuleResult = UseChatConversationOverlayViewModelModule({ userId = p1.userId, onClose = p1.onClose })
	local UseKeyboardInsetResult = UseKeyboardInsetFunction()
	local UseTopInsetResult = UseTopInsetFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetChatEntryConfigStoreFunction().getAllowPinChat)
	local OnCollapseFunction = p1.onCollapse
	
	return ReactModule.createElement(ChatConversationProvidersModule, nil, (ReactModule.createElement(ChatConversationOverlayViewModule, {
		conversationId = UseChatConversationOverlayViewModelModuleResult.conversationId,
		hasError = UseChatConversationOverlayViewModelModuleResult.hasError,
		title = UseChatConversationOverlayViewModelModuleResult.title,
		updateConversationTitle = UseChatConversationOverlayViewModelModuleResult.updateConversationTitle,
		onClose = UseChatConversationOverlayViewModelModuleResult.onClose,
		onOpenInChatTab = UseChatConversationOverlayViewModelModuleResult.onOpenInChatTab,
		canCollapse = UseSignalStateResult,
		isCollapsed = UseSignalStateResult and p1.isCollapsed,
		collapsedPresentation = p1.collapsedPresentation or "bubble",
		stackIndex = p1.stackIndex,
		onCollapse = ReactModule.useCallback(function()
			-- upvalues: UseChatConversationOverlayViewModelModuleResult (copy), OnCollapseFunction (copy)
			UseChatConversationOverlayViewModelModuleResult.onDismissKeyboard()
			OnCollapseFunction()
		end, {
			UseChatConversationOverlayViewModelModuleResult.onDismissKeyboard,
			OnCollapseFunction
		}),
		onExpand = p1.onExpand,
		onDismissKeyboard = UseChatConversationOverlayViewModelModuleResult.onDismissKeyboard,
		displayOrder = p1.displayOrder,
		keyboardInset = UseKeyboardInsetResult.keyboardInset,
		screenSize = UseKeyboardInsetResult.screenSize,
		topInset = UseTopInsetResult,
		dragInputTarget = UseStateResult,
		onDragInputTarget = UseStateResult2,
		openViewProfile = p1.onClose
	})))
end