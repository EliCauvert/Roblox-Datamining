local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local AnswerFormModule = require(script.Parent.AnswerForm)
local AssistantTurnViewModule = require(script.Parent.AssistantTurnView)
local ChatCoreModule = require(BuildUI.ChatCore)
local ChatDensityContextModule = require(script.Parent.ChatDensityContext)
local ChatHistoryLoadingStateModule = require(script.Parent.ChatHistoryLoadingState)
local ChatHostModule = require(BuildUI.ChatHost)
local ChatScrollAnchorContextModule = require(script.Parent.ChatScrollAnchorContext)
local _ = require(BuildUI.ChatCore.chatTypes)
local _ = require(script.Parent.types)
local UserMessageBubbleModule = require(script.Parent.UserMessageBubble)
local IconButton = FoundationModule.IconButton
local ScrollView = FoundationModule.ScrollView
local Text = FoundationModule.Text
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize
local Visibility = FoundationModule.Enums.Visibility
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function areUserImagesEqual(Images, Images1): boolean
	local Images2 = Images or {}
	local Images1_1 = Images1 or {}
	
	if #Images2 ~= #Images1_1 then
		return false
	end
	for i, value in Images2 do
		local Image = Images1_1[i]
		
		if Image == nil or value.capture ~= Image.capture or value.previewContent ~= Image.previewContent or value.uri ~= Image.uri or value.uploadStatus ~= Image.uploadStatus then
			return false
		end
	end
	return true
end

local function areResourceAttachmentsEqual(ResourceAttachments, ResourceAttachments1): boolean
	-- upvalues: ChatCoreModule (copy)
	local ResourceAttachments2 = ResourceAttachments or {}
	local ResourceAttachments1_1 = ResourceAttachments1 or {}
	
	if #ResourceAttachments2 ~= #ResourceAttachments1_1 then
		return false
	end
	for i, value in ResourceAttachments2 do
		local ResourceAttachment = ResourceAttachments1_1[i]
		
		if ResourceAttachment == nil or value.type ~= ResourceAttachment.type or ChatCoreModule.chatTypes.getResourceAttachmentUri(value) ~= ChatCoreModule.chatTypes.getResourceAttachmentUri(ResourceAttachment) then
			return false
		elseif value.type == "resource_link" and ResourceAttachment.type == "resource_link" and value.name ~= ResourceAttachment.name then
			return false
		end
	end
	return true
end

local MemoResult = ReactModule.memo(function(Frame: Frame)
	-- upvalues: ReactModule (copy), UserMessageBubbleModule (copy), AssistantTurnViewModule (copy)
	local Message = Frame.message
	
	return if Message.kind == "user_message" then ReactModule.createElement(UserMessageBubbleModule, { LayoutOrder = Frame.LayoutOrder, message = Message }) else ReactModule.createElement(AssistantTurnViewModule, {
		LayoutOrder = Frame.LayoutOrder,
		turn = Message,
		clockBinding = Frame.clockBinding,
		localToolActions = Frame.localToolActions,
		hideActiveAskUserCard = Frame.hideActiveAskUserCard,
		isReadOnly = Frame.isReadOnly,
		renderMarkdown = Frame.renderMarkdown,
		renderTurnFooter = Frame.renderTurnFooter,
		renderCustomSegment = Frame.renderCustomSegment,
		renderDevProductCard = Frame.renderDevProductCard,
		onTurnFeedback = Frame.onTurnFeedback
	})
end, function(Frame, Frame1)
	-- upvalues: areUserImagesEqual (copy), areResourceAttachmentsEqual (copy)
	local Message = Frame.message
	local Message1 = Frame1.message
	
	return Message.id ~= nil and Message.id == Message1.id and (Message.kind == Message1.kind and Frame.LayoutOrder == Frame1.LayoutOrder and (if Message1.kind == "user_message" then Message.text == Message1.text and (areUserImagesEqual(Message.images, Message1.images) and areResourceAttachmentsEqual(Message.resourceAttachments, Message1.resourceAttachments)) else Frame.renderMarkdown == Frame1.renderMarkdown and Frame.renderTurnFooter == Frame1.renderTurnFooter and Frame.renderCustomSegment == Frame1.renderCustomSegment and Frame.renderDevProductCard == Frame1.renderDevProductCard and Frame.onTurnFeedback == Frame1.onTurnFeedback and Frame.hideActiveAskUserCard == Frame1.hideActiveAskUserCard and Frame.isReadOnly == Frame1.isReadOnly and Message.isLatestPublishTurn == Message1.isLatestPublishTurn and (not Message.isOptimisticallyCancelled and not Message1.isOptimisticallyCancelled and (Message.isDone == true and Message1.isDone == true))))
end)

