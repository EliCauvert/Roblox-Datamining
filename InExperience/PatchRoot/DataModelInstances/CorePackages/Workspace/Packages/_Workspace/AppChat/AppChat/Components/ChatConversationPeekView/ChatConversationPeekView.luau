local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local PeekViewState = require(Parent.PeekView).PeekViewState
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseProfileCardWidthFunction = require(Parent.ProfilePlatformCommon).Hooks.useProfileCardWidth
local ChatConversationPeekViewViewModule = require(script.Parent.ChatConversationPeekViewView)
local UseKeyboardInsetFunction = require(AppChat.Components.ChatConversationOverlay.useKeyboardInset).useKeyboardInset
local ChatConversationProvidersModule = require(AppChat.Components.ChatConversationOverlay.ChatConversationProviders)
local UseChatConversationOverlayViewModelModule = require(AppChat.Components.ChatConversationOverlay.useChatConversationOverlayViewModel)

return function(p1)
	-- upvalues: UseDispatchFunction (copy), UseKeyboardInsetFunction (copy), UseProfileCardWidthFunction (copy), ReactModule (copy), PeekViewState (copy), UseChatConversationOverlayViewModelModule (copy), ChatConversationProvidersModule (copy), ChatConversationPeekViewViewModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseKeyboardInsetResult = UseKeyboardInsetFunction()
	local UseProfileCardWidthResult = UseProfileCardWidthFunction()
	local ScreenSize = UseKeyboardInsetResult.screenSize
	local UseStateResult, UseStateResult2 = ReactModule.useState(PeekViewState.Full)
	local CloseCentralOverlayThunkFunction = p1.closeCentralOverlayThunk
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseDispatchResult (copy), CloseCentralOverlayThunkFunction (copy)
		UseDispatchResult(CloseCentralOverlayThunkFunction())
	end, { UseDispatchResult, CloseCentralOverlayThunkFunction })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), PeekViewState (upval)
		UseStateResult2(PeekViewState.Closed)
	end, {})
	local UseResult2 = ReactModule.useCallback(function(Closed)
		-- upvalues: UseStateResult2 (copy), PeekViewState (upval), UseResult (copy)
		UseStateResult2(Closed)
		
		if Closed == PeekViewState.Closed or Closed == PeekViewState.Hidden then
			UseResult()
		end
	end, { UseResult })
	local UseChatConversationOverlayViewModelModuleResult = UseChatConversationOverlayViewModelModule({ userId = p1.userId, onClose = UseResult1 })
	
	return ReactModule.createElement(ChatConversationProvidersModule, nil, {
		View = ReactModule.createElement(ChatConversationPeekViewViewModule, {
			keyboardInset = UseKeyboardInsetResult.keyboardInset,
			width = UseProfileCardWidthResult,
			contentHeight = math.floor((math.max(200, (math.min(ScreenSize.Y * 0.6, ScreenSize.Y - UseKeyboardInsetResult.keyboardInset - 80))))),
			conversationId = UseChatConversationOverlayViewModelModuleResult.conversationId,
			hasError = UseChatConversationOverlayViewModelModuleResult.hasError,
			title = UseChatConversationOverlayViewModelModuleResult.title,
			updateConversationTitle = UseChatConversationOverlayViewModelModuleResult.updateConversationTitle,
			onOpenInChatTab = UseChatConversationOverlayViewModelModuleResult.onOpenInChatTab,
			onClose = UseResult1,
			openViewProfile = UseResult1,
			peekViewState = UseStateResult,
			onViewStateChanged = UseResult2
		})
	})
end