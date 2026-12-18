local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local BuilderIconsModule = require(Parent.BuilderIcons)
local PeekView = require(Parent.PeekView).PeekView
local PeekViewState = require(Parent.PeekView).PeekViewState
local UseStyleFunction = require(Parent.UIBlox).Core.Style.useStyle
local ChatConversationContainerModule = require(AppChat.Components.ChatConversation.ChatConversationContainer)
local OverlayNavigationModule = require(AppChat.Components.ChatConversationOverlay.overlayNavigation)

return function(p1)
	-- upvalues: UseStyleFunction (copy), ReactModule (copy), ChatConversationContainerModule (copy), OverlayNavigationModule (copy), FoundationModule (copy), PeekView (copy), PeekViewState (copy), BuilderIconsModule (copy)
	return ReactModule.createElement(FoundationModule.View, {
		tag = "position-top-right anchor-top-right",
		testId = "chat-conversation-peek-view-container",
		Size = UDim2.new(0, p1.width, 1, -p1.keyboardInset)
	}, {
		PeekView = ReactModule.createElement(PeekView, {
			hasScrim = true,
			mountAnimation = true,
			peekHeaderClose = true,
			showDraggerInClosedState = false,
			isScrollingEnabled = false,
			fullViewContentHeight = UDim.new(0, p1.contentHeight),
			style = UseStyleFunction(),
			stateOnMount = PeekViewState.Full,
			viewStateChanged = p1.onViewStateChanged,
			peekViewState = p1.peekViewState
		}, {
			Content = ReactModule.createElement(FoundationModule.View, {
				tag = "col",
				testId = "chat-conversation-peek-view",
				Size = UDim2.new(1, 0, 0, p1.contentHeight - 25)
			}, {
				Header = ReactModule.createElement(FoundationModule.View, {
					tag = "row align-y-center gap-medium size-full-0 auto-y padding-medium",
					LayoutOrder = 1
				}, {
					Title = ReactModule.createElement(FoundationModule.Text, {
						tag = "grow auto-y text-heading-small text-truncate-end content-emphasis",
						LayoutOrder = 1,
						Text = p1.title or ""
					}),
					OpenInChatTabButton = if p1.conversationId then ReactModule.createElement(FoundationModule.IconButton, {
						isCircular = true,
						testId = "chat-conversation-peek-view-open-in-chat-tab",
						LayoutOrder = 2,
						icon = FoundationModule.Enums.IconName.ArrowUpRightFromSquare,
						variant = FoundationModule.Enums.ButtonVariant.Utility,
						size = FoundationModule.Enums.InputSize.Medium,
						onActivated = p1.onOpenInChatTab
					}) else nil,
					CloseButton = ReactModule.createElement(FoundationModule.IconButton, {
						isCircular = true,
						testId = "chat-conversation-peek-view-close",
						LayoutOrder = 3,
						icon = BuilderIconsModule.Icon.X,
						variant = FoundationModule.Enums.ButtonVariant.Utility,
						size = FoundationModule.Enums.InputSize.Medium,
						onActivated = p1.onClose
					})
				}),
				Conversation = ReactModule.createElement(FoundationModule.View, { tag = "grow size-full-0 clip", LayoutOrder = 2 }, {
					Conversation = if p1.conversationId then ReactModule.createElement(ChatConversationContainerModule, {
						shouldOffsetForKeyboard = false,
						conversationId = p1.conversationId,
						updateConversationTitle = p1.updateConversationTitle,
						openViewProfile = p1.openViewProfile,
						navigateBack = p1.onClose,
						navigation = OverlayNavigationModule
					}) else ReactModule.createElement(FoundationModule.Text, {
						tag = "size-full text-body-medium text-align-x-center text-align-y-center content-muted",
						Text = if p1.hasError then "!" else "..."
					})
				})
			})
		})
	})
end