local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ChatCardEmphasisModule = require(script.Parent.ChatCardEmphasis)
local ChatComposerViewModule = require(script.Parent.ChatComposerView)
local ChatCoreModule = require(BuildUI.ChatCore)
local ChatDensityContextModule = require(script.Parent.ChatDensityContext)
local ChatMessageListModule = require(script.Parent.ChatMessageList)
local _ = require(script.Parent.types)
local StopAssistantResponseDialogModule = require(script.Parent.StopAssistantResponseDialog)
local View = FoundationModule.View
local config = {
	onAnswerSelectedByToolCallId = {},
	onAnswerConfirmedByToolCallId = {},
	onPlanAcceptedByToolCallId = {}
}

local function ChatPanelView(Frame)
	-- upvalues: ReactModule (copy), ChatCoreModule (copy), ChatComposerViewModule (copy), ChatCardEmphasisModule (copy), View (copy), ChatMessageListModule (copy), config (copy), StopAssistantResponseDialogModule (copy), ChatDensityContextModule (copy)
	local Session = Frame.session
	local Renderers = Frame.renderers or {}
	local IsConfirmOnStop = Frame.confirmOnStop ~= false
	local IsUseAnswerForm = Frame.useAnswerForm ~= false
	local AnswerForm = if IsUseAnswerForm then Session.answerForm else nil
	local HasAnswerForm = AnswerForm ~= nil
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: Session (copy), UseStateResult (copy), UseStateResult2 (copy)
		if not Session.canStopAssistantResponse and UseStateResult then
			UseStateResult2(false)
		end
	end, { Session.canStopAssistantResponse, UseStateResult })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: Session (copy), IsConfirmOnStop (copy), UseStateResult2 (copy)
		if not Session.canStopAssistantResponse then return end
		if IsConfirmOnStop then
			UseStateResult2(true)
			
			return
		else
			Session.stopAssistantResponse()
		end
	end, {
		Session.canStopAssistantResponse,
		Session.stopAssistantResponse,
		IsConfirmOnStop
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), Session (copy)
		UseStateResult2(false)
		Session.stopAssistantResponse()
	end, { Session.stopAssistantResponse })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	local FocusResourceAttachmentByUriFunction = Session.focusResourceAttachmentByUri
	local config1 = {
		LayoutOrder = 4,
		composerText = Session.composerText,
		composerErrorText = Session.composerErrorText,
		onComposerChanged = Session.setComposerText,
		onTextPasted = Session.addComposerPastedText,
		resourceAttachments = Session.composerResourceAttachments,
		onRemoveResourceAttachment = Session.removeComposerResourceAttachmentAtIndex,
		onActivateResourceAttachment = ReactModule.useMemo(function()
			-- upvalues: Frame (copy), FocusResourceAttachmentByUriFunction (copy), Session (copy), ChatCoreModule (upval)
			return if Frame.onActivateResourceAttachment == nil then if FocusResourceAttachmentByUriFunction == nil then nil else function(p1)
				-- upvalues: Session (upval), FocusResourceAttachmentByUriFunction (upval), ChatCoreModule (upval)
				local ComposerResourceAttachment = Session.composerResourceAttachments[p1]
				
				if ComposerResourceAttachment ~= nil then
					FocusResourceAttachmentByUriFunction(ChatCoreModule.chatTypes.getResourceAttachmentUri(ComposerResourceAttachment))
				end
			end else Frame.onActivateResourceAttachment
		end, {
			Frame.onActivateResourceAttachment,
			FocusResourceAttachmentByUriFunction,
			Session.composerResourceAttachments
		}),
		ambientResourceAttachments = Session.ambientResourceAttachments,
		onDismissAmbientResourceAttachment = Session.dismissAmbientResourceAttachmentByUri,
		onActivateAmbientResourceAttachment = FocusResourceAttachmentByUriFunction,
		images = Session.composerImages,
		onRemoveImage = Session.removeComposerImageAtIndex,
		onRetryImage = Session.retryComposerImage,
		hasSendableAttachments = Session.hasSendableAttachments,
		attachmentMenuItems = Session.attachmentMenuItems,
		modelPicker = if Frame.showModelPicker == false then nil else Session.modelPicker,
		density = Frame.density,
		layout = Frame.composerLayout,
		isSingleLine = Frame.isSingleLineComposer,
		minLines = Frame.composerMinLines,
		maxLines = Frame.composerMaxLines,
		placeholder = Frame.placeholder,
		textBoxRef = Session.textBoxRef,
		isAssistantResponding = Session.isAssistantResponding,
		canStopAssistantResponse = Session.canStopAssistantResponse,
		canSendWhileResponding = Session.canSendWhileResponding,
		allowsTypingWhileResponding = Frame.allowsTypingWhileResponding,
		isSendBlocked = Session.isComposerSendBlocked,
		isReadOnly = Frame.isReadOnly,
		onSend = Session.sendMessage,
		onStop = UseResult,
		headerAccessory = if Renderers.renderComposerHeader == nil then nil else Renderers.renderComposerHeader(),
		leadingAccessory = if Renderers.renderComposerLeading == nil then nil else Renderers.renderComposerLeading(),
		trailingAccessory = if Renderers.renderComposerTrailing == nil then nil else Renderers.renderComposerTrailing()
	}
	local RenderPanelHeaderResult = if Renderers.renderPanelHeader == nil then nil else Renderers.renderPanelHeader()
	local RenderAboveComposerResult = if Renderers.renderAboveComposer == nil then nil else Renderers.renderAboveComposer()
	local RenderBelowComposerResult = if HasAnswerForm or Renderers.renderBelowComposer == nil then nil else Renderers.renderBelowComposer()
	local Element = ReactModule.createElement(ChatCardEmphasisModule.ChatCardEmphasisProvider, nil, ReactModule.createElement(View, {
		tag = "col size-full fill bg-surface-0",
		testId = "ChatUI.Panel",
		LayoutOrder = Frame.LayoutOrder
	}, {
		PanelHeader = if RenderPanelHeaderResult == nil then nil else ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "size-full-0 auto-y",
			testId = "ChatUI.Panel.Header"
		}, { Content = RenderPanelHeaderResult }),
		Messages = ReactModule.createElement(ChatMessageListModule, {
			LayoutOrder = 2,
			messages = Session.messages,
			clockBinding = Session.clockBinding,
			anchorScrollToInstance = Session.anchorScrollToInstance,
			localToolActions = if Frame.isReadOnly == true then config else Session.localToolActions,
			answerForm = AnswerForm,
			onSubmitAnswerText = Session.submitAnswerText,
			onStop = UseResult,
			answerFormErrorText = Session.composerErrorText,
			formatAnswerFormProgress = Renderers.formatAnswerFormProgress,
			isReadOnly = Frame.isReadOnly,
			isHistoryLoading = Session.isHistoryLoading,
			isEmptyStateUnpadded = Frame.isEmptyStateUnpadded,
			isEmptyStateBottomAligned = Frame.isEmptyStateBottomAligned,
			showScrollToBottom = Frame.showScrollToBottom,
			scrollingFrameRef = Session.setScrollingFrame,
			renderMarkdown = Renderers.renderMarkdown,
			renderEmptyState = Renderers.renderEmptyState,
			renderTurnFooter = Renderers.renderTurnFooter,
			renderCustomSegment = Renderers.renderCustomSegment,
			renderDevProductCard = Renderers.renderDevProductCard,
			renderMessageListItemAddon = Renderers.renderMessageListItemAddon,
			renderMessageListFooter = Renderers.renderMessageListFooter,
			onTurnFeedback = Frame.onTurnFeedback
		}),
		AboveComposer = if RenderAboveComposerResult == nil then nil else ReactModule.createElement(View, {
			LayoutOrder = 3,
			tag = "size-full-0 auto-y",
			testId = "ChatUI.Panel.AboveComposer"
		}, { Content = RenderAboveComposerResult }),
		Composer = if HasAnswerForm then nil elseif Renderers.renderComposer == nil then ReactModule.createElement(ChatComposerViewModule, config1) else Renderers.renderComposer(config1),
		BelowComposer = if RenderBelowComposerResult == nil then nil else ReactModule.createElement(View, {
			LayoutOrder = 5,
			tag = "size-full-0 auto-y",
			testId = "ChatUI.Panel.BelowComposer"
		}, { Content = RenderBelowComposerResult }),
		StopConfirmationDialog = if UseStateResult then ReactModule.createElement(StopAssistantResponseDialogModule, { onCancel = UseResult2, onConfirm = UseResult1 }) else nil
	}))
	
	return if Frame.density == nil then Element else ReactModule.createElement(ChatDensityContextModule.ChatDensityContext.Provider, { value = Frame.density }, Element)