return function(Frame)
	-- upvalues: UseTokensFunction (copy), ChatDensityContextModule (copy), ReactModule (copy), ChatCoreModule (copy), ChatHistoryLoadingStateModule (copy), Text (copy), ChatHostModule (copy), MemoResult (copy), View (copy), AnswerFormModule (copy), ChatScrollAnchorContextModule (copy), ScrollView (copy), Visibility (copy), IconButton (copy), IconName (copy), InputSize (copy), ButtonVariant (copy)
	local UseTokensResult = UseTokensFunction()
	local UseChatTypographyTagsResult = ChatDensityContextModule.useChatTypographyTags()
	local HasAnswerForm = Frame.answerForm ~= nil
	local IsShowScrollToBottom = Frame.showScrollToBottom ~= false
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef({})
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy)
		for _, Connection in UseRefResult1.current do
			Connection:Disconnect()
		end
		UseRefResult1.current = {}
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseStateResult2 (copy), UseBindingResult2 (copy), IsShowScrollToBottom (copy), ChatCoreModule (upval)
		local Current = UseRefResult.current
		
		if Current == nil then
			UseStateResult2(false)
			UseBindingResult2(0)
			
			return
		end
		UseBindingResult2(Current.AbsoluteWindowSize.Y)
		
		if IsShowScrollToBottom then
			UseStateResult2(ChatCoreModule.chatScroll.getDistanceFromBottom(Current) > 80)
			
			return
		else
			UseStateResult2(false)
		end
	end, { IsShowScrollToBottom })
	local UseResult2 = ReactModule.useCallback(function(Object)
		-- upvalues: UseResult (copy), UseRefResult (copy), Frame (copy), UseRefResult1 (copy), UseResult1 (copy), UseStateResult2 (copy), UseBindingResult2 (copy)
		UseResult()
		UseRefResult.current = Object
		
		if Frame.scrollingFrameRef ~= nil then
			Frame.scrollingFrameRef(Object)
		end
		if Object == nil then
			UseStateResult2(false)
			UseBindingResult2(0)
			
			return
		else
			UseRefResult1.current = {
				Object:GetPropertyChangedSignal("CanvasPosition"):Connect(UseResult1),
				Object:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(UseResult1),
				Object:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(UseResult1)
			}
			UseResult1()
		end
	end, { UseResult, Frame.scrollingFrameRef, UseResult1 })
	ReactModule.useEffect(function()
		-- upvalues: UseResult (copy)
		return UseResult
	end, { UseResult })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseStateResult2 (copy)
		local Current = UseRefResult.current
		
		if Current ~= nil then
			Current.CanvasPosition = Vector2.new(Current.CanvasPosition.X, (math.max(0, Current.AbsoluteCanvasSize.Y - Current.AbsoluteWindowSize.Y)))
			UseStateResult2(false)
			
			return
		end
	end, {})
	local Elements = {}
	local NoHasAnswerForm: boolean = #Frame.messages == 0 and not HasAnswerForm
	
	if NoHasAnswerForm then
		if Frame.isHistoryLoading then
			Elements.Loading = ReactModule.createElement(ChatHistoryLoadingStateModule)
		elseif Frame.renderEmptyState == nil then
			Elements.EmptyState = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				testId = "ChatUI.MessageList.EmptyState",
				Text = ChatHostModule.Translator:FormatByKey(ChatHostModule.ChatStringKeys.CHAT_COMPOSER_PLACEHOLDER),
				tag = `auto-xy {UseChatTypographyTagsResult.body} content-muted text-wrap`
			})
		else
			Elements.EmptyState = Frame.renderEmptyState()
		end
	else
		local MESSAGELAYOUTORDERSTRIDE = ChatCoreModule.chatConstants.MESSAGE_LAYOUT_ORDER_STRIDE
		
		for i, message in Frame.messages do
			local Id = message.id or `Message{i}`
			local ScaledMESSAGELAYOUTORDERSTRIDE = i * MESSAGELAYOUTORDERSTRIDE
			Elements[Id] = ReactModule.createElement(MemoResult, {
				LayoutOrder = ScaledMESSAGELAYOUTORDERSTRIDE,
				message = message,
				clockBinding = Frame.clockBinding,
				localToolActions = Frame.localToolActions,
				hideActiveAskUserCard = HasAnswerForm,
				isReadOnly = Frame.isReadOnly,
				renderMarkdown = Frame.renderMarkdown,
				renderTurnFooter = Frame.renderTurnFooter,
				renderCustomSegment = Frame.renderCustomSegment,
				renderDevProductCard = Frame.renderDevProductCard,
				onTurnFeedback = Frame.onTurnFeedback
			})
			local NoRenderMessageListItemAddon = Frame.renderMessageListItemAddon == nil
			local RenderMessageListItemAddonResult = nil
			
			if not NoRenderMessageListItemAddon then
				RenderMessageListItemAddonResult = Frame.renderMessageListItemAddon(i, message)
				NoRenderMessageListItemAddon = RenderMessageListItemAddonResult == nil
			end
			if not NoRenderMessageListItemAddon then
				Elements[`{Id}:Addon`] = ReactModule.createElement(View, {
					tag = "size-full-0 auto-y",
					LayoutOrder = ScaledMESSAGELAYOUTORDERSTRIDE + 1
				}, { Content = RenderMessageListItemAddonResult })
			end
		end
	end
	if Frame.renderMessageListFooter ~= nil then
		local RenderMessageListFooterResult = Frame.renderMessageListFooter()
		
		if RenderMessageListFooterResult ~= nil then
			Elements.ListFooter = ReactModule.createElement(View, {
				tag = "size-full-0 auto-y",
				testId = "ChatUI.MessageList.Footer",
				LayoutOrder = (#Frame.messages + 1) * ChatCoreModule.chatConstants.MESSAGE_LAYOUT_ORDER_STRIDE
			}, { Content = RenderMessageListFooterResult })
		end
	end
	if HasAnswerForm then
		Elements.AnswerForm = ReactModule.createElement(AnswerFormModule, {
			LayoutOrder = (#Frame.messages + 2) * ChatCoreModule.chatConstants.MESSAGE_LAYOUT_ORDER_STRIDE,
			state = Frame.answerForm,
			actions = Frame.localToolActions,
			onSubmitText = Frame.onSubmitAnswerText,
			onStop = Frame.onStop,
			errorText = Frame.answerFormErrorText,
			formatProgressText = Frame.formatAnswerFormProgress,
			isReadOnly = Frame.isReadOnly
		})
	end
	local NoIsHistoryLoading: boolean = NoHasAnswerForm and not Frame.isHistoryLoading
	local IsIsEmptyStateUnpadded: boolean = NoIsHistoryLoading and Frame.isEmptyStateUnpadded == true
	local IsIsEmptyStateBottomAligned: boolean = NoIsHistoryLoading and (not IsIsEmptyStateUnpadded and Frame.isEmptyStateBottomAligned == true)
	
	if NoIsHistoryLoading then
		Elements.EmptyStateMinHeight = ReactModule.createElement("UISizeConstraint", {
			MinSize = UseBindingResult:map(function(Y): Vector2
				return Vector2.new(0, Y)
			end)
		})
	end
	return ReactModule.createElement(View, { tag = "fill size-full", LayoutOrder = Frame.LayoutOrder }, {
		Scroll = ReactModule.createElement(ScrollView, {
			tag = "size-full",
			testId = "ChatUI.MessageList",
			scrollingFrameRef = UseResult2,
			scroll = {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.fromOffset(0, 0),
				ScrollingDirection = Enum.ScrollingDirection.Y,
				scrollBarVisibility = Visibility.Auto
			}
		}, {
			Content = ReactModule.createElement(View, {
				testId = "ChatUI.MessageList.Content",
				layout = {
					FillDirection = Enum.FillDirection.Vertical,
					Padding = UDim.new(0, UseTokensResult.Size.Size_800)
				},
				tag = {
					["size-full-0"] = true,
					["auto-y"] = true,
					["padding-medium"] = not IsIsEmptyStateUnpadded and not IsIsEmptyStateBottomAligned,
					["padding-x-large"] = IsIsEmptyStateBottomAligned,
					["padding-y-small"] = IsIsEmptyStateBottomAligned,
					["align-x-center"] = NoIsHistoryLoading,
					["align-y-center"] = NoIsHistoryLoading and not IsIsEmptyStateBottomAligned,
					["align-y-bottom"] = IsIsEmptyStateBottomAligned
				}
			}, if Frame.anchorScrollToInstance == nil then Elements else {
				ScrollAnchor = ReactModule.createElement(ChatScrollAnchorContextModule.Provider, { value = Frame.anchorScrollToInstance }, Elements)
			})
		}),
		ScrollToBottom = if IsShowScrollToBottom and UseStateResult then ReactModule.createElement(IconButton, {
			ZIndex = 10,
			isCircular = true,
			testId = "ChatUI.MessageList.ScrollToBottom",
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -UseTokensResult.Padding.Medium, 1, -UseTokensResult.Padding.Medium),
			icon = IconName.ArrowLargeDown,
			size = InputSize.Small,
			variant = ButtonVariant.Standard,
			onActivated = UseResult3
		}) else nil
	})
end