end

return {
	ChatPanel = function(Frame)
		-- upvalues: ChatCoreModule (copy), ReactModule (copy), ChatPanelView (copy)
		local UseChatSessionResult = ChatCoreModule.useChatSession({
			sessionId = Frame.sessionId,
			universeId = Frame.universeId,
			placeId = Frame.placeId,
			chatOpenId = Frame.chatOpenId,
			manageChatOpenTelemetry = Frame.manageChatOpenTelemetry,
			hydrateHistoryWhen = Frame.hydrateHistoryWhen,
			sendMessageWhen = Frame.sendMessageWhen,
			autoFocusComposer = Frame.autoFocusComposer,
			focusComposerWhen = Frame.focusComposerWhen,
			preserveScrollBottomOnResize = Frame.preserveScrollBottomOnResize,
			onSessionDiscovered = Frame.onSessionDiscovered,
			onPromptFailure = Frame.onPromptFailure
		})
		ReactModule.useEffect(function()
			-- upvalues: Frame (copy), UseChatSessionResult (copy)
			if Frame.onSessionState ~= nil then
				Frame.onSessionState(UseChatSessionResult)
			end
		end, { Frame.onSessionState, UseChatSessionResult })
		
		return ReactModule.createElement(ChatPanelView, {
			session = UseChatSessionResult,
			renderers = Frame.renderers,
			placeholder = Frame.placeholder,
			isReadOnly = Frame.isReadOnly,
			confirmOnStop = Frame.confirmOnStop,
			useAnswerForm = Frame.useAnswerForm,
			isEmptyStateUnpadded = Frame.isEmptyStateUnpadded,
			isEmptyStateBottomAligned = Frame.isEmptyStateBottomAligned,
			showScrollToBottom = Frame.showScrollToBottom,
			allowsTypingWhileResponding = Frame.allowsTypingWhileResponding,
			showModelPicker = Frame.showModelPicker,
			density = Frame.density,
			composerLayout = Frame.composerLayout,
			isSingleLineComposer = Frame.isSingleLineComposer,
			composerMinLines = Frame.composerMinLines,
			composerMaxLines = Frame.composerMaxLines,
			onActivateResourceAttachment = Frame.onActivateResourceAttachment,
			onTurnFeedback = Frame.onTurnFeedback,
			LayoutOrder = Frame.LayoutOrder
		})
	end,
	ChatPanelView = ChatPanelView
}